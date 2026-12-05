@isTest
private class HearingConflictEngineTest {

    @isTest
    static void testDefaultPolicyIgnoresCancelledAndAdjourned() {

        // Load ignored statuses from Custom Metadata
        DefaultHearingConflictPolicy policy =
            new DefaultHearingConflictPolicy();

        // Verify the ignored statuses
        System.assertEquals(
            true,
            policy.isIgnoredStatus('Cancelled'),
            'Cancelled hearings should be ignored.'
        );

        System.assertEquals(
            true,
            policy.isIgnoredStatus('Adjourned'),
            'Adjourned hearings should be ignored.'
        );

        // Other statuses should not be ignored
        System.assertEquals(
            false,
            policy.isIgnoredStatus('Scheduled'),
            'Scheduled hearings should not be ignored.'
        );

        System.assertEquals(
            false,
            policy.isIgnoredStatus('Completed'),
            'Completed hearings should not be ignored.'
        );
    }

    @isTest
    static void testHearingConflictEngine() {

        // Create the concrete policy
        DefaultHearingConflictPolicy policy =
            new DefaultHearingConflictPolicy();

        // Pass the policy through the interface type
        HearingConflictEngine engine =
            new HearingConflictEngine(policy);

        // Verify scheduling decisions
        System.assertEquals(
            false,
            engine.canSchedule('Cancelled')
        );

        System.assertEquals(
            false,
            engine.canSchedule('Adjourned')
        );

        System.assertEquals(
            true,
            engine.canSchedule('Scheduled')
        );

        System.assertEquals(
            true,
            engine.canSchedule('Completed')
        );
    }
}