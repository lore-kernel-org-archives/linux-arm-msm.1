Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798012766;
	b=5H6pZwG0XTWzaaREMUT1sLRunI3fbLQHrNIFOUOTrAo7EvCECtBXJuIc5T65xpWT503F
	 M3zw2pwaw5zL01aMKCI/u5bPo7b/tYkgRz46rKZnAczlGbVotar5AOYr1lOXFQ1dhMEn1
	 bpCc6OY5cvNy2w4lQQrEiRUIt5w+5FGv/xnAMg5OB04DeSQju0k+xpIrNLmLYn+k0fqi3
	 3NigAYPQOl1WToJk4WTGwX521JiZu253zP3Vk/0pcaO7ltSEx3AVTQ/c/ZLrk7CnZq0Wy
	 nAUOCYMxCQ5p49+OtR+WtsS7sqJ30fY7pOodivU2GOTcEjR0faY9/YtOQIkGDk4Bwdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=z0Mf5vLxZvGi2ja9mpdE4NBX+s55eFRxS/GtW69hzF4=;
	b=Ln9fOYNLkCW5C86+dvKN3Z4VwDfQaiIRVzq7mVXMo2K6NXoGFwJj94s5Frx9VPkThT2z
	 z0Bcpbw2GhP0GfqDKKYGiL2WiLJfogM41Sv9IVUDNgw9RM29wqPrD09fLOCteLxoNUz9P
	 F5OeqMQKuIoc42F3l9RAo3aKwyQc66+syEEkq4JUEjracm8USBrC7H3C+Y+OlKtd8kGAw
	 OzsW9u1gSeFFW1wrlow9s45i0T6ggaIX748KnI5neZgke37B8Bbaf4dbIWJRlGZx2jNcW
	 WOwH9Eg0n5RzGPj7urulqe6w562ca9azmKnv/EkxSJ4i83K42Bzy9QrmixWVcrwPzAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J0f+oBR0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71D6F606A334
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 07:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71D6F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J0f+oBR0
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso3115661a12.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 23:59:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798012765; cv=none;
        d=google.com; s=arc-20260327;
        b=ll/v1D2fpg3pm9oCoQPl1SqPJByWMWGGhaYn9LteNvkAqhdwlEAaOPzRWwnJqkkwDZ
         G4RbVX7kva9sEn6aJl1sFT4wULV5W25jNYfP+Ws/41tfl513B8PlMqm7CLXhETmBIyIu
         zMc8ESe7Xy+Dd4mw6u/acKQ5aqBHgx11qXSGKfUG/jEkWdbV3sObzIoz50gjVb1nw/3z
         H27UylEk8uhyZ3QsQisE3Vgc4IWHqOpgNbCIsDqLkee0Whuzcm3jtMrBNqXqWuxbNpsh
         cnj7yRdWVjHl/DwP5NXciO21GCg9W3z8WExyZelL62cF0UJ5UhSU0CeVtYkZ+VtMVLZM
         RiWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=z0Mf5vLxZvGi2ja9mpdE4NBX+s55eFRxS/GtW69hzF4=;
        fh=NFahvjv1awfCdTky9QX9VyadtGNUQqwF2DsBg50rA1s=;
        b=Cxh4c+V+/94O3lecqZZ38CE/8sq3VCWurToniy5CTnO4FG1DYcNkDXGoPIWjyHROlB
         fcYAWnBVlPfN/gxOX9vuK9aU4f3xyhE70dX0gzq/B1/qijGeGLn1yjETCzNrHyrjoFTA
         W8dv75+ME/9Wr7I5bZQz2xNonBE4SjHU0ZgBJdkvWqFrl9J6Xfpg6kYYRbCWK76j2gci
         o/ODQAx2IwZxZ1SmP/GPPp6EsSs+My0wms3u/0SI5VwuKAOiuFU8GXmrkuiu33LuJgi/
         CTwxPuBh3t0vXqG0XZzNC7Hau0j3pRFNVR+Hnv+uU+FIp/85BY16+xx/J9SAzT2pfNk6
         OGLA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798012765; x=1798617565; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z0Mf5vLxZvGi2ja9mpdE4NBX+s55eFRxS/GtW69hzF4=;
        b=J0f+oBR0LoiUMQf6sQTtC4sGh2U7fPx2PdzmRRaVXbK/sKtYvxOGFDydIKkW+x/LVZ
         pFjK1kkGbaTl7ca/pCIK1gRkhssYAlqa1YOEt633R9HXAD7pNuGEAjFyw0tquzKsbq/1
         T+Wyq0FF2bOC8sgvcZbIAbGnQL2aHPMBtO9Wb330N/ZO6DW+QZGjPoVNi/BcbCOuN/bp
         GPtqwWTdh8qSulZQX7ygwlIWGhQECM7JqaKEwrviL11ARr7lvjZ7wPkuCwKFGg81qEhe
         GL2sAFyT4AHF+URIojaESKoqtqJiwPgj5zYJCC4sPgvA3z8ioxfz9WuFu/ZTaRP+l21m
         ps9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798012765; x=1798617565;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z0Mf5vLxZvGi2ja9mpdE4NBX+s55eFRxS/GtW69hzF4=;
        b=AfBjgEPhobLaB7X3goJHHNXy+7nifw7jJG/emAC8xuFWuw84VTd8n79+xwQ1deIU6A
         G2C7sGIYFkB3hN4qYG0v0MWFryN62jBczlWLTem7UpQkg5dV2rJWAcVawxSdtp4lLdRA
         /uz2XrNhPe1gUoqFREV+O2CHnkQGDZ210V19pEUn4LJmwNXDAnJZXGZ7kuXI0WxEV5VJ
         ttVtYKjNs0fvQAlmBF4i++4i1amJGmiWoP9kfMjIkaSS5Yvaa5VY/tt5ad3H90/n0IfQ
         suF3QBjYO/s5GMtGiQX8ufZb5rzgt487G/dWaDctiGizZpL+BlEyFUCNdGiLpTl2Prlz
         S/5g==
