Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242593;
	b=xBV7WXX31OR5i2g3u0aaDh8rJPiNVI6SYc3wl8xxiab5mK3H/qAAOXjjXoEV0a4drKci
	 bxi+RXO8e7njm7hysXIa/HZxfmfm1EhDFzymHTEyLILovpG7Q+5Lh01YgAup5xREGiSpN
	 FOY5+IOrGmJpbtgzyd/t9ChYd0AeJ469qDSulrj30MkFDho9BvqcjM3KcnB2ERtpB0gmc
	 kurKdpKCvRT9vnhKGpxuSWmp37qjPqnoV0q0ADyak80H7PZY12LIvAHMc92kwTHRoUGbU
	 kgUYbf1tAjSW4gVkr4Va538xmKBEF6A0oW7wTGom3cOBYV5kRbEcy9bciIexlwHbK0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=LwJR8SmWPzbQS6wnKWhljw9vroJMe6zMXjC6hnIcgfE=;
	b=wO62jbIhqQZQMDcQ45G8zFP9SAzRupQtSP/F+wI+jzJd9i2Ms1bRKiJt3NuYpKbcJIL6
	 E9Au6pLHNmCO3Riq05b0jTHFa06l245Cq4SGTDj0SwkrfazcgYR8VVhVnSKBsHeHxgpIL
	 dr3HddvEh4q9+rInO7nTTkIhK/JZd8sp1hbNQdU+hN4BuhYeEZ7P0XiaEx2ucMtXByAOj
	 uSPGzXvTJQg43mYt9s2JaoPTq0FpyvQQnyfpVQH0+YS08nsvnDvuTR9Ak3exxeXrofP9V
	 AKPsZ0M8uShHGofv0nPGWTYf8TILDu3TBE3H1h/l1yvUMM92OlMPVFfr1qyNxdrbnkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=urjSFs9B;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E1F3606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 10:03:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E1F3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=urjSFs9B
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b589050416so4266590c88.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 02:03:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797242592; x=1797847392; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LwJR8SmWPzbQS6wnKWhljw9vroJMe6zMXjC6hnIcgfE=;
        b=urjSFs9BN9siXRyzOiytOnZWHgobZgaWonc89SCOFJ93gZhJPhbbiyTcSb5COMKlS7
         lvQNBFnrUnfzIFE95mLOSzLBohD/OQjyA4TT/O3qzXXxapZ6suSBTJUNFANJUSUVnOg4
         rPG1MAR6W6xElLy38EWsjQPnMgkJ52eMEQyDYY2gsrA6uEYh1XZm6Stm1vLYfJKycpgw
         j1Lzd+UnCxMCTB2mnW+ydQZbzu9WNNAae/dNPrWSZIx/Ns/0uF97NeYPPHPijKSNWbxc
         +w1FFrx+Lx+9c3YNMT0I2kF+zd4C8kXL6ZI+e2kAInAOG2Z2Fo3kolAoxTHxWK/C39RX
         wGzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242592; x=1797847392;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LwJR8SmWPzbQS6wnKWhljw9vroJMe6zMXjC6hnIcgfE=;
        b=WhRHu3VZi3XDrGrPGSxkhS8uDRCchZBo5ZS7n1lpCT9FDGqSjLXhQ87j4cVgXAfqbh
         NZCrAm6ceQcKWVIUuxj2be6W5uqZ0Ct7aZV4pWg4vRW8mcONINioTsTh/PZmn6I1hNDj
         PTKXNVlfLaKQBinR2du/VIMV40tfKM5+C8LPIDfkG8OFP7e2YY+fUQ5MXPoARkS4xehs
         fKDv/u0DuKBLY/7EQxZGIiJkiEqUZOYDI70Z9lSiRJQmgX6P3il+11NiTKCkC/OFWZMb
         IknuyK65VEkGnKrsbtxvAKvwwK2bwWZTfvi00q4wOs+BAh7pPyC7gaTk5qo+0b00EXMZ
         Y3EQ==
X-Gm-Message-State: AB4q+uFUiAWF6HPXLIxWXBKHBV90bmS3Mg/pihLkfnnOkb/vMJAeq7xh
	M+bCpN2RtNMftjQlzCvLhvGrwZsdVHlbyg0kn9icTQGqVM0E8rgS4jyg
