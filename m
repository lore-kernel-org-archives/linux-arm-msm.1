Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023637;
	b=CnnaCbkm6k6fHsspB91J0w6NI6n2JMjsg8gY+H9goW3RdHRyK0jdK6VGAfLj1rUzCZ8O
	 Gjfn86+sp7t0s1i/zgounlb/cgHn8JN87wV+wssX12iHFlKqXMnpA+mDNA+ySF+n9R/YV
	 IQJMOYBXshkYihbJgsaQWnTeIhDvayFOkFWRPj/zrLmIRIYpAc5inImniCq7EiwFzULFT
	 MpuJN2Mt05HrB0EuMxxulewCUh4XDOw6VDJLQ5+rGmkz/jZ5w8B/U5zYNprTKZ+3eSwwk
	 0IDqYLXvu74LYlm5sN+JPq4q9QIq/oFgrroh9gbrre9g206Xt5SqNXtt/SFmUBcaSsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023637;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KVDVerEsRMCShyb9iRjH6GbDDatMHcjDJV0ECJdglUA=;
	b=OFqCWrdREOXoIgCttMKX9kMpmGEfGLxls1zSMgOPB5eodxq+u6J11J6gtirDtOmj6VF2
	 6oNisnHqhxkVX9YIHgafpRxWQL2AkCweAEEpkS8yRUP1DsGsv52RTGIRZJ8WvN835BaW7
	 YUqCMY/wk+SQZYLHf7B3bjHKV0W7heW4pM2IMle8YUlQXw3r2UidvaNzhzwWUGfFsTPNg
	 AmzMFpnt+8CB5sDIuGr1Y+KXKWt2GwBy6oeX7wgYm93Fcf2gcns3xO9xm1dM7wC/VF2JW
	 n7ZyCrssLKDpBQPOsaQZysrCp8DdHK9oUkaVhHCWf9dv3lyk23m7utK8Wuf5uKx138A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Obg2KT6N;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MQc3we9o;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B6F5606A336
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 11:00:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B6F5606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Obg2KT6N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MQc3we9o
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pOYp2805061
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 11:00:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KVDVerEsRMCShyb9iRjH6GbDDatMHcjDJV0ECJdglUA=; b=Obg2KT6Nn1Yma4go
	raBMOdag8Kxb5EF50LJwd2Im6g/ii5CaDIRL50eNbiRL/Z8TUckBWMoFiOPyw1hb
	IbET8U49Mv/IKYAoUT8d+MkY8RW90D1fBuzfjpZHtRid70tzictuXR5T7XMHNrpV
	z/HOs5gXDGINpir+gakRB4XETDmUXYYQ3Zs5L5hyNerGBxHHCbp2VB2tWHD7t0Km
	lwShbNUo8ClVCS5s3IIUPCp/z5D6SZRrisVbNaP780U4ricIsbmUjTqFwdkXiI+V
	EXhkQ/erkrU5tJh1nqQTh1043lYN2dkRS6dh/2NIdFh4hD0+IsmGwTkraeXsMy6o
	QlsSig==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr6c5sgs4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 11:00:35 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b7f8421792so1386893a91.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 03:00:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798023634; x=1798628434; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KVDVerEsRMCShyb9iRjH6GbDDatMHcjDJV0ECJdglUA=;
        b=MQc3we9oZoRUGeP3v1X3ONk7CffyQOJzirynDoawl1x9TXq1OhB65Z/nUi9XAQr12T
         EOQCOHQlW/oDoL4vKlY0TKcrPmSUt4bcUpMa5CyEXsW9Ed85LuNumqGU+TE5bGmU6IEb
         hI6ZEOLTp5mRNWhyqwK0VVWdU07jQtUHAxggixZnOc7GBuz/rwAiOR+L1HG5Gg5B3T8l
         s3l65PBqMnZ3bgTqQEhAv08wD5c3/HDr4S+ayCJUxewohPxMDKOsnWnMK5igOE9bWNHL
         /ljm4R8LPfcaQT+BDVZs+C7VnY3y8vY2S3COIw3tZw3RxpW8C7cyw6UXS4SvlRe8+EMQ
         Zw2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798023634; x=1798628434;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KVDVerEsRMCShyb9iRjH6GbDDatMHcjDJV0ECJdglUA=;
        b=iyJU43/FpWYx0zRFl+dXxzE3ZtfHqkgSp/rI4PF4JVX7Vdz3ai+nOY1uJF5Ye9IMp6
         wjKd58oml/z+/RH72X047yCU2q0tF4rrLR9Hdwz9Wy704POrge15UrzUt3DelCMFRmZ/
         x9Ad6Wozl2Xi1PVGoqNbHjLLk35B+3No7r140feKgtDd5D3nL1SlSy5Mr0lT3S9mOinJ
         s0M3FA8zfRTjkAkqdMSfSDKaC/BYLOt0KDJdOGqPwrfPpVk82yTfewlHBVnM5CCYuC0i
         0aFWROoJFaHAubYYA9DQKtHwU5Fu1K2wMu4PAupTPtgydP9XHVKnukcL40Rnp/0cD4UQ
         VDXg==
