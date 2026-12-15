<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <title>RDA - LMS</title>
        <%@include file="./JSPF/header.jsp" %>
        <link rel="stylesheet" type="text/css" href="files/css/dataTables.searchHighlight.css">
        <style>
            #tbll {
                border: 1px solid #d9e3e5;
            }

            #tbll thead th {
                padding: 13px 12px;
                color: #26474e;
                /* background-color: lavender;
                border-bottom: 2px solid #176b70; */
                font-weight: 600;
                vertical-align: middle;
                white-space: nowrap;
            }

            #tbll tbody > tr.odd > td {
                background-color: lavender;
            }

            #tbll tbody > tr.even > td {
                background-color: #fff;
            }

            #tbll tbody > tr > td {
                padding: 12px;
                border-color: #e1eaec;
                font-size: 0.92rem;
                vertical-align: middle;
            }

            #tbll tbody > tr:not(.child):hover > td {
                background-color: antiquewhite;
            }
        </style>
    </head>
    <body>
        <%@include file="./JSPF/loader.jsp" %>
        <div id="pcoded" class="pcoded">
            <div class="pcoded-overlay-box"></div>
            <div class="pcoded-container navbar-wrapper">
                <%@include file="./JSPF/navbar.jsp" %>
                <div class="pcoded-main-container">
                    <div class="pcoded-wrapper">
                        <%@include file="./JSPF/sidenav.jsp" %>
                        <div class="pcoded-content">
                            <div class="pcoded-inner-content">
                                <div class="main-body">
                                    <div class="page-wrapper">
                                        <div class="page-body">

                                            <div class="row" id="tableSection">
                                                <div class="col-lg-10 offset-lg-1 col-xl-10 offset-xl-1 col-12">
                                                    <div class="card">
                                                        <div class="card-header">
                                                            <h6>Letters</h6>
                                                            <div class="card-header-right">
                                                                <ul class="list-unstyled card-option">
                                                                    <li><i class="feather icon-maximize full-card"></i></li>
                                                                </ul>
                                                            </div>
                                                        </div>
                                                        <div class="card-block p-b-0">
                                                            <div class="table-responsive">
                                                                <table class="table table-hover table-bordered m-b-0" id="tbll" style="width: 1338px;" >
                                                                    <thead>
                                                                        <tr>
                                                                            <th>S/N</th>
                                                                            <th>Received Date</th>
                                                                            <th>Letter My No</th>
                                                                            <th>Address TO</th>
                                                                            <th>Subject</th>
                                                                            <th>Reply My No</th>
                                                                            <th>Sent By</th>
                                                                            <th>Reply</th>
                                                                            <!-- <th style="width:1px;">Action</th> -->
                                                                        </tr>
                                                                    </thead>
                                                                    <tbody>

                                                                    </tbody>
                                                                </table>
                                                            </div>
                                                        </div>
                                                        <div class="card-footer">
                                                            <div class="text-right">
                                                                <button id="addLetterBtn" class="btn btn-sm waves-effect waves-light btn-danger"><i class="icon feather icon-plus"></i>Add Letter</button>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>

                                            <div class="row" id="formSection" style="display: none">
                                                <div class="col-lg-8 offset-lg-2 col-12">
                                                    <div class="card">
                                                        <div class="card-header">
                                                            <h6>Save Letter</h6>
                                                            <div class="card-header-right">
                                                                <ul class="list-unstyled card-option">
                                                                    <li><i class="feather icon-x cls-card"></i></li>
                                                                </ul>
                                                            </div>
                                                        </div>
                                                        <div class="card-block p-b-0">
                                                            <form id="letterForm" enctype="multipart/form-data">
                                                            <div id="letterRecordMeta" class="row" style="display:none">
                                                                <div class="col-lg-6 col-12"><div class="form-group"><label>Letter Upload Date   </label><spam id="recordDate" class="form-control-plaintext" style="margin-left: 30px; color: darkblue;"></spam></div></div>
                                                                <div class="col-lg-6 col-12"><div class="form-group"><label>S/N</label><spam id="recordSno" class="text-danger font-weight-bold" style="margin-left: 30px; font-size:1.35rem; line-height:1.5"></spam></div></div>
                                                            </div>
                                                            <div class="row">
                                                                <div class="col-12 col-lg-12">
                                                                    <div class="row">

                                                                        <div class="col-12">
                                                                            <!-- <p class="text-muted">S/N is generated automatically when this letter is saved. Received date is recorded automatically.</p> -->
                                                                        </div>

                                                                        <div class="col-lg-6 col-12">
                                                                            <div class="form-group">
                                                                                <label for="addressTo">Address To<span class="text-danger">*</span></label>
                                                                                <select id="addressTo" class=""></select>
                                                                            </div>
                                                                        </div>
                                                                        <div class="col-lg-6 col-12">
                                                                            <div class="form-group">
                                                                                <label for="sentBy">Sent By<span class="text-danger">*</span></label>
                                                                                <select id="sentBy" class=""></select>
                                                                            </div>
                                                                        </div>
                                                                        <div class="col-lg-6 col-12">
                                                                            <div class="form-group">
                                                                                <label for="subject">Subject<span class="text-danger">*</span></label>
                                                                                <textarea id="subject" name="subject" class="form-control" required autocomplete="off"></textarea>
                                                                            </div>
                                                                        </div>
                                                                        <div class="col-lg-6 col-12">
                                                                            <div class="form-group">
                                                                                <label for="letterMyNo">Letter My No<span class="text-danger">*</span></label>
                                                                                <input id="letterMyNo" type="text" class="form-control" required maxlength="100" autocomplete="off">
                                                                            </div>
                                                                        </div>
                                                                        <div class="col-lg-6 col-12">
                                                                            <div class="form-group">
                                                                                <label for="documentDate">Letter Date<span class="text-danger">*</span></label>
                                                                                <input id="documentDate" type="date" class="form-control" required>
                                                                            </div>
                                                                        </div>
                                                                        <div class="col-lg-6 col-12" id="replyRequiredGroup" style="display:none">
                                                                            <div class="form-group">
                                                                                <label for="replyRequired">Reply Required?</label>
                                                                                <select id="replyRequired" class="form-control">
                                                                                    <option value="false">No</option>
                                                                                    <option value="true">Yes</option>
                                                                                </select>
                                                                            </div>
                                                                        </div>
                                                                        <div id="replyFields" class="row col-12" style="display:none">
                                                                            <div class="col-lg-6 col-12" id="actionTakenByGroup">
                                                                                <div class="form-group">
                                                                                    <label for="replyLetterMyNo">Reply Letter My No<span class="text-danger">*</span></label>
                                                                                    <input id="replyLetterMyNo" type="text" class="form-control" maxlength="100">
                                                                                </div>
                                                                            </div>
                                                                            <div class="col-lg-6 col-12">
                                                                                <div class="form-group">
                                                                                    <label for="replyDate">Reply Letter Date<span class="text-danger">*</span></label>
                                                                                    <input id="replyDate" type="date" class="form-control">
                                                                                </div>
                                                                            </div>
                                                                            <div class="col-12">
                                                                                <div class="form-group">
                                                                                    <label for="replyFile">Upload Reply Letter<span class="text-danger">*</span></label>
                                                                                    <input id="replyFile" type="file" class="form-control" accept=".pdf,.doc,.docx,.jpg,.jpeg,.png">
                                                                                </div>
                                                                            </div>
                                                                            <div class="col-lg-6 col-12">
                                                                                <div class="form-group">
                                                                                    <label for="actionTakenBy">Action By</label>
                                                                                    <select id="actionTakenBy" class="" multiple></select>
                                                                                </div>
                                                                            </div>
                                                                        </div>
                                                                        <div class="col-12">
                                                                            <div id="letterFileView" class="form-group" style="display:none"><label>Uploaded Letter</label><div><em><a id="letterFileLink" target="_blank" rel="noopener" style="color:mediumblue">Open uploaded letter</a></em></div></div>
                                                                            <div class="form-group">
                                                                                <label for="letterFile">Upload Letter<span class="text-danger">*</span></label>
                                                                                <input id="letterFile" type="file" class="form-control" accept=".pdf,.doc,.docx,.jpg,.jpeg,.png" required>
                                                                            </div>
                                                                        </div>
                                                                        <div class="col-12" id="replyFileView" style="display:none">
                                                                            <div class="form-group">
                                                                                <label>Uploaded Reply Letter</label>
                                                                                <div><em>
                                                                                    <a id="replyFileLink" target="_blank" rel="noopener" style="color:mediumblue">Open reply letter</a>
                                                                                </em>
                                                                                    </div>
                                                                            </div>
                                                                        </div>
                                                                        <div class="col-12" id="actionTakenByView" style="display:none">
                                                                            <div class="form-group"><label>Action By</label>
                                                                                <input id="actionTakenByText" class="form-control" readonly>
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            </form>
                                                        </div>
                                                        <div class="card-footer">
                                                            <div class="text-right">
                                                                <button id="saveBtn" class="btn btn-sm waves-effect waves-light btn-primary"><i class="icon feather icon-save"></i>Save</button>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>

                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <%@include file="./JSPF/scripts.jsp" %>
        <script type="text/javascript" src="files/js/slimselect.js"></script>
        <script type="text/javascript" src="files/js/jquery.highlight.js"></script>
        <script type="text/javascript" src="files/js/datatables.min.js"></script>
        <script type="text/javascript" src="files/js/sweetalert2.js"></script>
        <script type="text/javascript" src="files/js/func.js"></script>
        <script type="text/javascript" src="files/js/autoNumeric.js"></script>
        <script type="text/javascript" src="files/js/dataTables.responsive.min.js"></script>
        <script type="text/javascript" src="files/js/dataTables.searchHighlight.min.js"></script>
        <script>
            $.fn.dataTable.ext.errMode = 'none';

            const table = $('#tbll').DataTable({
                aLengthMenu: [[5, 10, 25, -1], [5, 10, 25, 'All']],
                pageLength: 10,
                processing: true,
                serverSide: true,
                searchHighlight: true,
                order: [[0, 'desc']],
                ajax: {
                    url: 'letter/letters',
                    contentType: 'application/json',
                    type: 'POST',
                    data: d => JSON.stringify(d),
                    error: xhr => console.error('Unable to load letters', xhr)
                },
                columns: [
                    { data: 'sno' },
                    { data: 'date' },
                    { data: 'letterMyNo' },
                    { data: 'addressTo' },
                    { data: 'subject' },
                    { data: 'replyMyNo' },
                    { data: 'sentBy' },
                    { data: 'reply' },
                    // { data: null, orderable: false, searchable: false, render: (data, type, row) =>
                    //     row.reply === 'Yes' && row.replyStatus === 'Not Replied'
                    //         ? '<button type="button" class="btn btn-sm btn-primary saveReply" data-id="' + row.id + '">Add Reply</button>'
                    //         : row.replyStatus === 'Replied' ? 'Replied' : '—'
                    // }
                ],"language": {
                    'loadingRecords': '&nbsp;',
                    'processing': '<div class="loader2"></div>'
                },"createdRow": function (row, data) {
                    $(row).css('cursor', 'pointer');
                    setTableStatus($(row).find('td').eq(7));
                }

            });

            function adjustLetterTable() {
                requestAnimationFrame(function () {
                    table.columns.adjust();
                    if (table.responsive && typeof table.responsive.recalc === 'function') {
                        table.responsive.recalc();
                    }
                });
            }

            function reloadLetterTable(resetPaging) {
                table.ajax.reload(adjustLetterTable, resetPaging);
            }

            function setTableStatus(td) {
                const status = $(td).text().trim();
                if (status.startsWith('Yes')) {
                    $(td).html('<label class="label label-success" style="white-space: nowrap">Yes</label>');
                } else if (status === 'No') {
                    $(td).html('<label class="label label-danger" style="white-space: nowrap">No</label>');
                }
            }

            function makeUserSelect(selector, placeholder, multiple) {
                const select = new SlimSelect({
                    select: selector,
                    placeholder,
                    showSearch: true,
                    searchHighlight: true,
                    closeOnSelect: !multiple,
                    allowDeselect: !multiple,
                    ajax: function (search, callback) {
                        fetch('letter/search-letter-users', {
                            method: 'POST',
                            body: new URLSearchParams({ search: search || '' })
                        }).then(response => response.json()).then(callback)
                          .catch(() => callback([]));
                    }
                });
                return select;
            }

            const addressToSelect = makeUserSelect('#addressTo', 'Select recipient', false);
            const sentBySelect = makeUserSelect('#sentBy', 'Select sender', false);

            function divisionSelect(selector, placeholder, multiple) {
                return new SlimSelect({
                    select: selector,
                    placeholder,
                    showSearch: true,
                    searchHighlight: true,
                    closeOnSelect: !multiple,
                    allowDeselect: !multiple,
                    ajax: function (search, callback) {
                        fetch('letter/search-division-users', {
                            method: 'POST',
                            body: new URLSearchParams({search: search || ''})
                        }).then(response => {
                            if (!response.ok) throw new Error('Action By lookup failed: ' + response.status);
                            return response.json();
                        }).then(callback).catch(error => {
                            console.error('Unable to search Action By designations', error);
                            callback([]);
                        });
                    }
                });
            }
            const actionTakenBySelect = divisionSelect('#actionTakenBy', 'Select action owners', true);
            let letterFormMode = 'create';
            let currentLetterId = null;
            let currentReplyAlreadySaved = false;

            $('#addLetterBtn').on('click', function () {
                clearForm();
                setLetterFormMode('create');
                const today = new Date();
                $('#documentDate').val(today.getFullYear() + '-' + String(today.getMonth() + 1).padStart(2, '0') + '-' + String(today.getDate()).padStart(2, '0'));
                $('#tableSection').hide();
                $('#formSection').fadeIn();
            });

            $('.cls-card').on('click', function () {
                $('#formSection').hide();
                $('#tableSection').fadeIn();
                adjustLetterTable();
            });

            $('#replyRequired').on('change', function () {
                const needsReply = this.value === 'true';
                if (letterFormMode === 'create') {
                    $('#replyFields').hide();
                    return;
                }
                $('#replyFields').toggle(needsReply);
                if (letterFormMode === 'view' && !currentReplyAlreadySaved) {
                    $('#replyRequired').prop('disabled', false);
                    $('#replyLetterMyNo, #replyDate').prop('readonly', false).prop('required', needsReply);
                    $('#replyFile').prop('disabled', !needsReply).prop('required', needsReply).closest('.form-group').toggle(needsReply);
                    $('#actionTakenBy').prop('disabled', !needsReply);
                    if (needsReply) actionTakenBySelect.enable();
                    else actionTakenBySelect.disable();
                    $('#actionTakenByGroup').toggle(needsReply);
                    $('#saveBtn').toggle(true);
                }
            });

            $('#saveBtn').on('click', function () {
                if (letterFormMode === 'view') {
                    const replyRequired = $('#replyRequired').val() === 'true';
                    const formData = new FormData();
                    formData.append('replyRequired', String(replyRequired));
                    if (replyRequired) {
                        const actionOwners = actionTakenBySelect.selected() || [];
                        if (!$('#replyLetterMyNo').val().trim() || !$('#replyDate').val() || !$('#replyFile')[0].files[0] || !actionOwners.length) {
                            Swal.fire('Required fields', 'Enter the reply number and date, upload the reply letter, and select Action By.', 'warning');
                            return;
                        }
                        formData.append('replyLetterMyNo', $('#replyLetterMyNo').val().trim());
                        formData.append('replyDate', $('#replyDate').val());
                        formData.append('replyFile', $('#replyFile')[0].files[0]);
                        actionOwners.forEach(id => formData.append('actionTakenBy', id));
                    }
                    fetch('letter/letters/' + currentLetterId + '/reply-decision', {method: 'POST', body: formData})
                        .then(async response => {
                            const result = await response.json();
                            if (!response.ok) throw new Error(result.message || 'Could not update reply details.');
                            return result;
                        })
                        .then(result => {
                            Swal.fire('Updated', result.message, 'success');
                             $('#formSection').stop(true, true).hide();
                            $('#tableSection').stop(true, true).show();
                            reloadLetterTable(true);
                            // table.ajax.reload();
                            // $('#formSection').hide();
                            // $('#tableSection').fadeIn();
                            return fetch('letter/details/' + currentLetterId)
                                .then(response => {
                                    if (!response.ok) throw new Error('The reply was saved, but the updated details could not be reloaded.');
                                    return response.json();
                                })
                                .then(details => {
                                    currentReplyAlreadySaved = !!details.replyFileUrl;
                                    $('#replyRequired').val(details.replyRequired ? 'true' : 'false');
                                    $('#replyFields').toggle(!!details.replyRequired);
                                    $('#replyLetterMyNo').val(details.replyLetterMyNo || '');
                                    $('#replyDate').val(toDateInputValue(details.replyDate));
                                    populateActionBy(details);
                                    $('#replyFileView').toggle(!!details.replyFileUrl);
                                    if (details.replyFileUrl) $('#replyFileLink').attr('href', details.replyFileUrl);
                                    setLetterFormMode('view');
                                    $('#replyRequiredGroup').show();
                                    $('#actionTakenByGroup').toggle(!!details.replyRequired);
                                    $('#replyRequired').prop('disabled', true);
                                    $('#replyLetterMyNo, #replyDate').prop('readonly', true);
                                    $('#replyFile').prop('disabled', true).prop('required', false).closest('.form-group').hide();
                                    $('#actionTakenBy').prop('disabled', true);
                                    actionTakenBySelect.disable();
                                    $('#saveBtn').hide();
                                    // $('#formSection').fadeIn();
                                    // $('#tableSection').hide();
                                });
                        })
                        .catch(error => Swal.fire('Error', error.message, 'error'));
                    return;
                }
                const form = $('#letterForm')[0];
                if (!form.reportValidity()) return;
                if (!addressToSelect.selected() || !sentBySelect.selected()) {
                    Swal.fire('Required fields', 'Choose both Address To and Sent By.', 'warning');
                    return;
                }

                const formData = new FormData();
                formData.append('addressTo', addressToSelect.selected());
                formData.append('sentBy', sentBySelect.selected());
                formData.append('subject', $('#subject').val().trim());
                formData.append('letterMyNo', $('#letterMyNo').val().trim());
                formData.append('documentDate', $('#documentDate').val());
                formData.append('letterFile', $('#letterFile')[0].files[0]);

                Swal.fire({
                    title: 'Save this letter?',
                    text: "Designation Will be saved and you won't be able to revert this!",
                    icon: 'warning',
                    showCancelButton: true,
                    confirmButtonColor: '#3085d6',
                    cancelButtonColor: '#d33',
                    confirmButtonText: 'Yes, Continue!',
                    showLoaderOnConfirm: true,
                    searchHighlight: true,
                    preConfirm: () => fetch('letter/save-letter', { method: 'POST', body: formData })
                        .then(async response => {
                            const result = await response.json();
                            if (!response.ok) throw new Error(result.message || 'Could not save the letter.');
                            return result;
                        })
                        .catch(error => Swal.showValidationMessage(error.message)),
                    allowOutsideClick: () => !Swal.isLoading()
                }).then(result => {
                    if (result.value) {
                        $('#formSection').stop(true, true).hide();
                        $('#tableSection').stop(true, true).show();
                        reloadLetterTable(true);
                        Swal.fire('Saved', result.value.message || 'Letter saved successfully.', 'success');
                    }
                });
            });

            $('#tbll').on('click', '.saveReply', function () {
                const letterId = $(this).data('id');
                Swal.fire({
                    title: 'Save Reply Letter',
                    html: '<input id="swalReplyNo" class="swal2-input" placeholder="Reply Letter My No" required>' +
                          '<label for="swalReplyDate">Reply Letter Date</label>' +
                          '<input id="swalReplyDate" type="date" class="swal2-input">' +
                          '<label for="swalActionBy">Action By</label>' +
                          '<select id="swalActionBy" class="form-control" multiple></select>' +
                          '<label for="swalReplyFile">Reply Letter File</label>' +
                          '<input id="swalReplyFile" type="file" class="swal2-file" accept=".pdf,.doc,.docx,.jpg,.jpeg,.png" required>',
                    showCancelButton: true,
                    confirmButtonText: 'Save Reply',
                    showLoaderOnConfirm: true,
                    didOpen: () => {
                        fetch('letter/search-division-users', {method: 'POST', body: new URLSearchParams({search: ''})})
                            .then(response => response.json())
                            .then(options => {
                                const select = Swal.getPopup().querySelector('#swalActionBy');
                                options.forEach(option => select.add(new Option(option.text, option.value)));
                            });
                    },
                    preConfirm: () => {
                        const popup = Swal.getPopup();
                        const replyNo = popup.querySelector('#swalReplyNo').value.trim();
                        const replyFile = popup.querySelector('#swalReplyFile').files[0];
                        if (!replyNo || !replyFile) {
                            Swal.showValidationMessage('Enter the reply number and select the reply file.');
                            return false;
                        }
                        const formData = new FormData();
                        formData.append('replyLetterMyNo', replyNo);
                        formData.append('replyDate', popup.querySelector('#swalReplyDate').value);
                        Array.from(popup.querySelector('#swalActionBy').selectedOptions)
                            .forEach(option => formData.append('actionTakenBy', option.value));
                        formData.append('replyFile', replyFile);
                        return fetch('letter/letters/' + letterId + '/reply', { method: 'POST', body: formData })
                            .then(async response => {
                                const result = await response.json();
                                if (!response.ok) throw new Error(result.message || 'Could not save reply letter.');
                                return result;
                            })
                            .catch(error => Swal.showValidationMessage(error.message));
                    },
                    allowOutsideClick: () => !Swal.isLoading()
                }).then(result => {
                    if (result.value && result.value.status === 200) {
                        Swal.fire('Saved', result.value.message, 'success');
                        reloadLetterTable(false);
                    }
                });
            });

            function escapeHtml(value) {
                return String(value == null ? '' : value).replace(/[&<>"']/g, function (character) {
                    return {'&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;'}[character];
                });
            }

            function toDateInputValue(value) {
                if (!value) return '';
                if (Array.isArray(value) && value.length >= 3) {
                    return String(value[0]).padStart(4, '0') + '-' + String(value[1]).padStart(2, '0') + '-' + String(value[2]).padStart(2, '0');
                }
                const text = String(value);
                if (/^\d{4}-\d{2}-\d{2}$/.test(text)) return text;
                const parsed = new Date(value);
                return Number.isNaN(parsed.getTime()) ? '' : parsed.toISOString().slice(0, 10);
            }

            $('#tbll tbody').on('click', 'tr', function (event) {
                clearForm();
                if ($(event.target).closest('button, a').length) return;
                const row = table.row(this).data();
                if (!row) return;
                fetch('letter/details/' + row.id)
                    .then(response => {
                        if (!response.ok) throw new Error('Could not load letter details.');
                        return response.json();
                    })
                    .then(details => {
                        clearForm();
                        currentLetterId = details.id;
                        currentReplyAlreadySaved = !!details.replyFileUrl;
                        setLetterFormMode('view');
                         $('#recordSno').text(details.sno || '');
                        $('#recordDate').text(toDateInputValue(details.receivedDate));
                        $('#letterRecordMeta').show();
                        addressToSelect.setData([{value: String(details.addressToId || ''), text: details.addressTo || ''}]);
                        addressToSelect.set(String(details.addressToId || ''));
                        sentBySelect.setData([{value: String(details.sentById || ''), text: details.sentBy || ''}]);
                        sentBySelect.set(String(details.sentById || ''));
                        $('#subject').val(details.subject || '');
                        $('#letterMyNo').val(details.letterMyNo || '');
                        $('#documentDate').val(toDateInputValue(details.documentDate));
                        $('#replyRequired').val(details.replyRequired ? 'true' : 'false');
                        $('#replyFields').toggle(!!details.replyRequired);
                        $('#replyRequiredGroup').show();
                        $('#replyLetterMyNo').val(details.replyLetterMyNo || '');
                        $('#replyDate').val(toDateInputValue(details.replyDate));
                        populateActionBy(details);
                        $('#letterFileLink').attr('href', details.letterFileUrl || '#');
                        $('#letterFileView').toggle(!!details.letterFileUrl);
                        $('#replyFileView').toggle(!!details.replyFileUrl);
                        if (details.replyFileUrl) $('#replyFileLink').attr('href', details.replyFileUrl);
                        $('#actionTakenByView').hide();
                        $('#actionTakenByGroup').toggle(!!details.replyRequired);
                        if (!details.replyFileUrl) {
                            $('#replyRequired').prop('disabled', false);
                            $('#saveBtn').show().text('Update Letter');
                        }
                        if (details.replyRequired && !details.replyFileUrl) {
                            $('#replyFile').prop('disabled', false).prop('required', true).closest('.form-group').show();
                            $('#actionTakenBy').prop('disabled', false);
                            actionTakenBySelect.enable();
                            $('#actionTakenByGroup').show();
                            $('#replyLetterMyNo, #replyDate').prop('readonly', false).prop('required', true);
                            $('#replyRequired').prop('disabled', false);
                            $('#saveBtn').show().text('Update Letter');
                        }
                        if (!details.replyFileUrl) $('#replyFileView').hide();
                        $('#saveBtn').toggle(!details.replyFileUrl);
                        $('#formSection').fadeIn();
                        $('#tableSection').hide();
                    })
                    .catch(error => Swal.fire('Error', error.message, 'error'));
            });

            if (new URLSearchParams(window.location.search).get('new') === '1') {
                $('#addLetterBtn').trigger('click');
            }

            function clearForm() {
                currentLetterId = null;
                currentReplyAlreadySaved = false;
                $('#letterForm')[0].reset();
                $('#recordSno, #recordDate').text('');
                addressToSelect.setData([]);
                sentBySelect.setData([]);
                actionTakenBySelect.set([]);
                actionTakenBySelect.setData([]);
                $('#letterRecordMeta, #letterFileView, #replyFileView, #actionTakenByView').hide();
                $('#replyRequiredGroup').hide();
                $('#replyFields').hide();
                $('#replyLetterMyNo, #replyDate, #replyFile').prop('required', false);
                $('#formSection').find('select').each(function () {
                    if ($(this).data('select')) {
                        if ($(this).data('select').ajax) {
                            $(this).data('select').data.data = [];
                        }
                        $(this).data('select').set('');
                    }
                });
            }

            function populateActionBy(details) {
                const options = details.actionTakenByOptions || [];
                actionTakenBySelect.set([]);
                actionTakenBySelect.setData(options);
                actionTakenBySelect.set((details.actionTakenByIds || []).map(String));
                $('#actionTakenByView').hide();
            }

            function setLetterFormMode(mode) {
                letterFormMode = mode;
                const readOnly = mode === 'view';
                $('#letterForm input:not([type=file])').prop('readonly', readOnly);
                $('#letterForm textarea').prop('readonly', readOnly);
                $('#addressTo, #sentBy, #replyRequired, #actionTakenBy').prop('disabled', readOnly);
                if (readOnly) {
                    addressToSelect.disable();
                    sentBySelect.disable();
                    actionTakenBySelect.disable();
                } else {
                    addressToSelect.enable();
                    sentBySelect.enable();
                    actionTakenBySelect.enable();
                }
                $('#actionTakenBy').prop('disabled', readOnly);
                $('#actionTakenByGroup').toggle(!readOnly);
                $('#letterFile, #replyFile').prop('disabled', readOnly).closest('.form-group').toggle(!readOnly);
                $('#saveBtn').toggle(!readOnly);
                $('#replyRequiredGroup').toggle(mode === 'view');
                $('.card-header h6').text(readOnly ? 'Letter Details' : 'Save Letter');
            }

        </script>
    </body>
</html>
