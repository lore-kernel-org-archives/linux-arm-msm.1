Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798587488;
	b=uOshm2Ea5m9nDL8bKn/Xwxf0N9d/EZ8Hp65oJf2tDxH1hQrWSx1k/3Tp0z9WRW3eC4EN
	 pGa5N6IeMuUi+BaN0bIYgndro6z9KVX7wo2d2Z0wY3i3fiPTrNoVl0TzC5JLmUC81qomV
	 FALRew/9CPiLOORLacIXQkrG320SZ93VEU3Ox4YRJXjAQYYITYYdzMvJVZ10E2yGGOFEh
	 z6K3wbCdUdVks7dx4QzqDqYLuLuOKML2deSnq00lz7ReRWvrdoAUhcovicwLiYIS6De9P
	 KgKl1QGPHyBuAGQ/D1J0KRbmitatsWx4iZeMT7Cvx5tLYuKB+bwx8uDgcGoNALBl2Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798587488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=1sB2u3+NWNp/edciw9rUkvT0ltT2U9LFCJITnhuCfE8=;
	b=eUccAWWS31omAAeaF3AcAmFRFmDrOUuSLQR5W5HJGO/T+IrwV2r6xk+gwfEH/n5LETOp
	 V9xN6JM367T7MMnzGg1aHpPH7XnLelCdQDu0cI3zHjk964DzhorlAIklKwh2POZWA5OWO
	 0rNm0E0GW88GcGW4QhaaTuTjrT1sZb16R4a/DI3zkCOl4rg1c0dZLpVUcpzkzkf2bb+se
	 4kp8Y1MyKKz7kIsVsaWE9LLAF8Se1O75LBPo23BQa/gE6vAlYnRFlpROrixVTPFaDY5Xg
	 KOAdL+brMD9U5lAayDEptFAcLbp0GKwbMdeDx65ZO9Gm7q5xRn4zZjxBpGECF4N3B0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ryvxUbkQ;
	arc=none smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BF75606A687
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 23:38:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BF75606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ryvxUbkQ
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3c9b204179cso21112921fa.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 15:38:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798587486; x=1799192286; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1sB2u3+NWNp/edciw9rUkvT0ltT2U9LFCJITnhuCfE8=;
        b=ryvxUbkQQ9epIGXI8NEgGt2Qnr8pemkNRSxEQ43255JQwtGnABseNOIdvJkCtn17Jh
         EtWoAWM960m56WUHn+qP3YoS2U3mNX826ghCPTBWW9mUcHb3HV46pT3FrokdaUaOlFUi
         puiKPDYOTs3jbIw/XG88u6uIstHNdSrlyX9SMhDI5ctGWysOiqkEtfj7rtLZecPeThkM
         Vw10D1/SdZFSejyzY0n9nlpjZ8typcqCxrhrjmCUCVyUHX3UVUP8f1w69BmlfIg9idDL
         Ly7m5qpdA0p5P9Yk6yjO1Zm8QvlmIeUGnxPo1bNld6APHQY7XiJrr+oQ8Ydaw+NU0v5d
         ia7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798587486; x=1799192286;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1sB2u3+NWNp/edciw9rUkvT0ltT2U9LFCJITnhuCfE8=;
        b=BlHoixvzPrEttnCsggGEichhTQCoAqb+Lx7Orzmhv2gKVbW24D2/P/OSC3TofSa53h
         ahWMlEM7FY6WJMpSLv/fou2xnVMpORL4QToBHtcUuxQtvPzhiC9P2DQhs4ZC1uHkBaZk
         oJlrYh55h/H1NllYzTnEzxBUTYpak82DNBuTvplcOweKQT7ATavp/IcHdROy5/ziunWF
         OGHNMk3Bh04wELjZLDdNdmLeQzvkCl/Xa9g88sFLj3ysqXOciqUQEDHG+vIPTEW9Ir2N
         TkTzFtM0mWrNbgd7vyOghPz84wAapBApXKeFydk4TsCH6HJznpDXcbuDaOHccQz6y/j+
         YwxQ==
