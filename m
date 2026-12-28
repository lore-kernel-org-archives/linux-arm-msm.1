Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462547;
	b=yDWiWwcwNNPrPklIZFifdkc3oQkLCLf++hdPhFQbvcWcWC3eNfBUaP8oP0PcsBW2E6ns
	 m2W0P1iyOOSzVVEd41BCvXVg+Xla5IU5XwdTBuUWl+26CkezRSKVMRazwDdXdzBHWWKP+
	 nzCy5A6WW9aZihVQzrQiIXWubhzRDKrWWZoCzFBP0nP8dAQBALJ1y9sFCq2GomLtj41YW
	 7YuhefsMw46LyMKTmo8I0u2fLLV+DUzH58nwONXCiyoGCmJhLMTJa3P/hyobLliA9ZqL1
	 Y/C0DnFxn2l1OTNfqAju87DbNKlYpqkAiU9UxGl1QwZYOB9TKGHdQLLEfLc3SjKT5Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7zdku/Q025LVfOxNiQ+HS9IlUaRLPetaKNzEIRQxc/s=;
	b=ZUz1bE08pygp8lLAvVGluN/kSpNX5jWxoRR9/yMie95w6LzMPP3mWV08p1ILDCxttByS
	 aVxCKWLzlnD1jl39ujuCoDLosmZiLlF2x/YW+j8lbx7psIYFe95MU9rT5NVKRcOP7+ltp
	 Hf1UX2eoJnjAMP4YKJPJC1Wxqsc9rsNq3sz5nhInbH0XTB3nbbF8GveVXOAPo6QHw8sIG
	 na3zDZWOpNEWOZLr/1MU8eUv0y+eWHMjcSxnyZopups5/M4J0vUuBH9mpLQeg+VlXrSEW
	 BqWk4roBySryrUFu+8HFQuQ+NWpkWX/6M0HGq0a7Y5lCijwI0d+fus/a8GPhqN/MwMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bzonPYhh;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F8D360A3808
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 12:55:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F8D360A3808
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bzonPYhh
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so47756025e9.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 04:55:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798462545; x=1799067345; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7zdku/Q025LVfOxNiQ+HS9IlUaRLPetaKNzEIRQxc/s=;
        b=bzonPYhhx/VUMfDE1r1kzeoFoiRq590RBGZzfC/1BwO2s53aUQl8SV3Noc1oaepgUw
         c457LYgBuNSe/pE2Z2s0EtgvruhWzm6u7G5+ph3y4B1LfpE5q29o4ek9hJw9vjJodCOS
         FteEgYgtyR5V+bDTIHWTpUo+S/4F01S25NqaB9nsDv5uC73mLAh3v4zbAJOgqkFwQMMV
         SI9AGbXWGTlfp6KG2mfB1/0la2DDovrqt5hGDlvqPvapvRSafum234kqi+lpm5zV2d2u
         2wBzFUwnmoyCupSlJi8B7dJfDEcwYByzeUazfuO+TmCVNUfH5fAKYuMgNwx7Bc0AciDH
         CM/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798462545; x=1799067345;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7zdku/Q025LVfOxNiQ+HS9IlUaRLPetaKNzEIRQxc/s=;
        b=l4Pznk8X5xaOoaIvunE5K6APFN/ECkEOI6JxIJlgf1U4eilxC69FXnvI6rQ34fNG4L
         /VRMJ/yVRKjA0tFcC9o0wFTk63rrWb76alObjJB3dlAgN63496gPpZYPqG4OMaSNFOmg
         EP/ihjkKWYbFpXsG1SFEjsRsmj/jxhn1TZDtm2BYLrF6D8fbjyb0s81czx/KNpPp6603
         1I4GzLBT5DG90VZkkxEB4Lr4jUXNY7ozWohBDSL/QlJG8VtwsjEE5bAjHQE1d8CoFUYt
         plE6w3ZzKQpbi8FuRuqD1pKQtOX68ib5gmTuRu8LedMxNBzGMtGMJAXm1ojHNgRHBPiQ
         89Xg==
X-Forwarded-Encrypted: i=1; AL+hErGVSbxG6DjALdBwfNHbFQIuSi3qMHVHypE9u56yPzajfLJ7kQ5UPzZHLXIiqjsUcXnjpaeFeb+X5NORM8XX@vger.kernel.org
X-Gm-Message-State: AB4q+uEJ7g5gtSzD+83AgOqhzkdJmBDl24QclF9FeQ+GQd+0konS4mKt
	D0//CBBy6x7koVkIi1g6iAQaQSmiz3JyZZUhxSSPK+r5pmPrnvI0lWeg
