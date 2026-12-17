Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466374;
	b=xzsb8k913HrZKeKeibl4wzaTQaQQaQMh+h+DWgMBz3t5C5pZuiIYXf9YnDzYxsx0hGZf
	 7Hr8CGtLQaDqChmb02pKhvnbzTN6RE7Gc6KfslR/a+aBL3Ul4frpVxIFYuBEPanlHcO8l
	 CWOvEFJ0bHxAZjUV5+zVOwQHGIIZrC3/BFc8fFAlwIXNVim8hBmT3OHmTL3jScpuNogYn
	 LOH3YouZkJtf7RKdoWp0Qrc0bTLKAVjYLKOd+1c0JEeQgVcYK5UfN/5gBSSZ5ks3hUTEm
	 Yh/KhJUq3TY4JFTJvwaWeMJi07As+acJlJlnMIBglrTC4rSKJAEyN4X1ezYa6EeLLJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i2ddw6P7ajS+0dyaQ5UXLQiImkBMuneqAAP9L2AUbvg=;
	b=vG8zIRHV3zh4q+j4YnIPSdU6zA/jp4mMh45Atxq/JzVtu8dJEAcSKup2GsSq6IdBAyTz
	 4nz02LqkbdoA337Q0WFspnPNn/DwUXL14a2NAsPd9dojNxaMMTVFhvcu8yrStt9f6tY6o
	 PZXnVNaxrKE2q/n3wicW7rYBiU9TehQy81xGk7uGvA9qj0InYP+0eWArYM+V5cTqXs+fx
	 1xVSMcTrht4uvz7XS6qlx6O1dgWYwkNkO5o4SQkraSzKNqFcIlg4tQ+p4SKuMZap8bXnM
	 nDchiXLmwqQTGgd2ZGcZNcdc1xW5/z8dzKFCqCGaa+2mTviSYc2PrgMWzA9qfbXNahA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=HXnDGzGb;
	arc=none smtp.remote-ip=209.85.160.42
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 034D6606A336
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 00:12:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 034D6606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=HXnDGzGb
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-4b8587b395aso152083fac.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 16:12:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797466373; x=1798071173; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i2ddw6P7ajS+0dyaQ5UXLQiImkBMuneqAAP9L2AUbvg=;
        b=HXnDGzGbHhOefe1HYccC3udq/qI8DrTLrOjzuJWyxOVuLqpTzrI9kY7cc1w0NZt+qJ
         Cu+UkLT7C2xniqsaYhEH0R4e+IHZkJzRVsGK1fB+2V2Gj7afrNzF5+gWJUyUqfTadhoj
         sM9nkFuwRkSjgKZCNujeNRmE2WxekHw9E5HsKEeZDFluMJSwo1BgP/D+vmR1bcl2z/zl
         Ed2vnE5zTWQy4SXFo7pfy02zXlmFtlpwoQAoThngRr/D+82wB/eC+QuuW7Hnfj1z5jgq
         YiqdV/vHT9gLd0PnGsGoDyG6HG+LjmoVFQmnI2iZOc3bNnEkHB8DjfaPKXSuEnIKeMG7
         jtGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466373; x=1798071173;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i2ddw6P7ajS+0dyaQ5UXLQiImkBMuneqAAP9L2AUbvg=;
        b=gPDF1S7N86OGLS5D9IZbADpfphXlpyIHfrOmVEDqelHUIcUPT1nVyslskjJE49SfJE
         xTT0acZ5o7IFj41U2gpICw0N8r2L9ixz7bbL6ir+rJA10awSiNpXeXNY6fCj/Ho3Xxyu
         3uPgJwzCVX7kFUhs5UFLc7B3hWnF7pIjTXW1+myGILWv1XbmYh3JVZqmt2BsrpyFH4jp
         GwrQ2nJQHt2GHBRqKFo69qtz89+FOcnSJHmQVtob6hJc8i2ifPqG4u0FE0qJJTM6CkQ/
         I28K8urgo+5Ib3wd7F427jVD5fH4567uqRi5jVGfHXKunaoZytlWpFXDRiTMmVmaRrn/
         JwjQ==
X-Forwarded-Encrypted: i=1; AL+hErHsdPWIRbdwK2W3FL7HDTxw5CkswZGtiBMMOop4BPKQts1BKU5V6c9KQUEXXFpGrujGLDNxS6UuZH7nCYwE@vger.kernel.org
X-Gm-Message-State: AB4q+uGpkbr2hf+N/FVMZtRBhjPINEcAE6wupjzbMmgjuCp6nf7QkcYC
	0QexHmfwDx2AYFT5/5dKg9i/1j/f9frzlZZ9dGXmk52L9TJwsAhtRh12avFfSxosHXM=
