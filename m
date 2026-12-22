Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967122;
	b=KY6LCAVRpsB2GB0SDgozfpi/Wf4pzffhL1GMvYUM+exvahjPJOY8fNDsYi31F8husRCU
	 C95LMElTfGoONnR6aDmjg8Hf5B8wdwWs2DOV4KDAf6pAvPpQnYzYFTChaVnhdz0P2SZcn
	 WiXOL1bjMhr8gSRm8K+S2ShN4+1YvBZc671r1tUP9Se/oJVQQIkmHMRRkyaJN0aEbnUBL
	 18Q1dlUNbZTTDw4s7jhmrUF4HMdAL9D/abTtWayGUJ7/DnFblBB8/SMtS54hK82NDnccr
	 9zlCIUNYuqCx8DXq6KaSXwP+lruTwazqliyFamkyLpYYiS/6/nQN0xlc4nF9sWOKpng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qWwaHtphPW5XrXaW+0c4iT1PnowUiGhEpOfKnub5q9Q=;
	b=sssxo6lBQs9n+vYtnFc35oZhuHAFV1lQjfJcGTfFdVcC+7Brn0mlSOlnS3pcOdxrqwA/
	 OCm/j3L4ijE0j+68oxfcy33U2D/mQKleNrTYY2Y0UCPPcKdmj4c/606/ZO2YwAFxcq2UJ
	 AC/pamtAC2+KLOyiNKgvIfRXk7BmCTzwBT4Bdj5oFtnwMZV0TLDHKx13ERVPzoFEjtnnU
	 dmEVYBAr9mc3dJWNbflJ9ygURKZeIcphlpD9nvYULbsL29XtQozT5+lJSzmwIQlW7iurR
	 vuzvon7oHonIrDNB/iA8WeWOI32kjQo9ebB8wi6lXL2Dh9vhZXrAa93uJZNMCb9ebnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CUAQLpB6;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27B94606A68A
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 19:18:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27B94606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CUAQLpB6
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso1035873f8f.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 11:18:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797967119; x=1798571919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qWwaHtphPW5XrXaW+0c4iT1PnowUiGhEpOfKnub5q9Q=;
        b=CUAQLpB652d+/Oxij9oZ/6/ZfzZwfssizoeqFq1EtJlruMyc6VHNhiAzfwXMj5taQU
         V4DZkWLbst9e0uCPWj2iKt73R/AEZoGP31VR5tJ7QQ3j9z55HmhUdcwzTJgHWEeBZ33+
         T9bDkydv6Bt1p+/40UcVVdDfuYCVtgSENHbcgRIlcUoFdd+KS1dKw9edbO9/+yMgRhuH
         Ke7c9ceZkA2myAqlXqNb2ztIeVAJPMLCqPnYByrx5Lrh2/PX1qOa45Oglmi3vkuf/vRW
         3oRDZsRBGbStOmK5jrf4o2QYddl2qvBL6BIUd/wLqjTXJo2C/9mdinqFdV87Gyvhtevo
         UOGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967120; x=1798571920;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qWwaHtphPW5XrXaW+0c4iT1PnowUiGhEpOfKnub5q9Q=;
        b=TKguE+IpkJOOIO55jUH6JV3JAd+EGGp1JdEqYzB9G0ai/dFAQp8wcN213AiuH7lNht
         sf1DfunRQj5hUIYNFCTnh6T/Mt4ynmp/vlRr5edfbuK64UdnW8192W7Km9YQn1ZfC8KG
         Y4fkHFkNqYotUMLrFZChHBIjGrHPCk1Zqe+hNXipD62nTxMiyX+khi2xInNxytUv759r
         7YOAFQtsxGvvYNfK79dNBhf5wSGbY7oju4QaQaa/a1zU+UXrhd9SBaSQ9fsBliYDd+Ni
         Zc7YKmc4U7H5H6tj1JLed5sg8O4CkFrs2jPiHwXvct4ugS48TC6AppXBQ1GZap8sQqac
         omOw==
X-Forwarded-Encrypted: i=1; AL+hErGz04lRCqqPCeQ+Xk6u7upWtict/P/P26IeJ/IDU5UHqldbZfLMdB1PhtgsOxCVSK/nzZZPpCc5NAyUN4Q+@vger.kernel.org
X-Gm-Message-State: AB4q+uGQ4hGM9YHt9/ZHnx4YX/yZqOKnic1XeqGFUlU/5UrSbtfQnhvk
	uEbJ5Y3eRermtlA8BSlfGTompCGXuaezUjqmedhWwq8REckw7UUNKd+S
