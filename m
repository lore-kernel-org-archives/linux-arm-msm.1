Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796859570;
	b=iKumzeMOK60bZhC7tD0OkBxAkJR71CvatOZpADMQhO4jViTQoF8QfsDJBqmBAtcdogBc
	 6y6B8VdgXteVj6aJ5Hk/YI4LBTcIHTbI1Df0NrsAgrg71jRR5aTHEe+rx55qX9drFmG7j
	 0dJkwsHwmvEyT7h8Wk/PY8gFHhGMLTPVy1Akz+JYURrmfDX8j68G1wAzG+rxDqTpFiwVX
	 1Ktv7UvD/3av/ScOk8Y1SWHyFkqvBtPUGIVczP2P7seNk8Hgltv/betEdB2tiLAWlTwzv
	 dI20bNP+T/h75qdnfzUhgmfhUTve58cbCreGAtlzroGaxXMCZ4TVWVFnI48A4w44BMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796859570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=JTopFPRE1SjKT5P+fZPLv9JGFdEnsVZq9GtRvNfkKzc=;
	b=TRf+/z5dLudveudAP/0BqZhJN5BcCyb7HO9ae/S61RO2gnC5TiUS1Wa6s3FRBMUf6emZ
	 roX/I/qRp8jdc+sT5mzPMPu5hhwoBztzP4Cp3fd6/HUFchdQnE1zNK1QeM3jgYipX10WV
	 ghzfFAWp2lxQUy37J27kwe4Y+RlYgy3qRbv31DfCCeNyK0zAPcgUxE65Uf6328CSzEv0r
	 z08lGSuMah26WfrvOm58QR5mjRbMVhxyAREpdXFIGmywlPg7fppBX88CXxrUoZJHfqbz7
	 TAWE4z8ScVk2+/mJHzqf72KuW6cWzwLQ4q84V7kyXW9BG0vkggxaQHATQm9iVApayWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sR1ghxxl;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 044FC606A323
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 23:39:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 044FC606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sR1ghxxl
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-5593a1c6c2cso1170551cf.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 15:39:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796859569; x=1797464369; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JTopFPRE1SjKT5P+fZPLv9JGFdEnsVZq9GtRvNfkKzc=;
        b=sR1ghxxlHCheR0/r7dHvBW9qTkrBxfFgSjcIyyQ46F4SK+cjVjikyf9/rSLE8Ut957
         43RDc/T51bgFHeHfCN08M6evxHzB0VHEdIbKh1QSxqXRqYU+u1miTvZfzMBS01xGlGue
         /8+XRrrL+bSxuAlMGVf3Bay0Hq1/ZqbzkZIdhHECPJuFAKM76/7M33DErFw+/rZldA4f
         gtksupg1s3wlMU1syLKmKIKpqxiYmT7GTriaDJZ7AOqlQzgEzgTBQBakdSVQv2eU/aKL
         +F1Fm9yF+alu+8moFTwrG0QXJEy5+yoIp0yp+JSMLwBevDPk9YtYFUc9dbGI/4UZBNBz
         +Law==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796859569; x=1797464369;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=JTopFPRE1SjKT5P+fZPLv9JGFdEnsVZq9GtRvNfkKzc=;
        b=kEa7aNF7Q3mekZ5/jPKZUzOeWWXHAGBrs7GrbR3Z+H4fh1lcyUASXwRyIb5IjEKVfj
         4amvLMyNueZuzfrWhona2nz+afrvoE2x2kwss8DpaaarLfeqmNSGeezN2ZxdSwd+33UY
         T6EZBmnGqf8KWtNarGLjz4GBH+CGOxTSTZykPwu5IfFzeSruoETDaxjnc+3DPskIi6Wj
         ux/yMcwLNAvtMnXUNaz97EvFQd30GrcwPtxbJeHQcd6tfqrY+LdYlGKTnj7Dac08kp3k
         vZmRdIMdgUbi31iV9I9kc9lsgCgJrg3SLjS8rKHQmsHSJzKzOs7fDZ4K8YMNX5xETaY2
         uxRg==
X-Gm-Message-State: AB4q+uE3mJYQI+mnp+WhauDJw1D3wte7iRHB3fnWlBUAYnxn6QWPJ1EY
	rr9ups0ZEVK1XuH2NfC/OQYvh5CZoz/9qbu1PCSYak3pr1vwIkW2kFZK
