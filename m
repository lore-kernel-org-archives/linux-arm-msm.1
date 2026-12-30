Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798612390;
	b=rC7IuTrCVudsH5jAuYsa4yI1xGqsT+dnW8Okcy1mDGUQmlj7SCXjtmGIs/UHFsPornUi
	 aTTycegpq32laKOzZL6bYhjgvW+diOrjjtVwMvAjcSi6u7p5eUiq0WKvn5Pb2oipFC7qD
	 BE4AUeLMY4HnhWjRlaJBBkPiZeMGFvxkP6c2ABVQDKO77nbVSzhC0ws+GeyKZYHmyob1N
	 5of4AM0yCmE5VTNJVhWSS2DmcI3zkhmU9T7oQR4llA+r/IuVnQVfImBQvxDKvu/WSc4CP
	 K7kuyzeaX/n3P4TrKhR45X57q2+w0ZksuNb/mFylTHU8s5ab5u3xMW0QH/b94In+PEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798612390;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=a7N679vjMU324xNf2GbGXCpeQhw+RthFAW3m7AIuvjE=;
	b=DRzi7LzxdYspiaJWxMQtLCB6Dl6x+prFpat9L/4dzuspoFxJUsRABEBXjfOZONrqJVBX
	 ukcc0pSiUK4ZR1BsoPpIEdSujSV0jYEu3ksk3LneL/R1HLDtZchwJtESFnCo6c8COFl1d
	 Yzj70Nj1TNoso8PM3beLYcWFUrI0HMY5PAG+21MIhbKeiqAhIMXYJKZpLdJdi9ZeUhrsq
	 Y2hHb24i8XEQht8yhPDz0P4Kk93yc37K98jxAPai63SmQ1i7fBJ5GD5J+IHw3bnCx7PCX
	 6ch0BFiwGS3C4pNWO3rNnIGyzMhKi9O0ppt4XD6zKM/lu8feWlwzm44rwfK7jR5/ejw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k6S7OLiC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c1+FXfb2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D839606A683
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 06:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D839606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k6S7OLiC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c1+FXfb2
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNcZnk1619794
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 06:33:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=a7N679vjMU3
	24xNf2GbGXCpeQhw+RthFAW3m7AIuvjE=; b=k6S7OLiC3kyXfmdX44psXv6S8ax
	2zKl4jJi3PO4VWtlsA4f0jGGpZdotP+UT9LgWuxnb8h7uRraQnjx7e7pbMZUuQhl
	XVoN466U8kmGnsxr/23jssLxIz6NkP2UJUT9Cj09ffAmN8q8oicFohKEOBZJSsQF
	mxLa7CfoiOwx8E7ycirbwMCRnbcaJIRey/pjqKS1K9c+Ry6BiKsmNgk4DC4Q6fLm
	LCS2+0LnSmq+oB9zJ18zpFZke+LH6mh0Rg9Ufi+x78l8BMdfq2pHL3c/RnSP5Ay2
	BP2LUnJtPQOKDZIjHXCSdUr1zNOo01dVHs7qYAoNlK48G9s/eiwMGkfMvQA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jve9xah2t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 06:33:08 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce1ba3fb3d7so4000928a12.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 22:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798612388; x=1799217188; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a7N679vjMU324xNf2GbGXCpeQhw+RthFAW3m7AIuvjE=;
        b=c1+FXfb2e05wvWYyK/1RXdgBYJDt60Zgt0j7cxqobGDA8n+gZI467JDYxBugNv9mXH
         mFBUpX/wPTZ2kHZQwYoJG0wis0zO6rceTTuKieInTZRO2ydyeT+gp3btHm9EMtTzU242
         XEUUhjfk0Oxvo7LgWRD2hSD194+zXhSNlggPIQa2LNjhID3JF0bybO5JmBQCLnahVrYR
         vBV/DDldsQPlNoCNeTyikd2Qx3jav09MnKW55ySQYCPjEPWqf8NBW1XW5pCWPxDawKyx
         BZ4hxzHs2eQbeHHij6lIL9D9FqLuPuhprPoY8DPetyyYJY80tD6+OwRvj9f+Jy6b0e+C
         F4GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798612388; x=1799217188;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a7N679vjMU324xNf2GbGXCpeQhw+RthFAW3m7AIuvjE=;
        b=gxugpkRleUYfZvqYW1v6gwUVDEbmewP8qK73Uze7HcScRQ24eS9YyYYfjzdJSHfDlu
         3lO20s8TaHUerzKsEGdFTHHFjujGB47bP5xb3BLR9trEGMySOCcSkP94H+hQmgcYwMD7
         gvySwZt1AQrDR2L36+jqv7BEwYkgx9yoHldB3r+UO0XU8S/1isP4uI/JVapTuuxaWNPg
         zXSEx2fA6bq+DjRYLn9aP0cLND24cANC8ojJLdV9arCgSkrZ8nb06IriZYbZr8vZFVHu
         Rdnvfnm7lSzKE03IG9iEUWgacCO6TgqzLizcINut7j0Sk1DypddCJYBKOAI5RaL2N2DS
         XVIw==
