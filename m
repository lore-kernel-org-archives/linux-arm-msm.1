Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796486512;
	b=QO7sjaGrYZ7tgZscfX1cU9lMrLwNlKx0+EHW5yPpzAxThvbEFv0nlvgAV6V1BrwNH+tm
	 oKbe32lNJ0DDlvsUerQXefogl1BBOLvNu42p0F3zh1KykCvD5wrBBKKuOcQr6n2Ne0bpm
	 4OYf74k7CZ5HFlpfzh+WEsA+/iOjxuYPM3paBeinyMgCnkPW9mJf658rX7Eu0t+neBxai
	 JYIg7f6CkmsN7Vc7z4c/gyOEf/zG41XX0Xq1fhlBV72z7DeY8ZeOPl4D7VYp+rHokjtt9
	 YMb1lf3d6QRCf79IfnA5HQ2vpenXn5m7xOqcVMeagpu03cU27uMsEKE/vwWCRLOqF8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796486512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=efGqqkN0292SUUXtQ9m4h/ApWh/Ve2e0UbEPqg2EV6M=;
	b=eN1JtwfYvCW/qxDCfLFBr4H3ieubpYTRuLc/h2Yqae7kKyH442WPwvadM+w05SFX561R
	 ClXl3ZYQ+2qVWxq9taHMa3x9xhLxJ3OuaZKdgU3g52N39w76WgykhJaMIzj1WIWXqWkmv
	 6nwRmzyfiMB7YjcFQHxK05sfmeSAePyV9tmJ0pyx7Ar/CtfuND2W7RFDf5og8RblXPEig
	 d0FLfWV2vnENKg4dQQyAQaOZLm9c/sfvhItp43SN0ll5InGLCSoguLOWp6fpasUxwmxQl
	 BacyhNE7BT/BxfrKLBVYLSc8ZmBzng52Lz4aq5oRiqTc+TP2XDcZakA4gRLM0VhQaWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h0vIh6Zs;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3299606A31F
	for <linux-arm-msm@vger.kernel.org>; Sat,  5 Dec 2026 16:01:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3299606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h0vIh6Zs
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so13364735e9.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 08:01:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796486510; x=1797091310; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=efGqqkN0292SUUXtQ9m4h/ApWh/Ve2e0UbEPqg2EV6M=;
        b=h0vIh6ZstwOEg1uCc3ZGA1yxO/aFBx+sd3zoAFunpPi453v1Wi5ucA2dizpgWckHYV
         72ZXDrH2iPDYWHc9520pdL/WOI0IBzssk4hzghCQmSZF0SygkXZvejjnr2zprNaJaQit
         C4v4zePlModDBM4+uy1e/1VqAIQP3Ozr6Jmmo/JjAgLImrDdjm4ZJDTIN9hoB0xkq0WS
         swGz0zVM8/n7QL6EJgb/YAYITyLkUHdK6am58DEuABA/FaGtqkMj6jtGrEgVVCETOzA/
         ElBckgZW9UU9bxNIiQsGa12yjTXvuqoDsrXYrHiGYNZgqqVfIsHImWhVFTMnF8OO3YcO
         z33Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796486510; x=1797091310;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=efGqqkN0292SUUXtQ9m4h/ApWh/Ve2e0UbEPqg2EV6M=;
        b=t4wbjXDPG2Zzr/9Y9Jhz35Rk633keOy3TuFzeqgXUfG8qxuHgdF2rTLSZwADZRRj5g
         VEOP29cIG/DL6YsbegNTo52BcRuI5mMX4X93ZZ27Jv+CajHs+tO37/3F3IYmH8fEFhs3
         i51MPl8AExN6orRzV3A29xQXtbotUyXWzx8ZtF3qP+oiKuaNyDdQBCgAdHtzzZ6Oukv9
         WwbvIkQiYg4m0XVZdCk6/bTubMfjF7geN4fNfFnujQpz2ZD1OV6bAZcXDGgCjvZUphVS
         gRDM+L+JSRCU9emJegbFIvTfgPiS8Rr6QkkPh/fs7D/J5jUpsVB21kT5gxzadFZki/O7
         +XnQ==
X-Gm-Message-State: APuU4Z/8hO1/npkjkhino1vi550+X8zXiMLsP5u2xfpDSu7yZ9ra0K2g
	ixdMEr57yRq9BMob53+RzLHz07SbxsgMDyqA0swRUZa/Wz/81aPP5RY=
