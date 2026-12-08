<?php
// +----------------------------------------------------------------------
// | 短视频任务管理
// +----------------------------------------------------------------------
namespace app\admin\controller\task\dsp;

use app\admin\model\task\dsp\Dsptask as DsptaskModel;
use app\common\controller\Backend;
use think\exception\ValidateException;

class Dsptask extends Backend
{
    protected $modelClass;

    protected $noNeedRight = ['selectpage'];

    protected function initialize()
    {
        parent::initialize();
        $this->modelClass = new DsptaskModel;
        $this->view->assign('statusList', $this->modelClass->getStatusList());
    }

    public function index()
    {
        if ($this->request->isAjax()) {
            [$page, $limit, $where, $sort, $order] = $this->buildTableParames();
            $list = $this->modelClass
                ->where($where)
                ->order($sort, $order)
                ->page($page, $limit)
                ->select();
            $total = $this->modelClass->where($where)->count();
            $result = ["code" => 0, "count" => $total, "data" => $list];
            return json($result);
        }
        return $this->fetch();
    }

    public function add()
    {
        if ($this->request->isPost()) {
            $params = $this->request->post("row/a");
            try {
                $this->validate($params, 'app\admin\validate\task\dsp\Dsptask');
            } catch (ValidateException $e) {
                $this->error($e->getMessage());
            }
            $params['create_time'] = time();
            $params['status'] = 1;
            if ($this->modelClass->save($params)) {
                $this->success("添加成功！", url('index'));
            } else {
                $this->error("添加失败！");
            }
        }
        return $this->fetch();
    }

    public function edit($id = null)
    {
        $row = $this->modelClass->find($id);
        if (!$row) {
            $this->error("数据不存在！");
        }
        if ($this->request->isPost()) {
            $params = $this->request->post("row/a");
            try {
                $this->validate($params, 'app\admin\validate\task\dsp\Dsptask');
            } catch (ValidateException $e) {
                $this->error($e->getMessage());
            }
            if ($row->save($params)) {
                $this->success("编辑成功！", url('index'));
            } else {
                $this->error("编辑失败！");
            }
        }
        $this->view->assign("row", $row);
        return $this->fetch();
    }

    public function del()
    {
        $ids = $this->request->param('id/a', null);
        if (empty($ids)) {
            $this->error('请选择需要删除的任务！');
        }
        if (!is_array($ids)) {
            $ids = [0 => $ids];
        }
        foreach ($ids as $id) {
            $this->modelClass->where('id', $id)->delete();
        }
        $this->success("删除成功！");
    }

  
}
