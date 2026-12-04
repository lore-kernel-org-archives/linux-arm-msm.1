Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387309;
	b=gJKP2fZvWDy5kyXRp8+1VX9X2KyBC8cInJYtvWnH5YywhP7QdISUX3XQ3KfTgY4Z0npn
	 sMBJmG1FylccC0K4IybggWJlcjRxI8PBJn/xUGfKzUnTBsz4wZVP1XyLtssqOCB0eD56k
	 AbkOYPs0p9xSRJKwpJkwpUqQBMEKI1q6o1qJE4Q4WaocnMeV9bDOUUjXBMataiOM7cle4
	 YW2KtELUxWsNf8oa4FfRolKxUtUbyb7M1L7f1rBJyegtrj9sjKaFcKGUxIiyoclHpU9qv
	 Y8zlOAGedkt1OubtsxLuYhc9CvRSTg/6h0tpwx9otx4G13FUEY+pUSfyzQVN3rZGvRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=3z77cflC75tH3V0GGBjQ3GBzAqM5ObkLfSeM5fyzF7E=;
	b=C9XPsulXPHUwzYr51cxGrYbqHRfzxqLA0T6+5fU7UwqRUtEvE0yaI0PsTqd0W8Pm5p/z
	 yMQ1OmQDSSu9C5L1cxm/rZ0WbzFdurEbRL3fynrZiEVFcqsyps8jWeIdpBhEeuUG88lWK
	 wpC2u5fc8PFPaId6KhK2xkRE7T7FFBSqkl3hVUUTQ2Bkr6ZFcdeoJJq3ZRDu+VphzmWOO
	 qeRpnZ8pjwtHHSCMsOTvOQTiSYJATCLv+WW39QFtrVhDJ/4SsN9EJrJKkLN1FViqewLiA
	 sKOGRapcRTJ+nNjZMVyy8znXZqSveX/Blb2t6kdKuyRAYs3vAI+frRApP7rtm7/4ErQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t9k1nXqG;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4AA1606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 12:28:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4AA1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t9k1nXqG
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6bc48670261so3094160a12.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 04:28:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796387307; x=1796992107; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3z77cflC75tH3V0GGBjQ3GBzAqM5ObkLfSeM5fyzF7E=;
        b=t9k1nXqGo/D9qoWIeHDagdZtBwGKZVvZlIn+nVAxP6D0k3D3TmVgLpPPsyfdOSKqR+
         eYcofkWNCPYb0FfJ53ptRca2YIpQRdGCRFwdilPEJDIKIZKSsWyx0Sdg7eWMpnYgAzz8
         liFATSn6FAldxcmovm7ndq0rl1oTA+3IVwq5sarBLkdlVrkO4C0F+nZfl2mtxPJf6AU4
         jzI5++PyONviqPtbP3aOwYf5WBjVXHrLBPY4djk80da3gM2unLeDIgsjClHnlQ0uKoYI
         HjZyLt0qbCnmT7/fJ2KxENDglN7RCGYsh5+dLaIg2+tYJQOetHwq6KQvW1kPgBxijQ7V
         qfxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796387307; x=1796992107;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=3z77cflC75tH3V0GGBjQ3GBzAqM5ObkLfSeM5fyzF7E=;
        b=xcB5zwBxm/a99Pz3skEl/dSNqv/NtRwnFiPZhUzvsHBhZXt9DgjHXvy0xty9RD6wRT
         TR6rxuDdyDy6lJ6ZK73UkBv/2dz/3Ls8Qj18yeBl5IqH1zIMprEBOAFYmLXsNCAkifM5
         5HnTZOn+LAV0fioQcHOCPS77tmdVPvXD/wNeE1Rc4i+T7iOxCkWwsxo6BR1aqJMbDlN2
         DkDUqBaXAKV1b62yWZSMCf1RleCrh0ziGuFBu6H0tucwmibIipHTFKLjdQdLFGJfsU1d
         9MWKGu2/3pyltBJQl6drlQUbTzfs4CZG9hHcofPoWR4ZzCBJt3NAyk4dBp1X4LFw0o+1
         2TvA==
X-Gm-Message-State: APuU4Z8hMIMkAWt8UWJ61RO0gKrtzlhHF1UGaT+bKiZHQwCd4156CqUD
	Wg64C6fxNPUFnYGqLLFk2NjYOnTz5plgKQMJ5ZY55y/BUTrnuTHNA1gvvB4ntKIw
X-Gm-Gg: AZFdTZdnIJ/YaVB4KD2pgK4z1eynyFrVrBiy1IIThI+4I+RTuf3H5nj2zO8D6UEqZWe
	OomRPiZSkUxT1WQiOjfvqw84GyBYH/87SVC24mffkF3lkFD85BQmagX+6kPotuKdRzP2nyrj5Ge
	4PxhJyW5l2LtnlZObpY1uKWa8qAe01JUr0ZlhgJiVN3l3AjVB7sNjOgsE9eDJOERnFfo9nKtZFJ
	RPiNW/+xjfEzTXo/R+cEt68ZcPaDjyAOyI8jMstFSmivkOxL4EciBtw1gyyxcBJ8klp2fe116dx
	WSD2RwCdP6ipcp/3jTKRhbcqxCrHdenSfKPG+kYbmEnV3SD30ruMzhvhb1qQqR4bFdtwrh6NFox
	m5y8Bo/AiiPU/B25LrCDdwXW1N+OhIt+aDvOEyCxiDJM7zaNkJu02b8+H/7upIONZQWPgS7/lxR
	p9bcNU2311+0QA2wM2fTZRAg9l4pyncfWYnQR2BfqW4fPMyC7Kl1Bow8Vzv2Yt7heM1ckfN0vcM
	Cu/HVLKUNNw+2H3jzIBFQxtY201iDb0zKFlkgByiP6syyLos0yyzabnr8AS0uBqQ1WWXbzV6aV4
	OKRtTm2Z74y8k0MocuZRph1LV0WdgQ7omC4bjf+6+dU=
