Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013817;
	b=aj3xoJ094gCV409fSfM3tJVoYanlr4uEY8mVchGw1FBxVtUgfPwkNlK1Jv7aXPLaeXZW
	 G0KhAZKZsv+D9MSY61vqrFqPAcEKKLj6r6KSCCx5+vNKL7xSyu5It7PoQVMWj5t8xRSdM
	 0dtuQY+nUDPehqDBHq7zKp6hYZiqPVZ8d5n5KIuRObLWt90NqlB9n+XuzJXbZuFEaKbqW
	 syplE2NohqrAvn47Q6JfZAnAxknNxthUwnsGquyG6oPul+SJGyhc2TJAvvq7f7nad1d/4
	 S1tn6Cn1QNYSH4GDuSCddSb8Hhj9CYdAk6GpULpFCqsFhx9Hh5+ppsGANffO+vr9m3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:In-Reply-To:References:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=z6z8b09vpq30JRKITUgPunw4KaYl57fS7Anb/HtO5+A=;
	b=enz/KesEbtKcAsHSqztu9QodWiMYZB+cVq+NTig81Bhm0cOYSsh2sdfztic5EWkhwzP8
	 4XWYLxTWq4UjVQy8AuyX3twdJSrlox1C+AxvQFm0LcUNhU8kziksFB7xyNhOe1sxUPxVa
	 Q2LqDUht36LyXuU9XNN8KIEuQ1BYvkGd0UjQeqamhDCJzRMPecHdGPp2pWr9vkt9PegaW
	 J0VuEzaF8++xNYpJfHJhEBudYKgrFD1bbfWskm4dl/nhJyS62Y6fZ6rz3aRWEdkdRKVUE
	 +o+vUSF6Gn2YuAshNb8Syx5Bqnoao1iflF9vLNr9v/TEpqT/LQHPRWjcSfOd+89nN7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lIdJA9wj;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F4DA606A33A
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 08:16:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F4DA606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lIdJA9wj
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so1078692f8f.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:16:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798013815; x=1798618615; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z6z8b09vpq30JRKITUgPunw4KaYl57fS7Anb/HtO5+A=;
        b=lIdJA9wj4pXnFqeHVJXcp8ebK76kcE5FfOqfuCdVHYyNFhJ9wBxRaMasELGl7IOqab
         xYvdMgEiJfwLNXGpWCqU01TICQiem5K5oJmm9jXe4t4kFLCxHAZfyxpv8EwpNSFC/Ag0
         Kyj9tgDq6jVrc0CXaXH6ZfaEWetXhg0ntNgtUNYC9rlBmw0gNYdI1179DQBhTej9sp/K
         zNFlcGw4LQZmstlLyqX73bq2O1IJinTB3ykjhKsyb04CGzcbm8vIwsAVEu8OQZD4/H1q
         QzVmLvZ4OdzSx/WhAQfYZT2JxHyfZvcVIrzmKQ+675md8ipjCchkPgT5D73tJzbbMbmK
         eRcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798013815; x=1798618615;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z6z8b09vpq30JRKITUgPunw4KaYl57fS7Anb/HtO5+A=;
        b=SeBcA84fikURMF+KCj2v02c61vXrou2cQJY+117rf1Y5gb+jW6REYEgA7uDUUSBS2L
         PfFQo2RHNWOz2JpfzmzlWHUT98cvEAzSG69xovqp3MZnJ3CKmjjOtEV8n2bapvH/TSV0
         uHWujFHDlVHHRAPPgDjiO5xCm2VUEMZO4o6VF0ZGYTr7EIMs2zCQUhTeHFt234c3GHwt
         KnhQ+c+YD/UAUvDistcG95qPDId4T3SBK5MaWP2MBaujQUgrvwYhYQtiqBe1orIFl9wh
         7Qnccyj1EkA2NVFClPT0BtwdwvW7RTKHDvAlHrfgqAq+S81p4dkhSFvKLd0Q0r9rFhEl
         LEaQ==
