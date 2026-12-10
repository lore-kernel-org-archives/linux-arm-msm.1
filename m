Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796879664;
	b=WkWfWkZVnO8gjikaHSO/vtB88Zp2Ua/Xr4jIUnHFZhqMYs6XeUagbPPjJOF06Lwonkxw
	 8QnL7UmmzIARqpEkpILneGATbplTvSo2q7FD+HSqQsc3J0hiolKyUWPU8k0w6+OBhwVZP
	 mzy9PjuTBEH0qIACN2GT74ys3bV6s+JNqn5nH+dzeg/w7pIos+ShSInjcJwlJ5uZylQZv
	 HHZu+0hvMGS3mVyGNZuZiQD8ZfLvHeQil15KLEB5syeKcj3XsvdNZrWfaEoKlIhsuG5MM
	 r64GVc8D0ZnOITXKcYNWtnuw6S39JNRjwjhXLLQ67SmH5p6eyYhxMzQo+9D0Ez8hfrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796879664;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=G1jKbn/kCTrOFsiVr+vtbCIo1o45TvGLN+VRg+zDaEw=;
	b=HO5p9S2Zi20LJZx3dOCi/tj3l/XWOW0BoRWH2no4E1GhuoRZjAIRCpeUbtqXM1flkHgj
	 ncwnjXYYrNPl4KaFvjPMxMgd3wguoCY1FRJMYlVj3c6b9dwrRxirnauPLAtbazcAWPZfn
	 5Ag/XxcWSk/XSs4wAuAMkPTGnKTmqauCMU+4wDcyzGu+GWU4WmNN64LvnIQnQ1gUT8Ohr
	 RmhfG8FypR/2uJ7ZYK8sF7lRPB7TDavZz5I8wH3a3rabisrK616Ll710izHmpnpZl/wRy
	 mr1ICzDkEEeYv4J8I4yZs7QQ7yQ9Mk+oVePKjxIE5qnaUzSFl5jprkWtJuNzot4rVnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c7ELnhn+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j1TiUIb8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ED44606A331
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 05:14:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ED44606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c7ELnhn+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j1TiUIb8
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Lkddm2119027
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 05:14:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=G1jKbn/kCTrOFsiVr+vtbC
	Io1o45TvGLN+VRg+zDaEw=; b=c7ELnhn+C7JOotEyV49Ztg5GLG1kX1L6lv4sdp
	OZPHboIdWsugwnVchHlCYDQZdnrq/GFkx4cWJ4NOxCYb/n11R/5EBv+44axvNADP
	za646en+uum7ktrqbOEqvAhcoS8mXJCWIxZT+DvSVNOzX60YBMKctU/1thC6vr0F
	oC8TeX3tkF/Co+FzAHagq4gzopoJJAuXsr6vWQ2ouho/R++qugPJQQ8nlwOycny6
	Qjt7mZHAPa4zNrmJt9IxwPUBN+b+i/eV1doaMmIqRW4ucI8mjtHFAiooiVQ5HaJj
	Ly7MRTcaTpOS468TYR3vYXJ5IIPmB+1/7GQ80zNx2DHwDtWg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8muk7tt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 05:14:22 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b406934d8fso266994a91.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 21:14:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796879662; x=1797484462; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=G1jKbn/kCTrOFsiVr+vtbCIo1o45TvGLN+VRg+zDaEw=;
        b=j1TiUIb80t0PPZc6krdECT8rV2bekbbEftwwu0ETrwuxhtjIYVn8FV5gKmz+BIkT4H
         3mBPj3DzNf6aOIMnNGskI4EsUB+1bj0rjjZgrVfgCg1cIcPZYhBWQhvcOEslylhwHoyb
         /uwii3ltZ4Q2V5761nnU/yCfdfL85iCEU9r7E2Jlx/FON6LQ2K7YAW088SKQ2vPKta4r
         FbU2E3BgNOkS0fqCG5nOE5ojjVj+xKS1prL8pXt2rJvH+lB+Mzw+WO9z8db27BUv4I6h
         ACoDBxPx0LNgwC/j+kT/XytXJgrKc2xfIpo0H74X7LZMjlBzEUIVotGYrX27KQ/V5x1+
         KJgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796879662; x=1797484462;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=G1jKbn/kCTrOFsiVr+vtbCIo1o45TvGLN+VRg+zDaEw=;
        b=GgaXb03ylWefHLodppckyUHbCc4AQK20lwyh+eA4Zlsc6QSETdN7IHUYtPSBGuHHsu
         UZQ2T1syO7btCDqI8X1TNELsdYbmZ1buOcwL46r/l9I+s2BQOgyeXmkj653Q1a0W9N3f
         fgMapXmU9ODN82a3MQnpMlMUpArntA9cYi7HXtdABzW1Eke64eAY9J6m4NtW82yVIvlG
         UsL8gJGxNoGl43OgaMrnkqk8Cg0Em9diL4fhFA2ibgyxgXqH4ZJHyNRRdFj66BSuxydb
         ojOMHExzRClZGvcnRaVffdLVX2TTrSl3n8hPXo/KcQYMGP26xvjZ+1ozMUyYyiI2dw5E
         XlqA==
