Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900105;
	b=eXaizhCzXu2NBfz4WAJPoBG5TIDpBLpY2X/doSwHgYU5b46Zb74TeyoCCL8Ar4rCYMKQ
	 pb6Lp1J1f8dbXxEohE+GR3b/UrX1sdaXIPU/OhPxRZM6jAlHaMETp0c7MQpPu2Mm2+DXP
	 CensouEHCsk2GFt9cc+SJM+nz+lL8vDdNW3urlipRO1Q7BxZmgHxLr746AgVCFLhtKXV8
	 ohE8DDIbjCOG8CAF6bKgTWUDo2x515HeG5B4iAgbcCeMj468vGnrpRHy6bCfkg+SzQEEh
	 YVz1Toqgmsys6r7QE+se3KhnqAhqk4Uc8fQQqBiadOACu2+OKKpfZyuTV+aoVq4gNCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900105;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=B18ktfv/B1uKQtpHnnYWNx6QhTcbRqXmSB+XWWEL0IA=;
	b=BCdkwjgmdHuGrCQZLkqcrhLqluVXIcbGrQaKfskVvHk7ObGE3FrO+BoamNIIsB72Mbkb
	 SDsQvuMOPAtKhZJ0xpYspjRa1DEJJX5mE4Qwk/mow5M25Lo7Tr76SNHlMLBmkiptpdf/e
	 S84ZVAIQvCxFfjFVl6f9LtBRdQBocI6WGUyG+32k36VDOdp3S8s02CVzPIBDdR3RUuWmk
	 QV58o9hpxWq+5RFI5EdTBsWWTln173fDe7cqof6bdAoo9XaOJy1KRxyi1RwZF8Bz+JN2D
	 6x0Oyq2MDc6roC0O4YFEFot6LcC+q8mQF4yA+uZCxsOhsjrOQrJipuGbD3M3jTYtIlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IhUz+Dp1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NmMawTcn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E556B606A323
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 10:55:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E556B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IhUz+Dp1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NmMawTcn
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7OCa73749405
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 10:55:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=B18ktfv/B1u
	KQtpHnnYWNx6QhTcbRqXmSB+XWWEL0IA=; b=IhUz+Dp1PEaV6glFt8MlwitfCOl
	s3GX+zMLmtychMqPvou9kuSc4rcZPuku8nRLTlajXdiFHsT7sWSObI1ZMlh0XK6+
	UxyTruhnPe+H2ymjdrKEFV2FZu6nDyQC1RVLxKpu5Ay+MO0J4ZUCN8E6tRvqz0Jn
	cl+Ea+dH+1aI/kZ9DZ+B81vaDJC9Wf/tuYPfZxIXG/qIasPGaGzRjK2qnrhixPPl
	V7Akc/+B/N7QKfiuw7HyJe59KMXOrCaLTscATXUw0QqPwfU5GOyg8+HeRYGUKU2o
	gApRDNrgZYKhNsdfssIvdSMzVspmVm/IU+nsjsdxiUD0TStJvf/gPWoHLpA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnpgskf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 10:55:03 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce139d76d1eso1163912a12.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 02:55:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900103; x=1797504903; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B18ktfv/B1uKQtpHnnYWNx6QhTcbRqXmSB+XWWEL0IA=;
        b=NmMawTcnVN/Hi1h3mOyzHkyJrVQZ81KEpn9WXRMIbtCUeZwFOFsVXodztDF8HI/cpY
         byHIdFSgYDVNOjGcXmeTi8DPem6xW1xmzqsSp401Z/VQhISU6lm5GDb4JnX9TF3Q6N5H
         gObLS00HfhN6v3ZZbnh9oSb+EzFbSbiJDEb5n3dIaOFNoWTmmU1dGgyR5pukPxtdhJjh
         yw2zsQhog6YKUxEyrBWgI+fhTCaZEw2AT/BR4Nx+awFfjkwpu+Lv42HTIJWV9/m4OuxP
         VqIcvJ6IqZJgqITfiIiikTWsh7qnQsJ4o789tNy/GGtCBAwjYtbVy4yoCb8WBRzLWXPT
         57OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900103; x=1797504903;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B18ktfv/B1uKQtpHnnYWNx6QhTcbRqXmSB+XWWEL0IA=;
        b=W0atQkhtm6qg5VDPtY5qqXphBajang81EWhniJysFtT+N5+4bKe8OLC8YZA8mRKiQ2
         yrX0qpvupfLc10rwZfvoWiJCgk9nG1M2QwcvmfEqruol1fnAEdz+JujXv0CS+v1G3Osj
         KjfHAa7nYRbBGP/fz6e5lLpxm/88WQ3WL7EiY6U9CDGY8nu99lI/Fuo7UmKyQ+ZtTKpt
         ZOkEX2aEK7/xIxTbGMRlN80s7S3RqhnqBrjF+ceQCVaml+GLTjpfH4SU4lAlRbX9oqhw
         1fpoH1G9+IRSuWa2qhJREFSaGn2hiE+8LrxNsmO6anviiu6wEGyRfLxJgEQ4OuOMtOjR
         cIkw==