X-Gm-Gg: AZFdTZdhoOapd5ipfPSH62GqgRTNSkTkWAruk3bco7CDUSXfV7cW7osEqK9X6fCwudr
	0VYl+A6iHag8ZHt6rzOt7I3pbb0rooTwqkzPif2VwoQ0XsxCO+WzzTlmb1ijEr7QX4zz8ax1h+6
	5piPoZ3g1zg0dqD03kmHbQedeB0YqJ80nfgohVFSF2IlJSEW9leL2VAWMiL4/tTsi9q+DK0Fqva
	QZNT0uykBCe0UQXryWTHD77c+rDHw8EI8QDBLoAWiwL1lCppmaz1DN3pxnlbxBWf5G9zsolwrXG
	BYsnq6JZPtKM9oa1iCu8UqfBvc7PDbHNIZkYbi9I+P12YhgidD0gpwINEL5lgYwuklOGIRF/UaA
	VTqmJN0RTzRM3PN7oMozIwEXhRi0zC3rx/3RGsfSFbZCw4s4fV5coAhNi2vyHXh1LKAVwwvCaMw
	D/ON3m6C42P7ErJa7MXwOg3xG6Bci+NBT1St1e/kXFcRQ9sYgJIgtiAXRl/ZKwUOv8xb2FNdWPw
	3zClqJEIOK+C1Gxkk+Yhy1LfY19BbjFLihPXW2sT/7UF5GzmQ47OPHHOuoTp5WFkiq4HT+3aYDl
	3TuyYgWdLfINyGYfgSxhe3mJcQqv819vpCZcCmUZr92AH0to3tLBWwvbnt25BxHwE5BA4b/dFzd
	b9c0=
X-Received: by 2002:a05:6870:3c8b:b0:4a6:f698:df8f with SMTP id 586e51a60fabf-50c8c7a566bmr33740fac.42.1797466372991;
        Wed, 16 Dec 2026 16:12:52 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm6077088fac.2.2026.12.16.16.12.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:12:52 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	hkallweit1@gmail.com,
	linux@armlinux.org.uk
Cc: Daniel Thompson <daniel@riscstar.com>,
	ansuelsmth@gmail.com,
	donggeunyoo.kernel@gmail.com,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	devicetree@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH net-next v3 1/2] dt-bindings: net: qca,qca808x: Add regulator properties
Date: Wed, 16 Dec 2026 18:12:46 -0600
Message-ID: <20261217001248.2558159-2-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217001248.2558159-1-elder@riscstar.com>
References: <20261217001248.2558159-1-elder@riscstar.com>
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

From: Daniel Thompson <daniel@riscstar.com>

QCA808x has four different power rails (although in many board designs
the different rails share a regulator). Add each of these to the
corresponding DT binding as optional supplies.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Daniel Thompson <daniel@riscstar.com>
Co-developed-by: Alex Elder <elder@riscstar.com>
Signed-off-by: Alex Elder <elder@riscstar.com>
---
v3: - Added Krzysztof's Acked-by tag

 .../devicetree/bindings/net/qca,qca808x.yaml     | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/qca,qca808x.yaml b/Documentation/devicetree/bindings/net/qca,qca808x.yaml
index e2552655902a3..03daef1c7a4e6 100644
--- a/Documentation/devicetree/bindings/net/qca,qca808x.yaml
+++ b/Documentation/devicetree/bindings/net/qca,qca808x.yaml
@@ -17,6 +17,8 @@ description:
 
   By default this special PIN is set to LED function.
 
+  Additionally, up to four power supplies may be separately specified.
+
 allOf:
   - $ref: ethernet-phy.yaml#
 
@@ -25,6 +27,18 @@ properties:
     enum:
       - ethernet-phy-id004d.d101
 
+  avdd18-supply:
+    description: 1.8v analog power supply.
+
+  vdd-supply:
+    description: 1.05v power supply.
+
+  vdd18-supply:
+    description: 1.8v power supply.
+
+  vdd125-supply:
+    description: (1.25v to 1.98v) LDO regulator power supply.
+
 unevaluatedProperties: false
 
 examples:
@@ -39,6 +53,8 @@ examples:
             compatible = "ethernet-phy-id004d.d101";
             reg = <0>;
 
+            vdd18-supply = <&phy_vreg_1v8>;
+
             leds {
                 #address-cells = <1>;
                 #size-cells = <0>;
-- 
2.53.0

