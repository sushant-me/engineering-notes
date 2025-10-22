# Go context: cancellation, deadlines and the rules that matter (2025-10-22)

ctx, cancel := context.WithTimeout(parent, 3*time.Second)
defer cancel()

req, err := http.NewRequestWithContext(ctx, http.MethodGet, url, nil)
if err != nil {
    return err
}
resp, err := client.Do(req)
