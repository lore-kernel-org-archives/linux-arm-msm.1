Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693059;
	b=VnsnmLENOPuxbOborkgubQOkHx9XYH51j2TolLdzIDabpJwrfBFmW/UBgK5nZo0/3vag
	 +fz9ry6DSi89Zq+Cb2G7oyFUaJ7BMECc8qY6dtkuZpMkk9d+L9ADPFfs3cxZFaT9p6Bop
	 qXav5J/PfpcSP12EwJ3r219vO7RgPqyORqGbuF1M8Ava4mO9MS8Z+8yDdJAURXfOdACuN
	 Np14XVTIonc1I96mx2W6LeevxzXT0U5I7z/fZkNCInwmq5Kw92FDe5jGm8/GTg6ZhekSg
	 EfqI4kZlx69LVbPFEfvFzVpyaqVZ9CCC1UOGEsmHUBIbwYaSjx1KC4iHh/C+tfGez2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693059;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5tlqIP/s5ig7O4CdvlkGlHTcILy/t/SQJktTdSGD6nc=;
	b=qvOTBaH98AOWqoOhGZToAo4NnkvYZu3b5qkDQsPQLz5BViDLGpNw14En0rgNOoK0dsvn
	 SDQ2nlaVsoNis+cZ5NL3+qU339h2DQJ8Ga2peibS0w33R14V0eBn0/Y3timJQBWHj8LxS
	 DvvO5qbCHSW2sdHZJX1WCZNP9hDPbx/Dx6aBIbDrhAF3wMyby5CKiN2ohG58zraNqVY5r
	 mbPoRTS/BmQHKW3d/x7Dkfpr+dWwppcVWMEfkzcCkvJCkoqtE/HTpb5/kPyue86i1YJrn
	 KojBw5FQo79w00Aa741v7XcGlAzWrqiPX34L1fStOUNi1ZcXZVsitoZwLfJkfJZKwuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cZO07J9K;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S37qYGBm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85CC9606A31F
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 04:57:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85CC9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cZO07J9K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S37qYGBm
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV26Ksf876050
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 04:57:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5tlqIP/s5ig7O4CdvlkGlHTcILy/t/SQJktTdSGD6nc=; b=cZO07J9Koxg6AWpD
	dZtZ02953R2FI1wLGr/bjOBFpm0VRKT4+aLv+uZQvyaL07NoLVj1HdQ05EBcqIqn
	t3/pF/xaPoeGT9tJX3hxU3Mr8BzZnVV72zYHicBTzgsFOfTEVcnZAGjiRR4K6daY
	YmQKyO+HBXSF/S43PG/uNcD4px1bF4UmmleHBPO378RseAbpnzTsiSurdH2LGSsP
	jJaCbtl+VbsU5DQf+mWi80RCSrWaal9K3x62+jexX8g9gzAujujTfT6IUScCOpy6
	U04nCOg/5YdIvlRZZlD+lVnmdhnumVKtUYsmZ3NJlRJQE+WkrJ/jKuOc78BzGeY5
	RGHJxw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m1sv8u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 04:57:37 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bb93a6b92eso9378526a91.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 20:57:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798693057; x=1799297857; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5tlqIP/s5ig7O4CdvlkGlHTcILy/t/SQJktTdSGD6nc=;
        b=S37qYGBmZQNqGC2ljPJNdSO0P0rapt1/s7L3Fdmv+28S0L8RWh/zKM1V+t+HaItW6I
         jS3clTzBoT0U/lP0dLlcWKJrVoMMVl6v71j8AOoJRhNVv5+IMGGKjlDg//djZpm3Wu71
         yMWQBcAs/37gUYYj1MXOJhE6VRWx05z/bJZJKt5qWAO5bEJa4ZMlC/3DfECB4kpYB6ne
         R9lCZgxwGDkU+AQLFeNZvWRVVTR6tR3DUU5XHZMQ4eoJYoHkW2y2mtur44FS83DDUWru
         hmQONg3S1gqGi82IE9M9gl3Ek/NuQRsF/0/liZNZltMDvUaZJxC74enxyrz1SWCmYvwy
         W6cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798693057; x=1799297857;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5tlqIP/s5ig7O4CdvlkGlHTcILy/t/SQJktTdSGD6nc=;
        b=gLXoa3DFbKx3kZS8p+sjLgV0BcfCRhR8jqs5okKIu44/CCEADgTSalwRPmTNQe/tmY
         3/kX8/2VPtfywmujWCxOKqMd+bFjsgUmHr2cFQtRfxMeDvyAdnkDlcRlIKtxobMeh/dy
         e6DlD8LfewBIFkwzWWnbN/cwMOabNwKdhjn4IYp8FLWXKyDnNAbgRdWxhiWlUy0AoZAb
         Hmv5zhoikspXu7+q7jZcaTfH8cbr787lFz69kae9cvP/AgQ9AYERWxWkwTxzOfX+n6Yu
         MR5zZZGFCDFm+qNyfxkgvVYVfg6AiMUxDKqD73Pmj5RFD0WGcfe84Z5sjezDPa8p8HhJ
         bgtw==
