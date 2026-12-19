Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797719578;
	b=mkZctzRCsFiI3cj8rgSoZ5QieqY4e40KzTWJFx2e/PDi88N2b0LSgpgqQjtN+VEDWdDa
	 jVxx7jCtSNXb4dp37BQfnD1iu1iMVuXiW4wzs8NAG6Yi+RGP3XPuG7qe2ozyylhOvNjMD
	 /KpzVc16sTXth8Jvh7awaOvB7bxnH3XJCX5BwzAwNsSUDdhpVwGSGPjO/CXCtb2ilWBfi
	 WXbRydy9AhmrGHnJfP9q7C2ZplL47nVLYWYmwLVczFgsoZJIP2cJAiONSrYrhAEZ4VPZP
	 z4Y218s4INe1hQKz6DfJcgWrGaBOOsOEuANxtHgjTZdIf/ms4RXAl5zRcfOb3iJD+3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797719578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SwNa2r19JR62hafhBeSX3By72CYtTRHM1giP7XPVw+g=;
	b=D8NALfAAJP9YyHeaf9V05fh42aSl81lJZxn1HHfJeuXdr5hiq7WYsND36bqTwc/y4PI+
	 TxKATgQ5lErGQY0AdSCwxeagM0ws0jy5pIoPH3ZiyEf+N14KvaJ1FjI/JJOWrKa858/K4
	 HgibB3i2SrmY6AprU8XViN1W4X+ogT5DQz4NssdOqI2Gz/Bfsc+YR7/jTN4RkWIRQiYz4
	 1GtDRakPVCJSaxJJfwE8uahp4GfLkfS/apPOIcB2XUtw6J2PIXeDqO1OpmOsbwjmMJIyO
	 vXJEWa1aDzZpNGv0bCEU2ebqLtx5GCS2Mg1xOfyrsa4gS9cU9pPr4Ufr7Uo1/bB3fng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZGHj1NDq;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EDF8606A332
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 22:32:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EDF8606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZGHj1NDq
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386ab9ab619so5469426eec.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 14:32:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797719577; x=1798324377; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SwNa2r19JR62hafhBeSX3By72CYtTRHM1giP7XPVw+g=;
        b=ZGHj1NDqdAlcOeQIMD0o502n4noYjXIaqKkLoi3bw7roCdGe5QZV4ZbIEer01ZzExN
         ETCjFHzYYBzPi8TH4EJx9KNDNwPDNEtJLAxXXTxJQE99c58zYgukVGUCpOul6pIcO9pl
         GJyesakVozJr/T2iMnK4ReU61wBC2UVo1ULPhCQoAjb8PUkuEBlhTI8H/jLQ3h/EJKC8
         TGFCsjh7zUaGZv3srm1VBcrssvyVtiie9wG3DcmD/D5626S4qInngoswRiI77RDaGfUj
         KEfQLZBfohHAjUbwCmqHkX/PQD4/TvSXTYG9TTP7+fi4mlLO1xO/2YOLRHnjI3vnSYLg
         lxvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797719577; x=1798324377;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SwNa2r19JR62hafhBeSX3By72CYtTRHM1giP7XPVw+g=;
        b=jL7v5Q7DAK50/qMvZP8rUiNIACtPJ5QU23K4tiOzue/ef4NVkhpSJ8CpxsM7xMWy5X
         T8mE0EyLglDt1TKAGJzWzRq9tmYOBt9k6J1+ZlzqVPZeA+HVQjCZShvOEp83K3IJfZSq
         MEaYzea/bMMrpoQlyJPGYXROxf12vvwrlVu+LZD2u2Mu7VRHIM40kIXbuJjzHYevczve
         NrHsoLgosDeSKEsgPImm7WTuzWBrONG9LMIjhzfmvxhMp5BgsLHZ1Oat47XPeh2/anJP
         cyLdxlX5AR3hM0BXv8Vhx/dBIGL7gM2kjepBu4p98nfxFwcaoJgP2IEXXoPUSLDGxMA8
         i3FA==
X-Forwarded-Encrypted: i=1; AL+hErEYvG6C9xkYOvLSdsTX3Jehn4hqTj1+TFKUtaU8neE8huHjRcB6LHVsiNEaOUhs2sGzcM5cE3rEcObqEQD/@vger.kernel.org
X-Gm-Message-State: AB4q+uH4IE+mCPXCtBFwI4hra6dOWRu0kHtJozjAo+bELpxuxZDnTlk6
	IiXHG8JpSVQDr4JVio0crtab4ifvkHAElMte527/WD/WS643bKcxS5xl
