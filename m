Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693021;
	b=y0DM7GfKg/iFxXEsqjVg98IrBZh3PwwpZXjkHaFaSGfxHFijG73DasxtNkU2cv5Z80Hq
	 BLATKL5Z3jzzygyYYeFKo93n4ROdnDkXjdqrMrSbRIi7lop9Yuw7D9M7M/jBPm51kBvBP
	 wAFPQKjJH55Zuvx4LPr3ZdJQGK7cY/9GZOZjUs7UDPPlnY1rU8qQweaPwTDnklPDG//bX
	 fGDRhi1SJ50dHn5Yuw6NCj82nLu73sZNxAmeseHHXg4Ghlj+6e8y2+WMkAki2Z/YmSCyR
	 uiV1tWmBa/jlp9wVpuILkUGhDN5DdrsJA/kVWpuxXjKcBJ7h5KrT5B5rZYx5xgQlFPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693021;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pXnSyGNWNb6dj7vfkdB9V0pVOWaNXcNUxmkHFl4c4j8=;
	b=g66HaeV34NS/cwaHEOwaJm5eKPullwZzS3SwzAYvScmKZEQZ2FGB00if4tGsdCtEfQcF
	 8TbA+JOZIV0oUo5BpNefMZ4thCAv5ucP/HbTjrL+Wk1w/vqN/aDAMr9eyJsvRtHdmRt6Y
	 JfXri7NpfaKdZNhw0wNynk/eStCLFiYxEX9/gPBGiNbhOZaSm0TVns9rjXz0fxiLSOsWl
	 JmhXc9lsjrFEf45DpI4c6RFL+8k1H9TB2yoxTNnxTH3LjK3dKBCwL9PRQiCU9HjfLE8hy
	 Q3Bmj93avv/KcLjst2H2jxth7MpIzeB1utCUISWzjUp3a9e96O0gWAN4oSHWv9gtQeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QkwRD0bR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JPD9TZ2k;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 646D0606A683
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 04:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 646D0606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QkwRD0bR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JPD9TZ2k
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV26Nwj808296
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 04:57:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pXnSyGNWNb6dj7vfkdB9V0pVOWaNXcNUxmkHFl4c4j8=; b=QkwRD0bR/nLjFEyy
	y1RX72htr14IbN5i88+tn/+nGBRwfZFB2MrZ+WPF0uLI+nsl1zyTCfCf/GZl47n2
	ZapkwgGhi26D5T2Bf3ZdevMHfMK48tOZrefU2FgzYoO4Tp7JLC3ZRAu2asZjI8u8
	mPcnDPzeLAN3APMUOSGrbgCGUuTGep7+Sxo+2yGMqRCQvPbv4tXNXzvsVhXf2GwN
	WY7hCCd6FyRbo/90JCbVsVfm0lEm3T0wJA4PRGi3foorLcGeONBHEYE/M6/9bAPi
	l/vNoD912QIOJVWyLbW9xuzBXPlFGU/zDK5MBKNrzqqtMhZYjhO7HUAwwoLklcF2
	mU3zYw==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwcbfggrc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 04:57:00 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd65070d3feso4771450a12.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 20:57:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798693020; x=1799297820; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pXnSyGNWNb6dj7vfkdB9V0pVOWaNXcNUxmkHFl4c4j8=;
        b=JPD9TZ2ktjQ69ljIgExLR79ITABlc2uPzeDgIhAZfuc4vZ+e/3U2YAizJNGcPn8kDb
         5lB19SA4JL0le7KgfxDjstUjZXicE19D4ZQ3hZ+gL18bLvItiyvzc7R/+3+PXKjyb8yT
         zi3NEJ6959jr4xoAJGs0yDBL/495VAUH6tnjGBK/YXxRB9RE4GGnGeCTNq4SFa31KL9F
         bc9hruSnWRXZyX/Astb9deyYP8AEgdfeRadJe0vMwJXDxLUCu8uieSvL2/RqkuetZbNs
         GKOSslKi209JvHDUGXQoMbt9AFNBRdcUFHMLsqNar3RbbUTXZ7sW3SE/na+9stnJPy+H
         /UPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798693020; x=1799297820;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pXnSyGNWNb6dj7vfkdB9V0pVOWaNXcNUxmkHFl4c4j8=;
        b=xTUSUB3HGoPIylDgEhOd77vKmDDQg9xBGlPwlOz+/mhz3Z/uM15gftNIPwm4KCsA5d
         SEb77TLhgxindVg2AhSGWKzOTs1sozPwvMH7FFzHTeqU+315GRqtoIhBy6DTLjoikc/j
         j506GZwYXKTCwMA34tF9LE3gMH6an82YG5AWeMr7g69bofVjiVOAlmMaYYhizLSYLK+N
         2Z1GRhcMJCeh5c6TevpuvFuC8vcIW/Yxw0rNIHRXvF6R8qcs/YIIn4lvj3angURhlIQ5
         eUkwbzJX3z3yblcHvzCR/hHRx+irMsN4HEiRjkWq2ffcErq8kIdLTyjvgGmdqCwJpdLM
         pkJQ==
