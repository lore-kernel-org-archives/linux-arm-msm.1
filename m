Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.134
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796383723;
	b=FW9qsD4Pu45fcJWxz2WS4ijGFxPAW0J2umsasdXzhBrhgV2UsOyIWJX11ICO3udksb6n
	 AO0nGBU5RL4eyHJhf1yUTp9FcBIB0+hbTg1ct2RxX6nmf0lEi7UicAbY/YloM4i14WA51
	 8CbZKhmXXDemOOwPbCMBE798TccPgBDGby3UhzxSGF5x4w+y9+c4ZS+OEppaYieffTlxf
	 UfIzE72BQAK3D8Plk4VP7jz60eOCiJWjQSNlBVOYvlC36paqIQEjBKSvhesQRhtDMx97Z
	 RCwKXSQJ3wLUSIXBs9LGyFTh8RpPGu4HHH1BlrLzXVQyvLYH/3kjAgCXUkk/Dv+lGQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ALgFqi25Hgz787/zeYRf3a/YzF6pjDSR2HLuw1JvNXE=;
	b=Ghwm0HYJEpRwl0iAghE24iBvRDYOALJFTI606yCwHeRRUAuvCogiFWUWChYroJ6Qs3zN
	 Ulvi6zrl0afwEpxn/sJqsoWpeVJuLlFvDy4JL9au0ElwAlZ6TsJ4pEtoM6+wgRscWAiFa
	 D0lP3C6HNzc5rR3pTaf2OjjAKSPqRlzqWCbymX+qfK+G9LOTRvb8Y0/YbA8SXJ7c2u9lC
	 DICSd+50kdA01uxnlk0L4GJ/nvP0x98srRGzW+oNegPSXEp+fMJTJNz0r2Ror8XAyljlT
	 j/P0E1hVMlcCorxGPdCg6UweokzGRQyegYHdHA3bZGgwqucW3fcjrLaESXbKUHC6oMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ICg/BC56";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.134
