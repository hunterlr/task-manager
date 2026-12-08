<?php
// +----------------------------------------------------------------------
// | 短视频任务领取记录验证器
// +----------------------------------------------------------------------
namespace app\admin\validate\task\dsp;

use think\Validate;

class Dsptaskpro extends Validate
{
    protected $rule = [
        'dsptask_id' => 'require|integer',
        'user_id' => 'require|integer',
        'leader_id' => 'require|integer',
        'content' => 'require',
        'status' => 'require|integer|between:0,4',
    ];

    protected $message = [
        'dsptask_id.require' => '任务ID不能为空',
        'dsptask_id.integer' => '任务ID格式错误',
        'user_id.require' => '用户ID不能为空',
        'user_id.integer' => '用户ID格式错误',
        'leader_id.require' => '团长ID不能为空',
        'leader_id.integer' => '团长ID格式错误',
        'content.require' => '内容不能为空',
        'status.require' => '状态不能为空',
        'status.integer' => '状态格式错误',
        'status.between' => '状态必须在0-4之间',
    ];

    protected $scene = [
        'add' => ['dsptask_id', 'user_id', 'leader_id', 'content', 'status'],
        'edit' => ['dsptask_id', 'user_id', 'leader_id', 'content', 'status'],
    ];
}
