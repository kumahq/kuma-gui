Feature: mesh / dataplanes / download-bundle

  Background:
    Given the CSS selectors
      | Alias           | Selector                                         |
      | detail-view     | [data-testid='data-plane-detail-tabs-view']      |
      | download-bundle | $detail-view .app-view-title-bar .actions button |
      | modal           | .k-modal                                         |
      | download        | $modal button[type='submit']                     |
    And the URL "/_kri/kri_dp_default_zone-1__test-dataplane_" responds with
      """
      body:
        name: test-dataplane
        kri: kri_dp_default_zone-1__test-dataplane_
        labels:
          kuma.io/display-name: test-dataplane
      """

  Scenario: The bundle includes the data plane configuration in the Kubernetes format
    When I visit the "/meshes/default/data-planes/kri_dp_default_zone-1__test-dataplane_/overview" URL
    And I click the "$download-bundle" element
    And I click the "$download" element
    Then the URL "/meshes/default/dataplanes/test-dataplane" was requested with
      """
      searchParams:
        format: kubernetes
      """
    And the "$detail-view" element exists but the "$modal" element doesn't exist
