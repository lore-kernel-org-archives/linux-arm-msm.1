Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201782;
	b=mZwFgZ+zkdQHrpU5Jm5PIhNK865oXBkygDpTDK7EpMfK6+sFAn7hEF/wH0E/rKEYPMQF
	 MG4870eEBUq4bvStwxB79RJb1lVMcsNF11DCYwaiCEWT2tptUrwUekUfbDOBq4O8mrVIj
	 P2EP5ZLhNPWdPfKQYu+60YWT7erU1JIlBKLjRvvRg1KDsCt6QEcSxmw8ap415c+HcDyGO
	 NtZ1stGLpvTr1P3ljxZtKqtePEQjwNc3smMLcwvEDEAKAJwv1ajg0fXQbjLxmt75eMqlI
	 qDpO4flgzD8YViLMn8wVWPrnBe1VagrFmkVjJR2+lWN4bmweOd+sVvpNcfkSYLV7iPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201782;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=R/+QSnDlC5V4a7hVOcUxSUteoc/wgDwflgQszGI+SDE=;
	b=spOx/Gh5S3g2RvfUVKRuAD1z8V3TZolbGU1b43y2zWsZGnJHn7d0N3o+g1EGk4dEELnY
	 sUQzXC8Ttqt4kjymGfehFb0rlce+fHvQkGxdtB4RYE0yYog7TpSCkhGW8fBGxWUqJHvay
	 F1ga0sAdFLLVnjM6f3rK9fGJCkncRyJseMN78Auu7MM21wcqal4Mek8Kbris2U9vaUmV5
	 DE2Y0S1rnvMguhiKX9XFAwtK/ovXnRwPi+UCZXWShRuvMGnfPEhzJt1A3Csw4P9cNkmeV
	 PLpa9blvjcE/qNNGbfJOZJc4+Wtrx2bOTFtLbngGo7mMPuLnooUjXeQIDl/Ik+pGX3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fbUgvysR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RxXQzyIC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E6CC606A339
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 08:56:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E6CC606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fbUgvysR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RxXQzyIC
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p9wr018889
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 08:56:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=R/+QSnDlC5V4a7hVOcUxSU
	teoc/wgDwflgQszGI+SDE=; b=fbUgvysR636WfAOjnlMHT0V9v1/rt7RLiUBtwz
	/xK68ssFyCI3utuupjVLbT0XOl0p5rAsuz2/1JgLjX7Qji1/Xtp9oK30N1s4oB1s
	zZJZZnYFARoGdp9xhH+Tf0jUH9Cz61tqJTEIP129tESsmBFs/bC0abtGSD69/KNO
	54LaLpLwIyLe9wnJlGhBZBzRaaGYiwi7RzwmsZ8218xFJFZG3Vj4tm+EYuvSqQcC
	Uf87zqGRHl6HhO+A0TlhvE1BTLoNE7V6R7rEbDvjIRvY237W83EZYw5miJyaivJJ
	x3nyJzQftCSLbTFbmgWrOHPl+eIrAbG1fSscw40g0ZOQWXxg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k0amvv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 08:56:19 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-341eff9e381so18945747eec.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 00:56:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796201778; x=1796806578; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=R/+QSnDlC5V4a7hVOcUxSUteoc/wgDwflgQszGI+SDE=;
        b=RxXQzyICUJMf9ItPdt/S8foAzbBvP1BnHnTuzHHmdEBKIvcL4sC5mreLa8oOW7qjXT
         0X47g8qZB3XW2bss/m91XrwBvuQ9vX8WXMAAOeM1KYWUNRiaGjOZpxILG6eFJehcuEmC
         3hlXqw26EBDISRWewrzti54C4W2UjeI32GivklU2W+YoVpVRTKJ4V6y4xwLaNhzNiN/Y
         dp6Gqa8ljBGo5QL5YRFQ/CeWzmhLyvzQ1xAM7qSxZuz/DRVdI0EMDks0xNvGIEMJAUvb
         6pQhUupDY9m5hB7C7/q1pdX6qz2GN7gbWv7DsvFv306cBL9I3cEd+numMceWhhrtUiDp
         qA6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796201778; x=1796806578;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=R/+QSnDlC5V4a7hVOcUxSUteoc/wgDwflgQszGI+SDE=;
        b=mTRQG+MQ7fx/5032FOhOlV75kIFw4O0kPhrUQk0CxogoLoOn6KrNI9J5QW7UzznLoV
         X/aS7S5xT2VKXSUwvPf6dSgjw+8lkWPr/LUlLwflAAjIzXdKxENm5HWojxEdGowXKyMi
         l8QbKf8jx/KaYW8SsjPVV6ME6PQ/MXOAXU5Ramaj6KyQeP1Kbtx/Rf9ITd68EYHaNipw
         I8NxKB59lIntDU7nML9LLRhByF+z4Z8TxtsxdOQhB3TlxPZIE4Ayqype83TF7pG92F8X
         3iCfolL1UPDi6Y2HQjGdFyTX0djXJqP07j8CBbDia8SAA7L/TOqLZbGvJ5eh6IcJzbI2
         TunA==
