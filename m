Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704851;
	b=mjvwLpOekmR9ilxgIW7qOjgq89YQGqvb0aXTS3sDQdQYYF40jZ733WKveociL8471x2F
	 MOHwIo+u0EViluWWi+w3HoFCvid1Cox3Gx2ICu2e97GJN9Ns60Jgnm1pnuaXyYwodUI28
	 S2lhuz1vDGd0/WzpubJeIlVCcaN5eF54+e3xNTErOA/YARWg2D16TwlitYUplk+fnb4Ax
	 sSQDA0RLvcKi6LWz7ht5osc33RZPQOg10bEIDaEyarvT1FvYiUeI6pUVTebAacogwOVix
	 YVlUvZzhG85KWM28TbQsv+hfp+AdFvBJ/sdzgvKSm0B007va6dDZQZ/8ZAIa0aRLm1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=4eRirMNYoFFidy/m3YWmY40spTukvseoN/fgFM7BEo8=;
	b=X061lqw7JS+PYT7OljJCOGKpdMLIxcMt5uCKuorSbrlTn91VhmsjJ5auSCSU1HnUuZ1Z
	 Zr3uBjQmi0B6FAWQJ9Xjel/kMmrO+Wh0XaP/I4IJcUPb3XBW77qp/u0gIP0IG2RLne2kU
	 NreZ5/VuOL5cea6S/AD3GuQl6BDh7u3FuU6qXNzzdI+nuyj/yv1bzyxyXKkg2frgv54CM
	 2aZTqzxRcqCbi2QdHEzwcrGLmbrwPPFbNEwCqh7EbNxy6GuNcoWpSO5FPAIVr9J62ewB+
	 +CTTWONcsj+Vmmw+HdQ7T+PVZoJYnYRvh0NCCjtRiFupSfrdXdNUOC01McybYzju51w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=msyv5iNz;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED1C6606A696
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 08:14:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED1C6606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=msyv5iNz
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so9404974a12.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 00:14:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1798704849; x=1799309649; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4eRirMNYoFFidy/m3YWmY40spTukvseoN/fgFM7BEo8=;
        b=msyv5iNzL/PAKiAIZmQGSaCpnBVaASHqAAZAsfrZPRGetpaHZDdDK8uVYQMb9pDNhl
         dRpL2tB9+nkYmT9HfuTeZ0UIffvVXTfOL7GHORQ1RXs0BIeeKCwDtYh6Uso7NLzlR3Sp
         rSL30RD5XAZvrAXxCkiIFCYvo2OVvuGKRd65vA9fZIBB69mdvWzqTv4cH1lpEEl60/0t
         5seFUN0NJnUgj27vB/HsyRLzjAp5tEiAxZQA5YAVdxiDMg5jn+Z/2odZ9uCS+WBvRcSW
         b9hVFQybBy2aCEAfDBT/ujnbRqS+u/hKiKxZgcbbZpYEIUb6HDOmInTBPH/yXMLBzs5r
         AoyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704849; x=1799309649;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4eRirMNYoFFidy/m3YWmY40spTukvseoN/fgFM7BEo8=;
        b=DwGz6HGvR80k/NbIzZhp8tGCbutQoJQyIVw48UpD+jLuZyuV3nW4CX6ShF7Q8+8XPC
         /NmUKpLSOcoJuM7u6kz6y/ISsb0dBFQEXlxVcUmCL+0sf9OicupKnGSPyhGToKfRwtuq
         PHflarRmN5KPrLty3qV+7gPkl6+iSxghOPrSCiRSef/ja8bqj+xfQi9GRDREWw3sJfmD
         4vQ1ZH5Hk1yjMFOmedygb67dMRT7c+1mmthDeU3uXXTIjHTQQZrKncLGv4waopk4+pUV
         AA8XuczMS9fo0zaDiVuxaleWQS3O3AtdiGCMOziJ0K2INpwJB7TGK+nA2cLdrSLKhjvN
         wRDw==
X-Forwarded-Encrypted: i=1; AL+hErHvGnJIZ7Y9giAyOHptt0FC9IXlSTFlj3SrsJLVOZH/i/7/uzrZe/EczD24Df6Fe7cxtIXV7Yq+RoSXY5vV@vger.kernel.org
X-Gm-Message-State: AB4q+uEsT3VU1OGbW7V/uOMZniEv+/Zr7apf1yaJCXqEhh5JxBT+gZz4
	iTADrXY8yLcdWCk0TAV1nicwuKfxRo+Ge9FBBrdQEpa7uMvYLEHqwmxAFMsIHzomJdM=
