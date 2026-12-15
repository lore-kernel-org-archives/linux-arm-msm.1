Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315844;
	b=Of77X7bW7faJ3v/Sk4S0o4vRR2J6LfwQbCIjdzzNjytobx9bOicb1++so/DYBPFHljRH
	 wtQebz+9bwzHbRv1pND5KmpAnEQFQrKkazYEQaiBnErB8q+wfqGV1z2ClPEEuV/RZa3Z/
	 NHWQQZD4TPwTgVwoK6YoT5EvmmBU8EC5c4PY2028pTUli/44HZqO2lawfCJylopgydeYt
	 HXlMkkNCnCPLnq+nXD+/Ou+TWeoAqM5Rmzk3YrSFd0i6uqq7UCUT7ANNlkCEz4cwlP2pG
	 c3pjmCHKUINoTLMZlx3TUcVyx7GeSdem9AqBM8TjJakfaYNr6B2ZXHX6Jju4XYhIuRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315844;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=W9haql/jKRBzS4yr0nP8glOsbNgUcggbfQZ+CT+L7vA=;
	b=PO0rnTIy60XCTLipVjoFBg82RMX9cV6+NsJw+qo378lfgLrgS0AvyQRyln9+DvuQyKJg
	 RBwfoXSOUPwvKJrhBBRHDV069yZpmKa5ob3CoUtgm80KxAmIJ2cVAsLz3ta9eYhhHrvi0
	 UKFJxdvi6OWzWFVjW86ocD97zFdR7KlRX9S0yVTTlhiGML3Z8iyt+Emy4dLUNcAKGyqnl
	 TNW9sVNhKxIGL3UkiULXTHpv1MzUxCFz78wQhqL41FZl5g5254Xgk4XQ+qDYmuzAz3ezS
	 g2XNxAQbb0RxgqfUxQ1vfJlD0CS7Q8iFWSTtSMoVPc4IWA2MR4I8S+AJ09XvOG+ABDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YgElxqkb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WpYtUkfY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0D9A606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 06:24:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0D9A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YgElxqkb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WpYtUkfY
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GTU73215821
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 06:24:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	W9haql/jKRBzS4yr0nP8glOsbNgUcggbfQZ+CT+L7vA=; b=YgElxqkbSrtN/1cG
	RyrvDCvQGTtp7ZcDZCW3zoWew0x5R4lsrQ4UZhrmaDSVGdvmoc0ky6jaW1G92cmu
	ARXAZajePaLBgddJxjCshZOSA9Rc5+dWxphrwJm2eE9wP36FPZv3vZaZN927CoOP
	mm0s4In0CV422qHdXSshSlmZLlOPmjpVtGkysCUSI10ppKmy07aFh1ElsuJhUX7l
	YPzJ1NbNSSwEH4xBw2WzYIRcizseb8H6wpbS1NHCieEHYFSXxRrOvjTRzJjyOT3G
	LzuIDwsLwm5oNCqu3BTKVI6J8zVBR6K8Ya59N95DOw6bv+A9K5TUit7Z61hC36r1
	mqY2zg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gsp5a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 06:24:03 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e0d2faaaccso393040b3a.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 22:24:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797315843; x=1797920643; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W9haql/jKRBzS4yr0nP8glOsbNgUcggbfQZ+CT+L7vA=;
        b=WpYtUkfYz3sRwdxpp+hVPo/j+2XjxQOs2b2kCfEygvHx/p6hlkUEql4FhOcpE11neB
         +cBjyPgpJd3QET912nV91Rp9/XhCg1gjj7EpvWF4isQSo5iJsNOF8QMmM4c78v35wDyx
         uGnQL7KBOdFk3Y3lvXdL1cG51BfHKDKoBUe6YFMpdUATZNc38ig+e+jtkuc/qyzLTrK+
         9EFKuqnYO7Wr00EHMMJ3ZXRIRFD33i8+z1xPQZ168Yh0H6fz5C5l0EOU/BKDLcJ+Q259
         XUdhIAoz1sjGtWb9PRVk8yoKrgw3+nPsRf5kwT3rIqEC3iTKqNYgM/p4zcux9dLzB3oP
         vGgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797315843; x=1797920643;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W9haql/jKRBzS4yr0nP8glOsbNgUcggbfQZ+CT+L7vA=;
        b=A/paPTJkM+PLzm2JMVyO5U9FoV+EvDUKRnlHowThTBjcJuwF0YFin+XhHSgacHfKnb
         I5Fl/haOD5Bg7JZsmkhNkep+3b6RAVkqER52fsJ8vdvLXoW2mg+DkO62G7NuutWdMpNe
         yhsYnx8yw8AF/uGmL5sxFCsMRwccAcalVqTIdsMW4DshJpBZwKvOOlxCztxDLMfVkQXu
         6XkyiOzxAMMS/DWd0R+MpFliZef/Eldr2drRJAod/EwMqua/34a2nRZf8jKL3X9oXlvu
         KcKhpjTFJDbmcBrgxSlxKKHMKZfNiypAScEVR7+pYn6e/45g9Rnh9I2fiiEU1aNSBZ1j
         LIQQ==
