Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241385;
	b=TKgHdXQxdvTIJ3zCZLlZ5GUGn4wcv5n3PHRd/2wDHfTWCft7RLeR5jleqaPVO3W0QUHF
	 NBLdO505RQ/j5Egz/TezYcNtsQWT5Fu3JZXL8xDlNAeeCBZ1L9SO1bXIijNuIMrX6qMpy
	 BOXWkh9T/eAe6Gd88hxn5mSY2fP57mDYLXN1EYAqws+R5f4nlwgDoR1SNLO++AqNPygsP
	 8LZCb1s3592nle/QcefupIyncPbO+pVZR3SuNXhRAUglMQPF1j3Y/F6e4tbctUjgpifGJ
	 ELHLYKh2sHTBe8DOISd05QrWIjcNIaX9Kz5Gn5d2GaCd/CKx739rLCqGIPkSX9Bs3NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AirZzyB4m7I7tkD3ShNDBHJhmMDWYQdKEaVN0Ww2KoQ=;
	b=dBAc7ccrbp676AB4SDnl+TLfbZmSV2STB6aBkdEs6L7mMOAMbf+sRiwVx7L9pBX1QSab
	 IH1uuKgP38QEeLZ7jslpwtrXoX6T3Musij8OXVLOY9cFnVEoM7uHOOI4wBvxTZlhWTqdP
	 LQ2WD5fewRuFPw0Jnv2k6HWtinCLOVV6otor13VP3s5aPbyMjlNNRqMW64FlCgZ6wWZ3T
	 gyhzhRKwYoHT77HNsPZ24m3kK0D7VGa0MraKKnxMquuyLPV/RhljtPFaU2imSLLaf87Kh
	 M7fg1nQgWn/L/kfLEObkBSfWWNg2yeBTu6IvBcArmNXE+mBrXs0KsANkQq0KdV9X9Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x89aDBo4;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 046B5606A31F
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 23:29:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 046B5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x89aDBo4
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so29674385e9.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 15:29:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798241383; x=1798846183; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AirZzyB4m7I7tkD3ShNDBHJhmMDWYQdKEaVN0Ww2KoQ=;
        b=x89aDBo4y8jotgwqC0e6jTEQW2XEZqnQjEupZebvqOeWv4iWhtLm/+5hc9a5J+Sf2O
         BgDEm4kSBCZAOyWMSqXL36n3HRe8qhNdhNLhrafuMnVRhbkpnFKFdRu37bOIFFhVXdJ7
         OoUrLs01uDtCIEdUElNxjgFK/GtI6LQ1x1S+PCmu5JRbkZ2+nVIvWpOT4D8dNDpkclvO
         ZupH3hW4uUPGqFddBHrW8foB4a/sVFsrVXNiqzYaYmsS//Sr/jmmDSqz6QJ6crFUzTPO
         04Ms3l/WcClWfsh/WzZNbI5Qt4Ag1KvvqCymSFylBMTIBYad7lqotLwO2dQppUusR04I
         JOEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241383; x=1798846183;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AirZzyB4m7I7tkD3ShNDBHJhmMDWYQdKEaVN0Ww2KoQ=;
        b=QrpaGAxD9JI7Ty6LB0r/ZYkDtjqGFQDiuKlptE9yI0TJzW+y9B73nsmknpzA0Y7zzJ
         AaxHS/m1mNFyxOjVEJbihY27qAQ7e88mVIXPcUaUTgHLHBCn1taswOc2+mRKI5iUm7NA
         Y2j/NlLyBbadInw4UeEDmh6nS1OfOUb4rzj4W8Q1TU0h/nH21R0XK3vVwu1MuL3bneMJ
         6EYRoWlqEOGnnn5IedvObggzo5cFJOb6Dp4/VfXVQeAGTeMkhc+6Xx/C/8lmypTfnk6F
         aPf2WCV1mVr2/3P7vf5MD3l98+iO4iWwKoiT0DdBYPMVSNH4UkQ+l0lmADQoFW8csmlM
         LjZw==