X-Forwarded-Encrypted: i=1; AL+hErHavxqwDPr6xtmbD3LHLxcrD9tpnP3WDMiJmovdA6uE87gK4iRDxVuGhlQyLi7Cb88rMpN8bStab8EfF8/a@vger.kernel.org
X-Gm-Message-State: AB4q+uEISJ/hl3s3tnl8iL45hu23L2f0A7uINigIYuiu/8OAWGhjjtIW
	C1y8Y8ZQgAcSZGsBotmFtKt9RmNgqbWdJWA7nbvzPsKfCIGTxtKgovXrN7/o8EzBsslbqGCHkRt
	nDJSAm+H9HUw6RvbZBRP0t6gqNlkvh4cYnJZZYjblImG1y9TRDSBglWsGk/TXwM2hglm6pNDJh7
	2d
X-Gm-Gg: AZFdTZfP8xlkPErMCIsT2JOHQCJ+aTIsiYckBoo/k6qRuTqVAKsOtp9ZHCLgWQHjg48
	HWbnl5EAwzEfOpSYxx1/Rj+kUKMRSfioH9c9lrt655qzrrHMcJWk6siCTzf4n5/hlEjrumkf2so
	3xt6h8C9BXfwg9T3Qb6qVxWSzmmPDJ9L1tV2WMu8wfJoLRKOPmeD0/IlH3qB1pWNN0GUO4BgwEB
	tAR4CVjeB9uHm/VB52jcpxoy+/BKP8KcGG121YhR6YLsEv/PVmY0Qyxfz9oeHnrWc0gm8IehYjS
	EKpCj6EApX0d1p/oPrmCicjrmJ6qkAIRKUtTA2o1HP8fz9IcLVvMf6ev6R9VFbhWhQLP2Ni/Yjf
	p2k+rUSi4CVE+nPeWltP8MdMMlSoszOPKVAmiUST4zdK2/eJ3h8yxvRSgE6GdtO9hKvv414wepk
	ndt714hVCdBOQwC3AwfFsM
X-Received: by 2002:a17:90b:5405:b0:3b7:e56f:2e0d with SMTP id 98e67ed59e1d1-3b87f5fc590mr5611436a91.1.1796879662039;
        Wed, 09 Dec 2026 21:14:22 -0800 (PST)
X-Received: by 2002:a17:90b:5405:b0:3b7:e56f:2e0d with SMTP id 98e67ed59e1d1-3b87f5fc590mr5611405a91.1.1796879661560;
        Wed, 09 Dec 2026 21:14:21 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a0543f16sm1486851a91.9.2026.12.09.21.14.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:14:21 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 21:14:00 -0800
Subject: [PATCH v2] arm64: dts: qcom: glymur-crd: Switch WiFi/BT to
 pcie-m2-e-connector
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
Message-Id: <20261209-gly_cnss_dt-v2-1-50502d595cea@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIABc1GmsC/22NQQ6CMBREr0L+2pL+ikJceQ9DSFsK1ECr/UAkh
 LtbcOtmkpfMvFmBTLCG4JasEMxsyXoXQZwS0J10rWG2jgyCiysKXrC2XyrtiKp6ZOeGa5VJlee
 oIC5ewTT2c9ge5Y9pUk+jx12xNzpLow/LcTfj3vtvnpEh05jJi5ANlwXePVH6nmSv/TCkMaDct
 u0LJCLiVr8AAAA=
