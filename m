Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499303;
	b=aSiYf93vss4VXTmTOBjGjswyMBYCmDMzwwXpaeTlyZa+7ASPC19/qZcfkCoCQeXUKCRW
	 piqu3NTyBzoItTYBABXNM9/Ey5QWH0KFNbhY5i7WDDtHQ15EvwpEUNHqBD7+fOtW1XSbm
	 /gl9aDlVlqwb1QaFSaVpqS72T5H9b2ZCPK8iraiWOxYN4nJOOR+BuimCR2hdFHcF2Mybg
	 dmTpmtLFUmDUj1zeN44M06Q4tSV7SUSPGecHGGBYFLEejIEFpKqGWtVddyDvJxBlnav69
	 SOaV79mJESQ/KuRmWD7fUMvgwXxOJEo/5WhEjd+/zExx+hviBMRlekkIAaBYYTdakeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=p1zZDVd6YTRANVhDdV7ds7TH5mSOA5YdtDuLBJTOfog=;
	b=l2QL4/bi0ACH4BOE36Us1kxggE9mV0YsZ+XNkhjMnwaeRD5SxM4+ftkGwFWqMPXjI8pm
	 o+x4nP1PvXZliT23ZWSrOywMTAqIlbKqz/JNCF1Nh+4bh4FqnwPafIJmN+xyQgooVFNV8
	 hQo81Uv3t1BZn7IWPQmnRxS9hzXFYZ/sFupnESZVF3TRFDUOnd3/Is24eBNnxbUVCsq9T
	 +djcNaaTCnJeqJhpLhiQ9FUeP5TtOZuYkxXWsTxihenPtXiAFlIHplxxU20xzPU96WSnQ
	 51ApUKe39zWsmjzAD9kgNJgJhxghEkicg6n8dqKnJ+Se0mw60WI+oUDRKBpDJkO4Wqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="TBLhJ/kS";
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 080AF606A332
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:21:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 080AF606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TBLhJ/kS
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5336a723adso82243566b.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 01:21:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797499301; x=1798104101; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p1zZDVd6YTRANVhDdV7ds7TH5mSOA5YdtDuLBJTOfog=;
        b=TBLhJ/kS/fVFWkVL9EuGyULvq395D7QcQubtCS/PoIUbL4Yt45Lr6fGDsFbfG0xg6p
         GWtwP7LbaTjBcqIRMtnnCVUqbL2yL0FwomKKyHmpGxS+xrhqjSpm1RXpOs27a558VJEt
         z37vsPyIL9SUCF9fAMrLFXVOIKE4M4r2YmCxoqSCjlq+aAcCH4W2pCwflUMh735eJQ+U
         nj6E4qkBLyK4QT42sud7QEiNL7VKDFfwJI+xKJ6oylwb9H1AKxpd/QfI2p64K2br7F9f
         b7tAc4aTD7kPD1gsp9S8U2CmX2T0fth+kIaJ9PKGmIoLev6wmT73uUSDJSJJFuPpfPNS
         heFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499301; x=1798104101;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p1zZDVd6YTRANVhDdV7ds7TH5mSOA5YdtDuLBJTOfog=;
        b=kDafr8SGNDe95qFPhSZX6rX0Ien4AOCsKYhlLTEd3NXJ12rrEojJCW0HHSMs9JXfNw
         JVMW4s12ah2tvhIUMCg1LQNiHXNOx1sMx2c4GTw291sgyxz0ex3Vvp0cdAV+VNW+h6mQ
         5ugATW36Ywu4WrX7z3ywpzBq10AmAi1LZfTgA9O244vNSCuuTJ8YuOZCiMy3cjlIa7G3
         Uhmoce0c4nJ2XxsjIMznF2KNpEANu6xFsPjlBEWXMK986M1nWTLak8naU8uuPhVuwm/f
         ifwEf6we4vFuT0MupBKx7N2sPaXhn6NWX+BcsOs441vmOIdoyQFRSKm7a1iceVe0dbgc
         rOVw==
X-Forwarded-Encrypted: i=1; AL+hErF9RbliFbXnUD6cg9z/M+UI0oocTdYE6FdnlEaHI422diOmDo1lWJ8jnAtPXF8lAKMynu3JnqNUCW/Z0dA7@vger.kernel.org
X-Gm-Message-State: AB4q+uEpINJnoOSzNjVowqZtbJSAWpInRbgHztAQE8sK6SEQntoEddU3
	at8oxt82KD3Y1CyZD85nB9RuHimWV/ImWtqbioJc5biTNDAcu0gQ0regMtA75EtHAW0=
