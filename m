Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949946;
	b=vuukxlTOd5trYyvcoRnN9QqRJ+MAqaa5raars0yYaYb6W5TO1BCGqhC/EqDI5/WUgiHR
	 hZYFrU/AMyCXjQ9h/GpLT3aR5F9t/iY+MqC2woqvIMtWruwe0y3PuJiLJtXZb/WGri5Vw
	 USIUGaZ7Yjh4W+WftNKS5r1CtnD+PusR/47QFL9CbDZ6aPk1kA/BpZtYG2DGy5PEhW0bC
	 TMbPm1uKKHAjD+MIAsNrlq/Uww0WVtEso81GxhDPaK/IxQccgTx2HBpoUcCz0x6X5wWTM
	 TI/XxCDXq2YMxzh5xf4VDnPVxZ278miA+At/tcW8JMl3CVcOoENXXAMjNeUp0hZ5icg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=YekgkJ85oAmKPH0oXaerHmjb501ZTJDgJSFX+aWYvOE=;
	b=x1icsLnl08WHKxG3joaShBhpatqbZBct07WU4TJTL6K27E9q1sxG4Xe7FET6IbgQxaGA
	 st8O889jawqVRzJdux4zPV/Jpx526GCrAKKVVmm6W3jHB7QLhW5Z6Ik4ZuOg8L3BwEk1p
	 883AsPEdlU70CE05i8fyEe5GDjg+mbe5hOmgU8Tp+JkwQMcciYDLFrpod+sbxOPA6s/xT
	 GwJ6mwrblisKvA1GVfqgRbQDRD15FD9cc6Gv2PIOJtPRJp0/8BhoxPDt3utq06e4jqMQ+
	 fQRBzFGAJhMt4JRV62Ms3W1OL+zgHwYAP7nkPrlmw8/AoeK8BaENlyoau9OqGXCV5Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=taa7oiwm;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3061606A68D
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 14:32:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3061606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=taa7oiwm
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c526cd606f0so129154266b.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 06:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797949944; x=1798554744; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YekgkJ85oAmKPH0oXaerHmjb501ZTJDgJSFX+aWYvOE=;
        b=taa7oiwmL8SIyCyEZKQReJPnSh367pRd0BopjTy9eg+maQoNJdUV3ERHXMNP2YyAMv
         FoELBnXzSDvTbDGcTx6dojrcxX8LRQqI0+cKXye4kWiPcVvR39PCAryCBg4yJVlzRQRl
         uTRSvJVFRloaVD4LJyCtngZgR3Qj3mHvoYCXFmQXJAwvV7frlWJfFffpy0ZEuUpHPakJ
         Dnqeq7jDoW5PbKNTW0kS6jY7jBVBVSM3Q+oD+GyPxoHp2sZO1XeJU+i/vBj3F2YRGUsW
         0JJFJUj0BbDRKdOEGYtDCW0kZ9eD65Z5IUh+pCd5sYSeXb02+RZxacEjQuoihZ7eYQfh
         oYnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949944; x=1798554744;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YekgkJ85oAmKPH0oXaerHmjb501ZTJDgJSFX+aWYvOE=;
        b=M85bmlLVig16rbcpAU8SY1rdqPAk++e2ctWITISEDP+67TSr+2b1GLPcWkDx4kscup
         QlBCw9knYxu4e5V1sdJaQGR/AiO2abR4xPyCXDOdG5DJHk5vqVJHSm5X+dQ0ED8ejcIS
         hRGCst8t/SDxd292/dguKfaUDpuEpjINlbfuWnLs6Ejh8H12hRpNAe6OOvgvpAAUrUY7
         +xg3DlkeuA1Rc5LBd/50sHKa2nVu8y+cX9kq88KeBR1vvQNSelgV+QG+eEQEUvpezQeI
         sKKp29N+vTRnQgiVv7BIw5azECrighay9kgdnJIcYbp5h6yDRdKU43O9MgQO0Dl0B6NF
         IYOA==
X-Forwarded-Encrypted: i=1; AL+hErEQyFyteotjGBe4aEy8RkwBbY7CXgUSPgP4QC9wj0J++X1Ue/FH+2SFSwwY2xI9kjpf4KQ2tWefRVx/ck4v@vger.kernel.org
X-Gm-Message-State: AB4q+uHmmQqVSiu8yhoBCsPGtJ0LkxdCWM1qOFYYZLz00Mns1ZPyIKPA
	ncnfmvPd5yfLpSbxlv4mo3bCgxMKJNAU41OnB9S5lqYzNYgqMAOZoyUIUYQyXN4t8gM=
X-Gm-Gg: AZFdTZePfD2SrJammrlEW8It+/l1vVXVaHGmWJF4nSv7l1uB+yQImX2bUOHP8zTSWPK
	tOQAPzScS7J4+zUZDwxsQtwE0CK0455XbXNxjQpDZG4xrA2gQ2Xpf+9LWD5Tp3SZzsKkYKwuRy2
	8RhQpJ3gtjD4V5IEZrFklzVmN0dOrSq/FA1SeJ5Zl3ZeaOrhgFN0mjlBfWiBUWrOpRNLMOo/WM6
	S8cdwkEChUKU4yCbmAujCG4vm3WjUW5UzCRjxb6dAABzzzYnYKuubAys4yhiMLUuuKP8XJdwMW/
	NOy85sKWCLOQtvpWzfc39XHj2pgaFeHbxQwYJuOyTbZe6QV67lZIICL90kXj79UayoMPk/r9Lyo
	F+8035//o2oLXZrRqJe4S0dGAIMq0ZNSNTfSZp1d33hDM4hlaNEuZPlCtFl5hp7xwo3nQ2sp4j/
	V9VWKh+LESIOFvS5s9/+iYwh55YqiwdONrrTmKvlbAMzUkFBBXLN/gNcpto2aitmpjyZ/V6/B6V
	Xprb/fv3Zt9J7kfZcRugBgJKU1ifdMPhHzb7C1G30OvZT8cDF1Jlf6iUdLQ8t1kR7POMqOEW8VB
	uEZ2X2sYJayLM1Ydj8N96+umxG7NCyoWbWfBPxS6Ch2gXyXjH9FoDzlSYfWo4ZtZ29zHLSvyJH0
	VfIbi7RJg2cm/IVW/UzcMCDpyhD/r
X-Received: by 2002:a17:907:3e0b:b0:c55:8fff:b92b with SMTP id a640c23a62f3a-c59ea82e4e1mr154022966b.37.1797949944121;
        Tue, 22 Dec 2026 06:32:24 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3373sm245855266b.44.2026.12.22.06.32.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:32:23 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 22 Dec 2026 15:32:17 +0100
Subject: [PATCH v2 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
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
Message-Id: <20261222-px8618-v2-2-5b8052d07339@fairphone.com>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
In-Reply-To: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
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
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797949941; l=1039;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=31rIq73et/52UiPHyB9Y488Wmutm6BZXLlJTXRH2AfI=;
 b=ldN7Br/mJFiOUtH07YjjqL8sKJJUEg6Ad2iUmOgGkuW6ZhQrx74F0OROrJZbJTR+3oYbXmK5V
 es32g1pkYQfCPuw28xoEsJhNRWuVvU2PBm9vTNkbUM2yttTXoMxLGVW
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add a node for the DIV_CLK1 block found on the PMK8350. This clock
output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
function 2).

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
2.56.1