X-Gm-Gg: AZFdTZctHQWy56L9O3DJ6Nio56aLi6kEsMWwNj8mRafGU4uXEFim2QqyiFOtogPXqaC
	w2x/+iHWwX3rMMcMYx+xGp8/WzU3Kxe73RC8qX8VMIRS4V+X7exf+hnvF/KjchIVzWq2hciv3yt
	t4gc7JHapv4fLQZQWB1rTXuZldluJfsYmdS3dSoRKVOqDUQ0+g/eX1vp5hH0RG7w8nY5aGfj4B8
	qdnZ8RWrgg0J/c1sQfs9+ff9q98RqjWCdUK9LnTA5NwxIW+QAfurS5xsrbYfrJ1y89VdocQjNGk
	AARRYb1mci/umsmx9U9DmrH5kPFuQCrumbflkRiCEXdnKKjvZMge/IuPsJqh1JGIYYc3tjqcrrz
	71KIy+kjo9F2ZnNoyn2MMNwZiyNIWqc1ch4TLW467Mm8tE8ZwwdFbGc+EHgeYjkXJ3izikXnK0x
	aODsQH+hxFCafkEDXVsd7H0Xs+yRhL8wQUBl9vfC6iH9lUjpirIhVhnGJkSYHQyZlPiw5eqCvCt
	0t2YsY6WwAQ2r6kAU7EqCgruc40fjBVdEBECDL9OLth0W8L36PEJ87a1WzZF5NuvwiDAaUfmWiy
	qlOw8cFPu7Z3Q4NKAU4SwJYnk1iQCbWrsxpr0C3yMK1CFEVSsv4NstEWHoAuNuFSsEPpbedu6EH
	xfw1A
X-Received: by 2002:a05:7300:2215:b0:386:d2a2:135b with SMTP id 5a478bee46e88-389fc991ccbmr7361758eec.39.1797242592181;
        Mon, 14 Dec 2026 02:03:12 -0800 (PST)
