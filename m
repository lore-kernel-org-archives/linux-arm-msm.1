Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796794466;
	b=xDa3cQKuliA95jvaqDvp6NR+wWAFiCDw+Dbuod/zB6CZ+aJEakHeTmPxY6aI0jFixY5L
	 OMsD1qutTLFdTssffezNsqJeCWzd4jQigj8A1xPAsL6H0B4pFzGPKnX7YqrC0X1wfX8MQ
	 BHnNv12mlmyE1y4QX+wJM04psq34hG+FDETy+qCAMqu37XxEs6RgGdbFuOsNa0xrg/rZz
	 mbBPxoui7v6YRqe8CdFZvSmbYyYB+1kCmDOhZGcIg2cIqCxpiYh1L+jjUPk/bMvpyzcpB
	 JjBuQpByNNBJh5lHTaeENPXXJjYLC309+IjtBpLDQPMqRo+lsKRtYO3RTNYEPGcN/Yg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=O0+m2ksKxjP72HG/noxWnmj1cXEmyvn6KIWYHUr9dcw=;
	b=LRuNYthf31XdN2Mu6pt+PGr1d0133bOi2OTKBSFI99rDQYs9Vqrnd6gzpuTe8FfL3/9J
	 K0ZCO9B7pnIXThxfChWMharuCHHjMb098ppQO6N+mbzJfYsrscyqfT3QkIiImPqddxpc0
	 N3jVye6zr01yQBd5tyLK8sp+NJeafAfKYZ9C6iuNQmAGZ8abfJ38Wh4fwgAPzVmhWfHDR
	 DmH6LOUukgeo38ebrBFf0o5xom0HMYlN8yfKMwqyBE2MWw++mjc2IJx3YirkFR+xoaYUv
	 lhyKNj4JNGx9cKhs3qOw86n7/UKDKoSHf86Nvszf9Io7dP/Ivjh9Cq6x0nUiuIvMunQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HofFCWPD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B8E3606A320
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 05:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B8E3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HofFCWPD
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f041f88577so3782115ad.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 21:34:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796794465; cv=none;
        d=google.com; s=arc-20260327;
        b=qMvJUqVubFfML8lmYU7vE9TXIvOIb3K8oJ5njFX51iUqZ6TcAGqUYf3ed1YQzdXyRg
         Tl6jyVy6EyGV9+6mLwsyNMxQuWUkn4sgJ+Ctlp5Xj+UijsCQa77au6Hl66QhoTkTTsvb
         WG1ydFf8z4U2EOOzeuWCbu3/1A5Y6Wua0mIO0Ln4ST9GB+w1kYA+AtSe2ygjWjFt3A8D
         lM9Fx0DhUZRUGImAki1QfODsATwF6Q0MghZfa4JTyB89Udjfb6Ue7CAh40MBtUCF6xfp
         v82/w/EZF3R1x4eYtcvq5ibq6PCEpuVFSpBQZv2sgzb1dxtsuJUvVmLdaDmrZ2j89mHP
         f9hQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=O0+m2ksKxjP72HG/noxWnmj1cXEmyvn6KIWYHUr9dcw=;
        fh=KuKOeRDv0J71HqUGVJDPlxKc5/d8k4ZwobFMQkyk5yg=;
        b=BoyxO3hh68vjrpviL05JCmskkPbImhVqFoqHoNckaWBUlymCEMpkzvNXeSVntZZB6Q
         /p2nMMfvybgfbGuCTzrqTLbTDQqEyHRGn8XxFDgvnVFYl8w0b/sWdR0oDMci3uTGSROZ
         x+At6E/oGuWb0CfamyDhAdBWWQUm9YHIZvSBO2FC5qMrCgl+xt3LL/ISj0B1ILqT4KRu
         eY4TsKBagvzc6YcKdDNxGQDYnUza/KEDw6vrrgsLRs8MQxJebuHf8vgwa68OtggILfRl
         rSazMdjxAfPOdf3HX47tbVw6xmSJWbifckfyFodrlTm/MbHSswCAAi96G6Z9yv7m/qLJ
         KcMw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796794465; x=1797399265; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O0+m2ksKxjP72HG/noxWnmj1cXEmyvn6KIWYHUr9dcw=;
        b=HofFCWPDXcmp7hRaCe2DPsxjQG2jOt8EJyLjArMOnUp1VExBltu8F1yeomOHdn880t
         m00oNLGfUpx/Nv3povxZbJ+usI+heFYipERL21C479j4DAAmKVaiRbkebGLpEBJsUM14
         QSqi1EPYCbMmj5GcOfMlSzXTlnZ0KhOI9bspDD/RAvZKf22kHcqw0G4V9ev+sYDEkwxj
         lQ8nYvr4QvOzIUpwzpm6vhwSwziQVODcuDhK9kr3//pi/BCQoSUtUmYBFoJjlZxEVOCZ
         hzpbN8dNxgoYH9escR5XEzAfCgFwNGpe0cGLBBfCr4NW+Uqd57VZT4Vfgt3L4degWAYe
         zobA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796794465; x=1797399265;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=O0+m2ksKxjP72HG/noxWnmj1cXEmyvn6KIWYHUr9dcw=;
        b=fgB1FZMAt1KVIhocaHyXHeNCIgdzh3XPGDWvhi0a3PP8RRwjx//2bbrVrz2OlEukL4
         db3bwuOIYKEkxNP+riR9uWUiBbI4BW3DgSVETL9wd9V8S6YYJUNGyy0cU9iUGKg5R4A6
         h0SoNKcBQWUOtsHiBW9dZnAUM0Jh+ebqSsBDVc1n4uD68ncenl8yFB1xTbp92e87P/pV
         JRXkV1Cy0XEg/8Nh7ZHYL70PV+0PBQ8C2n2wK1L2IEnEaMmqLHfeqBmxpuAPRnwtUWYX
         m7Mp3ghxk2JNVftNIMBi8+9S4jz87NPDHbCpV+pZLcYIPXfn61+MmEmEnT12UuvA6Npa
         +5fg==