X-Change-ID: 20261208-gly_cnss_dt-3f0cb4ab771b
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Zijun Hu <zijun_hu@icloud.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Zijun Hu <zijun.hu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b1a352e cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=I4SQ8x_Oon4sgmzqcqkA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: E3pKUOenxAChO_Gkr0zDaqqa4d60jriJ
X-Proofpoint-ORIG-GUID: E3pKUOenxAChO_Gkr0zDaqqa4d60jriJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyMCBTYWx0ZWRfX1IRhvWbnodTV
 U6tfX6Su4g8q9m5CUukZVJKaJPyaaQ78/dA33PUxTvqhTKGfetSUGDX7b4M/P3pLa+RkIi/nRKY
 CF5e41ubHAcQ2ZZYKOa04EjmOlGKXIk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyMCBTYWx0ZWRfX3LeYFMajGVvY
 FKCvmBk1OwzfWMUFs6AxoVZ2RzQ0O4g3KqYSPj6A38fE+BFWGOultWqJd7fOCoGW+xUbcryP3/V
 FoA+GIZZLTDtd/07PdiAdB1p/pq5YK+WV25JLn6PFe6GrS3rcO8zVQsmY3oALcq1Vlv5UHEIjAi
 blU9135CWsYGLNYCfYruwVgPv837PGqEh9juveWIk5ewZ+Qqi/+9qIryWx5+gm0dZVytmuNtQi1
 ZKMYfvIkJz3XQkYXlPOfcfH3q9o8kWPhJuuYBB0Fdsdw2Zf8Qw+M1tC9sY8ngXTdG6zPOGvND4U
 ZWIDz5a79OF5Zd/b1mTDXC/TEK/ZtJo1Yo6O1WZJEwhqUHhvHVM8wZzo8btTutzW+w/iSqdok1l
 ec8HeUTlV9e1iyA4Kz5HUWdbjJLMUwAarbCArzzWAJtbrCX+xRohQuSMpPsCV5M/znMqNxlla3C
 8GQPHmT2JfxqCGrhjog==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 phishscore=0 malwarescore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100020

