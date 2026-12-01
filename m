Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796105786;
	b=ehnXD2SdgcfB4gx/rTAIviF+DkPNcDHKzKzbBaUfKgmqFplZG75VdQsSAq9kBtEBtPlV
	 MYMp+0GQXXh17nnJKk8kh6e/eFlnUUJ/HX41Sv6OD3rkNy9bTyBPRlSex6w4P0mI2iMUd
	 RfgZn93rKnSkE8RF7PJEA7YX2mXx6QoLrvlhMZ318jVDyPXYdiSNhkdC6exhIr10GaKs0
	 kMb3x3YZyP7R8oShloGEMbJkr531zN5STH0dfmQB8+8jOyVnl3Ah2tXBnjOcYt71eGpvy
	 NvsXSXB6p6U2q8OHzg1chyj6Z5e8yIL74tPdmD9lmlOXoyVUlwR3FVBAMkdfWAYFIjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796105786;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/7egN/nvspPSeMQNCsVIlQmu2MYiyW4qUVz0k4NOUcw=;
	b=vEAPrw/EX5Asrl0T48OBMIJUEG2ndkqcobo0V4R0ZNfFAzMdPUweo5QX62kx5YRZj6cc
	 lImbFiyTN1wLd+i/tXxVL/l62SxrePkIsKmaTVvblZQgD0rDe2iouP9rgyOpah9ki8aoh
	 w2TPcsJ7otV2+aeERdgokzbIMdD94j2Tsn+FRABfWxCkMQxLKgZx7qng29e1tKrm1jU4a
	 YcSwW5q3+qBKOatZoEIp1RYpubX9/gYnk0fE/95tdoiiDsuHbzH+iGnehIjYgPJZ7RBLE
	 zO2nlwrHUj/SuRgZElPCaM51jWDDgLvJqf9z6qxw5jKCzMQ5kxwIwDWVJSr6pMzbeDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QITMuuXO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eOJz9HMX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D858606A320
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 06:16:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D858606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QITMuuXO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eOJz9HMX
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12L6gD1239106
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 06:16:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/7egN/nvspPSeMQNCsVIlQmu2MYiyW4qUVz0k4NOUcw=; b=QITMuuXOEnxb68SV
	uiedaq7Myedtdd9G+PQEX/E++sCkwuYndJntRHE4U6ZFaUwB6JD0TWYy33lnql/x
	2TStwm6oY3+7d7TMOMrJag/QMSBaqS+ytitprxgFIEPhkrHfU0LYzh7jhueTyVib
	UjKoSwtpC5TB/GcqU/giWXpC2WAuFYxuC1valcoKnd1zAWoxn9FKFPTkOGgWiHdc
	XAKDO7QNxdXX/K0nQSL8mYx+3vWem2pPdcXd/WE5SUyvsIBs/OGdQmhrnh91zx/l
	D1tMMIepXX6CKkAdcWQ7yc5Wo6gxl7DnxHC/6CHXFzW851hzOa4Wrw7GebMVSPpr
	px5F/Q==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb60r2a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 06:16:24 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso1535647a91.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 22:16:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796105784; x=1796710584; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/7egN/nvspPSeMQNCsVIlQmu2MYiyW4qUVz0k4NOUcw=;
        b=eOJz9HMXl5MCZLaTuWwTiudq/A64v54YgjHYCz41KJMEmABHsc5YnVSG5Bqzf10TDC
         JzIFWAuk2x8MiVqZ9DWny79lTxUleJcsUAnDeTheaG2KwHW2cCOSB5kqMW4+RW2VVKIJ
         GqtwEAKys2jEu7ApLvKgX8HClO0B0lbEXzznjG1z7+Me1Y4hAv6eQjo5jLZDz95YWEuG
         8YECbp1cxQCMe1NpgyndQqwKI7anMAr6JbVWPFZTPQdllniouMmaYw21n8WOyVm0HfqA
         yhofTZTcSWr+u0bA6ycExIrcRGMM2ESVaEL+Dg1YgxgyPpe1cwXF0bO3K32NRENEnNni
         Q4Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796105784; x=1796710584;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/7egN/nvspPSeMQNCsVIlQmu2MYiyW4qUVz0k4NOUcw=;
        b=LNneIMvmKUWQvFjghdnD5NxMK4NSUDrbk7pWjQA3v93beqiCw0H6d9hwaYu+1viY9D
         Wap5IXgJESKOGiqkogolK6I2ozgcuo+JHQGPuox0ychLhF2E0DU53A6GQv4RZTR5pGmN
         hw/BlMmVUKBEOhj4OXOHTrFqzfJEzMdv2Kh+1UxdJ4N/1LC1smhOUcT0Xyeq1qaGr+vs
         QqUidwidG0u03ovrE0l4zOJKKH6tzVg1SgBylWu3BBw4asSAFz9Rqe5O0p1KvjDfwmft
         TiwG457hxCAM0a1EqdFOo3hrVggsu2LW4Hms+Qg9ZgjyhmGQNwZGP7Q+IlPAZgig+1x7
         B5uQ==