Received: from localhost.localdomain (SODfx-101p7-110.ppp11.odn.ad.jp. [210.237.238.110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f6b3385bsm26871997eec.0.2026.12.14.02.03.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:03:11 -0800 (PST)
From: ShiTou Hong <redstone.dcity@gmail.com>
X-Google-Original-From: ShiTou Hong <dc_redstone@outlook.com>
To: andersson@kernel.org,
	konradybcio@kernel.org,
	conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	ShiTou Hong <dc_redstone@outlook.com>,
	KancyJoe <kancy2333@outlook.com>
Subject: [PATCH RESEND v3 5/6] arm64: dts: qcom: sm8250-hdk: Add support of QCA6390
Date: Mon, 14 Dec 2026 18:02:24 +0800
Message-ID: <20261214100225.2115624-6-dc_redstone@outlook.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214100225.2115624-1-dc_redstone@outlook.com>
References: <20261214100225.2115624-1-dc_redstone@outlook.com>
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

The sm8250-hdk has a built-in QCA6390 WiFi/BT module
which hasn't been added in the dts file.

Enable the UART port of BT, add the bluetooth node.
Add the QCA6390 PMU node.
Add the wifi node of pcieport0.
Add the missing regulator node of PM8009 which is used by QCA6390.
Add the pinctrl of QCA6390 enable pins.

Co-developed-by: KancyJoe <kancy2333@outlook.com>
Signed-off-by: KancyJoe <kancy2333@outlook.com>
Signed-off-by: ShiTou Hong <dc_redstone@outlook.com>
---
 arch/arm64/boot/dts/qcom/sm8250-hdk.dts | 121 +++++++++++++++++++++++-
 1 file changed, 120 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8250-hdk.dts b/arch/arm64/boot/dts/qcom/sm8250-hdk.dts
index fe89af067..f25447f1d 100644
--- a/arch/arm64/boot/dts/qcom/sm8250-hdk.dts
+++ b/arch/arm64/boot/dts/qcom/sm8250-hdk.dts
@@ -48,6 +48,67 @@ lt9611_1v2: lt9611-vdd12-regulator {
 		regulator-max-microvolt = <1200000>;
 	};
 
+	qca6390-pmu {
+		compatible = "qcom,qca6390-pmu";
+
+		pinctrl-names = "default";
+		pinctrl-0 = <&qca6390_pins>;
+
+		vddaon-supply = <&vreg_s6a_0p95>;
+		vddpmu-supply = <&vreg_s2f_0p95>;
+		vddrfa0p95-supply = <&vreg_s2f_0p95>;
+		vddrfa1p3-supply = <&vreg_s8c_1p3>;
+		vddrfa1p9-supply = <&vreg_s5a_1p9>;
+		vddpcie1p3-supply = <&vreg_s8c_1p3>;
+		vddpcie1p9-supply = <&vreg_s5a_1p9>;
+		vddio-supply = <&vreg_s4a_1p8>;
+
+		wlan-enable-gpios = <&tlmm 20 GPIO_ACTIVE_HIGH>;
+		bt-enable-gpios = <&tlmm 21 GPIO_ACTIVE_HIGH>;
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
+			vreg_pmu_btcmx_0p85: ldo4 {
+				regulator-name = "vreg_pmu_btcmx_0p85";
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
+			vreg_pmu_rfa_1p7: ldo7 {
+				regulator-name = "vreg_pmu_rfa_1p7";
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
+
 	vph_pwr: vph-pwr-regulator {
 		compatible = "regulator-fixed";
 		regulator-name = "vph_pwr";
@@ -346,7 +407,6 @@ vreg_l11c_3p3: ldo11 {
 
 	regulators-2 {
 		compatible = "qcom,pm8009-rpmh-regulators";
-		qcom,pmic-id = "f";
 
 		vdd-s1-supply = <&vph_pwr>;
 		vdd-s2-supply = <&vreg_bob>;
@@ -354,6 +414,15 @@ regulators-2 {
 		vdd-l5-l6-supply = <&vreg_bob>;
 		vdd-l7-supply = <&vreg_s4a_1p8>;
 
+		qcom,pmic-id = "f";
+
+		vreg_s2f_0p95: smps2 {
+			regulator-name = "vreg_s2f_0p95";
+			regulator-min-microvolt = <900000>;
+			regulator-max-microvolt = <952000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_AUTO>;
+		};
+
 		vreg_l1f_cam_dvdd1_1p1: ldo1 {
 			regulator-name = "vreg_l1f_cam_dvdd1_1p1";
 			regulator-min-microvolt = <1104000>;
@@ -519,6 +588,23 @@ &pcie0_phy {
 	status = "okay";
 };
 
+&pcieport0 {
+	wifi@0 {
+		compatible = "pci17cb,1101";
+		reg = <0x10000 0x0 0x0 0x0 0x0>;
+
+		vddrfacmn-supply = <&vreg_pmu_rfa_cmn>;
+		vddaon-supply = <&vreg_pmu_aon_0p59>;
+		vddwlcx-supply = <&vreg_pmu_wlcx_0p8>;
+		vddwlmx-supply = <&vreg_pmu_wlmx_0p85>;
+		vddrfa0p8-supply = <&vreg_pmu_rfa_0p8>;
+		vddrfa1p2-supply = <&vreg_pmu_rfa_1p2>;
+		vddrfa1p7-supply = <&vreg_pmu_rfa_1p7>;
+		vddpcie0p9-supply = <&vreg_pmu_pcie_0p9>;
+		vddpcie1p8-supply = <&vreg_pmu_pcie_1p8>;
+	};
+};
+
 &pcie2 {
 	vddpe-3v3-supply = <&vreg_3p3>;
 
@@ -650,6 +736,24 @@ rst-pins {
 		};
 	};
 
+	qca6390_pins: qca6390-default-state {
+		wlan-enable-pins {
+			pins = "gpio20";
+			function = "gpio";
+			drive-strength = <16>;
+			bias-pull-up;
+			output-low;
+		};
+
+		bt-enable-pins {
+			pins = "gpio21";
+			function = "gpio";
+			drive-strength = <16>;
+			bias-pull-up;
+			output-low;
+		};
+	};
+
 	sd_ufs_cd_pins: sd-ufs-cd-default-state {
 		pins = "gpio77";
 		function = "gpio";
@@ -677,6 +781,21 @@ clk-pins {
 	};
 };
 
+&uart6 {
+	status = "okay";
+
+	bluetooth {
+		compatible = "qcom,qca6390-bt";
+
+		vddrfacmn-supply = <&vreg_pmu_rfa_cmn>;
+		vddaon-supply = <&vreg_pmu_aon_0p59>;
+		vddbtcmx-supply = <&vreg_pmu_btcmx_0p85>;
+		vddrfa0p8-supply = <&vreg_pmu_rfa_0p8>;
+		vddrfa1p2-supply = <&vreg_pmu_rfa_1p2>;
+		vddrfa1p7-supply = <&vreg_pmu_rfa_1p7>;
+	};
+};
+
 &uart12 {
 	status = "okay";
 };
-- 
2.47.3

