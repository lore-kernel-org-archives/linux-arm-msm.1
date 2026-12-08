Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739852;
	b=hUxMd+fSGV9Cx0M+93HfwFRBkkYdhyKFCRKwfr2iaSr+FMJ8btleb+anSVD5ycrr8HSk
	 xBM98w1CgGWBGI7LHu6CekRi+cLh4UElyAY703kWgQ0dzqDUxx7PG7wbahr9pFUYe7T00
	 W4ufCaPLgqbuVmIlkwt6kCCSt6vMMPDpHJEtA9C0n23kFI5R7ZlfjqS09uH7FXnSfNh4t
	 +EqN8BZN9UdAmUxdVZHJGSVDI70gwBrwnolU7Sm2KHW9ScfJpsI4FJY1MmE044GPMhz9J
	 h+2TwKIBP7gOovglj0Ie+65WIfLnbh6FOJjBsnC6LPyXcbdxGVbgN+LJHgDeR7a1dBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=VRSo+pZ+5cFW9fdvZH05YQYHCcGO8wtCLAnQqPmhZAw=;
	b=zeYd3+PgXVGS97xcnodF3CjJNKUtzXkRKJS5lmeOvlYQqfhanv0VSmGbxoRppfIa+gr/
	 ujah1IktYUO+DVl2k8qi3OKDtPSRCtrW0aHhhMBvFqKyg4lHHkP4BSrz/0vumCiDRmR92
	 Bg4M2W6GZsVl48HsDC1vN12BGK6Y4yUaOnnrS5sFZjbCS35WOUhVzbZE+sXQEBP7Eb4g8
	 lIc7pdfzXabj4LvxwNo0TbAeqkfN9Xah4On5JI4jmrAbbf/X3sKJWAKWVEL0ia/PFD4eA
	 r06f6OeQsAH/YPStODNwZbOlpPL/4gf6El/GSoZDfytIm7JQu7wf3KeyGp/SxjeIaxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=C5FqusA4;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1001606A33F
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 14:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1001606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=C5FqusA4
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so621990f8f.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 06:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796739850; x=1797344650; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VRSo+pZ+5cFW9fdvZH05YQYHCcGO8wtCLAnQqPmhZAw=;
        b=C5FqusA49rbGzCFWxHT2SZHA1/82dPcCW5HHM03oXz+R76KHa2cjg2atM8vRzwFrzF
         n4J6MKr1hiMQxOYN9pCSa5eCK8pf4yrdCBwSfqi8Y8qXDTJBv0RNsCydvqJTsS3RVYdU
         3zLbAE0uA8FgGD4Rz/u09wbo2vyPgV2FP+6UY1J1X53mWst9Qsl21Xbm4kbJ/as1nSlP
         sGGp5Qv6gEmvrcqAR44qJhq/ymGHXHDfdWhzOY8iQZfHBgzE+yJl0ssbP145gdS0HK+X
         wevYylCEOlDx//XVquuNNuz+8c1zVqKoLjzGvWD10W/haZYu1sSGRZMp3GNOhrjFsTRt
         eaqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796739850; x=1797344650;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VRSo+pZ+5cFW9fdvZH05YQYHCcGO8wtCLAnQqPmhZAw=;
        b=Vq/8jxBxVTac7oA8ipajvyqtMlfaXMZ5FbYxmfWW1S35h6CLpPMMpWNZSyeCE5AA4b
         Z9OYqiyuOJKAuMix8Td8TMqfe9tnR3jtqsSJvp151ZZG+hMmobnFON3ihay9V8VLIEQq
         E+eMlhnNR86MlK5lhxR8v6Fkhu+sp25aCAj2KY7fS/F/3f0W9M0bBrE9+otrb2cAO/2P
         nfc+Y7QZFwl64cpE6By5aK+mrebnemicL3VLW+OUzdh6ZD1UhJtfcqi5y6yeA1M6yX26
         dXonDEN0w3FumV52Q4/AdNBTv6hYq+m2x29YW2bZ5fQHCdyUnLEzjsvDuLZko1Vgpy53
         IGrw==
X-Forwarded-Encrypted: i=1; AL+hErGGxJy3wSA7+egfYQyqj71DarS4Yfbqk2NPfLU5T+vlLf7+mLyX9Z2pTeesolJEpcVCjdpxpWGCf2O5OYIj@vger.kernel.org
X-Gm-Message-State: AB4q+uEh5KnWkJioHmbm2lM8i3zewIVgRJ1DkHcunQn5ZUP5teJZdoGH
	ncHoEbnTLYYCnGFO463lZe/D3NB+LH6iZrD5CYjPiFXJfDDHhXpHNypyUeVX0wqUcac=
X-Gm-Gg: AZFdTZdOTcVXZn2lqrdQifXG7T2dIgHF6RmV1YVYc4CA0flgiFn4lChIkpO404/xFfx
	YqNDYzuePlquH8+QriYTy3LAAowZZGhik/UBRqpUzdM9vXvmwe37UnqvX3o3YDpIKKS+MJw7C51
	zUnkIrW++Lb0XKEyMy5re/7w6P/XMd1NFfDznTrhTQ4eQ+k+9osGgnkuwuI18/JaLtfZiZ2147Q
	GO3riyRpfLflfc+RyBGA8q+hOJiGZ99BE2N8eX9lnU6Q7MYxvekxHHEfZsFvG+8ZjYDFBmYnQKy
	SCDvleM01XkGSI5n1Ei/tLPbbEFQvHoJQEk100kc5hLU1b5xzxQ/4kN3cUjAWxPLLroLCNFM9x8
	x1kn1ipgmRPBMKtjg63BrWZgVC85baUArwnpp5si2nO1uexWP/frxqp6N/kifL8/GNrRzeH+GZV
	DyOcyNG6EL20GhYB1RwZqcNH4wu9sIi6Ukv/7EadMD4eJsOwU5R+lFgoRMvMCx5gio97uyis/kF
	lQ3F4rp/m/9fPCGRX3j3OCXAK0drOrGA7b0CYtEA53UnZjuVN/SvA0iigqssoynIlnX4k7GS/x8
	BHJe/k5a7zo9eDzNjXvErBSfikBpvyUGxXbdUqu/tC+KdicZEA==
