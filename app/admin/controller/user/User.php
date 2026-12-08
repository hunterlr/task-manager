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
// | 会员管理
// +----------------------------------------------------------------------
namespace app\admin\controller\user;

use app\admin\model\user\User as UserModel;
use app\common\controller\Backend;
use app\common\library\Auth;
use think\exception\ValidateException;
use PhpOffice\PhpSpreadsheet\IOFactory;

class User extends Backend
{
    protected $searchFields = 'id,username,nickname';
    //初始化
    protected function initialize()
    {
        parent::initialize();
        $this->modelClass = new UserModel;
    }

    /**
     * 会员列表
     */
    public function index()
    {
        $this->relationSearch = true;
        $isLeader = $this->isLeader();
        if ($this->request->isAjax()) {
            //如果发送的来源是Selectpage，则转发到Selectpage
            if ($this->request->request('keyField')) {
                return $this->selectpage();
            }
            [$page, $limit, $where, $sort, $order] = $this->buildTableParames();
            $this->ensureLeaderField();
            if (strpos($sort, '.') === false) {
                $sort = 'user.' . $sort;
            }
            $listQuery = $this->modelClass->alias('user')
                ->leftJoin('admin a', 'a.id = user.leader_id')
                ->field('user.*, a.username as leader_name')
                ->order($sort, $order)
                ->where($where);
            if ($isLeader) {
                $listQuery->where('user.leader_id', $this->auth->id);
            }
            $list = $listQuery->page($page, $limit)->select();

            $totalQuery = $this->modelClass->alias('user')
                ->leftJoin('admin a', 'a.id = user.leader_id')
                ->order($sort, $order)
                ->where($where);
            if ($isLeader) {
                $totalQuery->where('user.leader_id', $this->auth->id);
            }
            $total = $totalQuery->count();
            $result = ["code" => 0, "count" => $total, "data" => $list];
            return json($result);
        }
        $leaders = $isLeader ? [] : $this->getLeaderList();
        $this->assign('isLeader', $isLeader);
        $this->assign('leaderId', $this->auth->id);
        $this->assign('leaders', $leaders);
        return $this->fetch();
    }

    /**
     * 会员增加
     */
    public function add()
    {
        $isLeader = $this->isLeader();
        if ($this->request->isPost()) {
            $params = $this->request->post("row/a");

            try {
                $this->validate($params, 'app\admin\validate\user\User');
            } catch (ValidateException $e) {
                $this->error($e->getMessage());
            }

            $params['overduedate'] = $params['overduedate'] ? strtotime($params['overduedate']) : null;
            $this->ensureLeaderField();
            if ($isLeader) {
                $params['leader_id'] = $this->auth->id;
            }
            if (Auth::instance()->register($params['username'], $params['password'], $params['email'] ?? '', $params['mobile'] ?? '', $params)) {
                $this->success("添加会员成功！", url("index"));
            } else {
                $this->error(Auth::instance()->getError() ?: '添加会员失败！');
            }
        } else {
            $this->ensureLeaderField();
            $leaders = $isLeader ? [] : $this->getLeaderList();
            $this->assign('isLeader', $isLeader);
            $this->assign('leaderId', $this->auth->id);
            $this->assign('leaders', $leaders);
            return $this->fetch();
        }
    }

    /**
     * 会员编辑
     */
    public function edit()
    {
        $isLeader = $this->isLeader();
        if ($this->request->isPost()) {
            $userid = $this->request->param('id/d', 0);
            $params = $this->request->post("row/a");

            try {
                $this->validate($params, 'app\admin\validate\user\User.edit');
            } catch (ValidateException $e) {
                $this->error($e->getMessage());
            }

            //获取用户信息
            $row = UserModel::find($userid);
            if (empty($row)) {
                $this->error('该会员不存在！');
            }
            if ($isLeader && (int) $row->leader_id !== (int) $this->auth->id) {
                $this->error('只能编辑归属自己的会员');
            }
            if ($isLeader) {
                $params['leader_id'] = $this->auth->id;
            }
            $row->save($params);
            $this->success("更新成功！", url("index"));

        } else {
            $userid = $this->request->param('id/d', 0);
            $data   = $this->modelClass->find($userid);
            if (empty($data)) {
                $this->error("该会员不存在！");
            }
            if ($isLeader && (int) $data->leader_id !== (int) $this->auth->id) {
                $this->error('只能查看归属自己的会员');
            }
            $this->ensureLeaderField();
            $leaders = $isLeader ? [] : $this->getLeaderList();
            $this->assign('isLeader', $isLeader);
            $this->assign('leaderId', $this->auth->id);
            $this->assign('leaders', $leaders);
            $this->assign("data", $data);
            return $this->fetch();
        }
    }

