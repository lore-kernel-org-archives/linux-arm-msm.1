Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442444;
	b=vRnyoOUJwZx6jflAg1LziVQdwjV1Z5h+4cSB/MgGQSyCxFino5YqBz6RoBXnQ4xc7G/h
	 uEiGK3f6ro0BIFppb/oONlvpfTgbn5rycaDsZx1XM12O55DxnTXSWHMaKy12pPmshUllF
	 ez/3otHUqMlCcoDA/vcpP3xp2g76rwtykYejJE80Okrf3o60f8lLhfqSdwgSL94sAIDDE
	 DQF3TaMrM3l0O3MHojQDoqBXIULNflbL/zTZVcBqp5gQz3gZr9s9HTeMC634ZZI/eVqhv
	 EF3MEqkh5QzPwLtgo8qGg50jyem5zeq7Tbb48AYuIEMMUx6aNapeMatoDAC7Pk+eR9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442444;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=afMNvajUc/QkCH7B5d6FLRmeyIgLqdpLjj0Rld9UmBU=;
	b=Bmrpw/RrWUbyAoDGIoOzWuPlwaAoBG+VwNBL5k0Snijgrz/MSr0qhqi8hqbbeCS/27vB
	 e5Q+zs/V81buBMww4AqKBNQB1k1nem9yJlAqttWoauveBafKJwpI9PwGOzwGCWDaSFKjF
	 BPGgeCxpa1WYLcnZS/sZqnITrK6MfoiC4CbMyPdP/2zcRZVhsJzVC9U6ceJbe01gNoQpC
	 pmSakKsfhoHwMn7/upIhjnk4KIWBbjSlqMzJFt0e2th+aXaxjenkFP5a1sZ00OcS3mTkX
	 kYP0ne12hVP3Q7zOK4yviaczG2kFagV5iwHEEE75mnix2VWrm2XYO843ogwvwbQnRQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nXKKVVMB;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58177606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 17:34:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58177606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nXKKVVMB
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55e299d4a83so2485821cf.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:34:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442442; x=1798047242; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=afMNvajUc/QkCH7B5d6FLRmeyIgLqdpLjj0Rld9UmBU=;
        b=nXKKVVMBvMNScjI+QIEOhX7Uqvm9TX6sp5bdvp+LCeUqFaif1lGP3/D64LGbLiFnsi
         0jdR02pTZGzI7nzYtzxyFozpKwFufRw0jNcYbAgUiiJkcV4n3TYFgEX7RT6e8zSzVn7c
         RzEoqx3yZ/Etn0mETfWpn35HNMB+qAJb9idVWn/zxdanq1k/wYxqtbPCoeEaaDFtFYBA
         QVfIKp77KKyGx0DM9DHWHlwlTM+0imUPaa1zPhzEs93DuNHKU484VzlET4+LkIihn/IP
         QIgDwGKD1lCKWS/FH3EbINoGJ0A0JOc2oxGT2LcaeC1u8CBsi72C9IKhnBIMuHYJ6iA5
         0CHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442442; x=1798047242;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=afMNvajUc/QkCH7B5d6FLRmeyIgLqdpLjj0Rld9UmBU=;
        b=GjYIfOOnxqfpGdSBJLR6CyvAbMNBSw9LA9aRFTP37Un4DswtpABOEiXvUIootT5R7U
         /7bo3Rej1Ql45/ESSEs7y30Ac6Mzs2ZMLkB5HyoggJ6we0ayEqgMoMVAVTyoHTreI19g
         Oa+fWnhlJxHtmU2oNJE18gB31l8pH0xH3gz0+R3OioGXjEY0oZJu6A8Zc9WiKZmyUHDj
         2x9crl6oNEN4cJg+uEmxTMITWfTUPtqR2eP1mXvRct+XiPK+n3pxjlEVqKFrSYDfpQKA
         vdcNicCvm5aaPPQAhmPPHlCCfZPytZs0YI83P5RqmougrSXqeupRJGEQPJXc5a/g8LgT
         Fd5Q==
X-Gm-Message-State: AB4q+uGALHbKpXvh+EVOf+KIRIIaL+IDKJ0ua2c+/Owkdklps38dGZ4l
	sUdQq9klVARM3W+lbPVG/mNv5FQcDc50Gp4sMrfo6gv2AS+JGq958cHG
