define(['jquery', 'table', 'form', 'yzn'], function($, Table, Form, Yzn) {
    var Controller = {
        index: function() {
            var isLeader = window.USER_IS_LEADER === 1 || window.USER_IS_LEADER === true;
            var leaders = window.USER_LEADERS || [];
            var leaderSelectList = {};
            for (var i = 0; i < leaders.length; i++) {
                leaderSelectList[String(leaders[i].id)] = leaders[i].username;
            }

            Table.init = {
                table_elem: '#currentTable',
                table_render_id: 'currentTable',
                add_url: "user.user/add",
                import_url: "user.user/import",
                edit_url: "user.user/edit",
                delete_url: "user.user/del",
                multi_url: 'user.user/multi',
            };

            var toolbarItems = ['refresh', 'add'];
            
            if (isLeader) {
                toolbarItems.push({
                    text: '导入',
                    auth: 'import',
                    icon: 'iconfont icon-upload-2-line',
                    class: 'layui-btn layui-btn-sm layui-btn-warm btn-dialog',
                    url: 'user.user/import',
                    extend: 'title="批量导入会员"',
                });
            }
            
            toolbarItems.push('delete', {
                text: '更多',
                auth: 'multi',
                icon: 'iconfont icon-more-line',
                class: 'layui-btn layui-btn-sm layui-btn-primary layui-border btn-disabled layui-btn-disabled',
                extend: 'id="dropdown-more"',
            });

            Table.render({
                init: Table.init,
                toolbar: toolbarItems,
                url: 'user.user/index',
                lineStyle: 'height: 45px;',
                cols: [
                    [
                        { type: 'checkbox', fixed: 'left' },
                        { field: 'id', width: 90, title: 'ID', fieldAlias: 'user.id' },
                        { field: 'username', width: 150, title: '用户名', fieldAlias: 'user.username', templet: '<div>{{#  if(d.vip>0){ }} <span class="text-danger">[VIP]</span> {{#  } }}{{ d.username }}</div>', searchOp: 'like' },
                        { field: 'nickname', title: '昵称', search: false },
                        { field: 'avatar', width: 70, align: "center", title: '头像', search: false, templet: Table.formatter.image },
                        { field: 'mobile', width: 120, title: '手机', fieldAlias: 'user.mobile', searchOp: 'like' },
                        { field: 'email', width: 180, title: '邮箱', search: false },
                        { field: 'leader_id', width: 150, title: '归属团长', fieldAlias: 'user.leader_id', search: isLeader ? false : undefined, selectList: leaderSelectList, templet: function(d) { return d.leader_name || ''; } },
                        { field: 'reg_ip', width: 120, title: '注册IP', search: false },
                        { field: 'last_login_time', width: 160, title: '最后登录', search: false, templet: Table.formatter.datetime },
                        { field: 'status', width: 80, title: '状态', fieldAlias: 'user.status', templet: Table.formatter.status, selectList: { 0: '禁用', 1: '正常' } },
                        { fixed: 'right', width: 90, title: '操作', templet: Table.formatter.tool, operat: ['edit', 'delete'] }
                    ]
                ],
                page: {},
                done: function() {
                    //更多操作
                    layui.dropdown.render({
                        elem: '#dropdown-more',
                        data: [{
                            title: '设置正常',
                            templet: '<i class="iconfont icon-eye-line"></i>&nbsp;设置正常',
                            params:'status=1'
                        }, {
                            title: '设置禁用',
                            templet: '<i class="iconfont icon-eye-close-line"></i>&nbsp;设置禁用',
                            params:'status=0'
                        }],
                        click: function(obj) {
                            tableId = Table.init.table_render_id;
                            var ids = Table.api.selectedids(tableId);
                            if (ids.length <= 0) {
                                Toastr.error('请勾选需要操作的数据');
                                return false;
                            }
                            Yzn.api.ajax({ 
                                url: Table.init.multi_url, 
                                data: { id: ids, param: obj.params } 
                            }, function(data, ret) {
                                layui.table.reload(tableId);
                            });
                        }
                    });
                }
            });

            Table.api.bindevent();
        },
        add: function() {
            Controller.api.bindevent();
        },
        import: function() {
            Form.api.bindevent($("form.layui-form"), function(data, ret) {
                parent.layui.table.reload('currentTable');
                var index = parent.layer.getFrameIndex(window.name);
                parent.layer.close(index);
                return false;
            }, null, function() {
                var form = $(this);
                var formData = new FormData(form[0]);
                Yzn.api.ajax({
                    url: form.attr('action') || location.href,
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
                return false;
            });
        },
        edit: function() {
            Controller.api.bindevent();
        },
        api: {
            bindevent: function() {
                Form.api.bindevent($("form.layui-form"));
            }
        }
    };
    return Controller;
});
