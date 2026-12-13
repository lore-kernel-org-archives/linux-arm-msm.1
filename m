Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797157587;
	b=frQavCdmFVMrtcHC8JHVqfsde6Q3RAND9lHAx9X786r1cWSqHdUxpVD5Dhp6a40D8say
	 2SP9cXdQ+b073DLSPUwkIj2nzs909YxIRPHudrKBOviuVgnHFA80ngDVYkhMLowyPACGY
	 cJ2hjbKcCvlZBRrvEyi4Y0ZJUhj6cZ4Pvxf9qkQUqT4Od5OUSOofLrHfm+Zq7JThOsF+9
	 bg+78M2PkvA+p66cykqHVvtKIbku1e7Ub8VG5mthw+wVWw0GfZy2EhKQjfjTzKzbQxG9T
	 hP2rLm8iBRML1fes9VTLb2tYOfO2C8Fo+zYuY00HXZVhIh63EoK739F9arG+QvAd4WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797157587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1v75OaES4TSnakss5t6vzbSspDIu1n1YPLjw53SkunA=;
	b=emLJyRYLDkKALKiB6ie3pkwdy0TBdNLkoYRPeiLQgs/2KKahtK2uy75P33npbyxH91x+
	 MQtBA5eEI10ofSMgomgrC6QS/h4GL04G9zrP3oHkQZwo809DC7Wk35pTPsjVStgcSo8in
	 hRyafl9efeE0iwsG13Oc1OTpFHa7IjnU90RNOPHrqKQDlOmK5Uo477CL1N89U8iMnO3b6
	 0Si1VOs5SPHdJacIObUaQasZ9rgZUfxNK/H5p3hv9ZVFG+dpcU94wugDNTDkpRKjJ2V3+
	 L/sTzWlOCvLG70sHi+Y/0A7oXh4FFKysvaXVNDRn5f0Hcgr9TBNX5g3cNOT4oKkS6ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=mswin.me;
	spf=none smtp.mailfrom=mswin.me;
	dkim=pass header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JEPsSrui;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7D82606A327
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 10:26:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7D82606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=mswin.me
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mswin.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JEPsSrui
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5198302d38so337060066b.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 02:26:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1797157585; x=1797762385; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1v75OaES4TSnakss5t6vzbSspDIu1n1YPLjw53SkunA=;
        b=JEPsSruix6k+can8pPgQCFb/22t8u05nLXluWj0XI2/pfgQmA0GNznTt6O+ZxsmMKs
         pKCcplsykxc8h6WiSKKpsAmefFiKu19acphUsrrUfO9xHq8dMN1+J2TMvf0I/QZ4aQGD
         2QLWmUXQ/6xrCgzBVH2/779Qehubu3wD5z6nFNmvbV88dCO8770WlwmctQNlKT3iD6rQ
         r8WKyHaPGjDugQETPeN91HSzPeOx2VAe4S6XdaX+NIg7rcUTz/Ip0vLxHqDmZbwpOsvU
         evm+dYna2xoWZ/IYFeRmowwg+FeM/l7ttrKrnFsJn03GRP5uHgd9ucCaSMU7B1V4kew2
         wIJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797157585; x=1797762385;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1v75OaES4TSnakss5t6vzbSspDIu1n1YPLjw53SkunA=;
        b=TPeLBPlkFBj3cD6+1zHkHr9M0TfeDr7mC7zcai5oU26bT9wMxvcw1E4s5Z9TFBUesP
         Rvn8XXGLqzVOri9DDqmj0UzmomLhS5dG6/9ihp9PfPuCdxQ+CBXosTXLMEjqsvcphyIH
         4TQOgQCrDbyJbLsja2z2PoS8GO5+eMtHzTm525tQ1/9za38unA3YflYBYQEmRTGhLNwT
         3pnkEjKXeGrUAGRs53Oejkei6sKE9CdDPXjgVWvH2uhtqrFiPlUwDXtoQW22EuViQANB
         jGzVfERMwc1W8gfmFhSoecX8Iqd098DKZoIesEio3JO6N8SY6vUhAgYu98pTYG90zmCC
         t6UA==
X-Forwarded-Encrypted: i=1; AL+hErH/pXQZhSdzQtH5l2mJ50WjJykYQ8e02QfM4xMhCHiJjMJtkG10WObsYwj0t1bShngSLpr6z5Al2uwEZ6JN@vger.kernel.org
X-Gm-Message-State: AB4q+uHMfhUup7a0E1hkjm12rhhhK+ru2CxJBQJD6vMvEa8UAIO9GU++
	RikbJcxoUQMhWgMP0vYwpWIRM0wKMGAeFMdWUdoedOm7iqZu0VUhJoCDZ509dznN/hA=
