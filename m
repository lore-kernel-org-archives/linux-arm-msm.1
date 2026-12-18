Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611994;
	b=Q2Tc679n5q471KysxqckFp+FverfzVsdt19O0YmaWhv6zJ2zhYSF+FVoAt2xJdmJ49ZR
	 b8j39LsbN/WvKjnnabZ8rFhi2RG6NMQyXz/LV8yCzrqUcGP3069I2ptkWSGjk5vQbZ96Q
	 RHWXAS64O3PzXVS6U92o3w38d/Z117N9i4fji6UT9CLCwoUrsT/q15+EPJyGveOZRwhWx
	 46+UBVAyLMR4mIipyM0JhhIGlMr6sE6d0yBs40TAr0OwxxCCDh5lh3cmPwPy35N4dXGCS
	 +TiZi0koxEu8oJBw6RcrpKBBsvoXJBoy5TekFsjo3vQX2He3Zt5+nOsJcMmU9XZZ5vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=a14rZR1qXkOOq2dk2gKkwau5Xfyew0o9fUSrDe1UlUk=;
	b=cFDzKVLJOU16DnT+r2y6eDIk//KLom1Il4c4qiylgGS/127r/ly+OTBUsqNyNzcAvU2T
	 sUlDSuYXUqhtEzk/VjDxlYmK2Txb/hsEAFeGWEb/qab0CVYNibFkOyPS+Hkt6p2TacAmo
	 /SVgeJWM8UvRz9R2Bsvi9bPEGsWFUdOZpBdKTZBWUtosEpfwExYJ4UOiOMMZNFkWaIgqk
	 eWFkiY/lP0iOmUMmA240yPbiWSETGppvopTgE/FAdfOPMMLBo+qEWvrgdAlCiu75cQin6
	 9Clnduf1JkOzm1OL5kr7WbK3+emas0Rylmdw+ZSMoNCjtTYvWZHHIMIAwZhtnhFuu0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=TUnw81Ib;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98BF3606A681
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 16:39:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98BF3606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=TUnw81Ib
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c55995a9ca3so297873366b.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:39:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797611992; x=1798216792; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a14rZR1qXkOOq2dk2gKkwau5Xfyew0o9fUSrDe1UlUk=;
        b=TUnw81Ib1h+qXzxWe1jSxTwxUOSlCbGx/OhrN+pVjqNl2XiWJ5bYbaLa9q/j+2fI0n
         WLxXC6uRP0uOpEpqTzLOcQ5X+zhqAtESGArZZxjVQpdH8JgP4j5gn82RRpQSVCV5y6A8
         F1up9Db7/1kaOBuT/1vObbgujt+iUlVo8PiWTnDs2y1YkVvBuX+GezKlcSDVwW0H0AC+
         yjIrKDoh+sebEtKbHLVWJX4pVG1KqF9EtiIErXh/j+ISSLSYR3eUbN3OErtiY9Y5TFxD
         beBfM9VchetXkhFYmHXt4l/TPuffqAXEFBIS3befcYNvsV5oJJv4RNbDyXA/RJmascrT
         doYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611992; x=1798216792;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a14rZR1qXkOOq2dk2gKkwau5Xfyew0o9fUSrDe1UlUk=;
        b=uDD+85hzDdH+5GUXOny1fSFh4gP6Eda3Gzn9+2LKFeEMalQ34Na0C3j779q/qHfJY7
         oZchtBDUdMbEOb6e50wSOXIbRdYqYn6BT/J7kutzGCH3/LzVOc4yVLQn7NucHBC5BM34
         3mYzhSNSvbIpOx2DomaPuJ95hHP60CPPsq0vCIb6PUBIXaYROTF4sa6mULLdRdpWeMGa
         uolRVqIdpbrujxN3rYi4X2RUKE6a4dZHo09yv6ULMbroqSoHUkQjULBK8DXf2iz1jM6J
         +ATTSxevi+vJtZ8OB1DK/sh7F3FBVhzo0mXIY3n5vQtFqLxhvgcw83sxwiYtLvmpN4DL
         vtEQ==
