<?php
// +----------------------------------------------------------------------
// | 短视频任务领取记录管理
// +----------------------------------------------------------------------
namespace app\admin\controller\task\dsp;

use app\admin\model\task\dsp\Dsptaskpro as DsptaskproModel;
use app\common\controller\Backend;
use think\exception\ValidateException;

class Dsptaskpro extends Backend
{
    protected $modelClass;

    protected $noNeedRight = ['selectpage'];

    protected function initialize()
    {
        parent::initialize();
        $this->modelClass = new DsptaskproModel;
        $this->view->assign('statusList', $this->modelClass->getStatusList());
        $this->view->assign('leaders', $this->modelClass->getLeaders());
        $this->view->assign('isLeader', $this->isLeader());
    }

    public function isLeader()
    {
        return in_array(3, $this->auth->getGroupIds());
    }

    public function index()
    {
        if ($this->request->isAjax()) {
            [$page, $limit, $where, $sort, $order] = $this->buildTableParames();
            
            $listQuery = $this->modelClass
                ->where($where);
            if ($this->isLeader()) {
                $listQuery->where('leader_id', $this->auth->id);
            }
            $list = $listQuery->order($sort, $order)->page($page, $limit)->select();
            $total = $listQuery->count();
            $result = ["code" => 0, "count" => $total, "data" => $list];
            return json($result);
        }
        return $this->fetch();
    }

    public function review($id = null)
    {
        $row = $this->modelClass->find($id);
        if (!$row) {
            $this->error("数据不存在！");
        }
        if ($this->request->isPost()) {
            $params = $this->request->post("row/a");
            
            $row->content = $params['content'];
            $row->passed_count = $params['passed_count'];
            $row->status = $params['status'];
            
          
            if ($row->save()) {
                $this->success("提交成功！", url('index'));
            } else {
                $this->error("提交失败！");
            }
        }
        $row['content_list'] = json_decode($row['content'], true);
        $row['passed_count'] = 0;
        $row['rejected_count'] = 0;
        if ($row['content_list']) {
            foreach ($row['content_list'] as $img) {
                if (isset($img['status'])) {
                    if ($img['status'] === 1) {
                        $row['passed_count']++;
                    } elseif ($img['status'] === 2) {
                        $row['rejected_count']++;
                    }
                }
            }
        }
        $this->view->assign("row", $row);
        return $this->fetch();
    }

    public function del($ids = '')
    {
        if ($ids) {
            $ids = explode(',', $ids);
            if ($this->modelClass->where('id', 'in', $ids)->delete()) {
                $this->success("删除成功！");
            } else {
                $this->error("删除失败！");
            }
        }
        $this->error("参数错误！");
    }
}
