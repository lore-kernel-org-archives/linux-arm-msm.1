Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070422;
	b=GVlA8s2ppiVzOVbKMscGzlewHI61MMaAkc2jmt3N31L581mbwVKjV2adZtZqi/TwrpUE
	 6UIUXHQye16Xf6XuqkzbR1nunnHurPlEO2pEEJsMhaoMYj+qpsBBEIUCuNoPWnrdddp/I
	 ECO2SMyExlYKumeheDCkMsR7n6shAWZv+V0h/BKkrcZ7yjztsIAhzNbBFfmCi6tsI/xhf
	 fpUUnWBj8x9qxYabJsN61Vxhb7hj0xaRfPEKete6XaUYY8sGrDnCJm09P+kJ2ah4A4v3J
	 mIw1TxMgIiPC0U/Znneo851b97dZFq0JzDgZ2+0ay2/gf8+RYwEGD8E5Vu4ToiPKwXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070422;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iyIejLx42jtHrTGMWMsv0wvTXx4dmtogRYCUSXI9Nvw=;
	b=TywdCFt1uwCI2C4FnH5DOHdrIXso4t9wfQUq4SHhzlwKfUhBriLCyk0EjJQM6A9Tar8P
	 i+jpasvVhpalaKomZPiVIVRhCJZHWmJxHcCGc3jE9vSV2qPt0AQjqQ29+fkBurkHKy7Zg
	 gvS7cfd+1S8joTagrAfjwOfl5TW94yjr3MxSursdvW7t+m/aDtoTv/ZrLR2EPcKKqbm8u
	 wTSpPYPSd8oi8wiUPNxoGQeMO6Im0njgUpYoA6GDmhRizCUFXKsgEGdvK66+PIIXq0mVy
	 yVR3C1mCRTyh96/B6fS8wg6wcH4uJI7PQPhExonHQyrnVjopqjxQ/g15+Tfwd/wAWog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZNEnbPcX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GL3WA+o6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27018606A325
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 10:13:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27018606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZNEnbPcX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GL3WA+o6
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58nu81830949
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 10:13:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iyIejLx42jtHrTGMWMsv0wvTXx4dmtogRYCUSXI9Nvw=; b=ZNEnbPcXjA+Txhmz
	mm57Hu8V5SnKjPrlhtc0krJc97iEGutsNDn68VKMnzscymHAs6VDsRynQ6CNMrRF
	BmNA39rz9QFZS7fXiLaQ3fdwh8LMnr7WQPTjqjpcmgbfbqV7Uo46Yd8lqeVzzusU
	EkLXEJU9KozMYZMrXeSssF8IVBgSWeaCYJemfLsLNubMuRL0XDj5M7mrokJfzz1r
	S4ntZwI8C/E9sN5y2kxOgCu1n5ju3QlePxBurfz6httQ79jc6GMgHK/aUkgxW7PB
	iSYi07cjn/pOAVWaInmo+hkDGDhVBJEvelILhyGeEWgywb+11C+/sCfXAXl7c7Sh
	OBPz9A==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygd8fsc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 10:13:41 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so1584645a91.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 02:13:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797070420; x=1797675220; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iyIejLx42jtHrTGMWMsv0wvTXx4dmtogRYCUSXI9Nvw=;
        b=GL3WA+o6hcvuh39hNXKEE/tY4hCIsdzwQV5FckPVI/QM3/j7UM/sFexbhz9nZPZql8
         epXM54i1e5tM8+hiO1SJUBZDLys0TbfBgjEtj7Pl+DHXMNPFQqXb8pJfELrPpvbw+IP9
         BouU3bo6GQmAt8UeLbTifIJZHsu3LoXmchBfWcnFY2h9KQDE1gbJZ3gjaG/oNYb5+VHP
         SQxu3wozArz0ykBvNggx4Q2LV21fIK+wMrtRwlyI/IQYzmUQ1WuAd6CKww67ffU7xdea
         pKYzSWoBKA0Gr/tsJveEd//gOw6ZuFHptnYib7DX0IX0r0PVYJeIS9tbY9M2B6oXwo2/
         sFWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070420; x=1797675220;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iyIejLx42jtHrTGMWMsv0wvTXx4dmtogRYCUSXI9Nvw=;
        b=iYMyKNju2Jq26c0RGx3vU1lFsX4QfGXh4eL4dn6Fu2drwz7Bo8yQfFYuglVpQW0Y1a
         W8nsF3kg74FMeERSZh4hpHFSR1WXJzvCqAI9WzeX+o9uNIYOIhldEMa72uPEzsK2nLEa
         GiUJmQxeJazba/W3eIeqCrzOdRmYvN0Nv/KTp2S5Gl0U25w5hl9WEBBxyRX9G0txUa8D
         MddQTU5M/ZdjEw7AKYcBGcAeK8Jk7cOb7Oe+hAihMkISmRjGnB3AFvky9uASxXK4ZCeK
         yrIHYDwv6cRGnrvhfiCPyVKCSVbG6OEB5RGT7QfSEWzL6RYrbVuJmadwibF9tiht/zdZ
         1CjA==
