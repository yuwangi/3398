const Modal = {
    overlay: null,
    confirmCallback: null,

    init() {
        if (this.overlay) return;
        const html = `
            <div id="custom-modal-overlay" class="modal-overlay">
                <div class="modal-box">
                    <div id="modal-icon-el" class="modal-icon"></div>
                    <div id="modal-title-el" class="modal-title">确认操作</div>
                    <div id="modal-msg-el" class="modal-msg">确定要执行此操作吗？</div>
                    <div class="modal-btns">
                        <button id="modal-cancel-el" class="btn btn-ghost">取消</button>
                        <button id="modal-ok-el" class="btn btn-danger">确定</button>
                    </div>
                </div>
            </div>`;
        document.body.insertAdjacentHTML('beforeend', html);
        this.overlay = document.getElementById('custom-modal-overlay');
        document.getElementById('modal-cancel-el').onclick = () => this.close(false);
        document.getElementById('modal-ok-el').onclick = () => this.close(true);
        this.overlay.onclick = e => { if (e.target === this.overlay) this.close(false); };
    },

    open(opts) {
        this.init();
        document.getElementById('modal-title-el').textContent = opts.title || '系统提示';
        document.getElementById('modal-msg-el').textContent = opts.message || '';
        const ok = document.getElementById('modal-ok-el');
        const cancel = document.getElementById('modal-cancel-el');
        const icon = document.getElementById('modal-icon-el');
        ok.className = opts.isAlert ? 'btn btn-primary' : 'btn btn-danger';
        ok.textContent = opts.okText || '确定';
        cancel.style.display = opts.isAlert ? 'none' : 'inline-flex';
        icon.className = opts.isAlert ? 'modal-icon info' : 'modal-icon';
        icon.innerHTML = '';
        this.confirmCallback = opts.onConfirm;
        this.overlay.classList.add('active');
    },

    close(ok) {
        if (this.overlay) this.overlay.classList.remove('active');
        if (ok && this.confirmCallback) this.confirmCallback();
        this.confirmCallback = null;
    },

    alert(message, title) {
        this.open({ message, title: title || '系统提示', isAlert: true });
    },

    confirm(message, onConfirm, title) {
        this.open({ message, onConfirm, title: title || '操作确认', isAlert: false });
    },

    fillForm(data) {
        const populate = (obj) => {
            for (let key in obj) {
                let els = document.getElementsByName(key);
                if (els && els.length > 0) {
                    els[0].value = obj[key];
                }
            }
        };

        if (data instanceof DOMStringMap) {
            populate(data);
        } else {
            populate(data);
        }
        
        this.show('#crud-modal');
    },

    show(selector) {
        const el = document.querySelector(selector);
        if (el) el.classList.add('active');
    },

    hide(selector) {
        const el = document.querySelector(selector);
        if (el) el.classList.remove('active');
    },

    resetForm(formId) {
        const form = document.getElementById(formId);
        if (form) {
            form.reset();
            const actionInput = form.querySelector('[name=action]');
            if (actionInput) actionInput.value = 'add';
            const oldIdInputs = form.querySelectorAll('[name^=old]');
            oldIdInputs.forEach(input => input.value = '');
        }
    }
};

window.Modal = Modal;
