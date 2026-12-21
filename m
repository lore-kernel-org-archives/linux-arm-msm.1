Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797821727;
	b=RlEDXZUPMw/5OUcnUOscFsNeD7ttobN1WeDUyjGtfDrlToE0NECvwROctVa3+XeUeDFC
	 viszqwLhh9RRoKJZ98FkhTZaM3oV5GwdVgqVuU2CigzD3GI8w56S2sADw/lBAwXOYSRP0
	 sZULdyP/UiYwUfmMmqHkX+7VJm3iFjlnVCm1oqERzolcqgZyzR+fcUpD7QNhnaxFX+xYK
	 yxrGajuez/ipu5pOXEeOpVbIMaYUuJs0ZqOHXcTqxn747CCrj+EkDhmRrIbewwmND5YOf
	 Qv/AzTJSRObCCuN0DjG574vRkvR3HU0+IUi3VDQQSiK9h/R75DakEzLRRDvNncZmkog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797821727;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cLmxZTFieg7K/LDR/h92VQ8v7nQdF0kJ1iYcLniAcnE=;
	b=1HObEOr3CrqR2SCMcC4bAWei+eRmDiO0Hm13MdS2EhcBLn699s5NVJF4B8TuTdThaGW3
	 QYAydKc7Htfroa2tk7JDvgTMPOaa27bQuzm6qxHgCsy2fa0czIxQrq5dNCA0XrdqZMr7V
	 jz227PM+mgeC570bpTTTMKhVM1fOIxGA/XNjBOB0dD25y1IPWBjFRRwuKIdRaaRWG0jLV
	 tUhnu3iymHFhPQWcBwrKF3c+eRzhxVa2WV2rFJ26CQuIrN8fkiGMSAKb2Xlfi/p4Jmor+
	 hVbokt7A0jgUvKnPBWkOvXgx6iIK+BP3XvyjCpBbl4PCu+waqJzKVGEICmSkvdJRTYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hzaCfXvW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G5SfM+tl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF8EC606A332
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 02:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF8EC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hzaCfXvW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G5SfM+tl
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL0v9w71880371
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 02:55:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=cLmxZTFieg7K/LDR/h92VQ8v7nQdF0kJ1iY
	cLniAcnE=; b=hzaCfXvWpw3CErbuQcVkoh1J+dvA+eEHlEaQIdXjtqArzzBUORw
	ViW0XnSwd6rrzrMTNo382nl0fpHKf5tY2rIsDsidIR4lOJoxstSwxN/czEZfetx7
	uyOjQHA0eG9Nmf4XVexeybHK9siHcktRxAWoWEIaa3UJ000LamtQjYnJSUtwtFD+
	0lHi/SMiY8f4hvl8puu/qDFmH74yhkZLTJBWpGU0CVjyPnlgXurc41ikjKA8NiDl
	RUfQhn9rcSbfbbF6WaWs63S4H3RueqHJ6CMaFpTgMf9Qcz+gxwg1ozOCILsji9HE
	WCpK4/bQ08eswxW42IS5Bkw9MgOaKYVedlA==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6mh3t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 02:55:25 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1c68ac7feddso1093057c88.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 18:55:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797821725; x=1798426525; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cLmxZTFieg7K/LDR/h92VQ8v7nQdF0kJ1iYcLniAcnE=;
        b=G5SfM+tllM6RBe4IPPZ25y7mo6bB3O/Aez16Ea4l6aJfGfXLQlLF3N0O1sTwb0V5z3
         H5oChEK1pbtEpAlvEiCpysIiA0cJGiUzaetc3K9ALc2WstuzatcQn2OKEqHdgaWBN9t7
         lK0NHcQeoIZA/UvTl+gRecxncvyms0y0G5/HbkB+VGxi7cfjbHLedz/XUU9Uwa1BrprD
         mW1Occ0QbgcAQcqmk4vU6Pdp19AAB4YBEt07a4+hHKSduNsKckJG+yfMwJ1pghaLqJH/
         avr9Kyg9TAfzTz72odHe4AIZa2H7+/tMyZn2WHVI2f2+od6u66jC04cg0MCvowC4l8I8
         eFRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797821725; x=1798426525;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cLmxZTFieg7K/LDR/h92VQ8v7nQdF0kJ1iYcLniAcnE=;
        b=uMcXfSP0TUKS7q08yjg0wafbrOs/0UomI6H5emWQXOH8KilqdPSxr5BuY6Z8Q+kt8M
         naebwsJ98397bLNimyi25MpjEt751IBxahTSYDNRgImBKtRLg4wP6zv51kwlMNMjEB3Y
         5XZjvVXY2dBs3fSc0+MGsMxe+cBwd2H9bgB31Y4aBzMo9vgyCdT+7jQOzKPmykwaBCPe
         QR+Ccjj/hAViOKKUE/O3TiHGhOejbk4eqiQabS+f02qGIa6L2uljMK73xxpVatDVchRZ
         a8T06uo3hmxEagedo3Z/2P6AvJU6UO0R5foswsMNgHj+H8JlzUe09/vQlO8a7oeMsiLp
         pejg==
