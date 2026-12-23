Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798057897;
	b=JpgPEJ+D7BRAK7iqeSe0ykyK8NRi89u3akJOlm9nvmSCNtVXS/Vobt7SEevffoso5l+m
	 bSKHU707Nvh0XANvTMZBQLBzp84gfOBMOTKFBAD5uRW5w0aB82hTu6gkRfbOVlBjIwe35
	 bO7OvxI6rMn4avN3P8ep/UwMpvS7fZ3oKf31Dw1xhY3CDb6VerYLioaPqr3VgcZsHBJQ/
	 LY4TYp5gwAIf1pg+t5Ou7lgG+VgILrEY8wTRP6L/fC06JSOdg9Vme3ePw+QOyhBKKD4Jl
	 hH9I1fRHSk51P9Kp28ciixnboDApZvIwdIohPlY8wK2TxekL0a66bHsGDGUKAVWlWDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798057897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vgjwrDagWbHhZPbEhfahgLlUJ4mSP2d7TOoPdLoQE28=;
	b=YhwQWHl+LteT0vLppuA8KvbN0p05wCjOpndk7AeV5bMyI4sFmgrDXn6qCzIgbwBGtzfQ
	 neN+x+KkRY4TEtu0WQ5Ba6L2VHzMgnTitLkXjQ1E+wq17n/yponY4Ub2rqFyPnEvncC6X
	 hmbKTEDwcEfGhti6yLMO5pOUe+DZSNneGlpp2mWZj79yjpypGclwokjK/Qbrs9kGMJxzv
	 s+vJLOZFrxBwOgTcCIgxogKB6u0B2f44XnjLHdG+490yJFD86exv6cfkkB7aR3a4eVXuu
	 RZVDIhygxh2pMHp5GmEwq5hH/uXdapmKHnG3lJt66zm4c8c37NaPcL2CN9CcOGqwUxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yle6MR42;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABB9B60A261B
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 20:31:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABB9B60A261B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yle6MR42
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso21077895e9.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 12:31:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798057895; x=1798662695; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vgjwrDagWbHhZPbEhfahgLlUJ4mSP2d7TOoPdLoQE28=;
        b=yle6MR42ZPCNfQ3djw2GTimH0RnKnJohK16vfjsKqnbLseVHiq7P9fyEzx3Pe+NvPv
         12xmd6RgdXy3a+G0k3WhgQBrHcaYjvjZF2JeZnrypDIt8vtOqMcbWo2qVI6NycOFTEuK
         7/lzBXlie7ZaqYoy3t6OyIPi0jd0dqp/+hlxYnYsgQ1ZfPSdemgAbhkEak+rsJ6glQMA
         brMg18WGxqzHaLXa7Z1AGN/cemufz00FZJyxeowPWbvTQjJRQne6nGHRrLL+Auvna1Ry
         iTiul3JtcdMlrNXpjQO3u617t791b5FP03SumXoPJB1BWyZhKlMZCJLUEwbmbXEv+QUM
         Td2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798057895; x=1798662695;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vgjwrDagWbHhZPbEhfahgLlUJ4mSP2d7TOoPdLoQE28=;
        b=PMXbGTo0mazDu1zD+KZiSzGySJhL3eNce6gEtJEmNP+yQCPVwmZmSFesalrADdg0uB
         wqArkly8f96lV9GpfsMMGpSNER4zTPwC6X9H5dHW6d7IjwSgFo3BOaq4n1cTLDSQjQEp
         PDHsB2xwVxe33SOA2UjMbyEa48ICA+/HlAwMq8Iu2E3C8GI4b+Nat2akKNuiHqxHBhPP
         2mUcsuGCEB+m2kIytLwJNQ89tWtTGEZ91IEEr+DtNX38IW4S5FBH5Nmt2mQrcsIHh8kP
         BgY2dPn8CYzVScSsx+VMhhfJPG50yPSCTUeRtpiE3e7Kjs+uDQMGveLJHN+GvqUIZH4u
         IQiQ==
