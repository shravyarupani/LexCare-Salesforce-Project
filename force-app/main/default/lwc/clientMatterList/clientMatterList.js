import { LightningElement, api, wire } from 'lwc';

import { refreshApex } from '@salesforce/apex';

import getMattersForClient
    from '@salesforce/apex/MatterService.getMattersForClient';

export default class ClientMatterList extends LightningElement {

    @api recordId;

    matters = [];
    isLoading = true;
    errorMessage;

    selectedStatus = 'All';
    wiredMattersResult;

    @wire(getMattersForClient, { clientId: '$recordId' })
    wiredMatters(result) {

        this.wiredMattersResult = result;

        const { data, error } = result;

        if (data) {
            this.matters = data.map(matter => ({
                ...matter,
                recordUrl: '/' + matter.Id
            }));

            this.errorMessage = undefined;
            this.isLoading = false;

        } else if (error) {
            this.matters = [];
            this.errorMessage = 'Unable to load Legal Matters.';
            this.isLoading = false;
        }
    }

    // Receive the selected status from the child component
    handleStatusChange(event) {
        this.selectedStatus = event.detail;
    }

    // Display only matching matters
    get filteredMatters() {

        if (this.selectedStatus === 'All') {
            return this.matters;
        }

        return this.matters.filter(
            matter => matter.Matter_Status__c === this.selectedStatus
        );
    }

    // Refresh the latest data from Salesforce
    async handleRefresh() {

        this.isLoading = true;

        try {
            await refreshApex(this.wiredMattersResult);
        } catch (error) {
            this.errorMessage = 'Unable to refresh Legal Matters.';
        } finally {
            this.isLoading = false;
        }
    }

    get totalCount() {
        return this.matters.length;
    }

    get openCount() {
        return this.matters.filter(
            matter => matter.Matter_Status__c !== 'Closed'
        ).length;
    }

    get closedCount() {
        return this.matters.filter(
            matter => matter.Matter_Status__c === 'Closed'
        ).length;
    }

    get hasAnyMatters() {
        return this.matters.length > 0;
    }

    get hasFilteredMatters() {
        return this.filteredMatters.length > 0;
    }

    get showEmptyState() {
        return !this.isLoading &&
            !this.errorMessage &&
            this.matters.length === 0;
    }

    get showNoFilterResults() {
        return !this.isLoading &&
            this.matters.length > 0 &&
            this.filteredMatters.length === 0;
    }
}