X-Gm-Message-State: APuU4Z8/b5HYFZSzVupqUUgYJTzc+Xvwmfqbjw2R9pW16ZtrUG9MKAdv
	dvORMTpRJGT7QFfGezy2Y0vWS6G3axqkvk0XV8wKQZN+WDgf1d3e+qpkwE6rwQSUJm5zkiJYl+2
	TB/5MC97KoWt7htNWABnF6mjlIRdhoEpp1A4g+LzJK/GPiSDig2GRFd7xPgHQ7LPZExnH
X-Gm-Gg: AZFdTZfQkTzZ2dytUk9FPxgWcilAIy1thO7CVUIo/dfMhRIstEBOAVtu+f3CwgPp4UR
	xiBSe0tUd8BVl2Q7AHFEXzu5Sq6xeGVXpxuxVjbWfEcyTFHc6rWTwAM418QrohhXoVBj7TDvENh
	+x8ft4T+H5SPGa299Y7Josq6zhBNnUPSCs68cdXagmxppRq/55dntE7xiywKkOa/p/WaCGH88KE
	5DOWiY/T1lUcBkoKtnRcpkMrQfD5BvTdhVdYdAPqWkE5iYPDwEHyKTaTRv3Tn4ynKsqvA3D3D9s
	5yFIZT2nC1/OWnJgpLxno7DaIlembo2Th2WehLy7/xdiBu3ZJ348AmV87uhd//kOYf2dH1A059M
	pAR7ZS5uCa9pyzzasbRowgOXcxgzsEOXycPziUByAZJJxexHGc7w9BopJ1qob0oZbip/dC8hzjP
	iA31l5S6wusUGbmBSWztJ/ztoMw8GaB0pX8OPLjUJX4g==
X-Received: by 2002:a17:90b:2f8c:b0:3ab:3437:554f with SMTP id 98e67ed59e1d1-3b41c92a519mr35505258a91.29.1796105783907;
        Mon, 30 Nov 2026 22:16:23 -0800 (PST)
X-Received: by 2002:a17:90b:2f8c:b0:3ab:3437:554f with SMTP id 98e67ed59e1d1-3b41c92a519mr35505232a91.29.1796105783413;
        Mon, 30 Nov 2026 22:16:23 -0800 (PST)