X-Gm-Message-State: AB4q+uGRSKShuCkxKUs4otiwPaOy/uFbaK4Dy9PdSDAb+gVZIIAd5c3M
	VVa0FveXyG6pAZBvmFAHbdn3tKA5bsN3k/t0SMxabf/tzEv0Z0BpbklkkJ48XQg6LU88hdbVS8s
	q7iU5+wSFfm2Pmy9lfAe56DWdknQpN+sMtwrRweLxLPgXCnl79OCnmdgFS+lTWnXfsz65
X-Gm-Gg: AZFdTZfNc9yhpPJX0Bzm8VbnvbD5LZ9pfzAviXxG9EZF/Xu5ceFy7zlP3JNEkqc8qfZ
	4wWLWtVnWc8AcvuQqqj++K9jxcqHZbq8O1yq5I1IAu7bi3SIdpZNFTSbEFw1cUVPmJUt68AO82v
	mA0Lo/rbbXWXfp+uzWEr1sBIELU38H2h3ABfhLvrigdwX/u8OM1kitd5DbDVSxnkXbLI0Wu3Las
	GS8stlU6D4cjywZ8/N0UQ4Tle//4OoNd06QcdcK24mjeUQwrS40/qJnmWkwSxeD7EVHJq6QgsfG
	Ak+CtLafyWedek0axxhYM9l0Q4QJTW5NHxjBCgSLJj1xDZy/YI43SJ/66v70rYRCuOw19AJFEp5
	oTK1+huXM50cA2lvLVvravjjq0X9YRnMNy9yQIKaKnN+XaFmUywz+ADhzQ4C44ys1Eni0HfZbvj
	2Ds37SL4MktS7dUF8=
X-Received: by 2002:a17:90b:1847:b0:3b8:b65e:264b with SMTP id 98e67ed59e1d1-3bbbb8e08bdmr4420596a91.55.1798023634295;
        Wed, 23 Dec 2026 03:00:34 -0800 (PST)
X-Received: by 2002:a17:90b:1847:b0:3b8:b65e:264b with SMTP id 98e67ed59e1d1-3bbbb8e08bdmr4420544a91.55.1798023633736;
        Wed, 23 Dec 2026 03:00:33 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd1ef9af6sm3296897a91.1.2026.12.23.03.00.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:00:33 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:30:05 +0530
Subject: [PATCH v2 3/3] arm64: dts: qcom:
 monaco-arduino-monza-camera-imx577: Add DT overlay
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
Message-Id: <20261223-monza_sensor-v2-3-b1abc59269db@oss.qualcomm.com>
References: <20261223-monza_sensor-v2-0-b1abc59269db@oss.qualcomm.com>
In-Reply-To: <20261223-monza_sensor-v2-0-b1abc59269db@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798023605; l=3758;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=27ouODUoPKgnCna07k6yZjmWSyMJ74QBwIbppQFhNVE=;
 b=46QJEgduSy1sNx5RfMdHza02wuKdYiSzvzzaSVprAbYpSLrDQmCWHMPAzrquWTYOCvhgXVecc
 CUAQSShbz1iBBp1BK4U1XKLNEStizGWYnTwv6+4N0m7r3YpBqKFjSOp
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0MSBTYWx0ZWRfXzkEpCJFSEv+W
 gvuqzC0ivuvsowza1KRLvo/324sGI1esnquIU/NTyoOGHKp4bCzBIjPyGpzE51CsVeSAoP1b7mQ
 en75+jZuS0mPpHP+qTT7MwNXlM3W1nmUhX1D0xEFYCtzKqL2mCNHLe88oZK9j9pXmM2hd0TBItL
 +gu7O0EIc7Gv7kML6kbTTDKBAPFiYUgLCo1qrO5LHtg0RxX8e0Za/AD4VrC6Zv18bo8j0zY8wAx
 /E2T8+KlhW4G2WWkHNAmRwuv/PNfsbF/70qQJv5e2HV194zFz9yS2MLf++AldzqZWr+futcWrBc
 QcugYAovoyqjziEj2mnDYlWhH4XKkpNDW1hxzeaGKNUTfpAwzlfgLwHk+twjUi4VER/7SFWqs57
 t5kbIHBn5ydn4OM/NMl0ayc7R9A9duKESUQRIfnh/LozAMteeUYsuCT579l1FwmH3g6vwxIM7a9
 aY2VqNI0eJjrMYV5jsQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0MSBTYWx0ZWRfX32H54gRs3Cv6
 nTgx+dYxNHEwC5RFyBg6v2cCGYZBphfhxK6qtwTOtN2nJ4gr08JCpG2ZdNQ0Bd+Gp4yt54eT6l1
 N3uw9wEwhH35468WRPHK7U04ufQadok=