X-Gm-Gg: AZFdTZdj+hxG0Pse5sLulfAZ21QqVSqQHO7zCpOnyfvbHbOnH1exVUmczVSc0RNIc7l
	aKzM3BUFO0g8DEoUjoud1eLXAtb+wvEeTbc+iB+kdyCBEJ//jAWlFdak6gzqc8TtGoh+U8wuzdy
	+NbhaRR/e1fpqlI4a9xNy6yEhy/lDgdMx69lLX4MSqTMEnPO6vP99LnVGIHgHCVBM2w90KQzYKR
	Ls6ymIRW4k1yXz9U930PKgsvidlQnwtnU5HngYJejZO3VKsHQxunefTLUSgWBMM78443vY1kthP
	lP8Fel51Mqnfozsfjyd88IdBAoMwwbQ437Sd+AGE6pCCp0XCkhRAg5Qk3Ig2CrqTZE1OehvIrYt
	pLWLhFGFi+HqSM3w314wytN7bI3Jq6CHQOnKxiBuGqMieoFzJT2FwFjB34a0YoX9dAC8+dSnx67
	9wRkv3MCZZeJA0KTSjrS4cbpy75EkOIYAjURuz8QDyne5FziBWLj2Yut0md3fFLXpTrSkqqbZMJ
	c55PUEjEAlEtV9VCp51tyEVQJgcvRE1wsxXFLbfuu3ycbRWGPnInhJMFYnJXLcQsKXOfW+GcDqt
	ANJ7BgNussQzXhvVrZh/9fzUHIpssJECmaApdv7W+/MTS977uLM6QjoR2AjhuibjGnXai3I=
X-Received: by 2002:a17:906:c102:b0:c55:6817:dd2f with SMTP id a640c23a62f3a-c56a359fa7dmr81898766b.17.1797499301308;
        Thu, 17 Dec 2026 01:21:41 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c573sm11576152f8f.22.2026.12.17.01.21.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:21:41 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 17 Dec 2026 10:21:30 +0100
Subject: [PATCH v2 06/15] ASoC: dt-bindings: qcom,lpass-tx-macro: restore
 the sc7280 clocks constraint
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
Message-Id: <20261217-topic-sm8650-lpass-cpu-fixes-v2-6-e7923adc2ccc@linaro.org>
References: <20261217-topic-sm8650-lpass-cpu-fixes-v2-0-e7923adc2ccc@linaro.org>
In-Reply-To: <20261217-topic-sm8650-lpass-cpu-fixes-v2-0-e7923adc2ccc@linaro.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Kenneth Westfield <quic_kwestfie@quicinc.com>, 
 Banajit Goswami <quic_bgoswami@quicinc.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Srinivasa Rao <srivasam@codeaurora.org>, 
 V Sujith Kumar Reddy <vsujithk@codeaurora.org>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1314;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=HtYtDg7TTIL2VicHu6/eMH0F1AuBMuY3yfH91FZFL/k=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrI6maMYxRFjlEryehrNrdwqV1sPcROiUuW6y17HSE
 5hf33MqJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayOpmgAKCRB33NvayMhJ0Vh9D/
 4x+MOR3Jv9KjQvtJkoRTkQfCcZN2f04K5z/JS742SBwydRbjMCkI4iyqoMr90hJOX/aLzL4vTvl9Sp
 LDwOnPsSltKkDJ3j2eSu3C33qXZFvm5Q8y+b8esHQO49g329U9AaCbdwuzY6c1k+rfc90dZ/TRq5Y2
 4hjS5sD16MYC0g/9ead55FRnySjr6Pmnyag2n/OaAiddLbex/b0wzlWbrs8o1n5y+IKCfhsLzC6K9b
 iP0x3gf458IiYrZdjdFw6Mun8+k46tH12yKMMhhP5+l6ZSc1lJLBY+tHd+lc4QHw9feQ4bPY7nn4gB
 X9FMyx0CZ3CGCLIqClFXdRNtNLlJynYHuVMihBGT3DSpNaIv5rT/oKry45/nL7D5U2epRv1ABxTDcU
 G8gPfJHF5Z4OBTYywcs6d0kXEI/9RWsf0t5scU7Smscnasj+Mo9W8GpCDorHIPfoaAROg8NkkLnTHm
 yRPI3rfD6kgeVI84zau2ZpgsyLioGSzcYrnpInOosI6sSC4yEPLaUogvkWXPn61dy39+WCnYxJTU87
 3KHm1DWOrCaTN7k6oEZU/xCngYBldgNnSkTKEySd287I+8FbXEyQGp/uOpS0IqxHCLi7uQjmVBMvq8
 ZAZpcd/oBwuKfDwfpeZ3EggzSiCouQS11yQzpvFky4W8FT4RVxFWRS4RZ30g==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The top-level clocks minItems was lowered to 2 for the ADSP bypass
platforms, but the qcom,sc7280-lpass-tx-macro branch has no clocks
constraint and inherits the relaxed top-level one, while it requires at
least the mclk, npl and fsgen clocks.

Restore the previous 3 to 5 clocks constraint for sc7280.

Fixes: b0f98a56506f ("ASoC: dt-bindings: qcom,lpass-*-macro: document less clock when ADSP is not used")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-250176@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
index 666741e5869e..f399173f4164 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
@@ -83,6 +83,9 @@ allOf:
             - qcom,sc7280-lpass-tx-macro
     then:
       properties:
+        clocks:
+          minItems: 3
+          maxItems: 5
         clock-names:
           oneOf:
             - items:   # for ADSP based platforms

-- 
2.34.1

