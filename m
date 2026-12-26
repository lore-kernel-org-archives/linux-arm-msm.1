Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798277705;
	b=l77X4erF7N4T1CwiRsfV2xFiimKBO6LGPefpAv2b2gdiw/091CIPSwTJTDdmLmEAsLAP
	 c2uqg/5J1+5xS3dvstLyFrP2Ph7r07hdUHm9PZbkP4ufaV1lKfRunKUhwM0YNtYq6EI6c
	 4OpsxxkNqWEL0Bd9VFTfvhsxqirVY2czqtwTCzVttBWAP9Q9HzPcSx4oMY4c6Zio4DndM
	 yGpDD7RjRS80FUShMvW8bwsLThaH2RjeHbAxUu4C/6glLx1yXWnBd7wnJEr17ESL5I8HY
	 ZMZNp+LbgGZw9odNsTvkO80XBFyHCK2tRC3sed8/EFQctWXecdtSziVLhKFbzZcFieg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798277705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QEUIo9BRqNZvDr+BjapGYTOQ593EFgMxfanuhJq69rQ=;
	b=2P4doZXEvjuivSzWknYqoFPNHe++NsWP0+nYLtw1DLml47XsdY1iX+CbIFbNCTL8UQBO
	 Ghy588kiaITYGKWyMNBoCrYMc37YCcsan9ZZaA3qkLi3P3ue9vKI0louqH4QB/9U/HMup
	 MeVk8dWl5dUHFqPjgOwq3dD1qYN0/mZNSsgxG/CFuEzqf3gZU1QBn/EolJKCjfX+NLg69
	 374vaxL8sujZLyRKuNuiyiUDvp1URix6WNpaQS51/JhcijLDIGgr2QFAQMXgVwCNmIWq9
	 Ssci5oGQk488VbVWFaDFvct4CxUr+cTuC8ytx92MUoNZYVORnefOc6yEkT4bUs0u2ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=mswin.me;
	spf=none smtp.mailfrom=mswin.me;
	dkim=pass header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ExfDW5yc;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13946606A31F
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 09:35:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13946606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=mswin.me
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mswin.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ExfDW5yc
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5588e01920so636355566b.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 01:35:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1798277703; x=1798882503; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QEUIo9BRqNZvDr+BjapGYTOQ593EFgMxfanuhJq69rQ=;
        b=ExfDW5ycSCkpnRikmFE4AU/1uw2XrRotcrQKhSkcQhFVAUcPNDVGD4OT2SuKF7+OSK
         VSZAIy2+37UKsICl9lXQmEtGJf+eQ5jEGjLke6IfJ8kTlqzqtMLAZG7wxm7bTo8vDjvz
         sJajJmGzLDttlOLFwPKH/w1yTpcZdNtkIT+Rze71wxV0jw/cGyWk9VrnNiFZB0orckvx
         jL1b8wzZ5p6Tno0owGjuOIom22nGPzc42iml/0DzENkyKbb3s1pIR8jQkoWKoLTIAYO/
         oK/ksKwYP38gFqkIxzk60p3K+wDCD6Gh8RbELAYDfpHIftqU9s3Bf2G1OeaskVgIUjLX
         fPqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798277703; x=1798882503;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QEUIo9BRqNZvDr+BjapGYTOQ593EFgMxfanuhJq69rQ=;
        b=xwc9Fvb0neSAISkDumTzwa5gWOK+pUMOwWLmC+rXNsqpRW3Tsml5D1OQ8najUf6ZCR
         FWI7IGDDirzoERyIVrh7qQ3qJ4Fri4Z7EPOVbRrF0ZG+5DsOWeqBiKyMXVgthWjuuI32
         h17yuLjhAwQprVi6zJbzlCed9NikTOOSBngBlRCEpcfRhKu3rxsVqtR+PUoVwobOWhXQ
         iIC+fgC1F1445IeN54m9VSASo1SZzm4umHvxE1Ffogw7BPo3j8iAxrlI51aevNeaEeKA
         9IfeH1uVw1qgDHiP2iRqawhneJLXNNHyRkB2RIGVcBemGF76IyN0Gca1K0V8fD6yvgKZ
         kKVQ==
X-Forwarded-Encrypted: i=1; AL+hErFCnrhiP3ddM3lu5UOvfPCR5qTB+x7iy+G+bHo/R2ovaSRDXBTZyuAHU84V9khmfRcOq9XUVKeyMbcLrJs4@vger.kernel.org
X-Gm-Message-State: AB4q+uFbEV3x4kmOftPI8dD8nAeHGqlH6rx47z/LcH82ivTRSP2m6A/f
	tqdHWm1f5nmVeVeqrTc8aLawu4rKnY3KaThhChxd5hr5EG4mPxNjVmoktBbWg7Vnmh0=
