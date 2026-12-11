Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007704;
	b=MrzbNWW/47aC744zSifKmq0IIHYfvXTEYHo5/CnzL5ofOK10ibIiWBI39jv9xuIFs7/x
	 HHPFPFRiLoSuJMzfRR2E2cVOvtIZpCCQoNQ04UoHj2auWTLJMOJ8Pn45yVwRoNDYo74Ro
	 hq8BGNGfhHwf9qlxRgcKw5p8jyEIWNW6+opzKy8QqTSQOpOH9BiCSB9giHNvlYuhgjTxw
	 FFEuZCaYhsJkh+sb6TZe2ntWQwU155PYbasMf4U4LAMZj2jWAgvYjjvQChS6xZeOqSfOg
	 TKypUoOvoJrnBCP65i9J8louSozFXtoIuXGRFwf6j0PjHbSy6mw+R3f9S4KhxVprS0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=dzvvwogwIyDzJU2ZkkS6pMwGxQuK6WUNoc2J3tEfDF4=;
	b=bxEvl86SoxBMSf8T4ecxW6J9uUSve0zoTikfSM357ffXsZkRjXAMMnUY5YzVM7GGxpmb
	 /JqULQnOkyDMpU7HYGNz9MvmrkxrAnE5J2pHtPtplSqR9B63iDC0onmcZeALK6D/wIWlN
	 ti3jz9HSQHHRZmlVhgvAjvwY2KPMO7KVsPa4k9J56RRofCZCMeSovpwoG3h0B1aPJmOS2
	 /AzA/uVihpqjwQk4pXFs/XHbBoRx2fospTaCe+esIiTbbYZ0luUUZm2xPLp3FBS5j0Xl8
	 devKs30Ee0O9y1LXJcl6DgdW91N77sFppx/fGIJJmF1ydGWRsY4vpIFFU53jchSJpOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BrMooqCb;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B05FB606A338
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 16:48:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B05FB606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BrMooqCb
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b887ca9f5cso1317699a12.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 08:48:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007702; x=1797612502; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dzvvwogwIyDzJU2ZkkS6pMwGxQuK6WUNoc2J3tEfDF4=;
        b=BrMooqCbR7hB1k6fH/m0vX2vxG1Pkt30NUzxUNgpmZJHoz5zISoSfkRFI5xW2J7Sre
         9phBEEsQ6eYGUoUrZ90OFVl9DUDzMpsN33p7109Ak0Usmjr5YbsEL386HT2SKOnFILrf
         XjT+VCxEXK1QMLIW+87zxfP8+T+OXa14tOtV1vTG3kvTIVSxeSX8gH0RwWzeYAZk8CO3
         nSnvuqIq5E2EnrkJt/Spe5AmIkJlgNa9UxRn3scJTRJk0A8Twsm4L08596ilOcJz+PWj
         ZWQj+UcPla5kL3oiHH9DznhuUc1r0Py0KcDpaWpaAf6awu9AEchKU5Hptk4/kvcTcwkT
         CAxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007702; x=1797612502;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dzvvwogwIyDzJU2ZkkS6pMwGxQuK6WUNoc2J3tEfDF4=;
        b=WgbLALpII1BNgy4Bfl13P8weNc6c9dpSVFhhDltZTh6pL52qlk9ubsCIWqeOgY30LO
         zH0RNqf2bc4NrXAYhXl0TmsAZ8mWdcLSFB/rTTXV2owaimDT/L9ttWXjZQ09/+cWotRU
         zd3AoXmys9v6CgY+pVn4LHWQn1Wxd6WGIMzZMFqYXa2ZCkn7NOmh7m3xYmPcixoujSeO
         LyISh1fv6Nqjl3Ij6NMMpqsBBauQ2pEmknwGkaEw9xtSY8kpyP9XbmSvIcGq93Z6z6lk
         IG3+dMlnnxcqIkdGjf2A/6sLA//n+r/rSX8xG3gBkLVDW5OIutooQ83xy9pR9xOsFUH6
         KmBg==
X-Gm-Message-State: AB4q+uGZBVz8W3u8IZIf5pR/YI+SBQN3zmKATo89XqwL2w8N+4qSxvOD
	WexPrSjrxXX0DfvpS1/VQXwcXdfwVR7gui5hmer5LYbAypGYtLSLsC84