X-Gm-Gg: AZFdTZcrqySxmIDLwp28NBYm93WQvNbxVFgxVitDW9GgF9K0N02IDzbHMvsJFCVWaAm
	7nxgJfKhYJj4yeIEioqKkEzbwszr2N8O/pQU0gD3shr0u29JUurhHB5+FuAhOrNwEFVmKfBcldT
	iSNKNvBDfISLCcEpuO6wHTmNgEsy54kPs4wh0shDETKaIskLY4uqEjt2fCrBa6RvhBCJUXMm9B+
	7s6woV+VRqPxseXSpKbW0F7LBx9lOgRgJVwzjlFbG+G0fKgyxJol3wv5MBTeXgjoWCGzZm+k4nO
	jzSjXx8RwUbWNQt1vWV1jXaurRzELCqbEaVeCuE0qCfsAgq+axPhn46t9ioJWixdPYZbnvFgtKs
	mWfOPMYkdBNC/oMhE7d0jN/lO0WsycUFrFRe/Z2W8XR1/k3mmioF5cPQpn99ps7tXZXGhOJZ+N8
	KLkRJIxWWR/t5N0FXo5C/62UD03PVcxLxwR0oZP4CGfNFX8am+kAU/eR11KcaLbKecs6wz1fcE+
	+KlZmVpT3EVffcGYohfXCQoBIl2dHd6fKwL2fxSiUVbomdty5yQ3W2q0RYz5CJvaC5nnLrA2Fa5
	mM0B8pTq4k6NdQNNGcFiHOio7yxBDBi6NzlxwN6wR3Bj86Y=
X-Received: by 2002:a05:600c:628b:b0:4bb:6651:9eda with SMTP id 5b1f17b1804b1-4bbeb8dc311mr109973995e9.14.1796486510210;
        Sat, 05 Dec 2026 08:01:50 -0800 (PST)
Received: from [192.168.1.67] ([2001:b07:2ec:601d:4b26:1672:75c7:805a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d2e8886eb1sm7811920f8f.1.2026.12.05.08.01.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 08:01:49 -0800 (PST)
From: Anna Maniscalco <anna.maniscalco2000@gmail.com>
Date: Sat, 05 Dec 2026 17:01:46 +0100
Subject: [PATCH v4 1/2] drm/msm: Add an helper to trigger recovery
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
Message-Id: <20261205-preemption_aware_hangcheck-v4-1-1df0153b07c2@gmail.com>
References: <20261205-preemption_aware_hangcheck-v4-0-1df0153b07c2@gmail.com>
In-Reply-To: <20261205-preemption_aware_hangcheck-v4-0-1df0153b07c2@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Jessica Zhang <jesszhan0024@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Anna Maniscalco <anna.maniscalco2000@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796486507; l=5305;
 i=anna.maniscalco2000@gmail.com; s=20240815; h=from:subject:message-id;
 bh=7iWEVwLsmvfGuFmfkd/Xlf/Qh85mK4NkqAe6M+7QE7k=;
 b=NWUPBx77uirtzpop7v3iEKz+PV1jiBZFaPcyx6zwDZ3RMKK3/Ky6kNn2l8khZslFDfa78G6lO
 rHzz/K7I0MOBtwuu3WEriZbuqLsykzTxvaFit7v0IaTqfQGu5Qhd2DM
X-Developer-Key: i=anna.maniscalco2000@gmail.com; a=ed25519;
 pk=0zicFb38tVla+iHRo4kWpOMsmtUrpGBEa7LkFF81lyY=

Move the code to reset the timer and queue recovery to an helper to make
a subsequent change cleaner.
---
 drivers/gpu/drm/msm/adreno/a5xx_gpu.c     |  5 +----
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c     |  6 +-----
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c     | 12 +++---------
 drivers/gpu/drm/msm/adreno/a6xx_preempt.c |  2 +-
 drivers/gpu/drm/msm/adreno/a8xx_gpu.c     | 12 +++---------
 drivers/gpu/drm/msm/msm_gpu.h             |  7 +++++++
 6 files changed, 16 insertions(+), 28 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
index 16c7335c4b1f..8800352455df 100644
--- a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
@@ -1251,10 +1251,7 @@ static void a5xx_fault_detect_irq(struct msm_gpu *gpu)
 		gpu_read64(gpu, REG_A5XX_CP_IB2_BASE),
 		gpu_read(gpu, REG_A5XX_CP_IB2_BUFSZ));
 
-	/* Turn off the hangcheck timer to keep it from bothering us */
-	timer_delete(&gpu->hangcheck_timer);
-
-	kthread_queue_work(gpu->worker, &gpu->recover_work);
+	msm_trigger_recovery(gpu);
 }
 
 #define RBBM_ERROR_MASK \
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index bba5468db42e..bcbe1b949217 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -28,11 +28,7 @@ static void a6xx_gmu_fault(struct a6xx_gmu *gmu)
 	/* FIXME: add a banner here */
 	gmu->hung = true;
 
