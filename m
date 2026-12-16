Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443838;
	b=Md4jap/4znBueOHHQ0Pm4iW/Z4HMQuAK6vEJMaBfQNm3ETqLzQsWr3ibXJlDl/5Yqqrn
	 9SC9e/QG3uWJL0kWZ8qbLrBRAWp2Qa3CTz5CB2yG5GqDshizYGJSPNXEKxjTpXqV8ZiwF
	 attWvepQ0y6r3B93gkD5cJPsjybe3/D0cncsjb3AFhQl9cpCuCQBXv3yN2542FrI3x5LH
	 Igw5fNzx+pODL8pJGfyxoe9mEQBsd1EJ3DT2Euc0NZ2n5RFmZEkRyLJkI0ARGr6PJHbxS
	 hSjOsAIlTvXegfCJvjpM98Bxyb3pEotWFxhi3RcQDQtf1KJM2OaShzbBjoOUNZacKag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=U6x1FMyFuYH00NtEMLnlEoMk6J1Xf5aEGgrhWRp3cVg=;
	b=UTvP1I1sEwW5N3Ra2G+lqKh8U3bNgPAb1RmaBupYY+aAUcCFFaPaCGJEZhVCwkgnWnzO
	 hx00yj8o8MhGJ1QEY9cIybSzkxC4BPqzH7lsfCL2idHUQoxcxIjdix5lwlRf934MwK65w
	 9+TCsxQXXoey/mfMmLEVJL4pyyPhvpqj+1sx+5x4oSUgormhDHdUd43LodVrQPuvk1ZoY
	 0/eu+KkadZTt0lu9CGdMsLpEEl3iYb8KXXgMp293NNfGXRlf9n0uUE7vtnICC4/lshDfw
	 +llUMeyivqFStkcEVK/1TQeZZwQZrMwdFIuDubgBNoi4Ju2MlI/BRtU9vhhUoN8nfRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VatDdk4C;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67397606A33F
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 17:57:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67397606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VatDdk4C
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94b084a5172so33978285a.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:57:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797443837; x=1798048637; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U6x1FMyFuYH00NtEMLnlEoMk6J1Xf5aEGgrhWRp3cVg=;
        b=VatDdk4CPu9Qak0OI1LdULvvFghBdh79zL0MNgQRuHakh6K3rJT/+q/76v952ocNqe
         j9Huq6izMXRSx3dfHQI/e2R5x3OYrp+MTOTGCcXM/4gpWpuLEU3J5IBonhZeMbwXA8Sy
         hR44qfhV4tLtkKwo61TM0ZJ+fH6o32HNdj5FqrZWkyAScEh2HfNfL/3wfkO6g1apxIvv
         nt13uQyYNdhOxiUTkd6NLjqfXZjEfnz65BAwJafCyhBI7fq2ysO32+31OvxJ0XJxYdhM
         gqTKnDTdTpRVFoo2NQOwOmpaRNt1Diq50lDP552j+yfHpljCaJ1JDh5Ag20LOJD2xIj1
         bHuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797443837; x=1798048637;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U6x1FMyFuYH00NtEMLnlEoMk6J1Xf5aEGgrhWRp3cVg=;
        b=Is7wk7SRzeotz5S8Iz4YM1t2CAiBC0Sl6HuR4FrVFNDHbFNOMSMFsp4fg8DM7u36e+
         aieHQny1BO78yPy0BxndE8Qy8Ju48zvPhRtfh3NTe7QQhGIPKRzMVR2dkzn2HROCxGdB
         jPjYHhHIeuYu4gGXZ03TeK4v1EV/d5J/Fm6Li7K6gj1kyISiIt55eFAPjBubCrfTYVzf
         Czlg3HIE2ry6z1aCq42RBPqhmzfGfGEsb0z8NQf1jqoFocGEBg0MmxM2QXP9FQM36yC2
         SkL2RHf+KUgDeOPiFYvt34CmZya6UwXbyUebDNA30WDYr2DqBmtQ3y1n4lm67AalAwVx
         Zxxw==
X-Gm-Message-State: AB4q+uHpcWmIJ4zodIL+SJiKlapSr7GRDVhyD8LyeGzOoFb6zJayC+di
	OZD6+Swxg/LxOwSyV0uUAIuTRlS6YOB29UzA95662ts3UZiXWtouC9KJ
X-Gm-Gg: AZFdTZcdftUx/sz2wIiCVu6j7Trcnm+WSux+z+mGtx3j2DESLwXmjS+gK8pT+GvOu2l
	51kBzVL9yIOfVgv27i9b9GIlkcGVYtAmBewVP7xdhQcd99EEVsgjK+mlcjpDOvS7RSgb44yUmpw
	rzRA9yIHX6RhJw4l7IevJRFpHyNDrkrUUzuC30kHrSxK55Fi4UQJf3MnUJv2otiDQt8rfiN67aN
	43jmm50mChVPuZ5JNAhKuy2HUIr0Gao/KHdKBdPq6jk8flRoxrDPLbwtdDuKgOR/B/oxeARrcZ3
	XKVSy2IwgIfdQGiRE9f4GlD5wpAwO3eK89HIZqLFO1WivRMKZhQ4iXZGtLbistbSfOQjuTiDSBz
	VLxf0YTwqWlnaJITW57hkVN76uvVIT6f72wMrHBzbDQ7idm4WgWl+lJ3bKzmJmc5Gu4f6231UFA
	AYuZ0doA5V0Eeb1ZBBp5KRRTp/ktWAOOY6EdnfZOIESM6c6z4aMQXNIrBxPLCKwJvVcL1vQPNmN
	SYTwBxA/aUJ7NJ5ryWAaoAzwA3+70exfLgqCqfoGZrVB95vvrW20hAIb1wwItC1w9E+BGi9MQHS
	Z0WJEIA/S5E7jypSOjtErR95gzJEQwRmiZJ/r/6hHVy8/CyIkFm5Yt/ydDg4tDa3nQA12GO0DeG
	7I0E/JghV8AMfODU2CEvUKolmI6X4J+I=
