Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455587;
	b=hYZtILFj0xgwVdMtT+XRTQViORrwc1EyNL9NpdUfe/fjXOPQ1A1i1NPDn+081LCXEYyq
	 BUbZ7rxMV6HjnX7IoScOdbKJCY9ISwI/r7openCDn8oo9KRVLTJQR349w7tsh5O63z94g
	 rPNhiTCJU3Mzf/v32KmSxe7KeoLd9QFd+gPnas97gjH5ShSl39GEDdQw8Xq1tkLEcw6lQ
	 LIC6SSASH7sgV1Nc1/3/GZqYIRFx8XsnSSaj6ALQFCq1qcPf4TnYJMJ/pxZEWCWeO2+8S
	 kTpNgR+kV85fPtYK7cxDb2dfdvSzugnjQesZjmO73tjQgGl7KaB3N9TjcD73FRH1k5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=VyaUoO4O7gJpc4l3jK+r2nloA6H3ZfWt54XwWWLQ/Oc=;
	b=c1oFq4f/2E9tk/nNiGJxFvDrVQV7PgU+cKqyOEkGtLdaPaJixWBI8IfKEkA7Ly22jiqb
	 +iS5/nNK9L6JI86Yt7Rzv96rgEwu2drrsmEE/ebjudePHbGhymXUKWmzXRRmgGdAc+Gg/
	 jxjBybBoifx11WwPdvSlIV/GURDiRfsyDp/+qDMy+sb7NgmXAD74saxLDiAAey7EO3ZAD
	 y9FwtlxL74f8qKn4qoZzHYAfmZh2cdaJbrt0+FPTzifpS043MBDABSMtw5QeMPAaJjyTJ
	 s22QsO54GP8M9pthwFO4G4SwxUT2CjTzeTKc7Ujbisw1h7TKAG/pF7CoqH3jhgYrZDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wwNEao0l;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8077606A322
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 21:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8077606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wwNEao0l
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94d9ac6e454so2161785a.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:13:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797455585; x=1798060385; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VyaUoO4O7gJpc4l3jK+r2nloA6H3ZfWt54XwWWLQ/Oc=;
        b=wwNEao0lugaJdh74e4bNG8aAIXnx0qVFYdmC/L3fAjrkc0dOElA3bOhXldSJaOR+Oc
         z9wQRkMkMbu1qnJ619cyMvHD6M5fC8qjwX0osLZ1Qqb3utphnj3gaDFT9B6v/xa0VaBG
         pE8czhxHgnQRBU4i/P10h6lYfZ+6xxLliprN+JuMKejLdYf5IINbKGDxybxxpqc2AsmF
         F5zM72jL4zWxrmNmitz2q2TXTPvyN/FMpDytmDwSGO8yQm+zF+iHPmWc0jLQerNsEcJ4
         4n1KBIR800ZKrnoq+M1SPAfJ2uIDa94z/5vJpbcOPJDhUhuyEVTQ0PJyuhBgKA2qDtN6
         NDMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797455585; x=1798060385;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VyaUoO4O7gJpc4l3jK+r2nloA6H3ZfWt54XwWWLQ/Oc=;
        b=XqeKT4JITOjbhKh3Jf6k17sG+8uRlx6xF4C4ueVaOg0Vy7p0cmVHkq+JOHdEADB0Gc
         EmQ9SeGtaxpcH2zDz9l1GwMAwVaFzIbhMVO2e4kQySqjGTthFBy73MUf+v4ov+cCOJhV
         gpYVi9VExGBepNfwFGX2fswS2c15I4ACWOGkX8M/GOf37VeR6KMo/WftHLYc42O7RqQN
         H7FVedF7cJybQmY3gDkQzsaGKeWyxL9JIr2PxQbsm+b6o+iEdsUqtEeJ8kQAdxM80OG6
         ErpwUuVjRrmXhOEGvdpyua6WlSaa2yhDBdnvrKu/fVP3HTONGxmSUMFkZmdY+l/FGT9q
         sX5w==
X-Gm-Message-State: AB4q+uE2+lgZJ69LOrYFCYWIyRypR3OKstH9SBfnv7r2BWXLexU5TDjV
	ZOdhunuQNM+W22XN54744ZiBYv1WfZhU+G1qthUMMqsomcg1j5Ox2vhX
