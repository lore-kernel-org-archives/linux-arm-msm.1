Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574216;
	b=saSDND8Au+w5s4tG94WYwBBECUyOSUHCVU1bZBSkF3FFhzXYwFvz8zaURQE9Iy2VyIBu
	 +VmrIk/uVoMjhdsmKIlddaOat43IDQ6ULzUNeqERFbjmKjeZy9UbXtmUYNPeXhSfDz9Cc
	 v+PY2wBBh99vB0WN66V6eF14GDK4SXuli+4JGAvCQ0DJ7ebH1OcYM+PYmNwQNyxHc+VEa
	 hOaICYPifKgmIPg1IKLQe2P6aQ62GTlfAQQ5KRMBVZWFaBtCxtpYtpxKuTchGjWxvQjsH
	 EbEt8Bf1XZhW0YQcchmlnZrxqMaP5767pKKac4Gwy2BT5q8huID2Yx9fdx7CtFQy8MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574216;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=kWkU57URaFPh05nWqQ+LSAOnNtaHdZThq1Ckd/Kh5Gs=;
	b=erYcJPD/5iNdm5I410uTvQDSIyK3udylrwdw1jQdPmFV3FhzSIUT5HDGKgyf510GFzy8
	 dXBt22u84FSJTW9b6nND6+f2Ycd1ebbhdxN3WH2mCmILn5jDJtESNHF9bySBRHlz9sofg
	 UXyrBg4jE0Hc/K3YVbr3Kjnw8MDoO8dUpcyAy5ynNMrIMAytO+zJeTVsR9e+PeQFgFWrf
	 Se3T0bu6ay7qU97IRIxzZ/r1axIPf3+5Z/1otlq/gNgep/Se8fz/EHsJ0+sgI+GouJ6WK
	 /D2JtjLALcPpo3h4R5Qfmd26bcRYrouRLUQh0mY/mXUIzzXh92qoUgy+EDynsnUspXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lwBCsrsr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IOFpRFQ7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E0EC606A336
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:10:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E0EC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lwBCsrsr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IOFpRFQ7
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bQwN2597933
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:10:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kWkU57URaFPh05nWqQ+LSAOnNtaHdZThq1Ckd/Kh5Gs=; b=lwBCsrsrnNOz8qim
	KkQ8LW/NWr4S3/tR27Ru47ukGcC6RbgPd25Jlhv/R6sK+82cRzwiqowznp+P1uC4
	b5/m8KuGuZizh11QZKdiWaTD7IVqSS/tCdXSkfrJteIuNp5ut9HbQQxRSpAmEcpe
	gi4gC8BMfBrC8/Ko+9bFa7gDsis2DmKuz1PR/nu+z1r6fpjMUvYzQAkeADgDUPvD
	v2qr8r3hgPpksVPHY2wseoi4TAZQMKSa/+VeCIOFyA8S/RJ9n3i1u2xz8Gp5OE5O
	FO6KVKilBr5smb+BOJ54AkrJ1W+57+BeR2anxIOKEPvZ3/vpXkItTToYXayqCPX/
	8TVKZw==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunvc0j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:10:15 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921e4a71d6cso22393366d6.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 22:10:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574214; x=1798179014; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kWkU57URaFPh05nWqQ+LSAOnNtaHdZThq1Ckd/Kh5Gs=;
        b=IOFpRFQ7mQihht8uynOY3SCPHb8OEe9e+QlzRmjPVk9HM9XznaOK19hUN7W5Dbg4mC
         VTNefuL3Ra5KlNWFQYUoW/iTjnDsulRWSgWP3BBCvDTyehENF8YJs8AXnjbSwYE2tTbm
         FYoqz49z1f4eVWixBZqM9zXTpAwaP924kNZlx6XHfx/dlxSUuN5RWLLjFTNHn9dx2+MJ
         YE9u6nLtNmLCcmaua8V0yjVsQbd5PC7rkTQJY2NZfvKOx+Ic4K25bQO8u+b80vaQNQ9H
         AwtCezzmFHkSby33fzUD7yqRIgP59jBHpV3tZ+Gw8727ruwpQFi4/z9Epu1wtZzobyNm
         NQew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574214; x=1798179014;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kWkU57URaFPh05nWqQ+LSAOnNtaHdZThq1Ckd/Kh5Gs=;
        b=S2ykoXbdN3Pdmsam/F+rmwWS16Xw+Njvx6b4PKwBPLLZVNcrOG5QWaE0yUNkUWmv0Z
         WDaGUbtseqjL/IX1UhDLDyDcXXSW/GqQ61rba2i04kPTKfNS8kF88E5lfkRFzctcedQz
         EHXxGSelJSXy5ykcUAPwXBUD4nXA5xHwHynv7N1QtTlqhp/GqdUkzwxc2erFHq4hqCVk
         hsmT8D7e80gXfmzNYG/8K6JX2pChnFsoVN4YQPQVIE5v9Keqw4Uv+PH24Zsj267lqVWo
         nmQ/shj0Gf6s7AfMzjNaAwxLHEnqCV3MjjWHhlqlqhQ6/sF/pykO/AzOTQKnEV2Wblli
         vVkA==
