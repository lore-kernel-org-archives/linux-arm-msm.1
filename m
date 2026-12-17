Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501398;
	b=z8tac9AT408BDANVVyQ6fgLXH1h21EWumTZFSVc934lcfQ8Vs3jasfT9QSWhKBfTEiDM
	 O7J2rlWY8IkpLAm7Wj1NkjbIiPgNUqe/HNFOnOGCBduGLLb/5uV5x5z09VWuM8lCes9Jj
	 xvZBIMbkgM81HjKcPAVohk6zQQM8Uowc6kJ/i7iLdofX1Hn3u9jemG0+oK4+Fmm+4vDOy
	 jJ6XBNyY40isp2U57CLa7khaoQqLD5J8NlQBozsK5TrVbHMesZxZGS03BhqodeVZEEPxU
	 8DSftylzK8h86/H/E2VUjlLB8xpeMeOp4z6G1j81PhcrhFWnDZl1V+Zz2CioqQuhKOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501398;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=4ZXiA5NfTIlRnWnifzMnSnr39A5S9SXVYKmbTNpIMuo=;
	b=f0vuZBxXV8mJrhH+d+wqPHRD++eVP0Sa2TGggrbvaM6MysB78ChmmXaPxQyPOSlYGlc7
	 0GMujzlyneJFbjmr8gPNNNay8gosimfKJx6bKsj/eGK83rgwWE/0ijNAWUnuIv2+R/Hth
	 Y+rHBmXvtV+w/vnwsgFB5sdHk2lRkyyrT+E5jgwHetVXPpAdyvTCGhSBMQco1PSHJkx1c
	 5r/WSqwKT9d0bHlRknQC3KUxEfYFZAzkLmeCdCXN7w8rVpIhSkJderAjO9voX6g3DwYzP
	 4vdejw/40mzktxuwWqzTuVsU9i0KN/REGCufy1urdXudNTHAljL9Xa+vpEHyYTQ029Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="U0CH/LNY";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F676606A329
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:56:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U0CH/LNY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDC9A1F01565;
	Thu, 17 Dec 2026 09:56:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797501397;
	bh=4ZXiA5NfTIlRnWnifzMnSnr39A5S9SXVYKmbTNpIMuo=;
	h=From:Date:Subject:To:Cc;
	b=U0CH/LNY7JcYTh3lMGDyWsZHMS/hbtce4FX4OlHg41QSWZOszKHxKC3WHAF7kNrxN
	 TvDBGokyP1GQWkGtrjAji8nkjwe6xkeP5/S/bBtJZb9aKCG99ZbBR8ViygA7rDNSNo
	 jRwKmRBsCPBBS/37j0y0afF0P7iWw5CyjZ52/+eDsg7AkMVRTDVnYn3039LBei5Ywl
	 N0m6nbNWSKMgxy+HgKxFAY+rysLZyjhM9jMRVShdYy6Iw9M6/WORnLd07X6C18ju3K
	 Mk/mqluyiVg3guvLngsi9GFJGhgbZFNs59ObX8mdE5zhpDct81Q6pD/bMcwkjvlu2N
	 qEl6MRK3BOQNw==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Thu, 17 Dec 2026 10:56:30 +0100
Subject: [PATCH] drm/msm/a8xx: Drop GMEM_PROTECT from Adreno 829 nonctx
 list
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
Message-Id: <20261217-topic-a829-v1-1-d42e4553a3d0@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMMQ6AIBAAwa+QqyUBCgG/YiwQTz0LNIDGxPh3U
 cspdi9IGAkTNOyCiAclWkOBrBj42YUJOQ3FoISqpZKa53Ujz51Rlmu0rjdiENIhlGCLONL5zdr
 ud9r7BX1+D3DfD+qgnIpuAAAA
X-Change-ID: 20261217-topic-a829-7e9ab80d01ae
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797501393; l=1314;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=RhuZSbRm46MCA3SIeQkvG1RguN5yFSIDTB67pGsE/OA=;
 b=4xg02jur+LGWerRo0NOIuPAMomybV6k6pJepqAfiQc4vzimTJ2xWtDnOYZ6JUswPbJMUVc6wY
 ozkbcQXQlYRBAwpy/A5TWF7CPQitCrC4JsnkHoYQu6n2MqD/DDKg/ij
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

RB_GC_GMEM_PROTECT is no longer taken from the nonctx lists (see
"drm/msm/a8xx: Stop getting GMEM_PROTECT from nonctx list"). It is
programmed from the GMEM size in hw_init().

Follow suit and drop it.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a8xx_catalog.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/adreno/a8xx_catalog.c b/drivers/gpu/drm/msm/adreno/a8xx_catalog.c
index a0cef9294c8d..54d4f2acbc55 100644
--- a/drivers/gpu/drm/msm/adreno/a8xx_catalog.c
+++ b/drivers/gpu/drm/msm/adreno/a8xx_catalog.c
@@ -748,7 +748,6 @@ static const struct adreno_reglist_pipe a829_nonctxt_regs[] = {
 	{ REG_A7XX_RB_CCU_CNTL, 0x00000068, BIT(PIPE_BR) },
 	/* Partially enable perf clear, Disable DINT to c/z be data forwarding */
 	{ REG_A7XX_RB_CCU_DBG_ECO_CNTL, 0x00002200, BIT(PIPE_BR) },
-	{ REG_A8XX_RB_GC_GMEM_PROTECT, 0x02600000, BIT(PIPE_BR) },
 	{ REG_A8XX_RB_RESOLVE_PREFETCH_CNTL, 0x00000007, BIT(PIPE_BR) },
 	{ REG_A8XX_RB_CMP_DBG_ECO_CNTL, 0x00004000, BIT(PIPE_BR) },
 	{ REG_A8XX_RBBM_NC_MODE_CNTL, 0x00000001, BIT(PIPE_NONE) },

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261217-topic-a829-7e9ab80d01ae

Best regards,
--  
Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

