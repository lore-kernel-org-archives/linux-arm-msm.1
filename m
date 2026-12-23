Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985111;
	b=R6ZSkvRS/FON/xbBcu3RGOdCsoUfHUspNxPohSJiyoABosKDb2iUc8M2zdnQeBx/hobW
	 MsqAayHo6BTcSbAYefTeSKQKY7dcMuvNKxuf27quLWsvV6yOPcNPDpNpfgiRla2lIwP8m
	 bBTxc52a7g7dgbvDNBt6J8Rmxpoeu6rNxqVDzmlOjRZqneEDLXBKuzLxMDlUlxPQXSjdL
	 2o1Zo+7/gfa8f5QMyEQCxkE15MEyy5Ll3ls1VqbBeXQru6W0l3TE3uv6tVT6Qa2k2FiDy
	 z3RocWYod37xSN9E1rrY3grLZLl1F2tFB/GMt59Ib41t3H8kvlZ8B5u54AtDv9zWVeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985111;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=h7iS9JBj703d1Xk1PW9qhCMZjQ9fm6lqOTLVCbLXmOc=;
	b=duBVeoqfwM4puxk4FFToVo+UCbRh7xy/TbTLlPo8biSjQEMiq/neFhSaSYD0kNb2Tb7i
	 V9YxJEtsPVYRaHjXt6gI6VALL5f/oKY8aqUDdHlx3SBm5vVD68rok2cVoQJZHk/J49VNn
	 ShHA1UXyOHlhHTweRx9NZEoO9Pi2eXatP79pjQ26eHLlzYdzMmFdUsKRWGJdFhhXzUFfV
	 X2yWP/uHegCxxxNaWOzbz13MV/hABCryp3pfFeVkoELSltUOAEhOSuTumk1AfSHb06kJ1
	 jiabRZhHrcLu1w2wuSr/SpXTzz59M4SLAw7AfIGWQOh90ufDfYR5oLPIqOt0vCKb0zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LcSLDHhn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EMZwg9mX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5692B606A334
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:18:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5692B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LcSLDHhn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EMZwg9mX
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKa5fd665894
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:18:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	h7iS9JBj703d1Xk1PW9qhCMZjQ9fm6lqOTLVCbLXmOc=; b=LcSLDHhnaMBgfEa8
	SZbxySl7DnAJICRZi4Ro1BL/gOV4RNsr0f2s73xQJUfFpZi1M8VQe5XjNu+FbLBK
	516UbtPVKU9dsUQMM5MTvLnKtGILowKUoIpk4xeUDVmrIRMUzMxOOGvhb40O8t+/
	ufPD1Y6nHK8Ajq8DPuKY8eY15rp8UXB7jS1H8pe8y7awkq3Lmn7HBy0CuEqL/TVs
	jpCfVZmFuOczLH7vraMgiLji4smwYsYypXJe3PiSNZsyXYk9/mgzIYWREeUvrdnD
	TO91hs4N3kHKQDkI/RkjaMwsJBYPOooJJ4iX8ePchAzIZ+8qS/5db0V4ogAWpWyu
	6cXTzQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww2rk0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:18:30 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9531089004bso239552785a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 16:18:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985109; x=1798589909; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h7iS9JBj703d1Xk1PW9qhCMZjQ9fm6lqOTLVCbLXmOc=;
        b=EMZwg9mX1+Hb+lpmM6xVgL1q9UWdoUHyIjq8TP3GOWWf20pnWEjoqxvB1B3HSj/QDn
         yRq5MoW9NL9thtdSsKiy4fgeWOIf+H2+wfn4dXO0w3is/xw+4PBGwwXpYjXZlKo1FHf7
         C1gnSW6kWkhMVxw5J7HGz0eUJlz15ceWcu5JXAAFvs7Ozm7AjFXAq7n9hGJlItTBVF20
         mpNSe3ZVEEBj8ibM55kQjuWYWTiszM/le3LIsHk4QFuspucjtIV+WAOQ4f/pQLOCczf/
         3AW7SJlCGH3eLzcBLpxFAx9c/xmZt8fAy37U6h3quwX3bem6KUREyjU45wNSb+Mq335p
         vP8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985109; x=1798589909;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h7iS9JBj703d1Xk1PW9qhCMZjQ9fm6lqOTLVCbLXmOc=;
        b=pD/C/1E3a9wguHN/TqlGbvljxSoeTTjWAZRvMdOIC3AGpJz1mlq6iycku7EmxDDkk1
         vgolsltjFvm6me0Rw4TEg/46oa1oOKYbslngB9Nv7HI6G74Q67jk8Xdq7duWRbrOB6PI
         QZnY1LOOTFIkgffvehCEUguGmDnWteCfX1qjQl2UmG2HfzSreVoj51rT1FsNVb+FGcQj
         SjeXfcKGnSRWywBM99o4cB4bU+l5RkTvN9s41CKSJKGP3bPSDA2x59dQTCZEZ1kn+jxb
         bIOYwr4OiNd/7WyEvy8dW9mpxqp5X+xcybNsIYOappQgSUREN5i650ZNYFP4CLFts6og
         9oCA==