X-Gm-Message-State: AB4q+uH4JdZgb2/bb/4/9BySXp8LjQm1S3SM2kBS6SpgryeYta+UEXew
	X7fh6zAsM8DEz9AFMvwrSPUjCsT/Bsj2b73GMCrDljwIWe2qRoaisQKblql/HYjRYIBgpyTtF4B
	ZtXScUtUkRngfg/eUUTn7yH4uxnCRHhXQbCQPxRIpRiTXQYADK06atZi0q005j8+isBw4ofcDoG
	+1
X-Gm-Gg: AZFdTZcexVFuVA/SqnpLIRl7m8aatBk6UzFkL75Sc5tA6QmObFuwU9WFa06cv+gX5Bm
	2pjKYwqZ7QQrenetbcUZ9MR8+oOqCNji3nzN9MezaIo564ugq7sppP4Ix37mzQiikjaizc3ju3l
	XBpZHMBN1+X3CmyS+kZaBbDbzyaEyFR+J12TiVocvdVivWQYdD153mnXZIOLqJlugepArgDmQzK
	yKCFaBur05di0bmdFSll8TbBTa6KfLP7QWXbsAr5jlp4DoAoXIsLwRD0U6j6Z9jy11y9cyifx4E
	S/Y6dB5hm6uDjPNv6UXrF6RpXRdNJN1zrCuStYd7A/Myq0YeeOod9A+hkHMbQ2Ft8QKGJdJgzvT
	xF+BFrmUunZHOtSrgjmlfIcLHplrc4Ulsw0xFvwt9/LSO71Y1jAp8uGbx+Jvl2E1YgluKWkGOfV
	SB+/VsNcLljrnGKJ7toMW69elHI0CxzLoX/RpCg7mGWfOARn3UTw+dai1G64cX4K6ecGzv2LRq
X-Received: by 2002:a05:6214:328c:b0:921:3541:ed1a with SMTP id 6a1803df08f44-9245336feadmr88605546d6.32.1797574214371;
        Thu, 17 Dec 2026 22:10:14 -0800 (PST)
X-Received: by 2002:a05:6214:328c:b0:921:3541:ed1a with SMTP id 6a1803df08f44-9245336feadmr88605296d6.32.1797574213946;
        Thu, 17 Dec 2026 22:10:13 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.10.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:10:13 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:09:37 +0200
