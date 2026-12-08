<?php
// +----------------------------------------------------------------------
// | 短视频任务领取API
// +----------------------------------------------------------------------
namespace app\api\controller\task;

use app\common\controller\Api;
use app\index\model\task\Dsptaskpro as DsptaskproModel;
use think\facade\Upload;
use think\facade\Config;

class Dsptask extends Api
{
    protected $noNeedLogin = [];
    protected $noNeedRight = '*';

    public function initialize()
    {
        parent::initialize();
    }

    public function upload()
    {
        $user = $this->auth->getUser();
        $taskId = $this->request->post('task_id/d');
        $task = DsptaskproModel::where('id', $taskId)
            ->where('user_id', $user->id)
            ->find();
        if (!$task) {
            $this->error('任务不存在');
        }

        $file = $this->request->file('file');
        if (!$file) {
            $this->error('请选择文件');
        }

        $uploadConfig = Config::get('upload');
        $uploadDir = str_replace(['{y}', '{m}', '{d}'], [date('Y'), date('m'), date('d')], $uploadConfig['dsptask_upload_dir'] ?? 'uploads/dsptask/{y}/{m}/{d}');
        
        $info = $file->rule('uniqid')->move($uploadDir);
        if (!$info) {
            $this->error($file->getError());
        }

        $url = '/' . ltrim($uploadDir . '/' . $info->getFilename(), '/');
        
        $content = json_decode($task->content, true) ?: [];
        $content[] = [
            'url' => $url,
            'status' => 0,
        ];
        
        $task->content = json_encode($content);
        $task->save();

        $this->success('上传成功', ['url' => $url, 'id' => count($content) - 1]);
    }

    public function submit()
    {
        $user = $this->auth->getUser();
        $taskId = $this->request->post('task_id/d');
        $task = DsptaskproModel::where('id', $taskId)
            ->where('user_id', $user->id)
            ->find();
        if (!$task) {
            $this->error('任务不存在');
        }

        if ($task->status != 1) {
            $this->error('任务状态错误');
        }

        $content = json_decode($task->content, true);
        if (empty($content)) {
            $this->error('请先上传图片');
        }

        $uploadCount = $task->upload_count;
        $uploadedCount = count($content);
        if ($uploadedCount < $uploadCount) {
            $this->error('图片数量不足，需要上传' . $uploadCount . '张，当前上传' . $uploadedCount . '张');
        }

        $task->status = 2;
        $task->save();

        $this->success('提交成功');
    }

    public function cancel()
    {
        $user = $this->auth->getUser();
        $taskId = $this->request->post('task_id/d');
        $task = DsptaskproModel::where('id', $taskId)
            ->where('user_id', $user->id)
            ->find();
        if (!$task) {
            $this->error('任务不存在');
        }

        if ($task->status != 1) {
            $this->error('任务状态错误');
        }

        $task->delete();

        $this->success('已取消');
    }

    public function updateStatus()
    {
        $user = $this->auth->getUser();
        $taskId = $this->request->post('task_id/d');
        $imageIndex = $this->request->post('image_index/d');
        $status = $this->request->post('status/d');

        $task = DsptaskproModel::where('id', $taskId)
            ->where('user_id', $user->id)
            ->find();
        if (!$task) {
            $this->error('任务不存在');
        }

        if ($task->status != 1 && $task->status != 2) {
            $this->error('任务状态错误');
        }

        $content = json_decode($task->content, true);
        if (!isset($content[$imageIndex])) {
            $this->error('图片不存在');
        }

        $content[$imageIndex]['status'] = $status;
        $task->content = json_encode($content);
        $task->save();

        $this->success('状态更新成功');
    }
}
