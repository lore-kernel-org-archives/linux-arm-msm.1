Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380821;
	b=F4B9CuVDavvYSe2Whtf3cfTaoVNOxVgELBHauD/B0ByeNlATjdhEpxscknPdFgt2vDxX
	 k2KqnYFUYldhPLYY9h5l+afWzb7AH64viD6eQ0QLDJQ7KB0zw1c7hug8nH3NYt0/SDhPS
	 4fEQBGVsZbtM2Xm5QQfkJbhIXWCPiI6Voi192zpgcwNbXGnyhHHVulACRj1J5k0cfAlOD
	 MhuvIWdeykLshO043D4fnHUoLz/KEigVfhrqs3QucDgKtlfEKZJTEmLlddL1bBZ31oOCb
	 4IaBj8NetVepurdtsSnigRqyWmttzSq9ql3ncl0VmrB1vE9DxVcTtOtMa03Usu0Pf6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380821;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ALl0UT+Ih5068pcR8z9yXRmPRD0aoUgCNlUBRKol2uA=;
	b=AMp+Mq/cX6GALaKZLlNGZUyQ9BQBlGK3M3Deov4UDADA+X2PuzetCHUdus5ZZiQo2Vct
	 7W07wGfTRT3YLrPGF8oTGE0eSkipJTVjiGVafGkt87Wy6YsBfsSwfDVUVj3LUAvaMAoAN
	 6WKXc1rEUN5Km5zU3fmOubsQpl0xBvKbfmyxPidOunATgSsWTHdvGh+CqO5U6z+HUfGmy
	 Nfxd2V0RnnKE7LIBiGL3WD6fDAJ6Aj2biK9qjPr6dqroHxVScooqrgXjKBgPMWy/QYnhR
	 tY00t62iEQsvSeT3MGrg4llC6y/imfJ4t0RwS5ti1RUUpUK/wkqIKHLRKDDvmKisqpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R2YnQmtH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EfjD6l2x;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8254606A322
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:26:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8254606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R2YnQmtH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EfjD6l2x
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGQcF3683821
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:26:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ALl0UT+Ih5068pcR8z9yXRmPRD0aoUgCNlUBRKol2uA=; b=R2YnQmtH3p6FJrpT
	qCdEqhzvlxdB8mNfRBHIpS9pXjvpRosBBZ20t230nOBNNqMKYhwikKmgj2ah88tT
	2O8gyWbYgooJxfOpfBlax1Byiq8TSCBEsmuhVwhJKz7OzmOu53+s/M6x+qeTQpN5
	PL/4SsKILfSTyQrCwMh9szFhUz8uH3mK6BerB92cZXp1i9Yk+uSZuEgRo5bIjWS0
	PdGZhbhdDR2OTqPSQyOWuy0X+ygadOoBwdjsRKnzInG1t2oBniC5aa8Ip+xv3hsC
	rLK1iEemIXSP+LL11nSW06A0l/mKq9xouEBD0ZoS7+MmQ8CagR401xN58Na4bFB8
	d1tWzg==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp58wq4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:26:59 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921e1950a0dso24808886d6.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:26:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380818; x=1797985618; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ALl0UT+Ih5068pcR8z9yXRmPRD0aoUgCNlUBRKol2uA=;
        b=EfjD6l2xxFjbcrxsidYsYLj4lPWHgAL2cI7Y8b0uFs2KfjgC0W1/FNRm9SUqaTQnTg
         qfDPL0DF6HIgr90kcDsV0o8RYrF9yAACsTT1SYYsPGwN/JlkM+EhiFhsIplJocrAUSAJ
         HsMguFlFSvP/sCIGOVKSJe6zA0dvaOcPrtKsaxWKOIg7Fe4lWI7/2x9A6fUmlmcQxXLp
         rVM14d407nnX0V92pHrKtt3VGRPvpcQwir1PCMJlIdadafaZ/o7jxeQcDgzaMacNRtta
         dbiklxCUN/Enl2j0szRBylAOnOpXlzZQ7joBFL8hBwAITmBgeNXupfXx2uvBkgsmoj33
         tkDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380818; x=1797985618;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ALl0UT+Ih5068pcR8z9yXRmPRD0aoUgCNlUBRKol2uA=;
        b=YIwNkbI5BC/ChFdGsl4kOwUv+57bXIW6jypbcMuDJW04Ohp9Lm8imOWH3BIp+PjeYp
         w4LftKEYFuRW1mcqwtzigfuYzlEUNyVpMPlz3ZPuVScF+2pDo1hfn2qgI26AizjTwT3g
         OFqjxQA/RAI2jRpOFaSXg7Ax0IJpdx6568wdR5+QoDqbCdW3ae3X06cxeg9/LwL9FL8O
         rVElPzkUFn0qzyAZm/ndeMBlbDJoVffwHJa2eV+O1bE2KGra2Es+grGpVh2OiMcp1wEI
         tXx/ZdWzK136Uis68StvCEkB7VzYbZEg3PIdvQqgqGWcRVegF8gAh0mGC7Xny/WactMH
         sZNA==
