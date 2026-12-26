Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798297571;
	b=J5RkJ5fCIwB46/rzVI0HNPPn8wMRTUUh73mrApbIbB/gcNU8Gq543NUReZNmwYmd9dhH
	 oKMfbM0X4nSqLg2OqD2WuwjZqIqmZXQNvaYudhlsUYrXBkp4ImRMWOtAtpWTT6odnhW2j
	 QEyQkTueCqQtM+kFt5kezViRPwp7gu9yWHihAQFk4h7iWwRIKkc8XjA5OvEgWj7HXOmFr
	 mErwLzLuItNHVEYP8nrFUpYeA5FUkuP28XOOOAMBrLTOQbKRSPbsSXPEouN3jxr+e2smk
	 JX/JJhD2KpU2kRinEvaAV9Uuy/NpKsLxpklkFuOy5Qq3EiuJnZkUXa+OF5uJk0D7uPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798297571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lxgm/0WK1Y4DvNIGFUpM1UxA59CCT7xMBYURPJgcwKA=;
	b=hOXoku4T/nzt52O1P425VvNWfAw06B1sRtJMaGMYarF+mCwjHrRRXfzfI7fdAoAuwG2V
	 jrjqEBy0zrhQ8SrBqHnpNPvdRyq/q82xfz14TzDeulOERkX70ZnzWOTnyrQ1ZLgGECyro
	 Mrj/OgVtPgALD2/1FvfyQmC12TpII0Y6dKieOlnr/pCvz8qIenivge9+OnMQJJkiglicD
	 w4lEnsVoiIUZspc9fcqJB1DG6sA/eamSJ8KCnBl1BdSQFNfzbisB04208TmdwMgtwx02+
	 bteCeSJ0nQJos2ZT2IOfAkA3h3a4pa+dwt4uvql2o64D9jxKWvvEZhBF23R16DlH6tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=D834Hq5l;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A2B3606A31A
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 15:06:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A2B3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=D834Hq5l
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-952968a0784so448909185a.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 07:06:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1798297570; x=1798902370; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lxgm/0WK1Y4DvNIGFUpM1UxA59CCT7xMBYURPJgcwKA=;
        b=D834Hq5l+ZbjhYF1kQz0YVGexonE5seZKlhzItk8QUPpIrHI0ysUG85eUrrZZvW/vT
         qNtcAMezhJN/lqGYdlF902/DfdQOytttsXdEXj5/zCSHu8YMtJvMwRdpIwPtzeWRl06W
         k9CH4PPDXbV5MvDYxpFBLG+6nWsfRLlzF7mU7/6xX17g5a8wYU8v4wwDqu/AWNX8ngZD
         wow+FA3jjExwD3OpUWJhCeHgH9o1SnmeN4Rxe3v0CGL3w+Iz0f4PbXR9V5AZqMZL0kiX
         Xbi4GYm3TVgHA0ReK3fgJbderThGK+gJbGRwt/sqdQtSXjF7+FVl0cNmZK6QMBPAx57/
         Dj7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798297570; x=1798902370;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lxgm/0WK1Y4DvNIGFUpM1UxA59CCT7xMBYURPJgcwKA=;
        b=sc31bYqEIMr15cZ9Bc2SFxwdO6Xn4VvF/g4b/+rOqgxyUNPRTnPpW8lTEGjHiTIdmg
         VfRVyMEopVvHsXRBOwJs4oa+8+SaHLf4uZD/jWVT5CzVfFBgU+c3nioLGsNJycXCogTn
         /PaSIrbWe0oVJdR3OHfcpR8c69BlwSlQFXlMFyv+9xwVB1tLbwTLHeVaDixWu/YCLQw7
         Yq2SBasab7sk8LF4oroCtZPfucvtI2IcoaN63n2hVR7cPJ26VHgPZESRP+S3Euyvn/yG
         Bi7wN3o85se/Dtzj0itTeXkNi0YsSaA1JzdNS/i+vTyF+UW6RJCVOv/EGuhbls8gHGsR
         D+hQ==
X-Forwarded-Encrypted: i=1; AL+hErHaDAp34hiTQaZ9gCouRNY6ZrZvZJhu7RRY6sgduJeS/xVz8gfLgqe8CnUkMzjL3JI4Hv9H2PwKnw5H87tC@vger.kernel.org
X-Gm-Message-State: AB4q+uHAtXZR8972+EYT+/m8W17f+zz8LaW7sPo8wWEMxms5+GID5QZk
	be6wwdWmGPEULU9IxXdR3zjKbevaro8BUf8F1zxLwoeZytN1yoOYGG9zzQnwjWE8v/I=