X-Gm-Gg: AZFdTZcD3WC1C8qVJ27T+1Ziac9z6BWAvT4MiGZXKnhSUOrUl9DcHwo47v76kWH0hKl
	Id0qOm0FF4Qrh3liOGXt9j+BA/izXqCv3v6/5bU0oTJHPKUKxcqjLFhiZMzdMgWEXSV9ab/5AMP
	TN/2XIZwLIdUvds0rQpwdadiAYLHUftZ9uYsBgp02IXXoFiRukd1Wo17+rFxdEUBhrgnDUQCyq+
	beU/8XXQ+xXluTw0Eg1bWNmJuLLQ//Y3v00kASQY+uvx0nUaUMjChay7Ble64UdWNiPn0abxyqG
	Ah0lkpwGliY+5AMD4ss9pSklZeqX8DbcIS+M9egHNzhfmACCqOJpoePiQ0V51mX+cEayobOBJLP
	22IXNL29rnCSFBlDIghpnp7HF1H4cYdygZbstPBwENq0VX4RC8KgJQGUgpdrU0OLDgtKMy9p3BX
	8IByCJAKXfmz2gDTYQZNAeI+m5VJIc203IKY9UjVtorb6o5K2Hd6PZtbsotXitSP6Sku028N1p0
	JizGwiuOOIEQG5O26fr4dxTQ1lJZaBqz3dwMcQAvkcmovauls6wgQ2CKIs+87xDFYMrUwXyW7Sl
	+CDfqVtyrmGj8sobXRpaoEbusV18q3CXpOPvSo5NKRf7dh1VyPQxiP/WRCMoowDfJCWr1t4z6Ix
	W7D8rTApgoFJY++CDiB1zuXWUPJoM1ovSyY+5OW7kcd5uWH7EuEQElO71rk+KL6v9qDKvj69/Mw
	MsJmKFeMa7aNNcSS2u3XkGTQLYk+fUJF5mXASJYkbNCbw5HIx/Gg0J
X-Received: by 2002:a05:6000:22c4:b0:48d:ba3b:af36 with SMTP id ffacd0b85a97d-4f00deeee64mr5942986f8f.37.1797967119518;
        Tue, 22 Dec 2026 11:18:39 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-83-32.zg3.cable.xnet.hr. [109.60.83.32])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff5baad8fsm9947526f8f.34.2026.12.22.11.18.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:18:39 -0800 (PST)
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
Cc: Robert Marko <robimarko@gmail.com>,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: [PATCH v2 4/6] arm64: dts: qcom: ipq8074: describe APSS CPRv4 fuses
Date: Tue, 22 Dec 2026 20:17:07 +0100
Message-ID: <20261222191825.1086039-5-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222191825.1086039-1-robimarko@gmail.com>
References: <20261222191825.1086039-1-robimarko@gmail.com>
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

Add the QFPROM cells for the CPU speed bin and APSS CPRv4 calibration,
including the ring oscillator selections, initial voltages, target
quotients, quotient offsets and fusing revision.

Co-developed-by: Julius Bairaktaris <julius@bairaktaris.de>
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
Signed-off-by: Robert Marko <robimarko@gmail.com>
---
 arch/arm64/boot/dts/qcom/ipq8074.dtsi | 86 +++++++++++++++++++++++++++
 1 file changed, 86 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq8074.dtsi b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
index b1093fbbc15a..d3ac8a6e3493 100644
--- a/arch/arm64/boot/dts/qcom/ipq8074.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
@@ -281,6 +281,92 @@ qfprom: efuse@a4000 {
 			reg = <0x000a4000 0x2000>;
 			#address-cells = <1>;
 			#size-cells = <1>;
+
+			cpr_efuse_speedbin: speedbin@125 {
+				reg = <0x125 0x1>;
+				bits = <0 3>;
+			};
+
+			cpr_efuse_ro_sel0: rosel0@249 {
+				reg = <0x249 0x1>;
+				bits = <0 4>;
+			};
+
+			cpr_efuse_ro_sel1: rosel1@248 {
+				reg = <0x248 0x1>;
+				bits = <4 4>;
+			};
+
+			cpr_efuse_ro_sel2: rosel2@248 {
+				reg = <0x248 0x2>;
+				bits = <0 4>;
+			};
+
+			cpr_efuse_ro_sel3: rosel3@249 {
+				reg = <0x249 0x1>;
+				bits = <4 4>;
+			};
+
+			cpr_efuse_init_voltage0: ivoltage0@23a {
+				reg = <0x23a 0x1>;
+				bits = <2 6>;
+			};
+
+			cpr_efuse_init_voltage1: ivoltage1@239 {
+				reg = <0x239 0x2>;
+				bits = <4 6>;
+			};
+
+			cpr_efuse_init_voltage2: ivoltage2@238 {
+				reg = <0x238 0x2>;
+				bits = <6 6>;
+			};
+
+			cpr_efuse_init_voltage3: ivoltage3@238 {
+				reg = <0x238 0x1>;
+				bits = <0 6>;
+			};
+
+			cpr_efuse_quot0: quot0@244 {
+				reg = <0x244 0x2>;
+				bits = <0 12>;
+			};
+
+			cpr_efuse_quot1: quot1@242 {
+				reg = <0x242 0x2>;
+				bits = <4 12>;
+			};
+
+			cpr_efuse_quot2: quot2@241 {
+				reg = <0x241 0x2>;
+				bits = <0 12>;
+			};
+
+			cpr_efuse_quot3: quot3@245 {
+				reg = <0x245 0x2>;
+				bits = <4 12>;
+			};
+
+			cpr_efuse_quot1_offset: quot1-offset@23d {
+				reg = <0x23d 0x2>;
+				bits = <6 7>;
+			};
+
+			cpr_efuse_quot2_offset: quot2-offset@23c {
+				reg = <0x23c 0x2>;
+				bits = <7 7>;
+			};
+
+			cpr_efuse_quot3_offset: quot3-offset@23c {
+				reg = <0x23c 0x1>;
+				bits = <0 7>;
+			};
+
+			cpr_efuse_revision: cpr-revision@23e {
+				reg = <0x23e 0x1>;
+				bits = <5 3>;
+			};
+
 		};
 
 		prng: rng@e3000 {
-- 
2.56.1