X-Received: by 2002:a05:6000:3c8:b0:48f:bf71:2ad9 with SMTP id ffacd0b85a97d-4d1ea4b3ad2mr25912666f8f.41.1796739850071;
        Tue, 08 Dec 2026 06:24:10 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a59a3sm32228167f8f.7.2026.12.08.06.24.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:24:09 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Tue, 08 Dec 2026 15:24:04 +0100
Subject: [PATCH v3 1/2] dt-bindings: pinctrl:
 qcom,sm8650-lpass-lpi-pinctrl: document clocks and power domaines when
 ADSP is not used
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
Message-Id: <20261208-topic-sm8650-el2-pinctrl-v3-1-e48a2a7ac84a@linaro.org>
References: <20261208-topic-sm8650-el2-pinctrl-v3-0-e48a2a7ac84a@linaro.org>
In-Reply-To: <20261208-topic-sm8650-el2-pinctrl-v3-0-e48a2a7ac84a@linaro.org>
To: Bartosz Golaszewski <brgl@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Srinivas Kandagatla <srini@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2205;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=qLgHBAy5yVHY4y11rDRkNQ5dBUsZLYQo/Lfq39/mP/g=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGBMG/LyiQ4R7ab6r5hwTwADF5hZZjhlZVs0+GuVl
 vjyLbQmJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxgTBgAKCRB33NvayMhJ0b22EA
 CX3N822Y1AHsmTbL1PgL6ZZNTvrECdfC3f1sCQiRb1WKzWdKVtvvYoxdlkrsg3iuYBFKC1L8lcvqfz
 U85H30TJtLcOxJfzWDt6kx7U84WiRZ0VFqBtA275mOjOUsHT69uimF5igrK+b6tru5vALp1MEpWLIQ
 FMRhIAxTT3yGHo/2RKlQczq0UsNTy/w4CdX720KwdS/VXVMJUmz8VGkDotSHv8AsUaD/lbYwy9dBty
 Dgs6kV0XMdhxP1ObYe64POg7gsR18/W3r/cZoGWkohvFkpy2iStzDJm9H7+hXVN7Iy81BK3TAM6gA1
 8+oJ47p8CowwepupCXuUx/ruMEEz/QnMo0MODz0jZV1Pw0U1H5Hl/bf4gE5XQpOu1mo8llMATQkH88
 XyzHbLolZykUHz74SDOQj5NGM1Oim8eY8zHeTVRKMQjSTgFNfCtDacHEflfolJHxkkJSkSFFSZvOaN
 gg+/Db5gSVAz2ZkCqXp6d2QhWZ83IopBSgE8ETMGcNgqveeOBIrrwZB62uS3uaqgYcrS+5SvJr/0x5
 s/ZS6keAY0Lxde1HAnVkDcRZ+z3QX+8WhY4j1faybRqwm15reSe35WeoDLL92AwGyLIM/GEBJE1umO
 GjzaHm3laiy2Qgk+APNVweRu0OuYDgdUTQyDGEVr9Y5gROER4yGme1qkiANA==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

On platforms where the ADSP is not used and the LPASS TLMM
is entirely handled by the OS, the LPASS TLMM block requires
a different set of clocks and power-domains to replace the
clocks exposed by the ADSP firmware interface.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 .../pinctrl/qcom,sm8650-lpass-lpi-pinctrl.yaml     | 42 +++++++++++++++++++++-
 1 file changed, 41 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,sm8650-lpass-lpi-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,sm8650-lpass-lpi-pinctrl.yaml
index 1bf08860a4ba..aca8e0735102 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,sm8650-lpass-lpi-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,sm8650-lpass-lpi-pinctrl.yaml
@@ -29,11 +29,23 @@ properties:
       - description: LPASS LPI TLMM Control and Status registers
 
   clocks:
+    minItems: 1
     items:
       - description: LPASS Core voting clock
-      - description: LPASS Audio voting clock
+      - description: LPASS Audio voting clock, only for ADSP based platforms
 
   clock-names:
+    minItems: 1
+    items:
+      - const: core
+      - const: audio
+
+  power-domains:
+    items:
+      - description: LPASS Core HM power domain
+      - description: LPASS Audio HM power domain
+
+  power-domain-names:
     items:
       - const: core
       - const: audio
@@ -79,6 +91,34 @@ $defs:
 
 allOf:
   - $ref: qcom,lpass-lpi-common.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,glymur-lpass-lpi-pinctrl
+              - qcom,sm8750-lpass-lpi-pinctrl
+    then:
+      properties:
+        power-domains: false
+        power-domain-names: false
+  - if:
+      required:
+        - power-domains
+    then:
+      properties:
+        clocks:
+          maxItems: 1
+        clock-names:
+          maxItems: 1
+      required:
+        - power-domain-names
+    else:
+      properties:
+        clocks:
+          minItems: 2
+        clock-names:
+          minItems: 2
 
 required:
   - compatible

-- 
2.34.1

