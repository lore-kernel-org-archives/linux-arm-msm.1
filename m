Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840563;
	b=vI8dtgT2daRJ0ZoncFyqIKnEJqe//3WnXuPyijmSitny3D8T5aJKo4ZLQW6s8b0D9eAd
	 JfSkKlnwr7N9mxhikF2HEC8gLE0bN+0MJnmaHDlE/QPWBk01ePOSYydvSWr+Xh5Lp3LyB
	 GLq+I2cVvRRKSLJkrlttRuqlFhVPwXn895vef9KQDfAKMkdjvkNoInuVY97UwgKryB0CZ
	 Ij/ED9rkAlxgZjYdZfJ2s2vOWhRj2jvzlWMWdJvluX0SmGZZChV+bkUFhBbsLXRosTlsI
	 dA66MYQ53jPRnVqZz9IHTdUu56FkroVsh/A1LO28TVuwFHFihzf9zr2Kd8pL01Yjlqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T2Y4lB7ZMtp/zZwC76QpjGl35VsDppwMZRbl0ocnjVA=;
	b=PceXWU0agUberMKUHz+swY7/ZF8RXkwePi/1fpIvjiZc3PdPiuHuxaVQDBMuBp/IkVFD
	 CHy2QzvLnT7Yjs/ltcU1L5mjUe+bhSXof2J7wjGX9ZcXQ4HqqiXlXMtz6YoSxwAxsv6+C
	 c/8yfoBe7/fOZRjJOKUdSjWiQswVuGJknBW4ntaFdC3IHhtbe0n1cJOXEa6gpANVTdE2c
	 p7Qe07IyFvEtt3KAiNnOpxXP7J+RHhdMxTsG58ex9NhmmGKCRgAIpkSg+oi4bs+L3Fp4J
	 Ehp5LzSOSgdmNzRYWJTGsRGAK2vskiFhNznchiP6gENpwv1oiC2AmvNFJlr0A2nAw5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DYKXGEtX;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC1D606A33E
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 08:09:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EC1D606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DYKXGEtX
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so35212395e9.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 00:09:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797840562; x=1798445362; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T2Y4lB7ZMtp/zZwC76QpjGl35VsDppwMZRbl0ocnjVA=;
        b=DYKXGEtXQrmuiu83o9gmspvvS40VPLL9yuvbwUDqSNyfzx+ttGfci93Hu5Jfz0Sg2x
         qVdoNYKb0nyi2wnTAg+esrO6f2FM66FZ/HH0kejNW625LTNpZq4BAQ8p0M9RFv7fbkuO
         j8tLsjLjJ3nCLdKidLAVLUBvtrr/TdYCEoLVPGaAyszhyUP0oQWBCP573rlkg/gLj9dQ
         LLhrCRmXPJJicgr26Fs8enBkrxIVruISnEmIpAO0o+yBC2JYuK5uidHjTQyF98Dh8IWI
         O7j7wnjr2ErySF6q9JP3KFQESsxQtjR9VHbi8z4S0k+4Fb2suBm3pLPEWIiybKLgBVLX
         59Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797840562; x=1798445362;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T2Y4lB7ZMtp/zZwC76QpjGl35VsDppwMZRbl0ocnjVA=;
        b=ETta870WqJeWl6syRqFmn7/EtFAQc+hLaDMW8iFNbramxDYsoKgDZkH7iOIAsHuEPL
         xlW0Lbt+K9enuGDQXV0TYrmCsn9olWupHpIVCXHtj7Ax+IU0dEyY0YPdQM5L3y6cqzH0
         3NS1hBKVslBpGsFbCYuAK1xVTmJNkXoMR3i5ECuX1EtuM5pjRbYc5qolNO4+1vcqZeMj
         8wecLiTox8uEVnb0sYZlDTnMhSOuHmpri96yzEGU1wMTsjOV/NeICreuVWly7nNOqGBN
         fv/PDtyrimmKJkfBl/BM0wUlWNUXKtcB+NSq3v3wrX2qrwO4g8E5PVIsXrbSdsQEZ9P1
         0T2A==
X-Forwarded-Encrypted: i=1; AL+hErFeb2zI9/p1ocp8kfFsAEn+0fGD7H1cUwDGeOHDe5s+EFT9KPnNalrDx9rOSq5WkFoPnrDuXAE56FprsdF6@vger.kernel.org
X-Gm-Message-State: AB4q+uHIM3iy3vdisq8/YqzinxN9ONnM9dJ/Np3w6TtRUiUw59J79b9X
	FVYPJe61zJ/+Sr9bxOvNR9Sh14JPFI6TcfYKotk1KM/CbwEl1qA48qiw