X-Forwarded-Encrypted: i=1; AL+hErFrAA7do4sgi9tdyLLy5sM7+Mm7Yi37jeT0TuOHR6wQ/inDV/PTJSH1RkZwrYWU6sRpc9MjA50gyh7lRyvC@vger.kernel.org
X-Gm-Message-State: AB4q+uEMg8HW/N91QYh+gGBlkNs3ovF7TykleH59Rgi5L2BvEhZlRKn2
	qZOp9+TpYLHRJQA2iMtZqDbCGQn7kRUK8I2tZs65pYM4X2AxzLILUVZTMjTB0Yb1IQzngnmuSd+
	GbduIrCQvnbuYFllRt97UOI6abqX55dW70EQSW8uPBN5AqwbTAU+fs9g7wlqDAGtOkmAKBP8se7
	YBF+A=
X-Gm-Gg: AZFdTZc1/nQk0nnv0CGEOGoHgoc3neW/TpmLoKiOGiYHrk+27c5MRbXFQELrtdqpfyE
	GJecIydzk0TMqZMx2mlPXcOrqsv0WTFakg+T75Wij3aUqWZp1LhGe5owkhidlxJXldSdoSRxg03
	rbKomJmJy3BjnAooKnmBEaN0zLks14SxPrNkyLURViIYWsn/EiGq9ItL9n2/9gi7u/4HrrNAK1P
	NSJgXT2zFd5qak2tEUZkZA5alTcSFRA71Dm+Fp4oX29DDm99eFJo8CnGBDTDcnV0M2UYEmFFgw9
	MPde7MJdgE1IJDbbCi5qC36wyxlWrv3N+V68d68rb/r2A59OJsuGj7QZYlEEV/gcsqK7Lt9uN7C
	TCS0US5pm5Saa/+eSlo/+SAgQjXXzP+PDmFBdKocwpVnWUyGUw7PDQh3uVuWaSFq4DnpTB73ru1
	4b5+d5tgtQ8U+qRPdx3A4=
X-Received: by 2002:a05:6a20:a105:b0:42f:772d:ebb2 with SMTP id adf61e73a8af0-430dd31dffcmr23536946637.13.1798612387716;
        Tue, 29 Dec 2026 22:33:07 -0800 (PST)
X-Received: by 2002:a05:6a20:a105:b0:42f:772d:ebb2 with SMTP id adf61e73a8af0-430dd31dffcmr23536931637.13.1798612387228;
        Tue, 29 Dec 2026 22:33:07 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc6csm23037014a12.23.2026.12.29.22.33.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:33:06 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v3 2/2] arm64: dts: qcom: nord: Add DTs for "AD" SKUs