X-Proofpoint-GUID: hPOCofiu9WDLQc5cKB28_F68qmvWFnn2
X-Authority-Analysis: v=2.4 cv=RbYFmFtv c=1 sm=1 tr=0 ts=6b2ba9d3 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=nFBmfCUKH4FirDOTGbYA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: hPOCofiu9WDLQc5cKB28_F68qmvWFnn2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230041

Monaco Arduino Monza board does not include a camera sensor in its
default hardware configuration. Introducing a device tree overlay
to support optional integration of the IMX577 sensor via CSIPHY0.

The IMX577 module provides the sensor clock from its on-board oscillator.

Co-developed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile                  |  3 +
 .../qcom/monaco-arduino-monza-camera-imx577.dtso   | 71 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/monaco.dtsi               |  2 +-
 3 files changed, 75 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 61659615615ea764d10ce2682d58c810a9cda087..0ddf349fbdaf8f2edef9455d84cdec597084baa9 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -94,6 +94,9 @@ dtb-$(CONFIG_ARCH_QCOM)	+= milos-fairphone-fp6.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= milos-nothing-asteroids.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= monaco-arduino-monza.dtb
 
+monaco-arduino-monza-camera-imx577-dtbs	:= monaco-arduino-monza.dtb monaco-arduino-monza-camera-imx577.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= monaco-arduino-monza-camera-imx577.dtb
+
 monaco-arduino-monza-el2-dtbs	:= monaco-arduino-monza.dtb monaco-el2.dtbo
 
 dtb-$(CONFIG_ARCH_QCOM)	+= monaco-arduino-monza-el2.dtb
diff --git a/arch/arm64/boot/dts/qcom/monaco-arduino-monza-camera-imx577.dtso b/arch/arm64/boot/dts/qcom/monaco-arduino-monza-camera-imx577.dtso
new file mode 100644
index 0000000000000000000000000000000000000000..dee2f4d8cb5876b677fac0ca641704ba90d2ee9e
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/monaco-arduino-monza-camera-imx577.dtso
@@ -0,0 +1,71 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+/plugin/;
+
+#include <dt-bindings/gpio/gpio.h>
+
+&camss {
+	vdda-phy-supply = <&vreg_l4a>;
+	vdda-pll-supply = <&vreg_l5a>;
+
+	status = "okay";
+
+	ports {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		port@0 {
+			reg = <0>;
+
+			csiphy0_ep: endpoint {
+				data-lanes = <0 1 2 3>;
+				remote-endpoint = <&imx577_ep0>;
+			};
+		};
+	};
+};
+
+&cci0 {
+	status = "okay";
+};
+
+&cci0_i2c0 {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	camera@1a {
+		compatible = "sony,imx577";
+		reg = <0x1a>;
+
+		reset-gpios = <&tlmm 64 GPIO_ACTIVE_LOW>;
+		pinctrl-0 = <&cam0_reset_default>;
+		pinctrl-names = "default";
+
+		clocks = <&cam_clk>;
+
+		/*
+		 * The IMX577 module derives its supply rails from the connector's
+		 * 3.3 V input using on-board regulators, so the sensor supplies
+		 * are not controlled by the SoC.
+		 */
+		port {
+			imx577_ep0: endpoint {
+				link-frequencies = /bits/ 64 <600000000>;
+				data-lanes = <1 2 3 4>;
+				remote-endpoint = <&csiphy0_ep>;
+			};
+		};
+	};
+};
+
+&clocks {
+	cam_clk: cam-clk {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <24000000>;
+	};
+};
diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index a4943cbcc96c72e46af1e0ba4a249a77e6490311..95f467a333b793c2903bd641cfd57efb5e24bb0f 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -29,7 +29,7 @@ / {
 	#address-cells = <2>;
 	#size-cells = <2>;
 
-	clocks {
+	clocks: clocks {
 		xo_board_clk: xo-board-clk {
 			compatible = "fixed-clock";
 			#clock-cells = <0>;

-- 
2.34.1