X-Gm-Gg: AZFdTZeHIbA+3OiZFkJQ3X+JOc0jnYRB7pPoW3Q1avDlXpMJNbhBDfnxOBePrBqn+l9
	zePKVHe7T9QtRuIruIjpQifOWj1wcVz0V2avCRs0xfCb7pfup3zMx0a4Qj5MlNI9OOviXuphovv
	SNeHoB3jQxRTBosOzpu3HLyyjXj2CoHJO/JSholhGE8tlr8NTKJVFBmFo82zHcpnOTv7BtHc4YR
	j6qbKxWjrmYtAz75HgMMEPxsw1OqFkvz+Z+IOWnbmvw0R26tjqeyRB+NF0BqMkdObT2529DzBid
	kxF0eqxidywQWPBBnuk1XEiRiRYkIDwjbizg9evRyCjd4RXex2SPxMgYHLm9coidAgi6fSnW7EN
	yArm0kzihj1wdDIjFMg5dTQcK/UMHYA7OSasMBoBp/9DwzcGj0MS3p+9L35bpgOCItYsqQxKKzy
	CJ8fQIEsMJNoIBqHLI8MbFkyEAR8kLlyhTG49cqIb+jKoD4rF4r87VCvBdWAhHnXeg59yHUEfgM
	VxncRO5HAS29OalA8Jzxi5VPhtyl7dcdNQxTQMmbyIYnsWV4Y+02RLzTd5la9DcjXt7WS5904nW
	B3AuKCmRGqVZmOqWMxZh0GIsfFI59Sw3dWFzjwP6wl957thjUIOSCEGcgYNWLbKNR24RggSL6Hq
	XJYtM5Hb9o77psVRqCNE4EIhr9lZj2H3i
X-Received: by 2002:a05:6214:d87:b0:922:f0e7:5e5e with SMTP id 6a1803df08f44-924358100b4mr77908556d6.4.1797442442162;
        Wed, 16 Dec 2026 09:34:02 -0800 (PST)
Received: from [192.168.50.20] ([142.255.23.46])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d1b4bsm23142926d6.14.2026.12.16.09.34.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:34:01 -0800 (PST)
From: Connor Abbott <cwabbott0@gmail.com>
Subject: [PATCH 0/2] drm/msm: Add MSM_PARAM_GMEM_BASE_V2 to fix value
 returned to userspace
Date: Wed, 16 Dec 2026 12:32:50 -0500
Message-Id: <20261216-b4-msm-gmem-base-a7xx-v1-0-cbbab670f691@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBBG4auUWTuQibWiVxEXSfytI6RKpkqg9
 O5GXX6L9xYyFIXRsVuo4K2mj6lBNh2lW5hGsF6ayTs/iJeBY8/ZMo8ZmWMwcNjXyge3FRf7XRA
 kau2z4Kr19z2d/7ZXvCPN3xmt6wdWHh/OeQAAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797442441; l=2852;
 i=cwabbott0@gmail.com; s=20240426; h=from:subject:message-id;
 bh=52pLggaDIvU6/+OY4NyqT9Udwnaa1+eoGk4/cVTbUDA=;
 b=Pr/kRlEy3z0h4Fih4MpEjnkRpxTFN5TfD1Jcgk5pUVoq76OB7Ysp4cL4cDGMoQH8YFy/kuYyW
 ybT5ZnNSL19DyeAq1ms9W7p80YuyGWrH0c10LTLxD7RBzIAiG+T2r9i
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
Connor Abbott (2):
      drm/msm: Split GMEM base determination from programming
      drm/msm: Add MSM_PARAM_GMEM_BASE_V2

 drivers/gpu/drm/msm/adreno/a5xx_gpu.c   |  4 ++--
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c   | 16 ++++------------
 drivers/gpu/drm/msm/adreno/a8xx_gpu.c   |  7 ++-----
 drivers/gpu/drm/msm/adreno/adreno_gpu.c | 27 +++++++++++++++++++++++++--
 drivers/gpu/drm/msm/adreno/adreno_gpu.h |  2 ++
 include/uapi/drm/msm_drm.h              |  1 +
 6 files changed, 36 insertions(+), 21 deletions(-)
---
base-commit: b1aa8624ea18f29fee8ce2f343071d7f7563c54f
change-id: 20261216-b4-msm-gmem-base-a7xx-90310b45a1ec

Best regards,
--  
Connor Abbott <cwabbott0@gmail.com>