X-Forwarded-Encrypted: i=1; AL+hErFD6+V+2bUZN6TpUjHAoeMocpLWCfC+KBGCjTAfAJJJ0u0xjVkfiAoBDdM/BUBhZ/xqxsGoQfq13a3/Qqza@vger.kernel.org
X-Gm-Message-State: AB4q+uEPVPa5qHg3SyIM40icz1WnxIZit4oN49L+2gSlpse7/Nk3v8JV
	AFtxXZfairF1vTBm2PDF7QXA39NrsPlOkflauGm5ChsRkFVSoho+1cE=
X-Gm-Gg: AZFdTZf9cdi8eypen1kf2W2f9YErec8Ily2GhYUxj3oPq94+ifwVyc41AlSXFQtDWpf
	G8ufMj5FYRdK5q3xHdFrspM1q8Fa2Q91ER9K2aKlsO7zvu+BorX2zRQobOHVygSmRrTxiGLZl+S
	HMaNUmjdPT/w1SFNUFONElvv7oHmT1PeFIwBiUQRovmN3x0dWJn1yOYfa/A+dpt+OX7pq9xxEEu
	x7eyrEHXPZ09qZLy1yknIKrspuiDCd6H3kTXkbthmSvvYLq/MqILuZEYQloPVvNLZhRgrkDnpBa
	8GuLry2rzIqzHkG7qyaaBmo2sInceX0CofEs0htxUaL/WxauFNQIlpK71tTWaFGxTf3ONU3GVXB
	9ibkvPuBxotXXrFOZIMIjfqhw9rreLWyHhEC8r/Qhue7b4ZOIeviP/a2mfUjl5krOaMSfakwwWA
	6Q1Oj5oV69TTBZv0GHKne94DMQAY+4z67ASuC3SgFVfpvH8FDY9PJqw2pmDpcz2b2I1xqV90jr8
	1gcohflR/gm+fkk0mQ+M5w26KNt1XkrN7N+qSt5JkUREpo/VqZC9BfQO0agIew4/mIWYhSXAQn8
	J0a1UOFENVsGhZCCfj/+qcSg9bPJAnCvZ5EiX/0aUFa+RgZOr64jNw==
X-Received: by 2002:a2e:9a09:0:b0:3ab:40b1:c4a4 with SMTP id 38308e7fff4ca-3c1eff08f1bmr47833191fa.14.1798587486147;
        Tue, 29 Dec 2026 15:38:06 -0800 (PST)
Received: from [127.0.1.1] ([185.159.163.49])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c1e531bf5dsm54758591fa.4.2026.12.29.15.38.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 15:38:04 -0800 (PST)
From: Asdlerto Korry <korryasdlerto@gmail.com>
Date: Wed, 30 Dec 2026 01:37:00 +0200
Subject: [PATCH v4 1/2] dt-bindings: arm: qcom: Add Samsung Galaxy M52 5G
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
Message-Id: <20261230-m52xq-dts-v4-1-2ed9f7066ec3@gmail.com>
References: <20261230-m52xq-dts-v4-0-2ed9f7066ec3@gmail.com>
In-Reply-To: <20261230-m52xq-dts-v4-0-2ed9f7066ec3@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: Asdlerto Korry <korryasdlerto@gmail.com>, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0

Document the Samsung Galaxy M52 5G (samsung,m52xq) smartphone, which is
based on the Qualcomm SM7325 SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Asdlerto Korry <korryasdlerto@gmail.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index d659fb000..dc2852bde 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -1167,6 +1167,7 @@ properties:
           - enum:
               - motorola,dubai
               - nothing,spacewar
+              - samsung,m52xq
               - xiaomi,lisa
               - xiaomi,taoyao
           - const: qcom,sm7325

-- 
2.53.0

