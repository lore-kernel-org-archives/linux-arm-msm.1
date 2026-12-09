Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796793717;
	b=oAKDKXGsyQdr3oXrNTDGDUt/G80S6Awejcz3ClJ6iwoStuuUu8FkvfuGNv2WhVyP+OxI
	 wnsZFGaawgI/gzpfJl5rvlg7/xn7JAkOlp9V6pEiDCENd7xzmNZEX5WiHlErfOu0SGE/t
	 2vu6i0m5o9vlUTEA0oPzwKennYVU2eNofte/1wFw064PIXlhJH2w7KJxW7+G7RILJ6GBF
	 D8G8FR02P73jO5i2ckH8SFDxat7JzXTJakxm9l+QuUBhbCAn85QxeXn3bBP3PLnQcWCTr
	 5L0OSnLZ2EmVDQ+GC/g8T2Eny78nx5ID142igdteoer8gmr3bEOHwyyOoTT8jDk42IA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793717;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=r9qbxaEhpsmoMbYlmPoGkC617N3CZGWPvSgpDW9lQPE=;
	b=5sXQmN85vwkgMqCb3Bmj++KUEKuuNW9jH32iGZEQmEdEpwKxQUiidPbB4FrcSd0r/ddl
	 /Jn2ntqfQmiHLnVC+j+yv9ejJsulrm+FOug/iit6SzwL7hO+63Bz5ld+EOiYZsyyQLLxD
	 OxTs9CIlnOsAaTRm9CiuFpOaDt3soq/2scIckc/E3DCjVCRGpWO04xv7tPR5dbsgqIUuf
	 zx4QM042SSztcTUj9U2qEgtqaJPiIXN0iFRmVuEHyXE/RD0cCSexcWISLetfzzwJ3dVuZ
	 XJ/0M7/nB1SK7rKUqCp6hYV9e2saljPVVo4rGjqTcx1jWDMxDhj+HVKon075OPPWGjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yWkGr6eY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A59F606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 05:21:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A59F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yWkGr6eY
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-89d6bd67045so317275b3a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 21:21:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796793717; cv=none;
        d=google.com; s=arc-20260327;
        b=C+GkrfDL8T+m/hiIzaRBCWLjmWasCjXHf70yt/4CZ4IqB6RpjWeqlhwE4P7hE5bgWW
         pSkRZ4l1ibVLWoPnexVr0QgNlYE5qEGX76HqS5vaFoT+yJl4xHWIfoIE2/5o5h1Yykms
         ZwqZy1twOTZLpgi7TkPdUy5yzASHIPazaBEzJTvsbvLdedktp0WE3ibYayh2FAZ9nVq4
         8AJ5tL5P/o+oDONpdIZdWiG6mfUDCjcjsfS24Lt5MqXTDHUnJPBPKl2RSXookmNsG4Dt
         wg5LUyz/7vWw1LI58mhBgp0MNkTb6KDW+qwoucj/DRa+0Ew8td/Xs0mtahKPoUX3ZHVE
         VeAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=r9qbxaEhpsmoMbYlmPoGkC617N3CZGWPvSgpDW9lQPE=;
        fh=IcD3y7vy4/gfuYeXxufgEEx6JKBSZb2WW7w222Iqypk=;
        b=oaAGcRtln0gT8fCeuRtAfc20MVTwR1Y9mPV7wAxigkiBhNRwOi9NsZT1AKSF9PNb1b
         gLltdTcA/ZIODDjBMc1OxVjXVbD09lU1GlTUBdSlvmExDDKFVdnPt0hMWRKZHRzMgVx5
         5OHhYCm0XqpErC+xySZgf5hwS0ffE2CzBhlDCTvAGO26w3FwYk+MvYohpjbV1mQKvNMO
         JpBdlz27MXA9H+EJc30vJ9+rnv4qCLQWxwIxYQ7IlE+VPjJeGvbGAjFOUXo0evg2TLxQ
         uDjo4TPs+BV3XKMeEXI3ftj7t+BnjeOQOL80Cc5HfYnxhZCWPxBgqCTuTlaEXTFqY1mt
         xhpg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796793717; x=1797398517; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r9qbxaEhpsmoMbYlmPoGkC617N3CZGWPvSgpDW9lQPE=;
        b=yWkGr6eY1gbgfc8f0tbY/eY03aAL0+y0tycXkpjWAaoM9lsRrlWTEEM1QU//4GtbnD
         AIF3SDTMl0dXDXcGaPnutF3MgZdbIftbjQgARMSuuV+yjq2WRHudKolg/p6u/pm1YwUc
         hI8Wqw7YEma996I6h8OjpIuLTl8/AvK5T/I/Xm1ZEtDeTutiw2y6dy85iI9F0helWdcE
         iLP2hBU4Dn7v1qz0uVk33hgQk/Rq2Z+scs0NciB2USUSPLa8asS3oaSGzUBEuTH/FY2m
         gIy4vCvOzDGjp3bpLoJ7b+IKnXiQMoIRX9uwChSloTcOZte6xVA7Va5fjhVVkWsjddQV
         eASQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796793717; x=1797398517;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=r9qbxaEhpsmoMbYlmPoGkC617N3CZGWPvSgpDW9lQPE=;
        b=oO6YyBL4zWaEmH7tmdq23lWzt8T9P7rMB5TrmKLciHvuSxOnyVLcOgibuezAg7G8p5
         QwF8HcouvNvPBeQno8ZIfkZ9rsQdBWcg0j/oKa0Yt6SlvdH0A0LQNWh8PVolx60ZUv+Q
         eDxtbsow4lM9dBS8yZK/cM9HgfseVf8uWKTawr8F+fQSVeEfDUeYH3s4He/ZdVes64hT
         tvbOkRwkbTeotgZJXJmAr5r5AtgMQkKGOQKclP4ckMd6nS6NIupiPHKt5msj0101Tf25
         lbfMlTIVUDX6LVo/Fx6YgYXeKmVop8NRODKnfs+pKtC6SKgaVelpvjzFVWBMRiyTEO17
         IABw==