X-Forwarded-Encrypted: i=1; AL+hErHCTIvhbbOCtj1ReGKnrtmV2gd/klwjtpMf+gPPBRbv5OHl9Y+6zWmAOqEIZNWE4u5X/VSDeIVqgOCHZc9c@vger.kernel.org
X-Gm-Message-State: AB4q+uHovSACFZDKLrX/7Vmu1u2YC89L9T+ERPzNzRXcqDvpMM3dB15M
	WtjKTpcdSqvDPskWg5EuVtcMYooaVPYBGkh389xAvkd1wn2KWAAA192jPLEIoayGlnBNc6ZVpeH
	1xnQQh9ICkUs604CJEcAEUjXy6lv0xsYG3dnn
X-Gm-Gg: AZFdTZfMyGXNL+Wqpb8q82jQ7RdGEay4+JfEUoAkc4/Q7501MY9G7T4/hLkbQCEf4il
	udnJjlM8ByXOAeuTITIaY6HBvMlUQC+gVBIpH3LkEtEjSxpW0yKR6Qyi/wyGYkqxHHAws0jso6O
	LLjf1PdFyRI8cTNIrX6AxL5HISuw1Qm2SUNB0eL3a2mLhe7d6KFGjCkpgAOmyV5skcbQPz6aaq3
	kLvyPUUXhSazeZxJSfg6pLXXoKOz5woUeOAT14Hf7levfTfwgOKlIrGRvcImEP7+hN5LmDhhIm7
	9ZP3ysaeASdeqwGfx58tsqZpoliNtlOI40aSMb2q6kBn1PEPUVF9/8fzUmcIFl4uReBMfbFONeH
	o7QOrj6LmQJJVKWl8xuvYQnaZJPXkTcrR1p3Hfx2aXDjWsE0oCz/GVhDY+KG0VI4r6jlwKKjyW6
	YnqEUuOBhU1LYUET34BYZwReh4toJN6dLW8Pb7oSmLiG4WtI8ttZVwiHwQO31KgE0WMLUgVA==
X-Received: by 2002:a17:902:dac4:b0:2ed:2475:e40e with SMTP id
 d9443c01a7336-2f42c57ca97mr17900275ad.61.1796794464975; Tue, 08 Dec 2026
 21:34:24 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208111514.59108-1-phucduc.bui@gmail.com> <20261208111514.59108-3-phucduc.bui@gmail.com>
 <179674396735.6344.15699340291425522161.b4-review@b4>
In-Reply-To: <179674396735.6344.15699340291425522161.b4-review@b4>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Wed, 9 Dec 2026 12:34:13 +0700
X-Gm-Features: Aa3M54qquWST7cUaQp6RI7bxSWgP5LijojBlNZlCfjyuegKfNd3KEX3rQWIkAis
Message-ID: <CAABR9nGF6sz62W0AEOXq4Fuc589OUtZeSarB=J8RXNBNqzak-Q@mail.gmail.com>
Subject: Re: [PATCH 2/2] ASoC: codecs: msm8916-wcd-digital: Use devm_clk_get_enabled()
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Kees Cook <kees+treewide@kernel.org>, 
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, linux-sound@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Mark,

Thank you for your review.

>
> > The clocks are only enabled once during probe and remain
> > enabled until the device is removed. Use devm_clk_get_enabled()
> > to simplify clock management and remove the remove callback.
>
> >
> > -     priv->ahbclk = devm_clk_get(dev, "ahbix-clk");
> > -     if (IS_ERR(priv->ahbclk)) {
> > -             dev_err(dev, "failed to get ahbix clk\n");
> > -             return PTR_ERR(priv->ahbclk);
> > -     }
> > +     priv->ahbclk = devm_clk_get_enabled(dev, "ahbix-clk");
>
> Given that the clocks are only dealt with during probe we don't need to
> store anything in the private data once we've converted to devm.
>

ahbclk is only used in probe, so I'll make it a local variable.

mclk is still used after probe though: by clk_set_rate() in
msm8916_wcd_digital_component_set_sysclk() and by clk_get_rate() in
msm8916_wcd_digital_startup(), so it still has to be stored somewhere.

I see two options for v2:

  A) Keep the current approach: struct msm8916_wcd_digital_priv stays,
     but only holds mclk, with ahbclk becoming a local variable in
     probe.

  B) Drop struct msm8916_wcd_digital_priv entirely and store the mclk
     pointer directly as drvdata. In that case I would also remove
     msm8916_wcd_digital_component_probe(), which only re-sets the same
     drvdata pointer on the same device and is redundant. This would be
     a 2-patch series.

Which one would you prefer?

Best regards,
Phuc
