Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241978;
	b=xxeVoo1JU/twHIp+ItQjaf7JD9XN2/I8mAPtHQaZ1ikmw6aFaQZjPYvCAbisEl6dDU6T
	 oS12jHSGGelz43YDbu386m5sTKjy7zoeb86Rs/LolIwIlJWnm5s4RCzmTsi+mspW79ECk
	 kFKLnuY6/7/RnaQvpvoyUUt+FCRwsGZP3gOiYvGqOiYobRCAh+jqe3Tm5/zgE81WDu5+W
	 qD8/Uk2EP1qWZCkxMwr2lDpPSzvWsrdoJKea/3Wy+JDPYYPj2CEho+DGeoSe5IIwIpBEj
	 TOwGRQW91dbUC9wK19Y0slijijXR/COuBvUlPYHlQVfklZa54bXXdgMQmUbsMa4d0MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241978;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PDQPJP466R3ptFH1y1wANlMe6F1rDVX2ZrZanCTFz34=;
	b=tKvHA+qUfeotmrfc1Vbx/hO3QYGsMdr3H/kj97+LOLGj8eX05etQi2bM7SZ8bzscSn38
	 kGrXyAxzhr7DSWj43PRwU5a+iEHdwxBeVrCjeRgn5xFp41ccZBpkwsxFS/XUEfMtMGWj/
	 NOYn/oZVu5DpdBWEuEGnrcvxyLkzebJ9mYMoNhRdnVc00dLbEL6BpF5y3hxYN7H5RaQ+B
	 eskP5+li0W1x9IAlAwxxU5ruxGe6oRnJn/xgpRefgK3t2TG0y5SuH5/YQdMolLN2XfQY7
	 QHYZooDwzQdFtVmn2Jg7bJnD7RavBA/3CzlWq7EeO3yQoeCMrLHfEFGj+uxieg4PHtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mlNhv+X4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79F4E606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 23:39:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mlNhv+X4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 229B01F000D9;
	Fri, 25 Dec 2026 23:39:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798241978;
	bh=PDQPJP466R3ptFH1y1wANlMe6F1rDVX2ZrZanCTFz34=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mlNhv+X4VC5lDasn0ZeLbHQpdBVf+r9ybRF3bo2ra/uj6TchOg40/AEkg6Ci2BDxO
	 gpVPLaWdWE7S+jRww+19kAhFOL09MwO9/o//4C9qQKOMoXe2TwaT7X8ehaFiL248F3
	 QKcVw9I4TW8q5q3Y1FWDNrNb94paEC/vXyY9rcc7K9cMGUN971m+YSxHeZ5KIi354o
	 ClZ0Kfnd1zdBI9mT5b4rts3kQ3lcvDLKj9ksUUpKmjKCoeNmBV53K4LxY1SaaGk55z
	 6i1edpqxA8KXgEAge29zA7V8xWsOikbAe0R3qr4DJF3pdxI1jH1TnfBALw0xc+XYvg
	 wRmmN1YMMZKyg==
Message-ID: <sashiko-outbox-288525@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/5] drm/msm/dp: reinit video_comp and guard stream
 state on link maintenance
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gianfranco Mariotti" <gianfranco.mariotti94@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261225232445.23102-5-gianfranco.mariotti94@gmail.com>
References: <20261225232445.23102-1-gianfranco.mariotti94@gmail.com>
 <20261225232445.23102-5-gianfranco.mariotti94@gmail.com>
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
Date: Fri, 25 Dec 2026 23:39:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/msm/dp: missing stream, clock, and timeout guards in PSR
  path
--

commit be9ee963a06f90ee5e61e90849328bf015655e9c
Author: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>

drm/msm/dp: reinit video_comp and guard stream state on link maintenance

This commit tracks SST stream state in ctrl->stream_state, guards link
maintenance against inactive streams and MST mode, reinitializes
ctrl->video_comp before link maintenance and PSR exit, and serializes
stream and PSR transitions under dp->plugged_lock.

> diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp=
_ctrl.c
> index dd28a26300b9a..03e256a99e88b 100644
> --- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
> +++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c

[ ... ]

> @@ -2162,8 +2183,10 @@ void msm_dp_ctrl_set_psr(struct msm_dp_ctrl *msm_d=
p_ctrl,
>  		msm_dp_ctrl_psr_mainlink_enable(ctrl);
> =20
>  		msm_dp_ctrl_psr_exit(ctrl);
> +		reinit_completion(&ctrl->video_comp);
>  		msm_dp_write_link(ctrl, REG_DP_STATE_CTRL, DP_STATE_CTRL_SEND_VIDEO);
> -		msm_dp_ctrl_wait4video_ready(ctrl);
> +		if (!msm_dp_ctrl_wait4video_ready(ctrl))
> +			ctrl->stream_state[panel->stream_id] =3D DP_STREAM_ON;
>  		msm_dp_write_link(ctrl, REG_DP_STATE_CTRL, 0);
>  	}
>  }

[Severity: Medium]
Can the new reinit_completion(&ctrl->video_comp) and stream_state update he=
re
stall or corrupt ctrl->stream_state[] when PSR runs without an idle stream?

If PSR entry times out on ctrl->psr_op_comp, msm_dp_ctrl_set_psr() sends
PSR_EXIT and returns early without pushing idle or disabling the mainlink.
DRM still enters self-refresh, so the next PSR exit reinitializes video_comp
and stalls for 500 ms on a mainlink that never left video mode.

Neither msm_dp_display_set_psr() nor msm_dp_ctrl_set_psr() checks
active_stream_mask or ctrl->link_clks_on.  If msm_dp_display_enable() faile=
d,
PSR exit can still set DP_STREAM_ON on an inactive stream, and it persists
across teardown because msm_dp_ctrl_off_link() never clears stream_state[].

If msm_dp_display_prepare_link() failed, ctrl->link_clks_on is false and the
link_base accesses run unclocked.

Checking active_stream_mask in msm_dp_display_set_psr(), checking
link_clks_on and stream_state[] in msm_dp_ctrl_set_psr(), and clearing
stream_state[] in msm_dp_ctrl_off_link() would close these paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225232445.2310=
2-1-gianfranco.mariotti94@gmail.com?part=3D4
