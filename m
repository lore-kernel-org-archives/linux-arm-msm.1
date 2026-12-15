Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341672;
	b=shfvNzHVfSMYplB/J2MxM+QcnI/Kc1iFu5lHUR8O//fpYzft1KkSN1k6dB3uRv2yZNrv
	 5mk7v8TXYDpcxXV4gAR/+mDtzYR9zxBP1c6GtDXBD0KCB5AMCJ/kyZCVRGi2P8TEoeLTI
	 N/ySQaeN3sZSsX6j3gzde0wkC1SWqV+jgIQ0+QLgMyF88F9SmsfrEvutSPqIjKU47D1e6
	 ctMPRKQY4l3hYtIXue0ZQRUjBOph2EzsiFqHdhKjnsiPQIAwRGE1awtpHsjRIwwfSbQJV
	 EIl8pIhl7iOPEQI0W8oGmW1eZaikgJ3IacdLwv/Hm7O+lGAEbkNBVjzP9MYKKm++5rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341672;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=T6lSdyq76hgh6SK2jKsn6ZfmrmlnYkuQRNvRv0xfxSg=;
	b=4+PbySpNY6UgFGa/GfwBHaoJ1dYUEGXkoG5cZTcv83yqpg1SSv2k9HJAp+cE7bNn1c0g
	 f3W6W06UyQ0LkHS/p5DSD0q2lcX5Fkhm8vbucDUije4VK4HUKamxoATA37QFTow/VNMIi
	 CTA1cYTi2btMLCATVx5RUufe2CxjHPIUR7s3xASSOKIKDkHNMc6jQ/pFMU+9ITXjwOBol
	 /pVbiX4XQ3e/heLaqG9NfY9mh8Uzd8kefRmDSDtxCNqxtc52jB0ZDXL9rqTuswQLXbcZ/
	 Ut0RWd2nuDB9EJ6kccOSx6V4d7xwrNWHS/prcwPshnD/oFOp7oOmfzX7GysAeV67R2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ZVSv/+w7";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GkUOH01i;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C489A606A324
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C489A606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZVSv/+w7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GkUOH01i
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1Yad1263470
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:34:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	T6lSdyq76hgh6SK2jKsn6ZfmrmlnYkuQRNvRv0xfxSg=; b=ZVSv/+w7amWNDz/Z
	UngRKWI3DjPpOXrQZ5La+AS74gJNzAEHMe4Vn3v0leZACctW0X40Uiluoc5IEOuz
	Y95I2E58ozcJkc/kbdP8fyE0lFKdhFrPG5/4d/wjdiccHRTTouVKzUJoJImRHr5E
	UzKgIIQJMFOXo4Sh2kq4TZMoT/7J6S3XMexxt4LC6XECel46RYC1zpXDvdwJNn2u
	dYJgFGVgRuhd55AZgWMBHonlA8LQpL3p52ypQ/ptSql3gTMMyL8ff1taUBgp5vwf
	DWtsvuMummxhGYdFxRoNzeGfBeyL8kVKWOka3Dzwj/W4oWG7G1UHLbVw74yZtGFO
	s9JMhQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf31r8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:34:31 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e386028a0bso897123b3a.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 05:34:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341670; x=1797946470; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T6lSdyq76hgh6SK2jKsn6ZfmrmlnYkuQRNvRv0xfxSg=;
        b=GkUOH01itgaLzOMqcJB0hkUYYqgCSDnELRGTOtAtWvNKxSpfVc1RLTSnXtdcoOSpRF
         Db4Mf1OsqFMu2/OoQomKbEA15mUsYBL83xkRFX7bQzpXHqzlvkSFirS6bVeX4qIiT5Bx
         VZL7viEl8F2Yaa8k1R+vhz+Gxsv5OaQd8QttrNdH5PKDk+pwB5oRR/HwIk99W0jaRMNR
         vU5IZ0JPgNYinEvj7UAo0uNxbzdvqYZo2rZ5g7r2BudOEvSD4Q/FeUtFNDMf+h13Vn3m
         06LapoZCT81XcE9SbO0cW1luyeXczv/3Q5UGXD1bmaKnj6HWNFtvIyHpWRHQ82S3nBJc
         P0HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341670; x=1797946470;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T6lSdyq76hgh6SK2jKsn6ZfmrmlnYkuQRNvRv0xfxSg=;
        b=mjKQtqCUuAsL9YNaFNuOefgPQP7hNKDN4R7oPV4oVr5NGpuLFBdMHi2SZ4GTgiX4Xu
         k9Y5DOPzXcfFf7dkwpXB8yBxsMUIItAbRNTzJ7IElw5+rUTfIkLsK1W/B8G/bKjcY122
         SDqTvxOTlthgWyEe82S8K70qGdeZsbwAi5iTw549fETGRuIHeG+KregE+SVQR9A2GbfC
         7PCx/jnNSOKDK21VRBN7ODeZ2JNzuKbxooZW/K/TBTBiTwcumerwKuyOSbcp7HPSMsWB
         q5TTaFP+m+RnoUgutfhmqpwG+0qxpAU4lVqDnX9eSKH1hEeReM4L7q8UU0w9cCXuiQlA
         MfBw==
