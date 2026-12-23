Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798018313;
	b=CUP3WgNQ2vaBfKrdVL4kmNg0Swt4XwGOiGk494CJRw3CGxmdQo23tFTBmRqVx1/4/tX/
	 gbpUMHbFi3/UVs3spHJduIpsC3ah4GoKsK1agPslhHT2E/iTVXYBJVuPPTmOb2pDw6Vra
	 XbwzJaqFpGWk1kZDITearg9ZDejMldpQMSmCWbflqrhRlux8C8L6KbAp79nMKEt8JxGCR
	 xzfTKZlirlSthuegcifSPpvD8OqnIAtiZg5zOISEnoZmYdYql4UrvOKl9bf0dQS3QLMpA
	 P+wAquzfP3IzhA0hoVNSosjIRNW0QcAZKCkqvq/Rmo9tMPZNHkYvgBS0uW5di/0r0AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Encoding:Message-ID:Date:MIME-Version:User-Agent:From:To:Cc:Subject:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding;
	bh=z6z8b09vpq30JRKITUgPunw4KaYl57fS7Anb/HtO5+A=;
	b=AJfc5367tZSMK4e9JZs7wOrUXL1Hhv0NRgtwfeGOzEizjXwpJubmnVXPHGGUE1/s1hO3
	 JGWSSxiwMxpQnJanRx7seXnSOY+lChVYLIH26pWizJVF5mZ2AOYHrCH89C25ZnR5buLNI
	 8WI44jC9U9znXUJalKDD8+Hwi0OawBnOayYB7txgBtUyiYyqas9lwjIj620abEH8mc/kw
	 HeLZPaEs25zl9TfFct4gTFmCfrYVbxp1JAB6kqqUK6aICqp6YSQm982cTBI6zxSyZvXVE
	 bLzqmKqYkTykE/FWS6qvhssl4P8pJIW1b7wuKGdjgzpVNvl96bBNcMfkgrCvEhOBmJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=If0thVIe;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24CB6606A685
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 09:31:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24CB6606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=If0thVIe
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so919132f8f.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 01:31:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798018311; x=1798623111; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:references:in-reply-to
         :subject:cc:to:from:user-agent:mime-version:date:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=z6z8b09vpq30JRKITUgPunw4KaYl57fS7Anb/HtO5+A=;
        b=If0thVIe/xHGlZSe0c3KdA9QABRmKDjN82qP2ylcZGAzZ608JRMP4fvkANWpStyyC/
         qkBkXJTvpzz0GTz0ZqG1oLz91hdtaf31nOyAOFpfcVFHrocyVLDbd46C1KvLUf7tdofT
         ptG1Cfa3QbNOEKAQ+IaZNoDfpNOtwPKGy9fGdG5PS4JwPsvkXQ7GcC/yO6TqePDUicD9
         H2akMjVI8WGU5piCFV+UAARXP0rnPRmoplcD+oTkA4tt74Yat+hJZaMO3x1jm+BN7CuF
         ApT2yDOCe6dlT7QJxUQVOTN6GVb3NZ6hWEbKPKFgfzUbMM3J/sPNojDBRP0f0h/2vcJH
         6JuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798018311; x=1798623111;
        h=content-transfer-encoding:content-type:references:in-reply-to
         :subject:cc:to:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z6z8b09vpq30JRKITUgPunw4KaYl57fS7Anb/HtO5+A=;
        b=oW51EOWxgv37XcYZv0ye7ksjytugVlIG+Z19EU92NpZoPe5p/ptRfTm1GfG+uXk8KK
         tHOELtvv2EWyChIrRMQRRaUqTZh0wFjex00AtlRE7765VbbZWKaw/7KJCElIuJ06aJGe
         ORFqQ3V5CWpb8iCfBfeUotVoS4h6hQwrO4vKg7pE+zE5O1aYCakadsGeaZxXGFp9fY5S
         4qqBkpKJfXJ40y3xzdubUYIM1V5sL6C0E0q7XPmuFC1avydJQ3VsvCpJGdAXuEPkBpPQ
         5maoNR7gshq8LNctzwLgr+KMS7PmFcWaSRwwUAg/lgSSCapXIN6IlwyAXgcI53c1TmyP
         SEsQ==
