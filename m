Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241126;
	b=IvBhlwoTQV1fDni1o6Tj3RM4yRzTqjFgG6T849oRirctseeHFdcj8R4OJNm/s16zaFjs
	 V576mpfBQtG5sgUgOOt/aS2GVlCrkukS3Mal8zqiuygl0WcIzXllAwkbwyUQJYI/5ueaZ
	 l6Bey2Ptas5obAnwWe5xZUREAbW66YxdwbDWgBtvsBo5SuHAFVN+C+Hi1jF3utd2cVA+T
	 JzCqwUub82YUD3j6qxe/gN1L1PXExrUnbJeShfxIbt0GHwbzLLBZLqF2RVQ9R5XZuKhWB
	 Gi+LIfy8wYdUFWf2GwKmm1vf2LsRr1+iv0CxjWTgZjKSBkj/l9wQezSsexStLlwhuPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b92KVHXVcNAHplMKAYBhZEeZ9XyaDiN0jqrwSlEeXr0=;
	b=Sx6l6wb/LiqHpt8XgQ9BU78I3ypua71PNQExxY4+eC9bOO2PlgdrCh/Tyuqbm1hRVBxi
	 nT4cRQ8h5CEXF9RR1Crjer5x7EPZtKAYcDlZbTD1zLJkoTgAH2Yng2eqq7VBEx0TCdr7T
	 yiD7NErZnbPiGrPVIcCE19sGmtg/O+kPeJXfeAedSWqjMqgCHQEI0BtRTJddt29W4uGMU
	 257+w6J0WjGrCZs0LMcHS0mcBm/A+U8hn6oBLaQqB4SFvMQrjX+v74FpHy0koKm2dPOHj
	 7HyEGuXrmbkHwBW3g1oS+0fYkma/xfFYJuUnUeeCKU3xcFk5D7yhQYde738hS67khLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nadDUDH9;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A308B606A337
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 23:25:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A308B606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nadDUDH9
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso2029375f8f.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 15:25:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798241124; x=1798845924; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b92KVHXVcNAHplMKAYBhZEeZ9XyaDiN0jqrwSlEeXr0=;
        b=nadDUDH9WCKH4ZiyIJ3tn125VAEfqLPBnRig8Bz+RFS1j6RG8OwzyUxiQbsryoEvJ8
         LnUElB4eZRikiTVoWz4o4XLG7Izvx7M5YSVIz67TPgc9zJ0bP9fbr7sXUh/ARSrEJP8n
         xUj39Vk9XSQKUcdZCric0S/X482APmtSUn+9KdMyKym5+eJeCSXP3cdSCsyBvamR5mQB
         Z5wnmYWW/CHLXdQk5jXyOA63chpzG/EBtpXmjZFL/mRkzlQBeI9bjbNCdkpgE8aUuniO
         0MQx4MVULj0Vfrvkr06veguJcOqitBXJA1QKxaD/C/JLE0XQiA/7N/6v+kXc6pidY/zd
         x3Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241124; x=1798845924;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b92KVHXVcNAHplMKAYBhZEeZ9XyaDiN0jqrwSlEeXr0=;
        b=lTTycw6JDuUL4WQn1PBiv5N+YPEMKk6AebAT3n5T+BU2S2Hj6tUZcIZklWE079CoMW
         Ql5Xdt6JN+CMDXpRxrrS3iNvpUqPo7DQcnUkB46t+dfusSvLaiuXsKYwLbvZA3qpayr+
         ict/SsFRNGHgCgyG1BGENfSnHqAaHM55yKz6MOvi8DU5zhFuJQlemF6q+dynB/7/0ESE
         JnqSIxtciF41FbEiNXHX9BeKgLkZrNXuW5elE+4Ljo00c7wZFGbx2p7UrHnG+ImcWmfS
         gsVtuQTB6F/kJMoILkUdz4UcWvh00N4n15j94kZNsKDZt6ZPoSxDeBakuRWFH8V0HhZB
         h1Yw==
X-Forwarded-Encrypted: i=1; AL+hErGDtxRqTrvBHiDq9VSd5IwN1SlJ+hf4rkjbs4mz3cB8JqeuplOcg+7rktdPzPhk24GcBmjPzpN97cS+XBFz@vger.kernel.org
X-Gm-Message-State: AB4q+uF67EVgBNsPaz1aHSoVwCeMf8iWwl5Zd8ORJbS0XRC1KA42DYD5
	bMdHR99LczjLTg6kkVBjvvYwhHXbJimAopms5l3FNtAIDKaLojgJrS0=
