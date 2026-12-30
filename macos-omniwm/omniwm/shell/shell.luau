-- Changes to OmniWM's default bar. Everything not listed keeps its default.
return {
    profiles = {
        default = {
            widgets = {
                -- The bell opens Apple's Notification Center, so OmniWM doesn't need Full Disk Access.
                notifications = { native = true },
            },
        },
    },
}