X-Received: by 2002:a05:620a:a883:20b0:94c:9c7c:ab5c with SMTP id af79cd13be357-94d4a991f3amr555206785a.6.1797443837399;
        Wed, 16 Dec 2026 09:57:17 -0800 (PST)
Received: from [192.168.50.20] ([142.255.23.46])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3df62fdbsm228915185a.8.2026.12.16.09.57.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:57:17 -0800 (PST)
From: Connor Abbott <cwabbott0@gmail.com>
Date: Wed, 16 Dec 2026 12:57:13 -0500
Subject: [PATCH v2 2/2] drm/msm: Add MSM_PARAM_GMEM_BASE_V2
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
Message-Id: <20261216-b4-msm-gmem-base-a7xx-v2-2-2e079d2b7264@gmail.com>
References: <20261216-b4-msm-gmem-base-a7xx-v2-0-2e079d2b7264@gmail.com>
In-Reply-To: <20261216-b4-msm-gmem-base-a7xx-v2-0-2e079d2b7264@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797443833; l=2298;
 i=cwabbott0@gmail.com; s=20240426; h=from:subject:message-id;
 bh=PgtyzTotDGWQ0/qtgk2fvSFw9V93O6KjNDEnbJbvuH8=;
 b=wWBm85TWb9CbM8JvfS5yZEmtEOkDkBhpRbWBJM38sJJj4+QRPd9978n3YNgrIUvGcKb5Ddj7A
 22ACDtd6QCTATG4fFcQQzpierKIPHzmeX3fOmmzWtOtCb1hds6EZyQM
X-Developer-Key: i=cwabbott0@gmail.com; a=ed25519;
 pk=dkpOeRSXLzVgqhy0Idr3nsBr4ranyERLMnoAgR4cHmY=

We can't fix the existing MSM_PARAM_GMEM_BASE since old userspace
accidentally relies on us returning the wrong value on some a7xx GPUs.
Instead we have to create a new parameter and migrate everything over to
it. However we can fix MSM_PARAM_GMEM_BASE to use the single source of
truth for GPUs where Mesa doesn't rely on it being broken.

Signed-off-by: Connor Abbott <cwabbott0@gmail.com>
---
 drivers/gpu/drm/msm/adreno/adreno_gpu.c | 15 +++++++++++++--
 include/uapi/drm/msm_drm.h              |  1 +
 2 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.c b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
index 2c0f4d4dad91..9e31cb88f2b9 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
@@ -383,12 +383,23 @@ int adreno_get_param(struct msm_gpu *gpu, struct msm_context *ctx,
 		*value = adreno_gpu->gmem;
 		return 0;
 	case MSM_PARAM_GMEM_BASE:
+		/*
+		 * This is wrong! However it is kept for backwards
+		 * compatibility with (broken) old userspace. Older Mesa relies
+		 * on this being 0 for ADRENO_6XX_GEN3 up to A7xx, but the
+		 * actual value is non-zero for some A7xx. It still relies on
+		 * it being correct up on A6XX_GEN1 through A6XX_GEN2, so still
+		 * return the correct value there.
+		 */
 		if (adreno_gpu->info->family >= ADRENO_8XX_GEN1)
-			*value = SZ_64M;
+			*value = adreno_gpu->gmem_base;
 		else if (adreno_gpu->info->family >= ADRENO_6XX_GEN3)
 			*value = 0;
 		else
-			*value = 0x100000;
+			*value = adreno_gpu->gmem_base;
+		return 0;
+	case MSM_PARAM_GMEM_BASE_V2:
+		*value = adreno_gpu->gmem_base;
 		return 0;
 	case MSM_PARAM_CHIP_ID:
 		*value = adreno_gpu->chip_id;
diff --git a/include/uapi/drm/msm_drm.h b/include/uapi/drm/msm_drm.h
index 3d363f12f66a..d48db0f5085b 100644
--- a/include/uapi/drm/msm_drm.h
+++ b/include/uapi/drm/msm_drm.h
@@ -118,6 +118,7 @@ struct drm_msm_timespec {
  */
 #define MSM_PARAM_EN_VM_BIND 0x16  /* WO, once */
 #define MSM_PARAM_AQE	     0x17  /* RO */
+#define MSM_PARAM_GMEM_BASE_V2 0x18 /* RO */
 
 /* For backwards compat.  The original support for preemption was based on
  * a single ring per priority level so # of priority levels equals the #

-- 
2.55.0

