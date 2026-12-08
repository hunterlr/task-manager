define(['jquery', 'table', 'form', 'yzn'], function($, Table, Form, Yzn) {
    var Controller = {
        index: function() {
            var isLeader = window.USER_IS_LEADER === 1 || window.USER_IS_LEADER === true;
            var hasReviewAuth = window.HAS_REVIEW_AUTH === 1 || window.HAS_REVIEW_AUTH === true;
            var statusList = window.DSP_STATUS_LIST || {};
            var leaders = window.DSP_LEADERS || [];
            var leaderSelectList = {};
            for (var i = 0; i < leaders.length; i++) {
                leaderSelectList[String(leaders[i].id)] = leaders[i].username;
            }

            Table.init = {
                table_elem: '#currentTable',
                table_render_id: 'currentTable',
                url: 'task.dsp.dsptaskpro/index',
                review_url: "task.dsp.dsptaskpro/review",
                where: {},
                sort: 'id',
                order: 'desc',
            };

            Table.render({
                init: Table.init,
                toolbar: ['refresh'],
                url: Table.init.url,
                where: Table.init.where,
                sort: Table.init.sort,
                order: Table.init.order,
                cols: [
                    [
                        { type: 'checkbox', fixed: 'left' },
                        { field: 'id', width: 80, title: 'ID', fieldAlias: 'id', sort: true },
                        { field: 'dsptask_id', width: 100, title: '任务ID', fieldAlias: 'dsptask_id', sort: true },
                        { field: 'title', title: '标题', fieldAlias: 'title' },
                        { field: 'username', title: '用户名',fieldAlias: 'username', search: false },
                        
                        { field: 'leader_id', width: 150, title: '归属团长', fieldAlias: 'leader_id', search: isLeader ? false : undefined, selectList: leaderSelectList, templet: function(d) { return d.leader_name || ''; } },
                        { field: 'upload_count', width: 100, title: '上传数量', fieldAlias: 'upload_count', sort: true, search: false },
                        { field: 'passed_count', width: 100, title: '通过数量', fieldAlias: 'passed_count', sort: true, search: false },
                        { field: 'status', width: 100, title: '状态', fieldAlias: 'status', sort: true,selectList: statusList, templet: function (d) {
                            var colors = ['#999', '#ffc107', '#2196f3', '#9c27b0', '#4caf50'];
                            return '<span style="color:' + colors[d.status] + '">' + (statusList[d.status] || '-') + '</span>';
                        }},
                        { field: 'create_time', width: 160, title: '领取时间', fieldAlias: 'create_time', sort: true ,search: 'range', templet: Table.formatter.datetime},

                        { field: 'operate', title: '操作', width: 100, align: 'center', fixed: 'right', search: false ,
                          templet: function(d) {
                              if (!hasReviewAuth || d.status != 2) {
                                  return '-';
                              }
                              return '<a href="javascript:;" class="layui-btn layui-btn-xs" data-id="' + d.id + '">审核</a>';
                          }
                        }
                    ]
                ],
                page: true,
                 done: function() {
                    Table.api.bindevent();
                    // 绑定审核按钮点击事件
                    $(document).on('click', '.layui-btn-xs', function() {
                        var id = $(this).data('id');
                        Yzn.api.open(Table.init.review_url + '?id=' + id,  '审核', $(this).data() || {});
                    });
                }
            });
        },
        // openreview: function(id) {
        //     // Layer.open({
        //     //     type: 2,
        //     //     title: '审核任务',
        //     //     content: Table.init.review_url + '?id=' + id,
        //     //     area: ['800px', '600px'],
        //     //     btn: ['提交', '取消'],
                
        //     // });
        //     Controller.review(id);
        // },
        review: function() {
            var $imageGallery = $('.image-gallery');
            var $imageItem = $imageGallery.find('.image-item');
            var $contentList = $('#contentList');
            var $passedCount = $('#passedCount');
            var $rejectedCount = $('#rejectedCount');
            
            var passedCount = 0;
            var rejectedCount = 0;
            
            $imageItem.each(function() {
                var $item = $(this);
                var status = $item.data('status');
                if (status === 1) {
                    passedCount++;
                } else if (status === 2) {
                    rejectedCount++;
                }
            });
            
            $passedCount.text(passedCount);
            $rejectedCount.text(rejectedCount);
            
            checkAllReviewed();
            
            $imageGallery.on('click', 'img', function() {
                var $img = $(this);
                var src = $img.attr('src');
                var $item = $img.closest('.image-item');
                var index = $item.data('index');
                var currentStatus = $item.data('status');
                
                var overlay = document.createElement('div');
                overlay.className = 'image-viewer-overlay';
                overlay.style.display = 'block';
                overlay.style.zIndex = '99999';
                
                var viewer = document.createElement('div');
                viewer.className = 'image-viewer';
                
                var content = document.createElement('div');
                content.className = 'image-viewer-content';
                
                var image = document.createElement('img');
                image.src = src;
                image.className = 'image-viewer-img';
                
                var buttons = document.createElement('div');
                buttons.className = 'image-viewer-buttons';
                
                var btnApprove = document.createElement('button');
                btnApprove.className = 'layui-btn layui-btn-normal';
                btnApprove.innerHTML = '通过';
                btnApprove.dataset.index = index;
                
                var btnReject = document.createElement('button');
                btnReject.className = 'layui-btn layui-btn-danger';
                btnReject.innerHTML = '不通过';
                btnReject.dataset.index = index;
                
                var btnClose = document.createElement('button');
                btnClose.className = 'layui-btn layui-btn-primary';
                btnClose.innerHTML = '关闭';
                
                buttons.appendChild(btnApprove);
                buttons.appendChild(btnReject);
                buttons.appendChild(btnClose);
                content.appendChild(image);
                content.appendChild(buttons);
                viewer.appendChild(content);
                overlay.appendChild(viewer);
                
                document.body.appendChild(overlay);
                
                btnApprove.onclick = function() {
                    if (currentStatus !== 1) {
                        if (currentStatus === 2) {
                            rejectedCount--;
                            $rejectedCount.text(rejectedCount);
                        }
                        passedCount++;
                        $passedCount.text(passedCount);
                        $item.data('status', 1);
                        $img.css('border', '2px solid #4caf50');
                    }
                    document.body.removeChild(overlay);
                    checkAllReviewed();
                };
                
                btnReject.onclick = function() {
                    if (currentStatus !== 2) {
                        if (currentStatus === 1) {
                            passedCount--;
                            $passedCount.text(passedCount);
                        }
                        rejectedCount++;
                        $rejectedCount.text(rejectedCount);
                        $item.data('status', 2);
                        $img.css('border', '2px solid #f44336');
                    }
                    document.body.removeChild(overlay);
                    checkAllReviewed();
                };
                
                btnClose.onclick = function() {
                    document.body.removeChild(overlay);
                };
            });
            
            function checkAllReviewed() {
                 var allReviewed = true;
                 $('.image-item').each(function() {
                     if ($(this).data('status') === 0) {
                         allReviewed = false;
                         return false;
                     }
                 });
                 
                 var $submitBtn = $('.layui-btn[lay-submit]');
                 if (allReviewed) {
                     $submitBtn.removeAttr('disabled');
                     $submitBtn.removeClass('layui-btn-disabled');
                 } else {
                     $submitBtn.attr('disabled', 'disabled');
                     $submitBtn.addClass('layui-btn-disabled');
                 }
             }
            
            $(document).on('click', '.layui-btn[lay-submit]', function() {
                var allReviewed = true;
                $('.image-item').each(function() {
                    if ($(this).data('status') === 0) {
                        allReviewed = false;
                        return false;
                    }
                });
                
                if (!allReviewed) {
                    Layer.msg('请完成所有图片的审核！', {icon: 2, time: 1000});
                    return;
                }
                
                var id = $('.image-item').first().data('id');
                var content = [];
                $('.image-item').each(function() {
                    var $item = $(this);
                    var index = $item.data('index');
                    var status = $item.data('status');
                    var uploadTime = $item.data('uploadTime');
                    content.push({
                        url: $item.find('img').attr('src'),
                        status: status,
                        upload_time: uploadTime
                    });
                });
                
                var formData = new FormData();
                formData.append('row[status]', 3);
                formData.append('row[passed_count]', passedCount);
                formData.append('row[rejected_count]', rejectedCount);
                formData.append('row[content]', JSON.stringify(content));
                
                Yzn.api.ajax({
                    url: Yzn.api.fixurl("task.dsp.dsptaskpro/review?id=" + id),
                    type: 'POST',
                    data: formData,
                    processData: false,
                    contentType: false,
                }, function(data, ret) {
                    parent.layui.table.reload('currentTable');
                    setTimeout(function() {
                        var index = parent.layer.getFrameIndex(window.name);
                        parent.layer.close(index);
                    }, 1500);
                });
            });
        },
        api: {
            bindevent: function() {
                Form.api.bindevent($("form.layui-form"));
            }
        }
    };

    return Controller;
});