X-Gm-Message-State: APuU4Z8ZZ2yjvCpMTocLiZIrDkxPPmqQSRutPq+ZBXfZL53krqBRD3kW
	aboQWBfx1/BVEGFpk+EfsjX9S1aYOtZAjyq6+WoAzUOOm5zTJSgSP95GaZjBFtKiW8TsEMi+fgH
	tZF4qR+h2a58WQ6EifACQnTh2MWSy1zkZZn/k81jPLvrd6kezZJa+VWiL3//WoLrcfAgf
X-Gm-Gg: AZFdTZcxfUwbXHu0IJuWlQtWtHAOZxMXbFwO0VzDSY73HNrYMpbwRAhBELnNTTDOm8r
	KmBUoHBlRyWvIH7WRIoqXaW5BdwWUvUov34v1xepTPxriLOGElLWdbZurcoymGRQ6lJ5OWuTzdm
	G8yPaYnt6lSdxCTixqgDR9x58CfRd1xlH0ZR6bMnxR+KD5yaX/mPVn8eFKp1jRjq9uwa97tCcVM
	yKg75JhCJZ2JpDa1oW+X+Sdb28/FXwcNwC5GHX05wjeOeGFvlkN9/UsZXUwENm+Mf/v19U5Cf8/
	NyKu71CBBXkSA9QGhUdXk1fEv+MVYu4UkJ2exTrWN9z3V0LZMPnTgJVN+MTbAG1dIbF63gixRug
	tpDREw0mmWh6qveFnig2cXwfu1gxlIclJXsJ+0W5fvmp3Dyu0P9zclmkleZ92ysNqMJP6oTvxrO
	t33tc=
X-Received: by 2002:a17:902:fda3:b0:2f3:f013:628f with SMTP id d9443c01a7336-2f4a91f1339mr69833465ad.6.1797315842462;
        Mon, 14 Dec 2026 22:24:02 -0800 (PST)
X-Received: by 2002:a17:902:fda3:b0:2f3:f013:628f with SMTP id d9443c01a7336-2f4a91f1339mr69833045ad.6.1797315841545;
        Mon, 14 Dec 2026 22:24:01 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a29f49sm7765865ad.18.2026.12.14.22.23.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 22:24:01 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:53:37 +0530
Subject: [PATCH v5 1/3] arm64: dts: qcom: talos: add ethernet controller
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
Message-Id: <20261215-qcs615_eth-v5-1-9866182bb24d@oss.qualcomm.com>
References: <20261215-qcs615_eth-v5-0-9866182bb24d@oss.qualcomm.com>
In-Reply-To: <20261215-qcs615_eth-v5-0-9866182bb24d@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Yijie Yang <yijie.yang@oss.qualcomm.com>,
        Yijie Yang <quic_yijiyang@quicinc.com>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797315830; l=3164;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=oH8qSECcjhO2rLTILnyHdOlzyl46yK0UjoKGONALIPE=;
 b=Az4S+Mav7puvss2iriqjp8w+eBKaxYtJViK5BUgpRTxqkK89xUTBWCoVbcK9u8xiLFltL57qS
 RWZPgenAzPICvRgmmespfXU6qKJxTDEP8k0wq+BiKxydb/3MNpWesWX
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyNSBTYWx0ZWRfX8bgcg1QTiXgP
 DOS/x6oKyTXII+/Ehwc5sIfzns0X50o5X2ERD5w/b4WKtvBQNCHxqBm49YB7oBFhOdrCU3koIYz
 kQXAfAkWmS/xiuy33RDMobuX6FZY+IU=
X-Proofpoint-ORIG-GUID: Cl1apzfRIN6_92emRHkzXSvuXVemEXCn
X-Proofpoint-GUID: Cl1apzfRIN6_92emRHkzXSvuXVemEXCn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyNSBTYWx0ZWRfXzQrg7wRLlccz
 XTvKw3r6AKx3rVw+T5P+WfkUeXPPxxuGWmk//ku1WgZuZdTYPnjf1YAv/QTPceyyx41YUo3etaj
 FyhY08Y8GXX8YYlAzDpYsXyxevIQ/DD+O0EqHlePBuFuTKoPqYjdqpfcgetmhZMgMFMk3px5DS4
 NFwzENguFS8gyUa7M2ta/SIJLseuFrKJNA3gOYmfIWr5DLkt4D/Px2cMIKiz077quFoMiUHbt93
 GGXI1I+IKnR69eSe3TIt6EqHapEr1Tq7RQTEydLY4xepmG6FRpRY/2m5CTe+D8aJuw7x5QFKHP8
 VMYQs2a+NPKg386g4hy7A9cLmvnaKh4rWR5tJMim7w+oPIWpx7L7Sh6h7NMV+VgVAXvNpFKVFQb
 /M4vIWYNUKQWTJR5V8UYE5jYE2byRNxXUlQtIRZduFThuXxp6wlIMTZkoOWyNf2liQQhqT33+Vb
 bKpeSOqgMa1TzOX3smQ==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b20dd03 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=ZWzSwBzrMbhtH_27vQkA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150025