X-Gm-Message-State: AB4q+uHWGGEW9ILhijwpxvxZOZOHkcUvVLLJUJxrD9h8/mqKVjP6cd3Q
	cHJ7DM6vnctRksHJatplP+1CXYKGem5z7ab0LaOZtHln8HA9cS5h9/e3linLebKkyHUCs+Bw/Y5
	BDOcKiJVOv9P9W8p+dNhGXP8dFBEnuHw/lLnMia/7pjCNCrbyUasdnjSI7vgL4tt84+sF
X-Gm-Gg: AZFdTZcKiQekysyVbu+1nR4pwpUT3RYLrpcKauTUNJWbrzEMvu6E5RV2QIkXhcREeTD
	ukCPwMXJmaRI/IP1ddRACUtxpZQ5bK89qm7wUXo+HcHIpJI7i/QTsjoWR1NU4FF0czgObySyVoP
	2dDoctu8iyGWXwpcpS53xjqi5JcaJipS+f5vWf6CDiK+JMXQkyOZgp4t4juE1CET0G6cUH7faSg
	gtkymYHbHB4iS/2OQuUIQUfVxrAu7rVFzyAgo0fYVR6Rp6z0ahilRh3Wgxs7GzXtOmYfntyyXdw
	XG3qJW8PAkWI457bkuo0yMmRqmUQBxNnTlP+1gtxiKXB9exwj1P5Qo6mPpAKFHoBv1NSn8bsz31
	d/HJnvsOuvu/cuJmzxXy7iM+oi9CCBbjyGR3XohuvROBpi2c9oa8V+zdzajAoVf9YXFRSjBu/8j
	foAPrtG1+jmc3vQ66ep5kOywD+Y3wXhS0xjkQLEYvTjFNAu0BKGql3483ll9eHodI6zHGhHZKi
X-Received: by 2002:a05:622a:1914:b0:560:3344:fab4 with SMTP id d75a77b69052e-5603dceb503mr20250661cf.25.1797380818240;
        Tue, 15 Dec 2026 16:26:58 -0800 (PST)
X-Received: by 2002:a05:622a:1914:b0:560:3344:fab4 with SMTP id d75a77b69052e-5603dceb503mr20250361cf.25.1797380817802;
        Tue, 15 Dec 2026 16:26:57 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:56 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:24 +0200