X-Forwarded-Encrypted: i=1; AL+hErFMG2og5pwJYSDwIABwMYXgXIDBK0Y9Jv+mBWngAW2n6EVznwOwUeSHNgDcQmoWPfEaH8gzEzOi4JU1GkC8@vger.kernel.org
X-Gm-Message-State: AB4q+uESJHeMWtel7Ni1MIY7J2oNKS+mZJgg0Bf/Utxf8CU+C54k39co
	rCUYa3eiGdVEE4RuGQkdpMi4FS1eAau7TPPu+X+RGldbl8T4mQIcmqdiFz5OKXcHTSXrqdO0F4y
	+CLGXtQ2gHp8vaLmiyoZdgCA9Rs/mKlla1L7MBJsEeVKnFNOOw6kFmtMNwZDADARS1GZ5
X-Gm-Gg: AZFdTZcfwjuLG7Jk+gsBw/39bdh8M/ABcssnJ7dJrAKVCwlXzPoQHMJ3rjV2S4rYz8Y
	bg2O7IKyytuCpsqRUQazh52WxKOlU7njSF3NwbNibd/zVDNTJR5CSrLuvGTLB7kQurHHN5HYK/+
	LW5ftwYe9T7SAIrpqn3WNp0AYOcBVvYQDbO8n4WQA+vFXUjdlNDTGuNNvdr3Qa5Vsnpmvtmby5j
	uhEwFVjrFQ+q95K00KnCDSy1CvuSyAOP0aRsSF7RJQIjk780x7bodYq6MfBtm+G+qghVMfPeV25
	5o19pjxWTCKBTy2qAMFwVAAcm8hgQJ2lu58kQ648fKsu+ttNtB0QYDMTxTK1Rdyr2B6/XRGH8G3
	93YUq4p8MwRF6yYcCiK88kdKHUBDBXrLkPdqpJNQ/2LxORzgGbL79bu4f6kWIE9YPvaOGgrsjpx
	zn/xiksiykyfkYBKCazLEj4AtJkETvM/xnH4delGOhdNB9poxaOQQb4sb4OFqfyHT7FYy0yuo/
X-Received: by 2002:a05:620a:28d4:b0:953:7f8f:94c6 with SMTP id af79cd13be357-955a15b8af8mr901277385a.13.1797985109540;
        Tue, 22 Dec 2026 16:18:29 -0800 (PST)
X-Received: by 2002:a05:620a:28d4:b0:953:7f8f:94c6 with SMTP id af79cd13be357-955a15b8af8mr901273185a.13.1797985109023;
        Tue, 22 Dec 2026 16:18:29 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.18.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:18:26 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:13 +0200
