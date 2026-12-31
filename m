Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798743055;
	b=ar5u7mt1BB24Hgg0WMci8sw/zQ/5eNW18yvAmDmvLeZBhpdELElaZnXElanyC17Aajnc
	 8vnukX5tYW77s5EvDNFezy7JFVj1ZsQVf2ky/CVDN8WreWF2qQ0yw8WkAUwBE2NKlbp8o
	 8Kb7tHxAjIgXhqTaodYNWF7MkOeLZJNHlW4nC0blQiAeYZQjGMtcIK5gonkZ6K6C1JaQu
	 GYsN2LOyfXm/NDS2qS7lQrNAQAxxfK5DVwjskLKmx1dSIFg4sG70AIbqy/2PNPmhkPS67
	 bE15D4KZppxJo1PZ7eHWTIxUdK1L/zQf1biScdLa0x3Sf8wp7Jn+vjjXYDVczk9+1yA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798743055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=I4ZzW3ejmCn++BYq64w9yY2/5pkgX3T4Pw0sZ+K2zgk=;
	b=oDngdtp0sPJC1EiA2dw5rRYiu6C3fd+Z4cbFxvzUwxOBvzSUDAXg+gTKfgl6hZZG/MvE
	 OSfwMefojDPOf+D870SGvbmh3tliPiX2/4HMVvUN/g4SP/PVJBbW2uYcJxGAbswQ+/RA5
	 imbD3qDLc5DRrxX2qJ9+EBdqPgWGM9Emhy0T8j+jza4ccef9dU6UYcizojDBz+j0695uz
	 QjNRN8zLO2+Pi9JgrnSKsfc9VAkejh9CgT1fIawsmaxcZ3qUIfT1OLfrD6B8WhHOxQGIz
	 CES5SHaIsPeHcrGKqr9DhlB76pDMM39W5wlvtRzGJDPNhGoAbIswKiVHiG0cqfGXfVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vqeaLdbh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A0EA606A683
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 18:50:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A0EA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vqeaLdbh
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-68254272790so4046291d50.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 10:50:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798743053; cv=none;
        d=google.com; s=arc-20260327;
        b=lr5dITKY1I5piSdTxPifPocSD8w7Dc/N7gKl2fYFnia8xsOoz4P0cqPsFzclsomDei
         Tv7tnwGD7qed3gytQYdf88DQpmYKl6xtn8aTHRGV9aESVSm3hI5KD4F6BAfE7i05MiEY
         4pQsyS/j0Sn0flXYoI+raIkepxuWO09Xa8jr/mwi6AGz2Cd4CwqOx4guIYtlCsc3lMFx
         RRdmdjiSK5dgeH/K/qzvZq2mnCFHmW7H1PBTbsVa1xQbilk314/Xrc8u6PanypSdo4dE
         KnDMPEAEUQ15VbXT1tlL5Pbo0DsTJhV09uA7uxRPF5DBdv7/nE331rWk6fqXM6xPSVAD
         xQ8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=I4ZzW3ejmCn++BYq64w9yY2/5pkgX3T4Pw0sZ+K2zgk=;
        fh=HfbSxq0rPDgIypASKZUG+6iqdVfdNJ7Nd/1meJURmbo=;
        b=i7MnaUGPsuqwLUaWDtLFzhHMym03zQwWlj7LTHJ5bUfyD5lomAcyx9yJrtBiaPMxo0
         EUsmHdpnjEWwHztoZcZyD9PuBzCcBGu5o4+XDO3AEFMqM6QRln1GAXekMWYnTMQHKydO
         DtkwHrP3wHSGD6yveSgtqqJMQ4mIPdRhgbzC+CiNOfrsvvsc6MOrY/7JxkeYFU48AbTG
         G/ZgTwCNRNagOc68+FwiI6oGVA6LLfIt8DjPU06YxDBWUUk+4/flEuT0dcfQ58eT3+I8
         oiuSv2EAFf+0/qd1a+DnrxXvAGuIlFfJg/PBfRH/iKImgnjuKPM9+w7dnCjg6WxBTTK7
         TyZA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798743053; x=1799347853; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I4ZzW3ejmCn++BYq64w9yY2/5pkgX3T4Pw0sZ+K2zgk=;
        b=vqeaLdbh2qAixIlrsJiZ9Yey57KoPviSEvCuoqnjhGGRaKBY8dWBCcDeoHvLGWtx5B
         KIVeHd7WzbicszQ1k27qhMPWFrlxaRgjn+XoREvlO7+KtxZn3RAfYi1TAlv9+5+1O6kh
         08o2JJ3aD8uKpKq0WVpGb151amNzNgzFODZxNvMDyJU3R7Ko47PGlCSqPGRWCD4sXWEx
         yAh+mB0bPpaag9/w5mxAwPwviV0YQhETOrFSzgt91iY6TBVqH1c3gpTCRrMfLVypPnnK
         HpVFXUWHHEVpbCPzO7LAcyYaxnxQGUvLlpi2KbTxa4r/SJ6ON6dVrIDv4R4pbjhBeCC6
         yVQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798743053; x=1799347853;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=I4ZzW3ejmCn++BYq64w9yY2/5pkgX3T4Pw0sZ+K2zgk=;
        b=HKq+aoVHoqJHXslwIyWreb6w9ni0JsBEy3ZoxF8IQiMtvyu6Z/1ZuhsOJkhyeWqdMJ
         VmyDvNCuBAWaM/nCTAGpXdbslZbXp/cqDsIIIjJqEuTxK1awrMNp7x60p6NaYEJSY7/J
         g8DB/BJS7xC5+51l5ufTehyJplChZ9AGlSjaKCrosHClIQ69GkSluRYmNyonYIhC4EFM
         ESACsO9hIXCEo2mwrjc6zKiznUIlQ/coxPnWaZRkA6JCGuNs5nFlk3K/CHS5ye2rtgYz
         2KXPvLVIt2tfx9SO3XM3UmbekyN73juaKzLhclLpB89CcJ8DiT3Yc+z5HU3MRJIf+LLI
         +vSA==
