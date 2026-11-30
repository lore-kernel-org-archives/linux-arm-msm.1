Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001624;
	b=bSkRMmOyTZKEwXxsKjfAz1QdyUlFVVWJr3d5J69R4ibHB54yKJEdJGTpflayLFvMsy/y
	 3ZH7L56F5Xw3BTXrCiZXNfT7YifQt8XGUanyP+fw64WweulCoMxlPPi/EPkaXJiUBN1r6
	 xXuCvviE5+zLMx+xXhSNDsayD915ic3c/aUyRpbJq+QSz7XnEEBxz47ytNHb/zvuiRNyW
	 ay5DvCtp4vXIY6kDHc3QfHhzWXQCGEDPnWg8LhvCQG6ilU9yYAPhpXmf2LdJKjBD/yLUS
	 sIhhSvxEtfWlb57C2XDd1PS8HAYiCCHcDBf2yLD55LMfaAUFqN6C+hG056/VMXPDLjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7YWcmZZMPUpVFSn5LkuQemPfGGdx5AItvutnCkR2t9s=;
	b=GVsKpR0cb8a2HKyB4SyQRHaQWXinj+PYV5k1zfMhl2pWxsl7ZuKfNGiml+QXXdx9UBYw
	 fSgzh53G6byj0oq11tpR6VHIs0w4LM/jOfcGvA+8mw+EqWpjEl867pKH8ZylqcueKTOlU
	 us6Ar6f2YabtfdcRpGhLdLsuNpfhyMLllbB8N0HJ2B/1bDWx9h+tL0BUOXjUIEP1bD9d/
	 kHf4/2CH3p24FJBryKeqpku7jxX35iYgPQeIbYUyjmoIX7EEDZqSSLe1bjUPmnr2FFR1s
	 glOJTz3BdRRahKw0/1L1f4SXDKlBsamCUG8NXDDZvCsvhECDawvNY3q4lc4yGkIKC/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uhpesQ2R;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1393F606A325
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 01:20:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1393F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uhpesQ2R
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4aa5833c263so9595988f8f.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 17:20:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796001622; x=1796606422; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7YWcmZZMPUpVFSn5LkuQemPfGGdx5AItvutnCkR2t9s=;
        b=uhpesQ2RsjrrGoyf/csbC6QHOpF4JL/xSgwkQAvJkGXUe/dQolhYGH7/VXWAiTBu0Z
         xO38OxQJBEPU4uKp2sD+hsGa+CkzPYXRgGzWmUuaIC6lEyAFZo6jFmVqwkVqhi/j9XA+
         LFdWaleXDzj+fbdE7tPXpIjxuK6uv3bPTNJ606+HqZ95bD4mWCHm+n8SZwKeJ8r4MYfJ
         g/HziakYQKHqUaLXQ7eUMzTYJ0GihO+YdYFHj6ny50EVRc3EWATUdqeD1tYsqsiaiGg5
         oKjNkCGZOs6fUV6QE/rZn9HvKzYALxfuz3BuO6fO4Wx/pkahpry0x60PijJwJr17gytr
         iMTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001622; x=1796606422;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7YWcmZZMPUpVFSn5LkuQemPfGGdx5AItvutnCkR2t9s=;
        b=qARzGo4x2I3K4LXGqYJPLZy63VF2vwUCP+sajM0n2YQ9mlV0ORWUfLsenF6XjiPpzp
         vt/yBeRMNwP76cI23PPeUZu1z8cYykCL+33Wc8V0vauAUMRIAcmNqRaVh28ro8ApQhny
         Fm+SOMcIty+PAWkD3e6RCC759sDP/a/8x77fknQ6sD1ofUplpAUsU03NjIYKQqJmNK8A
         UKo2li1S3GDSAOQcDPQIKKF/3Fqi8tA3YBObIS+czlt+lGDbroFP7uhuLu1qpRjO6keI
         UllN65z7zVv+ZH8C0zMYdcaMYUjfu0P+NwrhL87LoXHaGMK9Cu7XMPozDSW0mz7pX3vU
         pTMg==