Subject: [PATCH v3 19/19] ARM: dts: qcom: msm8974: add the IOMMUs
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-19-4a3c5e71e61f@oss.qualcomm.com>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
In-Reply-To: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3922;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=RS26wH/cTtet5PWraTdbTnOFnS0yNR6n13kYbT+TtiQ=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxMHRPNtkYs+BhiPMXZG6ZniijMZp/WGN2u/O
 ivitroZG+CJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTBwAKCRCLPIo+Aiko
 1b4HB/97BRfWEf85pJTU4FPGEqmn8KjV8WsUGP2Zqg+n7oVApMTc0K6FsI2XRZ50bSOGfd7X7AQ
 3A68YELNQOKpha9yPg2dugIBboZj+lARYApXcipEbq/tZfGYsqZRl9/2C32F7b5UWR7Ik/HdVsI
 Hf5BUK47v9qXjokbxxM+t+NzgggoN98M6tk27DNeQZbV4mNvFCXcwzgxAVdgCymVzmemYdHHfcd
 XICf1zFkcpS6ixXhmyj5i5KuHoW4rLOCj+Y5qIOmQaeslUV5TgFPwmC746QrQgLw61fsvXWipqm
 v6A0vxuupipAcsc5OW6ghr5rYjDxp9wRRvH9m/LIwtuhai+Y
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2b1356 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=5oyyMpkzxQLgYe2Amf8A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: urBUkkvY6u4OQkG6NwyiESg0Gxxi7K9o
X-Proofpoint-ORIG-GUID: urBUkkvY6u4OQkG6NwyiESg0Gxxi7K9o
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX0U8kQ2aE4jll
 9XT7sVTP0eUrTBLFBF5c6exSX2ITYu5HNG41pCTQHL0c9F4L0YavT78mxiwW6a6QsDHJvi05M6y
 p3Rm7vD5rpVm7QRtWEwDSNwirVMfwXQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX/6fo5mk5vyVX
 TtcM1dkj3RwTe3v6vJP27f6fioYV4v7rtM3fOvW6TCohZNnIw4jW1iOfiFD0/s8PAWX3G9Y4X6E
 1h4+P7U3yg+4XdCP5XR36ZrqNGt5Mz3n7oWcsjuX9+aa2/WrtSo5EPbWLwknBCQHPX1HSL51ClH
 NnPFFTtGTna58Hhx+70BG72JFsCVRDcrKloyzp2ZXO4CJ9bwKkgCjrFB2E4A9G68g85iA6D9YIX
 lFq2ldzs/HB4Xrwlq6lkv1go5TLWpNrSM+LQCFidfow9nYGBNNY72SGm5qdi0HcBMjm9dl3MCfn
 s6S6Qvi8N73f45towysyCSlhb4eRcAMTQ/Svoavn0PwqnoQ+z2r3uSxAb4T2VbHwEQC14lpGrqn
 Sn3v+PQSkBo1hnJWj/anxYj9ntcwyv4G7dBdo6wzZ8moOVnOGvdiqtzTO4HUNneGW2YEP9gdiGR
 HkmlHPVZz9kfWkJVlYw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000

Since the switch to DRM_GPUVM the drm/msm driver can't work without the
IOMMU, breaking display and GPU support on MSM8974 (and MSM8226).