X-Gm-Gg: AZFdTZfHbvxQVlB32+dcPAMluDOxg16bwgvOtMDNilB9C8ofNBr0gnECNYKlwlYVdKj
	y0YXmvsjiPQZuzcuZ/zLaal0aLLHuqe3ETlzvxrGxfnoxJ2p7qwOU26Ut2M/eb0U8KDx+mfiBoa
	fKhI0YkA6HbLMPzckpOwPdT2++n9h7GfIUFxB9Q6qAQmblgopgidYmmMHJby9JXThT1IVOZsyGI
	7MEq/yL06EIOQNzHNnRV/jV/P+PBreGEXJTY8svS6i2hpOrnaVP6HBvyrYe3pTVoVQcgm5YMCWY
	uQ6brt/LBrEv/C+rw+mXGNxCJmJJft/oqsdh4mLeCJKPqOfDM5zWLBIFvf7jduJgyl5NS8dV0ub
	D8EZqsckNWBd5uhu/fZbuIGH57N3+AF+RyoyG4ABO08jS2KgoYR6bDKwQB53JdrKolmZTrlei9W
	54hIcud80lmMoi/TMZC7/MKiKib51BJ4RhjsHhbpyRzJLKZalxFH4MR+GtH7h8/JpaCfIl7rL11
	vJGb9giPD4jQ+iCiRV74YJ/+XhEQAUoD2bbdjueXwOysJ21EKe1MU6Vctuazwzau8twWZXALh16
	D7Eass2FIKLKAUdTVjNdAwCrQ4jiD00nu3fO4sXLLRwB8esP
X-Received: by 2002:a05:620a:4150:b0:95c:5f1f:88c1 with SMTP id af79cd13be357-95c5f1f8a4cmr1038047885a.27.1798297570044;
        Sat, 26 Dec 2026 07:06:10 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::9])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42a410sm1733173385a.16.2026.12.26.07.06.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 07:06:09 -0800 (PST)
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
Subject: [PATCH v2] arm64: dts: qcom: x1e80100-dell-xps13-9345: wire touchscreen power enable GPIO
Date: Sat, 26 Dec 2026 10:06:06 -0500
Message-ID: <20261226150606.10779-1-lnicoara@thinkoid.org>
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
<5000> and off-on-delay-us = <100000>, and wire it as vdd-supply on
touchscreen@10 with post-power-on-delay-ms = <200> so i2c-hid-of powers
the touchscreen down on suspend and brings it back cleanly on resume.

Reviewed-by: Aleksandrs Vinarskis <alex@vinarskis.com>
Tested-by: Aleksandrs Vinarskis <alex@vinarskis.com>
Signed-off-by: Liviu Nicoara <lnicoara@thinkoid.org>
---
Changes in v2:
- Drop unnecessary regulator-boot-on on vreg_ts_3p3 (Aleksandrs Vinarskis).
- Pick up Reviewed-by and Tested-by from Aleksandrs Vinarskis.

v1 tested on Dell XPS 13 9345 OLED (ELAN 04F3:4216 touchscreen on i2c8)
across short and 8-hour deep suspend/resume cycles: VREG_TS_3P3 binds
cleanly, disables in suspend, and touch input resumes with zero
i2c_hid_of errors. Combined with disabling five UEFI-enabled unconsumed
PMIC rails in qcom-rpmh-regulator, overnight lid-closed deep-suspend
drain dropped from 0.60 W (29-minute run) to 0.435 W gross / ~0.37 W
net (3,474 mWh over 7.99 h, 0.88%/h; per-patch share was not isolated
separately).
v2 (without regulator-boot-on) build-tested (W=1) on qcom/for-next and
boot/deep-suspend/resume verified on Dell XPS 13 9345 OLED (ELAN
04F3:4216, zero i2c_hid_of or regulator errors, touch input responsive
across suspend/resume).

base-commit: fe13a9e3e62e (qcom/for-next)

 .../boot/dts/qcom/x1e80100-dell-xps13-9345.dts     | 32 ++++++++++++++++++----
 1 file changed, 26 insertions(+), 6 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/x1e80100-dell-xps13-9345.dts b/arch/arm64/boot/dts/qcom/x1e80100-dell-xps13-9345.dts
index 7fe2a4344496..3577ac3315e7 100644
--- a/arch/arm64/boot/dts/qcom/x1e80100-dell-xps13-9345.dts
+++ b/arch/arm64/boot/dts/qcom/x1e80100-dell-xps13-9345.dts
@@ -279,6 +279,22 @@ vreg_rtmr1_3p3: regulator-rtmr1-3p3 {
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
+	};
+
 	vreg_vph_pwr: regulator-vph-pwr {
 		compatible = "regulator-fixed";
 
@@ -932,6 +948,9 @@ touchscreen@10 {
 		hid-descr-addr = <0x1>;
 		interrupts-extended = <&tlmm 51 IRQ_TYPE_LEVEL_LOW>;
 
+		vdd-supply = <&vreg_ts_3p3>;
+		post-power-on-delay-ms = <200>;
+
 		pinctrl-0 = <&ts0_default>;
 		pinctrl-names = "default";
 	};
@@ -1360,12 +1379,6 @@ reset-n-pins {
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
@@ -1381,6 +1394,13 @@ reset-n-pins {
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