Date: Wed, 30 Dec 2026 14:32:46 +0800
Message-ID: <20261230063246.2151156-3-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230063246.2151156-1-shengchao.guo@oss.qualcomm.com>
References: <20261230063246.2151156-1-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 8y1iG--Ha1rYIDjA9b8yNhu-a34kWGXn
X-Proofpoint-ORIG-GUID: 8y1iG--Ha1rYIDjA9b8yNhu-a34kWGXn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNSBTYWx0ZWRfX97eKMBnH920J
 6O/hZlTI7lp/CHx2PjtIzAIY1AdLgdAEFB+N84ZE8YdTejpeMqvA9CA9fN3n1M6+B375HLICMuk
 DZxqrItPrTEezG+0cuUXTmRS1oYCkBKksRXsEw9C9UseMcCvukqx8HomnaNGi3O0VyHh2A9C44x
 sqiNtFksEnGQ6TW58Cbl37y2RAfrbScx2VEZzhtT262LNyK2y/EjFmS7ImAdUSzGKSe4TDPF+Zp
 woOYgtxEF99mMSVaskBEinxomFZpIz2kdsZhKZkhq+66K/Aw2xeXp+TXGnrJPdeB8oDwuE9G72f
 RjdRP06+jOHZ8IpPXIkwlGjZc2SwxmaT762xjwzO7unjJ/66zu6UomKbj2u6DQP1Zt7xTJsTEnO
 aZiSBDsU0BaT9wDUhju5prabA/MSeHJh9jkfq15QNaeaDxhc94mpzQi24b+fCgdbgshE9Y4t+13
 JBM73YQ9g/wqn6W1vfQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNSBTYWx0ZWRfXyZoeQo5GrRu/
 GBcygf7CiH+BS71dlYxfPi12WFm5iXLcOM/H3puDeUeGuuAwIBwxYe8sf1F5gYUcv8ba3JMRoUA
 c9z0A/UrevdlyCJeXbCNW4mfMYcdR5c=
X-Authority-Analysis: v=2.4 cv=KYxHIgYD c=1 sm=1 tr=0 ts=6b34a5a4 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=yzENNbaWJlfnLhQGrngA:9 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 clxscore=1015 impostorscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300025

Nord "AD" SKUs, such as QAM8797P-AD and IQ10800MD-AD, have NSP2/3 fused
off. Booting them with the full feature DTB results in crashes when the
kernel tries to bring up the fused-off remoteprocs and the NSP2/3
CoreSight nodes. Both RRD and Ride boards are shipped with AD parts.

Add nord-sku-ad.dtsi, which disables the nodes describing the fused-off
hardware: the CDSP2/3 remoteprocs and their SMP2P nodes, and the NSP2/3
TPDA, funnel and static TPDM nodes. Add nord-sku-ad-<board>.dts for
nord-ride, nord-ride-embedded and nord-rrd, which includes the board
DTS and nord-sku-ad.dtsi. Add labels for the CDSP2/3 SMP2P nodes in
nord.dtsi, so that they can be disabled by reference.

The AD board DTS files override the root compatible and model inherited
from the full-feature board DTS. Otherwise the full-feature and AD DTBs
of a board are indistinguishable by compatible, and a loader selecting
a DTB by compatible, like systemd-stub with .dtbauto sections, may boot
an AD board with the full-feature DTB, or the other way around.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile             | 11 ++++
 .../dts/qcom/nord-sku-ad-ride-embedded.dts    | 12 +++++
 arch/arm64/boot/dts/qcom/nord-sku-ad-ride.dts | 12 +++++
 arch/arm64/boot/dts/qcom/nord-sku-ad-rrd.dts  | 12 +++++
 arch/arm64/boot/dts/qcom/nord-sku-ad.dtsi     | 52 +++++++++++++++++++
 arch/arm64/boot/dts/qcom/nord.dtsi            |  4 +-
 6 files changed, 101 insertions(+), 2 deletions(-)
 create mode 100644 arch/arm64/boot/dts/qcom/nord-sku-ad-ride-embedded.dts
 create mode 100644 arch/arm64/boot/dts/qcom/nord-sku-ad-ride.dts
 create mode 100644 arch/arm64/boot/dts/qcom/nord-sku-ad-rrd.dts
 create mode 100644 arch/arm64/boot/dts/qcom/nord-sku-ad.dtsi

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 238f75831f78..29d43dcbcc72 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -218,6 +218,17 @@ dtb-$(CONFIG_ARCH_QCOM)	+= nord-rrd.dtb
 nord-rrd-el2-dtbs	:= nord-rrd.dtb nord-el2.dtbo
 dtb-$(CONFIG_ARCH_QCOM)	+= nord-rrd-el2.dtb
 
+dtb-$(CONFIG_ARCH_QCOM)	+= nord-sku-ad-ride.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= nord-sku-ad-ride-embedded.dtb
+
+nord-sku-ad-ride-embedded-el2-dtbs	:= nord-sku-ad-ride-embedded.dtb nord-el2.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= nord-sku-ad-ride-embedded-el2.dtb
+
+dtb-$(CONFIG_ARCH_QCOM)	+= nord-sku-ad-rrd.dtb
+
+nord-sku-ad-rrd-el2-dtbs	:= nord-sku-ad-rrd.dtb nord-el2.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= nord-sku-ad-rrd-el2.dtb
+
 dtb-$(CONFIG_ARCH_QCOM)	+= purwa-iot-evk.dtb
 
 purwa-iot-evk-edp-dtbs	:= purwa-iot-evk.dtb purwa-iot-evk-edp.dtbo
