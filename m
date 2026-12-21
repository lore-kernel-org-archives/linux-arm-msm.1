Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840567;
	b=L/7pYZnWmrooqJ15Hu/BHwofAyJeO1NNCSgFzzuy/ydFigOmcNSiaOgWhuuq+ZVWX0VA
	 UXiGAXFqaUyySpenRaJedD2X2ro0zO85OCpV6LaLd03e1N7No41PRqKcEfHXhyYkW61Ao
	 EvXmNCYVkLx/VqEHHeqVqekb+UcZqTsLb9En06J2OUWckWpkfQsJn1cSSpSV6nLQzqoLN
	 f3AInZl8U0b7Fn22QMkZM0eYI/LG5lfsxiX5KD85E2GUgWYxJsO4KTrfU4YYIoSnogOJD
	 KHqiOmC3BazYTUYmjhcogsgtnxBQoJfdmjSXkjZdHY6sYm0FrO7wTPgEeaFYMtqzmKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=64baLq1biAVgNUaVNhMduJBsQCRmpWL9VLgrlOX4xbc=;
	b=qUFJYjTzp74LtSpQOjUB7KECqPhcYBTVbbv5nllKVE2gLGEvWhoTrSsx82fJqWThnqWj
	 ruXVvq3/gXkot5evuOGzirS7BxpEOcPo+OFgPhMX3VVwKkVP3Xc9Yi7doBT2mSbc16ZtL
	 8/17pqbcOZJoj+a/tDflilN76d/SjnCIUUiyuSU28cUro2qJvS+Zj/BYpo3JWipqVGg1e
	 xtlPeRrlNkZnFKKF4A7XkCIek52grrvaroSN5IRxYDjdH8SRBJy/AlqL0WGeKVXoP3R07
	 1lqpSCOXxypjQtdjQtLiKSc+z9ugyulhZ7qnM6VtVLTBUs2fNcFPLjEU0cSdAmXSTfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HTEqenHn;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95CD2606A336
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 08:09:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95CD2606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HTEqenHn
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so6669575e9.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 00:09:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797840565; x=1798445365; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=64baLq1biAVgNUaVNhMduJBsQCRmpWL9VLgrlOX4xbc=;
        b=HTEqenHnG3NpRi3x26+DHQSaNJSJs/VovsUnqmdVK5hElN9W+O/Phd/79CC7SUrBVE
         RsxiM13MuLMLAw5Ui6sLzc6pwrLGzSCACCogDwYGEPyu0FE6Xrwu+Uyj5IzT0Klf5OpO
         o9XH8K4Cso7a2IhsAc+6PUzvhqspkSpl7RJbu5xAmNK327bMGuim8A5u3sBd9J8NwUeL
         Fr+ipcVjdb5fTCwAUVlOmW2EqPJqL+h5GxkOEbzEZzVc6bSYANRIBil/iQf/b5pYIiwQ
         WYCGEa03PpEdsW6g5lTwAqGSOAlV/HIkiDnwhnA+WbblFUjx66h3IALqOveY9gcUdEky
         /opA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797840565; x=1798445365;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=64baLq1biAVgNUaVNhMduJBsQCRmpWL9VLgrlOX4xbc=;
        b=D2uz0/qJtRu8RD8ULrnbSQ0D+4VD8xMa/SwDppN9A6ut02dT+jXnfdCR8R6+8CbVxN
         +qvegv8y5JRYq1EhmCi/yPpMMyNfK2i+YksOBpNSkHG/5KonghCNWIDHaCxvODMTbqOe
         WPpztXCDo/H4pw4Zvav5wnpEsvxSyqgXDylyrYBswmANkA+MKx1A3TNYAkSr86P/S1y2
         /gW80bvZBUL3eXL8gEUvC7DbVj6BXHJNGorVT3oVkMYRH7MYwuFiV25QzBBrpiU6llRE
         /gCZq4DsrsuybLvFrv/U1Ba/zcpyYEcmFCXckAPwlBxLRSxSD7cFc2k5z8VZBjGI6RbI
         Y7lg==
X-Forwarded-Encrypted: i=1; AL+hErH69fDRMMbNoCKLYD8J769wcOYvYbnvgneH/lpWOjT3kyEq8BewOSLE1b48hqJ2tNqfXh1fahPOGIirbKrF@vger.kernel.org
X-Gm-Message-State: AB4q+uGkkAdCgZ1H0DohAsBrYkwGgKPJWhV9E3a03mq2ACOrW/DqQ405
	KghrdqCa6O0HO68Qoncv9QNk4JrZ5InL9SEm0YE9wtmMSXOLOu+Xvk46
