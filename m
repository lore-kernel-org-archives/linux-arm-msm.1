Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798355750;
	b=s7CmIhPMKF2TvMxbzF8QdeTn0DnYJOFTx2lJlAhcPHsreG6weDsdy4VgryGY+/JUB6LP
	 +8Z/UBikUQvS963vzMCNDY1TbRvfqYvWjtnQbF7o/G43slLFOO8v7zt/acWA547CRyAu3
	 t+VRWXzS85vrxg12c7/gePvT+fxmQdtN0NAIz4rFMHl4o3BdK7cHlJ9gcnrSYf/9kbtpX
	 WxKH+i2oJDi5789wSNIO9Ad9fXraAB5iZj4vNlJKvcGc4bnJ+cA8D5N2Qfm5wU/XmURiM
	 vduydyY3GAaIpkxYCqqGjwSVnNqZg08Yhngw75GkBPrDc3F3+zObhqnhAvbUoY/VNCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798355750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
	b=iFS0qjOoh5QX13LEQJXggmxzZ9cR0/AUyyq8YhICvY6EXrdVyDhN/Hs0tifJipogoNbC
	 QBCbsvsmOTtasCcM8Xbn4ATZMgwrSkoOFba/puUu3RuYDMUQcNyiyWYdUhNu1McQWrCqF
	 NA732cbGeNIbLM5plR3/EpaAViT7wMzun7PEXMzpjGBbE1KzjQPdBKpaSWMctW6menXYz
	 oiMbJV/XOqd7gseYfqnfqRFzFhJiOzegmHvhuoJlqt0l/t+6QcT4re2WFCgZYEpXWiOxi
	 B52judNKl4Qv+D4SYe4J5VzLBa/shyAFzBqglyK27adgVzf/bn+xovWkn8xQVltSlgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xJoMUAYu;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6A4B606A333
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 07:15:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6A4B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xJoMUAYu
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so41190125e9.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 23:15:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798355748; x=1798960548; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
        b=xJoMUAYuI2X5IVzZGX8mQmqhig3L9Kz42g9MkujrtYGeD/iybwNXRJTsza0oMTL9JZ
         kQZeZzgLsWzgw+H3ScARMZ29NPRZi+l2NWQAM6tHblBlvK12333rW5B6E99n++haiyTW
         Q+SZOqpSRIvB2vs5N0oAtMpBo6vv8jE7RCbcnL2udxC1orSptPG34IdJiLCuSmRMR6Fj
         rastg/tv9PK4gCKWI+FF65ku0LR+4E3MtIUgbxChshFfZUXoJR20/goVnUQnVBomHNs4
         d845LhqY7+TFKuX2IPIw6kO2xx3ocXSXG4gx/C5Az+coX3X0luvTuTaDpBipEVJskxbv
         43eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798355748; x=1798960548;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
        b=JdYeaVIoADTc6uGb2CBVa+fwnXWrsnaUJQRmjZHvje2btGAEwcMND1aIgtCVmAV05c
         Eml/hkmzEQjny1FuE/yxNyWG5DWZnN+RyGVVxriXArm0GGMXCNheqYEsMcyp8TYGJh61
         U21suZrDM5mUiweFmmI9J7WG+QRVh2kelom6WBNHm6txpOeTTl6L8P1LdeBBzT2Jahq4
         +9mxrieAvU6y43D70mrb9HBusO80w+ppWfN3i55Hutr/i0hEoLPXuPC0vjNb9MS4MTmj
         sr6nIpfWLg47EIfrRHnxZN+9SlPwfuSWyfCOFdBnW9z547Golcapm5ovn8E7f1C7MVVd
         wBJg==
X-Gm-Message-State: AB4q+uHmsInGlMoGYdtuDeQD9R1MGdGf+VF0OR1kqROAcH6oT9I+p3jT
	30bztnAazMmGDGH89GqmI6Y6qaUOYOr9oMdgmTTSk4dlXu3VEZmZJwMRMqa/5PQp
X-Gm-Gg: AZFdTZd7q3ObTe3oIh/zV/Q7X3wC4YsinLtReEWUKq+36iuq2ifU8AI3ChjG4NUsGLt
	ogHss2z6AAi/nqKETBXt9h67d5Pcya/jSSHIc5cIzRXPLF3MIAG4FMKnwBOtjYyNwnvuMH/Lfsw
	1jPGmw4wjd+UdfJIo0kT7OKnz6wLj9dJNRvQdrxz1KaNUuXH05f0RXvNwBKxsBi5PeL7DQFgv/M
	BQH3vkgxAztkGYI7qq+Ae37kEqyswjb/FMpAVwggDQ98IswOl2J971pYsZDOz0CZhTlEcWBSSYO
	uwRYKcezGZXvDwcbamAqJSJkyNMTBPRw70xT14hW7z4JM7X2LepFWWuDrU2elJ+2cqzvleRjLH1
	UDLEvpnmjqmB5W2Dbc3Dh+VPYSYK0OTVxD2ZopCLkCeT151/EzMZUBNsDuZMNUblpFSJof5zFro
	JVigCTTqrhXykOkXg/bHC4Rr5Rf5FaJQ1VIG1GFG07BVzsaTULy8sk9iDU5onh9SzJs45c2MU79
	S14lxE9AQbfIoa6oTe9tHN1ZU2kSWK8bn8JH3BiK/i/PcyhS7yqIGxpVlF++qQOToN9910YGN4U
	cZzDHWKJ1tgvUUkVrEOM2852tESiK1RXBxa22F8N/tsWMFM9Ytk59CRX7f1BNW8WLlI64XizJhi
	sLqJ0RA49J8FvLPGREV0LpIJreGtjwrtKqKfMDJ3z0Ec0
X-Received: by 2002:a05:600c:6387:b0:4bd:ca55:718c with SMTP id 5b1f17b1804b1-4bdcf8b637bmr243423245e9.25.1798355748167;
        Sat, 26 Dec 2026 23:15:48 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (85-67-246-30.pool.digikabel.hu. [85.67.246.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm346374725e9.0.2026.12.26.23.15.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 23:15:47 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Abdur Rofik <rofikcoga@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v10 1/7] dt-bindings: arm: qcom: add LG V60 ThinQ 5G (timelm)
Date: Sun, 27 Dec 2026 08:15:38 +0100
Message-Id: <20261227071544.11513-2-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227071544.11513-1-rofikcoga@gmail.com>
References: <20261227071544.11513-1-rofikcoga@gmail.com>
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

Document the compatible for the LG V60 ThinQ 5G (timelm), based on
the Qualcomm SM8250 platform.

Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index 121ca557ce1ef..85635a871e7f3 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -1139,6 +1139,7 @@ properties:
 
       - items:
           - enum:
+              - lg,timelm
               - qcom,qrb5165-rb5
               - qcom,sm8250-hdk
               - qcom,sm8250-mtp
-- 
2.39.5