X-Gm-Gg: AZFdTZeL8YcMmO3+uVe5m/4BeSiozPYbMIWsgrj9TrCmUK6oQSjqOdN+e/YQppraul8
	H1sixzovWjMNe5rcn2UaUXCcPnynr+EsfRTREMYVgq3ecAm/2238OrrlgMVM+XGrlGDAJKgLC67
	fT2xW2IhoXGSFoC7wKKRm2y7w2T9g1jKI7mAJgBIEZQMPxKffj6VVxYAtEHfOAmO3uj2OGfWIB+
	PF3Dy4KdaSCf5BIs0ftVjBkp5qvR+6FqJe9BvhinQJS/FfC/iiVkTBb3+juTi30VlS+Uorc4iS3
	S7MWpY2nHwRqKZs6tBqch1e0cD/eXgEl4FWMB8OrVE92iSu9Cm8VhiAz/snSkv5nouply4q+QsW
	VuOzRVZEgtozVevk/JJsOdRADB1sOe60eSXuvx9GdFa6ZXwRhfELA5n0fMG3YOCaDa13hOrVR4w
	CCftyrJDb6dAlEhtv0TU8nzjC0kHUaUSncsZYSpEBOuVEw5Wo5Z7FXjZG/tez/GNXOIb2NgJ72u
	1fGigYsI2wyCcmpDl+sXaTbqtJnkOkFPr74z+s69iOcxEagXOyLD0/KUPazVcChyXGHB5Gu2EjF
	TNKxiIF8XG7Hgb4W7HFNdTUf
X-Received: by 2002:a17:907:3d90:b0:c55:8df1:402d with SMTP id a640c23a62f3a-c55edd661a2mr238508966b.35.1797157585124;
        Sun, 13 Dec 2026 02:26:25 -0800 (PST)
Received: from zephyr.int.serkovo.ru ([169.40.129.30])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601817e57sm51981866b.83.2026.12.13.02.26.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:26:23 -0800 (PST)
From: Roman Linev <admin@mswin.me>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: abelvesa@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	lumag@kernel.org,
	vkoul@kernel.org,
	mani@kernel.org,
	linux-phy@lists.infradead.org,
	linux-pci@vger.kernel.org
Subject: [RFC PATCH] arm64: dts: qcom: sc8180x: Use the x1 PHY layout for PCIe0
Date: Sun, 13 Dec 2026 13:26:20 +0300
Message-ID: <20261213102620.872440-1-admin@mswin.me>
X-Mailer: git-send-email 2.56.1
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

The SC8180X QMP PCIe configuration selects the two-lane layout with
PCS at offset 0xa00. On the Huawei MateBook E Go LTE (gaokun2),
PCIe0 PHY initialization times out with this configuration.

The downstream SA8195P description places the status and power-down
registers at 0x814 and 0x840 for the PHY at 0x1c06000, but at 0xa14
and 0xa40 for PCIe1. The first pair matches the v4 x1 layout used by
qcom,sm8150-qmp-gen3x1-pcie-phy.

Select that layout for PCIe0 and describe one lane on the controller.
Together these changes removed the PHY timeout. With the power
sequencing module available, the QCA6390 trained at Gen2 x1 and
ath11k could scan. Leave the other three PCIe instances unchanged.

The initial comparison used an out-of-tree board DT on v7.4-rc3.
A follow-up RAM boot used this patch unchanged on linux-qclaptops
b46f2b89ca3d without the board overrides for lane count or PHY
compatible. The PCIe0 controller and PHY nodes matched the patched
Qualcomm tree byte for byte. The live DT showed one lane and the
SM8150 x1 compatible. The controller reported a Gen2 x1 link, sysfs
showed 5.0 GT/s at width x1, and a fresh Wi-Fi scan with ath11k
returned nine results.

An OpenAI coding assistant compared the sources, prepared this patch
and message, and ran the automated follow-up test.

Fixes: d20b6c84f56a ("arm64: dts: qcom: sc8180x: Add PCIe instances")
Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sa8195p-pcie.dtsi#L175-L183
Signed-off-by: Roman Linev <admin@mswin.me>
---
Commit 1db6b0a4246c ("phy: qcom-qmp-pcie: sc8180x PCIe PHY has 2 lanes")
says all four PHYs have two lanes. The negotiated width alone does not
establish the PHY layout. Do the PCIe0-specific register offsets and
observed behavior warrant reusing the SM8150 x1 compatible, or does
this instance need its own binding and tuning? No Gen3 rate was tested.

 arch/arm64/boot/dts/qcom/sc8180x.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
--- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
@@ -1727,7 +1727,7 @@
 			device_type = "pci";
 			linux,pci-domain = <0>;
 			bus-range = <0x00 0xff>;
-			num-lanes = <2>;
+			num-lanes = <1>;
 
 			#address-cells = <3>;
 			#size-cells = <2>;
@@ -1806,7 +1806,7 @@
 		};
 
 		pcie0_phy: phy@1c06000 {
-			compatible = "qcom,sc8180x-qmp-pcie-phy";
+			compatible = "qcom,sm8150-qmp-gen3x1-pcie-phy";
 			reg = <0 0x01c06000 0 0x1000>;
 			clocks = <&gcc GCC_PCIE_PHY_AUX_CLK>,
 				 <&gcc GCC_PCIE_0_CFG_AHB_CLK>,

base-commit: 90a44fb36062b767370792952417b1bf5ba729dd
