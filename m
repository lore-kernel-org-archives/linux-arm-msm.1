Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798219666;
	b=xO0b+ebha0GOBOb93ODIqt+N1SBAxLJXxFq+dCSFn1EoxEK7sMNdM4T/093IRlTJMc7Y
	 lJRoXRfJCUWuUUZGunbrqek1cvYxm3F0WTmmhceBvIUs0se4DPd4u1FQ2XuW4U4Om1/RV
	 6zWYtOrYzCIFBd2OwpCLH57MAyvve0ebyC6hzQtkkV4PWVxwQmJ7Z44muORPVpNn4P0kj
	 sSWnYctJtnphFjO3EF6s90rGP9nvPy/onnDstoZIE4oDAok6PctP17jfYKnRB4WIDhhC3
	 7DYSOwWCt0Ea8GHzaa0l5AfeA7/u5x38knwIl/NnKGIaZIr+XbY4qzGHAqvtzEX7J9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798219666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=1sB2u3+NWNp/edciw9rUkvT0ltT2U9LFCJITnhuCfE8=;
	b=C7oUUus75ol0CtJTOZfgj/tQ1r+mY4WdWs0r3G52Stx38pgBnXuoq0YnufUgd1TRMrcZ
	 v3vN9Ql0NRBDU0moEZoM5giqyK5vySe55SSzpE4qWPqBAwxWzga6nZRi+jA5zNV45Mun9
	 PoAIuHYKvADvTSWzdLijhWGdySPEPJZN6A80HwA60TEAMm9RoqvxV98xi0gRVH1uTnSAh
	 Z3qbC4dJRYPn1/nXR20yk6MncJOGtTVGscLAy6WRcRyqTSDQ7e3WkHwl0OBY+hdt0do0n
	 B06DXNiPzQzUIFAJf6tie2WqIRQahsRS0lUmUIDTj4ukn1xHV7R8B02+8FofY73b6JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WhFKKmaE;
	arc=none smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 596B1606A32A
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 17:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 596B1606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WhFKKmaE
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c5c38122fbso1854619e87.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 09:27:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798219664; x=1798824464; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1sB2u3+NWNp/edciw9rUkvT0ltT2U9LFCJITnhuCfE8=;
        b=WhFKKmaEeNumgcL3YWqY70/d0Il+UPVUZc2QXROwUzdDfzfnuD4w2l7lAnJSgwvBF7
         UvmlFNbylAr7hjYTqq/pHucujKiGdgWy7w2hFhufLSCjUbQTRSGX2uYyBoXrJRcT6MVh
         IERNH2w19gXHIhlmMZgxizgrZGfHLbT322V5oZdW30vennKvNFhO0fYJmoZfnTPQBDQE
         8MUmMp6KYepaBfSoXum+9XLebpyTgmT54SA4Mt1uEIzHltnzVZ2HL4nKrifpFzGp6TQe
         g9C7VaoVSuKcfhu9/htGIeUaRgIlX4dS3114rkpSfWB/4iBk0/x3ccW3ajxcAS68d474
         WJpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798219664; x=1798824464;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1sB2u3+NWNp/edciw9rUkvT0ltT2U9LFCJITnhuCfE8=;
        b=YyWhcv1W4Wtj1ZlaZYEVvZhvbm8hAsE1PjcWlLGDBwCGJWAqAOoCeUr/db/02GVBaY
         aPd8Ju+NFPDtX5dviDnWuaSpWLf321oHSzalIw8cCrQvybpVkenckArh8Aocy2mwsdxP
         Zt8OhyPQ3yJjZ8eEFhLm4Myvz5cryQGTYijvISGM4fMVfAcHHnmXgh/0pN5/buCMbeyY
         wzsVDcqkU1R/BzjvA/BCdiwyxHkuRuHemzMv9i8NiTwSukTPQadphKXYxDobs6MM+PMg
         o97ooSSm8Y4gSVNmKKjHTV+ZVvpvWTi0524NG+NzIZUOJmlppR6e2jEh+UqzhWJIpwx7
         BrTg==
X-Forwarded-Encrypted: i=1; AL+hErGqg6qN8kA1GErwDu2ei1y4y025NR9I2vux0mr9YzUofcGZyK4xpH6zT6dRVFQXWFsUQb4wsNvcBxNahDVk@vger.kernel.org
X-Gm-Message-State: AB4q+uGHkG6ue19hfCs35RReyg8ej7rfXVVaMkt0oBjCNqi0GSTD24Wu
	9iD1ClbNrbRD+pQXPLur283FRccqcUm0AofdG966w0xeHngZUjUWS+U=
X-Gm-Gg: AZFdTZc2kgQpO8D1/D4RmCwZOWcCxeRjJGPhDhmxzti6YAb376KmukmYce81gVMOiu4
	mhupUZjGhMcWGs72YLlkrX9tu5+mTS2PXANNBcDqnl0dDp3ov30ll+tEqah9uKsdBuZnjo6ZmyS
	afwgrOmUxUGP109Ua5+5qGP+e0ZQAq5od1fsg+bNrT2/keWLsi5FUeWfIBx+/Lrs09O6i2v9Cgc
	PaCoMjyxQLH7FFOdb9ddm0WFEMW4vGcg7GAS5VctnqXpwlBNO5XW85UuPF5e0QOxAAH3Jazjyfr
	UcW5vTLB+k+/a4pgN/HpyY5RVSLBHlX+VpQBftt9lOq3HPkjykTkO5fKyKrzGjNcfC+tklSDPHq
	kRzq9s8IHqGWiVaMb2D26jxXgMAaR+WsAHquKyMEd4rB2JIRrbC57+htiwyvJd5W8O8M3+kwyK5
	nl5bsmexhdc8xh8YK8lX1MS/VNZ/GJiXEKgg0WC7FEefrzPtBKsDsUgoMdAd0fRgnzxFMKq6907
	ff/qJLxooTXAM76GlCLfPDFZ1MbV7ztkW1teBHcAROcEq6eLEx+4YJ0tXYzH4+YXyNsVOJr0yBz
	OaspQl4Zn95v+hzYcsfx8qveo4IMIGWddDzYNXxPLNwUJvQKOUvslw==
X-Received: by 2002:a05:6512:108b:b0:5c5:d919:96a0 with SMTP id 2adb3069b0e04-5c5d91998d3mr904640e87.35.1798219664508;
        Fri, 25 Dec 2026 09:27:44 -0800 (PST)
Received: from [127.0.1.1] ([185.159.163.49])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c6a0bf3dbdsm5198371fa.25.2026.12.25.09.27.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:27:44 -0800 (PST)
From: Asdlerto Korry <korryasdlerto@gmail.com>
Date: Fri, 25 Dec 2026 19:26:38 +0200
Subject: [PATCH v3 1/2] dt-bindings: arm: qcom: Add Samsung Galaxy M52 5G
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
Message-Id: <20261225-m52xq-dts-v3-1-5adde9c96384@gmail.com>
References: <20261225-m52xq-dts-v3-0-5adde9c96384@gmail.com>
In-Reply-To: <20261225-m52xq-dts-v3-0-5adde9c96384@gmail.com>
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