X-Gm-Gg: AZFdTZcRC4UT9+dMlguNKDsz6TRx6kJwmnVRDTNPCJPZs+hDKJDevrl+LZ0nVJgxfau
	yNPcT8bD/5YAVYxev/a4ft6Ko6RRfRYnX/EVVedwD0QvenjH5H28jthN/zc9DH1asc/J8LT2fR2
	PGwJ5b9NC0Gw/gk0gYT0S0Tt1f8eKNcJ4KYdNpT79cYxXdv5VosRX47oIY8O//0NeGh4/uPN1Uo
	2436PZaCyOGwJvuofKiI0D4Odu8ht1PkY1r64be1eAWcf6ufmeXIKgGNakfLT/fElRqFFWoHjQQ
	aCedKjtN8WrcVa1+MdS6G5csdQavIj/KrWmAKUHpa4eTdM6jj6ZqJpQRrZqMeB7mGeUdLicu9+X
	w0DgruwsHG10JoBvAyZGLvECUUr2REm7P02JQ4d40HlZLpG7NSxJpYEAkGynkYANUCj7SjseLD6
	cE1aWOCWFIwzARd5OjcQlPaFetyjFPZ/nKZMiu1zlgvV6h3k1DTn1Gfm2tnNnUFLP+g3i1c3tW9
	C6KN+DGmhwG8Qi3pEt8K3rUODoERfrjLAJbWo0zJ8kh7HmMJvwsQn+tYRrRPC7uXRnCNJTt8JlA
	KBf4uUVQin3Ifgi5AS2pX9bNUKd+PSfjh4HIPt2ZaFrmp3cowFphWO7jmcXv8BULKRV7OofrQCz
	tzqIJCKuc1X0tpI0xqfxQ2JwWkWHrxijVZQvT7O88w9dxQ9snRj31JE6H4Be0QNGTkb5IQ1ADQj
	suMfrrlF2xGYzLjtPIWGn5ixhsZhNaGTGo0kzCioZAAggovR2f7VBQvBY=
X-Received: by 2002:a05:600c:470a:b0:4bb:6687:5386 with SMTP id 5b1f17b1804b1-4bdcf8ce2f8mr313527495e9.19.1798462545527;
        Mon, 28 Dec 2026 04:55:45 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-144.zg3.cable.xnet.hr. [109.60.82.144])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm503337965e9.13.2026.12.28.04.55.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:55:45 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	zhongqiu.han@oss.qualcomm.com,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v5 7/7] arm64: dts: qcom: ipq8074: enable APSS CPRv4 on HK01 and HK10
Date: Mon, 28 Dec 2026 13:53:58 +0100
Message-ID: <20261228125528.482525-8-robimarko@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228125528.482525-1-robimarko@gmail.com>
References: <20261228125528.482525-1-robimarko@gmail.com>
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

The PMP8074 S3 regulator supplies the CPU cores on HK01 and HK10.
Include the PMP8074 description in the common HK10 device tree so
that both HK10-C1 and HK10-C2 can reference S3. HK01 already includes
the PMIC description.

Connect the APSS CPRv4 controller to S3 and enable it on both board
families to allow CPU frequency scaling.

Signed-off-by: Robert Marko <robimarko@gmail.com>
---
Changes in v5
- Extend the HK10 PMIC patch to connect PMP8074 S3 and enable
  APSS CPRv4 on HK01 and both HK10 variants.
- Move this patch after the SoC changes (previously patch 6).

Changes in v4
- No changes.

Changes in v3
- No changes.

Changes in v2
- Move this patch ahead of the APSS CPRv4 node so the S3 regulator
  is defined when the controller starts referencing it.

v4 https://lore.kernel.org/r/20261224164554.970498-7-robimarko@gmail.com
v3 https://lore.kernel.org/r/20261223203117.1652562-7-robimarko@gmail.com
v2 https://lore.kernel.org/r/20261222191825.1086039-6-robimarko@gmail.com

 arch/arm64/boot/dts/qcom/ipq8074-hk01.dts  | 6 ++++++
 arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi | 7 +++++++
 2 files changed, 13 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq8074-hk01.dts b/arch/arm64/boot/dts/qcom/ipq8074-hk01.dts
index 2a3b497f9598..9e4581627550 100644
--- a/arch/arm64/boot/dts/qcom/ipq8074-hk01.dts
+++ b/arch/arm64/boot/dts/qcom/ipq8074-hk01.dts
@@ -28,6 +28,12 @@ memory@40000000 {
 	vreg_dummy: regulator-dummy { };
 };
 
+&apc_cpr {
+	vdd-supply = <&s3>;
+
+	status = "okay";
+};
+
 &blsp1_i2c2 {
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi b/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
index f5c125e20ada..0c768c6e935f 100644
--- a/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
@@ -5,6 +5,7 @@
 /dts-v1/;
 
 #include "ipq8074.dtsi"
+#include "pmp8074.dtsi"
 #include <dt-bindings/gpio/gpio.h>
 
 / {
@@ -22,6 +23,12 @@ memory@40000000 {
 	};
 };
 
+&apc_cpr {
+	vdd-supply = <&s3>;
+
+	status = "okay";
+};
+
 &blsp1_spi1 {
 	status = "okay";
 
-- 
2.98.0

