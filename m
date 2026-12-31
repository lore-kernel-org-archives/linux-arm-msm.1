Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693008;
	b=ziV9X9xC77I+uJLJ7IhWPz2T+Gj2JauFc6Joscu4/D2dy5WafV+6XKj0OQ6YrL5LXtT3
	 P7wVc8bzQx/JoclNVm920i9Y21Z/LLgiSuSkxkSVXWgKY4laExU7zCXxBi+q5puS4FliO
	 CfYEuvE6RqgebYf6PZMyYgQJq4sHArQwFZc8w0qMqF9E/X3OWxeOB0bQMHpqFh515UU6m
	 imOZ0IB2g9Dh2EWInRpZS0E5XsZjPDCsh1bYmYfw5P0kUkJeragSQnwYVmsee94xj3QZU
	 ykHtsMjsr6nyuOouNbba5jJOmd4V2jLyO+KF05Y3viAzevVadkmr1U/rih6TNauusSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693008;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dEbYEgm+UYsW4sU4GSBAbGMV+iOUCK3TxHLKk3/gXWU=;
	b=DykyeuH7F/Yd9wyoC2roGFla3hSVbVIk/2uJ3hW02wEVRpBjsATyxlYJ0sd/1ytCehJ5
	 aV9O636aDV+JymqAlbkMWlzfiJKpXjhvAI8H8G8Apa+P+xDWm0eum8XHQwF1A2K93wl4E
	 xpDytzNl9/EQ8uvBQjJovkYoq3uII7n8Qr+5/VrdoxB1m+KKMQ6tDLcARek9BI8uFezTp
	 WzYL/12aIc+aqYkaS0FmC0P0dTPQptHd7nvzX1Wlai40U7fApBC1BVl0HkibpPIW4iRdP
	 ShDCfj5rXRyQ6Tg2fo5iOzZCkNngK5GX20HZnQNUIG+wpQMKBf2VbEh9WiwEGHKgVCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=okHlWTJb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LtvqoMRn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D6FE606A31F
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 04:56:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D6FE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=okHlWTJb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LtvqoMRn
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV26L2p1649918
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 04:56:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dEbYEgm+UYsW4sU4GSBAbGMV+iOUCK3TxHLKk3/gXWU=; b=okHlWTJbVoUudWb+
	yqhhwrrJ80PeosrQO+lBsMvSghEPfF0k2n/vGAdnKJ3lvDYQ6ksEy9j1KKAsDwd0
	4WbfxmufFNvj6EsHbRplLhogtThfAg/432do6YtNaGNHxwveqCw/HJEffXoYoy91
	BwX33G0ua+iJGXhXRaVrTer2JjAMXX7IQZupxAFfP8ohvREjXse1B7VKktbvorP+
	k6eBFqs55Kuk1eZkUrrCbfLOZYJQYk03p4INtcLOBoeIkr0yoExeDwWeLR5eNEs8
	BjbG8yr9m9/YsnAWwKonUb/pTtM9ApE6c1SLLuHj+YS98mB49legKh/2dS1Q2utD
	S6gPkA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwcjqrfq5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 04:56:46 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bb9ad93808so7475404a91.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 20:56:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798693006; x=1799297806; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dEbYEgm+UYsW4sU4GSBAbGMV+iOUCK3TxHLKk3/gXWU=;
        b=LtvqoMRnBB5fwR3y9sRj2ED1hXsgZxSbU4rQO8ITwK/gbaPbwzdksL8OzjPzJ1i7it
         jcXKVoDkjvwSck+j90Ey7oM88iCBq03bOssnWUm3SC5wy4XEKuBSXlHXVbxFlkpdPTlE
         lpxePuWTqX2a+D8uaF4vdaM5d8EOrfFyDAcBsdK9/piiPt3zjtiV+5mHEJHLp4gq4jwG
         2vegkKuXdXDS7DuItLNhMVtR95HhTNJEP4PEy1hUg1epvP8joe/wtINiFTWlGYWROJMf
         oOJwgHu7odN02EPcsv6RSsT9aEx0vaWVPIBxkoGGhBbqEAtC41PJLLOigLSl43sMDKQF
         hi3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798693006; x=1799297806;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dEbYEgm+UYsW4sU4GSBAbGMV+iOUCK3TxHLKk3/gXWU=;
        b=Uh8SdcN6zxfJM6IORne1j5ajFlonjjrTfWUXC9at6nYkeapwnsEbWJac7q31wOuozW
         OQFK9wWo4Uh8MYgrfd2oCFW+k6oUUSBIwB5yczW0BgTJi28TxrJrxEMsmQHBsJELU6jl
         v7uDRnwXj7Ovcvp52LXxGqtCac5VPRRjjXnpqhG/TpZrk6tcHyEijwoTD6N4e5ywmy7g
         2HBjiESG+1P4RNt+VpI7GXpCTGKjZSggw6ygv8tLVGOZzSUavU4P5gtUtIoYKcAXje0J
         ZEE477G6reCm+MeU1dHevipopiRUOUUWKqaT4PduwftqIrVCsEpcaU1C8hbZ7crxpDbt
         iVGg==
