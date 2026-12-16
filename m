Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443836;
	b=bXPyYKNgeljclzCkiQR2s7H785i93xV3ckDK2Ex4xLRN8htAZU0uQiR4Qv6s/lqjB8HY
	 pteZjELSx4/HJf3ibAke0rZKGTS8zLlDWSwPEYAmtmSM01gZoRWBPcxVt+OcSLq9ePQsx
	 l7H1ofOaDyyOp+VgZIPPwCuGxQ5FnDqrXk/xNA1ZQySBZ82Smekv/31ilmyhXI0TN/Vff
	 2EiUHYm5/5+pwlYogfFTOEnxeghU6mODSq834AIuwpNGaPG3Z49Ci9Tjukw3FY/xVRblU
	 3nI9sE43OgnSiAi/UsmcEnHMXfVt2ckCglNdr7kAV2bhBUEZ0H3G9c7AkGKWtEu6yiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=gR1oymNE85xwH8LN8VhT7D76z0QRZNy9tJYu1KPQadk=;
	b=29qqGbMXQEwWndL5Bzlp5/kpoJPjyXYqMCPJbkKv5AiOnixnTbV76Rp6LeAAA6XPYT2P
	 zSosAh1VmNX0olxqBwewSUsqAcZ5ZrP5yHAug8B+CE7S3On16Ppz8WsdA5yENXSHCUCRa
	 h5ESDLwDmuCrSlZeMnJMRXnl0fDcBTIfTFZxoF2Nsn4WXEzk0ILtwt5dxGrCIgm+h0m5O
	 gnd0vy4HBHRnnX7bCXqLqjYLhvuaKXqVjAac4rj4jhG1zMzBCSR+lyCS1i+qs95u+IDW0
	 V9TtZh11mgRfuvpZSrfk5h5psGJN2ZPRBoPaSvkHgnvTzLS3bvgovcBNBpE6zbNB+jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UIpDBOnO;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3994606A33B
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 17:57:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3994606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UIpDBOnO
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-93cd206e16aso26735785a.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:57:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797443835; x=1798048635; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gR1oymNE85xwH8LN8VhT7D76z0QRZNy9tJYu1KPQadk=;
        b=UIpDBOnO/WFaNru1q3u+RriUCgF6nng88ZraFUzaJhtz+GZwSSnDoChl/dfbeyCx9S
         LkNXg4efnuvjHr5bvYaovFuh5tB4VGNcofOPpOyXmyKUWCybC89yn5evJWOKLwjCwVso
         FX2PP1xDkQ9aW766fXR/FBI1aLaeLvKuQOPUXb9OrueIunS1w0p3ntmshLWU+7YugkNx
         +iJ4tIV1eAapDdSHf/k7ADBTc0RyrOUWkCuNfQcdi/iwReS5z8XUpknEJU2qG3w+1jCG
         FPAd4nF7aPbCfALDEvkRJG/Ouqtn5V7sHUXBv6A5Fab2uINAvy+USCbPoeoZ+GorpOwj
         u+xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797443835; x=1798048635;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gR1oymNE85xwH8LN8VhT7D76z0QRZNy9tJYu1KPQadk=;
        b=QVJ8NxoFHA90ZMEO10OHc8l6AL4plcg9UwLUtQaf57GokR4T5n7rbtC24Mnfc3XqxB
         XjzKgdeBvXRw0M6j92DpUE+Iu9JfnQT2mKk5ESR6ZpOFQRP59TWFWM6HEN6c4QG05+XD
         PCkdJTUAiX16pCTplDlFIrpA+vY+thhr9Vez+eh/lxAl6jvi7TzkN7a0qwxO1Z6PBKoI
         TVhurRl3SCU1Ddo8fgFHtosOKXmRTkM1/ixCNhnnUwYe/cwa0LLcvSStaEXLzCKmm92S
         8wbuPVBAYNDP0qc50DRitRA0vJaE4Qr7Su9FO/zONe4G5aFjmewAQl3bcDDzLz9d0ffU
         0zcw==
X-Gm-Message-State: AB4q+uFoFu5SoOcZz4gLD44qw/0y328dORuXpWkfxSjF7MAMRxXzucyA
	BishRL43/jcdeot6ej3azURBRpwbaFLAZExR6qYS9ZM2GtufQ/oPShdg
X-Gm-Gg: AZFdTZfXHKAOkTIq3y/+e2/WaG9E6oA5NGSoJN5O33pdO0tC9ke3WsXOB3+bsEdnPsR
	tzG2uIuGsE2Wo1b+aKjEyu9rzFBcIIYTzZLm5Xqm+D8QghsuUcUD0A3GVx27X8lCWwxmT65iMds
	ULw+4D2ZKCB7ZqqP8WXhEGy4rYba8PeINuvvKwSVV2qHvB76dSpogjsBfbRDNnfJ5phzTSrkSF/
	mcy/ie7Ze8g5atbTc8d/nAa7YF8y1JnWS7T0FAvMpCTH0zYywQCPUmOk8I5kZ6Q6Xg6JVyIfb72
	p/P74EF1KA0SRMoOXbD3G+DTosbL2dAL9G4en3wTjIlPfOg66vlshIwxYdtzdAI6lzjdvVo3cro
	5aWVDu7/I4JlxMjUVPfWAy6861/LBbEYwhNnKcaM+uZtHalIRxr122LyGz4uB0MicIUSwYlDDxL
	syr+HvympVldzKfWF97nxQmQJTc1oy5sr1kM6PS0rBbyhwetcIdBLr04Wh2L56csNBkGshWo3tb
	gJzXNVEAe7nEw6e/F5ZqRBWZNJiiVOnxHtlOzW/nTs1be1hxPBvrSXtxBACBoDezM9d3+zgPh2e
	tRRPNyAEcTu/4DeJ5e4GkSOVFbnRD6bMEp1HcCmw9WZgZRY2mhyptQKe0MvWWcleN8gKqoZqSEH
	FJ0yN4isDSQ==
