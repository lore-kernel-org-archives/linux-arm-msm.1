Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966240;
	b=SUMF6zUUAQiNOshMF2wSXyJuudhl+ZTtuEnL98+Ozt5+BsnXBkFz+IGl032gP80SoyJ0
	 AG7cQJpa+Yp21qIE5QB26QFmTIlmB3b4R0VZtVbOBpZJttFDn4CxtA7j4nIpmr6H4inzz
	 +So03nZ9gAwzKyztbyXara0FhastH5I16vxWHvgURVOfF9lrC5ePCBpRYk7YCbHFZQQ7c
	 bQ3Eo1Rp5MeeaugcgMK6HG/b1+hdowWGvKiIjRiTNYMo61KaDboCgL4mr0zk/roEEukbl
	 Iqe6oqySwRC2Fcd88rSl+MHfaAUW6SMcyT8rOcTPRaeGM+Yx9Uang50fVCawtxIw93Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sp3MH6EWDXtq0y348Q1szVbo21pHW5gDQKayfaSIs1o=;
	b=eu0xpUAckzlQHmBJ4yPEe6JkDTHKqqgOIBYZ1Hqz6GFcvNu5eu+GG0O1I1ebhob58RxR
	 CPChUD8mZngT7R+fl3ehmaMTGwMu1l3mJfBnUj68hLR6qWhpI1r/yno8A5Yanbn2qyXPl
	 hKF8vrR7dL4SqTR7k/zWZKAYv94SitCYYGXWon3o33ycOXgiFRz8oBIsea667N65iDr3N
	 P4PPg+QfGZAZXPTsd4l6B15TIMBgYPsQfvZHu/bHcW5ow9EjCwv74KyNkGRHE4K4FNoBj
	 fNDDyrNn2HqQjS13uXTdottdJkhVbYIbNb8dSI/IFLTRjX0NWdbDuBfscajkfBDVYPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=L73b13mW;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19D3C606A684
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 19:03:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19D3C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=L73b13mW
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6ceed510723so1262733a12.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 11:03:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797966238; x=1798571038; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sp3MH6EWDXtq0y348Q1szVbo21pHW5gDQKayfaSIs1o=;
        b=L73b13mWDNYoABGEtmOMoLkvriYHnVeA0/OB1DNOrm9UjbuzeO1LnghbLquNQS2DRc
         5nu4OGhe8RE/erYtNSuTzbX2A45S2bOMSPvdvSflJp+tH8bUVHo76BXPRgQrTQVcToMj
         HdCnjZRji8V9jWBODbwSycuIdhIC2qnXPmuP6xL1BDdyr4Lai30d7PpWwu+aJqcmQcRo
         2d/zZpd9X+kxINclxcS4B+sBi6FXBeXs6W7uAEOfLymjysVQ464NR5BJG9PrHcT8oKMf
         lzvkaQD7FTOhDe6U5vJr2jXPJhuKRVUPqswmdwcpGD8Hc/UBzTcWkW2ErIdErmv7rN7B
         FbNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966238; x=1798571038;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sp3MH6EWDXtq0y348Q1szVbo21pHW5gDQKayfaSIs1o=;
        b=rPHwuTle3sZP1qDyFDkU6KBzTDBeHKhio65PHA39/2muwj6cOtZe5N/e5VIAx4AHcF
         fHlwyAtkbZFoSEas5xlKFgjJYFoesc7/QrFKPknZUyW6OBkEw/CNltXpNcBZ4KwIuyTO
         ZLrqAWohp8HZUUVzoifsm/6PIsZ6gb6F635Ww6U9yvelExMlGDQE2toE879BNyvzB0XB
         TpBYfllp/a4TB4WqHWVm9CTmBotA29FMSpDG/IVPo/YtUcZ+vMKd6fIG6K3x9lDVqKGW
         Xy9Ra11F+qbKKZmB3dYnIlOzemh8ShVtY8Q+PL4ou0zxa+b5ldu7Rv6geA6838Tjyu5W
         scOg==
X-Forwarded-Encrypted: i=1; AL+hErFps1/GP1XzDZsbgCOKy71b/5BidNgSnH4NZnCRlOVlkBvohHrZw30iI7iADJN0dBxqtV5KjjLg4+QLI1AS@vger.kernel.org
X-Gm-Message-State: AB4q+uGUp1iTbJL3HOVa5SvqSF9nvNfGWG+WEOMEJxLBGeEveG3T0Yza
	aRzC8o8+VuaVeqVvFx0AHQd8T8esc1OJt+QPmT+4StsKfgY81U9VUnqMioiwDo7UAJqLTvH7HS0
	z88AbnQ==
