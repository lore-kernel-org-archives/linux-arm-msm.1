Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949946;
	b=hOOERcU8TWNQYA3rzm3biS5f0yWx5taf69m7EBrXqiJp5V3Fr+ZBjysMOa7qz6hsWdrf
	 OtB2l4Jvj/y1hW2AO5kdJu8Op6wzpe87bvhKNmOafFk8QNpTU2344p5zUUFYfNIPsIJWM
	 s1NOFinThzpJ27+Lr6PzTbBC08xb03SWoT8b0U6ChK5TGD4d1SCH4tr0mz7PFiDrhfQ4W
	 P2/RDA2/EY+ig1U9EeCOg+MOuclzy/wTT+nByIgvvmafeAt0ObP8MUd6H1OZyT4+xGgbX
	 nIqgFHfhtD96F6WqAVdKvPb+S3A4ST3R+9CFlEI+FzUZU5vaFRHj6GvKWvP05Lx0lzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=EyMfN6W5bjfM1C7xidJw4ZqSAgz/9KDgZc0umWbAbKs=;
	b=10waiy1scPGroSEllD/eCr/+2UsCdSZCKmy63XZk17fGnjj+Rk+zP0RbBnqeANb66QJf
	 0WndaTX3Hw+3yvGLKqnP0KimKyBZa+i2MRYFiWezdvtfGPnRoR24GesnlUR9TP1Id1+/X
	 Bo4mzDhjfNE5p1nAtKDYQZnCkieMs+8tJK22E+FWTTMVl1QDTkur8bc4GS9rumczaCy9w
	 btJOCSU66GHLTzbu1OSjTuv5zIBTDk4IPLYW/bUBoGJiKsJA0daJmYyvxgcWmoaBWZ+sV
	 Y0AtR/DNcXOzhUe7U8bkC+BAhRmEZfIm9J39dsiHfuRXvzHNB/B4ozB3rPeCHnn8u5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=sYFFz3a9;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79B87606A697
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 14:32:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79B87606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=sYFFz3a9
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c56ac34384bso152555566b.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 06:32:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797949945; x=1798554745; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EyMfN6W5bjfM1C7xidJw4ZqSAgz/9KDgZc0umWbAbKs=;
        b=sYFFz3a9DwSg5wafXY8wF+XLRafEJSu+IyLrdfJO/BohKGorNeQh9zgg4emN4o0YA/
         vRNMoiy/FV/6RkMPHdA/cKW0hNRu6VpEPyX+lgEFsG6WvZhZYThwpzdevJaa/9L6HhvX
         sb3M45nuxYHxXEfHM/5jlWjdMmxb3tCdFSOPhmzQC41oAdQJHVR14AN3sSxPNNzLNSny
         0kuX0scKv+XSq5rnEul1hT/A9rfwV2FV0hMj7X7TzYBzqCFSVy0r6HSqiAZ6vM0GNS0v
         h3PeYp6R43Y/cNUpxmJ4ZdfALj1pX7G3aKNzFKXy+TjHQN1We4Jc2jYYjB5GqB50+jID
         JGlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949945; x=1798554745;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EyMfN6W5bjfM1C7xidJw4ZqSAgz/9KDgZc0umWbAbKs=;
        b=S7ch8+Es6iWdEPCBe+C8zOaYfG/V9TJFaWxgojLSQ0yOTR35b2cglFQOfCgBvnwto5
         WR2CrDaAby1raMCVWv01phD50ISWMMNivGUfPCEZVfZzluLO888l2vH5VZ3zQfgGKeVK
         rlPOr2Ikqf7HpRgQO98TU7pe35y0SY8rJNyhlrVmnhfkLgr/q9Q9blW/maH+h5viqY3Y
         pduB8QMLUr09iiZRpPdpN2Zqqi3q/QmTYq90MBOlVcsM+TEmIOjHCZ/0xime2U546xAx
         XyZ1S+J7x5oDABcs1jYGdGFEio3yTr2VO9QvFEeITBzG7lYGFjGJtc88c0QnBdwJs3oM
         hF/w==
