Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796234212;
	b=NJikCmROjJ3fjATuIR+Jwx0AXKmm8Q1z+mox+MdoXPOnFL9OxcH8uHiPwvmplmFzEJ7M
	 a9r18zYXUhJPw7rqTLP12cn4X/XpSdJqMmBXI/LL/H5X5yQzPSGIFx/al8bTSGP30SBSt
	 /UEQF4EJwar1ByQnELAQDH55c/4nFo814pdavdpHeLqIuKss9ytWsFXwRR6Sq2+jw2vSJ
	 XO7/aiRcntC38MsInXnjebm/aJAms1Dm+1zukent2Raqt1Ck6C9ffdJUbATWi5bUtQx+n
	 Srjfh9BM0EmdrmqG28Se5o97Ea4EgvRX//1W3A6EkbBCwUwb+4c4eVpwteGU6Yh8btQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=a+9NtUzcNgz5bP4rewu+U4U8S19Yz2gff/r7Jv4EpOA=;
	b=vovN4mHti6yaAkr4gMnl2ePerKbBMtumatt1zuSBnIo/phx2n3tPZn1LVfEv+faxj7fn
	 TgQHlAHp6XvIAxAvYqrNcwamI/V3gQOHSQIIEtJo5LXQ4VjW9YM2oGiM2Z7tdxAyAk/Rb
	 x1OK8qPGcvSQGDw8ZOCaosqPCTsJbX1jhTVKc4FQrqmKCAWZxlbI+51K7V97/ugIrXJwN
	 0HSvEuUtnldE+LhWptP2I1M4nghaOAC4JVipvRn+bYCmN98M6/94HN+o3h4NOnz+31lfO
	 QXl4pHkCp+qhl+p8JSy75Z3w1WGeX5Ta1oGK5+kldatnVVZA1Sa+kEq/2JmEgnO3sIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MoSFQ6U1;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 119D2606A32F
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 17:56:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 119D2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MoSFQ6U1
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c51c294cef6so737895066b.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 09:56:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796234210; x=1796839010; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=a+9NtUzcNgz5bP4rewu+U4U8S19Yz2gff/r7Jv4EpOA=;
        b=MoSFQ6U1JtiT9m8qcl1sujwiBPfCHVRO4cJNlLCnpvfY3dw5c4PLtKfZ71x8bGgD6J
         YZJKFp0i1wDaMLvsgyTAme+ge7KgQDFnP1lT/i7jcLpEfpLBebl9g4H6UVMUGduQd4vL
         CtgtLpxg9VGj9/5g7WtpJCEGEevK0mvODjiPOj9VKkF/4gOJon7PGJcIqDRQAwPODf52
         y5lpudQ2KFN5a3oYVC0ih1h8cD++JqPad316zriT7iFzeboy28djuHVL1ZYYmt6Zsy8Y
         0DYm9kys2oPb/GTkqxKaELLz6nXSRWmAZFjxD9uY9jnKm8AV8tEKBL1oyvKrqD6EXkGc
         mhtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796234210; x=1796839010;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=a+9NtUzcNgz5bP4rewu+U4U8S19Yz2gff/r7Jv4EpOA=;
        b=IyE8jP7YFsRVEqs0YInd6Pd9Mytvlt151c+T1/UTIdhKDayoEeIUQgrFoF2tXtg3aD
         BG/68Alzj0VsBDw//XZHa3AlzhGlPm9zSdrPcOpMmN5m9QiHZRrNfQ0K1P9FBF9ZHQR3
         IOOEOW/rl35YfDeXWsGD4mzos9Oxf0tA/vrets3Nbz5gHmsY/ViWg6T2cH3BCwY+rXdz
         mu543F6o5u0cOg0h6S+1vx8M+APDv1zkXlKXOZTSTrf0SOir4fHZF1SUfT/yp0WDN5/D
         nuuDB90dNG0P0lPmnVPPsw/H3rn40HGiDNqzFPLbONuKLhGNzX1D2kt0dDJBABqi+7VE
         gz3g==
X-Gm-Message-State: APuU4Z/iHfaeQ2WtbaQF6IJRCyoVEJnjMcxvtd/QMOpwnzlLUljzkWwK
	Q/MvlfplJ0nujZ6N9h3StJbE2GgQF+JRVbEDFi796+zSin2efDBO0RKczUASJglr
