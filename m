Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242586;
	b=mQil1nZvJIKI0gt+rv++komXYR/gLZQDTSfQ4Mkbx5yYI86LmjdRuvILfrp9uEi/Efc/
	 W/2jrw53VMnDZt+Qh8XDug0MFZsqHHwokukk+EcdxwdbNiGgFulI2c6P7oM+FdJl3ouz6
	 HIn8pcJ6tAMzbE49iFnaxXKLCI/CDO1oVU7vQAZs/ACpQlPXbKYHhMlyoGmFa4cZzyq1Y
	 Y926xJrDWljBBtbnsEZ90RGpmF4G7TXCMF2L8hJa3l5Sw1ngkYqHy/KVrm/uyrH9cn2b0
	 tNrXIbuBxhjR1HeX5WWdbWZ+cPWIU0+sYSkLfoxsgIfOrkWMLXbwmI1xW2IE0xCKFAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5QGZcFpZgf8ttlAmgJ4zukB4qZXyiXpWWujR8ZV6lIA=;
	b=xpxA87TIo0aInNh4pWAf9HqNdQksZEFWWK3IlSDgknsHskYmdMD3BQ+7CGpvSdH9ErpC
	 dET70BBNmTHTO5h8/dpgQgxcSbnIvFtmWGSlDrfUsRKGGw8zPDw8BCnjOw6976rr8uaak
	 LVDN9rYf4iKeR9HXq2+eujrxa0K8/h4ku0OZGRHvbniXcMDcVy91sDByiNRH77cD572fW
	 ApAy8xb4O43op+qFAsxCEcvs1B63BLCvpTDEG5D9r4w9Fn/y6gyn9BbP1AqIPuY9N1mO3
	 4txdLx+XZlSC2vYOJBQ2/eQvRhQYH+qQSw9q3L5ZlJ99orAGYiJ3Y2Wmjg0zaqPOXhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RC5KEUZe;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44DF0606A329
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 10:03:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44DF0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RC5KEUZe
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38699cf08dfso4769405eec.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 02:03:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797242584; x=1797847384; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5QGZcFpZgf8ttlAmgJ4zukB4qZXyiXpWWujR8ZV6lIA=;
        b=RC5KEUZeb5s76UQgBbti5x5wr8Qkgzx0SJyvgqQthYvupJKc3OxO+kRWwpcWIRqArU
         W+yS1EpfbIrmGK0N24gyREJJhdGqzyUxjz3Yz64OHgNete6SyZIjhYR23tyJR7mD1qWC
         42VOh1EhpTJTUuZrHFIhuW+UGgXR1HPgWMDKZsbxCbph6GB/d/8xlMC2qBeJapWOdgM7
         /a5IhfrNQm/67bW+WIGqgOELsjV9WBB2GH7n4szpJOizcKNQi7zWXxKzubjaJIW7Mhk5
         RUmL5fI5bhOKzEws0YHO7cAmy6d59thEsk+cfwVPschHn1oRakv6vOaVmUdSk9r1kSCJ
         bbQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242584; x=1797847384;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5QGZcFpZgf8ttlAmgJ4zukB4qZXyiXpWWujR8ZV6lIA=;
        b=e8+pGyGPcPDti5OxqD6/cFgjvrZdT3fe/Pg/5E20qVypgTjFqgu/lpx//IIMx53cC6
         jp0tkjKvuOOfqzOeDniwzT4zGobHLUpyo4W3vAEx4q3bGBv81uEO/Xgn2N/D4YbZO6/w
         /y3qqRhv89bAs4DYh57v8W6eZE/Cp1hz2cpDOzqRzTtsUdXteJAaURuRH8aKXrvSgTEj
         tIOnq8A8fFSUqU66bJcsZNvDs4m+OLSTJgkj6KQk27mhYJKivN+W2eudTa+Klt8pe747
         b2RRhhvs3yTkrLTEh3SdTqikYvwuCGgxIQ84Is65ZDlbJODXsvtGo2OnyWA2jKmZ3xNC
         ZKLA==
X-Gm-Message-State: AB4q+uEX7SMvYfOWQE8xrkdCEqy9Dml9E4A3uPHdudxQQmTZJFfArYvS
	aYBWhgLy+k9WQibVUjqs8ACnlzFL+KHcTFVVBk2I9WxdYvXuabKw7cKw
