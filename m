Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612792;
	b=XwBSX/J2TYJ0pYJblJ2xhtNcOJd69FfBDYVTHPlAflX2G8Vjelepmn/tkyZxOL+kTchy
	 Ch5apHRIgZjR+cMKEl+br5UZQQP7/VWn22OBtPWpCZZAR+DwE4Hs+Y2w9Zg2Z37Wn+2ER
	 hKQvt0zvZi5ophJcK9zKGk5Tjg4PMj7PXkTRNszytwoH8jKfYQbdtqpdfCmsWvgAYV2jl
	 wM1T+ZXhSE1fc918mRN6w92aAvXQVZHyPkoT2mP7sVHrrjHNbQzEU6CoOs3U/pkG7GXsi
	 0dC9a+mgGIHWW8zCN6602ETg/61c8BE5TKX5mVanycWw/kSE/BzOOBoXfrlSKX4RzRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612792;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RT42myJSuRJ96buGxUnnGSFEMUUbA7noURJVcVwON5o=;
	b=V0+RcU73BoOTq2kNlg0hnZFoaBdOujdIf0Ok0cG39zmj28RcNVilFCtRbTktsLyJaKqM
	 vHZWItFJ98mtMlWBx2dF5EMvkxL8uw6KHy9uigwknFMRr2L3fuSom8uZx57aCdc37kbyj
	 gcH+Nw7r1pSjiBO6SQREdeSmpE/JmbEbk8WcwjWh1ZyYUxsxcif389MfLz6qzHUl1Acm/
	 HbaOayMX1lDqByQkhD0YXVJrRdo/P+JMmz1SZMvhfpij5qvVRGiFumQmpA8R7wZM2T56N
	 IvdMkq8lNvHGMH77ttmD/CXJ3YqRLKKKY99ob4L7NmbBVAZLvvIj8KIbDKf7aaBlzfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pNrNDEwz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="koFnS/Lq";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B49B3606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 16:53:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B49B3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pNrNDEwz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=koFnS/Lq
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFu0W5755629
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 16:53:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RT42myJSuRJ96buGxUnnGSFEMUUbA7noURJVcVwON5o=; b=pNrNDEwzd1SKJYia
	Kuk+GAIFRP5ex9Eo+oEhnWsDosuS9T3i/P1y1bTvVxjoYUq/D8dgQd5oevcHjWR7
	sVlN/n85MHFfYKXI1Ap0m6R6as1v0i8yBYLhdvuz0yYTDmzab2eIwty2WJXEQIvg
	4/IDUHW+jhbv3wEoOeo2Chu8/vJQKp0Gsb7mYYvWG3Tl1m7GC5FwhcEKmqaH5W/d
	8PM5i1zI1IRtQD6RGB5TZY4r4AuBNmiriNFDX80VhdMpuU3BU129HHIgOVDTZI2F
	HkDYWX/IzUuTTMVwPWPMTuxX5M/cyXMgHPjDU0drnYItXpkrF2KJJ8h0afKLizGY
	/FHNQQ==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn50e0xec-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 16:53:10 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e18bcbd9d7so1680373b3a.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:53:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797612790; x=1798217590; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RT42myJSuRJ96buGxUnnGSFEMUUbA7noURJVcVwON5o=;
        b=koFnS/LqQh+BwvkL027PV0gJOIIGmlldpuFuOxSWJ4ekA9GjLmc09HEOpRI5AKjf/4
         CZELUm0yfdDFmF+xLtmn3AIldEBqv3JDAiR0jojNq1ttdLm5jgUzY8HC+/xPD8x5Vddt
         Zq3oaaGtB4VVFxgauMwFHSPbjbrame/9jrW63sSBveRlwbqmyEkZ4JAPXaWdjfkKM7v/
         DIJb8HnyH1e8Ak8XekmnTITO6iJYyXeHMDksonWaxkYJkECdyh/Ku21jmiqMPpNdH+vY
         2B27/OgvhKR6iYsQWTT90GfbEOpbuhRkxsrpLStTsh+h1yHtSnpcGhIaJoVTOLctnZW7
         Th4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612790; x=1798217590;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RT42myJSuRJ96buGxUnnGSFEMUUbA7noURJVcVwON5o=;
        b=JSpvophZrAis4k/R09Ut0XOip/Tlsr9KZZXAoAXvePPPRVlVbvtqeZJGmXZTLb7Uno
         Io3rg3BlS8Jrn6CYyVYMRVRvbvvsEW4HiCpiYfZw5g8vQBYRsh840u53qre+k5UzGUde
         aD8VSex7xVdf0J2PpvAdPl+/LMH1pVqYjrS5xxuq/XAkFC2nhnIlabFs8/RKCYKFRkap
         d/it+Js4SvwcupSmTnHgz9fmhn3trS6Bw6WXIqLDVeZWwfKN70acHv7HdAavXTlzhoPJ
         BFgMGfA64/5sVp2WkhPXj/dW3VcSVPdlCWjavRRAri7afyAZwWkP55xV/YXFQA9boeVk
         04Cg==
