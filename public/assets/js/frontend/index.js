define(['jquery', 'layer', 'form', 'yzn'], function($, Layer, Form, Yzn) {
    var Controller = {
        index: function() {
            window.claimTask = function(taskId) {
                Layer.confirm('确定要领取这个任务吗？', {
                    icon: 3,
                    title: '提示'
                }, function(index) {
                    Yzn.api.ajax('index/index', {
                        task_ids: [taskId]
                    }, function(res) {
                        Layer.msg(res.msg, {icon: 1, time: 1000}, function() {
                            location.reload();
                        });
                    }, function(res) {
                        Layer.msg(res.msg, {icon: 2});
                    });
                });
            };
        },
        list: function() {
        },
        detail: function() {
            var fileInput = document.getElementById('fileInput');
            var uploadedImages = document.getElementById('uploadedImages');
            var files = [];
            var taskId = window.taskId || 0;

            if (fileInput) {
                fileInput.addEventListener('change', function(e) {
                    files = Array.from(e.target.files);
                });
            }

            window.uploadFiles = function() {
                if (files.length === 0) {
                    Layer.msg('请选择文件', {icon: 2});
                    return;
                }

                var formData = new FormData();
                formData.append('task_id', taskId);
                for (var i = 0; i < files.length; i++) {
                    formData.append('file', files[i]);
                }

                Layer.load(2);
                Yzn.api.ajax('index/upload', formData, function(res) {
                    Layer.closeAll();
                    Layer.msg('上传成功', {icon: 1});
                    location.reload();
                }, function(res) {
                    Layer.closeAll();
                    Layer.msg(res.msg, {icon: 2});
                }, {
                    contentType: false,
                    processData: false
                });
            };

            window.submitTask = function() {
                Layer.confirm('确定要提交任务吗？提交后无法修改', {
                    icon: 3,
                    title: '提示'
                }, function(index) {
                    Yzn.api.ajax('index/submit', {
                        task_id: taskId
                    }, function(res) {
                        Layer.msg(res.msg, {icon: 1, time: 1000}, function() {
                            location.reload();
                        });
                    }, function(res) {
                        Layer.msg(res.msg, {icon: 2});
                    });
                });
            };

           
        }
    };
    return Controller;
});
