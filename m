Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825931;
	b=InX/4krxRKZKYL754k3ShSQrVsCmWWEn9uD26lFTenU3kgH98MpwxCV9qa1YZispezjb
	 iaht+vpmTDHg1KeMuC0Uego7GZF3D5U/9HX6NQeQYNSgVutLrQoD2ZTXzu1ydqnfc3FL+
	 AtydWrtbTMXYLtqMCd3e0KXzjJt6t9bvaXS41QXIfkKZnuQI1P0DXeOwc/i+YI3Hb8ybw
	 BREuyP68YfJvy9gDeaYycq2bXh0uavCqeBri/nMAS4/GRqqsLcEn8Rrz6J+HFbDOE0JhI
	 x1TGel01vqadrZA7t0rm3xEG6Rkxk7t0p/WuPGmxO7fzUZVQ0B3upDj/duavPyCfjAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XhWhwH2jBcQimJnRxDvl3RzK34u/orGfV8BhznRz1fE=;
	b=KeFGL4QDePIDzblsuYuHzpl46N/IGL8ZLMuqB9r/PL7EiZddwL3/ltovw/8rIXZBAWI8
	 BOv0k/GfR55PgUFHQLY3rDS5o2Tjbf282CeaVwcACs1RUV2Cb0pKdZ3fUNMtZ/nBMDXRM
	 ouzXH34CpFZUNoch8eQx7HrhNTQa4VHIDI4/HvAZsTvLMcINdDQjfZ7E3uIMyEOCQOulQ
	 ZIjPrql5w0tKJil39ZBIfPwEQZs0BzX6c0RCrOrvmhmW27z76UUxbbVFQoqC1VyB3YFZl
	 id700JG24wfD+M+ZKG1diR33gHwARsHwEHtsgISbf2kpQdii+1Zzh/PPIckIbMNt5bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b="18TCW/L3";
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97097606A691
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 14:18:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97097606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=18TCW/L3
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-703be215729so395610eaf.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 06:18:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796825929; x=1797430729; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XhWhwH2jBcQimJnRxDvl3RzK34u/orGfV8BhznRz1fE=;
        b=18TCW/L3ViUnJkqXz611Pn/oYitbXB1SkAd6WL2Q0p9vDDdjQw9mU9tzW6XBghIZ83
         1nvfo95qyT/iWA0QcnOviy+kpBBqHFsJtpRNwj0/F//H+ASZgjbadDfoFTr0ScMeNdnd
         q0tkmHLR0yxoGQZdJDz5k2x18zt8YzJ+0XhDbtPcHjXGgWJysLtmORJLRT3rMaT9VAYj
         1jOQ2ZhiGQmWYhm8vVfZwd5aE9nCtzigKNvtD4JIAbd+jDXpB2lR66tenfqI5m1S17pr
         jaBwai04iBUthgYGM09D70IbtYbGJPMEMgNfJd7lXytSyLsXAlr3xXGM+ndzqHMnzsEI
         C1qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825929; x=1797430729;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XhWhwH2jBcQimJnRxDvl3RzK34u/orGfV8BhznRz1fE=;
        b=NXLVAeCjobjWX6LgjcS6C4lot84j+1UIsWf4i8RiJV7MKyEym04xP2B7UHZIgzWdip
         xo89zgx8rHTrU/Ff6opl1Jgfnjs3cRCFxMlLpGEiWFIU7joeteI+igTlWWqoQmscjwjj
         dbM16YayyLiSWVJlnboR2t21HbV7q9yeWhrcdL19R/VixGVYC6/ut40TsdXfiCNWpuDr
         QlZjdW4jLCdyXc5YDMGq17OsKB4xXAV/VfrdTSnp0aGO04NrVL9ZUs/V6WPlwbCRRlDb
         nMN4i/rX11Ls3soAaZVguMlGGQ8sJUj9Qyl5FpUTypJe5aKREhFAdn9UawA2O5e/W8Ze
         TcWQ==
X-Forwarded-Encrypted: i=1; AL+hErEhljPI0F6TglZoz7AT1F2DtMVbmQNpGN3Clu52WDuN/S+43Zr5Cw/Z5HV54tx66Ic2iKohrTci2RYZyRkE@vger.kernel.org
X-Gm-Message-State: APuU4Z+qzgRDfN1VkusFv727OZFe52xSgqht78kJghUzJBcB7pAsk0ER
	4isLSwqf+ZWl0IAWmodJNLx/OsjUlMNGGEsM2Ghnqh9u7EMQYPbvIqlQAPLxOZ7SfFOXoMY57we
	YnLPrFLs=
X-Gm-Gg: AZFdTZelJSQNi5OGCSqmUPnpLs+iECgtfZ5ZLY4kHMA+jVJ3w9Ir5cEl8EOryeMsUsc
	slgrip+Sz4SZLFs0Lv6CRVwLKLUwqCqdfWUkng8uk9zOihpSRzNldFkN6uWgPAalKMpqf5qmKXM
	+FK9nlMeTzWXZ0Tic2uWyfexAoTa4K0sfmGCsHjFnUujazKL2+7jN0ZqFn7IaWPAscUcGEyKOQh
	vtUv08yjTAXL5kKVAWWcfsiqoGjO6f1pGH3NEYcnYh8TJLD77zKDOCgSSh68SmFnZwSwhfqayQT
	wDnw0ORKGEBZVxzpw41dtzfb/iVxLdrY90xT59A0SvzRHAd/9/CkzDauw/syq3g5k0pneNwUlvA
	9J3DCBDiYFJJBxQyy/Yj5Fz8IPor3KXYYi9t/4qpHMoPBAHSHX3RdXgBG3diwwIhwuZoLrVi1Jf
	a7msRnmncn6mQqrLsNGWiLqp/b5jA1oMHGJSgWGGN9Q+87w+Y/2bMeWSxLF5Mh3lq18FViNjgV+
	dAuRlJUL8uR4M6upZEmPAgLPSLrC/pny+AEbrN11DSr8nQvAufYEdya7K19geJn02IsFl07hAPj
	DHKT5bp7jEkO/GJLCB2bYpukzr5MjxobdaPz
X-Received: by 2002:a05:6820:1343:b0:70d:77b7:686b with SMTP id 006d021491bc7-71c299e59d2mr1982544eaf.40.1796825929585;
        Wed, 09 Dec 2026 06:18:49 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c1038851sm2039032fac.12.2026.12.09.06.18.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:18:49 -0800 (PST)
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
Subject: [PATCH v7 4/4] arm64: dts: qcom: qcs6490-rb3gen2: add TC9564 clock node
Date: Wed,  9 Dec 2026 08:18:37 -0600
Message-ID: <20261209141839.1235590-5-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209141839.1235590-1-elder@riscstar.com>
References: <20261209141839.1235590-1-elder@riscstar.com>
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
index 6cdaf5d235461..dc62fc487645d 100644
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
@@ -979,6 +986,14 @@ pci-ep-bus@4 {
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