X-Forwarded-Encrypted: i=1; AL+hErH7ViLOB+07DvbqBG597QXlsiqNHXlX+jSsZ3B9H0u3OZ++D2fJ8Im9IejavVgP8y5/YttItF+Rt3Mi3Nw7@vger.kernel.org
X-Gm-Message-State: AB4q+uEVv54Ff9DoUDwhhir56KCxWEJJQxjrUW22ff72ibgdVkE6tmqI
	/GbpW9giJeiJwOqC8VeDQwlq51Ecbowe721ruiVELkGk6hcjRhPaKBWle7o5Ibtv41H2tp0h4TP
	fWNK/ZJJuAGmzKpj8zuei9hUE+zsMI0c=
X-Gm-Gg: AZFdTZdbi2Fs0k9ezjfWrz85jUfaKbacumr3b7fiIq7vVvzAv/3o0He+jPVJ+JyFrYg
	Gswha3csklBN5G76FX6UJfuA4GkKSX1lTXxYpve8VCr5wODohv6vqy0IkfgrzfOSMsL8McNmtCH
	vau2TEspLltHjWB8qS5NMUA8NUuVRYjHL6unDsGXWpY4aFjNt7BrOB4CheHUAWblgmyTZcNcOq9
	70ayTPEiKHPhXyPNqFLu2R7SUJT+GimbJxqNFfNPmmH2GbgCmI7AJnqF/yauGSZIr/JiuCPWyIM
	dXdMnTeNa4RT6i7QM+UJqrqrDjarWcgc8a/xu/ytIR9AbwLAoQi9N9TcHBs0nuHhK8vC5AuNQ/A
	2bSQtrWg9bTqGHH7RBdMThbj1LdOL9dVNyiUPfmsotz9jbQ228QOk/CbY2w==
X-Received: by 2002:a05:690e:484b:b0:682:88f:132a with SMTP id
 956f58d0204a3-6820e9c50ebmr4036209d50.17.1798743053389; Thu, 31 Dec 2026
 10:50:53 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 31 Dec 2026 10:50:53 -0800
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Yongyin Meng <mengslwyts@gmail.com>
Date: Thu, 31 Dec 2026 10:50:53 -0800
X-Gm-Features: Aa3M54rBFU2ohji8Tmmomm1rGTwhVsq_btN_WXYR_Yc0EPD-MCqLGksZy_VLQbc
Message-ID: <CAGutVTOvK3yiq8vqosqqeqV=8+pEe1Rsu1mbAavjOxQtsy1k1g@mail.gmail.com>
Subject: [PATCH v2] ASoC: codecs: lpass-va-macro: add SM8750 compatible
To: srini@kernel.org, lgirdwood@gmail.com, broonie@kernel.org, perex@perex.cz, 
	tiwai@suse.com
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

SM8750 describes the VA macro with:

  compatible = "qcom,sm8750-lpass-va-macro",
               "qcom,sm8550-lpass-va-macro";

When snd-soc-lpass-va-macro is built as a module, udev matches only the
first compatible in the modalias string, so the driver is never autoloaded
and the sound card remains deferred with "VA Capture: codec dai not found".

Add the SM8750 compatible entry pointing to sm8550_va_data so modalias
autoloading binds the driver automatically on SM8750 platforms.

Tested on Xiaomi Pad 8 Pro (SM8750 / piano) with Linux 7.3.11 and
PipeWire/WirePlumber.

Signed-off-by: slwyts <mengslwyts@gmail.com>
---
Changes in v2:
- Resend without the >78-char "diff --git" header line so Gmail's
  automatic text wrapper does not break the diff header. No code change.
- Link to v1: https://lore.kernel.org/all/
  CAGutVTOu+eLrzYbnUBkqb05-C5YL-QV75OOy27p42k91YrKSPg@mail.gmail.com/

 sound/soc/codecs/lpass-va-macro.c | 1 +
 1 file changed, 1 insertion(+)

--- a/sound/soc/codecs/lpass-va-macro.c
+++ b/sound/soc/codecs/lpass-va-macro.c
@@ -2247,6 +2247,7 @@ static const struct of_device_id va_macro_dt_match[]
 	{ .compatible = "qcom,sm8250-lpass-va-macro", .data = &sm8250_va_data },
 	{ .compatible = "qcom,sm8450-lpass-va-macro", .data = &sm8450_va_data },
 	{ .compatible = "qcom,sm8550-lpass-va-macro", .data = &sm8550_va_data },
+	{ .compatible = "qcom,sm8750-lpass-va-macro", .data = &sm8550_va_data },
 	{ .compatible = "qcom,hawi-lpass-va-macro", .data = &sm8550_va_data },
 	{ .compatible = "qcom,sc8280xp-lpass-va-macro", .data = &sm8450_va_data },
 	{ .compatible = "qcom,shikra-lpass-va-macro", .data = &shikra_va_data },
-- 
2.53.0