X-Gm-Message-State: APuU4Z8Sy3f0t8vRRbq6NZJ4o9IzNH+AHxQ/PhlmQpAVJClXs2hQQQTB
	FH8ofAuIeEIs3pttCT9Q0e620ADBMAzhPOeEJ+tRoA2ZmMkCDNMlh7s2J5AGyPx/PR8w5i733UK
	TBaGXPaktx6RIO9acWFtfrt3I8GxcEwbNccgFO3jL1Q+NE+1eHdOzIhMubC9LzY4+ORi93Gbhhc
	jc
X-Gm-Gg: AZFdTZeaOc8caQhi3liuYq2JPnHviTk9QiOT21F123FjRKP4Ck5Ydq5HnDzJ0LmbCZO
	IuKbV9S0zMBzQ6W+zhBKqOBMPjJXmLnPG3mQMVeCL+83xXsTskf+aIWgEMRgekTbbL0dugGHBKg
	7uUwlpPILtUzfYnWj298bfR7noDux1UxXKyW5NS0V68TIT09DtPLVPRn9W4+HQl6eeB/jQ+iDhv
	3CC7AO2xjP3EfyNmctUqihAG5NQeD3WzC5m5i+rjToZd0qeJvUx9Q+B64fzSEZyB30Bp7R7Aa0Z
	O4bJQL9RzFo+S4uyi3T55ZdPG8Y3QE3FCULapI0V+x/NME6Mc1i3rpzkNWNRDfXAaSNF8yvi4sx
	fzUUbfGvu3wn/dkuvZKdPRF75fn0K0bzLbUtYWX+8UlYy0Li0RnEHR+CHIQ6AEGklm7Av7MtqXC
	OkgH9vs2qQctWiudxD/BM=
X-Received: by 2002:a05:7300:d941:b0:385:4b9:18e9 with SMTP id 5a478bee46e88-3856f94f874mr41815896eec.18.1796201777938;
        Wed, 02 Dec 2026 00:56:17 -0800 (PST)
X-Received: by 2002:a05:7300:d941:b0:385:4b9:18e9 with SMTP id 5a478bee46e88-3856f94f874mr41815883eec.18.1796201777301;
        Wed, 02 Dec 2026 00:56:17 -0800 (PST)
Received: from hu-qianyu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38730405b61sm4605919eec.24.2026.12.02.00.56.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:56:16 -0800 (PST)
From: Qiang Yu <qiang.yu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 00:56:07 -0800
Subject: [PATCH v3] arm64: dts: qcom: glymur-qcb: Add PCIe3a support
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
Message-Id: <20261202-glymur_qcb_pcie3a_1202-v3-1-df47f4fee7d2@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIACbdD2sC/yXMQQqDMBCF4avIrBswE3HhVUoJyTjqiLU20VIR7
 27U5ffg/RtEDsIRqmyDwD+J8hkTzCMD6tzYspI6GTDHUmOuVTus7yXYL3k7kbBxNs2oiGsssCi
 1Nw7SeQrcyP8KP1+34+J7pvmswb4fBjN+JHoAAAA=