X-Gm-Gg: AZFdTZca+NPBS20NfnxrTBnSqoJlYaT10ZbRDv9kTJtDD/w3KZJ+AgDO57S7eRm6Om+
	5y5S2SC6oG/dEztxICNHkrVkRpv4Dnv1NX+0ZneDSanxh/hfmNoDjlBaNSrsj8iC3RUPizO5Fcy
	Nes+MD4ArYwZaIkbT90RAs/qEqQxYl4TBphbPJZpFLHimzt4Yv/GBtfufoCMnFtEenczERgePNw
	G7i/n49mRVtYrRDvrPWaMqloiGZxVh+e2MI4gq18Rvi2AT8IlKcENdkbUR3wcj+iF6XL6gbW3lo
	GvW4OCRpQ3QWEiOZXO1D8QOyMa31TY/e6ivvGwR6AAo5pnSg2Q4MaNYYU2cfv92UX0b7lF/mlVz
	ap0u8r2QcBZpkcSbUAnBBBH0zUjbaS+fyvWJ48blpcZ9il8+Vq1adOX6+aly1RttB7lVSt0Un2Y
	6DsgYmkW5i2eo0ELMeFQ4jSUg1L5VtmQYr4aDHf7Bgj6vUKankBWTTV3SOSdriGVxjhk3yhFg7S
	Lr5xFUk3On/SEZae0V/vTCWhM+/SMIKhliUPUmWsvB2PrRUZpF2lKPKaUzoAw8gT5389LTkqrrB
	PRzjsfDtXZrmBia/mk1RSsdhinQXiiWoeoXujk+mxJPGPTq9TGG/koabigXrKL5s4fGzTiTPbRi
	EFElgIKNLE9dcMdcZBd0LqWoZdUl1iWZhcv3YvM2aYajEWs109umWYaUBi45Oeugdu/wXYG+pKp
	1xUYIGrdt288FyIF3H3DRJT6rSP+lXjenY43R6xcv+f9oL7HJoGbXRTTZl7fRVwtkrjjf+ID8dM
	M75sm+EgEYc6xppfGeB0rOxCHvLrTZEiUSJ25roKVmnMWT0E1Jf/3uCP9QUeNhdPh97xds0ANh0
	j2nUA2Kg5HppOMcTE70Jl8RnC6+tsHA7
X-Received: by 2002:a05:6402:2747:b0:6d2:95aa:b92 with SMTP id 4fb4d7f45d1cf-6d2fa0cb51dmr1787104a12.0.1797966238486;
        Tue, 22 Dec 2026 11:03:58 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d38d442503sm612168a12.17.2026.12.22.11.03.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:03:57 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Robert Marko <robert.marko@sartura.hr>,
	linux-arm-msm@vger.kernel.org,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] dt-bindings: net: qcom,qca807x: fix the tx-drive-strength type
Date: Tue, 22 Dec 2026 20:03:55 +0100
Message-ID: <20261222190355.3200152-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

dt-schema defines every property with the -milliwatt suffix as a
uint32-array. The uint32 reference in this binding contradicts that, and
dtbs_check rejects every PHY package that sets the property, for example
on the 8devices Jalapeno and the other IPQ4019 boards:

  ethernet-phy-package@0 (qcom,qca8075-package):
  qcom,tx-drive-strength-milliwatt: 300 is not of type 'array'

Drop the reference, the type comes from the suffix.

Fixes: dd87eaa13787 ("dt-bindings: net: Document Qcom QCA807x PHY package")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
dtbs_check on qcom-ipq4018-jalapeno.dtb and qcom-ipq4019-ap.dk04.1-c1.dtb
reports the property once each without this patch and not at all with it.

I used Claude (Anthropic) to help write these patches.

 Documentation/devicetree/bindings/net/qcom,qca807x.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/net/qcom,qca807x.yaml b/Documentation/devicetree/bindings/net/qcom,qca807x.yaml
index 7290024024f52..7d96c7c05f539 100644
--- a/Documentation/devicetree/bindings/net/qcom,qca807x.yaml
+++ b/Documentation/devicetree/bindings/net/qcom,qca807x.yaml
@@ -59,7 +59,6 @@ properties:
 
   qcom,tx-drive-strength-milliwatt:
     description: set the TX Amplifier value in mv.
-    $ref: /schemas/types.yaml#/definitions/uint32
     enum: [140, 160, 180, 200, 220,
            240, 260, 280, 300, 320,
            400, 500, 600]

base-commit: 52ea7895c537e60cb3b6e15831ab729d3f9fac2e
-- 
2.53.0

