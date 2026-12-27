Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798346788;
	b=TvrmAUlPvUJx7OEUpAomqUXqLhwmlbgSSxhu0JT6742wsH1/u6ETmEmSwuEe5rZiuKx0
	 eaxRwtT13Cb3NWnJoK7FOYVocMemTUPg4NYtypC7da643DgrIJCWPRMdpAjzB1cJjirFY
	 nPryGXPkQIeQgA6wDtNZZ9pp7nzW2ePbMcgF2XEjHePqeE1I459I6ssQVwgpNLmmb9/+d
	 iJsOqmMuo5K6yS18dS80lCqb7xqPWwVIIXlvl/cpqO4CGiW/DTPcxE47pLHaDzXi2ll6G
	 g7MJEHL9p+EUwLcHd6Y15fDGoSIBnDBwiX0De4JsrBRkDsaVp1HCXQMODDuncyE9EhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798346788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
	b=TX+j6A4z5S+1H/51iEI1+3c2UgkQZgvLtjs2Ko243gV4/Ka3zwBWK0vTr4k8msla5nsp
	 YMpJ2TxWTtgvJ32Oo50CcjT0SjNIdlYGRZ8JReCVhN4zoR2feIqtrLGt3i1WHKy1j3qy9
	 TSG8zga12fyTWBAACEgrPtK4r2M5tk7pCeNNRJEQMqmOImlRt1Z76lYFefPo1G/Bcts95
	 +DEFLOQiIyOHmW7K5BEKmlPdqtxgeoJE3y/OBpwHoOOneitMkkzOgBNv272/t40HWiiQC
	 SNp8x65Jf7gjSwfVZoHwF9elPLl8NFNKhg+M437DAIY51JxwaW+MMwdUQCLXxPgz6ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KHeHfN/9";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 430E3606A336
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 04:46:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 430E3606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KHeHfN/9
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4eff4679153so3652244f8f.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 20:46:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798346787; x=1798951587; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
        b=KHeHfN/9OiPRvRMhg8INUWc7WlK9a3MwQx+VTfieK5pd8WCv7IoWQC6IPtAituuBKx
         9RQP/rOgax+BbljXT5c/bxktZUVCp4j/UMybZZCFJQiom5bMdHzfXPytRzRpbObj9s7B
         4SPDFRGkHmYUbEJHUDjbig9erq95dWtR2y1V6QRkMHqfDLsqdw+XlSuCHZ4CP+abj2D+
         Se8GsW3eY+5pUyyRKO+kgO7zQbrWEqocQUteDOYaCw/m0FBKx7FaQFvpKOGDou2cMelF
         R/bQJhfrwMOi6JUFnXxlceIobzVJbYAE4g7jgINMHvKO1NGZqts1fjgJ5br62OUNQWW1
         8k1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798346787; x=1798951587;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
        b=jSZk4Lotr3CCnBzYhiZt0RbMjnx3zaArYqikZbP4aVOBhmhVfBV0xIzh/mr7KRsEPU
         XZ+aqqsfk2K2hfDRODjh0FGpXvWFi9o8gTkNoXuKAPAh0yyYAtv8X9MhYyhSnj4V43y6
         rNujD3Dn9+pfdg/JhCc1S+OrLJP3ihSpVYBIj4RfmTNwbI4cUSAUAUYVqUApxXp4/Sd8
         CT2u35d63yVF2bh9a7hxIvIgdl1y4SrBjNstljAv/AJHk6MyqymbgzeX9PBphEXX9FrG
         35r+7Y7WxZmbzBztWJ6YtzwUbYLJy5DIs25iUHhB1tv3mp+Bn99ZOYTbxJ8LzUsYYB7f
         Ew/w==
X-Gm-Message-State: AB4q+uFFCsn0UuF6L4ri1/OfvmJZtlN4phwxLeqfKPQB2WV2TbDMFq+/
	kkWpjo7HkZAnEHGG0Z8VCpDIxZ8/hVPZ4/5NnBUh4U9mjcmVUhIjnsJK2DlMsKD5
X-Gm-Gg: AZFdTZedHYFTg5CXz6L6GezMdqYa2+1g1HgPgbyewh0sMF1zu7GWIlbIn0gWSLj4PVb
	MhsODTGQZv5IMo/FBaSBuIfsbCq4gN1eUR71e27wc5PsM3Kt2CS6MItleaGWv/OqUZ/QWQdig1T
	iBQH6mQdThkNIAsQmkLIbrkJj4/RFZFF9Qwm7QrALpGtnjZ0OgNTdnqFUd/UtkMKlgS/acYMab/
	0EkbiT+L0tsWOb45eA1QOZPuh16+mRf+agc8xColvWCbsdPfOZCsxuin2Q1wu+fWt6jXz9ysMZK
	0pVVDaJ450QqIF6JvsbQmLJJFcwKZkbXINLgMLZ3aCcQUrKnvoabm4EWAcVRL3R5BoAewoQgRlT
	K9SCy2/fMua0VEA7AnSwZJOe+ngRllRAWhponk4/KbU+6FApRvwEll/DeKEVHvB8fPTj1/QUe4k
	IPVTDr/T2bV5uq+JGg7EmH/K1zLfZ5OEo2x+bJAF/nNMSE6pKhp10DCUIYT8VvQbiV+cpnNyXb8
	i3dDzWfPo3WSiamyWjmd4FJuoW1cZiE687tkTtEBltlh9QMGpFBl2JVkKbgjz+Z8Ge03UYOqico
	ukrcq+vh/yie3LqYwWwmC/pKVa7SMOeshwqvCMEmD75reuRqEG/haOeEdvS8ijIAcjDYo1PP8bA
	48hA1u6YYYPKJ6LG7guyND4MiX7nqxeotkBG8ftGPt/y42A==
X-Received: by 2002:a05:6000:220a:b0:4ef:9836:2790 with SMTP id ffacd0b85a97d-4f00deef10amr26770325f8f.35.1798346786566;
        Sat, 26 Dec 2026 20:46:26 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (85-67-246-30.pool.digikabel.hu. [85.67.246.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm52219680f8f.9.2026.12.26.20.46.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 20:46:26 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	dri-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Abdur Rofik <rofikcoga@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v9 1/7] dt-bindings: arm: qcom: add LG V60 ThinQ 5G (timelm)
Date: Sun, 27 Dec 2026 05:46:17 +0100
Message-Id: <20261227044623.20952-2-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227044623.20952-1-rofikcoga@gmail.com>
References: <20261227044623.20952-1-rofikcoga@gmail.com>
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