X-Gm-Gg: AZFdTZfN6+rxpwb2AEp7u0LniSm5xfYtWtNJZ8Xuaa/KZe3fQpvppncN0HNnjVTSmnB
	caPjz2ecf/PvVq1K+VzmXi/LssCzUrWZMcGARjFWqro7QoUfCZN8R2w/HrlQsLlSIdnE3KCgKEl
	9XcSMCEBvQ1WfSlt9cZep3QHtS1hhEKhiQuXx9i09UtRgpLeFUWzsampf/be4STfLp9962jHxbo
	OgPkOZNwkPj7Q4J7zremuBbKhcZWaHLeYSF36ht9WbCJDNt5O+2MwxLBIK5kjr6Q7POmhOhiZY0
	IE2RPBMtTQIYrttYxbA1RWw/nlVufag7RSEfNQZ8R40+ViK8dVc2QTsuvckUtIGzkBt95o9a9Em
	qvAbdoklaNxHG4SZtyZrvYEQ3Ara1fQB1J2CV+XwchtFZROdL4zlFfSXDxjHFeTeH+kleRdny47
	6dZsGn45yC8ehxyouezbNGGBJ1KrgBlsupx8525JZKk40sMS2LwVeLmoQYzlwMHJLxgema3+HXr
	ucX39X2c0gVHh/UrzNsMrfd8DGwwuPcKrkJgKw3TsExyiqyMorKM8WOSV3HZYvojuk+yVeubLxf
	uBK6vWBWlCe1UMtQeBb96JVTGS/T1ihXjlziCcnBWYqeF01oFcpdc+696D2GqrN3WiNm6V/w
X-Received: by 2002:a05:600c:4e54:b0:4bd:972f:d351 with SMTP id 5b1f17b1804b1-4bdb28a93dfmr96703795e9.7.1797840561666;
        Mon, 21 Dec 2026 00:09:21 -0800 (PST)
Received: from zzz-VirtualBox.. ([94.243.13.32])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm169693285e9.3.2026.12.21.00.09.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:09:21 -0800 (PST)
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
Subject: [PATCH 1/2] drm/msm/dpu: avoid division by zero for a zero-vrefresh mode
Date: Mon, 21 Dec 2026 13:09:13 +0500
Message-ID: <20261221080914.4731-2-zzz4android@gmail.com>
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

dpu_encoder_start_frame_done_timer() derives the frame-done timeout from
drm_mode_vrefresh(). That function returns 0 not only for a mode with a
zero htotal or vtotal, but also when the calculation overflows and when
the result rounds down to zero, i.e. when the pixel clock is too low for
the given totals.

The frame-done timer is only a watchdog, so fall back to 60 Hz instead of
dividing by zero.

Found by Linux Verification Center (linuxtesting.org) with SVACE.

Fixes: 6117f8620272 ("drm/msm: Use drm_mode_vrefresh instead of mode->vrefresh")
Signed-off-by: Peter Zmanovsky <zzz4android@gmail.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
index 0a6be69a3e83..49850f8d1bb9 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
@@ -2133,10 +2133,24 @@ void dpu_encoder_start_frame_done_timer(struct drm_encoder *drm_enc)
 {
 	struct dpu_encoder_virt *dpu_enc;
 	unsigned long timeout_ms;
+	unsigned int vrefresh;
 
 	dpu_enc = to_dpu_encoder_virt(drm_enc);
-	timeout_ms = DPU_ENCODER_FRAME_DONE_TIMEOUT_FRAMES * 1000 /
-			drm_mode_vrefresh(&drm_enc->crtc->state->adjusted_mode);
+	/*
+	 * The mode is not required to be one of the modes advertised by the
+	 * connector, and drm_mode_vrefresh() returns 0 for a degenerate mode
+	 * (e.g. a clock too low for the given totals). The timeout is only a
+	 * watchdog, so fall back to a sane value instead of dividing by zero.
+	 */
+	vrefresh = drm_mode_vrefresh(&drm_enc->crtc->state->adjusted_mode);
+	if (!vrefresh) {
+		DPU_ERROR("enc%d invalid vrefresh for mode %s\n",
+			  drm_enc->base.id,
+			  drm_enc->crtc->state->adjusted_mode.name);
+		vrefresh = 60;
+	}
+
+	timeout_ms = DPU_ENCODER_FRAME_DONE_TIMEOUT_FRAMES * 1000 / vrefresh;
 
 	atomic_set(&dpu_enc->frame_done_timeout_ms, timeout_ms);
 	mod_timer(&dpu_enc->frame_done_timer,
-- 
2.43.0

