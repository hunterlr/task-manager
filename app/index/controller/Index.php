<?php
// +----------------------------------------------------------------------
// | Yzncms [ 御宅男工作室 ]
// +----------------------------------------------------------------------
// | Copyright (c) 2018 http://yzncms.com All rights reserved.
// +----------------------------------------------------------------------
// | Licensed ( http://www.apache.org/licenses/LICENSE-2.0 )
// +----------------------------------------------------------------------
// | Author: 御宅男 <530765310@qq.com>
// +----------------------------------------------------------------------

// +----------------------------------------------------------------------
// | 前台控制模块
// +----------------------------------------------------------------------
namespace app\index\controller;

use app\common\controller\Frontend;
use app\index\model\task\Dsptask as DsptaskModel;
use app\index\model\task\Dsptaskpro as DsptaskproModel;
use think\facade\Db;
use think\facade\Config;
use app\common\library\Upload as UploadLib;

class Index extends Frontend
{

    protected $noNeedLogin = '';
    protected $noNeedRight = '*';

    public function initialize()
    {
        parent::initialize();
        $this->view->assign('statusList', $this->getDsptaskproModel()->getStatusList());
    }

    public function index()
    {
        $user = $this->auth->getUser();
        $todayStart = strtotime(date('Y-m-d 00:00:00'));
        $todayEnd = strtotime(date('Y-m-d 23:59:59'));

        $dailyLimit = (int)Config::get('yzn.task_daily_limit', 3);

        if ($this->request->isPost()) {
            $todayCount = DsptaskproModel::where('user_id', $user->id)
                ->where('create_time', 'between', [$todayStart, $todayEnd])
                ->count();

            if ($todayCount >= $dailyLimit) {
                return json(['code' => 0, 'msg' => '今天已达到领取上限']);
            }

            $currentHour = date('H');
            if ($currentHour >= 23) {
                return json(['code' => 0, 'msg' => '23:00后不可领取任务']);
            }

            $claimedTaskIds = DsptaskproModel::where('user_id', $user->id)
                ->where('status', '<>', 0)
                ->column('dsptask_id');

            $availableTasks = DsptaskModel::where('status', 1)
                ->whereNotIn('id', $claimedTaskIds)
                ->order('claim_count', 'asc')
                ->limit($dailyLimit - $todayCount)
                ->select();

            if (empty($availableTasks)) {
                return json(['code' => 0, 'msg' => '没有可领取的任务']);
            }

            $tasksToClaim = [];
            $tasks = DsptaskModel::where('status', 1)
                ->whereBetween('create_time', [$todayStart, $todayEnd])
                ->order('claim_count', 'asc')
                ->select();

            if ($tasks) {
                $taskArray = $tasks->toArray();
                shuffle($taskArray);
                
                $tasksToClaim = array_slice($taskArray, 0, $dailyLimit - $todayCount);
            }

            if (empty($tasksToClaim)) {
                return json(['code' => 0, 'msg' => '没有可领取的任务']);
            }

            Db::startTrans();
            try {
                foreach ($tasksToClaim as $task) {
                    DsptaskproModel::create([
                        'dsptask_id' => $task['id'],
                        'title' => $task['title'],
                        'description' => $task['description'],
                        'pic' => $task['pic'],
                        'upload_count' => $task['upload_count'],
                        'passed_count' => 0,
                        'content' => json_encode([]),
                        'user_id' => $user->id,
                        'leader_id' => $user->leader_id ?: 0,
                        'status' => 1,
                        'create_time' => time(),
                    ]);

                    DsptaskModel::where('id', $task['id'])->setInc('claim_count');
                }
                Db::commit();
                return json(['code' => 1, 'msg' => '领取成功']);
            } catch (\Exception $e) {
                Db::rollback();
                return json(['code' => 0, 'msg' => '领取失败：' . $e->getMessage()]);
            }
        }

        $claimedTaskIds = DsptaskproModel::where('user_id', $user->id)
            ->where('status', '>=', 1)
            ->column('dsptask_id');

        $todayCount = DsptaskproModel::where('user_id', $user->id)
            ->where('create_time', 'between', [$todayStart, $todayEnd])
            ->count();

        if ($todayCount >= $dailyLimit) {
            $this->view->assign('reachedLimit', true);
            $this->view->assign('noTodayTasks', false);
        } else {
            $currentHour = date('H');
            if ($currentHour >= 23) {
                $this->view->assign('afterTimeLimit', true);
                $this->view->assign('noTodayTasks', false);
            } else {
                $availableTasks = DsptaskModel::where('status', 1)
                    ->whereNotIn('id', $claimedTaskIds)
                    ->order('claim_count', 'asc')
                    ->limit($dailyLimit - $todayCount)
                    ->select();

                if (empty($availableTasks)) {
                    $this->view->assign('noAvailableTasks', true);
                }
                
                $this->view->assign('availableTasks', $availableTasks);
            }
        }

        $todayTasks = DsptaskModel::where('status', 1)
            ->whereBetween('create_time', [$todayStart, $todayEnd])
            ->count();

        if ($todayTasks == 0) {
            $this->view->assign('noTodayTasks', true);
        } else {
            $this->view->assign('noTodayTasks', false);
        }

        $this->view->assign('dailyLimit', $dailyLimit);
        
        $userTasks = DsptaskproModel::where('user_id', $user->id)
            ->where('status', '>=', 1)
            ->where('create_time', '>=', $todayStart)
            ->order('create_time', 'desc')
            ->select();
        
        $this->view->assign('list', $userTasks);
        return $this->fetch();
    }