X-Forwarded-Encrypted: i=1; AL+hErHv0OSDCwVm0sf2wK6yZCekI+A1qAEq1Z6JAxl/iPP2NsKtC2h8N5EJUdDbHgi14rRqtf6kT1G/u9NaI7ux@vger.kernel.org
X-Gm-Message-State: AB4q+uG63wEKzhW0ZtDK6rGWLdDLafUjOdXslo1H6jT0caUreg0m1w7R
	nurKcdoLvEjBivl/uK+4XOMpZNR5yECL1lOfWIyJcXGeSHsHVdCCD/nZ45Xq6PgoqeZoJXao/cL
	ewC8N1JMV7+IhVt9slH7RbBRE2F1FWquGvEFYg1SxgPRhpQ2YyC+GaeJVYb2EV0I0g58Xame6lw
	Gq
X-Gm-Gg: AZFdTZe3zlmbS5W2fJUmNJh4LCoNeBg7/JUdCYnPI/pQnS1yi5DtfwTrkpxaS+IWRH6
	BbLqwJadHi+mojvqjkdIXFpYORkECZuy0Yi9V+IStc4zdXRx1TEkXwcBsZFGVe1vhUtGNk+dR5O
	q9qdK9OVnfoGfGCsmrHD9N/6OYv8ySUiyI39w6j3+URSylh3iDsX84plKn5V4bsLcciWa/6xgHZ
	H8AOmCGR6hfx+it9Pc8343wzOFb36JmBQ/vsonwoxghjtF7bTAhvk18NhO8wCpajg7DlVbKUOkE
	bTOG+5F4wC4+av1OC0YqAuODlua5xyQtYy9ZX5MvOMeuGY1bQ0z1QJwYDLldHW7zp9JMrPA8d/3
	8Q/BkKUtGgQHuLQJuzN5DXdfcBO4fs4Qq7LPIeKCFZkZcd4vD+fEE9s2QqZ7046GL7Lo+8P73Nz
	3PAWrMO/1jlo2PmabMGAQg
X-Received: by 2002:a17:90b:3944:b0:3b4:1926:9eb5 with SMTP id 98e67ed59e1d1-3b8e064f30fmr897113a91.10.1797070420039;
        Sat, 12 Dec 2026 02:13:40 -0800 (PST)
X-Received: by 2002:a17:90b:3944:b0:3b4:1926:9eb5 with SMTP id 98e67ed59e1d1-3b8e064f30fmr897099a91.10.1797070419593;
        Sat, 12 Dec 2026 02:13:39 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8cba1f340sm6415564a91.2.2026.12.12.02.13.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:13:39 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 15:43:18 +0530
Subject: [PATCH v5 1/5] arm64: dts: qcom: shikra: Add soundwire and macro
 nodes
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
Message-Id: <20261212-shikra_audio_dts-v5-1-169069ec1cd7@oss.qualcomm.com>
References: <20261212-shikra_audio_dts-v5-0-169069ec1cd7@oss.qualcomm.com>
In-Reply-To: <20261212-shikra_audio_dts-v5-0-169069ec1cd7@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797070410; l=5549;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=/BjyauGsiZRo6WG8KHVyk00eGaLQs7FPrFW1yvoZOUU=;
 b=+Khlq3Gy9HHH5y51Rqr9ssFnImkTkTXQY0y6tXl5Peb9Ob2e9DVM2MRMy+qiYf4cBgg+B37J4
 uHjErFomYvRBNSYJxZkTdxNCTGy0cvYeUBGV9heweR8PWXSWAp64Ui7
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA0MCBTYWx0ZWRfX6zuGI2K5DgLt
 byBubPzmc77+rHz4cNkWkkBLPG8l6D69c4iUPv9wEzPLv0Gd9Adge8Ff5VRTl3pHwc5gyOoqEtl
 mYWvEqeDHJksgrqdXu+F/LEKD6Xu+iAyKKtwbAMZjJc9/HoPkLHiBi2MKFa71OeCMvGkqvVlMXV
 VSDsp8MhyEjTXwlCEnrMRr8vPqORl96FhJkpsJd4+vsSYKiPzGnG729It/NSI+bPUaiK6JZXTgx
 jW2ZWILLW5vfgLCbZgBg5vAP0COgHG9cXcHIEav5vilV0U8Rvb0DvdsKBEOmbIXhslQwtBYWGQ4
 /f78jhyx9gcHbH/MyuXpa6dGmDgiobsNypFYBsqPis57WZ8Rt996LWJkAOKTlr6PYGIB5W6Kt8r
 A8/JsJPA7/Dh580bzEKz2L6KbmqdKXGWq4zjoaHb7uulRdwJKN82ul6giMxblg40jV1WaDjji98
 WmRSBjMeK3WdYD0USIw==
