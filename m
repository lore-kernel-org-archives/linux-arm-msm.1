Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796819977;
	b=1HWaigyjVLMcTY7TRCdHhzBZIMa55ueNZ/LUJrpEFJI/trz9z4Il7axuIeLHklBcUrYi
	 nIYzqeDp09vO6fvhjFogcwuwOPrKw3heAd/stuCAPCTue0+d5z1+9/A/ul2MV3bgrpbcm
	 ISSJXIsuMxaM9heI3Lk6ilAfKJ9kESa/WvRFjqBjq73Li+OQK+kvI3td4K1UAHedZD9Mc
	 Z1t7lvnjLHLamZiuEb2CQbf9jiuv+f3kfJ7zZ/KXoldKbC32KQjzckD4oS7UiYNph4so+
	 mRRKUszTeVZ3XZyyIPcYMC0yS5N3cwkuCJ2lirQFXKib1XAWs349s0AtCxv3JchA28A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1+rcw11tiCQEi7M7xbJgRvlFKY1P2xPGZ+UWVMXrJbY=;
	b=4buOYYJuFyKgFNtUFrTvKPLLBDReaSnZ/Il4XhgaxZfwaF3vBswj0L0NBQgGu6kx1lle
	 C+/FSndCRo8dogJwI6yxiSO1RtV69eZxqe2aMdrg7T55Wv7m1Hh2yKKaF4IyF46vinr9w
	 TWGwzMZ1WGKRDQfMK3vvKSHJdde9fXX1r5M0zwWbQm/AOD6EpB98yZ3fCmyCV+B45yuY/
	 v5E5daKT4nk+yPvqXUu8FCFjqjPqhSof6hN6J3x3fHopNz8v+CfXk47dsD9LsjEwSRv0C
	 XlMM6QuhUyH91hlRSl/sf6gX0VS3xg7avR03ImfhyoXV/YjbRrUj9f3gcJktDp4GCvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0XJKiTtT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFAD5606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 12:39:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFAD5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0XJKiTtT
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce12248de51so403788a12.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 04:39:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796819976; cv=none;
        d=google.com; s=arc-20260327;
        b=Zoe7PszZYoRZcHMzvISbEQu3xL8Dl2o2h8sGugz5zaOwQPGCfYMc8nrTPuV8yDHSnt
         RaiUd5f/qiavsOX+5vMs007K0P09Yk64F1PQ0Q8tlcz2CuPTxJV3AMuxtjDl7mgBWJUU
         OwlB6J0CnLsCgITktGBp8Ayc9h+TDt4qBeoF6EmgcBmaQs30ssgRqF0fPLPDJyJGB0I/
         /cYZIxRRx6NcoUnwIR/FR1m5CUE0mZw9QC6ebSYGmulMTEqS/2iTa/IiLu4Pvrnzgj4Q
         +pGLjL/EWvQWx0YRmVvGqDDN5pz0K/MMbZ1jweCf9GVHny/NW+sOH2GV18rBx8vo3t8N
         PL+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=1+rcw11tiCQEi7M7xbJgRvlFKY1P2xPGZ+UWVMXrJbY=;
        fh=+WIlYPhPlowyGdt+9jNE6ln7AqyOkLw4eAB1U+Dmqss=;
        b=ZyAfZlufnpFSbw8RvbJ55MiKEuFd5MvUgF9+umawEoGuG2xOToQww8UessUm7M8BL6
         XhARiymZYaTdcP0EbvEnJF1jE+GCidnHD6QfZuNKxX72pGo8zPSoPO3/APspS6hXyOCV
         /RMk0ntewf6seNUYgIwWmw9Yp50/HgAH/ZaPaetN+KycgKnEZXlXsU/Xysv2A6QvwjZm
         oqU9HLaovYY9zaDwM8mFNTiL4eoysHRiJq4+zpRc0DNRX0QC5WGe4ERL24pRmm6lzw8H
         pFZYo8jK7PTfOpx0ghmXRSKeVfURbuFXNEMKxsp+nqM/Jz4RYVlLZLTIhnISGuCZydL6
         6ioA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796819976; x=1797424776; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1+rcw11tiCQEi7M7xbJgRvlFKY1P2xPGZ+UWVMXrJbY=;
        b=0XJKiTtTXmJ3TARC1Amf4ui1i1bb0YgEsvpLrQdXrPlZecY7r+gChJ5jc7Z36Iy1UK
         iJl7pqN1llDJY8vKVeBHu2U2LfmcXGQTgzaSbLcb1PBBemsdZbdJCgK2unDb/ZX5FkUc
         pl3pvFjr20dPlHFOfIuIkFnXvkolhcm/08BN6pkumqEi6OKFcbAcReMVj/Wp8MWJrvHc
         3HccVT6nUWEdYIekWjLtwAnEmeWjEGkDpYa8E/lrmw1XlcamEJOJph1Ft18bwYb6Fx3i
         BEedF0OJVIKnfpvJKjrOZRneLLcIg+j9Cn6qlK5IpPtlWtxEAmCGrKgMPlduEF9toGJU
         8HVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796819976; x=1797424776;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1+rcw11tiCQEi7M7xbJgRvlFKY1P2xPGZ+UWVMXrJbY=;
        b=fLSv7WWBI08LoFzOXbfZS5hnzygWEiFt9Xx836R6cMikUr3pswIMcO6HT4dsyo16yJ
         uAMg4G4Lxol96Cgeskq3iIvEQG/FOOIrjJJQpoLjW+BZuI9gnRTztA6qAgqWQHayoc6w
         8rANxARz8DpgF0rbyTQ2amEgLEE7xQ1eVnWHiqyb/T8cCu5tl2HnRrfhSu3YPt/Axd5Y
         s0aHThyCl3kIN8Yt2ta1h9OoI6XZqF1cauyFuMwzpQELBjDqGlx/kyBLJmg0z2ZrrdOi
         fdfP3zvDEFUu2n3I4zgAKUIg7/R29ebzs2gjVbrRa5W9mjYli24N4KFiNK5xtV+JDTFN
         oNSA==