Glymur CRD and all its derived variants attach WiFi/BT via an M.2 Key E
slot. Switch from the fixed "qcom,wcn7850-pmu" to the dedicated
"pcie-m2-e-connector" to support more types of WiFi/BT cards.

Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
---
Dependencies, all in linux-next, address Sashiko's concern about BT
power-on:
- commit 7fea07497112 ("Bluetooth: hci_qca: Add M.2 Bluetooth device
  support using pwrseq")
- commit a39ac4651e3b ("power: sequencing: pcie-m2: Match WCN6855 and
  WCN7851 UART BT variants by subdevice ID")
---
Changes in v2:
- Fold into glymur-crd.dtsi to drop the extra layer (Sashiko)
- Improve commit title and message
- Link to v1: https://patch.msgid.link/20261208-gly_cnss_dt-v1-1-c14a52af0a81@oss.qualcomm.com
---
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 112 +++++++++----------------------
 1 file changed, 33 insertions(+), 79 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
index cdc24b273877..5960980a67dc 100644
--- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
@@ -185,26 +185,16 @@ vreg_nvmesec: regulator-nvmesec {
 		enable-active-high;
 
 		pinctrl-0 = <&nvme_sec_reg_en>;
 		pinctrl-names = "default";
 
 		regulator-boot-on;
 	};
 
-	vreg_wcn_0p95: regulator-wcn-0p95 {
-		compatible = "regulator-fixed";
-
-		regulator-name = "VREG_WCN_0P95";
-		regulator-min-microvolt = <950000>;
-		regulator-max-microvolt = <950000>;
-
-		vin-supply = <&vreg_wcn_3p3>;
-	};
-
 	vreg_wcn_3p3: regulator-wcn-3p3 {
 		compatible = "regulator-fixed";
 
 		regulator-name = "VREG_WCN_3P3";
 		regulator-min-microvolt = <3300000>;
 		regulator-max-microvolt = <3300000>;
 
 		gpio = <&tlmm 94 GPIO_ACTIVE_HIGH>;
@@ -342,71 +332,51 @@ codec {
 			};
 
 			platform {
 				sound-dai = <&q6apm>;
 			};
 		};
 	};
 
-	wcn7850-pmu {
-		compatible = "qcom,wcn7850-pmu";
-
-		vdd-supply = <&vreg_wcn_0p95>;
-		vddio-supply = <&vreg_l15b0>;
-		vddaon-supply = <&vreg_l15b0>;
-		vdddig-supply = <&vreg_l15b0>;
-		vddrfa1p2-supply = <&vreg_l15b0>;
-		vddrfa1p8-supply = <&vreg_l15b0>;
+	wifi-bt-connector {
+		compatible = "pcie-m2-e-connector";
+		vpcie3v3-supply = <&vreg_wcn_3p3>;
+		vpcie1v8-supply = <&vreg_l15b0>;
 
-		wlan-enable-gpios = <&tlmm 117 GPIO_ACTIVE_HIGH>;
-		bt-enable-gpios = <&tlmm 116 GPIO_ACTIVE_HIGH>;
+		w-disable1-gpios = <&tlmm 117 GPIO_ACTIVE_LOW>;
+		w-disable2-gpios = <&tlmm 116 GPIO_ACTIVE_LOW>;
 
 		pinctrl-0 = <&wcn_wlan_bt_en>;
 		pinctrl-names = "default";
 
-		regulators {
-			vreg_pmu_rfa_cmn: ldo0 {
-				regulator-name = "vreg_pmu_rfa_cmn";
-			};
-
-			vreg_pmu_aon_0p59: ldo1 {
-				regulator-name = "vreg_pmu_aon_0p59";
-			};
-
-			vreg_pmu_wlcx_0p8: ldo2 {
-				regulator-name = "vreg_pmu_wlcx_0p8";
-			};
-
-			vreg_pmu_wlmx_0p85: ldo3 {
-				regulator-name = "vreg_pmu_wlmx_0p85";
-			};
-
-			vreg_pmu_btcmx_0p85: ldo4 {
-				regulator-name = "vreg_pmu_btcmx_0p85";
-			};
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
 
-			vreg_pmu_rfa_0p8: ldo5 {
-				regulator-name = "vreg_pmu_rfa_0p8";
-			};
-
-			vreg_pmu_rfa_1p2: ldo6 {
-				regulator-name = "vreg_pmu_rfa_1p2";
-			};
+			port@0 {
+				reg = <0>;
+				#address-cells = <1>;
+				#size-cells = <0>;
 
-			vreg_pmu_rfa_1p8: ldo7 {
-				regulator-name = "vreg_pmu_rfa_1p8";
+				m2_e_pcie_ep: endpoint@0 {
+					reg = <0>;
+					remote-endpoint = <&pcie4_port0_ep>;
+				};
 			};
 
-			vreg_pmu_pcie_0p9: ldo8 {
-				regulator-name = "vreg_pmu_pcie_0p9";
-			};
+			port@3 {
+				reg = <3>;
+				#address-cells = <1>;
+				#size-cells = <0>;
 
-			vreg_pmu_pcie_1p8: ldo9 {
-				regulator-name = "vreg_pmu_pcie_1p8";
+				m2_e_uart_ep: endpoint@0 {
+					reg = <0>;
+					remote-endpoint = <&uart14_ep>;
+				};
 			};
 		};
 	};
 };
 
 &rpmh_vregs_b_e0 {
 	vreg_bob1_e0: bob1 {
 		regulator-name = "vreg_bob1_e0";
@@ -670,29 +640,20 @@ &pcie4 {
 &pcie4_phy {
 	status = "okay";
 };
 
 &pcie4_port0 {
 	reset-gpios = <&tlmm 146 GPIO_ACTIVE_LOW>;
 	wake-gpios = <&tlmm 148 GPIO_ACTIVE_LOW>;
 
-	wifi@0 {
-		compatible = "pci17cb,1107";
-		reg = <0x10000 0x0 0x0 0x0 0x0>;
-
-		vddaon-supply = <&vreg_pmu_aon_0p59>;
-		vddwlcx-supply = <&vreg_pmu_wlcx_0p8>;
-		vddwlmx-supply = <&vreg_pmu_wlmx_0p85>;
-		vddrfacmn-supply = <&vreg_pmu_rfa_cmn>;
-		vddrfa0p8-supply = <&vreg_pmu_rfa_0p8>;
-		vddrfa1p2-supply = <&vreg_pmu_rfa_1p2>;
-		vddrfa1p8-supply = <&vreg_pmu_rfa_1p8>;
-		vddpcie0p9-supply = <&vreg_pmu_pcie_0p9>;
-		vddpcie1p8-supply = <&vreg_pmu_pcie_1p8>;
+	port {
+		pcie4_port0_ep: endpoint {
+			remote-endpoint = <&m2_e_pcie_ep>;
+		};
 	};
 };
 
 &pcie5 {
 	pinctrl-0 = <&pcie5_default>;
 	pinctrl-names = "default";
 
 	status = "okay";
@@ -1088,27 +1049,20 @@ wwan_reg_en: wwan-reg-en-state {
 		drive-strength = <2>;
 		bias-disable;
 	};
 };
 
 &uart14 {
 	status = "okay";
 
-	bluetooth {
-		compatible = "qcom,wcn7850-bt";
-		max-speed = <3200000>;
-
-		vddaon-supply = <&vreg_pmu_aon_0p59>;
-		vddwlcx-supply = <&vreg_pmu_wlcx_0p8>;
-		vddwlmx-supply = <&vreg_pmu_wlmx_0p85>;
-		vddrfacmn-supply = <&vreg_pmu_rfa_cmn>;
-		vddrfa0p8-supply = <&vreg_pmu_rfa_0p8>;
-		vddrfa1p2-supply = <&vreg_pmu_rfa_1p2>;
-		vddrfa1p8-supply = <&vreg_pmu_rfa_1p8>;
+	port {
+		uart14_ep: endpoint {
+			remote-endpoint = <&m2_e_uart_ep>;
+		};
 	};
 };
 
 &usb_0 {
 	status = "okay";
 };
 
 &usb_0_dwc3_hs {

---
base-commit: c886b17159c11c599eeac9b2cb20c5e752c753bc
change-id: 20261208-gly_cnss_dt-3f0cb4ab771b

Best regards,
--  
Zijun Hu <zijun.hu@oss.qualcomm.com>

