Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372491;
	b=AqCoDOWcYAUhrxK0Gu0wO3v+HvEU3SIcxGRyyl76sZlNU4tyZKhT16O0oC14t7JBay9q
	 FVwX+rrrSbluju/U5bG14/XMEsFhneuiPFYbz7/UoyB3ORZ29EuJbiFaCd6mmE2Fi0pSS
	 B/mQlbVkuvwZHvc6NzYMNJUpg7MpZpiFBN/yGBoUN9pdsUBkC+yHEtbPLxdOJ+6CQt5qB
	 lmLJgp8E6imEeARA5MZ6MTNkZUmYTz5w9L3uzn+YuAkYvS4LB4VG8Z5lZxpu2se71qNSi
	 iY+jb4VnyCuJ0T0horb3XTE8huOW4hEUgV3cz/jshk8y/kVKQzupkAEdE3U9x0kAisg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=+vYCO5UP63G9yP9MSj1REvqf/ioWAlbqnh37BiCqsTI=;
	b=0SDLgF1jlNv86Pl47cEtVmiOP3AyDCSm79SRbfeJVTRusyyk+ul1TTNXgLBUvYQQF99e
	 SGcLIMrRr7SHdql4UtgvvbSGlObuxC4t/mU80U3DXijUswXiDP8zOfqerDVSJdlvNuU+z
	 7GXnVElMpLWibZBkDpHYjySsSwHmVsjJILJOfXscpBAK+rYuzHAj1hPCFqnoNR/G/H12r
	 +uvk/l1ZysDYE0bRvAwqWs4yt7OVv4yHNQ8WSKW9VkftnZ+LupzLJpI+P78PoA09K89OS
	 Zj/ed8JL3o4X+6dyD1SBo1dn0OcCeDzDSunKrkBx9lrP4B+WcbpQz4x3fEzlAVT7tIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="J+Ow/pp4";
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99FBD606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 08:21:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99FBD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J+Ow/pp4
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so979043a12.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 00:21:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796372489; x=1796977289; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+vYCO5UP63G9yP9MSj1REvqf/ioWAlbqnh37BiCqsTI=;
        b=J+Ow/pp4wHdgUn5zlwYWs//iBcRHo8y7Fk21Z5R2IbyX3FC8xv7Ig2CxAuAEo7lHl0
         9bJQZYEm+0X9OTb4kegtvDRqxMNpRPiuns+2Q8tBO3f1t5rwkKr9Ir3m//BTimxSlMSU
         44eXrzBv+BkLe65CkQ4cnDlujYufQHDmSuxUdBr0wgs2CscTcm+qDHx3naVXWdppHwtq
         Lh96+EUiiaumKVTmx/36iD0ypREeyhcRdRB5eaDGRRbPW/IYKVWKVaje3O+7gNwYmzJw
         4Nt94sfHPB2Nw4qTRH1PAcqQ9anoR6svOlofgzXVwmKyvhBkQ8PSRCKN/hOM2r/Mr2Lr
         vBWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372489; x=1796977289;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+vYCO5UP63G9yP9MSj1REvqf/ioWAlbqnh37BiCqsTI=;
        b=ruUbtbLdNvM905rlLGE1FVSPo23T0RQK5f4/P4+D699DXnTAD1GUG+eHN9+P2hPpxi
         jLwxVQuPQQ3wa2yGFj8m4vCCnC1W69DxID3cJ8PPV+eo+Ybewwme7I9Q/+zyPwUHyH0x
         wyNtRMqzd8eqxbJBqA3qu1SM6lpz2arzKvm5oSlwgVbvrEvuJxrl90pVM+hlkX1SaDTa
         1J43PpvIBnWMWjIBbGrt4TCSPlGR/TQM+/dhkurzv06NURdHAenXqc65NayARPHm6nXn
         vaEOuSYdv9lmG83+hrTzTpx55XH6iZozP9RVnCpU2HCvzbdDacs0kIaREqVYPMh4ubll
         EhGA==
X-Gm-Message-State: APuU4Z8TzS4S4/+idxGWHZhCHK0gPbJYeTsXSw/i6B9V6vJAvYPlEbZC
	wER4YGzK/sgW0nw73TuMjQ7mOTtTXTDqknILcdpP7l+nm/NoqQgfsNBQ