X-Change-ID: 20261201-glymur_qcb_pcie3a_1202-ced242461b3a
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Qiang Yu <qiang.yu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796201776; l=4259;
 i=qiang.yu@oss.qualcomm.com; s=20250513; h=from:subject:message-id;
 bh=s1AWVyIN9Qc66ErgcgiorqjBA+8PWrpM4AhY0vID3ug=;
 b=06jWotY+WvXwiomJ6h/3peJIODfVwM0u/JuTH+wy/lAkymeGzwpMbDyo7esXdivcnxGt3IA2q
 5nc1RzqDzh5D6UN+Ux7he+amsCL/iLgi0BOjhMCtG4j3DPlv0jzO0jR
X-Developer-Key: i=qiang.yu@oss.qualcomm.com; a=ed25519;
 pk=Rr94t+fykoieF1ngg/bXxEfr5KoQxeXPtYxM8fBQTAI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNSBTYWx0ZWRfXw+SwNcvAn2Uu
 geygXQ0cmM+gS4X1P5Sei3GDsqTsVvxXzWuS5UK5xjX8sBzbSpDWh0NztYjEJ6AI2CJzmHhIqDO
 SUnGxqOEkkg7+driuZ4+V287CKMeaMwscHlc45V6qzz+4YOGAf3E35SpKEnmHzUmE+2gMFboZoF
 ADdoy8aYSBK/yJJl5bJ3B7xDq2PR2qgTeYiTTS/RhoM/xmWEleG2+vLshYb64SQ9P4OTh73/cYh
 ZwupKTdoSyB8G5bZHnGvE4UvaIZHcHUpLvgwTEE1kwGdNTsLDFN8FD501dUjW7ExaIBsjoZesiI
 iRTqA+HUKdfo70Glt9ViLir+6DLZZO2eaQVQ4X9KmHxI3NC3wOqkBV2KyY+hvMOtVHs3Ym6tr9/
 Zh7+I18s0OjR7o+BGJTMCp+v9VTVzFYcXsdtW+oVfychRE7+FZQG55lp8dSI57AROTRk4mpGqwr
 tPdNRAE+BAMvPsxaZPA==
X-Proofpoint-GUID: SSDkENkAvC4R4r07reApH1tsqs8YoCz_
X-Proofpoint-ORIG-GUID: SSDkENkAvC4R4r07reApH1tsqs8YoCz_
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b0fdd33 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=D8DCdwBsA8ZJtYRxZYgA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNSBTYWx0ZWRfX2FG8JVmvaogV
 sYDyEoEAz6jnbnj/+Kp2q6YcdB9PDgpoNbb0DYJqGX93NQ2EzG1MGNjdUGaQqBt54oi0JjAt2jJ
 RBnZ0cZShowBgufFLdZZ3RpOH8kbTOg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020035

Add support for the PCIe3a x8 slot on the Glymur QCB board, wiring up its
regulators, pinctrl states, and PHY/port power supplies.

Signed-off-by: Qiang Yu <qiang.yu@oss.qualcomm.com>
---
Changes in v3:
- Rebase on latest linux-next master branch
- Link to v2: https://lore.kernel.org/all/20261110-glymur_qcb_pcie3a_1110-v2-1-5f00e79613c4@oss.qualcomm.com/

Changes in v2:
- Rebase on patch series [PATCH 0/4] arm64: dts: qcom: Add support for Mahua QCB
- Drop output-enable and output-high from pcie_x8_12v, pm_aux_3p3_en and pm_main_3p3_en.
- Link to v1: https://lore.kernel.org/all/20261105-pcie3a_x8_1105-v1-1-d09aa0601186@oss.qualcomm.com/
---
 arch/arm64/boot/dts/qcom/glymur-qcb.dts  | 45 +++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/glymur-qcb.dtsi | 63 ++++++++++++++++++++++++++++++++
 2 files changed, 108 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur-qcb.dts b/arch/arm64/boot/dts/qcom/glymur-qcb.dts
index 3242f8ffbba5..42ef34c2bbbf 100644
--- a/arch/arm64/boot/dts/qcom/glymur-qcb.dts
+++ b/arch/arm64/boot/dts/qcom/glymur-qcb.dts
@@ -13,6 +13,51 @@ / {
 	compatible = "qcom,glymur-qcb", "qcom,glymur";
 };
 
