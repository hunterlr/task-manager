<?php
// +----------------------------------------------------------------------
// | 短视频任务模型
// +----------------------------------------------------------------------
namespace app\admin\model\task\dsp;

use think\Model;

class Dsptask extends Model
{
    protected $name = 'dsptask';
    protected $pk = 'id';
    protected $resultSetType = 'collection';

    protected $type = [
        'id' => 'integer',
        'upload_count' => 'integer',
        'status' => 'integer',
        'create_time' => 'integer',
        'delete_time' => 'integer',
    ];

    protected $autoWriteTimestamp = false;

    public function getStatusList()
    {
        return [
            '0' => '禁用',
            '1' => '启用'
        ];
    }
}