Subject: [PATCH v3 17/18] ARM: dts: qcom: msm8974: add the USB3 controller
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
Message-Id: <20261216-msm8974-usb3-v3-17-22f424155c58@oss.qualcomm.com>
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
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
        devicetree@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3713;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=N9MHP/z+g/E2xmT3yQNpZpAaqQELM1EtOQjZj/cmffI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdquLBjfO56MtTHUMmNsUa6SrnJq50DHdAnG2
 Q89xAVsRp+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHargAKCRCLPIo+Aiko
 1SC8B/99STxxvPBKvZFXRDS36z1xu0FtjarMjLjVvZ1xcAeNpfRoAziEc+fDCQpiRcq6ufa8dXq
 Du2azK88EZgA6OMjl8q+Wp0+ZxG9v00AK9E9wjVec2k7KsRYqbS+E+AoxkEBLFUItRmqnZY8s2r
 Xr26b7zhh6tyoKMO/nEOEnt1lH3JdjY1EdzK1dqhMnY1kRoXXQUbSzWwMdjk2WYsZenVnKRiwR9
 t60bK1q7Yle++taSZ4nHAtftZtogD8bVJTHQHK9dl3zz/NmLgz8tU36V4RssN6O3RMliw+mQYor
 UbVjL4rO3v+frUelRxC+RDX5Vk4iuxg7KtB9YiOn8vplGyGs
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX1gj8Belyq5q4
 9Ig2boH4wBnT37LTBkTlC9+rg0NOole2vqqoXNC+REy9nSeiSmuSQzbZ2rP5te/3OdX0iUdyidl
 uDoOiErpBca06fiEHCiOclSyjvQGLpI=
X-Proofpoint-GUID: jgCqQaqZR_cQhA5p5uxayGD93wB63_e7
X-Proofpoint-ORIG-GUID: jgCqQaqZR_cQhA5p5uxayGD93wB63_e7
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b21dad3 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=QnswvV2fMJ7hIk_PukEA:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX9ZYQkDDyBEzf
 kJ8VNwItWB7GII277uJuUaVjmI7D8jzy2U2N11AMTGNO7I4mR5myKfGSYwUzgD44Lqj8oGOxJTf
 4+xsvBYnzx1ZgV2iOgzy5G5gSHf1QbBSLxpqAQfjxZRImCYRX4yCAlsIutgGJSU1IN1UzfX/9+2
 lAT1APVdUASJ7h4PQabIcEbQd2pb/BgNjV36oKpzfEOK4tJp8VXhinaTg4OTJUCe3odzbyoZNof
 vm+03eZfTiSFwPlrRbWRsICG4hzq0uh5eAri9dZ/fpQcxjMNW+5vn7BU0UmikGPgHt64HnfJVaP
 NUQu61U/4Yl8I1oJhfXmsOSSS2gAVXkHVlAMy7uM9q4/j387AWQ9sGSagaJw3d5WiNvnI2wInUX
 5rAHNCoILtdAZtItjFYRdxLoseS7knA5on4uOtT9qrkaIMSDp3HD2V3UzFJGEWALpEKYvvgworB
 SC4z+i0CUMBRHvZ+jKw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001

The primary USB port of MSM8974 - a Synopsys DWC3 behind the standard
Qualcomm wrapper - is not described, so boards can only use the two
ChipIdea controllers.

Describe the wrapper and the DWC3 core together with both of its
QSCRATCH-controlled PHYs: the HS PHY at qscratch + 0x00 and the
SuperSpeed PHY at qscratch + 0x30.
The HS PHY reference is the 60 MHz mock UTMI clock plus an RPM vote
keeping the XO alive; the SS PHY takes its reference from the pads,
driven by the PMIC differential XO buffer (diff_clk), matching the
ref_clk the vendor kernel hands to the DWC3 wrapper. There is no USB30
GDSC on this SoC; the controller and PHYs run from VDD_CX, which the
vendor kernel keeps at the nominal corner while USB is active.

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
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 67 ++++++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)

diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
index e405cf754c57..bc90520d5247 100644
--- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
+++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
@@ -497,6 +497,73 @@ saw3: power-manager@f90b9000 {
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
+			clocks = <&gcc GCC_USB30_MOCK_UTMI_CLK>,
+				 <&rpmcc RPM_SMD_XO_CLK_SRC>;
+			clock-names = "ref",
+				      "xo";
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
+			clock-names = "ref",
+				      "xo";
+
+			resets = <&gcc GCC_USB3_PHY_BCR>;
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