X-Forwarded-Encrypted: i=1; AL+hErHl8gpH9EgGRRZB70TEvt7J+itFD1p/gt5+J5/19KnzWQ8+ukyLWWhftwa6zZj4Fefe+OiJ7HbDe25oKE+o@vger.kernel.org
X-Gm-Message-State: AB4q+uEjbaqRKaYAhkOPFDQpZrmvNUa/FkOFurMFuNtkg5u1G3cWJtiZ
	111puZr55oaDB6HISu1/J/IbWVV3h/gsQg7fCuHGYpKdfpPAuT4sxynsMxe4dzpz3JYLHWTeiOn
	f321FL0AwitzgvSIgMCpKpv7ssX7jVcIXIa/vNcFBtUakDG/JoHFVZRzj8c7szA1ddxr3JTdwKG
	Wx
X-Gm-Gg: AZFdTZcT6QqARUF9KvBuS+aOpocGk+bk2fKE+x4XeerbEGgiZyxAt4n8sAZ2GXetVDW
	03y4L0qJGGfFEMWbQjZ+bi57VivMRh9BqNqSV6Rzd4ahBuFw7dvx+CN78zmQw2Jl8Y2269poVVG
	ydhiBuMhHPGNkjZA3RZL0LR6wZviV7Kb8ECGnkX+Gi+hlZn1YA18AgFfAleYEN4GDJ5UzdZ8PPb
	mSu1zugYx7Ip73vOYeI+nuWS25JolM8FFVSWlSjEOU5NkdVyFPRPw/y3gDNYuSiSkdkhYcuzQX8
	C/nEzbSBjfFNM8KxU1FBfBUcLfxHWQRaNa1rp9c9W+vg+Regc3xMCuUspmzcxY9KYI4iygN1K9n
	Vl26yukJ/GXw8Bgyd+eQNfFUcupDt9fFPsv8aV3BLVSIzQUVFxzxAMcZ3dLuGb59mSjCINRVgQE
	M4nf7akn1UJev6UGP+FEVPgydH+7XD1oEfyhe2xiEiROs=
X-Received: by 2002:a05:701a:cc48:20b0:1ba:87f8:1975 with SMTP id a92af1059eb24-1c1506b3e49mr5532123c88.30.1797821724589;
        Sun, 20 Dec 2026 18:55:24 -0800 (PST)
X-Received: by 2002:a05:701a:cc48:20b0:1ba:87f8:1975 with SMTP id a92af1059eb24-1c1506b3e49mr5532081c88.30.1797821723958;
        Sun, 20 Dec 2026 18:55:23 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm19938800c88.6.2026.12.20.18.55.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 18:55:23 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v2] arm64: dts: qcom: nord: Add DTs for "AD" SKUs