+&pcie3a {
+	pinctrl-0 = <&pcie3a_default>;
+	pinctrl-names = "default";
+
+	status = "okay";
+};
+
+&pcie3_phy {
+	status = "okay";
+};
+
+&pcie3a_port0 {
+	vpcie12v-supply = <&vreg_pcie_12v>;
+	vpcie3v3-supply = <&vreg_pcie_3v3>;
+	vpcie3v3aux-supply = <&vreg_pcie_3v3_aux>;
+
+	reset-gpios = <&tlmm 143 GPIO_ACTIVE_LOW>;
+	wake-gpios = <&tlmm 145 GPIO_ACTIVE_LOW>;
+};
+
+&tlmm {
+	pcie3a_default: pcie3a-default-state {
+		clkreq-n-pins {
+			pins = "gpio144";
+			function = "pcie3a_clk";
+			drive-strength = <2>;
+			bias-pull-up;
+		};
+
+		perst-n-pins {
+			pins = "gpio143";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-disable;
+		};
+
+		wake-n-pins {
+			pins = "gpio145";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-pull-up;
+		};
+	};
+};
+
 &ufs_mem_hc {
 	reset-gpios = <&tlmm 250 GPIO_ACTIVE_LOW>;
 
diff --git a/arch/arm64/boot/dts/qcom/glymur-qcb.dtsi b/arch/arm64/boot/dts/qcom/glymur-qcb.dtsi
index 7173ab5bbeba..af9530bf374c 100644
--- a/arch/arm64/boot/dts/qcom/glymur-qcb.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur-qcb.dtsi
@@ -64,6 +64,48 @@ vreg_nvme: regulator-nvme {
 		regulator-boot-on;
 	};
 
+	vreg_pcie_12v: regulator-pcie-12v {
+		compatible = "regulator-fixed";
+
+		regulator-name = "VREG_PCIE_12V";
+		regulator-min-microvolt = <12000000>;
+		regulator-max-microvolt = <12000000>;
+
+		gpio = <&tlmm 26 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+
+		pinctrl-0 = <&pcie_x8_12v>;
+		pinctrl-names = "default";
+	};
+
+	vreg_pcie_3v3: regulator-pcie-3v3 {
+		compatible = "regulator-fixed";
+
+		regulator-name = "VREG_PCIE_3P3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+
+		gpio = <&tlmm 135 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+
+		pinctrl-0 = <&pm_main_3p3_en>;
+		pinctrl-names = "default";
+	};
+
+	vreg_pcie_3v3_aux: regulator-pcie-3v3-aux {
+		compatible = "regulator-fixed";
+
+		regulator-name = "VREG_PCIE_3P3_AUX";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+
+		gpio = <&tlmm 136 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+
+		pinctrl-0 = <&pm_aux_3p3_en>;
+		pinctrl-names = "default";
+	};
+
 	vreg_wcn_0p95: regulator-wcn-0p95 {
 		compatible = "regulator-fixed";
 
@@ -434,6 +476,27 @@ wake-n-pins {
 		};
 	};
 
+	pcie_x8_12v: pcie-12v-default-state {
+		pins = "gpio26";
+		function = "gpio";
+		drive-strength = <16>;
+		bias-disable;
+	};
+
+	pm_aux_3p3_en: pcie-aux-3p3-default-state {
+		pins = "gpio136";
+		function = "gpio";
+		drive-strength = <16>;
+		bias-disable;
+	};
+
+	pm_main_3p3_en: pcie-main-3p3-default-state {
+		pins = "gpio135";
+		function = "gpio";
+		drive-strength = <16>;
+		bias-disable;
+	};
+
 	wcn_wlan_bt_en: wcn-wlan-bt-en-state {
 		pins = "gpio116", "gpio117";
 		function = "gpio";

---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20261201-glymur_qcb_pcie3a_1202-ced242461b3a

Best regards,
--  
Qiang Yu <qiang.yu@oss.qualcomm.com>

