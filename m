Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796328599;
	b=rK3pXkpn+MJrpNAgG5ShHySd7vrk5yHB26qV5QmfPKutL6L742QChJjDI1ex0itXHYgF
	 iDb5o41EgUYbeKIzceOF4n4qmmlOa4YTuBpOhp/FCjjvV+bPvyRs8Gn9D9RERHZDKvQ0u
	 VoTRWjmsCV4qacc8mX4Tq5iem1CxDoH3hGAntmNXhPF/lydVMH+JnLcJAKkjgNNJRDccU
	 7KPjQ7OLlgt4g9Dr+WDJsqyYL7MiiAXAcKnl5RrQ3tnxEYgkKkyNExADoOGo7OrZF4icy
	 MzauBY4aFrlTnYPxdpJIPppT9a5nActXIjcCk6lFwE6R0SKpu5mZemef81ayl5emo7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796328599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wG0eZqQEr/nBmAHo5g0y3dMs4K78fu8/M7/447Q1aZc=;
	b=WLQDl2+7CaUxGnQevVAfhLrqzZdz+KwofndL3UnqJZ2qyULUxX00H2a5pxZ4dhKY7z7j
	 NMF9YXm2PzmgCF94MJ/+SizJG9Uml4tH+29njzTdLpGszrLacEQ2jUo63hn6wnystTrZt
	 1ua0CUszcV6bBz0is/Dw+zgyqAp3muGrHfKCcTs9FcHs9Tq098tSVtQSYu2eRV9nT5ngi
	 JpZU0hByK5ZxWUVS1oNwRsXjliJeAXdkO1/xiEM4BB/5gitCwG1ywbdy+e2uamkp1gfU3
	 Kzftqq2RR6gpTGHypGXFEcWOuLJnfnB2ZfCiGIFQh+FCMXWXsS5pmJ3hYcI316oVZWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=BagrEJhW;
	arc=none smtp.remote-ip=209.85.160.42
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D6D060A2614
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 20:09:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D6D060A2614
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=BagrEJhW
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-4d37b7b345cso133791fac.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 12:09:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796328598; x=1796933398; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wG0eZqQEr/nBmAHo5g0y3dMs4K78fu8/M7/447Q1aZc=;
        b=BagrEJhWN3Cu1x3kuN2gqf1egJN5xLXhumBEzsZ+ORFNWNqy8SRI/7uaS87W1G2yls
         IWiS2HGREUfGkHvGO2MDsdQhyi3aBgqwFuIKo6t6/UpwZULRvMaIN81BtlIbhZhIfHc8
         VunST4LjtSL8CnCQTG9DkN27QuOPvjv7l/xCfgfszN507X1fDu9HDDrEAT4qX/UZfaV+
         tCGON+CcmWBCGmzAcLKLTtfFREi7jWVa5TAnHo/UmjNQD0XoORmZDIZIo4WETuzsnXWy
         /WrqGW2Np30NkxRsqKRatta2LNpDb8HKfXVMKSontu5tI4NrII54frKDlisjadu80cNI
         MrKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796328598; x=1796933398;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wG0eZqQEr/nBmAHo5g0y3dMs4K78fu8/M7/447Q1aZc=;
        b=z4w3CYV5zduo8gSSKv74BrPlLlwmx/TCokqxAuIwPCjL3uzza+FcTbvUthCSieQqxk
         p7q++khcnvuAyph9Lyw2ZyOmDf4qg+hwKN0u5D3+9H2WEwmMMf4wYV/64B7PrraO/XDr
         dDNKpeQpyYFdeFRQaSVyuYaanYxLOzlXndEQIdCUN8JcjH/3b5dy3tlO5F14G1NC+Xvo
         rgohZj03qPoyaU18ylanR7sNG9OPup+DnWEX2f+Ec0fORqoJWPtvFHjPadZ/+V2TECzX
         hbmXNwm6fDoDiOeQcCJL3mnCu44/+bhGaEjfocZVbP6FiuKgY+WOmkhB+tvwDqhCz56j
         xPcw==