X-Gm-Message-State: AB4q+uEI2TsHFQEx5JUHjJvlHu000jwVHMoIgs3njkM2/3KglxKUlg9V
	FdZTmmF5x64/NtlVF4C7CGJCXCAk+gChewxNJqp0BK9/phS+/y5dofqwpDn+h/tDMuDwwTQamRb
	BQ4z+DmKztrxY7z1Qa9rlGORQuW4fyavUukQIiVVCWPPskAKPua1P4xaq8cXsdyZAiiOG
X-Gm-Gg: AZFdTZciWtKfwKpfG0b1k5nyWBrPvwwgSorXtJJQmDp6IUExN0O1zMY4ajE3pixU7lo
	fmQyYuxRoWiLHdaOcBgb6rImO2hU03eDGoK7uMGvQ0CKGvsfkLqukyCae8CSvBPCueoWf5MpGqO
	Fxd9AXrsyrdpwy1wsNjG5jvBc6QhqC+bjFWX/f0icgOKNFOQHbbIrLmjYTR2fw87TgTTESNkj8H
	kYy8QonPAeXXMhDfvA82rlQnKvkrG2yHKJVthzQvRfQSq/V8HgCsabtCQX8+728XpzNUlly++JV
	/EFrHkJ0ysCfLWaQU+WtC/5zWUtrNNdo0hFpYUkLwYNvkE/h2TaB2Mil2oGebDh9rdPy2HL92Ot
	VaDcIXfZD0emHTXQYr48hlvDQw2Dv9TldczoR5GAa/zXPSXQesmcCe/33US13LaziWv7sCl9OlM
	2dmLfg8J89
X-Received: by 2002:a17:90b:4d83:b0:3b9:4b13:8714 with SMTP id 98e67ed59e1d1-3bbbb7b44c3mr20910957a91.37.1798693056513;
        Wed, 30 Dec 2026 20:57:36 -0800 (PST)
X-Received: by 2002:a17:90b:4d83:b0:3b9:4b13:8714 with SMTP id 98e67ed59e1d1-3bbbb7b44c3mr20910939a91.37.1798693056043;
        Wed, 30 Dec 2026 20:57:36 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc28525b77sm15942909a91.2.2026.12.30.20.57.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 20:57:35 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 10:26:30 +0530
Subject: [PATCH 08/10] arm64: dts: qcom: nord: Add Adreno a735 GPU cooling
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261231-nord-gpu-2-v1-8-e21650131973@oss.qualcomm.com>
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
        Haritha S K <haritha.k@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798692990; l=3158;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=U54Rw8QLU5ggJCjxqM7YXJU+1Cd9YPG77fAAIBP79w4=;
 b=4qSVCf89y09/69k+MHLPdvDSPbDaO2RLaLFjsWvWYjpoYpVCGOjSP2zPTgM7oXoeloyqhxgWa
 lZQljmQ/0prDViD42uLyOquOcKg9kFGMdPFJear+pCw52Y2gxr44LUp
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-GUID: NdiNkXm8P_QfZYoTySD8Q6MAbrwmrNAd
X-Authority-Analysis: v=2.4 cv=X+/Hu2Te c=1 sm=1 tr=0 ts=6b35e0c1 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=CQQ9BW9CTK_Pc6cmB8cA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX5bDYpt0bCNWX
 dqzazBt8NFrpEU2FeI/lTTFE9neHL98lDKNsV2EwcyU1mnSKEYMzWyAH6dwCprYMu/nr5zwswrR
 F5YA2wP1/BFmpMy+7sbO+kGiecLUqYJPxHbdc+wQfxK4/5KlEOSmpEIvLEgBbyVgE8IVEsC60Ud
 54B0y1GeRdWeJuwHao84Lhensn14okZg2iCptcQmxa8s6VgQpC2GMXK+I2faYCFV2emObzR5geJ
 /nJ52NJyxLVQNEvZB8mTB8sAkC7w7pHfUxnFHOPP8dIpXOrvx1PtP4Of8/nzlMDVYFOhDQJAyJu
 cJEjyZPNbw5p8EYCO615Z5XsdHDv7dtbl3N6q0HXB95xWqJdnNFzEJuC7FU08yBCZuLEcbpZFh9
 bCBlfbcrv3iTL3SUiFeBJbujBJDHVl+7GPC031fIVLp6g8kQBtUsZRx05zAN1M47cx1LmTjju1a
 ixrjLNS9AFp2eZvQBtg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX/4UCce0s+WzW
 Cghfw7eQiVjDdip9yOM2XYYV6ThEX/hfepQQT6X/a7k/9R0NBudz2V1vpjk1L/K9ggDeZfs6L0U
 ArrR8Gv4kebmVJNbTcPGt2MkW4xhJeE=
