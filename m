Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796336951;
	b=ggwk4/3bLthoIySAEg0dqGpXVSAtGWlTfmXcRDyD6Md4N17sIqN0axCUbOVk6ONhZI0F
	 bZ9KHQ+yOh/byYjMRsslAeHBiecPXvMsy8WnrEHOQPfqbaEPYvNhqwKnVsBAUFz6IFzHA
	 RanDr38P2HWhpD6r6QGEetP0MdSMJEKN58Zpvc/OADN89r0PiLP7LwEW59kwNt2Evs942
	 8bmPnUt3pXvGCP8OkO8WH35GoU6PvKpfAnS/IKHlYLf8FGBcz32iV4LFz8fM6OVpj2ont
	 sYsiLHU3niY3RtNfEF1PkvqNu/Kvjn/KPFY3C7FnKh6tduKz9DHBsLgS0QqyboKTYQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796336951;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=l5sijFu6ACG/mgGqy+9QQRKwWTZGovzrGD2ufiospkU=;
	b=i1kMX1ggB7qljdqHxs9B/3fvDK0QBHkDMHzCgVBDagb3Yyv2z9pE8fVsDZmotE3HImCy
	 mFnmR/T9w5ZBft+efWzSSOO7v/oj98zfkmwQJkPs6pSqQdcgy+LmO2wG7Le69GxLCSjd6
	 oupGhMSduc6YCxVMEEesP/H30qNmtdiQCyQXGRAdrhjZJLQD1xYExBRUyzyyaLgAWtZyx
	 CQlTyQZy1oTzRrzleUdQkm0x/T6wIS6QhvijDVEyxZFhjl4np4sab6/Tn1hVk3rr+bCIk
	 Lg+LBMnKDYeze9HugWj75XcBvC3I5P2vyBA843tacM7xEVhqe2hxyztmmrW7iXr/Pdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IRRZqdDW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PONGLPmX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE758606A322
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 22:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE758606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IRRZqdDW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PONGLPmX
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3L6igi2564000
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 22:29:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=l5sijFu6ACG/mgGqy+9QQRKwWTZGovzrGD2
	ufiospkU=; b=IRRZqdDWptf59JnJDsOjELZTT2Z7fOnZ1cDlDxNMQwZDFyBoKwW
	ymYb7ae9stOp3zrmaOM+rYAKzjNngqIiJ12ivM/MnjWNXnQdk9wpIjAso0unO481
	tBejwgyf/9LEnNJGc6eBgIya/3nets08xmyVf1slMJwJp5Yniht+X808oHLl5BpF
	lhW9RQkYUbNfYAb4nmmZfqF9o9ZR5FLxGF/fW5Whv6SE/+3DvL5COJAO/avlCjtT
	j40N32E9WG6SKSm6hro3khEsOEwNsNNmohxXh3IYPeHgJZ1vJxnr4gXparxQdCME
	Se4gjFx5MGhS0C4vFOz90zPds8FM73tnVEw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg250bwn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 22:29:09 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f02c63901aso2839835ad.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 14:29:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796336948; x=1796941748; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=l5sijFu6ACG/mgGqy+9QQRKwWTZGovzrGD2ufiospkU=;
        b=PONGLPmXcUm9JgiFg6whk1WSLU3V+POle+0egCXCOQsWmnHMIgBtqZeabPjJu/T/xc
         tX8030koAf3RhRLjCdHz0SGvBun6sktob7yLk1gFPnVmvlVv7Qs0dVl1bjXA9f6nmi8G
         hkcyTBC8/JSo4KgrfjlnUPrIB5tt3cbEZlr6Z4bdEBwp2dl3qlyfEFhw/trPogMvPIkv
         q0C+tjmIKPJWksyByZJN8+U3am1LeOGfo1okL1TuJmGcW8dnsPNs0OiT/3Xkx+aLg3sY
         fowEonSBBQejYkdHH6gyewUWhPDdVwp3L9uYovwpfNPhFKRAic/CJbajWqdoUnazRHrm
         qniQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796336948; x=1796941748;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l5sijFu6ACG/mgGqy+9QQRKwWTZGovzrGD2ufiospkU=;
        b=lfVDohduGcjq0OcBtrKFjv1NeUddkCXWxeNfN4mFF3zvBFauNwymJyrgPcyrtazr/4
         +W38kYhL6Z0wAHLUvObzswSBJgzUsyUqMgRJwciyOAYYUS6tmhpqahvCsknUtQaHehSo
         zp8yJcIz23SKUw3TrlhzSgfhLZ7eyRaFlnPcB984TIyb6YhlTq6r1hj0PqLGrfBfdPVG
         5KOr1RXGkIfDETvPdpYKxkbYMuZkrWlkWyQLg4+5HC9QfWs5LAAdn08wfPHNTz3/iZf1
         MFpDDqQvYGG02szTWT3u+u0EeSwayzTxLqyw3hMLwJIUZrLvSE4oYIymeghVtShIOSzu
         UUsA==