X-Gm-Message-State: AB4q+uGGBS6hQLCRIP4fv33bi2kmXWMg2TLSaJG/M+pO2xr2YJPbJouw
	Cf8wvc4aHwSI+0ragOfzCgeq54ni7slySwuZYwAFlIkNWyjIbt5SLvoRqtBhmVVAnazAjg1AUiq
	USA1iqqKAPn3B6pzvc3qqk7F1xxWfMiv/K7Qoen8+2T27krMKa0Al257nBwrD5h+9xbJDrCPHe0
	vL
X-Gm-Gg: AZFdTZeEnZ6qp1LeCmwYTVObrpLRQzozM2185gAPPLMDYSBiNWj0kExV8V3xuf47R0K
	UYWdK2qcHEE3cgUUC3B4ZB9g/gVLNv6IDNvYjEKAUZOdVhMJoEFZx6UTwXCW8itZcmoobzxFCdx
	KgoRcsF9G33nfBQjxZiNFaUW30WpY1/jOdRaWfiN+I3p5ln7lHEyaYL541RTo1Jmu2Cbo0I8wC6
	COO1J+3qWdEfhmYm7UZDZigwMMU6Q3AvGhk51W6Gb9ujvzrkdFDu8PCpZ6rEDov2MwSxb2M5Iw0
	BJLfcxiNIP0qs6HB42xNpPU5lcRRuczc52QdAhqgh/2JKUkmMzb1qOcyyieIm5Rl0dRWMOkun0E
	07jyv6LfR0SCnOeq9coWSqh5nyAbgMcunh2OcBnC4AxJiWwyr8kN24EnjNeVawBCjPD9HYKPRpu
	TVgM3+2Fs1Aa36vw==
X-Received: by 2002:a05:6a00:80e:b0:8e4:758d:48b5 with SMTP id d2e1a72fcca58-8f2123b4ea0mr5022347b3a.50.1797612790032;
        Fri, 18 Dec 2026 08:53:10 -0800 (PST)
X-Received: by 2002:a05:6a00:80e:b0:8e4:758d:48b5 with SMTP id d2e1a72fcca58-8f2123b4ea0mr5022326b3a.50.1797612789477;
        Fri, 18 Dec 2026 08:53:09 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c007sm11748102b3a.3.2026.12.18.08.53.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:53:09 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 22:22:49 +0530
Subject: [PATCH v6 1/3] arm64: dts: qcom: talos: add ethernet controller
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
Message-Id: <20261218-qcs615_eth-v6-1-540d2af629e1@oss.qualcomm.com>
References: <20261218-qcs615_eth-v6-0-540d2af629e1@oss.qualcomm.com>
In-Reply-To: <20261218-qcs615_eth-v6-0-540d2af629e1@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797612779; l=3225;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=It4S/CvhYJy9sdfIheuhJ8pJ5qLFmrNoX2OLXZmMIGU=;
 b=r2ZHpFZYFmXzNLkaDwdNg2n1rysQI1UF8uMZQ/qmIqmp8RCUdevYVgHaoKTXlL32m3WCA9gH3
 R/fYcvEgoHYDha6SbZ8/64Xk5KKbl8IDuTLEhezPWRh7SaX1MPYZxs2
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Authority-Analysis: v=2.4 cv=DbaCOftW c=1 sm=1 tr=0 ts=6b2564f6 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=ZWzSwBzrMbhtH_27vQkA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: h3EYojT5opj5fjpLX6GaRTSlqsx_UH7_
X-Proofpoint-ORIG-GUID: h3EYojT5opj5fjpLX6GaRTSlqsx_UH7_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2NyBTYWx0ZWRfX3mk4PGY1mbe6
 E8AjI8ulSF1uBkwvmplTdkpzSFvvKrXxtpZ56vTs5qTx2LgoAxIOvu4HJ1IQ7f5HZSdP7du8RjO
 bZdwe1QQPoGPY6JPw3s91lRjWp8Wb2fNvgdDeCKcGf83gdwi1qbnLnwwk4aAfRPoGLt+Af78eJ9
 VQ0+SivMPWqIAGXNGcpjzjAm0ogE8l6XbCtUvnkDIjuwQWhksrL6ZVsDrqVHchM/TtbmK4cZc+V
 iJZOTOeugxLOUpOmuX4vzDlvPCy2ukNmLaTsa4j5RuhBpr/8LlP8nIBIJifhxtYKKHbkivhtyus
 4BC9ExbJM517/YYoS/i8cXqwTyqEgK52DdaIHUoZlo03YdFVQO9C8u7w6/zB1mZV+v4Mx5mv3CU
 SghGiIAsypgkoJEXmIUZVbh8lw+neABi4pCX8MMLPR2TB+IVx2ApNptUO1In48QMOfzaClYtBUF
 /zrAJXpTg8M4aMvtXrg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2NyBTYWx0ZWRfX3Oixc3yIpCt0
 2shqN6WTiToT8VxFwr96R+hpJJwclEBL6NaXHTvhLWf0+c6lfiwaRmaE/vAoQbq4790ysTASrti
 EQo5rL025SVNksr0UIxlBsPwV0rV3i0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 phishscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180067

From: Yijie Yang <quic_yijiyang@quicinc.com>

Add the Ethernet controller node for the Talos SoC, along with its RGMII
pin configuration.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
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