X-Gm-Gg: AZFdTZdTNsAwdQL+RjR+GuUA79zvf5p2iIy/jHP/jgidFxJB9nbegzG5O+cwlvSAWQc
	WjGiuKvRKFxwT8XlnGP/yUSOX8BN6ovRPkW27XQeJ71gEidzNwlclBHuWJaenvJEjGq7dA5RMyo
	jYBA52HMOFr9LIlA1HDJh0mz21oWmBi7LOKPRMVOi1qR833DORSPI3jWOWsauRCUeDPuIn4QcnB
	zgZdAOZsIyvSqHqj9urmzILYbhTDoYumgUXZqeHlbVmdrlEI7awtgM+wuQTTNyopxXK/F85Baid
	uujzpPATV3QUKZ2gDNZNRZoMwf/eN9PBq0V2W4oyIimM6/GSBqtgGXQbCv3sBuKuAY4QoU0WFv/
	cMVKhnDlfQCCPRYJhz7NJGfH1Ddx5h4w8gSnlHc47FCRjKCJ+fthfEVMu3co18vNzXDeiZ2ngXs
	UU7fnEnY4wbLpqb6BuKOf85msYFK0kCqSkodyWjf7miIjbBIGY0eiU+SmDO6xQ4AbYXTx+0wFHY
	JgioEySEVzXn2oC48lTDO+lSN/6cXUqk0Fe/w+VhdRYQ8Ez9atrXDZSarP0c5ec5mJY3cto+Osv
	AxHpK4kecvOqQaLwTBQWuKHNE/nkv3HgKa+jjqRMDz00qjX9WDu8YtGuRd3vX0GT
X-Received: by 2002:a05:6402:eaa:b0:6b6:e6a9:bf45 with SMTP id 4fb4d7f45d1cf-6bcc04e3d91mr777664a12.5.1796372488971;
        Fri, 04 Dec 2026 00:21:28 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfedddasm639551a12.22.2026.12.04.00.21.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:21:28 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Fri, 04 Dec 2026 10:21:26 +0200
Subject: [PATCH v3] arm64: dts: qcom: sm7125-samsung: add fuel gauge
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
Message-Id: <20261204-sm7125-samsung-fuelgauge-v3-1-af0083219ffd@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32PQW6DMBBFr4K87lQeU3Bg1XtUXUzswXEVQ4INS
 hVx9xqIFHXRbkb60v/vae4i8ug5ira4i5FnH/3Q51C+FMKcqHcM3uYslFQ1okKIQaOqIFKIU++
 gm/jsaMo9qrSpSZoGayPy/DJy528b+uNzz3E6frFJK+/RGPk6ZWfaa09lW+xCzEKj8SDBXTzYQ
 EBaN3VpG0Zj2hlXzpEigxlC8Kkter4l2MZKlmIVn3xMw/i9vZgHq+fxTfn3NzMCAltjuZOSau7
 eXSB/fs2aDTqrJyiff0Aqg97o0KlGa1vJX6BlWX4AXSXZqYIBAAA=
X-Change-ID: 20261121-sm7125-samsung-fuelgauge-a57c6a0c916c
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 Erikas Bitovtas <erikas99876@gmail.com>
X-Mailer: b4 0.15.2

Samsung Galaxy A52 and A72 use Silicon Mitus SM5714 interface PMIC,
which includes a fuel gauge as one of its features. Enable GPI DMA and
I2C controllers, add battery bindings and enable the interface PMIC fuel
gauge.

Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
Samsung Galaxy A52 and A72 use Silicon Mitus SM5714 interface PMIC which
includes a fuel gauge to measure battery state of charge. Add device
tree bindings for their lithium-ion 4,500 and 5,000 mAh batteries
respectfully, enable GPI DMA and I2C controllers and enable the SM5714
fuel gauge.

Tested on Samsung Galaxy A72. The driver reports the same SoC and energy
as on Android.

This patch depends on a currently unmerged series for SC7180 GPI DMA:
https://lore.kernel.org/all/20261112-sc7180-gpi-dma-v1-0-2a8eceb49563@gmail.com/
---
Changes in v3:
- Removed voltage-min/max properties for now. Need further
  investigation (sashiko).
- Corrected trickle-charge-current-microamp to use
  charge-term-current-microamp instead (sashiko).