From: Yijie Yang <quic_yijiyang@quicinc.com>

Add the Ethernet controller node for the Talos SoC, along with its RGMII
pin configuration.

Signed-off-by: Yijie Yang <quic_yijiyang@quicinc.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
Changes since v4:
 - Rebased onto talos.dtsi.
 - Moved over the common pinctrl and MTL queue setup to talos.dtsi.
---
 arch/arm64/boot/dts/qcom/talos.dtsi | 88 +++++++++++++++++++++++++++++++++++++
 1 file changed, 88 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/talos.dtsi b/arch/arm64/boot/dts/qcom/talos.dtsi
index 1d74e459f892..a5290b16f2b4 100644
--- a/arch/arm64/boot/dts/qcom/talos.dtsi
+++ b/arch/arm64/boot/dts/qcom/talos.dtsi
@@ -696,6 +696,64 @@ soc: soc@0 {
 		#address-cells = <2>;
 		#size-cells = <2>;
 
+		ethernet: ethernet@20000 {
+			compatible = "qcom,qcs615-ethqos", "qcom,qcs404-ethqos";
+			reg = <0x0 0x00020000 0x0 0x10000>,
+			      <0x0 0x00036000 0x0 0x100>;
+			reg-names = "stmmaceth",
+				    "rgmii";
+
+			clocks = <&gcc GCC_EMAC_AXI_CLK>,
+				 <&gcc GCC_EMAC_SLV_AHB_CLK>,
+				 <&gcc GCC_EMAC_PTP_CLK>,
+				 <&gcc GCC_EMAC_RGMII_CLK>;
+			clock-names = "stmmaceth",
+				      "pclk",
+				      "ptp_ref",
+				      "rgmii";
+
+			interrupts = <GIC_SPI 660 IRQ_TYPE_LEVEL_HIGH 0>,
+				     <GIC_SPI 661 IRQ_TYPE_LEVEL_HIGH 0>;
+			interrupt-names = "macirq",
+					  "eth_lpi";
+
+			iommus = <&apps_smmu 0x1c0 0x0>;
+			power-domains = <&gcc EMAC_GDSC>;
+			resets = <&gcc GCC_EMAC_BCR>;
+
+			rx-fifo-depth = <16384>;
+			tx-fifo-depth = <20480>;
+			snps,pbl = <32>;
+			snps,tso;
+			snps,mtl-rx-config = <&mtl_rx_setup>;
+			snps,mtl-tx-config = <&mtl_tx_setup>;
+
+			status = "disabled";
+
+			mtl_rx_setup: rx-queues-config {
+				snps,rx-queues-to-use = <1>;
+				snps,rx-sched-sp;
+
+				queue0 {
+					snps,dcb-algorithm;
+					snps,map-to-dma-channel = <0x0>;
+					snps,route-up;
+					snps,priority = <0x1>;
+				};
+			};
+
+			mtl_tx_setup: tx-queues-config {
+				snps,tx-queues-to-use = <1>;
+				snps,tx-sched-wrr;
+
+				queue0 {
+					snps,weight = <0x10>;
+					snps,dcb-algorithm;
+					snps,priority = <0x0>;
+				};
+			};
+		};
+
 		gcc: clock-controller@100000 {
 			compatible = "qcom,qcs615-gcc";
 			reg = <0 0x00100000 0 0x1f0000>;
@@ -1642,6 +1700,36 @@ cci_i2c1_default: cci-i2c1-default-state {
 				bias-pull-up;
 			};
 
+			ethernet_default: ethernet-default-state {
+				mdc-pins {
+					pins = "gpio113";
+					function = "rgmii";
+					bias-pull-up;
+				};
+
+				mdio-pins {
+					pins = "gpio114";
+					function = "rgmii";
+					bias-pull-up;
+				};
+
+				rgmii-rx-pins {
+					pins = "gpio81", "gpio82", "gpio83", "gpio102",
+					       "gpio103", "gpio112";
+					function = "rgmii";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				rgmii-tx-pins {
+					pins = "gpio92", "gpio93", "gpio94", "gpio95",
+					       "gpio96", "gpio97";
+					function = "rgmii";
+					drive-strength = <16>;
+					bias-pull-up;
+				};
+			};
+
 			qspi_cs0: qspi-cs0-state {
 				pins = "gpio44";
 				function = "qspi";

-- 
2.34.1