Received: from yijiyang-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41abb2076sm56886662a91.2.2026.11.30.22.16.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:16:23 -0800 (PST)
From: Yijie Yang <yijie.yang@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 14:04:49 +0800
Subject: [PATCH v3 1/2] arm64: dts: qcom: maili-mtp: Add WCN7850 WLAN
 support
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
Message-Id: <20261201-wlan-bt-v3-1-c09de113daa1@oss.qualcomm.com>
References: <20261201-wlan-bt-v3-0-c09de113daa1@oss.qualcomm.com>
In-Reply-To: <20261201-wlan-bt-v3-0-c09de113daa1@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Yijie Yang <yijie.yang@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796105776; l=3126;
 i=yijie.yang@oss.qualcomm.com; s=20240408; h=from:subject:message-id;
 bh=ZXtrlAxA0p6f6++bB14aYXREqvNipqGbQ4uU4TDgPQQ=;
 b=6KBUsAfebnDQsM3KOOCKWEE90lLEOY7nQPvx5JGsZIzGpCehpso3EISXKeD6QyUCSjlHgMkV4
 INb4c76NYaqBOv5s2doE2Q6uUXgmrJFx+0cW+FpABdhUt4TGrnSE3V/
X-Developer-Key: i=yijie.yang@oss.qualcomm.com; a=ed25519;
 pk=XvMv0rxjrXLYFdBXoFjTdOdAwDT5SPbQ5uAKGESDihk=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNCBTYWx0ZWRfX2zFyRHPBFt+o
 HlcwhNsjDE71vnJS3WSvCAa5ZrHFeeQKY1Uoz6BYwlo8IcefcaHATIh5m1cBSeHAodeqLuAfaII
 csPMfEXOscjuw2pMGZlfQbYtau27U2Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNCBTYWx0ZWRfX2xfkmryYfHob
 xbM0rDpnSGJQ5Ux2G6U2WjP4TCQOWFAG2gno3ACXjMKh5eX29eDApEQbBhyXmb3R07MdHJm+C/P
 0AYZKgYFFzhLYM5HvuCdHoDPtVm6MMlgpPEjVhsSeMZ5/M0+cekPmuXyHT2C3ao9d57GSwxzb65
 AFh5I0A/jTnO+jAXYgZ5Q3+PSaCU9cgvYcmGfOg07/+h7e+fl0fWl7qeQt6UtD2PLdaIWNsvo+X
 bv61rQ1FmpKcfxDQV+OOCHiu1X1fBw9q/C4e0FpNSdeWhy92iH7bXS/voZ+fDv9kPEQKGSQ8Ghz
 ZC+jIwArhqs4slgas3JjtccEW0J9HaTERBrGfdrH8Nc10Tfdyy6xHimMXrAIt41AiCeiCPOOhP4
 4sz5kTbWxhqnTvDBAUecEwPAMRdktA+eKIfgHuhB1fwbhIpNYuUx6ozJcJS4k/cgDmUJadbVnts
 rziyfYtV9HwD0LkBNgA==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0e6638 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=31mcCYRPdp89SWAyUZoA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: RGTvY8POLKRbH4MryJPB-ngaQIDWtvbY
X-Proofpoint-GUID: RGTvY8POLKRbH4MryJPB-ngaQIDWtvbY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010024

Enable WCN785x Wi-Fi on Maili MTP board.

Signed-off-by: Yijie Yang <yijie.yang@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/maili-mtp.dts | 87 ++++++++++++++++++++++++++++++++++
 1 file changed, 87 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/maili-mtp.dts b/arch/arm64/boot/dts/qcom/maili-mtp.dts
index 5409d0a7ec2e..7d60d7c61f52 100644
--- a/arch/arm64/boot/dts/qcom/maili-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/maili-mtp.dts
@@ -142,6 +142,63 @@ sdcard_vdd_3p0: sdcard-vdd-3p0 {
 
 		vin-supply = <&vreg_bob1>;
 	};
