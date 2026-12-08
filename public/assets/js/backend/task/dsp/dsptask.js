define(['jquery', 'table', 'form', 'yzn'], function($, Table, Form, Yzn) {
    var Controller = {
        index: function() {
            Table.init = {
                table_elem: '#currentTable',
                table_render_id: 'currentTable',
                add_url: "task.dsp.dsptask/add",
                edit_url: "task.dsp.dsptask/edit",
                delete_url: "task.dsp.dsptask/del",
                multi_url: 'task.dsp.dsptask/multi',
            };

            Table.render({
                init: Table.init,
                toolbar: ['refresh', 'add', 'delete'],
                url: 'task.dsp.dsptask/index',      
                lineStyle: 'height: 45px;',
                cols: [
                    [
                        { type: 'checkbox', fixed: 'left' },
                        { field: 'id', width: 80, title: 'ID', fieldAlias: 'dsptask.id' },
                        { field: 'title', title: '标题', fieldAlias: 'dsptask.title', searchOp: 'like' },
                        { field: 'description', title: '说明', search: false, templet: function(d) {
                            return d.description ? (d.description.length > 50 ? d.description.substring(0, 50) + '...' : d.description) : '-';
                        }},
                        { field: 'upload_count', width: 120, title: '上传图片数量', fieldAlias: 'dsptask.upload_count', search: false },
                        { field: 'create_time', width: 160, title: '创建时间', fieldAlias: 'dsptask.create_time',  search: 'range', templet: Table.formatter.datetime },
                        { fixed: 'right', width: 150, title: '操作', templet: Table.formatter.tool, operat: ['edit', 'delete', 'status'] }
                    ]
                ],
                page: true,
                done: function() {
                    Table.api.bindevent();
                }
            });
        },
        add: function() {
            Controller.api.bindevent();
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