X-Forwarded-Encrypted: i=1; AL+hErHEHFYepMhASNiAhsueKyMghXZguC+7Cy2gmV3AyFC1j2Ja6CHDsB0tBhKh+wNg95IQ64J8Z0EYYbUuDTEb@vger.kernel.org
X-Gm-Message-State: AB4q+uFqnBwnVEsk6Ay8DafulBLGOvol9n0SeCe9FG9eD50yhX8PiEpb
	8PD1St1qtLIhyTLyKcSccOVXgevn7kY5qQPVoVZGrIFlrHRZtutAq31zW6PRYO0W3wY=
X-Gm-Gg: AZFdTZeUcyuyFqIUrLpRGaiMOdRiGt4Cc5rAY2gAZavsgzUIaoJTNAFgeYK34yVlXvk
	nAr5MijXjQf4x0wDF1l09AR1mKqwBr3rDd1Kz0pUvM4eD1L1pUQ70NVtwudigxNvqAH7G1dIor0
	1EEC9TpuieEY/PWi5G2ChOxGwnCEZpbgEdfFWuzXJuN0GU0WTuJIFekmyQtH7ERjRIdF1clvVg8
	xktUPBXgRqU306s+j7yVZF5r+xq2XO0k95XKf6vRTL2S6exb4Wb2ivzw3bEGq0vKFgAgagDvldT
	1AwizpCj+7mE41LPiUWErXG+uYW5VaICR+OCYUJrmywGDug0XV+5mKBJLfykRhliAJjI09UQoS8
	GR3D5Tf1jZzRFrFi5MhBe0iu5Cg7gHThex3uORI+6qKtDw3OCoqQn2J5QXm36fGQhuObsmBa7Iy
	QZJCh5ftnJZwJa8C+cOd79L5dyVLrPZ7guXrGl0P1kB6XvCnaUXi99B8VPYYhVWspHOVJaiKo+g
	ppcJDzu1YQGjQtbaj6FYNWqn/4AXBwU2jTF4+Ues1qYheNAs5lez7rLAicpEziIWYc3kouSeUwO
	qL/4UrxfIEQC6caiOsgBkue2nPwYxw7oSOyoFVobe6P8eG/GcJsCoKHexYIVF9yG0He3kpvtTJR
	DCE3jE0KVnDdJo6Gz23bO2rc9YLMh
X-Received: by 2002:a17:907:2d26:b0:c33:ca5e:8ddb with SMTP id a640c23a62f3a-c56a35bfe27mr433025966b.28.1797611991996;
        Fri, 18 Dec 2026 08:39:51 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f122e1sm273991466b.83.2026.12.18.08.39.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:39:51 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 17:39:40 +0100
Subject: [PATCH 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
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
Message-Id: <20261218-px8618-v1-2-ec6569ea3b1c@fairphone.com>
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
In-Reply-To: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797611989; l=1021;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=OHIEN6dGdrq60E+yQElIjU75pcOY3kq1OLACBGPV4ok=;
 b=zrcxvVU2LPo6ajnM2ir67LfveYIEN6hjfVIXsjILgJN6W2RxBHz7TkM/EffDDScCqM4DFLoDI
 K1T7OjZw1KIAg7TdxDgACi74bQRv1+VSWK8Y1QTDJAQvMdhDXqKu9w/
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add a node for the DIV_CLK1 block found on the PMK8350. This clock
output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
function 2).

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/boot/dts/qcom/pmk8350.dtsi | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
index 565752af2204..b846af3f5ec3 100644
--- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
+++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
@@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
 			status = "disabled";
 		};
 
+		pmk8350_clkdiv1: clock-controller@5e00 {
+			compatible = "qcom,spmi-clkdiv";
+			reg = <0x5e00>;
+			#clock-cells = <1>;
+			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer */
+			clock-names = "xo";
+			qcom,num-clkdivs = <1>;
+			status = "disabled";
+		};
+
 		pmk8350_rtc: rtc@6100 {
 			compatible = "qcom,pmk8350-rtc";
 			reg = <0x6100>, <0x6200>;

-- 
2.56.1