X-Forwarded-Encrypted: i=1; AL+hErGGH3859C+cM+cC01vmGexBGRZPAMHK0LPHJIpQY/pzNoxcom5rTvjZ/9Du+DCVHlEmKHEF2wc9Y83DdcDL@vger.kernel.org
X-Gm-Message-State: AB4q+uHVk2kV776+XxRtDfG3EE7VXtrlkI/nNK5gM8fNPPSNWVLfOdXg
	DAxn46SEgBhNUtj1U1X2iQN0GkK8jfUIUzJWJmLAN9vNp/+h8Bicfaqo
X-Gm-Gg: AZFdTZcZzYr3iOJls8/tTOhl4UaVa2l1DHAsynSzniciGXZ0+Kvgzex7L5KySve77U3
	sjxkZj5XmPURrNflDxtEd1A8rJyCXijRn/CQuvFiyoKcYw/drDF1mY5+Og7V7luYhmz8zWDknxO
	99Snebynaqx0+dLL+HC4EFlnB9aDgLZWJmV0cjcJ0Nq11DTanvLpx2MNodlyjewHm6OnHPXHN3d
	06mpxi7qCZPZEZSPDwfg0xm1w04qBiKJpq8KFHWV4viP9eKKnRD8pjWq3+/Y12S4sXgnDrHK9lm
	h5tSVNVn6iO1ArgaA1hdi8eiqWc/zmScjl4mRj4oPaEZ2JXqmRL4jKjo4dbhXv+V44q7cMpGMKs
	kVydHgmzgmXVzHhYL5LyZX3jEOG6xublRe/kE/Be9AH35iffls+gE1Wjja3izAq8DhVc1yBjc3n
	OVRO1OxMDDzU8MWMLaFh9yX6vF/qY5fh4lkR4TEP9TCb9yNed8Tw8qanviwW9bUX92G06SoqXWx
	JMjl6qeyR3xOU2kyYdb0JAryTsFs1uD3pf/CFP7sysG8VrCnXjvfjdEfuCvJUc+2yDg73X58iLc
	peXBUnsXS4/5YNl27y4FtBw0IxJxaGTV4aVutZW+G++jvBmd5FdbrbcXQJk59u9sSsF+iFFlHr7
	6KnXWZsl4YHvwuAt28TUDJ+jdUI7kjXY/SC9QYYnL+RAPtgaCeIT1lXY93tgI3tZf7MY1/oiDj5
	UUo3/C9XR91soF5ulgnf5YNwtt7WOnK6Ws6mLpj7qz+/1b9UFaB0hCURo=
X-Received: by 2002:a05:600c:34cc:b0:4bd:bed9:22bf with SMTP id 5b1f17b1804b1-4bdcf8c0d29mr113512235e9.16.1798057894906;
        Wed, 23 Dec 2026 12:31:34 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm6354836f8f.29.2026.12.23.12.31.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:31:34 -0800 (PST)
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
	angelogioacchino.delregno@somainline.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: [PATCH v3 5/7] arm64: dts: qcom: ipq8074: describe APSS CPRv4 fuses
Date: Wed, 23 Dec 2026 21:29:56 +0100
Message-ID: <20261223203117.1652562-6-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223203117.1652562-1-robimarko@gmail.com>
References: <20261223203117.1652562-1-robimarko@gmail.com>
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
index b1093fbbc15a..1771130f9d5e 100644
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
+			cpr_efuse_ro_sel0: rosel0@249,0 {
+				reg = <0x249 0x1>;
+				bits = <0 4>;
+			};
+
+			cpr_efuse_ro_sel1: rosel1@248,4 {
+				reg = <0x248 0x1>;
+				bits = <4 4>;
+			};
+
+			cpr_efuse_ro_sel2: rosel2@248,0 {
+				reg = <0x248 0x1>;
+				bits = <0 4>;
+			};
+
+			cpr_efuse_ro_sel3: rosel3@249,4 {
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
+			cpr_efuse_init_voltage2: ivoltage2@238,6 {
+				reg = <0x238 0x2>;
+				bits = <6 6>;
+			};
+
+			cpr_efuse_init_voltage3: ivoltage3@238,0 {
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
+			cpr_efuse_quot2_offset: quot2-offset@23c,7 {
+				reg = <0x23c 0x2>;
+				bits = <7 7>;
+			};
+
+			cpr_efuse_quot3_offset: quot3-offset@23c,0 {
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