X-Gm-Message-State: APuU4Z8KZTphZAIRRJkzmCL69hK22Q8emY33HlzppVBM95Ncvbw1D4tx
	j/4FY+4xHhfw5OJjMYZfV2xvb1ZESuKl2NQlj6VUQeW9enq2492YEJgT7LHN0LSlDhTnc08c6K/
	gTWNy+GLlJ1wkLo+AWF+4UZIDBxh6nn7nx+MRRfdtZyzBUhYH6ZY37RjVHRTHO3KNoc6T
X-Gm-Gg: AZFdTZfbsZzRk/a0d0+bH2u2I313RfSgFrji4le9VrcgtOhnHEFDawE8vRoCx8zPUP4
	Vli2JWfD1amXx9YrfjDefYaqf+b8jvPxwn+5My1EQ7QMBuSYCyzuV948BsEFCL6Z9lo5ibrN0KF
	D3iefqkKXWDfEpwSdYAfpfYJGavQNH98EeEArCaa0fTD0hijRbho4jqmTIg3XdpuG9Ou8Fz1sCh
	CLA8Y3X6GmLHAJ8BJXL8Eg8m2QeGrVAZh9UusnOoqK/sWcDTW+1tDDNpoBxA72Dj5Ip7tpcjvvK
	pVWcoED6qrO8A/FXXzCaiP9mOyiv+/1TtVcYt548vwp8f+M7ecVgB9ELVwJKZkjnMukQzS5iEyV
	EZTxti2xmAyMCCXk6Yx/r04YgM9qDGx96gKLUEFY6eQAkGYmBAjN99RSUrWWt8EVMvSQfnuRXZ5
	6tJQlY/dmpH5wk7B6Pi8ztwO3APZBA8BFcCJw/60Ziox0NcRtr/e4BHT83FyhB
X-Received: by 2002:a17:903:40d1:b0:2f0:b599:8c98 with SMTP id d9443c01a7336-2f0b5998f1emr380925325ad.42.1796336948376;
        Thu, 03 Dec 2026 14:29:08 -0800 (PST)
X-Received: by 2002:a17:903:40d1:b0:2f0:b599:8c98 with SMTP id d9443c01a7336-2f0b5998f1emr380925065ad.42.1796336947838;
        Thu, 03 Dec 2026 14:29:07 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b798ef28sm1132245ad.74.2026.12.03.14.29.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:29:07 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        linux-kernel@vger.kernel.org (open list)
Subject: [RFT PATCH v2] drm/msm: Fix separate_gpu_kms for multi-gpu
Date: Thu,  3 Dec 2026 14:28:58 -0800
Message-ID: <20261203222900.28311-1-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA4OSBTYWx0ZWRfX5x5J8rrDJo5A
 M/h9Jq/2j6+JvpY8wFPUfbDorBYZqoo2TemGDR/AB2FFwSeFI0DJRIIpd2X4x6H0xFczpE786IE
 /weF7988BrB1lW3Obhiqwq2B3DiUaDo=