X-Proofpoint-ORIG-GUID: EvGPC9-GmbWR_UXEkGlE6a3lC2WCZd4D
X-Proofpoint-GUID: EvGPC9-GmbWR_UXEkGlE6a3lC2WCZd4D
X-Authority-Analysis: v=2.4 cv=FYCiV5+6 c=1 sm=1 tr=0 ts=6b1d1e55 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=SBFx_aHcOOkmsUdThYYA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA0MCBTYWx0ZWRfXwJqd6sQ682Rb
 OUpcSZ4u568yDOw7OeC2z3fF3T0Rutw0SE84+mVt45F+tFW0k85+OMDOdEcdMIryTyxZZAJTf+e
 ys5AhRCjYEc+dyjueNpoRlZBAyPyBHo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120040

Add SoC-level SoundWire masters and LPASS RX/VA macro nodes, along with
DMIC and SWR pinctrl states required by the audio data path.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra.dtsi | 172 +++++++++++++++++++++++++++++++++++
 1 file changed, 172 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/shikra.dtsi b/arch/arm64/boot/dts/qcom/shikra.dtsi
index 80357fe494da..f6b99dfd049d 100644
--- a/arch/arm64/boot/dts/qcom/shikra.dtsi
+++ b/arch/arm64/boot/dts/qcom/shikra.dtsi
@@ -993,6 +993,70 @@ sdc2_card_det_n: sd-card-det-n-state {
 				drive-strength = <2>;
 				bias-pull-up;
 			};