Received: from mail-oo2-f6.google.com (mail-oo2-f6.google.com [74.125.231.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 289D9606A333
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 11:28:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 289D9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ICg/BC56
Received: by mail-oo2-f6.google.com with SMTP id 006d021491bc7-6ddeba3e85dso177308eaf.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 03:28:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796383722; cv=none;
        d=google.com; s=arc-20260327;
        b=T3zjyrFfjmazf17kPBx/RgIJ7oWqFjEgt3MwOohDir/6MdfJcsPcr9yWyd7mu7rq8M
         QwdPZYze8w5EvKkfZdNlB1AH+qLikfDaXD8Ucd+8dJ2mZPXLiUrd09lSDx+sG8I3CfEe
         eYxzfEUFj0VeFqxni3c1Pv/P96Nj/Z1+40nQks5HEPeWeAQii9GoJmvjd4hNIxiUKdMm
         KLBzU1/ZKXhMEoVEAmLxPOaDo1LpHcN3whnkyfhR9UKG9eN+j+HE7sGSvW8lH7wsk1PG
         BwH+wWzwP43uguOuMs8MPiTi8L0hZQB4CNNugfM/l2M1yngNKz8xXuT4FMJvG2FqwgEN
         4L/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ALgFqi25Hgz787/zeYRf3a/YzF6pjDSR2HLuw1JvNXE=;
        fh=zx07R6tI85VdlWYROlr74spJcwuSLyBnfQ/gH3LmQaE=;
        b=Ng3usoZiHR5Q1G1CCtQliIQcqYakYmLgMkaYQtWJtTwme6EAJ6nhz3Mifg0IiiQLKb
         xzr2flDTKthNoKaL5Xh3hvVh60Dsy/EoPV62jgofTRTNd8rKxJwbDtmkLo19Ri2lBA5d
         tBBEX5XGYtrnP4FJQP+22fHBHZhEknWB6xBm7lC5ucLPoECIlXtmXvERbEy3UMwTDnRN
         nObNSudnfeJNmWEJ9/XUzElFoxWUr8WHK9eBQ5lCRk2rIPZ7Kx1JRaBrDi/yUwNcv9Ub
         YDxd/0ip29JARYEAkLoeQU29qEB95RstNAUx0VPUYpH6qe3JAseFMRUZRXEB3FqZvOdE
         nz8w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383722; x=1796988522; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ALgFqi25Hgz787/zeYRf3a/YzF6pjDSR2HLuw1JvNXE=;
        b=ICg/BC56q2mJ2dNaY9kfts99YqWAQJHQDU5x5OiXQpI4WtuoD4QlZ08VyL1th0LCs6
         SqLe1OdR34wPCcsDh3FBKsw6MFskRvakd3k2QUdMI4QE4+87PQKkifsDToJZj9RyLF0f
         0VMdCeM/j6O4WIz2RO9697UkjGGQEIUTE/ljmYb3wZ4hb94UqV8xl03ufLdf8htkUdHD
         cPnqA8PLrabzF2eILwJoi1YoPEbAAkE8kid7/2Lydw1GOs7z5oeHKzNcfcuWkJyT1/ty
         +iacTt4DSoSfmfazK08RY5BGD8kjYxS/p5fy7B5DoX0pUPXNum5cCi6McuNPNaTKzgRE
         zrMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383722; x=1796988522;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ALgFqi25Hgz787/zeYRf3a/YzF6pjDSR2HLuw1JvNXE=;
        b=1F5B4O1Jv0EBTL4SzWRZQXrw5qoSRVzXIrdGUzLvKzNksXprKWmAaqbdcbn0U5FP1n
         hr6WS6j7nzwvU8JROVSWRuwWX0CdG6Oqb78kKaEwv2xmH2XodMf1ID7zZtDejZaEmLRV
         jpsie3XcZF06uVSh91lEJiiOHj51O4MmZTPKIcWtWLVzY/fPsLdV1S9oMiOS7mPrYc8h
         igsiYVVbw9/oe/XNQ2ETcU0WpmOrWuzRhSt7GPqKlhKmQv8NRptfAmihFavBG/nCUwdJ
         qdIP5fftKo/Isr8pUqlURyLutBrnZZ7Zx4ye1yIQ57v1RbTUMmiBNU7FvMiLjiqB/a2d
         8tbw==
X-Forwarded-Encrypted: i=1; AL+hErGVM/5MBSNKZx9Vv/gbRycR1WIebXtdeU9KcOxU+vR1KW2q+meWloUCoUk7YlYkRmy1t55rF/SFIGkH7V8M@vger.kernel.org
X-Gm-Message-State: APuU4Z8O6Ic+DlmauJKvcLfAINSScm8MI5CtK3IKnPTNu6oaYhUedP62
	SRyKYFgV7N7WB36YReaisl7aE/CGtFznXn7CHMYhomtXUkxaYuiUGqnzE3ku5TKI13ZOLF4t38Y
	xby/XYTKYJu4d2MmzyxGUiVCYYV2bTe0=
X-Gm-Gg: AZFdTZc3ABf1IZaF58/nVkw6+EEH2O8kN/+SmIH8ufaTeSZGP2d/TxD1F46VGHXYB+S
	RPVydDcppbwq9ei12FBVceBW7OdXRlFDktcgrDk6rzfqls0Z9ND1NeI3Iumi+g8/JIX4kKEmYyX
	xqM3bGPNZvSXaNpdWyZufLWrJDmj3bHpKNnT0khz2FIiD/SnxiM5w4+G9g/Zh6hqh7lhUjDA83b
	QJohCaCdGmzGqJsSYq1Qj84cE6jbN87lJ4gtQdZZKjFuVcDT8KeRubL6vU7kIWK+P1WN+SbBsAQ
	2vTU4pnCIdL+OBmQHK52KrjY6iPVrXz3Ihez5SkxkZp9geTpBhl4KtxYg6ABzwg4euMlh0ZZdt6
	4l6XxGCooV3X4B5LqkrhE0dKcAag8grSem0H0gG4DcnNRh0oB8isShy1Y3t31ihHncD+9vG1MOn
	TQHZPejgqTaLqzEti6QxxpOzGVzoK6ie/TfK004R6tU0nj65Il5e6P
X-Received: by 2002:a05:6820:1518:b0:716:c04a:4771 with SMTP id
 006d021491bc7-71bf203da86mr1309812eaf.24.1796383722131; Fri, 04 Dec 2026
 03:28:42 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120103753.56194-1-dennylin0707@gmail.com>
In-Reply-To: <20261120103753.56194-1-dennylin0707@gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Fri, 4 Dec 2026 03:28:31 -0800
X-Gm-Features: Aa3M54qByUkK8aVzy65aOgiTj4w54IU5tZ2Q0fSKf4emd4w-yMY7gjZIF8OJqV0
Message-ID: <CAGEkeHfzmbaS8MHt3gc-f2VLnxStYLZwvan_q5onWJCgYVGHVA@mail.gmail.com>
Subject: Re: [PATCH v2] dmaengine: qcom: hidma: avoid world-writable channel
 sysfs files
To: okaya@kernel.org, vkoul@kernel.org
Cc: Frank.Li@kernel.org, andy.shevchenko@gmail.com, 
	linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org, 
	dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Frank Li <Frank.Li@nxp.com>
Content-Type: text/plain; charset="UTF-8"

On Fri, Nov 20, 2026 at 2:37 AM Hungyu Lin <dennylin0707@gmail.com> wrote:
> hidma_mgmt_init_sys() creates the per-channel priority and weight
> attributes with S_IRUGO | S_IWUGO, so any local user can write them.
> A write stores the new value and calls hidma_mgmt_setup(), which
> programs it into the channel's QoS register.

Vinod, gentle ping. This has Frank's Reviewed-by, and it still applies
cleanly to dmaengine next. Could this be picked up?

Thanks,
Hungyu