diff --git a/arch/arm64/boot/dts/qcom/nord-sku-ad-ride-embedded.dts b/arch/arm64/boot/dts/qcom/nord-sku-ad-ride-embedded.dts
new file mode 100644
index 000000000000..67aacce71bee
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/nord-sku-ad-ride-embedded.dts
@@ -0,0 +1,12 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include "nord-ride-embedded.dts"
+#include "nord-sku-ad.dtsi"
+
+/ {
+	model = "Qualcomm Technologies, Inc. SA8797P SKU-AD Ride";
+	compatible = "qcom,sa8797p-sku-ad-ride-embedded", "qcom,nord";
+};
diff --git a/arch/arm64/boot/dts/qcom/nord-sku-ad-ride.dts b/arch/arm64/boot/dts/qcom/nord-sku-ad-ride.dts
new file mode 100644
index 000000000000..471ce9cb14ed
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/nord-sku-ad-ride.dts
@@ -0,0 +1,12 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include "nord-ride.dts"
+#include "nord-sku-ad.dtsi"
+
+/ {
+	model = "Qualcomm Technologies, Inc. SA8797P SKU-AD Ride";
+	compatible = "qcom,sa8797p-sku-ad-ride", "qcom,nord";
+};
diff --git a/arch/arm64/boot/dts/qcom/nord-sku-ad-rrd.dts b/arch/arm64/boot/dts/qcom/nord-sku-ad-rrd.dts
new file mode 100644
index 000000000000..95ae22d6e0fe
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/nord-sku-ad-rrd.dts
@@ -0,0 +1,12 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include "nord-rrd.dts"
+#include "nord-sku-ad.dtsi"
+
+/ {
+	model = "Qualcomm Technologies, Inc. IQ10 SKU-AD RRD";
+	compatible = "qcom,iq10-sku-ad-rrd", "qcom,nord";
+};
diff --git a/arch/arm64/boot/dts/qcom/nord-sku-ad.dtsi b/arch/arm64/boot/dts/qcom/nord-sku-ad.dtsi
new file mode 100644
index 000000000000..7c3e976bc14e
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/nord-sku-ad.dtsi
@@ -0,0 +1,52 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+&nsp2_funnel {
+	status = "disabled";
+};
+
+&nsp2_tpda {
+	status = "disabled";
+};
+
+&nsp2_tpdm0 {
+	status = "disabled";
+};
+
+&nsp2_tpdm1 {
+	status = "disabled";
+};
+
+&nsp3_funnel {
+	status = "disabled";
+};
+
+&nsp3_tpda {
+	status = "disabled";
+};
+
+&nsp3_tpdm0 {
+	status = "disabled";
+};
+
+&nsp3_tpdm1 {
+	status = "disabled";
+};
+
+&remoteproc_cdsp2 {
+	status = "disabled";
+};
+
+&remoteproc_cdsp3 {
+	status = "disabled";
+};
+
+&smp2p_cdsp2 {
+	status = "disabled";
+};
+
+&smp2p_cdsp3 {
+	status = "disabled";
+};
diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index 3d40ba850956..27a1cea55356 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -1013,7 +1013,7 @@ smp2p_cdsp1_in: slave-kernel {
 		};
 	};
 
-	smp2p-cdsp2 {
+	smp2p_cdsp2: smp2p-cdsp2 {
 		compatible = "qcom,smp2p";
 		interrupts-extended = <&ipcc0 IPCC_MPROC_NSP2
 					      IPCC_MPROC_SIGNAL_SMP2P
@@ -1035,7 +1035,7 @@ smp2p_cdsp2_in: slave-kernel {
 		};
 	};
 
-	smp2p-cdsp3 {
+	smp2p_cdsp3: smp2p-cdsp3 {
 		compatible = "qcom,smp2p";
 		interrupts-extended = <&ipcc0 IPCC_MPROC_NSP3
 					      IPCC_MPROC_SIGNAL_SMP2P
-- 
2.43.0