X-Gm-Message-State: AB4q+uGS76vVxClMgFsifkKPDa/acOtQFaptRkL/9sBDrvmDzO/Oy2F7
	jo4hQ7bx4gT0ZRqaasMTW7U9Si7npPKDo0Q1+giKk6ezO3JzGwWApnttl0cHSfYgBgkDfxkCx7l
	bLvHJKnZ10Mpw6DLFH+ZsUomKKrb0lSOBTPP54yBuae6rMOMYaRW0hvnbQfUR2ithSdEg
X-Gm-Gg: AZFdTZcUV9nk50RKPjhe7wQMde6BtLeDUIT3NYdjhySHJ4HKxMG4cczia0GthipbXrC
	UVb+weQDrinnUozXHNM/6mphbMil79ZQ60lVFRr64Ygh+yUEIPiQXbTPnIh98fmRpSeKxzv/3oB
	og4REF+kqoXtcU1KlrEAqVNSQco5CnnCM1kr0nBCCDo0BROW0HQkfehcCgqLXvRlSeSwl4ueM7f
	YJyU7QT/CBY/5QrTtaWhzMgkJWcDjHlciI7/rtFrNSCD5OLkLfFun2n/h2iwYpVit0V/ISY6jJ0
	iEgUoJo5Pt5tPMlhdciP7jX2PL02TTP7B7NAMLaPU0bzhIzBdDe6ydG30gE24VY6DV7yx0QuETw
	EIy3e2CSEVsYFt03Jdm3tuhEDq2XSUbumWeb2FjbMrlVroyERu1BYmdZEvSkFxw2R8joe6scyMA
	==
X-Received: by 2002:a05:6a00:4091:b0:8e9:7071:9cc5 with SMTP id d2e1a72fcca58-8e9e90470demr7401641b3a.18.1797341670268;
        Tue, 15 Dec 2026 05:34:30 -0800 (PST)
X-Received: by 2002:a05:6a00:4091:b0:8e9:7071:9cc5 with SMTP id d2e1a72fcca58-8e9e90470demr7401606b3a.18.1797341669699;
        Tue, 15 Dec 2026 05:34:29 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.34.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:34:29 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:38 +0530
Subject: [PATCH v2 13/17] arm64: dts: qcom: hawi: Add GPU cooling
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
Message-Id: <20261215-hawi-gpu-v2-13-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Haritha S K <haritha.k@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=7405;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=JpB2WnARktJ3siWLiTv3F+F0SMalVzvKWUG7WP5wK3M=;
 b=n0ZA/TbGrVjzY80spTlb/rgjWjxE2OaeLbR/xHX4ZoBpU1hY8jfIPP5lBL1hq6WfMaUHCeQ7k
 RQWIZy1HnTqAB3ygdIEdilhd+lggB2iweiVbMf4E3pHnGr17yQ66bQh
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b2141e7 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=FGf9z4Ax-beoPfFoyYcA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-GUID: mQqtDmGNY1-olA3wAg7ybtlslvx2FB_5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX4iHaXhKuc/G7
 s5olwqRW23s6d/GZ3QQ1K4thB/cL0WBa+oAiDauBEkk3PofUUI7bA7YDjShE2B+3POfOBlZH/fS
 9ajj6DMjo5PiKm6Vc3mYgHokx+obwQu8Ccyv4YieDwQCZN9ml2wSPifaBuo9oSdK9rYUTDk3Q6f
 F2OSkRHW3F14AOZlIci50EMggKbez/eCqECCsRilo/IItCfLych/xiPRyKmk6Ns6ErVdabfhnZS
 SHYGAdwYfBM0ghExgY/aQe5X2XmsiDGsHSfgfqyW+GdwjJghy2Vlturqqne3DXgeydZST8dfL3B
 hltPjbKd7rIHoJu0MuNzwdhRVj4jlaOy+eRa4yeb+J9UJwDClrJ/Nb3uROoEwJu0/KFiPqgneHs
 ugPKns1CgApaDinGUtFCMjdtQxvAGFuY/8OmPk7lFsbvFNMvDc3dQ+T3KoP/RcP2hCkaLz+gOW3
 1foNKzfarwsLRRW8YDQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX/kWSA+PasL00
 PNzqq160gj/zJTRJWpnKKw2CuxPy1QpHw+FFRG+00YCjEAzxViUFvfMUq9AM/t5uc3QQOKjN6dp
 aWNfb5ldOoTzfmmIWwuOnE10d5CYdks=
