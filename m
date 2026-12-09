Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854067;
	b=Nt5NkDAh8RjCFtJ0Ols3vj7gUaVMxCCrnKLSGhHdeUcGYD3peajqjgtX/piERlT6ycec
	 5AdkaiqoQPy/ynAHzYU0GXp6GhK8y8Fe+E/pATywFcevUi08As9ak9PA9QWKjviGonyaT
	 qDU7UizUuFg233NUixSWmkmSJnxUlyaGCr3vnpYb3yK19+IR7IeL6xdg/6eGSMgbsdcUi
	 frohKT7KluuGQJyEILH9HStqYk8nn59n7M3B4iLA010Dm4yzAXNWqNB5wOoA2mvJp+XLG
	 XvPjNi5jHhDqftdIwnrcvCELif44XwAdloS2ZT+bm6+pYSk66845F3IJcmVCu8Nsxzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=mmpHNlVdfAb7TAHvYwOXl1g+nVaVcswOUmgCcHT6onE=;
	b=EM9/z/UZAsJLtLbOTx9IJGI4uva6jgD4YEu1GnfkkHOxes5LqlBYYS1Ff2iqiUQ6UMcH
	 4KBU9GEin9t9Ci0sAcrKvGzhdaFErjjW1L6mR1J1deXvjbHHz/Ya0pXRM1hV919J5kNfH
	 HejtZG0stUOgM23M26i2gug8ndy3XexRFPUnjW+dYHwjIBUndgapClP8RSlOYYRw+tJTR
	 Yt8PsAsDUULbexRxGZsrRoLkhVU5NudWYHFYsc6P0KQdhuZBTPnX1cD9RAcdS95/uP3L4
	 8glEgoslKDY2GcWnNuHkWXaiIDDMZFFa9EUc8egPmEkrSbBTH+0ka9FybU7kWcW3XQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LD7YM+Xh;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AFA2606A338
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 22:07:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AFA2606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LD7YM+Xh
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5552751333so225986266b.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 14:07:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796854065; x=1797458865; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mmpHNlVdfAb7TAHvYwOXl1g+nVaVcswOUmgCcHT6onE=;
        b=LD7YM+XhMASA3HiTp64rLtsqbeGBmMczYieXzJkbyxao1q6jqagrypqitjgkQHm5p0
         NpQ8K7qeC4Uoneg48TBc4kpp4z2FvhovoYn4omg0nVSJ9XKDQwqLqeMnAFcCxB0TtvKx
         c2LO/saGGrVX+6dV6wHnDS75jfQJ6fqtjg0C+oUrhhfO10fMvvXD/jrO8BTWYArl+BYc
         foXL8zrWdB+myjcDxxDABRoSEqQ2ErmHqi3lDXgPmZJS5eFDB1jSQfLLg/gq2HX+X16c
         LVjTq3StobzxiXMbmMa4SM4q7zL9u58WcUEQY5TWxyRJtkO4cM9cn57w9cAPaI3rM93e
         IULA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796854065; x=1797458865;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mmpHNlVdfAb7TAHvYwOXl1g+nVaVcswOUmgCcHT6onE=;
        b=n0OyxfuyrA9ba5LixzV83zR4DDUIsrtKfh3OTiEFfL2A4RYKp55EZHIqtX82GsIgIZ
         uM/Hisp6ExhHa/IdF9LvYkGqw18nPyQGGXg1vr72qnPZK1nyU2OKE+5sIr8PbYAL0B2E
         Tk/t7kztbvznuUELeH71v/BZjKMkvpunH09TO2+JuLYz/tIclF0A22jX7lu8RyDLdd/I
         Uky3c1pIPacycfOErFtW+z63zwJzWu0wnRxrmR+zj0ZA8g1GJ209RrYJ2e1qMhtYDtVU
         fhZrlYqI2CKiCiOe/uOK14/PJ6xmHDYdmALdTgFGaENyO9cHsEvgvY1LCAKAAvtZMxnb
         o9gQ==
X-Gm-Message-State: AB4q+uHhy/RlzMVNbrdD53SmJN+vWlsXm9g7puyuOAadSDFNf5+/IW/R
	/vmfc5GA6K0LqiKd3jmXengBRyJXPrQB6fltJvF4U14TwEtAB4KIYpdr