X-Gm-Gg: AZFdTZd755iV3brvD6gnS487sMRuDu/OufOUel9AQ75Ry2lepnhCjmRPdqW+m+L7l++
	zOiwcReg4onZ8Ugt1GALwFhquoEtqDIGzljLKoNrcCyrBosVXkB5OEuu8uS/7Djb1psbLo2gOCs
	2fBjDD7myDTHnF63MefZjnV8tQYep05woLa+4IPJavEY93C0slOkwN6JY/ZR6DFOwqjLo1+jTnL
	sU1H45Z5n2j2t3MQg2Mj1iNylRiHmpAt8LNLDPo3v2ze/KExrzJwjbOL0sOpeOtHIElLiEBn6Hs
	Al6sO1y4UQFwHf7qrJSBC/NXX0zhGP6in4HeuWBXSMUn+jn21En0dnFenjL6B48Aai6YR9csnBp
	GB0yt13qSt+9kHvi68KiwVW00vSPCTgMYNpUVAj+7yGpwwjSuVTF4LDfWkQ+vE4dk9nRde5aNCa
	c9nUXcqpprmwXSfSRQI0WCLj52h6f8BbQ4GPZJG3ZZKNq5oVsDPW7ej35C7zN2PmmaEj4BYEV+E
	OLTilxzbLexrjoGhmwyyQO4ahDWFNRI16nohpu0GqPZJp8S+AwZO3vBQC9ZZj84Wo9yr+1GFUjr
	vPYFDQmT3Q3var+esE8I+ztimUQpZHRLMkn3Mom3YNtT+0x3U3Py6U6RASeuQeETb/wIjL/RwmU
	faIjLaED9+XfoskvQ0mDiWqpt1ukHDMZ8AmWIGnCY0+6jzw1ZB4kD60/R7kfkrTkfx5qq9QQ=
X-Received: by 2002:a05:6402:4596:b0:6d1:f290:a8f6 with SMTP id 4fb4d7f45d1cf-6d2ff8cab69mr14485428a12.20.1798704849365;
        Thu, 31 Dec 2026 00:14:09 -0800 (PST)
Received: from [192.168.178.182] (2001-1c00-e691-6100-6de1-3f75-7d2d-c7a9.cable.dynamic.v6.ziggo.nl. [2001:1c00:e691:6100:6de1:3f75:7d2d:c7a9])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm7944469a12.22.2026.12.31.00.14.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:14:08 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Thu, 31 Dec 2026 09:14:00 +0100
Subject: [PATCH v3 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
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
Message-Id: <20261231-px8618-v3-2-6d62359c07c0@fairphone.com>
References: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
In-Reply-To: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798704844; l=1106;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=TX7immCEvbwRovhLq8JdGFH9KVesF8Uz0Uq3jT5mXe4=;
 b=rQQmzgE1m6OaNwp02AUAddAmOebKZ55kL/CmsQAtUTh/yGVnL7YE9IrBd9lE9epfi4Fzt0r4o
 FrdoukQuoSKAb6eGvfrJy742cPGVJDuRkjD0gC15a+4VBe99GS5iGNw
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add a node for the DIV_CLK1 block found on the PMK8350. This clock
output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
function 2).

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/boot/dts/qcom/pmk8350.dtsi | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
index 565752af2204..2baaaf05e016 100644
--- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
+++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
@@ -68,6 +68,18 @@ pmk8350_adc_tm: adc-tm@3400 {
 			status = "disabled";
 		};
 
+		pmk8350_clkdiv1: clock-controller@5e00 {
+			compatible = "qcom,spmi-clkdiv";
+			reg = <0x5e00>;
+			#clock-cells = <1>;
+			/*
+			 * 'clocks' and 'clock-names' need to be set to XO
+			 * (rpmcc/rpmhcc) in the consumer.
+			 */
+			qcom,num-clkdivs = <1>;
+			status = "disabled";
+		};
+
 		pmk8350_rtc: rtc@6100 {
 			compatible = "qcom,pmk8350-rtc";
 			reg = <0x6100>, <0x6200>;

-- 
2.98.0

