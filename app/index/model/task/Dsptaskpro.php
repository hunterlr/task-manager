<?php
// +----------------------------------------------------------------------
// | 短视频任务领取记录模型
// +----------------------------------------------------------------------
namespace app\index\model\task;

use think\Model;

class Dsptaskpro extends Model
{
    protected $name = 'dsptask_pro';
    protected $pk = 'id';
    protected $resultSetType = 'collection';

    protected $type = [
        'id' => 'integer',
        'dsptask_id' => 'integer',
        'upload_count' => 'integer',
        'passed_count' => 'integer',
        'user_id' => 'integer',
        'leader_id' => 'integer',
        'status' => 'integer',
        'create_time' => 'integer',
        'delete_time' => 'integer',
    ];

    protected $autoWriteTimestamp = false;

    protected $append = ['status_text'];

    public function getStatusList()
    {
        return [
            '0' => '已发布',
            '1' => '已领取',
            '2' => '已提交',
            '3' => '已审核',
            '4' => '已完成'
        ];
    }

    public function getStatusTextAttr($value, $data)
    {
        $statusList = $this->getStatusList();
        return $statusList[$data['status']] ?? '';
    }

    public function dsptask()
    {
        return $this->belongsTo('app\index\model\task\Dsptask', 'dsptask_id', 'id');
    }

    public function user()
    {
        return $this->belongsTo('app\common\model\User', 'user_id', 'id');
    }

    public function leader()
    {
        return $this->belongsTo('app\admin\model\Admin', 'leader_id', 'id');
    }

    protected function setPassedCountAttr($value, $data)
    {
        if (isset($data['content'])) {
            $content = json_decode($data['content'], true);
            if ($content) {
                $passedCount = 0;
                foreach ($content as $item) {
                    if (isset($item['status']) && $item['status'] == 1) {
                        $passedCount++;
                    }
                }
                return $passedCount;
            }
        }
        return 0;
    }
}