X-Forwarded-Encrypted: i=1; AL+hErGEL9cXOPeMNha8CM5FMZJnYqptpxPfcZh09qEnNsgwi0UvNz04v4VUfaEqXJ6Dv6hWbCza2yL32kCphFUO@vger.kernel.org
X-Gm-Message-State: AB4q+uEbLgJR5lokIdE10QwUcm2tvSE/iR30cOuncH867cyS95mujGOa
	ToFIjRX6/zpIwuvX3tFrRfSYERtPeWY/fsHABZpQgeU3Y6wmu3NG2Xdpe5v08sD+vHY=
X-Gm-Gg: AZFdTZfOT1qasZnDHmmTdC9wteQpZYF1ruVbAoNKbkDsJ+Wu+IrAa/KMERiIKHccnMz
	yHZcXA04awvViE0B196IvQuK4cWiP+QOnij4ey2jzkCDDXBzZjhdCRzsaRWgORkiJV8ch6ZEqVA
	mAJOg5udo9B6is8QFJGZhSbb47ncluOA/wAVzuBb9AWIGL/P9Y53xeTDe03Ot/DGZMpcQNOL18S
	7JIE3jcOCXcBGCr9ZH3N9ShFV7hX86uDjFLBXYBoU4A453ipA3oIIvQ7hUbi9JcuZTbE1OEvkGg
	g0IxA38aTdNHTzkeB8F+ezzEbXi4sixVbFEgmvnNJxOxeC24eakPCSyKmnk9IIuJD2UILRnqyiI
	cYkZgel8UtKox4Rr4JpcO5f6VMfJ+ie3ibCNu4YA/bihrA+yEoAquIEcnyUkYSvyHWKuKUvAaBX
	V3wNa0JrQTB3XDamxg+4EWlKjOAO9qZ56G7fW0mbLcyWGUcXJZ3yLoQ8j2ZVhsHhbfjKos1nA4t
	oXYQEzREDQUO+jSCplmAwzzlDDFjDM5vgdMe1vnJdI0RIOu47uIN+Zr9uQzLeoBP0+s3dBBs+8t
	iAk7xviH7lwNQrPZIGOEFeKmThZzbneyTrgbGYZOaFZR+Q4tsr9J0O7dJ/RauTy0EnaOjEiYz30
	hTLk327lO5f57Koq3Guq3vttI8yS4UHfTLvUe2FaIpGPiyGSYGaHq2KMeGplqXGu4OCdqEmNzhU
	t+uS4PdLRAbT/Lue5DfJpBCrrJFSyg9TLJUcxgHPS4g8AsRw==
X-Received: by 2002:a5d:5f86:0:b0:4ef:eee0:2461 with SMTP id ffacd0b85a97d-4eff7a22829mr12201920f8f.6.1798013814931;
        Wed, 23 Dec 2026 00:16:54 -0800 (PST)
Received: from [127.0.1.1] ([2a0c:5a82:c806:b800:c90e:9aeb:21de:585b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm31498746f8f.53.2026.12.23.00.16.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:16:54 -0800 (PST)
From: Coldboot48 <fpestudios48@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Sebastian Reichel <sre@kernel.org>
Cc: Aditya Choudhury <mail@inferno0230.in>, Abel Vesa <abelvesa@kernel.org>,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4 1/2] dt-bindings: soc: qcom: pmic-glink: add OnePlus salami
 compatible
Date: Wed, 23 Dec 2026 09:16:52 +0100
In-Reply-To: <179801381206.356402.17576132083309258900@gmail.com>
References: <179801381206.356402.17576132083309258900@gmail.com>
Message-ID: <179801381206.356402.14745574346755810526@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Document the board-specific PMIC GLINK compatible for the OnePlus 11
(SM8550, salami). It selects the OPLUS OTG VBUS quirk in qcom_battmgr.

Signed-off-by: Coldboot48 <fpestudios48@gmail.com>
---
 Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
index 8ca057c..6e17c48 100644
--- a/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
@@ -46,6 +46,7 @@ properties:
           - const: qcom,pmic-glink
       - items:
           - enum:
+              - oneplus,salami-pmic-glink
               - qcom,eliza-pmic-glink
               - qcom,milos-pmic-glink
               - qcom,sm8650-pmic-glink
-- 
2.56.1