X-Gm-Gg: AZFdTZfOVvPTZ3tdBbbKje+2Gvzb/UgwIuGvDId5/fMrILOKZH8nZhZ/e2auSrjPY4I
	MYuprc02gKZfK1UjLM/v4HQ6Z/l2WQhtnWgiO102IhxH4oa0WaCA51P5K5BcZoN9luMU51Puw1C
	j6/vyC9EcFYqYGaE4CxHiEKy7tyIQ31rigtbAVzWCqxeEfqjQjlB/jqXLPXyV/BV8h2dqQ8PNnL
	y9WffcE4i3XMvlSDwXFaGAQ3Lpg/SyAg/T2p91GmH734Av7AkdosfZ+840BGgbwIiU921M8IjcQ
	X75UfRwkNIRf/5fhifkIZgJjd9u1GX7m1Ahagmrw7cV6bhYZQhYdpnU1PPB6exWTs+1kc9gMcCb
	UvI8IsLxilhtgIG5NgUJ6Qj02lp9uuLzkv88gj2cLY+WDPCDBn/ilBlIeZMHqhSl3MdicqcSK8H
	j86VpuhnMjNzZnwmxGIv+b9HKtBMjKEQZkzwgjoCf+Qe9xjJhSu361SyWiEPLyeczRgza4aGgZo
	sy2i722NNYsjqN+PkLqknejo3w9gFW7zVkr4r0SmbVIjbNjRt6BD3pjLpQaeL67AAS+Ohy/SVsD
	d3ZL0MFLblHywpQGYCRG8r19WAegsYZxe8NpeYaqWRdLyGNU6/JXkmkHnAQSc+cK682n2vG+OND
	6iZiiPkOwj7uT2P0MldH0ot8XhZw=
X-Received: by 2002:a05:7300:7b81:b0:386:a193:7eeb with SMTP id 5a478bee46e88-389fc97a3c3mr6065995eec.30.1797242584352;
        Mon, 14 Dec 2026 02:03:04 -0800 (PST)