Describe the IOMMU instances and point the GPU and the MDP at theirs.
The display and Venus IOMMUs are TZ-secured and follow the MSM8916
qcom_iommu convention: ranges points at the context bank array
(base + 0x8000) so that context node offsets equal the context bank
indices. The GPU SMMU is OS-managed and is described as an arm-smmu
instance.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 74 +++++++++++++++++++++++++++++++-
 1 file changed, 73 insertions(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
index e405cf754c57..6b50782b22d6 100644
--- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
+++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
@@ -1969,6 +1969,8 @@ mdp: display-controller@fd900000 {
 				interconnects = <&mmssnoc MNOC_MAS_MDP_PORT0 &bimc BIMC_SLV_EBI_CH0>;
 				interconnect-names = "mdp0-mem";
 
+				iommus = <&mdp_iommu 0>;
+
 				ports {
 					#address-cells = <1>;
 					#size-cells = <0>;
@@ -2136,6 +2138,28 @@ mdss_dsi1_phy: phy@fd923000 {
 			};
 		};
 
+		mdp_iommu: iommu@fd928000 {
+			compatible = "qcom,msm8974-mdp-iommu";
+			reg = <0xfd928000 0x2600>;
+			#address-cells = <1>;
+			#size-cells = <1>;
+			#iommu-cells = <1>;
+			ranges = <0 0xfd930000 0x1000>;
+
+			clocks = <&mmcc MDSS_AHB_CLK>,
+				 <&mmcc MDSS_AXI_CLK>;
+			clock-names = "iface", "bus";
+			power-domains = <&mmcc MDSS_GDSC>;
+			qcom,iommu-secure-id = <1>;
+
+			/* MDP_0 */
+			iommu-ctx@0 {
+				compatible = "qcom,msm-iommu-v1-ns";
+				reg = <0x0 0x1000>;
+				interrupts = <GIC_SPI 47 IRQ_TYPE_LEVEL_HIGH>;
+			};
+		};
+
 		cci: cci@fda0c000 {
 			compatible = "qcom,msm8974-cci";
 			#address-cells = <1>;
@@ -2191,7 +2215,7 @@ gpu: gpu@fdb00000 {
 					<&ocmemnoc OCMEM_VNOC_MAS_GFX3D &ocmemnoc OCMEM_SLV_OCMEM>;
 			interconnect-names = "gfx-mem", "ocmem";
 
-			// iommus = <&gpu_iommu 0>;
+			iommus = <&gpu_iommu 0>;
 
 			status = "disabled";
 
@@ -2212,6 +2236,54 @@ opp-27000000 {
 			};
 		};
 
+		gpu_iommu: iommu@fdb10000 {
+			compatible = "qcom,msm8974-gpu-smmu", "arm,smmu-v1";
+			reg = <0xfdb10000 0x10000>;
+			#iommu-cells = <1>;
+			#global-interrupts = <2>;
+			/* context faults are signalled on context interrupt 1 only */
+			interrupts = <GIC_SPI 229 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 231 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 241 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 241 IRQ_TYPE_LEVEL_HIGH>;
+
+			clocks = <&mmcc OXILICX_AHB_CLK>,
+				 <&mmcc OXILICX_AXI_CLK>,
+				 <&mmcc OXILI_GFX3D_CLK>;
+			clock-names = "iface", "bus", "tbu";
+			power-domains = <&mmcc OXILICX_GDSC>;
+		};
+
+		venus_iommu: iommu@fdc84000 {
+			compatible = "qcom,msm8974-venus-iommu";
+			reg = <0xfdc84000 0x2600>;
+			#address-cells = <1>;
+			#size-cells = <1>;
+			#iommu-cells = <1>;
+			ranges = <0 0xfdc8c000 0x3000>;
+
+			clocks = <&mmcc VENUS0_AHB_CLK>,
+				 <&mmcc VENUS0_AXI_CLK>,
+				 <&mmcc VENUS0_VCODEC0_CLK>;
+			clock-names = "iface", "bus", "tbu";
+			power-domains = <&mmcc VENUS0_GDSC>;
+			qcom,iommu-secure-id = <0>;
+
+			/* VENUS_NS */
+			iommu-ctx@0 {
+				compatible = "qcom,msm-iommu-v1-ns";
+				reg = <0x0 0x1000>;
+				interrupts = <GIC_SPI 42 IRQ_TYPE_LEVEL_HIGH>;
+			};
+
+			/* VENUS_FW */
+			iommu-ctx@2000 {
+				compatible = "qcom,msm-iommu-v1-sec";
+				reg = <0x2000 0x1000>;
+				interrupts = <GIC_SPI 42 IRQ_TYPE_LEVEL_HIGH>;
+			};
+		};
+
 		sram@fdd00000 {
 			compatible = "qcom,msm8974-ocmem";
 			reg = <0xfdd00000 0x2000>,

-- 
2.47.3

