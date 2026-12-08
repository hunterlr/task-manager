<?php
// +----------------------------------------------------------------------
// | 短视频任务验证器
// +----------------------------------------------------------------------
namespace app\admin\validate\task\dsp;

use think\Validate;

class Dsptask extends Validate
{
    protected $rule = [
        'title' => 'require|max:255',
        'upload_count' => 'require|integer|between:0,999',
        //'status' => 'require|integer|between:0,1',
    ];

    protected $message = [
        'title.require' => '标题不能为空',
        'title.max' => '标题长度不能超过255个字符',
        'upload_count.require' => '上传图片数量不能为空',
        'upload_count.integer' => '上传图片数量必须是整数',
        'upload_count.between' => '上传图片数量必须在0-999之间',
        'status.require' => '状态不能为空',
        // 'status.require' => '状态不能为空',
        // 'status.integer' => '状态必须是整数',
        // 'status.between' => '状态必须在0-1之间',
    ];

    protected $scene = [
        // 'add' => ['title', 'upload_count', 'status'],
        // 'edit' => ['title', 'upload_count', 'status'],
        'add' => ['title', 'upload_count', 'status'],
        'edit' => ['title', 'upload_count', 'status'],
    ];
}