X-Gm-Message-State: AB4q+uHz+MfFwKnEvAVTaGgvYVYn6CjrODm59R0EeKwQ7+080/Ewdaom
	nQtxZPZHjq1WNeukrH39h7bD5BVqjFJ56hgDykYQUlqNoeMKZsKGv/0XLUX+3K2fu0JMl4Mr4z1
	hxXYsSKJm6QfuVOVDiZRQEAV3JJNbqViemAcW6tWnhMXXXAD2BI6aBUFLD4lHvpjbUvuy
X-Gm-Gg: AZFdTZctgtM5CKtu4Sxhs3rNX4fvAxO9PdapNq7aWOvuzbnOb+6uotjYCvBGat1WJDK
	dyRu0ObIspvjxzaQCYefE54ERHjZeWcFej95GgOduhc2W5f096MivE1UkFFhBRaIbPG6X0bVlnr
	OnLYTIdPdf6wAZtwbkDbqWcbW/nGlB7rjF6eFbUjGiGBVu4nQEBrXbpRwR9WR2ftrjNuoZOg3sb
	xmr7+W4yYDb0ih4x3cqe7Q2KuxnyQCH5lB3ur4XyICcW9SeSFMCM47A/H5OJjyvNsCyP1cVYr48
	bkyP2+KaN+SSwNTCzEVoqKlI7XVd9CXfbDHlFtpkB4Jm4kLF2VGQ3piR0TyM6VHB2wopXDr8vrG
	l5SfjZ8JQT/6iS3F6OigpHbVgMRq2o3T1NQQZ1fyBsiSODGjA+Ml0bncYg7D6Z4X1C/YpYl+sEy
	iK2OoAcnPq
X-Received: by 2002:a17:90b:3d8d:b0:3b9:59cf:170 with SMTP id 98e67ed59e1d1-3bbbb7d379bmr14658450a91.35.1798693020045;
        Wed, 30 Dec 2026 20:57:00 -0800 (PST)
X-Received: by 2002:a17:90b:3d8d:b0:3b9:59cf:170 with SMTP id 98e67ed59e1d1-3bbbb7d379bmr14658432a91.35.1798693019522;
        Wed, 30 Dec 2026 20:56:59 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc28525b77sm15942909a91.2.2026.12.30.20.56.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 20:56:59 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 10:26:25 +0530
Subject: [PATCH 03/10] drm/msm/adreno: Use a different zap shader PAS ID
 for the secondary GPU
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
Message-Id: <20261231-nord-gpu-2-v1-3-e21650131973@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798692990; l=4336;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=UX8efgkCZxb5ZpAOFZJnn1GbOCkbyQtG6GfIPkJklIY=;
 b=KLwNrzrudiNvRQaFGWOpnb+C4uBQ9ITIQQbnH4TV+Hx/e9ROsj/nKxPhrb8lHikexaYDiTHgK
 KRPSXj3OuSHC57a24PoRQwHD27LAtf38F3l4azs2GXbowFjo2swN8AN
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-GUID: 7f9oYSKCTzYqP9Ya7-0iMKs9SztTk4Oh
X-Authority-Analysis: v=2.4 cv=RrRQvymK c=1 sm=1 tr=0 ts=6b35e09c cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=ILXCstXo7TIjU5grfSAA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX709FssspnFsM
 pYrDERHizyYKc/rsbvsydLEPnnOhyU9hzPgjkjwyqQf7A/gCE/pXKAFWSnU5PU2g2hMjjeiKbt5
 14leFksOeDZQ9qXNo054ryQ5q868X9I=
X-Proofpoint-ORIG-GUID: 7f9oYSKCTzYqP9Ya7-0iMKs9SztTk4Oh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX+kEZNnYDTz/Z
 vWmeQ/m8CIWZyY+Z8FQwVtf2DbRSSWb1sLEqcW7baCIyQB7zyXwjA9ciX7r1/GsYi4m0305jE/x
 seBr7jEMUoM/SKRNDb8hMYMvfvVYrxzJQw9RHxgwW2ldHEaCdORAwgJjYGpLzvaSZ6/xk05IGFc
 JvPlOIAiEBWRJWuhPIa4nikWGrOKp2ir+8HGduPpEvTX1rcyF3OO5U0K3sB27Sp6aVu2yzvFjqN
 l44H/aEO4tSdl+/WCt34MsX1s5m7vrrhmk44Ic/QD+SGBbh7M/tRFuH3axgS/fk8FXJFBOgp7/H
 7Et/O0qsfUi+5126UXh9H4hhSZLpMxmM8+Vu8R9yv1wy6J6Zsi97rUFtpRJ5114QrdPgatf7Yb6
 SPd4hmO+/RY9kVpwHXiAjEdLu/tY27B3feN412R0pg75LkeYH5Wqk4toVvc6d4zBLQ8OOq+vNkb
 hfMyMN9wLqzS29NPCRA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 phishscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310019