X-Forwarded-Encrypted: i=1; AL+hErEh9b+nOPQAEtU/n3QNh2eeg/84z0QT/n5AwB0CPJ2RNUV5Jt0K70D1Rq7bPlnBWdOk5gQSAosVZqjTwPsI@vger.kernel.org
X-Gm-Message-State: AB4q+uEAa1IlmPrHTxWrw9B3W4asKY0bLXXCXGt0J/D/JhcY5pnLE3Eq
	t1EsVe/EgwhTuiBePr8jmZOpTHkhBd+DC8MtNXGf6e9TRYK33Ht9s4o=
X-Gm-Gg: AZFdTZckp9nBHjmRN5fwBV3YmpnicX4ZB5gLwOZ5gZrU1IwsjvMilM+rsiMwMcMQ7ta
	nNuQEKhIQA14efznPblgoglR0ZmQfPMjjbBlE/BwnVw4RcQwnNigU2afhSTz6nqxcF1/N8//aBI
	wV3NO6IsotX1+MIutA64Ax65mPv/UUk4gropfdh59HIAt/d+qhVAE0Ohenir0CiLQBe5slGry2F
	a7BK+B+NC4WagKZVLP5Saf6IF6hcx5G7cGg94yJUW4dsJcKf6hxZ835F9bjIXxmfIRUOEKboeXO
	L7nxKN58fLhX2BFPdPSqdaRKCxmVj7tO3UTUpiwQF8BDAI9+AIl8RB7KmNUK4VcYr9TgyT0uM1l
	Yy03JPNDpDNMVjzH2jLQImEbMYXPMeseF0pNoozfctMlR1l60lXyR1qynH+8bs8ijC1papoWY13
	iHEE/SEz2yNLld3NjRvOJY8gh4FtKEoATSCdHuxMd+NtytISCvfjKtIexaO0kHdcvPV0xW7LEqi
	4krP8TK1NpMicwFhP/DXtgM/C1/YfZOd/Ec8uhQydzZjiien2lblt30hLFyE1/Y01MSX1W5+oxn
	SZqMjJEgkg4MpwNLKC6C6KZXwzJEmxmVfmLGxBX9g+Rye0B935TGvAxzE4WJty5VLRY4i1toK6U
	On6MXI8CzPqdOlmUpwQ==
X-Received: by 2002:a05:600c:4e0c:b0:4bd:d38b:41fb with SMTP id 5b1f17b1804b1-4bdd38b448cmr212117005e9.30.1798241383279;
        Fri, 25 Dec 2026 15:29:43 -0800 (PST)
Received: from gm-5411 ([193.207.99.255])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm517064325e9.14.2026.12.25.15.29.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 15:29:42 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jessica.zhang@oss.qualcomm.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
	Stephen Boyd <swboyd@chromium.org>,
	Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v4 0/6] drm/msm/dp: fix HPD state tracking, PHY lifecycle, and external/IRQ HPD
Date: Sat, 26 Dec 2026 00:29:30 +0100
Message-ID: <20261225232936.23323-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This is the second half of the DisplayPort hotplug and external-HPD fix
series (split from the 11-patch v3 submission as suggested by Jens
Glathe), based on "[PATCH v4 0/5] drm/msm/dp: fix link training, stream
state, and HPD IRQ deadlock".

It covers DP_SINK_COUNT tracking on non-branch monitors, HPD / AUX /
runtime-PM balance across plug/unplug/detect and branch dongles, keeping
the DP PHY initialized across link unprepare while a sink stays plugged
in, on-demand EDID re-reads after DRM_FORCE_OFF, guarding internal HPD
register checks on external-HPD platforms, and dispatching native
IRQ_HPD short pulses directly.

Changes in v4:
- Split out from v3 patches 6-11 and rebase onto msm-next (b1aa8624ea18)
  on top of part 1.
- Drop hunks already addressed in msm-next by commits c354a5ff0cef,
  316f1496d730, and 1356a1657bf6.
- Patch 2 (was 7): clear trained link_params on downstream sink
  teardown, re-check dp->plugged and sink_count before stream enable,
  hold dp->plugged_lock across the branch dongle disconnect check in
  msm_dp_bridge_hpd_notify(), and use async pm_runtime_put() on error
  paths holding dp->plugged_lock.