Subject: [PATCH v4 16/17] ARM: dts: qcom: msm8974: add the USB3 controller
 and its PHYs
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
Message-Id: <20261218-msm8974-usb3-v4-16-c57330e55b5e@oss.qualcomm.com>
References: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
In-Reply-To: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4091;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=AUyLEdVOhB0QHDbCkgO3yQ/Oc3BnUB5F4dT8DCZXdVI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJM4kk62Xx07hrRmC7c3w8Umr7YM31NKzwDj1C
 jIEoSXDyVWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayTOJAAKCRCLPIo+Aiko
 1SwDB/0QFh4HW99860wZoRYYAr1csv/GqH1SupzTcOzatuI1gFqzWa68BpBJJk210TRQqU70mCg
 r50gkIcORCfrxWIMV6gsItaHaFgfO0o8Zd0Cy76CYTxjvut6j/wYi++ZnwVV/qzoVRUI19F68Hs
 B+39wMKiAV7I7en51+11rDqn32/IPcrhRDumhdExrAc3eAs7E/cpm+KpqNudFUxtpNsVcHv5965
 keKcvdWlFJyh6N67NY13ThQ1nSey2arrjRFIEaSeirKo5XiCWhhRMClyEtaGe+aAetUauA/88+l
 dxTqCm47OaLJKZjsyPAAxFGLHnbRO6Pj1M47p3nRll2a3SyL
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX2wXso0IwAI+5
 XaPA0fGS9kgnHicEH3TIMoIIs/hAZFwPPlJB6QSliokqxfHeZEIT9nYqSJBDkfg5nI4L8Ly34ag
 zv1xsbjJb8WySuxfN5IhDMbT8z9xFLM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX1N2OjaEo83cx
 6Nu8/tpyPPPT0N3vLwKSi0mBjp7H2I//YpmzdGwdLzHZl8O05XJQUzqSn3SViLNbdIjOaM0ifUh
 UyFptVJet8kzEWZleFiNCjgLROC8N/C+AqIOPAtWvBan7rii77vGwdbj21B4g4KuJ7WOhr1zxJ7
 Vw67sJxBH1eiDzYbfcHM0egcWIg1z+4U7U5XUSCiHVYE8SJufLpEQ/PyFyFhgi5WW6YMIKN07Cr
 bLq67v1q8FHnoy2x/T8POcQZ59/RdpLHo2CW93GVqX1nMsT+MUlFYKkzdtpNEam8bbyijX658v7
 rd83m2XdE6QLxhEdHCVQS6HvRceNcLYc+AuS16nBjKwUzoYrN8lbgjvBhedGDYoAtOZzxfBib3D
 qn0YbSfrkxGaNtaRDPyR+ti8MCElVf+PVsP/qd0oacK8EmLkH/dGPhSlioQ5ITFs+DDnYNDbug4
 XgdQfRay8lIsol3rMrQ==
X-Proofpoint-GUID: r_x0hx9pBQGlSL0nb8ULr0hnbF0uxZoq
X-Proofpoint-ORIG-GUID: r_x0hx9pBQGlSL0nb8ULr0hnbF0uxZoq
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b24ce47 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=QnswvV2fMJ7hIk_PukEA:9 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180024

The primary USB port of MSM8974 - a Synopsys DWC3 behind the standard
Qualcomm wrapper - is not described, so boards can only use the two
ChipIdea controllers.

Describe the wrapper and the DWC3 core together with both of its
QSCRATCH-controlled PHYs: the HS PHY at qscratch + 0x00 and the
SuperSpeed PHY at qscratch + 0x30.

Both PHYs get the USB30 master clock, which clocks their QSCRATCH
registers, and their reference clock: the HS PHY runs from the CXO,
kept alive by an RPM vote, the SS PHY takes its reference from the
pads, driven by the PMIC differential XO buffer (diff_clk), matching
the xo and ref_clk clocks the vendor kernel hands to the DWC3 wrapper.

There is no USB30 GDSC on this SoC; the controller and PHYs run from
VDD_CX, which the vendor kernel keeps at the nominal corner while USB
is active. Let the PHYs vote for it too, as they can stay powered
after the controller drops its vote on runtime suspend.

