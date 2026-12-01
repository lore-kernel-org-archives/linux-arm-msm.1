Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108829;
	b=cVLrQYB6R3rCBJeLW7fCyTzP8xRUoOzAZReROLkSAYdq93gUTLgivzHYiJiPmy9fr/u1
	 ANabgjf5bZg9qTKA9EtF6c0D3yfoRhcTE+6MtYW1CU7pCLwl43GEsHN50inU48vuftdVS
	 JTDf9kuQaNnKx+r8+bq21SQTjpRMIbrXfENTpfUY3Z7bU1gDIqliL2Lp3cqnhhQr9NAnZ
	 6qc1q6yNFwxber828/LSQN6LJOKHymNvrOPHtsqBuEbFE6rOwB7dgnQHWIQMt7MLmOQCm
	 dBvaTvklpIC/QqYHepHTUCz3KXA3z+ojpByUmAtXFEYZsI0qwwcw7Qgt8ifmSg5cPgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108829;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=s7gJpzxUSUZBez/2sCVD1S7g7Y8/GvaMpZxMfwohJGQ=;
	b=g7pMqcb13GysIy6yKCk3Z+VWnV39DUfBzdbcuKREYVY0uQPFolPON60GQIOuvl4Zekxk
	 eCPxWNIA1FPsPBYITc3vGkumC7vgfGxEhq7Jer2qybG4YBDoxcSuRZ9gesIZC6l5ETDMe
	 Jrb8tU1RMRDV9OaRezZ7m5fnCYNkJSmtqGsAHE40oMIedUsfJTEVBmdEl1EFmApB5V4eN
	 G2XOGqgCk7Ygivzlz7gCPHL/gBFQVKPWETjVbzSQwtZ2KjRjFXFUwl3zIaedmCPXJgCJs
	 bVrO8ZCwX2K46yeaLzAbFWnmQuCrTYVRyGMGyBGaq93yJ3lgNidBXPhcU6WPT7PwDkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NiiTHn1n;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RlAn8iCs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F9D8606A336
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 07:07:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F9D8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NiiTHn1n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RlAn8iCs
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12Kx182580279
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 07:07:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=s7gJpzxUSUZBez/2sCVD1S
	7g7Y8/GvaMpZxMfwohJGQ=; b=NiiTHn1nvgjj+ijhN56K3vSf+GRLreFSOvAeML
	cvm0rk0i3UNew1al3ehP08XzzwIF/8FHJlimdxxzfUFVicS4eoU9/wEqiAtApUGY
	hylANlTz+xcx1XA1AZZ2+tY/+yG+9gHLPdah68EujBmhxy+r2VTjf6tIUKSUH71B
	Z5Lo1Ry0z12KtRTymu5nku1+JlWXfNjjdG+neKrRoUYXgOt/OLJN10d+RyP4Nsyc
	59DBVXcFT6jsYFyFMv3hH3DBKR7lyqZc7joKYtrrUPz+Evu4bbuH13TFCpjiRgeK
	0ky12QBxoWiia1Cjr0sz5+Rmv+0U5newNAhyEOI2eLNeyNNQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cd3k3w8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:07:07 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f04580de55so66054925ad.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 23:07:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796108826; x=1796713626; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=s7gJpzxUSUZBez/2sCVD1S7g7Y8/GvaMpZxMfwohJGQ=;
        b=RlAn8iCsOnrU+phTYRU+/r/rlw/5dr/oAufQDTZiTahZI/NSvFK7Xliy+S5H0w23/P
         ijSWY42AL3a76UTY5vFU3ORw3lM2a0/btl+gW2B+uyRPFD3O9s/A6hbI0QUYTmQmV2Ql
         Q9gEKEmUL1i5igEZltGUVe6nNv4O+/lGKZzYIOiohHxXE98ULYnUHVGA7lZJCimD8/9n
         cQuD7OlItQl3ZtIezcrtsYjdrAH6EydfkpDGjj+VjYeTto5Uv4S2b4TdGSWXcrnWqW22
         UH6z8kwh/BMxaESLB3Au0cKu4Lj+7JBPQOTfNhPe7v2RcyVuHbnqd/hIXFMPwty9OJl0
         cpwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796108826; x=1796713626;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=s7gJpzxUSUZBez/2sCVD1S7g7Y8/GvaMpZxMfwohJGQ=;
        b=K3U0XJx8Ar9SZb1agfnl45uFekLfa7un9NmQ5Y25asI4V4VH/tbcwpYdLtoDkgg9XI
         l/3Spp0HOM2yrKEn6RxlBMaQDZzlSN2RZ2YOl6pRUrtJXBSBmpVfFYkDVDJTOTUmKZkI
         ifydEZHasnpPK9STBAv+REERaQZvoygqsDWzW5DF0qdrxKWFp/I+WUfoS+8KF7JEsG6z
         gq+ZfuePWxmDQLhmMn08r8GWp6rkDTGYYALXyncx3ts/nLW/EfFOH8lhXqPHiRBrR7iw
         /w9RLaqwptyGQCbjbUSv0gYDB4PQQ8T/rSNpe3ewbSvhYJH5J7U8YxNvv2UIbQDzRs/e
         LhOw==