X-Received: by 2002:a17:907:553:b0:c52:75aa:9bc0 with SMTP id a640c23a62f3a-c5275aa9d43mr7648566b.11.1796387307125;
        Fri, 04 Dec 2026 04:28:27 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b42be89sm110905666b.59.2026.12.04.04.28.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 04:28:26 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Fri, 04 Dec 2026 14:28:25 +0200
Subject: [PATCH] arm64: dts: qcom: sm7125-samsung: add thermistors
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
Message-Id: <20261204-sm7125-samsung-thermistors-v1-1-df7032c1aed2@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSwqDMBAA0KvIrDuQxE/FqxQX0U51CokyE0UQ7
 960Xb7NO0FJmBS64gShnZWXmGFvBYyzjxMhP7PBGddYZyrUcLeuRvVBtzhhmkkCa1pEsayrlpq
 hLcl4yMEq9OLjlz/6v3Ub3jSm7wjX9QGAawhVfgAAAA==
X-Change-ID: 20261204-sm7125-samsung-thermistors-3548e6b83e0a
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 Erikas Bitovtas <erikas99876@gmail.com>
X-Mailer: b4 0.15.2

Add board thermistors from pm6150 and their respective thermal zones to
Samsung Galaxy A52 and A72.

Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
Add PM6150 ADC thermistors used in Samsung Galaxy A52 and A72. The
conn_therm and chg_skin_therm labeled thermistors are used by the fuel
gauge to determine the temperature of the battery.
---
 .../arm64/boot/dts/qcom/sm7125-samsung-common.dtsi | 124 +++++++++++++++++++++
 1 file changed, 124 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi b/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
index 59ef4921f31e..be8ab2fd8602 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
@@ -149,6 +149,64 @@ rmtfs_mem: memory {
 		};
 	};
 
+	thermal-zones {
+		xo-thermal {
+			polling-delay-passive = <0>;
+
+			thermal-sensors = <&pm6150_adc_tm 0>;
+
+			trips {
+				trip-point0 {
+					temperature = <125000>;
+					hysteresis = <1000>;
+					type = "passive";
+				};
+			};
+		};
+
+		chg-skin-thermal {
+			polling-delay-passive = <0>;
+
+			thermal-sensors = <&pm6150_adc_tm 1>;
+
+			trips {
+				trip-point0 {
+					temperature = <125000>;
+					hysteresis = <1000>;
+					type = "passive";
+				};
+			};
+		};
+
+		conn-thermal {
+			polling-delay-passive = <0>;
+
+			thermal-sensors = <&pm6150_adc_tm 2>;
+
+			trips {
+				trip-point0 {
+					temperature = <125000>;
+					hysteresis = <1000>;
+					type = "passive";
+				};
+			};
+		};
+
+		sdm-skin-thermal {
+			polling-delay-passive = <0>;
+
+			thermal-sensors = <&pm6150_adc_tm 3>;
+
+			trips {
+				trip-point0 {
+					temperature = <125000>;
+					hysteresis = <1000>;
+					type = "passive";
+				};
+			};
+		};
+	};
+
 	vibrator {
 		compatible = "gpio-vibrator";
 		enable-gpios = <&tlmm 57 GPIO_ACTIVE_HIGH>;
@@ -379,6 +437,72 @@ &dispcc {
 	status = "disabled";
 };
 
+&pm6150_adc {
+	channel@4c {
+		reg = <ADC5_XO_THERM_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,pre-scaling = <1 1>;
+		label = "xo_therm";
+	};
+
+	channel@4d {
+		reg = <ADC5_AMUX_THM1_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,pre-scaling = <1 1>;
+		label = "chg_skin_therm";
+	};
+
+	channel@4f {
+		reg = <ADC5_AMUX_THM3_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,pre-scaling = <1 1>;
+		label = "conn_therm";
+	};
+
+	channel@53 {
+		reg = <ADC5_GPIO2_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,pre-scaling = <1 1>;
+		label = "sdm_skin_therm";
+	};
+};
+
+&pm6150_adc_tm {
+	status = "okay";
+
+	xo-therm@0 {
+		reg = <0>;
+		io-channels = <&pm6150_adc ADC5_XO_THERM_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time-us = <200>;
+	};
+
+	chg-skin-therm@1 {
+		reg = <1>;
+		io-channels = <&pm6150_adc ADC5_AMUX_THM1_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time-us = <200>;
+	};
+
+	conn-therm@2 {
+		reg = <2>;
+		io-channels = <&pm6150_adc ADC5_AMUX_THM3_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time-us = <200>;
+	};
+
+	sdm-skin-therm@3 {
+		reg = <3>;
+		io-channels = <&pm6150_adc ADC5_GPIO2_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time-us = <200>;
+	};
+};
+
 &pm6150l_gpios {
 	key_vol_up_default: key-vol-up-default-state {
 		pins = "gpio8";

---
base-commit: 0b5bb03d26a268f2606e3f574b277a1105136328
change-id: 20261204-sm7125-samsung-thermistors-3548e6b83e0a

Best regards,
--  
Erikas Bitovtas <erikas99876@gmail.com>