X-Gm-Gg: AZFdTZcDhNEDTnQG7HkVeLawf5rxk8BXeVOs+0YBRwvMf9b5easwme6GWhklwbn4OM8
	tAI+lLIwPqCqZkBEmGKuZqIb5YAfC1/2pXWRzaT2rnw+rsjMjwAWWR7zmNS2aSYf7aVUTgltXIL
	jLcvBrDmJerQ/l1MuhSOYRrQyGzzhLOrwmtpRV90y/6RQTPCR2HFNA/s/5bV8EQoIf5N1iEUvHF
	rlq/2V3A3hEwh/ojocw88L7AHOA4zdO7B2xOXCr32W+Y0/9c/v45k4BrmFRl1zCdY6hBVEaHf6g
	pfGJw2a+BvpAxQ4XerJDzHtLMwEzuzlewlseWgHxNjHHw5I0pNrfS9FNqTYuzWJwJEo5y7yJCZX
	7L0V7ZtrEDarQy+2wynsrCvESgDHjXqYVs7FXBqTmMXJ75nPaxLE7CYVrgreiFY3NG5iT36kCn0
	LRC0TTQDzuitFgxmphad6riMKbxcQpeM4d+htWTY5Soukko0giqP+0sibk7hFpJVKocoyK9FflW
	g0OU7NghOMKmKLN7kqlnsVnPDBOWtfEs18xIPFlgS6cgE7TQZyThAyO4xWVw09ZoHRKqqRFTrbQ
	2SSkJ7V8ByJl3F5FueFhKO3ZDBLLxOmyaNLzhsgTpnnWZmeix9HzNOujqm1Q3juOL3Bhj+pAEX/
	ZSXE0AjsT6A==
X-Received: by 2002:a05:620a:1194:b0:94a:fdd6:11c0 with SMTP id af79cd13be357-94d49b0d53bmr732277685a.6.1797455585442;
        Wed, 16 Dec 2026 13:13:05 -0800 (PST)
Received: from [192.168.50.20] ([142.255.23.46])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3ea7f459sm265005285a.26.2026.12.16.13.13.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:13:05 -0800 (PST)
From: Connor Abbott <cwabbott0@gmail.com>
Date: Wed, 16 Dec 2026 16:11:46 -0500
Subject: [PATCH v3 1/2] drm/msm: Split GMEM base determination from
 programming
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
Message-Id: <20261216-b4-msm-gmem-base-a7xx-v3-1-757f87bba9c5@gmail.com>
References: <20261216-b4-msm-gmem-base-a7xx-v3-0-757f87bba9c5@gmail.com>
In-Reply-To: <20261216-b4-msm-gmem-base-a7xx-v3-0-757f87bba9c5@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797455583; l=5572;
 i=cwabbott0@gmail.com; s=20240426; h=from:subject:message-id;
 bh=3Y9aoX6wwZkxVFh3O4VGHIIkmcJJVsxshR5CfGvJc7k=;
 b=j/di9Ga3Bi3+M9n5sV9gzD2RumD1EPsVlnDO6xm5An3HE3XsTOcfStGyN8mOcWbM5d3C56Rvh
 UBvv5spnVG9CxV2ZiiUTvvpHnQFzSJDubOVqtzxR+XVL6OCixxfnUMg
X-Developer-Key: i=cwabbott0@gmail.com; a=ed25519;
 pk=dkpOeRSXLzVgqhy0Idr3nsBr4ranyERLMnoAgR4cHmY=

Create a gmem_base field in adreno_gpu, initialize it, and use it when
writing the various registers with the base of the GMEM aperture in
UCHE. This ensures that it will not go out of sync with the parameter
returned to userspace anymore.

Signed-off-by: Connor Abbott <cwabbott0@gmail.com>
---
 drivers/gpu/drm/msm/adreno/a5xx_gpu.c   |  4 ++--
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c   | 14 ++++----------
 drivers/gpu/drm/msm/adreno/a8xx_gpu.c   |  7 ++-----
 drivers/gpu/drm/msm/adreno/adreno_gpu.c | 13 +++++++++++++
 drivers/gpu/drm/msm/adreno/adreno_gpu.h |  2 ++
 5 files changed, 23 insertions(+), 17 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
index 1a3594b4cf3d..ee22942fd4db 100644
--- a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
@@ -785,9 +785,9 @@ static int a5xx_hw_init(struct msm_gpu *gpu)
 	gpu_write64(gpu, REG_A5XX_UCHE_WRITE_THRU_BASE, adreno_gpu->uche_trap_base);
 
 	/* Set the GMEM VA range (0 to gpu->gmem) */
-	gpu_write64(gpu, REG_A5XX_UCHE_GMEM_RANGE_MIN, 0x00100000);
+	gpu_write64(gpu, REG_A5XX_UCHE_GMEM_RANGE_MIN, adreno_gpu->gmem_base);
 	gpu_write64(gpu, REG_A5XX_UCHE_GMEM_RANGE_MAX,
-		0x00100000 + adreno_gpu->info->gmem - 1);
+		adreno_gpu->gmem_base + adreno_gpu->info->gmem - 1);
 
 	if (adreno_is_a505(adreno_gpu) || adreno_is_a506(adreno_gpu) ||
 	    adreno_is_a508(adreno_gpu) || adreno_is_a510(adreno_gpu)) {
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index b28874ef9576..896950dd766b 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -1187,7 +1187,6 @@ static int hw_init(struct msm_gpu *gpu)
 	struct adreno_gpu *adreno_gpu = to_adreno_gpu(gpu);
 	struct a6xx_gpu *a6xx_gpu = to_a6xx_gpu(adreno_gpu);
 	struct a6xx_gmu *gmu = &a6xx_gpu->gmu;
-	u64 gmem_range_min;
 	unsigned int i;
 	int ret;
 
@@ -1282,17 +1281,12 @@ static int hw_init(struct msm_gpu *gpu)
 		gpu_write64(gpu, REG_A6XX_UCHE_WRITE_THRU_BASE, adreno_gpu->uche_trap_base);
 	}
 
