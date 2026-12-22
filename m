Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797915137;
	b=Mmq46/bJObA9hCp24fxYvvaPTsMbh68Qfy6KhLMO/SrrmPaIVzvMEjhYc688pqFQRALB
	 e1dUDOshFRVUEcwn0gj4px26bkza5mwc6fGucODT0A47IaC+CHG99qB4f+TG1NircTYUr
	 RZvy/zJqzo+1UZ4I5Vrk1zvRAEU+jQ+Wede5kldhqGPJj4Crri7an0jDWhOl0DhnvHXyW
	 /Blmxe/AOmuzFnQwFpJ9muXVv2Khwyk6RnQuXIFmV+1maLw2cBU4/8r/sjcPT/4ddTZLv
	 Ikq3xKF3jgbQJ89R4E5vHW1Gv8hJwJ+9FG4iXosw/ZN2YtcaBgvOywmEj+NN+BuHY+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797915137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=1d0mm+s+yvIi+Mz9KkyXEhLEeLWkrcfjEcq+QLefGng=;
	b=MkN4sDsdi2Qo104MdojW4phYxjKwOy0E/tllu8jt/GlGBu3LTwGbgPEI5vg9V6Srsgl4
	 yyiKtYsxGUuAGTKJWlrqWMzqVhb2VkTPJikcU8yIflkjKg7HUJK4y9UiVU798fyQWNyYv
	 qu4HKT6GiVnJNS/JRSbKRX9eSk8BkRP6HIHhmOaVU5PSr1iunCPO+QUWJS+cYp/wnJ2uQ
	 8WtQJLpjN2Yqat2RmfZFeLAOQFfw3mqQw6RQWVGlqI0WufgGsl31vX+ReFHymzJt7Lh7/
	 u6OLPQjBclk+iFWeXiqjPKVg+IjPf1OIvM9C7dHtdqpDo7OKZBwgs7YkVwFgrQyvIUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z8an1zqd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA1F606A336
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 04:52:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEA1F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z8an1zqd
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6d2903075dbso304682a12.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 20:52:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797915135; cv=none;
        d=google.com; s=arc-20260327;
        b=YVAZUkQ5KW4inVgux5cBe8TUWRcVz1vHwdSlwCchvodJ86wiiHQ0pQ/170I5Usv3YH
         C0/7fK72zG9KrJP6HHUEz0HQw7NnJ9LDiJEDXVpIDtOEtl2m1p60WoBAg6OjF+FC70YF
         +TRfdVjuZGwh99QDNOUobxpA19zJWrhTg3sYF1CzCRpHX4/LrCEicZdhEWszRQVZ6FBj
         iZottrr3sSfIxOu6H/ttNYPI0lfEIInrd7NkZhjknKAP0EoOOnqejVYIOjg1j4ZHb3Kk
         9GZzzvnEkqbVe+iGoW/GIt70HwSzucVwo1FCIchY7urLbqKSz0/+z06gHcayXI395hm4
         W8rg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=1d0mm+s+yvIi+Mz9KkyXEhLEeLWkrcfjEcq+QLefGng=;
        fh=KZbuCnsPq5H5M7DL7ExMhEiYgbhn/b6Z33JQKibkB6w=;
        b=sKWds0+tspUMgewo657gADMiJ5Vm1JDbp7sXNKJadyVky4bdGv8gKm2stsZ25NgB67
         BgrZ8UT35u53crbN/O44ZYW4d1d2CUN3m7wAPPTsUcRdVjfsk+MRF8tm+ecuerp7gG08
         kglQPFcrCvmM762Bb7saH8g9zYl3N/r1M7IcvQsmmu3fwzPSdoTdTfoSBFCzAr6VvOUI
         rntTnp/N+kKyHLhL07ukiWaqy35wgFaTb8uQ5fo6Lrn1od66HUXehnv2IqTKsp9cUmkl
         l07gmaJcBkC+Eq/6prCf2c0VXOvJlOZaEN9yKLOoynJvI+UWJ3HeaQ+qNdEiiHOMrajG
         +Usg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797915135; x=1798519935; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1d0mm+s+yvIi+Mz9KkyXEhLEeLWkrcfjEcq+QLefGng=;
        b=z8an1zqdfuFEPTWxoYk0/I1OMGNOneKVTBo8twoaRkZ3JcWNcAO7uJEYqmrn+w/xhO
         a9bamtQON9lYpIAMTqs39NlPl1iA8iG4LKI6evHDf3qF8P/Y+ha7bs0VfgUV1/i+610M
         9Ete+LrnOPsfsR1JYhiL9J04jyoXvFR5Ej8yDa7eny3EZLq90JrHfarOaly6gTjGqdK4
         zo5jd1LpIWHthixlCHaP9gIl9tFIBn8FyT0GjwKOPH/MQw/0Iwze6cgTXfGng9cBDBoP
         u+hvU3n+1vPDkbddvxMjfIiN20gMai/oM8JC1wFg5FqOZ6FecVSwlUqfcihe9K4Lx6BE
         w3YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797915135; x=1798519935;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1d0mm+s+yvIi+Mz9KkyXEhLEeLWkrcfjEcq+QLefGng=;
        b=MHI8ZI8w/66kx6Msr7gzyrTuNE3zxt7NLDQYy8lcYnhZi9Nu2SIXla/1FiOWupQ/ai
         1W0BHm+xDhT1JRQobNruYbXrvpuP0gqkl8uUo7is84LzQAw7wh4v2ETSLPZXPKnALrO3
         RNHFq/e13EzjaVaoN/v2jS5HihBNXsyH5yDqvvW9r/fAf0ML+1Ve20cRBMNnQty1oLKC
         VIrXwHnLrIbVUXvUtPdztUsDTV+umxG34dkaf0+ADSot1DNzywL2DCdwvkGj3BGenkSg
         ozwxFKmFu5nQW5goqX+efpHY+iObp+O5mXKBdi6mHmr4XunG2LsKsDtXzKqUIu2p54aB
         +HHA==
