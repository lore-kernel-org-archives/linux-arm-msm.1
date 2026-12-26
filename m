Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798290535;
	b=RMWVOyR/Wzaxh1g6IgO8t2hgsE0tm6jD/oLi6qfYnH8eIczXjt0R79ZyezijwHorvwHj
	 g5M3ah+o1MedRtCCmn4YRQWmG50L95D7lWu8nJdngjr7rTePnn2z46uZbEX4QD155i/qw
	 x5dwvb+cOhikjSvE8TC6bxfKXyUobUeATsafVgxtDGrXUzQnDvFOPlNbWTjGuMeJmVLR3
	 kCEp2sMMO6TtyXdchES9NZpPU8+hVvrQEIMRQcL85Uv6X8Aw2sCMw0F+HSoRJL65d1xgc
	 lqAF25eO+rdaSxFVufzJqdwrxzC4dtMYGB9PQVHn6cWKhZW85W4/CqOaDVgPT2hB8eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798290535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=llqP2tUT1Ib3zfWQ7XzYnvBzf/Troz7dgWPGKfy5/AA=;
	b=MCzQL3r2VE/xlqIEr8CUkl8uOLiehSwoQBrhHi6cLHzeGX2bcObujpVHHrNkNYIzSHDS
	 rUlttj3AHXNQWDBkxROxo2yv/cWXbjqpONlaIWZWv44/F7XYNrYVGDLyhWfHOcRzJxbUp
	 1Vr/2SIE+hJOUe/a2ejGXMREby01kKNCxkAC1xUfvj//exzigKm5hYVSPJTgkcCwe8Tk/
	 4lmBD7/D495QRrb6k0pdmCbTpIWH7aTNbMuR0md9E7+AaPvlm+GZlYWRKEMb9m04knMvR
	 PF3sD0RzRKvJnEHzK/1LLrkFUiBV60Oqn9YOZQZH47ONXN9SonFYVFhcTQMbo/sv7RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Zl37cFhO;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D87C0606A31F
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 13:08:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D87C0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Zl37cFhO
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-953962ef897so425388585a.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 05:08:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1798290534; x=1798895334; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=llqP2tUT1Ib3zfWQ7XzYnvBzf/Troz7dgWPGKfy5/AA=;
        b=Zl37cFhOY1/E3iwIr/NYSwuun3uw2hRE/Y+RAYobsBgVC2CyCp+M9PbxY8cRvGvXpq
         4VylMO2cD4ct0OMNdrLTfOgRXifMJrwmxxKnsFLzI7mVgksSRNlQh/75cqDYpatgputb
         fzuL9kVeRD00BUtYHYwOVMGUj6a5pl9cffmqPAE2ChjDupHgLSBldckiHPkNnxW81WZl
         G7jSp0/OjqGOwqbuiNUIej/C2johzZK9E3ai4wVClY2FYPFtlfx6njZA9D1ghlnXyHNK
         e7Woc7ugdMRmYX/ARVwgrmpPj3FDnMaytbAfljNHm6iPuM3jo/tu/BpZDO3qenOaPHn8
         madQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798290534; x=1798895334;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=llqP2tUT1Ib3zfWQ7XzYnvBzf/Troz7dgWPGKfy5/AA=;
        b=0SfzMT9NPLb/w/zfvSg7/pg6OxvTdo+7o97PSP/poM+OW795BvPPf7BPJvCrxfStk2
         G6hVPSo51hPj8qAuCaZKXQ9FTPAbm8Cj9Xzk8TRnvv1bNaFeIzHtOR1VKau7hO6Ith1H
         Ffe5PwYo0QSMSx+LJ3ZY1oD3wdLhkkQvlOcCMadr2Im19P2b6UJ7goz+BItoJvZtiOfb
         uMJn/VjqQFo/K81wD/dFxWLcb+VS4ioEw3uD1vQVFpOAgc3ELUtS3e0mWmWM6rgU+1ef
         vjubWS5BVnwrFgAZ1n/CKtZLrWIP2SGMMHUsEdwGd4rkJjzP7QQ2LMn3g7JA8KaC6wQq
         WHfw==
X-Forwarded-Encrypted: i=1; AL+hErHO6Qv9JBCo/mrvT/t2DxYsRmOaWwlmQiltbnWeJiXr8ckGPmrFipZLQlT0IZsRtZB3xOUhyZh3IYzbnnHW@vger.kernel.org
X-Gm-Message-State: AB4q+uFB6dmR5cm6gIpCt4aEujK6jO59Q/TAaORGRnEKxGIH0SuQPf+B
	cV4iSK9REv4AFzSeet6JW7hcyIKlFImm0BCRQ5out23tGBx58EFq+WbKaUEtWvN07R0=