X-Received: by 2002:a05:620a:a8c5:10b0:94a:ff6b:335e with SMTP id af79cd13be357-94d437f4151mr552002985a.2.1797443834641;
        Wed, 16 Dec 2026 09:57:14 -0800 (PST)
Received: from [192.168.50.20] ([142.255.23.46])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3df62fdbsm228915185a.8.2026.12.16.09.57.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:57:14 -0800 (PST)
From: Connor Abbott <cwabbott0@gmail.com>
Subject: [PATCH v2 0/2] drm/msm: Add MSM_PARAM_GMEM_BASE_V2 to fix value
 returned to userspace
Date: Wed, 16 Dec 2026 12:57:11 -0500
Message-Id: <20261216-b4-msm-gmem-base-a7xx-v2-0-2e079d2b7264@gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNQQ6CMBBFr0K6dkynYgmuvIdh0akD1FgwHSQYw
 t0FPIDLl7z//qyEU2BRl2xWiccgoe9WMIdM+dZ1DUO4r6yMNhYNWqAcokRoIkcgJwyumCYo9Qk
 15WeH7NW6fSWuw7R3b9WP5U0P9sMW24w2yNCnz3484ub9+xgRNHgiR7bQtS3x2kQXnkffR1Uty
 /IFfXYigswAAAA=
X-Change-ID: 20261216-b4-msm-gmem-base-a7xx-90310b45a1ec
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Connor Abbott <cwabbott0@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797443833; l=3097;
 i=cwabbott0@gmail.com; s=20240426; h=from:subject:message-id;
 bh=S233Mv3D+VwQkekrDRew58w5nAkMeKZcWTfCkxBOJcw=;
 b=K83tLeuvNYw0sOffNffmBKXzFvMVDPyvZTJy8EMpYYjo+/GKtzOsp4HQEKor6AKwBloSMS5g3
 XNH4zeY4JO4DnopRNOJJ6hFiu0f3SfooSPSn21RXJFaaXrx1BWtHKD/
X-Developer-Key: i=cwabbott0@gmail.com; a=ed25519;
 pk=dkpOeRSXLzVgqhy0Idr3nsBr4ranyERLMnoAgR4cHmY=

All modern Adreno GPUs have a "GMEM aperture" in UCHE. This is a
programmable region in UCHE where accesses are redirected to GMEM. The
kernel programs a base address for the aperture (the "GMEM base") and
communicates this to userspace via MSM_PARAM_GMEM_BASE.

Currently, we only use the GMEM aperture to read the contents of
attachments in GMEM as a texture (i.e. framebuffer fetch in GL or input
attachments in Vulkan). This uses a special tiling in the texture
descriptor, and it turns out that all the way since A650, this tiling
makes the HW bypass the GMEM aperture, and the base address of the
texture is reinterpreted as an offset in GMEM. We assumed this was only
true on A8xx when bringing up A8xx, but actually this has been broken
all the way since A650. On A650 (A6xx "gen 3") through A730 (A7xx "gen
1"), this was hidden because the kernel also started programming the
GMEM base to 0, but this changed back, with an offset of 16MB on newer
A7xx. We would've noticed the breakage then, but we forgot to change the
value returned by MSM_PARAM_GMEM_BASE and the kernel kept returning 0
even when it wasn't. The two bugs cancelled out and it happened to work.

This all fell apart with mesh shading, which uses GMEM with "normal"
loads and stores and therefore still uses the GMEM aperture. There may
be other cases we want to actually use the GMEM aperture in the future
too.

We can't just fix the value returned by the kernel, because Mesa before
this MR still relies on the wrong value being returned. We also don't
want to fix the value forever in Mesa. So we have to add a new
MSM_PARAM_GMEM_BASE_V2 param. If the kernel doesn't support it, we fix
it up in Mesa, after the change which makes us correctly ignore it for
textures. This is kinda ugly, but is the price of backwards
compatibility. At some point, Mesa can rely on a newer kernel and drop
support for MSM_PARAM_GMEM_BASE and the kludges for it.

This is the kernel half of the fix. The Mesa half is at [1].

[1] https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/47521

Signed-off-by: Connor Abbott <cwabbott0@gmail.com>
---
Changes in v2:
- Fix missing "return 0" (sashiko)
- Don't program GMEM aperture on GPUs where it is 0, following downstream
  (sashiko)
- Link to v1: https://patch.msgid.link/20261216-b4-msm-gmem-base-a7xx-v1-0-cbbab670f691@gmail.com

---
Connor Abbott (2):
      drm/msm: Split GMEM base determination from programming
      drm/msm: Add MSM_PARAM_GMEM_BASE_V2

 drivers/gpu/drm/msm/adreno/a5xx_gpu.c   |  4 ++--
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c   | 14 ++++----------
 drivers/gpu/drm/msm/adreno/a8xx_gpu.c   |  7 ++-----
 drivers/gpu/drm/msm/adreno/adreno_gpu.c | 28 ++++++++++++++++++++++++++--
 drivers/gpu/drm/msm/adreno/adreno_gpu.h |  2 ++
 include/uapi/drm/msm_drm.h              |  1 +
 6 files changed, 37 insertions(+), 19 deletions(-)
---
base-commit: b1aa8624ea18f29fee8ce2f343071d7f7563c54f
change-id: 20261216-b4-msm-gmem-base-a7xx-90310b45a1ec

Best regards,
--  
Connor Abbott <cwabbott0@gmail.com>