X-Gm-Message-State: AB4q+uEVnesdJ5ZTon2gXx/TE6QSBPLdQ6aKsYj9Q1g38QpdC2G2wH7U
	wSEuQW7hrtyIv7F7AMxAO2l5JbRjBxymcE01HylxZITXiaR+GANwPWH+TtIxNQK0Z6l/ixB+cDo
	BlZoNtsL6yRL8FE3XwHRHDc8NtK6jq2jOjPsxWPD1xdv8opzqz92u1vnYyQbUshwFrePQ
X-Gm-Gg: AZFdTZfRf2Zz71/IV8OFOkUJvzGuMfosRGTBF2D0GFFqQkh4c0bXaZLS1uX6Gn8Xokz
	wQiVFtkSnIIkuq4kXVu/iR9WLRRDES4frfDSd4aIoyvA+RIT1+WhfsxjVM4eThVLdnnuAncpMA+
	MM/+GC2qrJ/TGI2YeWZs5lQ7N8EO8gBx2abrgOcZYrpAMP3J84dHagUgsc1F6gaegLqTO8rC+mU
	hcD/CxUQmO6N9guZXXxrW9xsPHLABX+Mlp9iYMRF0NFpeRVwpyAQcAvNkvMmK53XMnj2eW0UR/q
	FOkV4ROrSfQ7j0WxxorvaXhH/JtDqW0yIOuD0OUjYidLcfrAYVq0QUBeMjD6pZDa37UCxO2v2Q4
	2eyiiDf1q/OSsjCOKa+gNymGUdYN7coJa6SKkHt73/jTelZ8jXCkQn4DyTZsbWdiyEF2bBsEXXF
	N4/xDr+J86
X-Received: by 2002:a17:90b:1c05:b0:3b3:b71e:b2f3 with SMTP id 98e67ed59e1d1-3b86f731b5amr6290574a91.45.1796900102932;
        Thu, 10 Dec 2026 02:55:02 -0800 (PST)
X-Received: by 2002:a17:90b:1c05:b0:3b3:b71e:b2f3 with SMTP id 98e67ed59e1d1-3b86f731b5amr6290564a91.45.1796900102450;
        Thu, 10 Dec 2026 02:55:02 -0800 (PST)
Received: from hu-mchunara-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17474d865sm3334365a12.24.2026.12.10.02.54.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:55:02 -0800 (PST)
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
To: andersson@kernel.org, dmitry.baryshkov@oss.qualcomm.com,
        konradybcio@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, mani@kernel.org, tingwei@codeaurora.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, sarthak.garg@oss.qualcomm.com,
        pradeep.pragallapati@oss.qualcomm.com, nitin.rawat@oss.qualcomm.com,
        shiraz.hashim@oss.qualcomm.com, monish.chunara@oss.qualcomm.com,
        ppareek@qti.qualcomm.com
