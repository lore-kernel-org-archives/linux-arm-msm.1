Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912498;
	b=vi5O65fJA63F9dDI8powB6XRY3Xjq1K308vQdlVDuECrmUwo4D9IxMulj2xoq1eJvkMi
	 S8RgM9Rgx9Z7pDfq26LhaueNxmTkC8tqyTpdNIluUAq8mRwOLP2C7SFYgIZ7Auba4Yui8
	 n3s/9Yg+qpz9DQ7yXzHiSoFz+lm8UKV9BwHcpaEIBqeF4bg65TPBGhIZIzOan84h5wePC
	 pseYo+ZHnGywQJcfY1i9mSpru5JrDhd4Fd1lmGOFW5+8mcHpNLPsqWd4Os0cVPY9c279f
	 Ifb6zjZ5Aaq2LX7cSi2gDEaubExJIf/jWIbm5lpJEy5n8LkPXBI45Ge34HtV4/aFIBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=C+FB9qQkQiUEgrB6mLd+Jt7nEklo5eLW/2uiK/Xel+Q=;
	b=nEI6GV+cFKqSduFOXw1MLaLGf+7sYfntRBXlcpqoJFyrtNuaq3FJ/PKUvmZs8lDIhd3R
	 XeJN1BfBLApX3aG6hZ5FTX+LCrB/tpdQBj3PlAoAO+Tpml9cYJjBunyBW1EOkdXFwI2PD
	 COrxwRflAn7wtEUoih81M3YUiNjssIPyD5jlAw+Z0vsdDDFPBP82ANV+P9G39t2btq16Y
	 cNHSYkTyZfCjRbRLBm0JoXLqiKM15FAJMBje4RMfi+wEMubYjyL2gALu76P0LoiJAkC1g
	 at9N18BZKa85snmBVgzriAlVEb96QXSz9FkoRQ33d48hSrddKQQUjPgxSFM0/tRXg7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+QjHNyo;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E3CD606A33F
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:21:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E3CD606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+QjHNyo
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so6779265e9.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 06:21:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912497; x=1797517297; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C+FB9qQkQiUEgrB6mLd+Jt7nEklo5eLW/2uiK/Xel+Q=;
        b=C+QjHNyoXam4LYs0FO2Zz+LZircCytaTaE2eqRtWcWWDe6UGePyWLmrjiZIutbP4/Q
         95gaxWcDIAFJa+o62GGMlHPlhUYtKZfpvPUghUvBsR0RC81s2lP2M0DBIDdK6hzsYf94
         QEt9ffc5qhkV6A2rsuZO4mu8KXf3+lqMEhGHeaj0u1nnFzlNfLqJP2VrE0OZZ2L9Xs+z
         3hRDnEVgrazomrMzF9EN8SzrVtRxlZDWb7Y5oAJeaEOiUj3FOwJmF4z6S6kXxlGuys5R
         hj1z6afLZFJG7wulFd46CjhuCQEdxWcAN2TZ3TP4y6jf1SOsVC9Yf6fInokeSfQL3aa3
         zEHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912497; x=1797517297;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C+FB9qQkQiUEgrB6mLd+Jt7nEklo5eLW/2uiK/Xel+Q=;
        b=GlrSo2NYyF9aJLdh2OJib/+oL39+WfOf6Ds6bklE+eBFRfelcjFKv0+LD+U00HYT1g
         zSGaILezA07t5VR1boGVDj2+DwV8izJVcW8kVnHFrSwQuGVsIC7ygP6EcPUtvWIzFR5/
         lrkitfZgjASEomg+uU8PDkHmTaxrWE3fdoWRrO1crMOno1hlggnKFy4KBRSQi8gTmPlD
         J9xcJp1emQoKtPf+pSlHVCabXVm7ur4bu/cdbR+2WF0I5C25BXRfk8DXxIV98gR8s0s2
         Pikt/ER60/3QPUbKL+Pp2B5raKUFeki+p3iRvsHwaappoZumTMMrJRHLuHT8KLLGEC2e
         P98Q==
X-Gm-Message-State: APuU4Z8NyftdljJkV0IsckdDyM7uqxYiuR/ul4e7x7hsWGnyb6uZUy03
	J+Vt54lAbyM/x7f2azc+5ezLDTG1GNGRJf2Pr5WeOwT+PFSC56BH5kcm
X-Gm-Gg: AZFdTZeUdixj3L/U/vv7ElUdA68Hs1fRhd+lGYxP0Uel1tZcYiDf81tCUcTQGf2POEP
	Pdbp5xY9UVhY6g0h60I6c3kQXho/2OMuuz6eU+LV8FlltTbi3yZSABU0FtG8hQTflI9mW/rO5Im
	LgHs8HPVo3dmL/VyhjQKW56Vja7/WEWOx8eLmub/y5Ve1PMocDK+cuHH6JrE3/QUQUSFHD5UoRl
	RH1Aq+0RZ3kZVPbvH6TQ38shXaW6OPeBq6VJldHP9z6Mi6WQT4eU3i405TVfN6U33Fy/HuP/WS0
	JD6O0wZHgFWfPtlBRUmTPYD83CSZo8kuCro3bRtOCMhTbxSERQhvUHPeqsQnK1vEI75oTrldAsd
	fzxF+2zmP65QH3unpCB4vxd6RACZH1nfXM4OrktjgPI51OJF8U27408aU1F8sxpw2Mbfk/tJa+5
	D6Y1zEnjtiUG6Izy/hb6eLuSDQyZrdXkSXDRalcCKqEC+wM3/2JU/Hd50lkTA3IoeNJ82zlCdyE
	hqJ/YFV69HvhQ+IgpBG10AH2sjQTlULZG+LkTUxTFEO198Q/C7ypmHUld8Saj9di38I0Fcbt3jl
	6Aq6/kkI7VoBp/K9qMLTvUBYN+9RTD+07U8nm1vpMwlZpZazoJoGsekAQKDdlZO9Bl5D8zUn53N
	Z2yy1d7Q1KW2sRxWSUFfftQ==
X-Received: by 2002:a05:600c:8107:b0:4bb:aa4f:c022 with SMTP id 5b1f17b1804b1-4bc0eccb770mr115312895e9.2.1796912496658;
        Thu, 10 Dec 2026 06:21:36 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:36 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:46 +0000
Subject: [PATCH v5 06/10] dt-bindings: crypto: qcom,inline-crypto-engine:
 Add Halliday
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
Message-Id: <20261210-halliday-dts-v5-6-43cdd5b695dd@gmail.com>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
In-Reply-To: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-crypto@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=1025;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=Gx6+oorRYQxdJ88+wpQwCGVo7rFRDE93IJC+jVTJI3c=;
 b=vHyrGsk8Xs5lXX4jMu9nh5UixIweBLHnMc7a5tiyvLVlsp/HQWXzPE+Xg5c0XnR2vmx9cttVU
 EQnauaOZ+8kB8pyGeG1XUdUJooBllDvU0xQYYE6QdPLUS2OdrrkToME
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Inline Crypto Engine on the Qualcomm Halliday SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml b/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
index 51068bfc7af6..233edc9afcd5 100644
--- a/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
+++ b/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
@@ -15,6 +15,7 @@ properties:
       - enum:
           - qcom,eliza-inline-crypto-engine
           - qcom,glymur-inline-crypto-engine
+          - qcom,halliday-inline-crypto-engine
           - qcom,hawi-inline-crypto-engine
           - qcom,ipq5210-inline-crypto-engine
           - qcom,ipq5424-inline-crypto-engine

-- 
2.56.1