- Link to v2: https://patch.msgid.link/20261202-sm7125-samsung-fuelgauge-v2-1-4a8f2977d50f@gmail.com

Changes in v2:
- Included additional properties for batteries. The values were taken
  from vendor code (https://github.com/LineageOS/android_kernel_samsung_sm7125/blob/lineage-24.0/arch/arm64/boot/dts/samsung/drivers/)
  as follows:
  - battery,low_temp_topoff -> trickle-charge-current-microamp
  - fuelgauge,sw_v_empty_voltage -> voltage-min-design-microvolt
  - battery,full_condition_vcell -> voltage-max-design-microvolt
  - battery,recharge_condition_vcell -> re-charge-voltage-microvolt
  - battery,max_charging_current -> constant-charge-current-max-microamp
- Link to v1: https://patch.msgid.link/20261123-sm7125-samsung-fuelgauge-v1-1-edcdef00a6ef@gmail.com

To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org
---
 arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts   |  6 ++++
 arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts   |  6 ++++
 .../arm64/boot/dts/qcom/sm7125-samsung-common.dtsi | 39 ++++++++++++++++++++++
 3 files changed, 51 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts b/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
index ecba5be8164e..092dedcbc5ef 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
@@ -15,6 +15,12 @@ / {
 	qcom,board-id = <0x22 0x6>;
 };
 
+&battery {
+	charge-full-design-microamp-hours = <4500000>;
+	charge-term-current-microamp = <225000>;
+	constant-charge-current-max-microamp = <2800000>;
+};
+
 &rmtfs_mem {
 	reg = <0x0 0xf4f00000 0x0 0x202000>;
 };
diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts b/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts
index f18d03de1585..64527ea0a4c3 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts
@@ -15,6 +15,12 @@ / {
 	qcom,board-id = <0x22 0x5>;
 };
 
+&battery {
+	charge-full-design-microamp-hours = <5000000>;
+	charge-term-current-microamp = <250000>;
+	constant-charge-current-max-microamp = <2700000>;
+};
+
 &rmtfs_mem {
 	reg = <0x0 0xf3700000 0x0 0x202000>;
 };
diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi b/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
index 59ef4921f31e..d1abb5eff1b3 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
@@ -22,6 +22,12 @@ / {
 
 	qcom,msm-id = <QCOM_ID_SM7125 0x0>;
 
+	battery: battery {
+		compatible = "simple-battery";
+		device-chemistry = "lithium-ion";
+		re-charge-voltage-microvolt = <4310000>;
+	};
+
 	chosen {
 		#address-cells = <2>;
 		#size-cells = <2>;
@@ -379,6 +385,25 @@ &dispcc {
 	status = "disabled";
 };
 
+&gpi_dma0 {
+	status = "okay";
+};
+
+&gpi_dma1 {
+	status = "okay";
+};
+
+&i2c4 {
+	status = "okay";
+
+	fuel-gauge@71 {
+		compatible = "siliconmitus,sm5714-fuel-gauge";
+		reg = <0x71>;
+
+		monitored-battery = <&battery>;
+	};
+};
+
 &pm6150l_gpios {
 	key_vol_up_default: key-vol-up-default-state {
 		pins = "gpio8";
@@ -421,6 +446,20 @@ &qfprom {
 	vcc-supply = <&vreg_l11a_1p8>;
 };
 
+/* External pull-up */
+&qup_i2c4_default {
+	drive-strength = <2>;
+	bias-disable;
+};
+
+&qupv3_id_0 {
+	status = "okay";
+};
+
+&qupv3_id_1 {
+	status = "okay";
+};
+
 &sdhc_2 {
 	vmmc-supply = <&vreg_l9c_2p95>;
 	vqmmc-supply = <&vreg_l6c_3p0>;

---
base-commit: 8f34aca9d0ee8201cd45a58b51a476d3a40916b0
change-id: 20261121-sm7125-samsung-fuelgauge-a57c6a0c916c
prerequisite-change-id: 20261111-sc7180-gpi-dma-a77963d9e1cc:v1
prerequisite-patch-id: 70dc64e33232cae6744eeb11e8f53e099eb49c1f
prerequisite-patch-id: 1ba00e1d0ffd80fa49f64e8b627ab07ce9478e74

Best regards,
--  
Erikas Bitovtas <erikas99876@gmail.com>