X-Forwarded-Encrypted: i=1; AL+hErFXUqHLdGsUjJhjrmw2Yt2VimXD3Pjyqyg8FGePKnKE8KQqCx4z5KDFCFkOjFUbZsuCvlwE+ZwiGNbZfbWR@vger.kernel.org
X-Gm-Message-State: AB4q+uHfJh3XD3wJcdEhbXlVcrNkMR5PLryG6oGdlVHyUGBJD9kKOCOU
	DMhB3o6wd5UiVXnXGYtTdsuEykTvPukJOZS6QRolrudABFIAYhxUZGYtZQyIjV/Gg7JT0Kxpi1+
	cwX3vvC1m0AKyUihH5vYbziIIZmDFt+Y=
X-Gm-Gg: AZFdTZdOLEA7q7OlgZM9EktE4jD1PAeYCK19TUfHetCKfWi5X7VjneWQawydRPX2L8z
	vDhADgZTYQA5qdCAUq2+2i2qiVqCVN97toACVVmuJpgabjyuYKCAKSraAMkIO7rt8B2KLMrtozc
	8DL2vkJhN6AVLPBgUnBPTKbVc19RrGblNoQbo6X3sUPUM+cq9OdwdLJ3ls2BmDhjAQD8GhjBYay
	fvWoNYIpJBMDTa1ggV5JJReFVFcfMyAh4zpACbxOtok1Jh1i8bn+Ptv3Edt4fb8vb7QHYvKR/Jn
	KqaoqK393UIke67uc38reCdoJ/yDPxju3DzPsY4L5WfXvg5FE1gLen6dVRElDcyTVtE5ncoNRIr
	D17PbkaK/40n2A1gUqP2Gk2oPCJlUiyrYKmhrUbqo8jakbRYQvqbPIxh1HlQ4RcK13vfT4gQdyB
	B4eVafPmLiW9rp8Ua8+7hgUE5mxeAVwcqoG187pop7q2tTNwafpfmXjxvSnfS7b7i+8pDzmImVq
	hUjdYnBCWH3GEfwlQ/YFlbuaFARuvLj6qTs2DNLB3GU11kWB3fxAR91gYslyQffBk+eq/lU3o6o
	MBXMZmcq3gkb999DzC7JTADuSo0=
X-Received: by 2002:a05:6402:42d5:b0:6b8:7e86:3eb0 with SMTP id
 4fb4d7f45d1cf-6d30083c55amr407575a12.40.1797915134960; Mon, 21 Dec 2026
 20:52:14 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 21 Dec 2026 20:52:14 -0800
From: Coldboot48 <fpestudios48@gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 20:52:14 -0800
X-Gm-Features: Aa3M54qEARq-S_GsbLB95anEvIJjfaD-KXSdYQnZp1pxWk6FvgmIn743cEcTRUM
Message-ID: <CAKtGcbnYUDf-4CTXs--XD-bOLEf_Rfszgg1kHAN27LXOYn+tJg@mail.gmail.com>
Subject: [PATCH 0/2] Add OPLUS OTG VBUS quirk support
To: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sebastian Reichel <sre@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The charger firmware on OnePlus/OPLUS SM8550 boards requires the AP to
set vendor USB properties 17 (OTG AP enable) and 24 (VBUS regulator
enable) before OTG host mode works.

Property 17 is set when the charger service comes up. Property 24 follows
the charger firmware's BC_OTG_ENABLE/BC_OTG_DISABLE notifications, and
its last requested state is replayed after service_up so an early
notification is not lost.

The requirement was verified on a OnePlus 11 (SM8550, salami): after the
AP sets properties 17 and 24 and the port is in host mode, a USB mass
storage device (058f:6387) enumerates; without the VBUS property, UCSI
reports host/source but no device enumerates.

The sequence is board-specific, so the first patch documents a boolean
qcom,oplus-otg-properties property on the pmic-glink device and the
second patch implements the quirk in qcom_battmgr. Boards that do not
declare the property are unaffected.

Coldboot48 (2):
  dt-bindings: soc: qcom: pmic-glink: document OPLUS OTG quirk
  power: supply: qcom_battmgr: add OPLUS OTG VBUS quirk

 .../bindings/soc/qcom/qcom,pmic-glink.yaml    |  6 ++
 drivers/power/supply/qcom_battmgr.c           | 94 ++++++++++++++++++-
 2 files changed, 98 insertions(+), 2 deletions(-)

-- 
2.56.1