X-Gm-Gg: AZFdTZelRYZyuujGo9vGf28i5UnLJCXr5dMQRl/+eA7oLldrX9+GPR73scosLi+VQE9
	+BeBr4I3gRW3VMWEVY0cJMLcf0jdOrEG2EcQFXMTeWwjLAxRroWB4YDu1QpEoIFYkqV8VE8Asn3
	MrbJHPfVt0HHEaETbiMrhYN22kv14YgC+icnjHHyRWwZWfmz0gD8wUyzZFt86qPfIao6ozVzHPD
	3jIuapFDpf9DIU+5MZBQ1TX+VlryRtVfT9xjWpHK+mH0VvSWnfkuaXBKOeh5+z0iDbCUquGZqi9
	PglLJJ7thMv4Hh5ck94lOhDE0Vg+LVKGkCrk8KHgW/eCWBeafhZ02jN5J7DIXTC8MtheKqdPIiE
	+Q9uCNZVURqiTTGYdwtRgvCVTYXKe9S6T8W3v9O+Ohmn9eyEgAsEM/1r1hbqPd+J8cIXRKPqR6U
	Sz8Z4b1Z44UMwt3golcg2Dj7zlt01M4FgI5bbd+kN4UY/24V2vzLJBUrjANG2dt0kcm2Ng8j5z+
	vR6Pg2G23WtVjF4WSm+msxoAt19+chTHBFNiWXd8fNdJ5hsKAYTQInmSP5F2eV2mtHVVWzakEVa
	ORJqUqKxjBokkFb5HDmbAc24f5S3ybSBAJim2cIqBbXqNjM4/BOAubWlkFwdpGWCeQ15Qsw=
X-Received: by 2002:a05:600c:a41:b0:4bc:307f:e98e with SMTP id 5b1f17b1804b1-4bdb25402f3mr98512905e9.10.1797840564876;
        Mon, 21 Dec 2026 00:09:24 -0800 (PST)
Received: from zzz-VirtualBox.. ([94.243.13.32])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm169693285e9.3.2026.12.21.00.09.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:09:24 -0800 (PST)
From: zzz4android@gmail.com
To: Rob Clark <robin.clark@oss.qualcomm.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Sean Paul <sean@poorly.run>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	Maxime Ripard <mripard@kernel.org>,
	Joonhoe Kim <26rote@gmail.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Teguh Sobirin <teguh@sobir.in>,
	Abhinav Kumar <quic_abhinavk@quicinc.com>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	=?UTF-8?q?C=C3=A9dric=20Bellegarde?= <cedric.bellegarde@adishatz.org>,
	Rajesh Yadav <ryadav@codeaurora.org>,
	Sean Paul <seanpaul@chromium.org>,
	Jeykumar Sankaran <jsanka@codeaurora.org>,
	Chandan Uddaraju <chandanu@codeaurora.org>,
	Sravanthi Kollukuduru <skolluku@codeaurora.org>,
	Jordan Crouse <jordan@cosmicpenguin.net>,
	Archit Taneja <architt@codeaurora.org>,
	Jani Nikula <jani.nikula@intel.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	Peter Zmanovsky <zzz4android@gmail.com>,
	stable@vger.kernel.org,
	lvc-project@linuxtesting.org
Subject: [PATCH 2/2] drm/msm/dpu: avoid division by zero in tearcheck
Date: Mon, 21 Dec 2026 13:09:14 +0500
Message-ID: <20261221080914.4731-3-zzz4android@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221080914.4731-1-zzz4android@gmail.com>
References: <20261221080914.4731-1-zzz4android@gmail.com>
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

From: Peter Zmanovsky <zzz4android@gmail.com>

dpu_encoder_phys_cmd_tearcheck_config() computes the tearcheck vsync
count as vsync_hz / (mode->vtotal * drm_mode_vrefresh(mode)).
drm_mode_vrefresh() returns 0 in some cases, so division by zero is
possible.

Bail out of the tearcheck setup with the same early return already used
for an invalid vsync clock, leaving the tearcheck disabled rather than
programming it with a bogus count.

Found by Linux Verification Center (linuxtesting.org) with SVACE.

Fixes: 25fdd5933e4c ("drm/msm: Add SDM845 DPU support")
Signed-off-by: Peter Zmanovsky <zzz4android@gmail.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_cmd.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_cmd.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_cmd.c
index 45079ee59cf6..248b6cb2dfc2 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_cmd.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_cmd.c
@@ -348,6 +348,7 @@ static void dpu_encoder_phys_cmd_tearcheck_config(
 	struct drm_display_mode *mode;
 	bool tc_enable = true;
 	unsigned long vsync_hz;
+	int vrefresh;
 	struct dpu_kms *dpu_kms;
 
 	/*
@@ -384,8 +385,13 @@ static void dpu_encoder_phys_cmd_tearcheck_config(
 		return;
 	}
 
-	tc_cfg.vsync_count = vsync_hz /
-				(mode->vtotal * drm_mode_vrefresh(mode));
+	vrefresh = drm_mode_vrefresh(mode);
+	if (!vrefresh) {
+		DPU_DEBUG_CMDENC(cmd_enc, "invalid - vrefresh is 0\n");
+		return;
+	}
+
+	tc_cfg.vsync_count = vsync_hz / (mode->vtotal * vrefresh);
 
 	/*
 	 * Set the sync_cfg_height to twice vtotal so that if we lose a
-- 
2.43.0

