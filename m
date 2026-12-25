Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798242286;
	b=5sj9fd3+LP1kmlUn1poIQjqAXFmHTVTBIn/0OPEPhgoOdMR7gfJP6+nBxGtNcmrBM9OE
	 PsO0AMwgo+cgFsa9eyyh17XephCCAeqoUshp9IG+n3bG9dLFK00w0BOmkmk6Lp0r7OVWG
	 BiRhWKUZtr+lSehWhoIXV1iApyyol8A03jipOvD0GzQ126RhdnEqrE1l8Nrr6riy+8lG7
	 88dPzT1qg55FcWf1XfiqnH1f3vEdBHye0iHgsMgL/rVD6mx6AZgu9jK7d+QKGQHP/nfui
	 slWQ2tBRtHPUBI7+Od05BC9p1Ka5yGMk9Eor7z9IiTI3PoeIBbmhuSJQOI7CbaJ1t3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798242286;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yZFKSTdkoi3zAFyle729NYFsux0bNYVTFVMwI+Kgmyk=;
	b=HmBjUIk0xCJ47r+WRbhD79SzGw8istcxUJ78qrt6Yk0Jj8osl6VfJjgobQWhzogtzvCM
	 /KBxREhTSPhcgZ0hTp5gWhZV8oGTa8nUBfJrZlPuvDetezB91Qdmmbf5cgDIspcv2RehC
	 jLXI5UEYuB4oX6g0QwVxzMksJd8xGvaf/nGI7xjdikqSwNh5mK79R9cS4TssITAIn86Gt
	 3dkYAH2D4fVIjRjY//gnJ6QG6F5b7/1jkxxPdCju3B21cpmk9PZIo1d8etuMs1LAlgujV
	 6V13+91v3GVUnD8BQaKTGHr2dRt8knlxhyxm2nSeNBLCmwyqe2k6fVHyRah/rgreseg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FsHpXxJU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48A9E606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 23:44:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FsHpXxJU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8CF31F000DA;
	Fri, 25 Dec 2026 23:44:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798242286;
	bh=yZFKSTdkoi3zAFyle729NYFsux0bNYVTFVMwI+Kgmyk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FsHpXxJUBcfircbD9oC3/0PR9NXkMZiWkLkmtXo7ikN41MLOgOE2tiSQ+cgpFJpZO
	 IvOkXX9mAAt15Z7yLLXhFzM+bG/kAIqe2jFBjLjZMo/aZxGBNIYTt/HcmtRTXfHry8
	 ZsWELS35Y+YpFYLy8nE+Yt00UPZgvUE9/9jWykGUp5QyHiLEfVdhQkevIcB8AvRH0T
	 vPgqLgdQhedoToLzZfZlY7Wes+xa/CkfmBLNLbqdUzbO4IA8YSHc5zOE1bhvhG/9VP
	 iHpqP6h/LcubDZSpgCiGfsUq+VA/bJDXS2IFNNTxX5UxK5I7nMAkoiBppMLzZ11nhQ
	 A7pTOgVusEiHA==
Message-ID: <sashiko-outbox-288533@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 6/6] drm/msm/dp: dispatch native IRQ_HPD directly to
 msm_dp_irq_hpd_handle()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gianfranco Mariotti" <gianfranco.mariotti94@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261225232936.23323-7-gianfranco.mariotti94@gmail.com>
References: <20261225232936.23323-1-gianfranco.mariotti94@gmail.com>
 <20261225232936.23323-7-gianfranco.mariotti94@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 23:44:45 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/msm/dp: missing audio/sink cleanup on
  DS_PORT_STATUS_CHANGED
- [Medium] drm/msm/dp: missed sink cleanup when sink_count drops to zero
  during HPD
- [Medium] drm/msm/dp: unconditional LTTPR re-init on active link in
  IRQ_HPD
--

commit 26ceb96a9deedf80f581e0bbb2f381827a99d3a0
Author: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>

drm/msm/dp: dispatch native IRQ_HPD directly to msm_dp_irq_hpd_handle()

This commit dispatches DP_DP_IRQ_HPD_INT_MASK directly to
msm_dp_irq_hpd_handle() from the IRQ thread, removes the dead
ISR_IRQ_HPD_PULSE_COUNT check, and updates connector->status and
epoch_counter before sending a hotplug event.

> diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp=
/dp_display.c
> index db43777eaad9c..e66b462d30d61 100644
> --- a/drivers/gpu/drm/msm/dp/dp_display.c
> +++ b/drivers/gpu/drm/msm/dp/dp_display.c

[ ... ]

> @@ -556,35 +557,71 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_d=
isplay_private *dp)
>  	return msm_dp_hpd_unplug_handle_locked(dp);
>  }
> =20
> +static int msm_dp_display_handle_ds_port_status(struct msm_dp_display_pr=
ivate *dp)
> +{
> +	int rc =3D 0;
> +
> +	if (dp->link->sink_count) {
> +		rc =3D msm_dp_display_process_hpd_high(dp);

[Severity: Medium]
Can calling msm_dp_display_process_hpd_high() unconditionally here disrupt
an already active link when LTTPRs are present?

When a connected dock with an active link (link_ready is true) signals
DS_PORT_STATUS_CHANGED while sink_count stays non-zero, for example when
a second downstream monitor is plugged or unplugged, this runs
msm_dp_display_lttpr_init() -> drm_dp_lttpr_init().

Toggling LTTPRs to transparent mode and back to non-transparent mode on an
active link resets LTTPR state and drops link synchronization (DP 2.0
Section 3.6.7).

> +		if (!rc)
> +			return 0;
> +	}

[Severity: Medium]
Should this also check dp->link->sink_count before returning early?

If a downstream monitor unplugs from a branch device during the DDC EDID
read in msm_dp_display_process_hpd_high(), HPD stays high so rc remains 0,
while the subsequent msm_dp_link_process_request() updates both sink_count
and prev_sink_count to 0.

Skipping msm_dp_display_clear_downstream_sink() then lets
msm_dp_irq_hpd_handle() mark connector->status disconnected while leaving
stale EDID, a connected subconnector property, trained link_params, and
audio state behind.

> +
> +	msm_dp_display_clear_downstream_sink(dp);
> +
> +	return rc =3D=3D -ENOTCONN ? 0 : rc;
> +}

[Severity: Medium]
When sink_count stays non-zero across DS_PORT_STATUS_CHANGED, does
skipping msm_dp_display_clear_downstream_sink() leave stale downstream
sink and audio state behind?

If a dock or KVM switches from an audio-capable sink to a non-audio sink
while HPD stays high, msm_dp_display_process_hpd_high() overwrites
dp->audio_supported to false without notifying the HDMI audio codec of
disconnect.

On the next modeset or disable, msm_dp_display_audio_notify_disable() sees
audio_enabled still true, calls msm_dp_display_handle_plugged_change()
which skips drm_connector_hdmi_audio_plugged_notify() because
dp->audio_supported is false, and blocks for 5 seconds on dp->audio_comp.

Bypassing msm_dp_display_clear_downstream_sink() here also leaves
dp->panel->video_test set and keeps the previous sink's trained
dp->link->link_params in place to constrain msm_dp_display_mode_valid()
for the new sink.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225232936.2332=
3-1-gianfranco.mariotti94@gmail.com?part=3D6