X-Gm-Gg: AZFdTZf3yieQEUQyknjCjXfURHnZStYiWq2h9jJSvn/gP24fD5qUQC+9hg1ZI7Gmj4X
	NZNige1RgqujbHfEJDBvzQ4036OT452qLH92y03rC4QQsPWBHHpVgZDzceshN4JlQVmtRjpCFx2
	yHJj5LgqktICr7ejm7D9eStHns+vp9egnW1i0uWBDzgPkfaVbipslG21jHKAFx+tt3fn0a0rdos
	0+rEq+2WqAX+l4UsFTrMIi8mFPN9Agqa9ROo74A+lts1/eido5mh/uHARDqCrJw8RLDTfMXS01c
	vWztlajJ2VSoSM17K1qZ9j34IigzJ/vXgU61yvtvbb+b9OU1miRzPar9U1P3Q0gbhjfEJWbRyGj
	ATp+qOtHXfyxc0bvJA2lktTOIrnPC/jdm6Am/Fi8JUzUOiDYUQBiPzbxB9/er04Zgwp5mR7kOXe
	bJvejuyQBdiUUtuGo+AUDXeWicZukC48HvKsANq0aL7H/egame2qgsvtlACbItFiePynEUXG+iS
	UcEGWL02CJz6u4fSW65Ug33r16TPl5xkUHDLEqRyofAk2BQk8tANFPfxTkLXG5R3l/GfL4vCx9y
	vQBjW95bz4DOEGCEw1Yn+Ajmk+EZ8+uvx0FvxifRXp0E
X-Received: by 2002:a17:907:6091:b0:c55:8a36:5c38 with SMTP id a640c23a62f3a-c559644b54bmr373966266b.11.1796854064734;
        Wed, 09 Dec 2026 14:07:44 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7c13sm116321966b.20.2026.12.09.14.07.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:07:44 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Thu, 10 Dec 2026 00:07:36 +0200
Subject: [PATCH v3 1/7] arm64: dts: qcom: sc7180: set GSI loader explicitly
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
Message-Id: <20261210-sm7125-samsung-remoteprocs-v3-1-1362e367ffa3@gmail.com>
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 Erikas Bitovtas <erikas99876@gmail.com>, linux-remoteproc@vger.kernel.org
X-Mailer: b4 0.15.2

Set GSI loading method explicitly in SC7180 as per the modern binding
and set the memory region for IPA. Unset the memory region in SKUs where
IPA is not used.

Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 arch/arm64/boot/dts/qcom/sc7180-acer-aspire1.dts   | 4 ++++
 arch/arm64/boot/dts/qcom/sc7180-ecs-liva-qc710.dts | 4 ++++
 arch/arm64/boot/dts/qcom/sc7180-trogdor.dtsi       | 4 ++++
 arch/arm64/boot/dts/qcom/sc7180.dtsi               | 3 +++
 4 files changed, 15 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc7180-acer-aspire1.dts b/arch/arm64/boot/dts/qcom/sc7180-acer-aspire1.dts
index fccd0931a969..304117068a55 100644
--- a/arch/arm64/boot/dts/qcom/sc7180-acer-aspire1.dts
+++ b/arch/arm64/boot/dts/qcom/sc7180-acer-aspire1.dts
@@ -431,6 +431,10 @@ &gpu_zap_shader {
 	firmware-name = "qcom/sc7180/acer/aspire1/qcdxkmsuc7180.mbn";
 };
 
+&ipa {
+	/delete-property/ memory-region;
+};
+
 &mdss {
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/sc7180-ecs-liva-qc710.dts b/arch/arm64/boot/dts/qcom/sc7180-ecs-liva-qc710.dts
index 58b93c49ccf1..d58ba3f02d43 100644
--- a/arch/arm64/boot/dts/qcom/sc7180-ecs-liva-qc710.dts
+++ b/arch/arm64/boot/dts/qcom/sc7180-ecs-liva-qc710.dts
@@ -275,6 +275,10 @@ &gpu_zap_shader {
 	firmware-name = "qcom/sc7180/ecs/liva-qc710/qcdxkmsuc7180.mbn";
 };
 
+&ipa {
+	/delete-property/ memory-region;
+};
+
 &mdss {
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/sc7180-trogdor.dtsi b/arch/arm64/boot/dts/qcom/sc7180-trogdor.dtsi
index 560a650b0966..1896b4ef1c57 100644
--- a/arch/arm64/boot/dts/qcom/sc7180-trogdor.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc7180-trogdor.dtsi
@@ -421,6 +421,10 @@ codec {
 	};
 };
 
+&ipa {
+	/delete-property/ memory-region;
+};
+
 &qfprom {
 	vcc-supply = <&pp1800_l11a>;
 };
diff --git a/arch/arm64/boot/dts/qcom/sc7180.dtsi b/arch/arm64/boot/dts/qcom/sc7180.dtsi
index 29e345a6a13f..edb5575976c6 100644
--- a/arch/arm64/boot/dts/qcom/sc7180.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc7180.dtsi
@@ -1659,6 +1659,9 @@ ipa: ipa@1e40000 {
 			qcom,smem-state-names = "ipa-clock-enabled-valid",
 						"ipa-clock-enabled";
 
+			memory-region = <&ipa_fw_mem>;
+			qcom,gsi-loader = "self";
+
 			sram = <&ipa_modem_tables>;
 
 			status = "disabled";

-- 
2.56.1