From: Shivam Rawat <shivrawa@qti.qualcomm.com>

The zap shader is always loaded with PAS ID 13. On a SoC with 2 GPUs,
the secondary GPU can use a different PAS ID.

Pick the PAS ID based on ADRENO_QUIRK_SECONDARY_GPU, and let
adreno_zap_shader_load() make that choice itself instead of every caller
passing the ID.

Signed-off-by: Shivam Rawat <shivrawa@qti.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a5xx_gpu.c   | 4 +---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c   | 4 +---
 drivers/gpu/drm/msm/adreno/a8xx_gpu.c   | 2 --
 drivers/gpu/drm/msm/adreno/adreno_gpu.c | 8 +++++++-
 drivers/gpu/drm/msm/adreno/adreno_gpu.h | 6 +++++-
 5 files changed, 14 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
index 05a5f787d2aa..15b5b626be2e 100644
--- a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
@@ -16,8 +16,6 @@
 extern bool hang_debug;
 static void a5xx_dump(struct msm_gpu *gpu);
 
-#define GPU_PAS_ID 13
-
 static void update_shadow_rptr(struct msm_gpu *gpu, struct msm_ringbuffer *ring)
 {
 	struct adreno_gpu *adreno_gpu = to_adreno_gpu(gpu);
@@ -699,7 +697,7 @@ static int a5xx_zap_shader_init(struct msm_gpu *gpu)
 	if (loaded)
 		return a5xx_zap_shader_resume(gpu);
 
-	ret = adreno_zap_shader_load(gpu, GPU_PAS_ID);
+	ret = adreno_zap_shader_load(gpu);
 
 	loaded = !ret;
 	return ret;
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index 6b69a754e1d9..90ec55f9508f 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -14,8 +14,6 @@
 #include <linux/pm_domain.h>
 #include <linux/soc/qcom/llcc-qcom.h>
 
-#define GPU_PAS_ID 13
-
 static u64 a6xx_gmu_get_timestamp(struct msm_gpu *gpu)
 {
 	struct adreno_gpu *adreno_gpu = to_adreno_gpu(gpu);
@@ -1141,7 +1139,7 @@ int a6xx_zap_shader_init(struct msm_gpu *gpu)
 	if (a6xx_gpu->zap_loaded)
 		return 0;
 
-	ret = adreno_zap_shader_load(gpu, GPU_PAS_ID);
+	ret = adreno_zap_shader_load(gpu);
 
 	a6xx_gpu->zap_loaded = !ret;
 	return ret;
diff --git a/drivers/gpu/drm/msm/adreno/a8xx_gpu.c b/drivers/gpu/drm/msm/adreno/a8xx_gpu.c
index cfd72470f0b6..fab3337992c6 100644
--- a/drivers/gpu/drm/msm/adreno/a8xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a8xx_gpu.c
@@ -14,8 +14,6 @@
 #include <linux/pm_domain.h>
 #include <linux/soc/qcom/llcc-qcom.h>
 
-#define GPU_PAS_ID 13
-
 static void a8xx_aperture_slice_set(struct msm_gpu *gpu, u32 val)
 {
 	struct adreno_gpu *adreno_gpu = to_adreno_gpu(gpu);
diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.c b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
index ffe2f2ff98fb..e754fb5c0342 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
@@ -172,14 +172,20 @@ static int zap_shader_load_mdt(struct msm_gpu *gpu, const char *fwname,
 	return ret;
 }
 
-int adreno_zap_shader_load(struct msm_gpu *gpu, u32 pasid)
+int adreno_zap_shader_load(struct msm_gpu *gpu)
 {
 	struct adreno_gpu *adreno_gpu = to_adreno_gpu(gpu);
+	u32 pasid;
 
 	/* Short cut if we determine the zap shader isn't available/needed */
 	if (!adreno_gpu->zap_available)
 		return -ENODEV;
 
+	if (adreno_gpu->info->quirks & ADRENO_QUIRK_SECONDARY_GPU)
+		pasid = GPU_PAS_ID_SECONDARY;
+	else
+		pasid = GPU_PAS_ID;
+
 	return zap_shader_load_mdt(gpu, adreno_gpu->info->zapfw, pasid);
 }
 
diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.h b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
index 3f007eaff9cf..a83ad505ebc8 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_gpu.h
+++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
@@ -718,11 +718,15 @@ void adreno_check_and_reenable_stall(struct adreno_gpu *gpu);
 
 int adreno_read_speedbin(struct device *dev, u32 *speedbin);
 
+/* PAS IDs of the zap shader of the primary and the secondary GPU */
+#define GPU_PAS_ID		13
+#define GPU_PAS_ID_SECONDARY	62
+
 /*
  * For a5xx and a6xx targets load the zap shader that is used to pull the GPU
  * out of secure mode
  */
-int adreno_zap_shader_load(struct msm_gpu *gpu, u32 pasid);
+int adreno_zap_shader_load(struct msm_gpu *gpu);
 
 /* ringbuffer helpers (the parts that are adreno specific) */
 

-- 
2.55.0