X-Gm-Gg: AZFdTZcevGM370mVz4v76Z1pDLPGOM6YBJTOyz6+yrQTfPEGKXAR0wVVEI2EO3yeRi9
	xzFpv+qa7rQaCjljPEf1+8cU+XE7bPjJEhwmX3/a64CAUP0PCImsC26Ks6SInXO4ux5do4Ur75j
	FFUMYBwjGl/siviEHqN5u8ngby02LboBD+ogUj9vCm0IFwyhVINJFklBysPoFIQVEe/xCKmh3FP
	8kmQqvpRn40chwtcva+U1D2tkSpPLgDEoEoObx/pvCNKFlnLRKJJoK2We1pl4VbpiDzvZnuY0Bl
	6ZlH5bAyMApN6UrDwUG7CbcykpYi5vVf6GKvLY9HdaZww5oL0seXIl9hxAoRFnm0b1DtXMQGIJN
	XaDNzJxofBJz4fwhoPmcwhdZWmDfG8rvn5y3vmUz3vjGk7X516SSZAf9IsFz7ainLzUfocrIkHq
	uRR8uXRRwyBAc76up4nD8a02TcvB7r2ZsKOcujnjik7Po4dRZzjoQqrqb3umzcMRPE3ViN4ebKj
	5lGoZ5X6YYmaPWhGoswO8/LcvGPs5VTWviAaBuET+JIJ/5u77smL6AnUVIfodUNbSa2JyxyHHeE
	/GcCE5KUfLc2m/VjF1038nKb8AqEXW+kqxOuP9nenyUY++c0uCvgJnobg4H7DdwAlb70PH++MQR
	LiCVtQmHAOu/XzRTiAQ==
X-Received: by 2002:a5d:5f46:0:b0:4ef:9d48:116b with SMTP id ffacd0b85a97d-4f00dbfa426mr22209005f8f.51.1798241123946;
        Fri, 25 Dec 2026 15:25:23 -0800 (PST)
Received: from gm-5411 ([193.207.99.255])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a3713sm19192816f8f.11.2026.12.25.15.25.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 15:25:23 -0800 (PST)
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
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v4 5/5] drm/msm/dp: synchronize HPD IRQ before runtime PM put in hpd_disable
Date: Sat, 26 Dec 2026 00:24:45 +0100
Message-ID: <20261225232445.23102-6-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225232445.23102-1-gianfranco.mariotti94@gmail.com>
References: <20261225232445.23102-1-gianfranco.mariotti94@gmail.com>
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

msm_dp_bridge_hpd_disable() drops its runtime PM reference via
pm_runtime_put_sync() while msm_dp_display_irq_thread() may still be
running. This can deadlock in two ways:

1. If the IRQ thread is inside msm_dp_bridge_hpd_notify() when
   msm_dp_bridge_hpd_disable() drops its reference, the IRQ thread's own
   pm_runtime_put_sync() becomes the last reference and runs
   msm_dp_pm_runtime_suspend() on the IRQ thread itself, hanging in
   disable_irq(dp->irq).
2. If msm_dp_bridge_hpd_disable() triggers msm_dp_pm_runtime_suspend()
   first, disable_irq(dp->irq) waits for the IRQ thread while the IRQ
   thread blocks in pm_runtime_resume_and_get().

Mask HPD interrupts (reading back REG_DP_DP_HPD_INT_MASK to flush the
posted write) and call synchronize_irq(dp->irq) in
msm_dp_bridge_hpd_disable() before disabling the HPD block and calling
pm_runtime_put_sync().

Fixes: 5043357e75ba ("drm/msm/dp: rework HPD handling")
Suggested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_aux.c     | 2 ++
 drivers/gpu/drm/msm/dp/dp_display.c | 1 +
 2 files changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_aux.c b/drivers/gpu/drm/msm/dp/dp_aux.c
index 2c0bc719a221..0fde8bbef381 100644
--- a/drivers/gpu/drm/msm/dp/dp_aux.c
+++ b/drivers/gpu/drm/msm/dp/dp_aux.c
@@ -650,6 +650,8 @@ void msm_dp_aux_hpd_intr_disable(struct drm_dp_aux *msm_dp_aux)
 	reg &= ~DP_DP_HPD_INT_MASK;
 	msm_dp_write_aux(aux, REG_DP_DP_HPD_INT_MASK,
 		     reg & DP_DP_HPD_INT_MASK);
+	/* Flush posted write before callers synchronize_irq() */
+	msm_dp_read_aux(aux, REG_DP_DP_HPD_INT_MASK);
 }
 
 u32 msm_dp_aux_get_hpd_intr_status(struct drm_dp_aux *msm_dp_aux)
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 84f65656adee..f0b8170bf17b 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -1751,6 +1751,7 @@ void msm_dp_bridge_hpd_disable(struct drm_bridge *bridge)
 	struct msm_dp_display_private *dp = container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
 
 	msm_dp_aux_hpd_intr_disable(dp->aux);
+	synchronize_irq(dp->irq);
 	msm_dp_aux_hpd_disable(dp->aux);
 
 	pm_runtime_put_sync(&msm_dp_display->pdev->dev);
-- 
2.50.1