X-Forwarded-Encrypted: i=1; AL+hErHToiQLtRDbINC+odoVYlm1L+HV3GGhXhLP+3Rir80pN0ybE6l4IlkbVzRhbLOtq0Jvkt5FhF6zFmbHe5jS@vger.kernel.org
X-Gm-Message-State: APuU4Z9ggc5HyT2SrBZy9Q/SUrySvGXtuP0SrMj7f0yypBqD8kZKlbBX
	t890pk5NcfM9RqQkK1LAFk59VDitkVkPRGPmR86udJ+o/U3dKc2ej3Y82fueZrNMdT8=
X-Gm-Gg: AZFdTZdeVB5q/Wqlnt5pxdkLKuI2driiBlNbLDC+jpnXvi6N6wym0KhTjx4Z0SGniVW
	IsMdya2JoMIlstVXHQPve3JZOmM8g311rK9hu3qnLfyTv6sYLMWDhnhC91JkL0lKnXh1qp9WpQR
	zZDQHYriY9uHyRMaaQt7Yp7Z/SgZZq1WFj66w878bWIAnkMGcT/YCKkgl1lrGfuVroCmklstjUQ
	tuYVxh1dUJeoz+Sn0t4lk9e03w8+WkGpfFOr1ER4zE8qz0+qKjhYxmog2ZeMcEJwaa/SoYmKYP8
	rmHuah8NOFrRlITNnPRy9X0RYbBZLXGQBi/htiij1bxc4CV4qNuvFcz9xCPNV4lpVwuBFWcQWxW
	hnvW/OEhqAjTmZnC4Bv8f4JDDzMEPK0c8Hp/Ek1HoXH4PCJbO6KhKZ8fRl3MssjH6kZO4vJ5ZQ8
	vLmtw9BuMKZkQDDF+ZYUM/LoCSX+BxUVbOvj+pcyztmZGw1U+kdUiZGsPUvB1uHVugBuHiK5HQ4
	mFTL7lp9xh3MmC7YOTwzsi2rOsEEccgw8RhNQ6VURYjE38liDV5CrcH6Iyp8Vjmj4YtYlm4+QL6
	QPkazhezrQ69hniadZzoe9utkVNXr1+jYENd
X-Received: by 2002:a05:687c:41db:10b0:4cd:bcc8:97af with SMTP id 586e51a60fabf-4cdbcc8981emr17696269fac.7.1796328598624;
        Thu, 03 Dec 2026 12:09:58 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bd3008160dsm42590227fac.16.2026.12.03.12.09.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 12:09:58 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	p.zabel@pengutronix.de,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	arnd@arndb.de,
	gregkh@linuxfoundation.org
Cc: daniel@riscstar.com,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	fabrice.gasnier@foss.st.com,
	alexandre.torgue@foss.st.com,
	marex@nabladev.com,
	changhuang.liang@starfivetech.com,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 4/4] arm64: dts: qcom: qcs6490-rb3gen2: add TC9564 clock node
Date: Thu,  3 Dec 2026 14:09:47 -0600
Message-ID: <20261203200948.1595470-5-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203200948.1595470-1-elder@riscstar.com>
References: <20261203200948.1595470-1-elder@riscstar.com>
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

Add a node for the clock and reset controller found within the
Toshiba TC9564 SoC.  Also add a node representing the fixed
rate 25 MHz crystal that supplies the chip.

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Co-developed-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Alex Elder <elder@riscstar.com>
---
 arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
index 682bcbc0b466b..87035745b6720 100644
--- a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
+++ b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
@@ -49,6 +49,13 @@ mcp2518fd_osc: can-clk {
 			clock-frequency = <40000000>;
 			#clock-cells = <0>;
 		};
+
+		tc9564_xo_board: clock-25000000 {
+			compatible = "fixed-clock";
+			#clock-cells = <0>;
+			clock-frequency = <25000000>;
+			clock-output-names = "tc9564_xo_board";
+		};
 	};
 
 	dp-connector {
@@ -969,6 +976,14 @@ pci-ep-bus@4 {
 					#size-cells = <1>;
 					/* Map 0x0-0x1fffff to BAR 4 */
 					ranges = <0x0  0x4 0x0 0x0  0x200000>;
+
+					clock-controller@1004 {
+						compatible = "toshiba,tc9564-clock";
+						reg = <0x1004 0x10>;
+						clocks = <&tc9564_xo_board>;
+						#clock-cells = <1>;
+						#reset-cells = <1>;
+					};
 				};
 			};
 
-- 
2.53.0

