Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366879;
	b=NYyrcoOEIgaM59UoDX2NfSqN3ENAmIUKzlkQ9p2HeXpaEBadI5Zbb3xhCIatzEwoRhzF
	 PpDoQ8MfuglIQjA5TS6zW10dls2B1mO7qL3MxYbSTGV4SymHb2rJTuZgmfOU2aDrcn9NS
	 l5FSDR5yJrKYvbJP5dY239SKX7jOfCTpmBVMdUH5ftfvIm4yGMBWW38GRnnMxWzXZvum+
	 ou7haQofe5Frk9m8LPIFRAY9UEpxBWzaaLhVfmpOXmbIo+BmJmp3FKyWNfivPcHmS7syG
	 KXoaUCee60pMyNGY+0pfG5OJFNKOHAD7NGmnS3w6/uQGH1Kmqh+AgJYYSpweVb+QRuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kgB8/nrAtjnR1M/LLpkH9tcflwA+zBW237XfaJLN9Hk=;
	b=ucpjJlYXD9kMHbBX36QTjvlozXM75Ll0WTHx3BEvpkbVF9uyo0z3+WHd+QoUXG34vyUH
	 Y2NN2KI9kzCBD5fT8HfEn3BygroS0eiw75Y5uc1XJe7P0YAWd3lO4dMYBh+5WsQlhR1QK
	 3hBlJqGSYLWidEji7uAoHwxrW6ld4NKWh9LnhNoRoGwC08wCCOywH8mno+/K8G21NBbtI
	 7clRYGk6F+KuMN4BUg6F4WGdjbGX5qf5EMUJYUGfSs236GTutEbBamUNAX/3bM5xmjHdz
	 GV2YtQy+YBohOFMohCLBwdVgQI0vgqkPGdFvf3fmXsW3gf4IeR4bGTfJUrhpF1GyJzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ftzBLd/G";
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E200C606A32C
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 06:47:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E200C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ftzBLd/G
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8d2d4cdb478so334220b3a.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 22:47:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796366878; x=1796971678; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kgB8/nrAtjnR1M/LLpkH9tcflwA+zBW237XfaJLN9Hk=;
        b=ftzBLd/Gq3WcnQpjx2+RCesVgb3v3QUyctN6/Q+996PWqCBNJdcMsBOywEztanhKUK
         6VnbeJwvkUfvByw2K2F9LePwS8FiCFhPU0+JDyAGKVMRLO+rUVoy9++l0riYD77eQDPk
         w9UyqeMgXzi4xoFJZ4f/1axaCOsVaqC+lBUn1Q8B8bo35bwWhkTfmh2BKisO99tkYgkb
         ANvixyfK/t1yR6NWNW341oPouwBnDbx0LIZki5RpLbBhtIJBA4XOLh3aeBSkAuxB95X5
         avvvWssl1TuVNWiUywchSVOEY9+7KIrSPeRAWOeTfahwnQrlBpT0YkrZg0bTEjzREYi1
         YAyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796366878; x=1796971678;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kgB8/nrAtjnR1M/LLpkH9tcflwA+zBW237XfaJLN9Hk=;
        b=F30DyMVRyHrKEwDMCJXtoZqEKGor1iZ1wfUkhAyYSSjsyBJShJacr8w0fKgFkz8Be/
         Xpy0MkHZdnK1rj/34Bg61NVggam8bJ5ktG6XMGJYtozDcIiLMiQzfUASRu8ekr/bNi7S
         gY08mJpNzZzTysry2bvluP89WSd3sUIGf6XQLIAdb3sDHmorHvKYMKAtcfg9cdIqr6Qt
         +AOvWaApLy401StYw8gScd6NXbsm3cmi4Uv2IEEIV7Fu3HdCbMbjZPs+jmBkdfmCnUDi
         56KCQabRIqGYy2zLcpUOuJ7/oBZ+1MfZztMeQRuUQUHSBERLQI4YJvlNv1TCIXa8aMcx
         DgUQ==
X-Forwarded-Encrypted: i=1; AL+hErHanYRBw6cp8rdsVxQ71qLjmvixKySTPVDIV3jk5D/rghPhgQeEU+8CrcaCVsDwqS+aH8KzUT0UJnZXzOlr@vger.kernel.org
X-Gm-Message-State: APuU4Z+J6t6iLpuPeUvmtKqA1fD7zRLGHPMa6lro/M1Pjjwy3kFD/Kwt
	8Z5wmFZosDK/LId65KhvbWWRlySXOI4mJCFsmTaAtDIZgto+vrwb1aWK