    public function list()
    {
        $user = $this->auth->getUser();

        $list = DsptaskproModel::where('user_id', $user->id)
            ->order('create_time', 'desc')
            ->select();

        $this->view->assign('list', $list);
        return $this->fetch();
    }

    public function detail($id = null)
    {
        $row = DsptaskproModel::where('id', $id)
            ->where('user_id', $this->auth->id)
            ->find();
        if (!$row) {
            $this->error('数据不存在！');
        }
        
        $content = json_decode($row->content, true);
        if (empty($content)) {
            $content = [];
        }
        $row->content = $content;
        
        $this->view->assign("row", $row);
        $this->view->assign("contentJson", json_encode($content, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES));
        return $this->fetch();
    }

    public function upload()
    {
        if ($this->request->isPost()) {
            $taskId = $this->request->post('task_id/d');
            $task = DsptaskproModel::where('id', $taskId)
                ->where('user_id', $this->auth->id)
                ->find();
            
            if (!$task) {
                return json(['code' => 0, 'msg' => '任务不存在']);
            }

            if ($task->status != 1) {
                return json(['code' => 0, 'msg' => '任务状态不允许上传']);
            }

            $content = json_decode($task->content, true) ?: [];
            $uploadedCount = count($content);

            $files = $_FILES['file'] ?? [];
            if (empty($files)) {
                return json(['code' => 0, 'msg' => '请选择文件']);
            }

            if (is_array($files['name'])) {
                $fileCount = count(array_filter($files['name']));
            } else {
                $fileCount = 1;
            }

            if ($uploadedCount + $fileCount > $task->upload_count) {
                return json(['code' => 0, 'msg' => '上传文件数量超过限制']);
            }

            $info = [];
            $filesData = $this->request->file('file');

            if ($filesData) {
                foreach ($filesData as $file) {
                    try {
                        $upload = new UploadLib($file);
                        $attachment = $upload->upload('task');
                        
                        $info[] = [
                            'url' => $attachment->path,
                            'status' => 0,
                            'upload_time' => time(),
                        ];
                    } catch (\Exception $e) {
                        return json(['code' => 0, 'msg' => $e->getMessage()]);
                    }
                }
            }
            if (empty($info)) {
                return json(['code' => 0, 'msg' => '上传失败']);
            }

            $content = array_merge($content, $info);
            $task->content = json_encode($content);
            $task->save();

            return json(['code' => 1, 'msg' => '上传成功', 'count' => count($content), 'images' => $info]);
        }

        return json(['code' => 0, 'msg' => '请求方式错误']);
    }

    public function deleteImage()
    {
        if ($this->request->isPost()) {
            $taskId = $this->request->post('task_id/d');
            $url = $this->request->post('url');
            $task = DsptaskproModel::where('id', $taskId)
                ->where('user_id', $this->auth->id)
                ->find();
            
            if (!$task) {
                return json(['code' => 0, 'msg' => '任务不存在']);
            }

            if ($task->status != 1) {
                return json(['code' => 0, 'msg' => '任务状态不允许删除']);
            }

            $content = json_decode($task->content, true) ?: [];
            $found = false;
            $newContent = [];

            foreach ($content as $img) {
                if ($img['url'] === $url) {
                    $found = true;
                } else {
                    $newContent[] = $img;
                }
            }

            if (!$found) {
                return json(['code' => 0, 'msg' => '图片不存在']);
            }

            $task->content = json_encode($newContent);
            $task->save();

            return json(['code' => 1, 'msg' => '删除成功']);
        }

        return json(['code' => 0, 'msg' => '请求方式错误']);
    }

    public function submit()
    {
        if ($this->request->isPost()) {
            $taskId = $this->request->post('task_id/d');
            $content = $this->request->post('content');
            $task = DsptaskproModel::where('id', $taskId)
                ->where('user_id', $this->auth->id)
                ->find();

            if (!$task) {
                return json(['code' => 0, 'msg' => '任务不存在']);
            }

            if ($task->status != 1) {
                return json(['code' => 0, 'msg' => '任务状态不允许提交']);
            }

            if (!empty($content)) {
                $contentData = json_decode($content, true);
                if (!empty($contentData)) {
                    $task->content = $content;
                }
            }

            $currentContent = json_decode($task->content, true);
            if (empty($currentContent)) {
                return json(['code' => 0, 'msg' => '请先上传截图']);
            }

            Db::startTrans();
            try {
                $task->status = 2;
                $task->save();

                Db::commit();
                return json(['code' => 1, 'msg' => '提交成功']);
            } catch (\Exception $e) {
                Db::rollback();
                return json(['code' => 0, 'msg' => '提交失败：' . $e->getMessage()]);
            }
        }

        return json(['code' => 0, 'msg' => '请求方式错误']);
    }

    private function getDsptaskproModel()
    {
        return new DsptaskproModel;
    }

}