X-Authority-Analysis: v=2.4 cv=Z655j3RA c=1 sm=1 tr=0 ts=6b11ed35 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=BjBqa_MPbRxcjjDCQNoA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: FmjquBk9_xyHs8TRPxtW_MpK26dmOKfe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA4OSBTYWx0ZWRfX4VVtUTUpPun0
 QZSQpICS768if/YlNNWyp0A1hilGt5Pyav5NeoqUhX7HDThTGtDtMu3TmIKNUEmhSjtYVn0Yifp
 gqM9REFBUHzOtX8bJdwIRZgY+Tixty6rL0qHSUeZCdlztFew1Yre2zJmNvf02vZttuwYw/Q1qyl
 QO/ehZUthmJ/5ZzTUcG063ksS3ubI0gMNihdgazn/uyDPeuxQf3cjYu3+qMNeUQW8BjGh7E+HfA
 dGFzE+/KKI2yRfU8wRV/VxWpfi2wGahSfRVH2y3Li64fjz6HHDrFykDl3EgiBAE5GSv7K4TLjAo
 w8gL2dUflgIft+JGa88MVT3qqgiFN/AEPhNAIeJyLDEHAZlcwd5aVj/0WzF/0c/suRujIiuNm+c
 sm26mFrUlP9C69x2DwNA1779AX4QT//4sVH7SMMvrDljkCxQppGzdh4bOgWtPTOWGqVVdqjbkPN
 eRPQqQpgsteoGKYvxDg==
X-Proofpoint-GUID: FmjquBk9_xyHs8TRPxtW_MpK26dmOKfe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 clxscore=1015 suspectscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612030089

The auto mode was falling back to separate devices if the # of GPUs
or # of displays was greater than 1.  Rework this so that we pair
up displays and GPUs until we run out of one or the other, and then
create standalone devices for anything remaining.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/adreno_device.c |  4 +-
 drivers/gpu/drm/msm/disp/mdp4/mdp4_kms.c   |  9 ++-
 drivers/gpu/drm/msm/msm_drv.c              | 91 ++++++++++++++--------
 drivers/gpu/drm/msm/msm_drv.h              | 10 +--
 drivers/gpu/drm/msm/msm_mdss.c             |  9 ++-
 5 files changed, 79 insertions(+), 44 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/adreno_device.c b/drivers/gpu/drm/msm/adreno/adreno_device.c