X-Forwarded-Encrypted: i=1; AL+hErEPtAyv1oY3F3ydBMyDlpO1lMkOWMr8YpjHjPoItN8IyVzG5xOz9iRkFwGYKI7xXWteMiXSKWRcOlWFami5@vger.kernel.org
X-Gm-Message-State: APuU4Z/GdyQeaYvixlIy7iwPvw9gVTmv4+HrL4U/tBTPP06T5O9pSxbb
	w1mg3aOdO6yuVGdO0iY68Co2aL84ZNQUppStzrnrK1ZfyREZ9HRCjJjK3Gn5YBQimxxhrE6M9t/
	edEYB4M956vI60GT5HXKRjWnjpT/bFOnc9bUpaH5Uf5l47DzKv2rEFYCsDpaXPwLHIrkn
X-Gm-Gg: AZFdTZcM8ZTe9cdVjjX8tPqLfgUuPrETfoRyS0/52on6Mpj+hJF81CIBmtAOZz5COnO
	lByiL/4P30l7ZX4Pph2S32LGUyCiLzs1m2G3Tc4rl1Sk0uQUYtDWn6OgIH4h5jnvmVXkqttQuk0
	yA2z5CGiNapfl+rYyf71MRdGIf+QvdbB/49VJZT28mRjjEMv/2qACUNbThuBdqFwKm/GRzPA8N4
	LN13poKzuoZ/gvmCGXFbLAUzZUCO3oUcckBZut4IuDpYPt5sah0DREbhhqC+Ae0k5nFh2QGqCmD
	U0TuYRgv5WnZ5xQAJwVVlXxJRT+YmDU0h9+Oc9512NMi14KW1boyz6p6bLGcDcpKhiFUtFCB49f
	CjU27QGeOgTAbbc4PlaZd1AujAxcgn0yHcX1OFhIO1HEO2hxbdrBfdLMQHVpQYoG4yBdS+qZxlE
	/J3wKY6LYR5w==
X-Received: by 2002:a17:903:11d1:b0:2f1:3a0d:b4b with SMTP id d9443c01a7336-2f13a0d0d59mr85844565ad.24.1796108826326;
        Mon, 30 Nov 2026 23:07:06 -0800 (PST)
X-Received: by 2002:a17:903:11d1:b0:2f1:3a0d:b4b with SMTP id d9443c01a7336-2f13a0d0d59mr85844235ad.24.1796108825829;
        Mon, 30 Nov 2026 23:07:05 -0800 (PST)
Received: from hu-vdadhani-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f191464sm182590705ad.1.2026.11.30.23.07.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:07:05 -0800 (PST)
From: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 12:36:55 +0530
Subject: [PATCH] arm64: dts: qcom: eliza: Add QUP1 I2C6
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
Message-Id: <20261201-eliza-i2c6-support-v1-1-ea40dedc3e65@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAA5yDmsC/yXMQQqDMBBA0avIrB0wqSToVcRFGqc6IhoyWori3
 Y12+Rb/HyAUmQTq7IBIXxZe5gSVZ+AHN/eE3CWDLrRRulBIE+8OWXuDsoWwxBU76ypbWnp5YyG
 FIdKHf8+0af+W7T2SX+8TnOcFMf1zuXYAAAA=
X-Change-ID: 20261201-eliza-i2c6-support-d7a9747e3c67
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: mukesh.savaliya@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796108822; l=2402;
 i=viken.dadhaniya@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=58GPdiCoeZk0+AfHdRrlMdGXmnkx+XpeBCXL1FP49M4=;
 b=pQLw7qNaFTl80EK8+VDPWvAkgCBvcqe2p213KSTsZJE0r4bR/9lnaFjzDladZT9f45+iavG6Q
 cDZlv360Se7C2SmEQRMAE4TmGNFVSGQ5JfUv5I3zPaPnlMXUWpYClmu
X-Developer-Key: i=viken.dadhaniya@oss.qualcomm.com; a=ed25519;
 pk=C39f+LOIGhh/02LQpT46TsUSXRvBn9qXC8Xb26KJ44Y=