+
+			dmic01_default: dmic01-default-state {
+				clk-pins {
+					pins = "gpio96";
+					function = "dmic";
+					drive-strength = <8>;
+					output-high;
+				};
+
+				data-pins {
+					pins = "gpio97";
+					function = "dmic";
+					drive-strength = <8>;
+					bias-disable;
+				};
+			};
+
+			dmic23_default: dmic23-default-state {
+				clk-pins {
+					pins = "gpio98";
+					function = "dmic";
+					drive-strength = <8>;
+					output-high;
+				};
+
+				data-pins {
+					pins = "gpio99";
+					function = "dmic";
+					drive-strength = <8>;
+					bias-disable;
+				};
+			};
+
+			tx_swr_active: tx-swr-active-state {
+				clk-pins {
+					pins = "gpio105";
+					function = "swr0_tx";
+					drive-strength = <8>;
+					bias-disable;
+				};
+
+				data-pins {
+					pins = "gpio106";
+					function = "swr0_tx";
+					drive-strength = <8>;
+					bias-bus-hold;
+				};
+			};
+
+			rx_swr_active: rx-swr-active-state {
+				clk-pins {
+					pins = "gpio107";
+					function = "swr0_rx";
+					drive-strength = <8>;
+					bias-disable;
+				};
+
+				data-pins {
+					pins = "gpio108", "gpio109";
+					function = "swr0_rx";
+					drive-strength = <8>;
+					bias-bus-hold;
+				};
+			};
 		};
 
 		pmu@c91000 {
@@ -4172,6 +4236,114 @@ qaif_cpu: audio@a000000 {
 			status = "disabled";
 		};
 
+		rxmacro: codec@a040000 {
+			compatible = "qcom,shikra-lpass-rx-macro";
+			reg = <0x0 0x0a040000 0x0 0x1000>;
+
+			clocks = <&audiocorecc AUDIO_CORE_CC_RX_MCLK_CLK>,
+				 <&audiocorecc AUDIO_CORE_CC_RX_MCLK_2X_CLK>,
+				 <&vamacro>;
+			clock-names = "mclk",
+				      "npl",
+				      "fsgen";
+
+			#clock-cells = <0>;
+			clock-output-names = "mclk";
+			#sound-dai-cells = <1>;
+
+			status = "disabled";
+		};
+
+		swr0: soundwire@a060000 {
+			compatible = "qcom,shikra-soundwire";
+			reg = <0x0 0x0a060000 0x0 0x10000>;
+
+			interrupts = <GIC_SPI 330 IRQ_TYPE_LEVEL_HIGH 0>;
+
+			clocks = <&rxmacro>;
+			clock-names = "iface";
+			label = "RX";
+
+			pinctrl-0 = <&rx_swr_active>;
+			pinctrl-names = "default";
+
+			qcom,din-ports = <0>;
+			qcom,dout-ports = <5>;
+
+			resets = <&audiocore_csr AUDIO_CORE_CSR_RX_SWR_CGCR>;
+			reset-names = "swr_audio_cgcr";
+
+			qcom,ports-sinterval-low =	/bits/ 8 <0x03 0x1f 0x1f 0x07 0x00>;
+			qcom,ports-offset1 =		/bits/ 8 <0x00 0x00 0x0b 0x01 0x00>;
+			qcom,ports-offset2 =		/bits/ 8 <0x00 0x00 0x0b 0x00 0x00>;
+			qcom,ports-hstart =		/bits/ 8 <0xff 0x03 0xff 0xff 0xff>;
+			qcom,ports-hstop =		/bits/ 8 <0xff 0x06 0xff 0xff 0xff>;
+			qcom,ports-word-length =	/bits/ 8 <0x01 0x07 0x04 0xff 0xff>;
+			qcom,ports-block-pack-mode =	/bits/ 8 <0xff 0x00 0x01 0xff 0xff>;
+			qcom,ports-block-group-count =	/bits/ 8 <0xff 0xff 0xff 0xff 0x00>;
+			qcom,ports-lane-control =	/bits/ 8 <0x01 0x00 0x00 0x00 0x00>;
+
+			#sound-dai-cells = <1>;
+			#address-cells = <2>;
+			#size-cells = <0>;
+
+			status = "disabled";
+		};
+
+		vamacro: codec@a078000 {
+			compatible = "qcom,shikra-lpass-va-macro";
+			reg = <0x0 0x0a078000 0x0 0x2000>;
+
+			clocks = <&audiocorecc AUDIO_CORE_CC_TX_MCLK_CLK>,
+				 <&audiocorecc AUDIO_CORE_CC_TX_MCLK_2X_CLK>;
+			clock-names = "mclk",
+				      "npl";
+
+			#clock-cells = <0>;
+			clock-output-names = "fsgen";
+			#sound-dai-cells = <1>;
+
+			status = "disabled";
+		};
+
+		swr1: soundwire@a080000 {
+			compatible = "qcom,shikra-soundwire";
+			reg = <0x0 0x0a080000 0x0 0x10000>;
+
+			interrupts = <GIC_SPI 328 IRQ_TYPE_LEVEL_HIGH 0>,
+				     <GIC_SPI 406 IRQ_TYPE_LEVEL_HIGH 0>;
+			interrupt-names = "core", "wakeup";
+
+			clocks = <&vamacro>;
+			clock-names = "iface";
+			label = "VA_TX";
+
+			pinctrl-0 = <&tx_swr_active>;
+			pinctrl-names = "default";
+
+			qcom,din-ports = <4>;
+			qcom,dout-ports = <0>;
+
+			resets = <&audiocore_csr AUDIO_CORE_CSR_TX_SWR_CGCR>;
+			reset-names = "swr_audio_cgcr";
+
+			qcom,ports-sinterval-low =	/bits/ 8 <0x01 0x03 0x03 0x03>;
+			qcom,ports-offset1 =		/bits/ 8 <0x00 0x01 0x01 0x01>;
+			qcom,ports-offset2 =		/bits/ 8 <0x00 0x00 0x00 0x00>;
+			qcom,ports-hstart =		/bits/ 8 <0xff 0xff 0xff 0xff>;
+			qcom,ports-hstop =		/bits/ 8 <0xff 0xff 0xff 0xff>;
+			qcom,ports-word-length =	/bits/ 8 <0xff 0xff 0xff 0xff>;
+			qcom,ports-block-pack-mode =	/bits/ 8 <0xff 0xff 0xff 0xff>;
+			qcom,ports-block-group-count =	/bits/ 8 <0xff 0xff 0xff 0xff>;
+			qcom,ports-lane-control =	/bits/ 8 <0x01 0x00 0x00 0x00>;
+
+			#sound-dai-cells = <1>;
+			#address-cells = <2>;
+			#size-cells = <0>;
+
+			status = "disabled";
+		};
+
 		audiocorecc: clock-controller@a0a0000 {
 			compatible = "qcom,shikra-audiocorecc";
 			reg = <0x0 0x0a0a0000 0x0 0x10000>;

-- 
2.34.1