+
+	wcn7850-pmu {
+		compatible = "qcom,wcn7850-pmu";
+
+		pinctrl-0 = <&wlan_en>, <&sw_ctrl_default>;
+		pinctrl-names = "default";
+
+		wlan-enable-gpios = <&pmh0104_c_e0_gpios 7 GPIO_ACTIVE_HIGH>;
+
+		vdd-supply = <&vreg_s1j_0p8>;
+		vddio-supply = <&vreg_l2d_1p8>;
+		vddio1p2-supply = <&vreg_l4g_1p2>;
+		vddaon-supply = <&vreg_s9d_1p0>;
+		vdddig-supply = <&vreg_s3c_1p2>;
+		vddrfa1p2-supply = <&vreg_s9d_1p0>;
+		vddrfa1p8-supply = <&vreg_s7g_1p2>;
+
+		clocks = <&rpmhcc RPMH_RF_CLK1>;
+
+		regulators {
+			vreg_pmu_rfa_cmn: ldo0 {
+				regulator-name = "vreg_pmu_rfa_cmn";
+			};
+
+			vreg_pmu_aon_0p59: ldo1 {
+				regulator-name = "vreg_pmu_aon_0p59";
+			};
+
+			vreg_pmu_wlcx_0p8: ldo2 {
+				regulator-name = "vreg_pmu_wlcx_0p8";
+			};
+
+			vreg_pmu_wlmx_0p85: ldo3 {
+				regulator-name = "vreg_pmu_wlmx_0p85";
+			};
+
+			vreg_pmu_rfa_0p8: ldo5 {
+				regulator-name = "vreg_pmu_rfa_0p8";
+			};
+
+			vreg_pmu_rfa_1p2: ldo6 {
+				regulator-name = "vreg_pmu_rfa_1p2";
+			};
+
+			vreg_pmu_rfa_1p8: ldo7 {
+				regulator-name = "vreg_pmu_rfa_1p8";
+			};
+
+			vreg_pmu_pcie_0p9: ldo8 {
+				regulator-name = "vreg_pmu_pcie_0p9";
+			};
+
+			vreg_pmu_pcie_1p8: ldo9 {
+				regulator-name = "vreg_pmu_pcie_1p8";
+			};
+		};
+	};
 };
 
 &apps_rsc {
@@ -757,6 +814,21 @@ &pcie0_phy {
 &pcie_port0 {
 	wake-gpios = <&tlmm 104 GPIO_ACTIVE_LOW>;
 	reset-gpios = <&tlmm 102 GPIO_ACTIVE_LOW>;
+
+	wifi@0 {
+		compatible = "pci17cb,1107";
+		reg = <0x10000 0x0 0x0 0x0 0x0>;
+
+		vddrfacmn-supply = <&vreg_pmu_rfa_cmn>;
+		vddaon-supply = <&vreg_pmu_aon_0p59>;
+		vddwlcx-supply = <&vreg_pmu_wlcx_0p8>;
+		vddwlmx-supply = <&vreg_pmu_wlmx_0p85>;
+		vddrfa0p8-supply = <&vreg_pmu_rfa_0p8>;
+		vddrfa1p2-supply = <&vreg_pmu_rfa_1p2>;
+		vddrfa1p8-supply = <&vreg_pmu_rfa_1p8>;
+		vddpcie0p9-supply = <&vreg_pmu_pcie_0p9>;
+		vddpcie1p8-supply = <&vreg_pmu_pcie_1p8>;
+	};
 };
 
 &pcie1 {
@@ -808,6 +880,15 @@ sd_card_eldo_en: sd-card-eldo-en-state {
 		output-low;
 		power-source = <0>;
 	};
+
+	wlan_en: wlan-en-state {
+		pins = "gpio7";
+		function = "normal";
+		input-disable;
+		output-enable;
+		bias-disable;
+		power-source = <1>;
+	};
 };
 
 &pmh0110_i_e0_gpios {
@@ -906,6 +987,12 @@ &tlmm {
 			       <119 2>,	/* SoCCP */
 			       <144 2>,	/* CXM UART */
 			       <211 1>; /* NFC Secure IO */
+
+	sw_ctrl_default: sw-ctrl-default-state {
+		pins = "gpio18";
+		function = "gpio";
+		bias-pull-down;
+	};
 };
 
 &uart7 {

-- 
2.34.1

