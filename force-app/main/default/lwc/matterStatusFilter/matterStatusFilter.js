import { LightningElement } from 'lwc';

export default class MatterStatusFilter extends LightningElement {

    selectedStatus = 'All';

    options = [
        { label: 'All Matters', value: 'All' },
        { label: 'Open', value: 'Open' },
        { label: 'In Progress', value: 'In Progress' },
        { label: 'Closed', value: 'Closed' }
    ];

    handleChange(event) {
        this.selectedStatus = event.detail.value;

        this.dispatchEvent(
            new CustomEvent('statuschange', {
                detail: this.selectedStatus
            })
        );
    }
}