Like on IPQ806x, the PHY nodes overlap the QSCRATCH region of the
wrapper. They cannot be children of the flattened DWC3 node, whose
child nodes describe the USB devices behind it.

Both PHYs must be described and initialized even for high-speed-only
use: leaving the SS PHY dead does not just cap the speed, it confuses
the upstream-facing state machine of at least the TUSB8040A hub on the
APQ8074 dragonboard, which then connects but never answers enumeration
in any speed configuration.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 73 ++++++++++++++++++++++++++++++++
 1 file changed, 73 insertions(+)

diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
index e405cf754c57..75ef02f2a675 100644
--- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
+++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
@@ -497,6 +497,79 @@ saw3: power-manager@f90b9000 {
 			reg = <0xf90b9000 0x1000>, <0xf9009000 0x1000>;
 		};
 
+		usb3: usb@f9200000 {
+			compatible = "qcom,msm8974-dwc3", "qcom,snps-dwc3";
+			reg = <0xf9200000 0xfc000>;
+			interrupts = <GIC_SPI 131 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 180 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 133 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "dwc_usb3",
+					  "pwr_event",
+					  "hs_phy_irq";
+			clocks = <&gcc GCC_SYS_NOC_USB3_AXI_CLK>,
+				 <&gcc GCC_USB30_MASTER_CLK>,
+				 <&gcc GCC_USB30_SLEEP_CLK>,
+				 <&gcc GCC_USB30_MOCK_UTMI_CLK>;
+			clock-names = "cfg_noc",
+				      "core",
+				      "sleep",
+				      "mock_utmi";
+			assigned-clocks = <&gcc GCC_USB30_MOCK_UTMI_CLK>,
+					  <&gcc GCC_USB30_MASTER_CLK>;
+			assigned-clock-rates = <60000000>, <125000000>;
+			resets = <&gcc GCC_USB_30_BCR>;
+
+			power-domains = <&rpmpd MSM8974_VDDCX>;
+			required-opps = <&rpmpd_opp_nom>;
+
+			phys = <&usb3_hs_phy>,
+			       <&usb3_ss_phy>;
+			phy-names = "usb2-phy",
+				    "usb3-phy";
+
+			snps,dis_u2_susphy_quirk;
+			snps,dis_enblslpm_quirk;
+
+			status = "disabled";
+		};
+
+		usb3_hs_phy: phy@f92f8800 {
+			compatible = "qcom,msm8974-usb-phy-hs";
+			reg = <0xf92f8800 0x30>;
+			clocks = <&gcc GCC_USB30_MASTER_CLK>,
+				 <&rpmcc RPM_SMD_XO_CLK_SRC>;
+			clock-names = "core",
+				      "ref";
+
+			power-domains = <&rpmpd MSM8974_VDDCX>;
+			required-opps = <&rpmpd_opp_nom>;
+
+			#phy-cells = <0>;
+
+			status = "disabled";
+		};
+
+		usb3_ss_phy: phy@f92f8830 {
+			compatible = "qcom,msm8974-usb-phy-ss";
+			reg = <0xf92f8830 0x30>;
+			clocks = <&gcc GCC_USB30_MASTER_CLK>,
+				 <&rpmcc RPM_SMD_DIFF_CLK>;
+			clock-names = "core",
+				      "ref";
+
+			resets = <&gcc GCC_USB3_PHY_BCR>;
+
+			power-domains = <&rpmpd MSM8974_VDDCX>;
+			required-opps = <&rpmpd_opp_nom>;
+
+			#phy-cells = <0>;
+
+			qcom,rx-eq = <3>;
+			qcom,tx-deamp-3_5db = <22>;
+
+			status = "disabled";
+		};
+
 		sdhc_1: mmc@f9824900 {
 			compatible = "qcom,msm8974-sdhci", "qcom,sdhci-msm-v4";
 			reg = <0xf9824900 0x11c>, <0xf9824000 0x800>;

-- 
2.47.3