X-Proofpoint-ORIG-GUID: mQqtDmGNY1-olA3wAg7ybtlslvx2FB_5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150053

From: Haritha S K <haritha.k@oss.qualcomm.com>

Unlike the CPU, the GPU does not throttle its speed
automatically when it reaches high temperatures.

Set up GPU cooling by throttling the GPU speed
when reaching 105°C.

Introduce a passive polling delay to ensure more than one "passive"
thermal point is considered when throttling the GPU thermal zones.

Signed-off-by: Haritha S K <haritha.k@oss.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hawi.dtsi | 166 +++++++++++++++++++++++++++++++++++++
 1 file changed, 166 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qcom/hawi.dtsi
index 91d68be453e1..08450bc718d2 100644
--- a/arch/arm64/boot/dts/qcom/hawi.dtsi
+++ b/arch/arm64/boot/dts/qcom/hawi.dtsi
@@ -21,6 +21,7 @@
 #include <dt-bindings/power/qcom,rpmhpd.h>
 #include <dt-bindings/power/qcom-rpmpd.h>
 #include <dt-bindings/soc/qcom,rpmh-rsc.h>
+#include <dt-bindings/thermal/thermal.h>
 
 #include "hawi-ipcc.h"
 
@@ -6480,9 +6481,17 @@ ddr-critical {
 		};
 
 		gpu-0-0-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 0>;
 
 			trips {
+				gpu_0_0_alert0: gpu-0-0-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				trip-point0 {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6495,12 +6504,27 @@ gpu-0-0-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_0_0_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-0-1-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 1>;
 
 			trips {
+				gpu_0_1_alert0: gpu-0-1-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				trip-point0 {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6513,12 +6537,27 @@ gpu-0-1-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_0_1_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-0-2-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 2>;
 
 			trips {
+				gpu_0_2_alert0: gpu-0-2-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				trip-point0 {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6531,12 +6570,27 @@ gpu-0-2-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_0_2_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-1-0-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 3>;
 
 			trips {
+				gpu_1_0_alert0: gpu-1-0-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				trip-point0 {
 					temperature = <120000>;
 					hysteresis = <2000>;
@@ -6549,12 +6603,27 @@ gpu-1-0-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_1_0_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-1-1-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 4>;
 
 			trips {
+				gpu_1_1_alert0: gpu-1-1-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				trip-point0 {
 					temperature = <120000>;
 					hysteresis = <2000>;
@@ -6567,12 +6636,27 @@ gpu-1-1-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_1_1_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-1-2-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 5>;
 
 			trips {
+				gpu_1_2_alert0: gpu-1-2-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				trip-point0 {
 					temperature = <120000>;
 					hysteresis = <2000>;
@@ -6585,12 +6669,27 @@ gpu-1-2-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_1_2_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-2-0-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 6>;
 
 			trips {
+				gpu_2_0_alert0: gpu-2-0-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				trip-point0 {
 					temperature = <120000>;
 					hysteresis = <2000>;
@@ -6603,12 +6702,27 @@ gpu-2-0-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_2_0_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-2-1-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 7>;
 
 			trips {
+				gpu_2_1_alert0: gpu-2-1-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				trip-point0 {
 					temperature = <120000>;
 					hysteresis = <2000>;
@@ -6621,12 +6735,27 @@ gpu-2-1-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_2_1_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-2-2-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 8>;
 
 			trips {
+				gpu_2_2_alert0: gpu-2-2-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				trip-point0 {
 					temperature = <120000>;
 					hysteresis = <2000>;
@@ -6639,12 +6768,27 @@ gpu-2-2-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_2_2_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpuss-0-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 9>;
 
 			trips {
+				gpuss_0_alert0: gpuss-0-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				trip-point0 {
 					temperature = <120000>;
 					hysteresis = <2000>;
@@ -6657,12 +6801,27 @@ gpuss-0-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpuss_0_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpuss-1-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 10>;
 
 			trips {
+				gpuss_1_alert0: gpuss-1-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				trip-point0 {
 					temperature = <120000>;
 					hysteresis = <2000>;
@@ -6675,6 +6834,13 @@ gpuss-1-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpuss_1_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		mdmss-0-thermal {

-- 
2.55.0