    /**
     * 会员删除
     */
    public function del()
    {
        $ids = $this->request->param('id/a', null);
        if (empty($ids)) {
            $this->error('请选择需要删除的会员！');
        }
        if (!is_array($ids)) {
            $ids = [0 => $ids];
        }
        foreach ($ids as $uid) {
            Auth::instance()->delete($uid);
        }
        $this->success("删除成功！");

    }

    protected function ensureLeaderField(): void
    {
        try {
            $table = $this->modelClass->getTable();
            $exists = \think\facade\Db::query("SHOW COLUMNS FROM {$table} LIKE 'leader_id'");
            if (!$exists) {
                \think\facade\Db::execute("ALTER TABLE {$table} ADD COLUMN `leader_id` INT UNSIGNED NULL DEFAULT NULL COMMENT '归属团长(admin.id)'");
            }
        } catch (\Throwable $e) {
        }
    }

    protected function getLeaderList(): array
    {
        $prefix = \think\facade\Config::get('database.connections.mysql.prefix', '');
        $aga = $prefix . 'auth_group_access';
        $admin = $prefix . 'admin';
        $rows = \think\facade\Db::table($aga)->alias('ga')
            ->join([$admin => 'a'], 'a.id = ga.uid')
            ->where('ga.group_id', 3)
            ->field('a.id,a.username')
            ->select();
        $leaders = [];
        foreach ($rows as $r) {
            $leaders[] = ['id' => $r['id'], 'username' => $r['username']];
        }
        return $leaders;
    }

    protected function isLeader(): bool
    {
        return in_array(3, $this->auth->getGroupIds());
    }

    public function import()
    {
        $groupIds = $this->auth->getGroupIds();

        if (!in_array(3, $groupIds)) {
            $this->error('只有团长可以导入会员');
        }
        $this->ensureLeaderField();
        if ($this->request->isPost()) {
            $file = $this->request->file('file');
            if (!$file) {
                $this->error('请上传文件');
            }
            $realPath = $file->getRealPath() ?: $file->getPathname();
            if (!$realPath) {
                $this->error('文件无法读取');
            }
            try {
                $spreadsheet = IOFactory::load($realPath);
                $worksheet = $spreadsheet->getActiveSheet();
                $rows = $worksheet->toArray();
            } catch (\Exception $e) {
                $this->error('文件读取失败: ' . $e->getMessage());
            }

            $created = 0;
            $updated = 0;
            foreach ($rows as $index => $data) {
                if ($index === 0) {
                    continue;
                }
                $username = trim($data[0] ?? '');
                $mobile = trim($data[1] ?? '');
                if ($username === '' || $mobile === '') {
                    continue;
                }
                $exists = UserModel::where('username', $username)->find();
                $initialPassword = (string)env('user.import_password', '');
                if ($initialPassword === '') {
                    $this->error('未配置导入初始密码，请先在 .env 的 [USER] IMPORT_PASSWORD 中设置');
                }
                $params = [
                    'username' => $username,
                    'password' => $initialPassword,
                    'email'    => '',
                    'mobile'   => $mobile,
                    'leader_id'=> $this->auth->id,
                ];
                if ($exists) {
                    $exists->save(['mobile' => $mobile, 'leader_id' => $this->auth->id]);
                    $updated++;
                } else {
                    if (Auth::instance()->register($username, $params['password'], $params['email'], $params['mobile'], $params)) {
                        $created++;
                    }
                }
            }
            @unlink($realPath);
            $this->success("导入完成，新增{$created}，更新{$updated}");
        } else {
            return $this->fetch();
        }
    }

    
}