index a3b2440a1a27..bf401dcceb30 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_device.c
+++ b/drivers/gpu/drm/msm/adreno/adreno_device.c
@@ -272,7 +272,7 @@ static int adreno_probe(struct platform_device *pdev)
 {
 	int ret;
 
-	if (!msm_separate_gpu_kms_components())
+	if (!msm_separate_gpu_kms_components(&pdev->dev, true))
 		return component_add(&pdev->dev, &a3xx_ops);
 
 	if (!adreno_has_gpu(pdev->dev.of_node))
@@ -292,7 +292,7 @@ static int adreno_probe(struct platform_device *pdev)
 static void adreno_remove(struct platform_device *pdev)
 {
 	component_del(&pdev->dev, &a3xx_ops);
-	if (msm_separate_gpu_kms_components())
+	if (msm_separate_gpu_kms_components(&pdev->dev, true))
 		msm_gpu_remove(pdev);
 }
 
diff --git a/drivers/gpu/drm/msm/disp/mdp4/mdp4_kms.c b/drivers/gpu/drm/msm/disp/mdp4/mdp4_kms.c
index ad08a040982f..8bff3a075c79 100644
--- a/drivers/gpu/drm/msm/disp/mdp4/mdp4_kms.c
+++ b/drivers/gpu/drm/msm/disp/mdp4/mdp4_kms.c
@@ -16,14 +16,19 @@
 #include "mdp4_kms.h"
 
 static const struct of_device_id mdp4_dt_match[];
-int msm_count_mdp4(void)
+int msm_count_mdp4(struct device_node *target_np)
 {
 	struct device_node *np;
 	int count = 0;
 
 	for_each_matching_node(np, mdp4_dt_match) {
-		if (of_device_is_available(np))
+		if (of_device_is_available(np)) {
 			count++;
+			if (target_np == np) {
+				of_node_put(np);
+				return count;
+			}
+		}
 	}
 
 	return count;
diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.c
index cd59daa02bf9..f7a0d43cd06b 100644
--- a/drivers/gpu/drm/msm/msm_drv.c
+++ b/drivers/gpu/drm/msm/msm_drv.c
@@ -56,16 +56,15 @@ MODULE_PARM_DESC(modeset, "Use kernel modesetting [KMS] (1=on (default), 0=disab
 module_param(modeset, bool, 0600);
 
 /*
- * separate_gpu_kms (tristate):
- *   -1 (default): decide automatically based on hardware topology. Split devices
- *                 if there is more than one GPU or more than one display master.
- *    0: force single DRM device (bind display + GPU)
- *    1: force separate DRM devices
+ * When not using separate gpu and kms devices, the display and gpu devices
+ * are #'d, with the n'th gpu being paired off with the n'th display, until
+ * we run out of gpu or display devices at which point any remaining devices
+ * are stand-alone (ie. either gpu-only or display-only).
  */
-static int separate_gpu_kms = -1;
+static bool separate_gpu_kms = 0;
 MODULE_PARM_DESC(separate_gpu_kms,
-		 "Use separate DRM device for the GPU (-1=auto (default), 0=single DRM device, 1=separate DRM devices)");
-module_param(separate_gpu_kms, int, 0400);
+		 "Use separate DRM device for the GPU (0=single DRM device per pair of GPU+DPU, 1=separate DRM devices)");
+module_param(separate_gpu_kms, bool, 0400);
 
 #ifdef CONFIG_TRANSPARENT_HUGEPAGE
 static bool transparent_hugepage = true;
@@ -98,43 +97,53 @@ static inline bool msm_gpu_node_present(struct device_node *np)
 	return np && of_device_is_available(np) && adreno_has_gpu(np);
 }
 
-static int msm_count_gpus(void)
+static int msm_count_gpus(struct device_node *target_np)
 {
 	struct device_node *np;
 	int count = 0;
 
 	for_each_matching_node(np, msm_gpu_match) {
-		if (msm_gpu_node_present(np))
+		if (msm_gpu_node_present(np)) {
 			count++;
+			if (target_np == np) {
+				of_node_put(np);
+				return count;
+			}
+		}
 	}
 
 	return count;
 }
 
-static bool msm_separate_gpu_kms_auto(void)
+static int msm_display_idx(struct device *dev)
 {
-	int gpus = msm_count_gpus();
-	int display_subsystems = msm_count_mdss() + msm_count_mdp4();
+	int disp_idx = msm_count_mdp4(dev->of_node);
 
-	/* Single card if there is exactly one GPU and one display subsystem */
-	if (gpus == 1 && display_subsystems == 1)
-		return false;
+	if (dev->parent)
+		disp_idx += msm_count_mdss(dev->parent->of_node);
 
-	return true;
+	return disp_idx;
 }
 
-bool msm_separate_gpu_kms_components(void)
+bool msm_separate_gpu_kms_components(struct device *dev, bool is_gpu)
 {
-	if (msm_count_gpus() == 0)
+	if (separate_gpu_kms)
 		return true;
 
-	switch (separate_gpu_kms) {
-	case 0:
-		return false;
-	case 1:
-		return true;
-	default:
-		return msm_separate_gpu_kms_auto();
+	if (is_gpu) {
+		int gpu_idx = msm_count_gpus(dev->of_node);
+		int num_disp = msm_count_mdp4(NULL) + msm_count_mdss(NULL);
+
+		pr_err("%s: gpu: %u > %u\n", __func__, gpu_idx, num_disp);
+
+		return gpu_idx > num_disp;
+	} else {
+		int num_gpu = msm_count_gpus(NULL);
+		int disp_idx = msm_display_idx(dev);
+
+		pr_err("%s: display: %u > %u\n", __func__, disp_idx, num_gpu);
+
+		return disp_idx > num_gpu;
 	}
 }
 
@@ -1099,8 +1108,7 @@ static int add_gpu_components(struct device *dev,
 			      struct device_node *gpu_np,
 			      struct component_match **matchptr)
 {
-	struct device_node *np __free(device_node) = gpu_np ?
-		of_node_get(gpu_np) : of_find_matching_node(NULL, msm_gpu_match);
+	struct device_node *np __free(device_node) = of_node_get(gpu_np);
 
 	if (!np || !msm_gpu_node_present(np))
 		return 0;
@@ -1121,7 +1129,7 @@ static int msm_drm_bind(struct device *dev)
 
 	if (!priv->kms_init)
 		drv = &msm_gpu_driver;
-	else if (msm_separate_gpu_kms_components())
+	else if (msm_separate_gpu_kms_components(dev, false))
 		drv = &msm_kms_driver;
 	else
 		drv = &msm_driver;
@@ -1164,10 +1172,27 @@ int msm_drv_probe(struct device *master_dev,
 			return ret;
 	}
 
-	if (!kms_init || !msm_separate_gpu_kms_components()) {
-		ret = add_gpu_components(master_dev, gpu_np, &match);
-		if (ret)
-			return ret;
+	if (!kms_init || !msm_separate_gpu_kms_components(master_dev, false)) {
+		if (gpu_np) {
+			ret = add_gpu_components(master_dev, gpu_np, &match);
+			if (ret)
+				return ret;
+		} else {
+			int disp_idx = msm_display_idx(master_dev);
+			struct device_node *np;
+
+			/* If we are the display, try adding the matching gpu: */
+			for_each_matching_node (np, msm_gpu_match) {
+				if (disp_idx != msm_count_gpus(np))
+					continue;
+				ret = add_gpu_components(master_dev, np, &match);
+				if (ret)
+					return ret;
+				pr_err("%s: matched: %s + %s\n", __func__,
+					of_node_full_name(master_dev->of_node),
+					of_node_full_name(np));
+			}
+		}
 	}
 
 	/* on all devices that I am aware of, iommu's which can map
diff --git a/drivers/gpu/drm/msm/msm_drv.h b/drivers/gpu/drm/msm/msm_drv.h
index b65702ac0140..628eb9965704 100644
--- a/drivers/gpu/drm/msm/msm_drv.h
+++ b/drivers/gpu/drm/msm/msm_drv.h
@@ -394,11 +394,11 @@ static inline bool msm_dp_wide_bus_available(const struct msm_dp *dp_display)
 #ifdef CONFIG_DRM_MSM_MDP4
 void msm_mdp4_register(void);
 void msm_mdp4_unregister(void);
-int msm_count_mdp4(void);
+int msm_count_mdp4(struct device_node *target_np);
 #else
 static inline void msm_mdp4_register(void) {}
 static inline void msm_mdp4_unregister(void) {}
-static inline int msm_count_mdp4(void) { return 0; }
+static inline int msm_count_mdp4(struct device_node *target_np) { return 0; }
 #endif
 
 #ifdef CONFIG_DRM_MSM_MDP5
@@ -420,11 +420,11 @@ static inline void msm_dpu_unregister(void) {}
 #ifdef CONFIG_DRM_MSM_MDSS
 void msm_mdss_register(void);
 void msm_mdss_unregister(void);
-int msm_count_mdss(void);
+int msm_count_mdss(struct device_node *target_np);
 #else
 static inline void msm_mdss_register(void) {}
 static inline void msm_mdss_unregister(void) {}
-static inline int msm_count_mdss(void) { return 0; }
+static inline int msm_count_mdss(struct device_node *target_np) { return 0; }
 #endif
 
 #ifdef CONFIG_DEBUG_FS
@@ -539,6 +539,6 @@ void msm_kms_shutdown(struct platform_device *pdev);
 
 bool msm_disp_drv_should_bind(struct device *dev, bool dpu_driver);
 
-bool msm_separate_gpu_kms_components(void);
+bool msm_separate_gpu_kms_components(struct device *dev, bool is_gpu);
 
 #endif /* __MSM_DRV_H__ */
diff --git a/drivers/gpu/drm/msm/msm_mdss.c b/drivers/gpu/drm/msm/msm_mdss.c
index fb0261ae9c78..506ae31c5587 100644
--- a/drivers/gpu/drm/msm/msm_mdss.c
+++ b/drivers/gpu/drm/msm/msm_mdss.c
@@ -77,14 +77,19 @@ static int msm_mdss_parse_data_bus_icc_path(struct device *dev,
 
 static const struct of_device_id mdss_dt_match[];
 
-int msm_count_mdss(void)
+int msm_count_mdss(struct device_node *target_np)
 {
 	struct device_node *np;
 	int count = 0;
 
 	for_each_matching_node(np, mdss_dt_match) {
-		if (of_device_is_available(np))
+		if (of_device_is_available(np)) {
 			count++;
+			if (target_np == np) {
+				of_node_put(np);
+				return count;
+			}
+		}
 	}
 
 	return count;
-- 
2.56.1