X-Gm-Gg: AZFdTZewCoivLJLL9O+vhjVzFfRlvaXOn9bAmhQTpE0pbu58glvEWxe+0O5OXr9gM+v
	upvviosw1fUvjiBPqytjMljBNHmAX/yVa7z8yk+8/UjdSE4TtjRtEyOdpO2MzFOBQup79HD5AEC
	sy3Gf15yrJw+/YVI4igoIwXhhkOHmphpA19rqXE+uAtvCLokc42dD2p98CAKNqmR8DEisrwRaXb
	i2oZKJS4pufTCue2HKz5YYmsSwEZ1RYClq9zeN1m/p1Dfj9PWxXsdwthSMkAO4f89z9rTfggvoo
	ViW3lIOvwmhGp0hQ7sA8wIVi8C0b9ptf8CvLofBX7gJunARoqTg+iik0EayLeRNdsriS8dX/6hn
	8VFr+IX0datTupBBCGW3zMoWwvuSIBAuLH4kUwqG0Y/RBzDYcIznGS8rC1ucApQ8cNNOuOEkQBr
	yAJFQ+Ajq3NbmkQgBjRR3XChb3ggetIynYyH14n0T8A++2EQXhSOT1b0D3A6MTJIJ43YcTpd0y6
	znOH+By5WNpxTFrrhklZB0Au3Ttarm3pwcCIh2N5DIwgYZzRvbI9AbKGGQQyBGWZvjsVM/PPgLH
	594TgRwORxMO8D+Rn87IKIqwTHyoeoVZxEJ48w4hHqXB
X-Received: by 2002:a17:906:694f:b0:c50:ff1c:22be with SMTP id a640c23a62f3a-c513aace676mr2532567766b.16.1796234210430;
        Wed, 02 Dec 2026 09:56:50 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea6e29sm1349184966b.43.2026.12.02.09.56.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:56:50 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Wed, 02 Dec 2026 19:56:15 +0200
Subject: [PATCH v2] arm64: dts: qcom: sm7125-samsung: add fuel gauge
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
Message-Id: <20261202-sm7125-samsung-fuelgauge-v2-1-4a8f2977d50f@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WPzWrDMBCEX8XonC1ahci1T3mPkoMirRWFyE71Y
 1KC371rJ9BTLwsDM/PtPEWmFCiLvnmKRHPIYRpZqF0j7MWMniA41kJJpREVQo4tqgNkE3MdPQy
 Vbt5U9plDa7WRtkNtBcfviYbw2Kq/Ti+d6/lKtqx9b0ei78rM8rL9IfmDDYgMtC1+SvD3AC4aM
 G3b6b3rCK3tZ1x7ziYT2CnGUPpmpEeBLcxHrOBLyGVKP9tEDqyc95r9/2tmBARy1tEgpdE0HH0
 04fbBGHFaluUXzUN6zzkBAAA=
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
 .../arm64/boot/dts/qcom/sm7125-samsung-common.dtsi | 41 ++++++++++++++++++++++
 3 files changed, 53 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts b/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
index ecba5be8164e..33ce9e454017 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
@@ -15,6 +15,12 @@ / {
 	qcom,board-id = <0x22 0x6>;
 };
 
+&battery {
+	charge-full-design-microamp-hours = <4500000>;
+	trickle-charge-current-microamp = <225000>;
+	constant-charge-current-max-microamp = <2800000>;
+};
+
 &rmtfs_mem {
 	reg = <0x0 0xf4f00000 0x0 0x202000>;
 };
diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts b/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts
index f18d03de1585..fef0db054e1f 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts
@@ -15,6 +15,12 @@ / {
 	qcom,board-id = <0x22 0x5>;
 };
 
+&battery {
+	charge-full-design-microamp-hours = <5000000>;
+	trickle-charge-current-microamp = <250000>;
+	constant-charge-current-max-microamp = <2700000>;
+};
+
 &rmtfs_mem {
 	reg = <0x0 0xf3700000 0x0 0x202000>;
 };
diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi b/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
index 59ef4921f31e..a90e3b3184cd 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
@@ -22,6 +22,14 @@ / {
 
 	qcom,msm-id = <QCOM_ID_SM7125 0x0>;
 
+	battery: battery {
+		compatible = "simple-battery";
+		device-chemistry = "lithium-ion";
+		voltage-min-design-microvolt = <3200000>;
+		voltage-max-design-microvolt = <4330000>;
+		re-charge-voltage-microvolt = <4310000>;
+	};
+
 	chosen {
 		#address-cells = <2>;
 		#size-cells = <2>;
@@ -379,6 +387,25 @@ &dispcc {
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
@@ -421,6 +448,20 @@ &qfprom {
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
base-commit: 368dbf53b0d21903f0b6d13a223c0a40ac7c2da8
change-id: 20261121-sm7125-samsung-fuelgauge-a57c6a0c916c
prerequisite-change-id: 20261111-sc7180-gpi-dma-a77963d9e1cc:v1
prerequisite-patch-id: 70dc64e33232cae6744eeb11e8f53e099eb49c1f
prerequisite-patch-id: 1ba00e1d0ffd80fa49f64e8b627ab07ce9478e74

Best regards,
--  
Erikas Bitovtas <erikas99876@gmail.com>