X-Forwarded-Encrypted: i=1; AL+hErHDsh88iI/vL4VrdXRfV0dIXoISoEBmYq+gFRIuAD6BVaI4DQ9xhFFYva5agUxtdM+avsT1eXST/BkJVqoQ@vger.kernel.org
X-Gm-Message-State: AB4q+uEBtO2KbsMY/7j29yUOXYZVUyETJpyyLdAdds54DWiB9RNX82z3
	8u4xLOH2dxl5IuA1ZIUPoEZqxsSNW52Dm5LvWoulfJDALpBKa7JZgKpyrjbV9CRbfgU=
X-Gm-Gg: AZFdTZeo52crQ6T+/0aTQDt+3TMZTxUKz1DGNBanhvdAJUhaCE1xTV3VnHLcUkoO+/E
	VAKwWl3bvFz4UaPyn460BQHBfhS/oEs8+sa1bT6fZeSYRo2lMiVVmVXuCd+ioY89bj56gXL9WL5
	vz2Mrnx4h2F9LtR8vMm+BRXuxXpt+9umd3OQ4gPSDP8ZybdN8Gq4ZDpFOLPOTBALQU4C78O6POi
	AWNKgqSAnDBjS8pwRLOfl+5tibMooQUJcKHX/rZBdlTor0HmsNA0ZON5c2lfBFAj51KmCWI8xr4
	M8xbLyqWFj0TPNSAlVAjrirNC5mz6Npr0U7eXTBwBmHIJgt/VEotNHOSzt8ImBIZP36xvnx4nxF
	7ayyJeI/PvodSgo4zSZE/1Ybtkl+21fM1EXDy9wLY3PwLYZzqzx0qCnalOX6a5ygPKFlT3+AVIE
	ga18ZyYWdQ9kF+8tjb/OZNdQW3eON7vCcG9fKDH+XkUA1KqJbvp71Mvlrx8U5F6PCVGQYfKRLWK
	35p0ONu0SzEZmUG5uRENYvi09ZWSb9TARv5LBouOIZ1TkVlbFCgx4QXsIuFZPoRnC7L+MkypGeb
	t0umlXSw1YP1ZuMNtwedO5xVBUciekMFni3BF7sYOJmiChr+d7vkoxPHUwjoBdIumYBOA3qH561
	AgqaD2S6P90hR4JGLlYpRH4U3/hNV
X-Received: by 2002:a17:907:c1e:b0:c59:890d:92cb with SMTP id a640c23a62f3a-c59ea828400mr147042266b.37.1797949944981;
        Tue, 22 Dec 2026 06:32:24 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3373sm245855266b.44.2026.12.22.06.32.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:32:24 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 22 Dec 2026 15:32:18 +0100
Subject: [PATCH v2 3/8] dt-bindings: vendor-prefixes: Add Pixelworks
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
Message-Id: <20261222-px8618-v2-3-5b8052d07339@fairphone.com>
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
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797949941; l=888;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=b9fEIpiwXuSFE2n0kGYPtpm9jQaMza/PX3pICfbtwOw=;
 b=01aT5kZEfdUVelPTV31ShmNr9DQ/ojQndPypawkHawTr+lehJRgYlIaYLqcMI7o2k6TfdbBqN
 hfxDISKQXIBBBsuFW1A+8G64IHaELcx7Fc3KF51EOONpU2zGeVBL2yN
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add Pixelworks, Inc. to the vendor prefixes.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 3dbc42c2ade9..ab4b09c75538 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1363,6 +1363,8 @@ patternProperties:
     description: Shenzhen PineRiver Designs Co., Ltd.
   "^pixcir,.*":
     description: PIXCIR MICROELECTRONICS Co., Ltd
+  "^pixelworks,.*":
+    description: Pixelworks, Inc.
   "^plantower,.*":
     description: Plantower Co., Ltd
   "^plathome,.*":

-- 
2.56.1