X-Proofpoint-ORIG-GUID: 38BC8DbEhh3lhXb6l_s8DfeYcGZbVVRR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyOCBTYWx0ZWRfX9BzjAZ0D+Z3L
 ux5hvRCpr0e7XdDcFWEvzk/1ioksOEiq5C8UtFj9gkbjvzlzdzTO1g2pmSkc2wXgoS8o3VTUF89
 igOV2Wfm7dwkaPI34tRu2KOFYWs8ojjNSa7iGZWuOV+S1vm7FQ3SFxXP9qCk5ooBusGs7BiP+hV
 97ZA0M32yS51ul0pEE6kxGffs+O11/kVy8XtCALdpo9QXqQuCgwpESrFB8nVW5pzuTRYkN1lb0e
 VkIiOn/8+IX0ZZ5nSBiS5woG7RS1whwhwSnDswy29neW138s/DuH3wWTHLFsgM68oAp+IgVV6mG
 Ak7pEoVz3xUca7GM0FPVJcRyfxvu247z96gcfNYMbJx4Yj2WxHf6Btz69Qq+MenQlneh4v2kqN4
 TOSMVoSW3NgXOd+a05u1ctA4OnZeCymXFlMJ/rHd/oogDoRxsrAoLPucdWHeCdkZ40JKvge4sCG
 WhzoqnDsLGqhNThJa3A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyOCBTYWx0ZWRfX2wBzygBLiffn
 QWnQoIX0jtEbLc5Hpw18GPjO+GvgCdGAw142w+aAft5cJ6JSdX4vsjENztr17bLdjUtkjonyqS4
 PTwWU8t+tJAJR7WzxxVegcVBmKAppYY=
X-Proofpoint-GUID: 38BC8DbEhh3lhXb6l_s8DfeYcGZbVVRR
X-Authority-Analysis: v=2.4 cv=HIhWhYtv c=1 sm=1 tr=0 ts=6b0e721b cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=5ed8wnz-qkJGaEdhAHQA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010028

Add the QUP1 serial engine 6 I2C controller and its pin configuration.

Signed-off-by: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza.dtsi | 47 +++++++++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
index 4a125ef386c0..cdd91a74c4a2 100644
--- a/arch/arm64/boot/dts/qcom/eliza.dtsi
+++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
@@ -1633,6 +1633,39 @@ &clk_virt SLAVE_QUP_CORE_1 QCOM_ICC_TAG_ALWAYS>,
 				status = "disabled";
 			};
 
+			i2c6: i2c@a98000 {
+				compatible = "qcom,geni-i2c";
+				reg = <0x0 0x00a98000 0x0 0x4000>;
+
+				interrupts = <GIC_SPI 363 IRQ_TYPE_LEVEL_HIGH>;
+
+				clocks = <&gcc GCC_QUPV3_WRAP1_S6_CLK>;
+				clock-names = "se";
+
+				interconnects = <&clk_virt MASTER_QUP_CORE_1 QCOM_ICC_TAG_ALWAYS
+						 &clk_virt SLAVE_QUP_CORE_1 QCOM_ICC_TAG_ALWAYS>,
+						<&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ACTIVE_ONLY
+						 &config_noc SLAVE_QUP_1 QCOM_ICC_TAG_ACTIVE_ONLY>,
+						<&aggre1_noc MASTER_QUP_1 QCOM_ICC_TAG_ALWAYS
+						 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+				interconnect-names = "qup-core",
+						     "qup-config",
+						     "qup-memory";
+
+				dmas = <&gpi_dma1 0 6 QCOM_GPI_I2C>,
+				       <&gpi_dma1 1 6 QCOM_GPI_I2C>;
+				dma-names = "tx",
+					    "rx";
+
+				pinctrl-0 = <&qup_i2c6_data>, <&qup_i2c6_clk>;
+				pinctrl-names = "default";
+
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				status = "disabled";
+			};
+
 			uart6: serial@a98000 {
 				compatible = "qcom,geni-uart";
 				reg = <0x0 0x00a98000 0x0 0x4000>;
@@ -3835,6 +3868,20 @@ qup_uart5_cts_rts: qup-uart5-cts-rts-state {
 				bias-pull-down;
 			};
 
+			qup_i2c6_data: qup-i2c6-data-state {
+				pins = "gpio40";
+				function = "qup1_se6";
+				drive-strength = <2>;
+				bias-pull-up;
+			};
+
+			qup_i2c6_clk: qup-i2c6-clk-state {
+				pins = "gpio42";
+				function = "qup1_se6_l1_mira";
+				drive-strength = <2>;
+				bias-pull-up;
+			};
+
 			qup_uart6_default: qup-uart6-default-state {
 				/* TX, RX */
 				pins = "gpio42", "gpio40";

---
base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
change-id: 20261201-eliza-i2c6-support-d7a9747e3c67

Best regards,
--  
Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>