X-Gm-Message-State: AB4q+uEStZeK6yrrrrNpI0+ovERh9LEWu35BYDhnmHEu46lLPVN3NSBV
	kaDw6gxVPhX5rrgdkkYp60yJDeu5tdzNGz8z2nmE/uUGmySjAiTmSv2g25KNcs3zz/7tsqbx6pB
	d474sfwOERfopydldsg2/UCfj5icD6acch2c2aBFW7YQ7+/Y2VFOcFpZgxL6c7vyuzOU3
X-Gm-Gg: AZFdTZcXWBWuFmBWJsMAVSSScobFgPiR+H9/9ZZ1aVEZxV/YRzs8UFl+3UY/PLoWekn
	OPYNVpGu3Gbw7GMc+jiJFoyVH4jBHal0p9NuJZUWMY3spwuKhNvgdk+5uu/mErsomrkq7GAZUGF
	4nCZk5+GHT3lSBVPQoZ4a+K9SKwcPP2jMn8XqjGkFNdAR80p84NDk8mxBazB21SzPC5cBG5gJhy
	+UAXhRfOmCtCPPwuQfBwu4vq0MN3Jhfdc6hf6HEWWH2A6lP00oOB81lUnomLG5xqkv+kjlMJwaI
	/zZvUtabgRFhtewfmeSftzjG5FgLy7voKqiBUmxSJk7pr3zYdoXQ0faZTZfBWjVNr80xD3n9qfB
	YUBx53Wq7jBk8VmqLxnpSw8xAXRUTZRp5B+53F+q6pm1lUL44RdMUjHGQYRqA7dE09pckgtW80j
	Ngj1lvEj2E
X-Received: by 2002:a17:90a:6c96:b0:3bc:4f6f:e42 with SMTP id 98e67ed59e1d1-3bc4f6f1496mr5213274a91.20.1798693005861;
        Wed, 30 Dec 2026 20:56:45 -0800 (PST)
X-Received: by 2002:a17:90a:6c96:b0:3bc:4f6f:e42 with SMTP id 98e67ed59e1d1-3bc4f6f1496mr5213255a91.20.1798693005287;
        Wed, 30 Dec 2026 20:56:45 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc28525b77sm15942909a91.2.2026.12.30.20.56.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 20:56:44 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 10:26:23 +0530
Subject: [PATCH 01/10] drm/msm/adreno: Track zap shader state per GPU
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
Message-Id: <20261231-nord-gpu-2-v1-1-e21650131973@oss.qualcomm.com>
References: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
In-Reply-To: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Shivam Rawat <shivrawa@qti.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798692990; l=4784;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=qpHeOyp9Iq+a5jDRTxj/TE9RAFDJRQA2pzyjsmFZaow=;
 b=8XjWuEiYK+FXmqLWPw49EWKNf4iRixOdsMmr3xWgut7CnlB82nVPD9kuL7FpRnZP6Zupa2+DV
 JU5sbFR+TCACBpl6UgMUC2xNOJrYyk7gu51cAJudUk7EjUpU90hl0Ve
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-GUID: uXf6De3U1PplZxHKpIJQg_6eZklYwqOa
X-Proofpoint-ORIG-GUID: uXf6De3U1PplZxHKpIJQg_6eZklYwqOa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX2FHG9Ns5tLVl
 bvopQzJQH7Yn2k/R5ZKfPjAmFpwKFzPO7EWACZbQ4h4+Arep/sgScyApdZ7Csqed0RjgrYkDNpL
 gQljB6XLleVHdIH9qpDLgOUo28PSzyo=
X-Authority-Analysis: v=2.4 cv=QanzLcbv c=1 sm=1 tr=0 ts=6b35e08e cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=GzWVqJn5y2i3II0Ci0oA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX3QXjZtkTdE+C
 qv06mRwk66gXvMnGvKpEffnVpW6VFmMNRJyHA3MaWDOvJTbglrwz1v1IBnv0X+gqI7mVxpxKi/o
 FdrqjQs4rA4DOWSMfqCWJvhoasTX788AaxEafPtR6oHcmZ+yPVSJ1HiHcWjUHcSqSq9QqZkmVRm
 FxR5nLpSUxphVTABwigGo6aDc4enVWqQUPx8mGOQbIbuJFC4KbAwWr0QHK/jdM1pImC9NM7bw9R
 Hw1qoVADflidSqnDWDVo8oLl525P0VaOA+tR5m7vRrbmulntk8oZ/5zis3S0UI2ULArdaYwMGcH
 TMt9oudp43NSNvY3VPSFu+kCU0HLAoS48g2eyh9djq+0xYET6NacOC7ks1poFqQV4pCYYM5i4+3
 TfUFXf1aFve2vUff8y/uV32nICW58cQt1byBZjYKwNDQlupzGXAXxReoO7DiCkumTWiClcOtz6P
 VAOeoL5iG9nOwUVcOGA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 bulkscore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310019

From: Shivam Rawat <shivrawa@qti.qualcomm.com>

The zap shader state is kept in function-local statics, so every Adreno
instance in the system shares it. On Nord, which has two GPUs, the
second one skips loading its zap shader once the first has loaded it,
and a failure on one GPU disables it for both. Keep the state per GPU.