X-Gm-Gg: AZFdTZe4jkBfwnjilk9k0rhTphmCQMvAQjJOJqe68GIO/RrC5+wia8h+GvdmAW2GBxQ
	7/kO8Lef8GNOR3JVmBn1hrUaOqZCvuRrvOgfRmLQw7Rg9JDvF34Ktg37nUFtezGta0cJhbJFQE3
	PNpIa5Sof3JLQ6pOd5beNTHUQrpPD5EwjG6/2RBPv4fWmoX08kvNkf3JEht56udAzjMqV181t9u
	Dq+S93NzRYfnvOf1G91cueoyoLh1I1VMEjyl5CyU+e9nkakPRvlETPG+yUQUnUkzlMUHeOblm/W
	/ZGIh5GDXh0PCtFdT6piyitTWlicuMRirUJWKlsTJhY1xSxSAemyBbZqjzk5aBRFCvEm8VZcOBs
	xhlc6bTTo7BYyEmn091ij/7o1rUooylGcg/e2zuWjoI3hibx3QCWLVKCHDCsKbjdM+JTWFfkSYn
	JwOS0m1AKVuPYNdGYgFemid7LyaD3jp24W12jQcfNA0PXiUKzXf7rW+wEbk0xvFHzPo6bWebO4E
	Wu1orO7Jx30afXXH9MuIuAqqVyrc50YfeiVJ8zM7tdMba6l0fZdWPtvztzwfD9cUm+6Q92qbhSD
	Gfb9wjNM1z6+/R6YMYkONzftjfzd0SSfClqxoiRBojIaiHbrZno=
X-Received: by 2002:a05:7023:e4e:20b0:1a4:4194:fc04 with SMTP id a92af1059eb24-1c1c3fb7567mr2408183c88.28.1797719577458;
        Sat, 19 Dec 2026 14:32:57 -0800 (PST)
Received: from liu-logos ([2400:2200:9e1:4098:a78:170c:5621:873])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm9613844c88.1.2026.12.19.14.32.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:32:57 -0800 (PST)
From: takanashi-tetsuya <isenasakujp@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: takanashi-tetsuya <isenasakujp@gmail.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] arm64: dts: qcom: sm8550-sony-xperia-yodo-pdx234: Enable UFS
Date: Sun, 20 Dec 2026 07:32:33 +0900
Message-ID: <20261219223238.1640076-2-isenasakujp@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261219223238.1640076-1-isenasakujp@gmail.com>
References: <20261219223238.1640076-1-isenasakujp@gmail.com>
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

Enable the UFS host and PHY so that Linux can access the internal
storage of the Xperia 1 V. Connect the active-low reset to GPIO 210
and describe the supplies, including L3G for the reference clock as
on the SM8550 QRD.

The Sony device tree on the XQ-DQ72 limits both RX and TX to HS-G4.
Use the common gear limit to match that configuration.

OpenAI Codex helped port the DTS changes and draft this message.

Signed-off-by: takanashi-tetsuya <isenasakujp@gmail.com>
---
 .../qcom/sm8550-sony-xperia-yodo-pdx234.dts   | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts b/arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts
index a23ebd3cd..78e7cc390 100644
--- a/arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts
+++ b/arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts
@@ -751,6 +751,25 @@ &uart7 {
 	status = "okay";
 };
 
+&ufs_mem_hc {
+	reset-gpios = <&tlmm 210 GPIO_ACTIVE_LOW>;
+	limit-hs-gear = <4>;
+	vcc-supply = <&pm8550_l17>;
+	vcc-max-microamp = <1300000>;
+	vccq-supply = <&pm8550vs_3_l1>;
+	vccq-max-microamp = <1200000>;
+	vdd-hba-supply = <&pm8550vs_3_l3>;
+
+	status = "okay";
+};
+
+&ufs_mem_phy {
+	vdda-phy-supply = <&pm8550vs_1_l1>;
+	vdda-pll-supply = <&pm8550vs_2_l3>;
+
+	status = "okay";
+};
+
 &usb_1 {
 	status = "okay";
 };