X-Forwarded-Encrypted: i=1; AL+hErHosu4iTXyO6tQZzyj/XwH5AeUVpToXUK4YQeIwJfdhzLcstm1flFH74qw7xWNRnDE6tcvtM00HfJCfZ8mL@vger.kernel.org
X-Gm-Message-State: AB4q+uGnk3vNUzbWGsjYKyKsvF8fXlXocsd6qOe1LdamYuApUJy2cccI
	Bc8mkgV0nJZvk8/pytlMuiYGD9UJROKi4nry+SEf8sxRMDPcxGHnIWWg
X-Gm-Gg: AZFdTZdqxUkG+PgnSqAoDe5kQjL6rFvFXEFNGf/J2a8PcL4HtmcSdowEtNbP5w8ILZ4
	UbPoPDPZXp1VAFriFookUi/zKe6OhUSrp2bctYNaBTGsjDYOL7xNfiU5y3nynoZOSG7OuNk6RGE
	vBJfZfVdDDwwafgTN9rWNOLhFGSH/2z5bvhePkVJlSF0pbRmDq1AdFxrUTYv9hwC0XvIeLq50i7
	fSZlvWbWjT1WUfUxWMRX5wqGcWze0Xyl6YTMn2THtCw6TObfnDBGZ/FWDZ2MnlO8Hfl35IN0hlb
	PjXKotqPMQWw8KAxV5NSjXMEFpGxyE8XCCJxXUfK57ofvRx7DlsCXdxagTRtFP3OSEQaiNKZ80U
	gunTMtFutYBNk4KpsV6iBp/M7DLq8AtrJEXjX1AUh56RxDdlXyzQzrC0qvSjXHc8HAAy8xyqAy/
	6R80sI9KaAtNVM8KKiYRBU3kJryU9CcMRNVHYCs5xvuRSoRJEsDkv2Kcy2BF4XM8P+d3C4rMGPA
	Gvpl12NGXkRXM4GbufCE1YJuPp8B6elg5HVEKkyfAjp0ih+g8zgLb/GKGOaKPduR0jonMp3NsjV
	QagHELtzsLrt6QIUEfloxq5FrSi00YBXGbejykQh8FBR3oaN46BrFNr1maovzc5JJPQ5oMStCLT
	51N98GBgG+j+lUxQOVkNKU0XDY3iF8CfLODB2ABlhNd0tiq4Bd/QHgsKYNn7jPe1osOuFRAgIHD
	NJXn3UJZu+8j/SNq4h3kHepnvdoRs7XDsX54EaXbex8OznMCGy2AGnOzwWUeH4BtpiNUPYQz38K
	Anb0QLmlCDS365axq7n
X-Received: by 2002:a05:600c:8b74:b0:4bc:2528:e971 with SMTP id 5b1f17b1804b1-4bdcf89135amr80846425e9.11.1798018311385;
        Wed, 23 Dec 2026 01:31:51 -0800 (PST)
Received: from ?IPV6:2a0c:5a82:c806:b800:c90e:9aeb:21de:585b? ([2a0c:5a82:c806:b800:c90e:9aeb:21de:585b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm349330115e9.5.2026.12.23.01.31.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 01:31:51 -0800 (PST)
X-Encoding: 8bit
Message-ID: <179801817593.382350.4520028262865133606@gmail.com>
Date: Wed, 23 Dec 2026 10:29:35 +0100
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Coldboot48 <fpestudios48@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Sebastian Reichel <sre@kernel.org>
Cc: Aditya Choudhury <mail@inferno0230.in>, Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v5 1/2] dt-bindings: soc: qcom: pmic-glink: add OnePlus salami compatible
In-Reply-To: <179801817593.382350.17491054554636592651@gmail.com>
References: <179801817593.382350.17491054554636592651@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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