X-Forwarded-Encrypted: i=1; AL+hErHf+mMmGfIIEiBTzythBYKkiiNGRau2aASHLE6CTAexILGw0cVtGYel1/yik4PrRODDhhfuBylONGXTTFdL@vger.kernel.org
X-Gm-Message-State: APuU4Z+8dkBvA6SQEUD+4e2YaxXYVCzkJ/TCxwNelq+5BnMStXyXnHEA
	eOZcYMZ+3JYXEfrZNhtLIk4iDkZfUT9LMH43RbF0qLZ2JeDrepiyEVsBI7cX7pihpHyp3NNPJhC
	57VJttiD0gcdD9z6Nz3+mfjK/N3AkMA0=
X-Gm-Gg: AZFdTZdasGEVQRF/XZS8qlTIyNhej8rHXuNeD1rUwGqJsC/UjIXdN41wgHiC1zmXWNH
	1idsavBJUp8JW5HNwMvfdpziwnEO0CiQBNF3xhzMnNtoLUFM9OzCkpFyVmqY3mXbtGTNHpgzK/3
	EGJvf/UWiOibwzLoxxNBu/z3SbdZ6JrgAAvZ/Ujg3vTgCcy82nxZZ+0QfAzf17/ae1otpuYyAxy
	S5Rq9JcQXMCvC5JexQkyS7XtZ7HJ3igyST8yY9PTQlE4h8UzB+9SGR2KDY+AEb5CGmjEDtP6fls
	tRFhtoDT8wW2IEH8j2/eB4qn+JJ7NA3DsyTQJ7vju7qxihNks9ofovgfMF1yU4eMvAsU1Ei/QHP
	lsqkVZmGoJqeuouL6ANQ6OWUkU9dRO4Dy79BmLz7VWbCBsHvZ5ise0CZ0V3Po0F4B2OE5bu2wD7
	P/LAVfK3giDEvW3/+GZCYO4ZrUGm8KCZyEECCFz/UIo5x52h4U3IM=
X-Received: by 2002:a05:6372:4590:b0:3e2:3392:5421 with SMTP id
 adf61e73a8af0-41c565bcab6mr3103228637.6.1796819975882; Wed, 09 Dec 2026
 04:39:35 -0800 (PST)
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
 <179674396735.6344.15699340291425522161.b4-review@b4> <CAABR9nGF6sz62W0AEOXq4Fuc589OUtZeSarB=J8RXNBNqzak-Q@mail.gmail.com>
 <6dd23314-8b50-447e-a8aa-1b3aac7bd841@sirena.org.uk>
In-Reply-To: <6dd23314-8b50-447e-a8aa-1b3aac7bd841@sirena.org.uk>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Wed, 9 Dec 2026 19:39:24 +0700
X-Gm-Features: Aa3M54qOJ0xswaoits8Dm7DTeSBxgMQ9SUeikvV8CylAKsL_uv-dyZeiCRsJNXo
Message-ID: <CAABR9nHzAR8VZBimLS0qyAGENcP3O1fBc3_T2KaiMvJE9vvAKA@mail.gmail.com>
Subject: Re: [PATCH 2/2] ASoC: codecs: msm8916-wcd-digital: Use devm_clk_get_enabled()
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Kees Cook <kees+treewide@kernel.org>, 
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, linux-sound@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Mark,

> >   A) Keep the current approach: struct msm8916_wcd_digital_priv stays,
> >      but only holds mclk, with ahbclk becoming a local variable in
> >      probe.
>
> That sounds good.

Thanks for confirming.
I'll send a patch following this approach soon.

Best regards,
Phuc