X-Forwarded-Encrypted: i=1; AL+hErGC/OrwGKPXs8XkwjJCRH0dw/7Xb2Fyk/22XgurKgAmD++zL2LgdcyaTtVvNc603/akYbSmN9Ugo0iEFb23@vger.kernel.org
X-Gm-Message-State: AB4q+uEhZAj+Xpf3P5sWj/txrBrJd+sQD1TdEfwnSO9lMy1i0gSL7Sj5
	v0TEP+dtRzhppLi5rf8XOajS/6JuxgTDjORByKnNYKE0WBWmEJkmzg21rh2YjUGteG17/3WpGoI
	Hv6ebjUvEXWT8iv0ike5EK0UTfYAHvRNnobkM
X-Gm-Gg: AZFdTZe6alPPz2DlRn2rfyd1aJN71XzJ0yu5zquiSXzpGSgY0FE6r9sgwxPf0DzzzUi
	gef712TH+ztZtZsDbR38V130iIC0NEy/577QUrbvE1i4zUB2G3hWrSWSjV3GTKJOZabTMj0AZJV
	YUGamXsTbcN3LkJyAiC/RBgf+CLyzpl++u+ob/StSsMGsR1hCdMBQX2tEfbOj8+K6/i/nRf80H2
	W94ssNTaO8V2+n53I0QNoI9qTClOFJACgE6U1x9LEec1yiAV10xdCN10OsFZInGGKDGmxPDwADm
	gSzwdgRZsL6uhfp8jqYLDuw1yLye2z6xI3mpiv8T16bnMhhyS8JKJTPlA3BX4Td6iC+DMW0l7qp
	feHryw+dxZklfuqTRo3GsqPdr/OVzPP82rdcwhL9tZwXB6WsCpqtrfz0te/zSA0pM7njj9/9Cot
	mregMWr1vv8T/cH3Fzpb/YrefjdnWRWRRhmB2QC/X672yi6BtP
X-Received: by 2002:a05:6a00:bc83:b0:8e0:caa1:f44c with SMTP id
 d2e1a72fcca58-8e4f8615a1fmr1477729b3a.0.1796793716568; Tue, 08 Dec 2026
 21:21:56 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208111514.59108-1-phucduc.bui@gmail.com> <20261208111514.59108-2-phucduc.bui@gmail.com>
 <179674396734.6344.16525904046712316523.b4-review@b4>
In-Reply-To: <179674396734.6344.16525904046712316523.b4-review@b4>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Wed, 9 Dec 2026 12:21:44 +0700
X-Gm-Features: Aa3M54oGkIhzfAo8pplOm-EOPjs8EhUrhUfhA5z00D_f9wlIi6pZxw6vLY305SI
Message-ID: <CAABR9nH-=bfqbcwpsp=2j4uJ3do9VsEp41gwgfOk+wjf7V69YQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] ASoC: codecs: inno_rk3036: Use devm_clk_get_enabled()
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Kees Cook <kees+treewide@kernel.org>, 
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, linux-sound@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Mark,

Thanks for pointing this out.

> > +     priv->pclk = devm_clk_get_enabled(&pdev->dev, "acodec_pclk");
>
> >       dev_set_drvdata(&pdev->dev, priv);
>
> We don't need to store the clock any more, and that's the only thing in
> the driver data so we could get rid of that too.

Agreed. base, regmap and dev are also only assigned in probe and never
read afterwards, so in v2 I'll drop struct rk3036_codec_priv and
dev_set_drvdata() entirely and use local variables in probe instead.

Best regards,
Phuc