X-Forwarded-Encrypted: i=1; AL+hErHjmH0etgXYo+iSI3zPNFSXom+FAbnEiyLQJkpxKepz3LeV6xpoGcRGd+Q6R9fp/QL3C9FUl8w8NcAqx11f@vger.kernel.org
X-Gm-Message-State: AB4q+uFbh+3XuYEUfytz4K82uztLxjyGMzK3OkE2NJzhDFbDr3afZpJB
	tsUvarxU+bx9lQtBDQvDN62FiWt83ejVybB5VuXAE/lTNUvEzUN9U26+oyhjqhcu7HzsdFVzBwI
	4ZKpCgwKSdzNuWx524wCZv5b+JlBa2gA=
X-Gm-Gg: AZFdTZfHinOI5EAg6Hn9YnPYiETn2/qeFdaGYjcezwISrTQMtkJwUFO0/Ehj0QfnMT2
	gisMF7Y/5H0pkflAiULLDf/5M8qtWviUUvQMNZL6wv8ssmKJA231tekxlPhg6PMzs2uW3E2L4Ly
	yviCNWHs3hC/YSGRG7QDKitQFDl3hvDqBKkimaTdrLkcJ171wswhrJR6lHoJ+VpVPlL0GSf1PS3
	RrxkqlPhWPmPhRwk3RY75GXYIX3gzQOOxjIaVZ+lNmPSivg+wqJlqQFIldlDyyuoR4PZ9H8oDxk
	zsJSdggi73LHWLVUn3ghJozbDdxK4mzCwzFazVEPajSzetNQfmp6PwC9fqUTc6hJTy1Uh4JKYpG
	98ZTj3J7ZgXuEbviPM6Lp0O62F6+Lk/oPEjrGGdNmnuVNgk4EKz1YqujWr4FunStPE3bChTncZa
	wdS5YuUwzq+jrlltRNpmj+/RISikGR/MtJSyVPR8UpEy3QPws2eb+eELgVAxP/NtFUAiQQZ1PXX
	ury+PVBS0smrDdNRvn4IvwTkTsWR2hI/+UtFZwCj0E/X4DpRoWo+LTwE+0neNjQZe6MHfB3uGh0
	dQpjgQ==
X-Received: by 2002:a17:906:9c93:b0:c51:34ae:dd7 with SMTP id
 a640c23a62f3a-c59e12c0d32mr401373066b.17.1798012764801; Tue, 22 Dec 2026
 23:59:24 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 23 Dec 2026 16:59:23 +0900
From: Coldboot48 <fpestudios48@gmail.com>
In-Reply-To: <CAKtGcbngxnS2k73hFMZHUgFivpVanCuvx8+680tQrdMogqEkCQ@mail.gmail.com>
References: <CAKtGcbngxnS2k73hFMZHUgFivpVanCuvx8+680tQrdMogqEkCQ@mail.gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 16:59:23 +0900
X-Gm-Features: Aa3M54rop9fwlkYiw2uarICdM1sozkjB0anuRTGFdDXbocYXnqPCgwgXDqkWbeo
Message-ID: <CAKtGcbmKm4DYM48uySXtKws_LEYzSQsgRoDYZ6VGrCj6aBff+g@mail.gmail.com>
Subject: [PATCH v3 1/2] dt-bindings: soc: qcom: pmic-glink: add OnePlus salami compatible
To: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sebastian Reichel <sre@kernel.org>
Cc: Aditya Choudhury <mail@inferno0230.in>, Abel Vesa <abelvesa@kernel.org>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Document the board-specific PMIC GLINK compatible for the OnePlus 11
(SM8550, salami). It selects the OPLUS OTG VBUS quirk in qcom_battmgr.

Signed-off-by: Coldboot48 <fpestudios48@gmail.com>
---
 Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
b/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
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