Received: from localhost.localdomain (SODfx-101p7-110.ppp11.odn.ad.jp. [210.237.238.110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f6b3385bsm26871997eec.0.2026.12.14.02.03.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:03:03 -0800 (PST)
From: ShiTou Hong <redstone.dcity@gmail.com>
X-Google-Original-From: ShiTou Hong <dc_redstone@outlook.com>
To: andersson@kernel.org,
	konradybcio@kernel.org,
	conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	ShiTou Hong <dc_redstone@outlook.com>,
	KancyJoe <kancy2333@outlook.com>
Subject: [PATCH RESEND v3 3/6] arm64: dts: qcom: sm8250-hdk: Add FSA4480 USB-C protocol chip
Date: Mon, 14 Dec 2026 18:02:22 +0800
Message-ID: <20261214100225.2115624-4-dc_redstone@outlook.com>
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

The sm8250-hdk has a USB-C port supporting OTG and DP altmode.
This is implemented with the FSA4480 chip,
which hasn't been added in the dts file.

Change the USB controller mode to OTG.
Enable the i2c controller for the chip and the dp controller.
Configure the PM8150b type-c module and vbus regulator.

Co-developed-by: KancyJoe <kancy2333@outlook.com>
Signed-off-by: KancyJoe <kancy2333@outlook.com>
Signed-off-by: ShiTou Hong <dc_redstone@outlook.com>
---
 arch/arm64/boot/dts/qcom/sm8250-hdk.dts | 142 +++++++++++++++++++++---
 1 file changed, 127 insertions(+), 15 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8250-hdk.dts b/arch/arm64/boot/dts/qcom/sm8250-hdk.dts
index 9dd380fbe..1efa9d53e 100644
--- a/arch/arm64/boot/dts/qcom/sm8250-hdk.dts
+++ b/arch/arm64/boot/dts/qcom/sm8250-hdk.dts
@@ -6,6 +6,7 @@
 /dts-v1/;
 
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
+#include <dt-bindings/usb/pd.h>
 #include "sm8250.dtsi"
 #include "pm8150.dtsi"
 #include "pm8150b.dtsi"
@@ -445,10 +446,42 @@ lt9611_out: endpoint {
 	};
 };
 
+&i2c15 {
+	clock-frequency = <400000>;
+
+	status = "okay";
+
+	fsa4480@43 {
+		compatible = "fcs,fsa4480";
+		reg = <0x43>;
+
+		interrupts-extended = <&tlmm 63 IRQ_TYPE_LEVEL_LOW>;
+
+		vcc-supply = <&vreg_bob>;
+		mode-switch;
+		orientation-switch;
+
+		port {
+			fsa4480_sbu_mux: endpoint {
+				remote-endpoint = <&pm8150b_typec_sbu_out>;
+			};
+		};
+	};
+};
+
 &mdss {
 	status = "okay";
 };
 
+&mdss_dp {
+	status = "okay";
+};
+
+&mdss_dp_out {
+	data-lanes = <0 1>;
+	remote-endpoint = <&usb_1_qmpphy_dp_in>;
+};
+
 &mdss_dsi0 {
 	vdda-supply = <&vreg_l9a_1p2>;
 
@@ -466,6 +499,68 @@ &mdss_dsi0_phy {
 	status = "okay";
 };
 
+&pm8150b_typec {
+	status = "okay";
+
+	vdd-pdphy-supply = <&vreg_l2a_3p1>;
+
+	connector {
+		compatible = "usb-c-connector";
+
+		power-role = "source";
+		data-role = "dual";
+		self-powered;
+
+		vbus-supply = <&pm8150b_vbus>;
+
+		source-pdos = <PDO_FIXED(5000, 3000,PDO_FIXED_DUAL_ROLE |
+					 PDO_FIXED_USB_COMM |
+					 PDO_FIXED_DATA_SWAP)>;
+
+		altmodes {
+			displayport {
+				svid = /bits/ 16 <0xff01>;
+				vdo = <0x00001c46>;
+			};
+		};
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				pm8150b_hs_in: endpoint {
+					remote-endpoint = <&usb_1_dwc3_hs_out>;
+				};
+			};
+
+			port@1 {
+				reg = <1>;
+
+				pm8150b_typec_mux_in: endpoint {
+					remote-endpoint = <&usb_1_qmpphy_out>;
+				};
+			};
+
+			port@2 {
+				reg = <2>;
+
+				pm8150b_typec_sbu_out: endpoint {
+					remote-endpoint = <&fsa4480_sbu_mux>;
+				};
+			};
+		};
+	};
+};
+
+&pm8150b_vbus {
+	regulator-min-microamp = <500000>;
+	regulator-max-microamp = <3000000>;
+	status = "okay";
+};
+
 &pon {
 	mode-bootloader = <0x2>;
 	mode-recovery = <0x1>;
@@ -489,6 +584,10 @@ &qupv3_id_1 {
 	status = "okay";
 };
 
+&qupv3_id_2 {
+	status = "okay";
+};
+
 &sdhc_2 {
 	cd-gpios = <&tlmm 77 GPIO_ACTIVE_LOW>;
 
@@ -567,14 +666,20 @@ &ufs_mem_phy {
 	vdda-pll-supply = <&vreg_l9a_1p2>;
 };
 
-&usb_1_hsphy {
+&usb_1 {
 	status = "okay";
-	vdda-pll-supply = <&vreg_l5a_0p88>;
-	vdda33-supply = <&vreg_l2a_3p1>;
-	vdda18-supply = <&vreg_l12a_1p8>;
 };
 
-&usb_2_hsphy {
+&usb_1_dwc3 {
+	dr_mode = "otg";
+	usb-role-switch;
+};
+
+&usb_1_dwc3_hs_out {
+	remote-endpoint = <&pm8150b_hs_in>;
+};
+
+&usb_1_hsphy {
 	status = "okay";
 	vdda-pll-supply = <&vreg_l5a_0p88>;
 	vdda33-supply = <&vreg_l2a_3p1>;
@@ -587,28 +692,35 @@ &usb_1_qmpphy {
 	vdda-pll-supply = <&vreg_l9a_1p2>;
 };
 
-&usb_2_qmpphy {
-	status = "okay";
-	vdda-phy-supply = <&vreg_l18a_0p92>;
-	vdda-pll-supply = <&vreg_l9a_1p2>;
+&usb_1_qmpphy_dp_in {
+	remote-endpoint = <&mdss_dp_out>;
 };
 
-&usb_1 {
-	status = "okay";
+&usb_1_qmpphy_out {
+	remote-endpoint = <&pm8150b_typec_mux_in>;
 };
 
 &usb_2 {
 	status = "okay";
 };
 
-&usb_1_dwc3 {
-	dr_mode = "peripheral";
-};
-
 &usb_2_dwc3 {
 	dr_mode = "host";
 };
 
+&usb_2_hsphy {
+	status = "okay";
+	vdda-pll-supply = <&vreg_l5a_0p88>;
+	vdda33-supply = <&vreg_l2a_3p1>;
+	vdda18-supply = <&vreg_l12a_1p8>;
+};
+
+&usb_2_qmpphy {
+	status = "okay";
+	vdda-phy-supply = <&vreg_l18a_0p92>;
+	vdda-pll-supply = <&vreg_l9a_1p2>;
+};
+
 &venus {
 	status = "okay";
 };
-- 
2.47.3