X-Gm-Gg: AZFdTZdEs0g1HYhmx9ISQuwS41G2bBkyJ+iqvmE9n1olkbsi8tWZahqLEo6UGONAsNb
	Cq4P2mmN+XR+PSkFSN9XGbgW0DgO3GyCmwOn+KllxT3XEFX8cWResxJnRwe8yyA1twbMOBqMh3D
	SWdmph9ALkd+64cdLJ3o1mQXM7vJzCrSDS9I6VS5kYzrm22NM4BSjkchS3OHHMCdLQnZltZlLx/
	g2sw/ictfIsm/DsMMmHnKb8N7B78zbbbKNrN97BniGg/XUWfQLtL1FNYO09OF8QlwnNvsuPK+3q
	84z3NwwMSE8/yk0QyL2z9yWaZPEeGmm58H3Gh2e0WKZerOEp5VeaE40x648/Oj0s6ZwFQnBFPlK
	L1l1EaZD5UqktypfLwqt434O+6a+Ca6YKE9VTsC4gmBfpU6QrGsLnqe9ndvvRmosGT6KoV5t3EY
	5faKy13C1+pqAardDR6nb56U3Tz3d+Ilri+BVw34qa6DmT+xd9x7C5zwRY3SAVuzOV2DEsq3G+b
	FmhXBHv4mvoX6as1+8X8Z2NJw01yqgr4GRmnb62ZMX80k6cAFyvjEz7XoWxZy4E2LKk5RrySN3C
	uMW9ljfF9nP5rPl6VF4r907meMZ9K2L52wWXnTpwUeFHyd4bHvnpxPY8vOVihLolWw==
X-Received: by 2002:a05:6214:1d2e:b0:921:ded4:98ed with SMTP id 6a1803df08f44-923c34321a7mr91151446d6.0.1796859568818;
        Wed, 09 Dec 2026 15:39:28 -0800 (PST)
Received: from [192.168.50.231] ([142.255.23.46])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c315c381sm29094246d6.25.2026.12.09.15.39.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 15:39:28 -0800 (PST)
From: Connor Abbott <cwabbott0@gmail.com>
Date: Wed, 09 Dec 2026 18:39:26 -0500
Subject: [PATCH] drm/msm/a6xx: Create preemption counter record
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
Message-Id: <20261209-drm-msm-preempt-counter-v1-1-105307c82aea@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2MywqAIBAAfyX23IIJPexXooPWWnvQYq0Ion9PO
 g7DzAOJhClBXzwgdHHiLWaoygKm1caFkOfMoJVuKq0MzhIwpIC7EIX9wGk740GCnVHW+bp1xjv
 Idfae7/88jO/7AdCxVzBpAAAA
X-Change-ID: 20261209-drm-msm-preempt-counter-890abf57b9fb
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sharat Masetty <smasetty@codeaurora.org>, 
 Antonino Maniscalco <antomani103@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Connor Abbott <cwabbott0@gmail.com>
X-Mailer: b4 0.14.3

When we initially brought up preemption, we thought we could skip this
because we disabled save/restore of performance counters. However it
turns out that the counter record is also used to save/restore
RBBM_PIPESTAT_* counters, and these do need to be saved/restored. Create
the extra preemption record and set its address in CP_SET_PSEUDO_REG.
This fixes save/restore of RBBM_PIPESTAT_* on preemption.