Subject: [PATCH V3 3/3] arm64: dts: qcom: lemans-evk: Add SDHCI support for eMMC via overlay
Date: Thu, 10 Dec 2026 16:24:28 +0530
Message-Id: <20261210105428.1539374-4-monish.chunara@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210105428.1539374-1-monish.chunara@oss.qualcomm.com>
References: <20261210105428.1539374-1-monish.chunara@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfXwegAn2gKulJX
 W/wZMX2dWQI7gl9DPhmalWJLNUtTZtlQ+amtRWB/e6zirbCvo1e4DogmAiOpLtYZZyO1Ut2zyOV
 Sp0MK2Mf5QOUadyigrsvjQxAYlsSD49GzSUkGrTrE3SyGu9FgOK3RPPX1DxjmtzBMCsZsLv1JWY
 4Ipj3hRFGERI0riap4JYhg8J48mGr9J0oPicVgCDpAL1BowUyPQmHP4ZGhpEJq7iMZV7PWPJhg+
 zsgUFdAwf5pXkD8Ir3kZFLwBSl3tCFbDpcSIiXa1W4lU+kVctSc7A1pDmTe8Tmfga4A88LYE+mk
 EFYsqyKQd+pG2uROFyrl+kLOoBnyRZ6UOOv3MvxBDDBlplTZq+JO5LJ/gHY8Qypet+xQUbncwu7
 fOi0dK+GdNKEBLrJHZBHlc0Ff5NjjycXVNtn4nwRQUhE1hLlIr/Nm5ZPw2NLXaDGH+4kN90VsVa
 CuKp5HVubICGimgWyzw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX+SbYFdhZewuG
 y04/IMzF2la8RCXyvsjNcvw0NPnwwePF67A3mNHp/IQmfXLS0hSMzMzP2Q4xwzUc/IF6rT2m4zZ
 FSI14qgeIGTSr35ejeyS2qsTkUpefpg=
X-Proofpoint-ORIG-GUID: ssgjr2IrFZuohYqCuwh8E-ahsjNSID9l
X-Authority-Analysis: v=2.4 cv=QtbLTlyd c=1 sm=1 tr=0 ts=6b1a8507 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=ikLaPbefIRsjlPRXh0kA:9 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-GUID: ssgjr2IrFZuohYqCuwh8E-ahsjNSID9l
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100043

The lemans EVK board also supports eMMC as a storage option. Add a
dedicated device tree overlay to enable the SDHC controller for eMMC so
that it can be selected dynamically based on the board configuration.

Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile             |  4 ++
 arch/arm64/boot/dts/qcom/lemans-evk-emmc.dtso | 39 +++++++++++++++++++
 2 files changed, 43 insertions(+)
 create mode 100644 arch/arm64/boot/dts/qcom/lemans-evk-emmc.dtso

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 5db3e55129bc..8f6bb1f3eb30 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -73,6 +73,10 @@ dtb-$(CONFIG_ARCH_QCOM)	+= kaanapali-xiaomi-nezha-cn.dtb kaanapali-xiaomi-nezha-
 dtb-$(CONFIG_ARCH_QCOM)	+= kalambo-crd.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= lemans-evk.dtb
 
+lemans-evk-emmc-dtbs := lemans-evk.dtb lemans-evk-emmc.dtbo
+dtb-$(CONFIG_ARCH_QCOM) += lemans-evk-emmc.dtb
+dtb-$(CONFIG_ARCH_QCOM) += lemans-evk-emmc.dtbo
+
 lemans-evk-sd-card-dtbs := lemans-evk.dtb lemans-evk-sd-card.dtbo
 dtb-$(CONFIG_ARCH_QCOM) += lemans-evk-sd-card.dtb
 dtb-$(CONFIG_ARCH_QCOM) += lemans-evk-sd-card.dtbo
diff --git a/arch/arm64/boot/dts/qcom/lemans-evk-emmc.dtso b/arch/arm64/boot/dts/qcom/lemans-evk-emmc.dtso
new file mode 100644
index 000000000000..5c514f86132a
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/lemans-evk-emmc.dtso
@@ -0,0 +1,39 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+/plugin/;
+
+&sdhc {
+	vmmc-supply = <&vreg_l8c>;
+	vqmmc-supply = <&vreg_s4a>;
+
+	pinctrl-0 = <&sdc_default>, <&sdc_rclk>;
+	pinctrl-1 = <&sdc_sleep>, <&sdc_rclk_sleep>;
+	pinctrl-names = "default", "sleep";
+
+	qcom,dll-config = <0x000f64ec>;
+	max-frequency = <50000000>;
+
+	bus-width = <8>;
+	non-removable;
+	supports-cqe;
+	no-sd;
+	no-sdio;
+
+	status = "okay";
+};
+
+&tlmm {
+	sdc_rclk: sdc1-rclk-state {
+		pins = "sdc1_rclk";
+		bias-pull-down;
+	};
+
+	sdc_rclk_sleep: sdc1-rclk-sleep-state {
+		pins = "sdc1_rclk";
+		bias-bus-hold;
+	};
+};
-- 
2.34.1