-	if (!(adreno_is_a650_family(adreno_gpu) ||
-	      adreno_is_a702(adreno_gpu) ||
-	      adreno_is_a730(adreno_gpu))) {
-		gmem_range_min = (adreno_is_a740_family(adreno_gpu) ||
-				  adreno_is_a722(adreno_gpu)) ? SZ_16M : SZ_1M;
-
-		/* Set the GMEM VA range [0x100000:0x100000 + gpu->gmem - 1] */
-		gpu_write64(gpu, REG_A6XX_UCHE_GMEM_RANGE_MIN, gmem_range_min);
+	if (adreno_gpu->gmem_base) {
+		/* Set the GMEM VA range [gpu->gmem_base:gpu->gmem_base + gpu->gmem - 1] */
+		gpu_write64(gpu, REG_A6XX_UCHE_GMEM_RANGE_MIN, adreno_gpu->gmem_base);
 
 		gpu_write64(gpu, REG_A6XX_UCHE_GMEM_RANGE_MAX,
-			gmem_range_min + adreno_gpu->info->gmem - 1);
+			adreno_gpu->gmem_base + adreno_gpu->info->gmem - 1);
 	}
 
 	if (adreno_is_a7xx(adreno_gpu))
diff --git a/drivers/gpu/drm/msm/adreno/a8xx_gpu.c b/drivers/gpu/drm/msm/adreno/a8xx_gpu.c
index cfd72470f0b6..de6f1ecb5282 100644
--- a/drivers/gpu/drm/msm/adreno/a8xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a8xx_gpu.c
@@ -644,7 +644,6 @@ static int hw_init(struct msm_gpu *gpu)
 	struct a6xx_gpu *a6xx_gpu = to_a6xx_gpu(adreno_gpu);
 	struct a6xx_gmu *gmu = &a6xx_gpu->gmu;
 	unsigned int pipe_id, i;
-	u64 gmem_range_min;
 	int ret;
 
 	ret = a6xx_gmu_set_oob(&a6xx_gpu->gmu, GMU_OOB_GPU_SET);
@@ -676,10 +675,8 @@ static int hw_init(struct msm_gpu *gpu)
 	gpu_write(gpu, REG_A8XX_RBBM_PERFCTR_GPU_BUSY_MASKED, 0xffffffff);
 
 	/* Setup GMEM Range in UCHE */
-	gmem_range_min = SZ_64M;
-	/* Set the GMEM VA range [0x100000:0x100000 + gpu->gmem - 1] */
-	gpu_write64(gpu, REG_A8XX_UCHE_CCHE_GC_GMEM_RANGE_MIN, gmem_range_min);
-	gpu_write64(gpu, REG_A8XX_SP_HLSQ_GC_GMEM_RANGE_MIN, gmem_range_min);
+	gpu_write64(gpu, REG_A8XX_UCHE_CCHE_GC_GMEM_RANGE_MIN, adreno_gpu->gmem_base);
+	gpu_write64(gpu, REG_A8XX_SP_HLSQ_GC_GMEM_RANGE_MIN, adreno_gpu->gmem_base);
 
 	/* Setup UCHE Trap region */
 	gpu_write64(gpu, REG_A8XX_UCHE_TRAP_BASE, adreno_gpu->uche_trap_base);
diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.c b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
index f527ea1aaab9..2c0f4d4dad91 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
@@ -1209,6 +1209,19 @@ int adreno_gpu_init(struct drm_device *drm, struct platform_device *pdev,
 	adreno_gpu->chip_id = config->chip_id;
 	adreno_gpu->gmem = config->info->gmem;
 
+	if (adreno_is_a8xx(adreno_gpu)) {
+		adreno_gpu->gmem_base = SZ_64M;
+	} else if (adreno_is_a740_family(adreno_gpu) ||
+		   adreno_is_a722(adreno_gpu)) {
+		adreno_gpu->gmem_base = SZ_16M;
+	} else if (!(adreno_is_a650_family(adreno_gpu) ||
+		     adreno_is_a702(adreno_gpu) ||
+		     adreno_is_a730(adreno_gpu))) {
+		adreno_gpu->gmem_base = SZ_1M;
+	} else {
+		adreno_gpu->gmem_base = 0;
+	}
+
 	gpu->allow_relocs = config->info->family < ADRENO_6XX_GEN1;
 	gpu->pdev = pdev;
 
diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.h b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
index 5598eb336be2..ddabe063a5f7 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_gpu.h
+++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
@@ -209,6 +209,8 @@ struct adreno_gpu {
 	/* GMEM size available to userspace, see a8xx_gpu_get_slice_info(): */
 	uint32_t gmem;
 	uint16_t speedbin;
+	/* the base of the GMEM aperture in UCHE. */
+	uint64_t gmem_base;
 	const struct adreno_gpu_funcs *funcs;
 
 	struct completion fault_coredump_done;

-- 
2.55.0