Signed-off-by: Shivam Rawat <shivrawa@qti.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c   |  7 ++++---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.h   |  1 +
 drivers/gpu/drm/msm/adreno/adreno_gpu.c | 14 +++++++-------
 drivers/gpu/drm/msm/adreno/adreno_gpu.h |  3 +++
 4 files changed, 15 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index b28874ef9576..6b69a754e1d9 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -1134,15 +1134,16 @@ static int a6xx_ucode_load(struct msm_gpu *gpu)
 
 int a6xx_zap_shader_init(struct msm_gpu *gpu)
 {
-	static bool loaded;
+	struct adreno_gpu *adreno_gpu = to_adreno_gpu(gpu);
+	struct a6xx_gpu *a6xx_gpu = to_a6xx_gpu(adreno_gpu);
 	int ret;
 
-	if (loaded)
+	if (a6xx_gpu->zap_loaded)
 		return 0;
 
 	ret = adreno_zap_shader_load(gpu, GPU_PAS_ID);
 
-	loaded = !ret;
+	a6xx_gpu->zap_loaded = !ret;
 	return ret;
 }
 
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.h b/drivers/gpu/drm/msm/adreno/a6xx_gpu.h
index 703120f49db5..817afe25f3ff 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.h
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.h
@@ -101,6 +101,7 @@ struct a6xx_gpu {
 	unsigned int preempt_level;
 	bool uses_gmem;
 	bool skip_save_restore;
+	bool zap_loaded;
 
 	struct drm_gem_object *preempt_postamble_bo;
 	void *preempt_postamble_ptr;
diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.c b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
index f527ea1aaab9..ffe2f2ff98fb 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
@@ -26,11 +26,10 @@ static u64 address_space_size = 0;
 MODULE_PARM_DESC(address_space_size, "Override for size of processes private GPU address space");
 module_param(address_space_size, ullong, 0600);
 
-static bool zap_available = true;
-
 static int zap_shader_load_mdt(struct msm_gpu *gpu, const char *fwname,
 		u32 pasid)
 {
+	struct adreno_gpu *adreno_gpu = to_adreno_gpu(gpu);
 	struct device *dev = &gpu->pdev->dev;
 	const struct firmware *fw;
 	const char *signed_fwname = NULL;
@@ -42,13 +41,13 @@ static int zap_shader_load_mdt(struct msm_gpu *gpu, const char *fwname,
 	int ret;
 
 	if (!IS_ENABLED(CONFIG_ARCH_QCOM)) {
-		zap_available = false;
+		adreno_gpu->zap_available = false;
 		return -EINVAL;
 	}
 
 	np = of_get_available_child_by_name(dev->of_node, "zap-shader");
 	if (!np) {
-		zap_available = false;
+		adreno_gpu->zap_available = false;
 		return -ENODEV;
 	}
 
@@ -60,7 +59,7 @@ static int zap_shader_load_mdt(struct msm_gpu *gpu, const char *fwname,
 
 	ret = of_reserved_mem_region_to_resource(np, 0, &r);
 	if (ret) {
-		zap_available = false;
+		adreno_gpu->zap_available = false;
 		return ret;
 	}
 	mem_phys = r.start;
@@ -160,7 +159,7 @@ static int zap_shader_load_mdt(struct msm_gpu *gpu, const char *fwname,
 	 * doesn't need/support the zap shader so quietly fail
 	 */
 	if (ret == -EOPNOTSUPP)
-		zap_available = false;
+		adreno_gpu->zap_available = false;
 	else if (ret)
 		DRM_DEV_ERROR(dev, "Unable to authorize the image\n");
 
@@ -178,7 +177,7 @@ int adreno_zap_shader_load(struct msm_gpu *gpu, u32 pasid)
 	struct adreno_gpu *adreno_gpu = to_adreno_gpu(gpu);
 
 	/* Short cut if we determine the zap shader isn't available/needed */
-	if (!zap_available)
+	if (!adreno_gpu->zap_available)
 		return -ENODEV;
 
 	return zap_shader_load_mdt(gpu, adreno_gpu->info->zapfw, pasid);
@@ -1207,6 +1206,7 @@ int adreno_gpu_init(struct drm_device *drm, struct platform_device *pdev,
 	adreno_gpu->funcs = funcs;
 	adreno_gpu->info = config->info;
 	adreno_gpu->chip_id = config->chip_id;
+	adreno_gpu->zap_available = true;
 	adreno_gpu->gmem = config->info->gmem;
 
 	gpu->allow_relocs = config->info->family < ADRENO_6XX_GEN1;
diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.h b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
index 5598eb336be2..51fbce50e2a3 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_gpu.h
+++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
@@ -252,6 +252,9 @@ struct adreno_gpu {
 
 	bool has_ray_tracing;
 
+	/* Cleared if the zap shader is absent or not needed on this GPU */
+	bool zap_available;
+
 	u64 uche_trap_base;
 };
 #define to_adreno_gpu(x) container_of(x, struct adreno_gpu, base)

-- 
2.55.0