X-Gm-Gg: AZFdTZfUEd2EAEbaroJkzqeRVVgFkjgjWjSZVv8M8xM3KJMdyP2ImuDdu0eMtf2y78K
	2YdoYPHcwv0emx/uorzz31n8ptWMXeS0aBJPRe794hA7xdF6ZVU3nhscnVe2ooeNZN5rGT68ASb
	9JzDUnomWjpQM+TCm3C3nU4WYDOWcdNqc8L9e58FsdQ44HSDh+qbgLV5htFXJg6PskROjez6k3N
	kHLMuczWMm94a+dq62tD9Ihg60IsygPTbhmjYdWQkbA7mjPcovX3+FDnR/QvCz2+uFGexUA99kJ
	kRteml/GR4+QMeQETh5rbyTTOAazvwFSYEn3mdEoFXsD3XqsIedaju2Q8OCLWIYRx2XOphdNQrR
	l+yWEnQrCjtpCHntDQ6110gbUDkTZyhTJ7zC4a+lMJA6Qw9RlQTJtHyM7KYqspmQViOOk1LOpx/
	y8eWOyH19dWFfbMemLVOG5lIR5YQVx/5YWyj309ClIqNHIy2lLka0wFhLczqXF/RLsgGEXVjnnY
	xYx7R1UXDkdkCuSMF5vm4VIngOfRI9kQjUvzaQzNnnchAijb3WQZbVavppecejiNPz7gpVYtyPN
	raNNWEj9EG+dD2U=
X-Received: by 2002:a17:90b:5904:b0:3ab:1b1c:8a70 with SMTP id 98e67ed59e1d1-3b5e06bbad5mr903332a91.38.1796366878079;
        Thu, 03 Dec 2026 22:47:58 -0800 (PST)
Received: from dell ([58.246.183.50])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce12355f3f4sm727078a12.7.2026.12.03.22.47.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:47:57 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Sean Paul <sean@poorly.run>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/msm: fix double put of memptrs_bo on msm_gpu_init() failure
Date: Fri,  4 Dec 2026 14:47:42 +0800
Message-ID: <20261204064742.851564-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

In msm_gpu_init(), gpu->memptrs_bo is allocated with
msm_gem_kernel_new(), which maps vaddr, pins the IOVA, and returns a GEM
object with a single reference (refcount == 1).

If creating a ringbuffer (msm_ringbuffer_new()) or initializing
performance counters (msm_perfcntr_init()) subsequently fails and jumps
to `fail:`, msm_gpu_init() destroys gpu->rb[i] and clears each slot to
NULL, then calls msm_gem_kernel_put(gpu->memptrs_bo, gpu->vm) -- dropping
the sole reference and freeing the GEM object -- without clearing
gpu->memptrs_bo to NULL.

All Adreno callers (a2xx_gpu_init(), a3xx_gpu_init(), a4xx_gpu_init(),
a5xx_gpu_init(), and a6xx_gpu_init()) respond to a non-zero return from
msm_gpu_init() by calling <gen>_destroy() -> adreno_gpu_cleanup() ->
msm_gpu_cleanup(), which unconditionally calls
msm_gem_kernel_put(gpu->memptrs_bo, gpu->vm) a second time on the
already-freed object.

Exercising msm_gpu_init() followed by msm_gpu_cleanup() in an x86_64
KASAN QEMU guest when msm_ringbuffer_new() fails with -ENOSPC triggers a
use-after-free in msm_gem_kernel_put():

  [drm:msm_gpu_init] *ERROR* could not create ringbuffer 0: -28
  BUG: KASAN: slab-use-after-free in msm_gem_kernel_put
  Call Trace:
   msm_gem_kernel_put
   msm_gpu_cleanup

Set gpu->memptrs_bo = NULL after msm_gem_kernel_put() in msm_gpu_init()'s
`fail:` path so the subsequent msm_gem_kernel_put(gpu->memptrs_bo, ...)
in msm_gpu_cleanup() returns early on IS_ERR_OR_NULL(bo).

Fixes: cd414f3d9316 ("drm/msm: Move memptrs to msm_gpu")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Testing:
- Compiled drivers/gpu/drm/msm/msm_gpu.o with W=1 on x86_64
  (CONFIG_DRM_MSM=y, CONFIG_COMPILE_TEST=y, CONFIG_KASAN=y) with 0
  warnings and 0 errors.
- Verified in an x86_64 KASAN QEMU guest using a reproducer module that
  triggers msm_ringbuffer_new() failure (-ENOSPC) in msm_gpu_init()
  followed by msm_gpu_cleanup(): before this fix it reliably triggered
  KASAN slab-use-after-free in msm_gem_kernel_put() and a fatal wild
  memory access panic; with this fix, 10 consecutive iterations returned
  -ENOSPC cleanly with gpu->memptrs_bo == NULL and 0 KASAN, BUG, or
  WARNING messages on unload.

 drivers/gpu/drm/msm/msm_gpu.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/msm/msm_gpu.c b/drivers/gpu/drm/msm/msm_gpu.c
index 831911904..6d95d8cfd 100644
--- a/drivers/gpu/drm/msm/msm_gpu.c
+++ b/drivers/gpu/drm/msm/msm_gpu.c
@@ -1034,6 +1034,7 @@ int msm_gpu_init(struct drm_device *drm, struct platform_device *pdev,
 	}
 
 	msm_gem_kernel_put(gpu->memptrs_bo, gpu->vm);
+	gpu->memptrs_bo = NULL;
 
 	platform_set_drvdata(pdev, NULL);
 	return ret;
-- 
2.53.0