X-Gm-Gg: AZFdTZeO0ebESw65XEm6gSnWtQ51Nei07YzT6ZPK4R3HSk+oFZlC5p7W8BgB9cbYbmD
	V4zptruDIDL66GdIsDkd/zvVJxF+n1jYkTs+OogjG648+73bDH6JoUZjiqVTjRnnzLJ8x83vE1x
	mEzxAT6PrFyPvr0jLatRNmEwKrYglCTDtZzLVyUKiJ/WpZJOoG87yiXdsOgjAPG8adTaqCUptqN
	lqpRbeyNsoumy5DUAuQQtr1dQTYnd3ka5Na70qdsAfSbyDksFNl7rt2lcK9ySAvnuClWWAg/+J8
	rY3P5lEQlPRMh/DPlQu2IEVaqsxpHUk0bM7XLgm/IhbMj1JHd3wXGtdm+AJKJGIqA/pA19jtUuQ
	1w8J/M/YVxZFtY1kcfd78BA9GnI+r6KOqYE5A9xLlRglx7BYAoV7TeVsZGd6ieowx76jATKj0Ca
	f88LBcbqE9y9dw2nmyqjcjoKm8Jcz5laVyv6pwHHP5LRQRsn4mkD8850APnXj7MbHBztyd+len/
	Hsq1DY+qfAwncNXuCfz2rNAC3mD7UPKiACDyWj24VcDoTKcpIzM92L0wL4uIBxLi4Wh9rJipyje
	1rK17HF9Ek/bJ0s2utw4axtnuIQ=
X-Received: by 2002:a05:620a:a718:b0:942:a42a:78a2 with SMTP id af79cd13be357-9562ac99957mr2173504085a.31.1798290533816;
        Sat, 26 Dec 2026 05:08:53 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::9])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951def4cfb0sm1723102085a.13.2026.12.26.05.08.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 05:08:53 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Aleksandrs Vinarskis <alex@vinarskis.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] arm64: dts: qcom: x1e80100-dell-xps13-9345: wire touchscreen power enable GPIO
Date: Sat, 26 Dec 2026 08:08:51 -0500
Message-ID: <20261226130851.25985-1-lnicoara@thinkoid.org>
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

On the Dell XPS 13 9345, TLMM GPIO 75 controls the power rail for the
I2C-HID touchscreen on i2c8 (0x10). Currently ts0_default pins gpio75
output-high permanently, leaving the touchscreen controller powered
across system suspend.

Model gpio75 as a fixed regulator (vreg_ts_3p3) with startup-delay-us =
<5000>, off-on-delay-us = <100000>, and regulator-boot-on, and wire it
as vdd-supply on touchscreen@10 with post-power-on-delay-ms = <200> so
i2c-hid-of powers the touchscreen down on suspend and brings it back
cleanly on resume.

Signed-off-by: Liviu Nicoara <lnicoara@thinkoid.org>
---
Tested on Dell XPS 13 9345 OLED (ELAN 04F3:4216 touchscreen on i2c8)
across short and 8-hour deep suspend/resume cycles: VREG_TS_3P3 binds
cleanly, disables in suspend, and touch input resumes with zero
i2c_hid_of errors. Combined with disabling five UEFI-enabled unconsumed
PMIC rails in qcom-rpmh-regulator, overnight lid-closed deep-suspend
drain dropped from 0.60 W (29-minute run) to 0.435 W gross / ~0.37 W
net (3,474 mWh over 7.99 h, 0.88%/h; per-patch share was not isolated
separately).

base-commit: fe13a9e3e62e (qcom/for-next)

diff --git a/arch/arm64/boot/dts/qcom/x1e80100-dell-xps13-9345.dts b/arch/arm64/boot/dts/qcom/x1e80100-dell-xps13-9345.dts
--- a/arch/arm64/boot/dts/qcom/x1e80100-dell-xps13-9345.dts
+++ b/arch/arm64/boot/dts/qcom/x1e80100-dell-xps13-9345.dts
@@ -279,6 +279,24 @@
 		regulator-boot-on;
 	};
 
+	vreg_ts_3p3: regulator-ts-3p3 {
+		compatible = "regulator-fixed";
+
+		regulator-name = "VREG_TS_3P3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+
+		gpio = <&tlmm 75 GPIO_ACTIVE_HIGH>;
+		startup-delay-us = <5000>;
+		off-on-delay-us = <100000>;
+		enable-active-high;
+
+		pinctrl-0 = <&ts0_reg_en>;
+		pinctrl-names = "default";
+
+		regulator-boot-on;
+	};
+
 	vreg_vph_pwr: regulator-vph-pwr {
 		compatible = "regulator-fixed";
 
@@ -932,6 +950,9 @@
 		hid-descr-addr = <0x1>;
 		interrupts-extended = <&tlmm 51 IRQ_TYPE_LEVEL_LOW>;
 
+		vdd-supply = <&vreg_ts_3p3>;
+		post-power-on-delay-ms = <200>;
+
 		pinctrl-0 = <&ts0_default>;
 		pinctrl-names = "default";
 	};
@@ -1360,12 +1381,6 @@
 	};
 
 	ts0_default: ts0-default-state {
-		disable-pins {
-			pins = "gpio75";
-			function = "gpio";
-			output-high;
-		};
-
 		int-n-pins {
 			pins = "gpio51";
 			function = "gpio";
@@ -1381,6 +1396,13 @@
 		};
 	};
 
+	ts0_reg_en: ts0-reg-en-state {
+		pins = "gpio75";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	wcn_sw_en: wcn-sw-en-state {
 		pins = "gpio214";
 		function = "gpio";
-- 
2.56.1