X-Gm-Gg: AZFdTZfyJ9Gs7cBvUownXs46zWXGbpE27kfl5lboA/wi3hybwVgWXw24eOoZrbzmZjm
	FT8/FPDgUgikWDlTI7D24vlkefOzUqQDqpjhLqzcisNk9KQeNhYNuU9M34mmbvBfS95RCVaqIbo
	mTAGKRtc7dw3KBFkGE7IO6Gz+v9lXnEhQVquaMlWn2A+BssQwemWkh4rO/6Te4DowpbajUp6G+q
	GJQ2pNBqYWlyYEAksJyy3CzLNAhSCR0muCMIfvXYMx5X3smAs43ACxj4281Z9c3dvc9hojHy1RW
	B4+x+Qv34KIMk/y4zatVGgN+MS/kuaulYi8fZ7f6mf6EGKBY5AFoTgX136GYMU2DzFCOvMhFb2R
	KfZLywmHOxEWfQAM6PCflBheQCV5AJQrk9BpIEMv0v4fdC2EQc1LT494l+HnJSr+w2McUdbU0AP
	TXLvz0DkpzK5xh+i7YtDzRl6HYtffhq3XpR5vP8T7+9RpWXFWIvVTIsPplvt9rZr9w/RxKTurvc
	SO9pqiO/eESz0wZOlVZaTpFeVT94gHggkAGD3OALI/rPEZc5pZOk120rTE63ZYpEq4iShZlwj3c
	XTEI0F+jbY4CxsK6UZMdRMhyufuiCXFV44reyAoj3NtGfg==
X-Received: by 2002:a17:907:d0b:b0:c56:387:ad01 with SMTP id a640c23a62f3a-c59e12bf5e1mr888886666b.12.1798277703262;
        Sat, 26 Dec 2026 01:35:03 -0800 (PST)
Received: from zephyr.int.serkovo.ru ([169.40.129.30])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d0b9893065sm5050568a12.34.2026.12.26.01.35.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:35:02 -0800 (PST)
From: Roman Linev <admin@mswin.me>
To: amitk@kernel.org,
	thara.gopinath@gmail.com,
	andersson@kernel.org,
	konradybcio@kernel.org
Cc: rafael@kernel.org,
	daniel.lezcano@kernel.org,
	rui.zhang@intel.com,
	lukasz.luba@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	abelvesa@kernel.org,
	majidhhdri@gmail.com,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/2] arm64: dts: qcom: sm6125: Add TSENS die temperature sensing
Date: Sat, 26 Dec 2026 12:34:57 +0300
Message-ID: <20261226093459.3957913-1-admin@mswin.me>
X-Mailer: git-send-email 2.98.0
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

SM6125 has a TSENS v2 controller, but its device tree describes no
on-die temperature sensors. Add the SoC compatible and expose 15
thermal zones using the existing qcom,tsens-v2 driver support.

This is a standalone series. I previously sent both v2 patches inline
in a reply to the v1 cover letter. Please use this series instead.

The CPU4-CPU7 cooling maps need a registered CPU cooling device to
throttle the CPUs. Temperature reporting does not depend on Majid
Hajiheidari's separate cpufreq-hw and idle series [1].

Earlier tests on a Xiaomi Mi A3 added 15 die temperature readings.
At idle they ranged from 37.7 to 39.6 degrees C. The highest reading
during a 660-second GPU workload was 52.2 degrees C. These tests did
not exercise throttling or critical trips.

For v3, dt_binding_check passed for qcom-tsens.yaml. All four SM6125
DTBs (laurel-sprout, ginkgo, willow and Sony pdx201) built with W=1
and CHECK_DTBS=y with no new diagnostics. I also checked the sensor
IDs and cooling maps in all four DTBs both with this series alone
and with [1] applied first using a three-way merge. I have not booted
this revision.

An OpenAI coding assistant recovered the posted v2, compared the
sensor map with the downstream tree, prepared the standalone series
and messages from the review discussion, and ran the host checks.

Changes in v3:
- Rebase on mainline and send each patch as a separate mail.
- Sort the zones by name, move the vendor property after the common
  properties and separate the L2 cache nodes from the CPU properties.
  No changes to sensor IDs, trips or cooling maps.
- Cite the downstream sensor map and clarify the test coverage.

Changes in v2:
- Use 4 KiB register ranges and move the mapping explanation to the
  commit message, as requested by Konrad Dybcio.
- Add cooling cells to all CPUs and passive maps for CPUs 4-7.
- Keep Krzysztof Kozlowski's Acked-by for the unchanged binding.
  Drop Abel Vesa's Reviewed-by for the reworked DTS patch.

v2: https://lore.kernel.org/r/a3f071d3-6082-47a1-bb00-9d8e72fa3cdd@mswin.me/
v1: https://lore.kernel.org/r/20260821030325.1823829-1-admin@mswin.me/
[1] https://lore.kernel.org/r/20261125215550.1834075-1-majidhhdri@gmail.com/

Roman Linev (2):
  dt-bindings: thermal: qcom-tsens: add qcom,sm6125-tsens
  arm64: dts: qcom: sm6125: Add TSENS and thermal zones

 .../bindings/thermal/qcom-tsens.yaml          |   1 +
 arch/arm64/boot/dts/qcom/sm6125.dtsi         | 338 ++++++++++++++++++
 2 files changed, 339 insertions(+)

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