-	/* Turn off the hangcheck timer while we are resetting */
-	timer_delete(&gpu->hangcheck_timer);
-
-	/* Queue the GPU handler because we need to treat this as a recovery */
-	kthread_queue_work(gpu->worker, &gpu->recover_work);
+	msm_trigger_recovery(gpu);
 }
 
 static irqreturn_t a6xx_gmu_irq(int irq, void *data)
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index 773c1727dd31..af4c4d5712d3 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -1838,13 +1838,10 @@ static void a6xx_fault_detect_irq(struct msm_gpu *gpu)
 		gpu_read64(gpu, REG_A6XX_CP_IB2_BASE),
 		gpu_read(gpu, REG_A6XX_CP_IB2_REM_SIZE));
 
-	/* Turn off the hangcheck timer to keep it from bothering us */
-	timer_delete(&gpu->hangcheck_timer);
-
 	/* Turn off interrupts to avoid triggering recovery again */
 	gpu_write(gpu, REG_A6XX_RBBM_INT_0_MASK, 0);
 
-	kthread_queue_work(gpu->worker, &gpu->recover_work);
+	msm_trigger_recovery(gpu);
 }
 
 static void a7xx_sw_fuse_violation_irq(struct msm_gpu *gpu)
@@ -1861,11 +1858,8 @@ static void a7xx_sw_fuse_violation_irq(struct msm_gpu *gpu)
 	 * to legacy blending.
 	 */
 	if (status & (A7XX_CX_MISC_SW_FUSE_VALUE_RAYTRACING |
-		      A7XX_CX_MISC_SW_FUSE_VALUE_LPAC)) {
-		timer_delete(&gpu->hangcheck_timer);
-
-		kthread_queue_work(gpu->worker, &gpu->recover_work);
-	}
+		      A7XX_CX_MISC_SW_FUSE_VALUE_LPAC))
+		msm_trigger_recovery(gpu);
 }
 
 static void a6xx_gpu_keepalive_vote(struct msm_gpu *gpu, bool on)
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_preempt.c b/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
index 1e599d4ddea1..fb3e77f7bcc6 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
@@ -21,7 +21,7 @@ static void a6xx_preempt_timer(struct timer_list *t)
 		return;
 
 	dev_err(dev->dev, "%s: preemption timed out\n", gpu->name);
-	kthread_queue_work(gpu->worker, &gpu->recover_work);
+	msm_trigger_recovery(gpu);
 }
 
 static void preempt_prepare_postamble(struct a6xx_gpu *a6xx_gpu)
diff --git a/drivers/gpu/drm/msm/adreno/a8xx_gpu.c b/drivers/gpu/drm/msm/adreno/a8xx_gpu.c
index b6250a2bd113..f83de4de8b35 100644
--- a/drivers/gpu/drm/msm/adreno/a8xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a8xx_gpu.c
@@ -1184,10 +1184,7 @@ static void a8xx_fault_detect_irq(struct msm_gpu *gpu)
 	a8xx_aperture_release(gpu, flags);
 	a8xx_aperture_clear(gpu);
 
-	/* Turn off the hangcheck timer to keep it from bothering us */
-	timer_delete(&gpu->hangcheck_timer);
-
-	kthread_queue_work(gpu->worker, &gpu->recover_work);
+	msm_trigger_recovery(gpu);
 }
 
 static void a8xx_sw_fuse_violation_irq(struct msm_gpu *gpu)
@@ -1204,11 +1201,8 @@ static void a8xx_sw_fuse_violation_irq(struct msm_gpu *gpu)
 	 * to legacy blending.
 	 */
 	if (status & (A7XX_CX_MISC_SW_FUSE_VALUE_RAYTRACING |
-		      A7XX_CX_MISC_SW_FUSE_VALUE_LPAC)) {
-		timer_delete(&gpu->hangcheck_timer);
-
-		kthread_queue_work(gpu->worker, &gpu->recover_work);
-	}
+		      A7XX_CX_MISC_SW_FUSE_VALUE_LPAC))
+		msm_trigger_recovery(gpu);
 }
 
 irqreturn_t a8xx_irq(struct msm_gpu *gpu)
diff --git a/drivers/gpu/drm/msm/msm_gpu.h b/drivers/gpu/drm/msm/msm_gpu.h
index e7912d2180a5..c87a6e32658f 100644
--- a/drivers/gpu/drm/msm/msm_gpu.h
+++ b/drivers/gpu/drm/msm/msm_gpu.h
@@ -816,6 +816,13 @@ static inline void msm_gpu_crashstate_put(struct msm_gpu *gpu)
 	mutex_unlock(&gpu->lock);
 }
 
+static inline void msm_trigger_recovery(struct msm_gpu *gpu)
+{
+	timer_delete(&gpu->hangcheck_timer);
+
+	kthread_queue_work(gpu->worker, &gpu->recover_work);
+}
+
 void msm_gpu_fault_crashstate_capture(struct msm_gpu *gpu, struct msm_gpu_fault_info *fault_info);
 
 /*

-- 
2.56.1

