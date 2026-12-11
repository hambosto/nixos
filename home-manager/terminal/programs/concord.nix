{
  programs.concord = {
    enable = false;
    settings = {
      composer = {
        emojis_as_links = false;
      };

      credentials = {
        store = "plain";
      };

      display = {
        animate_previews = "always";
        attachment_viewer_quality = "original";
        circular_avatars = true;
        disable_image_preview = false;
        hour_format_24 = true;
        image_preview_quality = "balanced";
        image_protocol = "kitty";
        media_playback = true;
        show_avatars = true;
        show_custom_emoji = true;
        show_images = true;
      };

      notifications = {
        desktop_notifications = true;
      };

      presence = {
        share_rich_presence = true;
      };

      reactions = { };

      safety = {
        enabled = true;
      };

      translation = { };

      updates = {
        check_for_updates = false;
      };

      voice = {
        allow_microphone_transmit = false;
        microphone_sensitivity = -30;
        microphone_volume = 100;
        noise_suppression = true;
        push_to_talk = false;
        push_to_talk_shortcut = "F8";
        self_deaf = true;
        self_mute = true;
        voice_output_volume = 100;
      };
    };
  };
}