X-Proofpoint-ORIG-GUID: NdiNkXm8P_QfZYoTySD8Q6MAbrwmrNAd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 adultscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310019

From: Haritha S K <haritha.k@oss.qualcomm.com>

Unlike the CPU, the GPU does not throttle its speed automatically when
it reaches high temperatures. Set up cooling for the Adreno 735 by
throttling it when it reaches 105°C.

Introduce a passive polling delay to ensure more than one "passive"
thermal point is considered when throttling the GPU thermal zones.

Signed-off-by: Haritha S K <haritha.k@oss.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord.dtsi | 44 +++++++++++++++++++++++++++++++-------
 1 file changed, 36 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index 4f3b18f78fdc..0693a781fecd 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -5832,12 +5832,12 @@ map0 {
 		};
 
 		gpuss-1-0-thermal {
-			polling-delay-passive = <0>;
+			polling-delay-passive = <10>;
 			polling-delay = <0>;
 			thermal-sensors = <&tsens6 5>;
 
 			trips {
-				trip-point0 {
+				gpuss_1_0_alert0: trip-point0 {
 					temperature = <105000>;
 					hysteresis = <10000>;
 					type = "passive";
@@ -5849,15 +5849,22 @@ trip-point1 {
 					type = "passive";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpuss_1_0_alert0>;
+					cooling-device = <&gpu_1 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpuss-1-1-thermal {
-			polling-delay-passive = <0>;
+			polling-delay-passive = <10>;
 			polling-delay = <0>;
 			thermal-sensors = <&tsens6 6>;
 
 			trips {
-				trip-point0 {
+				gpuss_1_1_alert0: trip-point0 {
 					temperature = <105000>;
 					hysteresis = <10000>;
 					type = "passive";
@@ -5869,6 +5876,13 @@ trip-point1 {
 					type = "passive";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpuss_1_1_alert0>;
+					cooling-device = <&gpu_1 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		cv-0-thermal {
@@ -6208,12 +6222,12 @@ map0 {
 		};
 
 		gpuss-1-2-thermal {
-			polling-delay-passive = <0>;
+			polling-delay-passive = <10>;
 			polling-delay = <0>;
 			thermal-sensors = <&tsens7 5>;
 
 			trips {
-				trip-point0 {
+				gpuss_1_2_alert0: trip-point0 {
 					temperature = <105000>;
 					hysteresis = <10000>;
 					type = "passive";
@@ -6225,15 +6239,22 @@ trip-point1 {
 					type = "passive";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpuss_1_2_alert0>;
+					cooling-device = <&gpu_1 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-1-0-thermal {
-			polling-delay-passive = <0>;
+			polling-delay-passive = <10>;
 			polling-delay = <0>;
 			thermal-sensors = <&tsens7 6>;
 
 			trips {
-				trip-point0 {
+				gpu_1_0_alert0: trip-point0 {
 					temperature = <105000>;
 					hysteresis = <10000>;
 					type = "passive";
@@ -6245,6 +6266,13 @@ trip-point1 {
 					type = "passive";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_1_0_alert0>;
+					cooling-device = <&gpu_1 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		cv-1-thermal {

-- 
2.55.0