- Patch 3 (was 8): use upstream msm_dp_display->link_ready instead of
  adding dp->prepared, keep the eDP PHY initialized across unprepare,
  pulse phy_exit()/init() in msm_dp_ctrl_deinitialize_mainlink(), and
  unwind phy_power_on() if enabling mainlink clocks fails.
- Patch 5 (was 10): read internal HPD enablement and live status under
  aux->mutex via msm_dp_aux_get_hpd_status(), and also gate the
  internal-HPD fast path in msm_dp_display_is_dongle_plugged().
- Patch 6 (was 11): remove the dead ISR_IRQ_HPD_PULSE_COUNT branch from
  msm_dp_bridge_hpd_notify(), clean up downstream sink state on
  process_hpd_high() errors, and update connector->status and
  epoch_counter before sending hotplug events on DS_PORT_STATUS_CHANGED
  and DP_TEST_LINK_VIDEO_PATTERN.
- Link to v3: https://lore.kernel.org/r/20261202234640.9379-1-gianfranco.mariotti94@gmail.com

Changes in v3:
- Patch 1 (was 6): reset sink_count if process_hpd_high() fails.
- Patch 2 (was 7): re-run process_hpd_high() when plugged with
  sink_count == 0, check live sink_count on dongle unplug, and require
  dp->plugged in msm_dp_display_enable().
- Patch 3 (was 8): coordinate unprepare and unplug under
  dp->plugged_lock so phy_exit() is not called while powered on.
- Patch 5 (was 10): new patch guarding internal HPD status checks when
  external HPD is used.
- Link to v2: https://lore.kernel.org/r/20261127101417.24303-1-gianfranco.mariotti94@gmail.com

Changes in v2:
- Split v1 patch 7 into four focused patches (patches 1-4 here) and move
  the native IRQ_HPD patch to the end of the series.
- Link to v1: https://lore.kernel.org/r/20261121214105.32596-1-gianfranco.mariotti94@gmail.com

Tested on:
- QCS8275 (SECO F86 SMARC): 4-lane native DP with internal HPD.
- QCS6490 (SECO E81 SMARC): 2-lane and 4-lane DP over QMP combo PHY
  (internal HPD and GPIO HPD), and USB Type-C DP AltMode via
  pmic_glink_altmode.

Depends-on: <20261225232445.23102-1-gianfranco.mariotti94@gmail.com>
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>

Gianfranco Mariotti (6):
  drm/msm/dp: track DP_SINK_COUNT capability and sync prev_sink_count
  drm/msm/dp: fix HPD plugged, AUX gate, and runtime PM tracking
  drm/msm/dp: keep PHY initialized while plugged across link unprepare
  drm/msm/dp: re-read EDID on demand in get_modes when blob is missing
  drm/msm/dp: guard internal HPD state checks when external HPD is used
  drm/msm/dp: dispatch native IRQ_HPD directly to
    msm_dp_irq_hpd_handle()

 drivers/gpu/drm/msm/dp/dp_aux.c     |  25 ++-
 drivers/gpu/drm/msm/dp/dp_aux.h     |   1 +
 drivers/gpu/drm/msm/dp/dp_ctrl.c    |  69 +++---
 drivers/gpu/drm/msm/dp/dp_ctrl.h    |   1 -
 drivers/gpu/drm/msm/dp/dp_display.c | 333 +++++++++++++++++++---------
 drivers/gpu/drm/msm/dp/dp_link.c    |  26 ++-
 drivers/gpu/drm/msm/dp/dp_link.h    |   2 +
 drivers/gpu/drm/msm/dp/dp_panel.c   |  19 +-
 8 files changed, 329 insertions(+), 147 deletions(-)


base-commit: b1aa8624ea18f29fee8ce2f343071d7f7563c54f
prerequisite-patch-id: ff8f1facf50d942a4c877ea37f7eb3b3f42bb3ac
prerequisite-patch-id: 963107f3af14be379c7b8f369a94162d3a6fb419
prerequisite-patch-id: 3e763e31e8a6df9144c8833fa96b816f944ae49b
prerequisite-patch-id: a851ce24ce32eb023556c6d4783e1e469c515952
prerequisite-patch-id: b449a4d39b68aa5b75c2b711f843660155dc1824
-- 
2.50.1