X-Forwarded-Encrypted: i=1; AL+hErFINO2Lma/rY0oE3eN0NVGWrSPsmxQfU3iwuTBk/UB9+xhhojUeXvY1GFbWLDdmWNGds7NAHDjbyEwXIMby@vger.kernel.org
X-Gm-Message-State: APuU4Z9pHz/7wX7P2YcYIFeR7sx82ZqBZb99A9VzzjgV7BL5wSvdG545
	vihFyy55BWrO0+yeU5EdxvorXjfyyY/fLxoppjXYkxTSbHr/xykxtrA=
X-Gm-Gg: AZFdTZd6L4vRkGsIoSJYKeOG9JMU18c31LOIUi+ijpZ+/c/A8D7PFc+0x4RbKdP6aQW
	9raxdZIxWolhvYQVmJ3WgXybeNbYkp6QqsxHQ1RSN6A/i2tU8yxlVPXmieIXbw7mcTVRA1MV7x5
	1Zab+rD8E7AudDKT8jj6zyWDDDsS83m63NH8HsW52jyAwcDptCZ/HdWudFvZQM/woD8gIfA/BQ7
	b047bpGU99uiCcZgsq2n+3pgC7+ygTHkFvtedFvWfaWgAKUzVm5EqQnZeod0RXv5+tGVj5VFCNV
	TOMpGkbS49aLIXtXhK9vI2lAAOrrTgdNG8ZuNS5J4+2n+UL6IG7tJiEOrSggnHpvlM+7SH525rT
	sCuht5SfrKje7S/J7dmASQ9IvlB6rWkrtbzUDwkiRuLERFxHG1O0yrhqP4M8724+4fTVKU8PGcW
	7weqdVnhzAiNKdZJ4Ax+eN7aX1R47ioH7qB9xv2I1D0kzd8AusHonWy0QR/dM0iy/VmMUUoh07D
	lCvwCTkuQ8ovNaNZauHEzgbP+Lpa4BMA/NtqejTyclgZ5hM8g+qcXoe6iNau70S0TIzvySINBv7
	BhG5RDYH7Xv9F9385p8qzYnKibqu0VLBuTJ2WDIKoTkWbprZkFyu+FEUB+/B6/y53lmNuNnDDx0
	UAsIi1IIs6oezz+2X/gp5
X-Received: by 2002:a05:600c:1c08:b0:4bb:7757:fe6d with SMTP id 5b1f17b1804b1-4bb88804c5fmr792383795e9.11.1796001622384;
        Sun, 29 Nov 2026 17:20:22 -0800 (PST)
Received: from h7015t.. ([193.207.232.28])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853368d3sm860513975e9.1.2026.11.29.17.20.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 17:20:22 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH 1/3] ASoC: dt-bindings: qcom,sm8250: add arduino,monza-sndcard compatible
Date: Mon, 30 Nov 2026 02:20:12 +0100
Message-Id: <20261130012014.181326-2-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130012014.181326-1-gianfranco.mariotti94@gmail.com>
References: <20261130012014.181326-1-gianfranco.mariotti94@gmail.com>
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

Arduino VENTUNO Q (Monza) uses a board-specific MAX98091 analog audio
topology that should not be tied to the generic "qcom,qcs8275-sndcard"
compatible shared by other QCS8275 boards such as Monaco EVK.

Add "arduino,monza-sndcard" with "qcom,qcs8275-sndcard" as fallback so
the Monza sound card can match its own board configuration while keeping
forward and backward Device Tree compatibility.

Fixes: 4ba2678ad03e ("ASoC: qcom: sc8280xp: add monaco/monza controls for qcs8275")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 Documentation/devicetree/bindings/sound/qcom,sm8250.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml b/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
index e2e3fc99e6d9..dadefd41ae8b 100644
--- a/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
@@ -16,6 +16,9 @@ description:
 properties:
   compatible:
     oneOf:
+      - items:
+          - const: arduino,monza-sndcard
+          - const: qcom,qcs8275-sndcard
       - items:
           - enum:
               - lenovo,yoga-c630-sndcard
-- 
2.34.1