Date: Mon, 21 Dec 2026 10:55:09 +0800
Message-ID: <20261221025509.555162-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAwNyBTYWx0ZWRfXyh3fbjFjCEK4
 6t+flDOfOA/FFjTxplfe6syhGAfOUVhuGBGtVRB1MF6ZfLjbW+cfXzNy1pKkDQuBpTc6sbzUkeq
 de5wuSCysO0XmdUDBwc2IuH0kjERS9EQiEtS3JSt5vLsIfUTuOFJDkqYuXM0/qc6ic1jHwpFC7B
 jX94fjFaFIhwwHO5cHhSrqiQe1C4tYlxQcDFraFr7Q5AfFT7zRweNiYfmM7SDKAKj7yxEyUhhm2
 k6V4+2VccVlQUZqMQdl7WYFuOut+/EHxxYBlcL3Bo486HVkFu2FwLaC11yyiA5/NQSwyshOzpMF
 zj8VASlRsY4GQqRBjjXazNEGQi3eLUIN3pIhm1Bev0X6NXBXj1C7M8c1Hbh/4nYipk1Ivkmxmmx
 LVGM4b77ufeHksCW3MTj6r05w0RGXSIEhkjo1h80Pf5+Zfv3y1+J6mk8PHmCdmuTjLD8gNdA49j
 T0V2ydpdW8Q604h6tRA==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b28951d cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Vx965ILQehnTELMknTMA:9 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-GUID: We-cpqbCGG9YZjYLH9BGpgm5GR_mXiJ1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAwNyBTYWx0ZWRfX0rHP3xnbMnw5
 tF9zo1d9qhQONE6Kd1AcdgwEbkN8WtgMa1+u6tacALgKKHozPlFfWAW7bHOxJJYfZSWFzxcCc8P
 vd+5pRJw+slBDF/sHMy89U1pdAjitjI=
X-Proofpoint-ORIG-GUID: We-cpqbCGG9YZjYLH9BGpgm5GR_mXiJ1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210007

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

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
Dependencies:
- [PATCH v3] arm64: dts: qcom: nord: Add EL2 overlay for remoteproc SMMU mappings
  https://lore.kernel.org/all/20261210-nord_soccp_el2_dt_change-v3-1-bb20e0b5dc62@oss.qualcomm.com/
- [PATCH v8 0/2] arm64: dts: qcom: nord: add CoreSight debug nodes
  https://lore.kernel.org/all/20261218082531.536405-1-shengchao.guo@oss.qualcomm.com

Changes in v2:
- Rename "lite" to "sku-ad" (Krzysztof)
- Disable the nodes for fused-off hardware instead of deleting them (Bjorn)
- Add labels for CDSP2/3 SMP2P nodes to disable them by reference
- Add AD DTs for nord-ride and nord-ride-embedded, as Ride boards are
  shipped with AD parts too
- Link to v1: https://lore.kernel.org/all/20261211074334.988348-1-shengchao.guo@oss.qualcomm.com

 arch/arm64/boot/dts/qcom/Makefile             | 11 ++++
 .../dts/qcom/nord-sku-ad-ride-embedded.dts    |  7 +++
 arch/arm64/boot/dts/qcom/nord-sku-ad-ride.dts |  7 +++
 arch/arm64/boot/dts/qcom/nord-sku-ad-rrd.dts  |  7 +++
 arch/arm64/boot/dts/qcom/nord-sku-ad.dtsi     | 52 +++++++++++++++++++
 arch/arm64/boot/dts/qcom/nord.dtsi            |  4 +-
 6 files changed, 86 insertions(+), 2 deletions(-)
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
index 000000000000..a107eb771d48
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/nord-sku-ad-ride-embedded.dts
@@ -0,0 +1,7 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include "nord-ride-embedded.dts"
+#include "nord-sku-ad.dtsi"
diff --git a/arch/arm64/boot/dts/qcom/nord-sku-ad-ride.dts b/arch/arm64/boot/dts/qcom/nord-sku-ad-ride.dts
new file mode 100644
index 000000000000..a13ea5b9bd18
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/nord-sku-ad-ride.dts
@@ -0,0 +1,7 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include "nord-ride.dts"
+#include "nord-sku-ad.dtsi"
diff --git a/arch/arm64/boot/dts/qcom/nord-sku-ad-rrd.dts b/arch/arm64/boot/dts/qcom/nord-sku-ad-rrd.dts
new file mode 100644
index 000000000000..ca2accfec016
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/nord-sku-ad-rrd.dts
@@ -0,0 +1,7 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include "nord-rrd.dts"
+#include "nord-sku-ad.dtsi"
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