Fixes: e7ae83da4a28 ("drm/msm/a6xx: Implement preemption for a7xx targets")
Signed-off-by: Connor Abbott <cwabbott0@gmail.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c     |  7 ++++---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.h     |  3 +++
 drivers/gpu/drm/msm/adreno/a6xx_preempt.c | 11 +++++++++--
 drivers/gpu/drm/msm/adreno/a8xx_preempt.c |  6 ++++++
 4 files changed, 22 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index 4f047e260621..04e3626d5749 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -466,9 +466,10 @@ void a6xx_emit_set_pseudo_reg(struct msm_ringbuffer *ring,
 	OUT_RING(ring, 0);
 
 	OUT_RING(ring, COUNTER);
-	/* seems OK to set to 0 to disable it */
-	OUT_RING(ring, 0);
-	OUT_RING(ring, 0);
+	OUT_RING(ring, lower_32_bits(
+		a6xx_gpu->preempt_counter_iova[ring->id]));
+	OUT_RING(ring, upper_32_bits(
+		a6xx_gpu->preempt_counter_iova[ring->id]));
 
 	/* Emit postamble to clear perfcounters */
 	preempt_postamble = a6xx_gpu->preempt_postamble_iova;
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.h b/drivers/gpu/drm/msm/adreno/a6xx_gpu.h
index 2ab8e29ca781..e5948e261b90 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.h
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.h
@@ -89,6 +89,7 @@ struct a6xx_gpu {
 	struct drm_gem_object *preempt_bo[MSM_GPU_MAX_RINGS];
 	void *preempt[MSM_GPU_MAX_RINGS];
 	uint64_t preempt_iova[MSM_GPU_MAX_RINGS];
+	uint64_t preempt_counter_iova[MSM_GPU_MAX_RINGS];
 	struct drm_gem_object *preempt_smmu_bo[MSM_GPU_MAX_RINGS];
 	void *preempt_smmu[MSM_GPU_MAX_RINGS];
 	uint64_t preempt_smmu_iova[MSM_GPU_MAX_RINGS];
@@ -215,6 +216,8 @@ struct a6xx_preempt_record {
 
 #define PREEMPT_SMMU_INFO_SIZE 4096
 
+#define PREEMPT_COUNTER_SIZE 4096
+
 #define PREEMPT_RECORD_SIZE(adreno_gpu) \
 	((adreno_gpu->info->preempt_record_size) == 0 ? \
 	 4192 * SZ_1K : (adreno_gpu->info->preempt_record_size))
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_preempt.c b/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
index df8d4f3e8d4c..e1b528a0e1ac 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
@@ -265,6 +265,12 @@ void a6xx_preempt_trigger(struct msm_gpu *gpu)
 	/* Set the keepalive bit to keep the GPU ON until preemption is complete */
 	a6xx_preempt_keepalive_vote(gpu, true);
 
+	/*
+	 * We do not need to write CP_CONTEXT_SWITCH_COUNTER_SAVE_RESTORE_ADDR
+	 * here because the CP firmware stores the address of the counter
+	 * record in the main preemption record and looks it up from there.
+	 */
+
 	a6xx_fenced_write(a6xx_gpu,
 		REG_A6XX_CP_CONTEXT_SWITCH_SMMU_INFO, a6xx_gpu->preempt_smmu_iova[ring->id],
 		BIT(1), true);
@@ -306,18 +312,19 @@ static int preempt_init_ring(struct a6xx_gpu *a6xx_gpu,
 	int asid;
 
 	ptr = msm_gem_kernel_new(gpu->dev,
-		PREEMPT_RECORD_SIZE(adreno_gpu),
+		PREEMPT_RECORD_SIZE(adreno_gpu) + PREEMPT_COUNTER_SIZE,
 		MSM_BO_WC | MSM_BO_MAP_PRIV, gpu->vm, &bo, &iova);
 
 	if (IS_ERR(ptr))
 		return PTR_ERR(ptr);
 
-	memset(ptr, 0, PREEMPT_RECORD_SIZE(adreno_gpu));
+	memset(ptr, 0, PREEMPT_RECORD_SIZE(adreno_gpu) + PREEMPT_COUNTER_SIZE);
 
 	msm_gem_object_set_name(bo, "preempt_record ring%d", ring->id);
 
 	a6xx_gpu->preempt_bo[ring->id] = bo;
 	a6xx_gpu->preempt_iova[ring->id] = iova;
+	a6xx_gpu->preempt_counter_iova[ring->id] = iova + PREEMPT_RECORD_SIZE(adreno_gpu);
 	a6xx_gpu->preempt[ring->id] = ptr;
 
 	ptr = msm_gem_kernel_new(gpu->dev,
diff --git a/drivers/gpu/drm/msm/adreno/a8xx_preempt.c b/drivers/gpu/drm/msm/adreno/a8xx_preempt.c
index 0e0503ed54a1..84a673765454 100644
--- a/drivers/gpu/drm/msm/adreno/a8xx_preempt.c
+++ b/drivers/gpu/drm/msm/adreno/a8xx_preempt.c
@@ -233,6 +233,12 @@ void a8xx_preempt_trigger(struct msm_gpu *gpu)
 	/* Set the keepalive bit to keep the GPU ON until preemption is complete */
 	a8xx_preempt_keepalive_vote(gpu, true);
 
+	/*
+	 * We do not need to write CP_CONTEXT_SWITCH_COUNTER_SAVE_RESTORE_ADDR
+	 * here because the CP firmware stores the address of the counter
+	 * record in the main preemption record and looks it up from there.
+	 */
+
 	a6xx_fenced_write(a6xx_gpu,
 		REG_A8XX_CP_CONTEXT_SWITCH_SMMU_INFO, a6xx_gpu->preempt_smmu_iova[ring->id],
 		BIT(1), true);

---
base-commit: 0cb45615a9892463d37b19853e44cdac5ae4fd20
change-id: 20261209-drm-msm-preempt-counter-890abf57b9fb

Best regards,
-- 
Connor Abbott <cwabbott0@gmail.com>