X-Gm-Gg: AZFdTZdzmBxgpOvzlqz0rVBES7X8hVaFqDmFlZyngpquH/Mae8VfujfWTdxIQmo+rvA
	q56NZrQ+vkSAyTaH22rDDcnb+PYjHzGSXv8Kn+9AoKtSTebej43I9h0LQ4yvsCwz1g9RUKyfpd7
	6nGrR/CTjddS9AxDeR7hq8UfMrI0nwW2YhCiw/cWb5hc5Vmt8b1k48CLb0IzIuc5pYclV1FSErn
	zw3DFF0ddsNgDUVo83sbevlfm2XyzJXitbcKdRWU0qmdapS8U+NuEKaTcyXNBQSxVF8BVnOBt1/
	nZcqNUXKdAJ4p0q7ygrjhUhrnJ2Wu2jSwevVXhe1V+1pdYgnlwHZ3lQtEOF9hoyJi2v0eI6uH+u
	mSqFi1nespglsioYa9fz4IQ+zvpwtQgsTLRjeNtqHqur6MKcEMT54BtOy3cqVsylvBmNqb891kW
	TqFt8J7qQifcPrM+xdIn1HI4dY4e01uDOA8m7VOoXoj4BHsF5/Xw19qE/89ZeWErhsOMho/3Pry
	MfjNKVbQIux0o7gI2VFaEfIjLlr01tkBHVbotULz7eMV7GSH/UssZSY9JZ6kMtiJBZZg6xEm62p
	zLNn1AZbSHCHjwEj7xGjxa5R704GFqBLqFCt+CL2z6bm
X-Received: by 2002:a05:6402:c511:10b0:6ba:92c4:2314 with SMTP id 4fb4d7f45d1cf-6c16b071b80mr1601615a12.11.1797007702141;
        Fri, 11 Dec 2026 08:48:22 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5568sm864335a12.1.2026.12.11.08.48.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:48:21 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Fri, 11 Dec 2026 18:48:04 +0200
Subject: [PATCH v4 7/7] arm64: dts: qcom: sm7125-samsung: enable
 remoteprocs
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
Message-Id: <20261211-sm7125-samsung-remoteprocs-v4-7-6373edc3cf60@gmail.com>
References: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
In-Reply-To: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Stephen Boyd <swboyd@chromium.org>, 
 Nikita Travkin <nikita@trvn.ru>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 stable@vger.kernel.org, Erikas Bitovtas <erikas99876@gmail.com>, 
 linux-remoteproc@vger.kernel.org
X-Mailer: b4 0.15.2

Enable ADSP, CDSP, IPA, MPSS remoteproc and Venus video codec nodes
for Samsung Galaxy A52 and A72, and list firmwares needed for them.

Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts   | 28 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts   | 28 ++++++++++++++++++++++
 .../arm64/boot/dts/qcom/sm7125-samsung-common.dtsi |  8 +++++++
 3 files changed, 64 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts b/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
index ecba5be8164e..5348c328b70c 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
@@ -15,6 +15,34 @@ / {
 	qcom,board-id = <0x22 0x6>;
 };
 
+&ipa {
+	firmware-name = "qcom/sm7125/samsung/a52q/ipa_fws.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_adsp {
+	firmware-name = "qcom/sm7125/samsung/a52q/adsp.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_cdsp {
+	firmware-name = "qcom/sm7125/samsung/a52q/cdsp.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_mpss {
+	firmware-name = "qcom/sm7125/samsung/a52q/modem.mbn";
+
+	status = "okay";
+};
+
 &rmtfs_mem {
 	reg = <0x0 0xf4f00000 0x0 0x202000>;
 };
+
+&venus {
+	firmware-name = "qcom/sm7125/samsung/a52q/venus.mbn";
+};
diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts b/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts
index f18d03de1585..65aad0f4de4c 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts
@@ -15,6 +15,34 @@ / {
 	qcom,board-id = <0x22 0x5>;
 };
 
+&ipa {
+	firmware-name = "qcom/sm7125/samsung/a72q/ipa_fws.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_adsp {
+	firmware-name = "qcom/sm7125/samsung/a72q/adsp.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_cdsp {
+	firmware-name = "qcom/sm7125/samsung/a72q/cdsp.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_mpss {
+	firmware-name = "qcom/sm7125/samsung/a72q/modem.mbn";
+
+	status = "okay";
+};
+
 &rmtfs_mem {
 	reg = <0x0 0xf3700000 0x0 0x202000>;
 };
+
+&venus {
+	firmware-name = "qcom/sm7125/samsung/a72q/venus.mbn";
+};
diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi b/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
index 8ad5d3947f59..0ac9e2b33c80 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
@@ -585,6 +585,14 @@ &qfprom {
 	vcc-supply = <&vreg_l11a_1p8>;
 };
 
+&remoteproc_adsp {
+	memory-region = <&adsp_mem>;
+};
+
+&remoteproc_cdsp {
+	memory-region = <&cdsp_mem>;
+};
+
 &sdhc_2 {
 	vmmc-supply = <&vreg_l9c_2p95>;
 	vqmmc-supply = <&vreg_l6c_3p0>;

-- 
2.56.1

