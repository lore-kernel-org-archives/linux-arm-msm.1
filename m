Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796431789;
	b=5L/QH8YSQbO7ZwgVGIzwwSj2fJ+keN/6rHw6qSP6d+TTxVd5jlanaZtvkC9eTKDqOT7s
	 /mtr/ttSjDw4WDvlLvetzLW42NvO7hjjPiQUkEMt31RUWWzlQKHK2WAy6jdT6ebJCv5zi
	 rqYaTNbsACukMf9qyTGBJsTCNsmj7uucV04fAtzGXEnLgrLTswYYDA7+nM12mAXOMYlMj
	 fy+ZLB+euT8MM4PbzvIPXJiC3B8uMMFxrmrtGYlB50KXtQv9NE+naVis7YK6bsBCXvwe2
	 Ppz8rHkwY8n/2ccZKfpwYpGAxiuJf60U+Kv5g/xkjp432L0Z4WF8IRmTObvkG+Ks/FQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SC+a+SN/QJldEgGlB3s9L4kzvlpxflZsPFJdRnuDZDk=;
	b=2vj/vouhqCHeGoVSp4ree724cMlCvfQG44HUxRQ6nQKp2tHbzfo3q05qjv3nFeC2RBlI
	 2qVSFddhu4qcXRVJUfnmL/j5B4IrzeNyMp8l2FN+AsKqIxgz4hhde6mswkYlamdxD++dF
	 Uy16eMRV52dinjUlsylWfX/vT0AhzdWSYTuBEuEotM2gNYWqGRBXMoBxSy9s2o/WKsRB7
	 SB/VTppL1IXEY7Xe9XN5/Kk+zGdb18qWRCPwCygC9TlvoaRTw7yrBM/r3rMagC7TmLrsm
	 ys1M6w+0lXZT9K80pw1UODLrg3t/zNedpDJcZs+QWlV7ZV5o7NojNS2RAOXwgIzVTMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bL1lh9lp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98E11606A322
	for <linux-arm-msm@vger.kernel.org>; Sat,  5 Dec 2026 00:49:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98E11606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bL1lh9lp
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-5430f70c827so18132581cf.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 16:49:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796431788; cv=none;
        d=google.com; s=arc-20260327;
        b=EF83D9Q1BC9yCwN0QHkfCt1rL7KYeDuWLl2v4Nxbat8nscfgFclc/BxcLlde9qGqln
         UPvjL+kZxUNnvJUXxaikvNXrzVQuqfbZtOZyyMwnt12Hsr++HjnTmknz592A30qLsW+M
         RZEW+P78KNERNOueRcvfO6CladM3M79pDfVPJSL1ZO5BWC9IOvc/rt72ws1eZB9HndAO
         bu6UNSQpcKuzkMU2WrvZA8ldxZGDrZu7aoZPXrSbYJqs5gwRSSLOplLk8nIbRzY6nJvo
         IAQN+R6r/wI7abxbMIaK0MXikqEnam0kci+s9p/lmzEH+A3dRyAlPX5FPFaEsyKKeJhr
         Wuzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SC+a+SN/QJldEgGlB3s9L4kzvlpxflZsPFJdRnuDZDk=;
        fh=6r/OahAxfqQyx3ge3j21EQh7YBRw8L0YzQt2ly8N5wQ=;
        b=RK8l37x+dbdkHPitOkLxyZjj8xVRI4Y/L6mLUGSxDLOBAxuUiNI/UOgghqFWFozdLb
         LvngW5n63isN1iKd6NEaqZVNVB9BrqkWJBHnhRriv6cO1M8GEo3rwrBVQLtWamSJq6br
         UIvqITFC/btTXYYv/iKNBKQAWPoLaN9/E7mUEzSLMaSJFcdUfWe14BdhLK8E+rIdBL8B
         cN8uCFKAKSOgIABFk4aSjPNNU+7QvLL1n+xVW2vy6Q6wARLf081pSLzv5b1X5tK4LS85
         J1KUx6GGaJWOROsP72+OCUj8YoREc32oDYagzrO1iY02HqjrA3ixtQMebJgeBUo17IaV
         25hw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796431788; x=1797036588; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SC+a+SN/QJldEgGlB3s9L4kzvlpxflZsPFJdRnuDZDk=;
        b=bL1lh9lpc3sDvBe0PZLc2m1oNm7Cz+22SoQrOuHApTGFNNWCYSY4Elxn1wPDgKLvIX
         BYIsvHtd4ItuQS8Qn8z4SZ8lQOZaOp6zOeGcxuSZPjjLS9I//kzyE6gCVOSOD6KTBeCS
         Yt4CIw/hrC6FmxsUJq9s1CORqQ6DHvLz8EbtL6uNZ+sjGGy89N5xarXbRPu42I5TxKvW
         xCawez6ltmnvE51UFKP1f+2zsYGKhMAsHnTib7NTmplwBTmaGea7Bvp25JooYJzqT5NM
         FJBGCMHsKAd3u19mEfDQGOaoFZ3PRYZXqAniBFrz78gp2PCPOOyWk1PDznU8ZtJ9HGRc
         Nt9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796431788; x=1797036588;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SC+a+SN/QJldEgGlB3s9L4kzvlpxflZsPFJdRnuDZDk=;
        b=1CL5bBV4exgfrXP4/hGytbgMC1z9elvCvJ+ZZEkYnY3qEpYVgoDWXJOfs+r2SfHk1j
         asc9NdUyK1Uz7r3HKvdIQ43LAFUkyV/GYJ95dymVYH/WbPc0iTP5vbNFPBtreBegyO6D
         S3WB2IiQXJF+gry7/Iw+rLD3LNoAaUnWKEA2Hs11JgUWjHlC5rTd8KcYUHX45DlNFWSF
         kZMe4O7TyojKyHIOOKj5RMMMU979cOZnpk1IXSBUd5w0B9ZW2tVPsT5PuTjKDw/9+2wA
         15V8S6UVJMcbIIF+k1qX06gfPOQYKBcjod1ZiFJHxiGt3RBL6Yl/MdJ6d1uInsHchQmp
         sjcw==
X-Forwarded-Encrypted: i=1; AL+hErGz4RhNArGj7VsSK3Kcmiggf0JmTK2DjF81HmvLynj28esP1+FKANB6ehR8EXT2tR06JPFRJB06ITZFtN/5@vger.kernel.org
X-Gm-Message-State: APuU4Z/66L1FwL+H77W6v0afEReWWhQx+kuZeYbAUI853c1hwHDgys00
	/Wpo6MFU9tbXBFp6BnMrhq5+Ih735HwvnIsN45ugdWI3Gq4Pw2Hv6As0fcLUcY9kn+Gog1LjRpw
	riPrMNhyD2zEJCBJnFMJ8CGunff+3uvo=
X-Gm-Gg: AZFdTZfoZ13iQxdBYiJfeMYVSQcC2mFZFxPTmVumkniLXo39TN/Q3XmfLX+7rhH98dL
	zFw6wq9ZrkmbJTKJX/joRH/u4wAkmPGBbTMgDsS64kgEDzshyYBDWH3xliqmoqpM57u4GbgqplV
	ZwycSqgxgh+wSWgLpoNdb329aMlRX/60G7n4bYXb91jmwlTvuQbQkA6uIQR28iHD7Tuf09uosTi
	0EWGnMSWq34RDvmaNgwcIN8q7qtXyJFOJnuPO1V9KjIWBIHrCkFg7CivfmVc3xvmX91QUydwIx9
	JkL9pll6fqt5TXx4fGOweCQf7i6xOzZYiHrjBDb93KkQivVHjLLgz1yTFtuPavZ8+XN3XzN6i3o
	sbMPYHGVpJ2vFPCeDnwYUSVx67dGcbpmKIYn5eA4vzaKgZ+0oiMruDhtL74MoNbpgM2aQ62Xs4R
	m7VViy
X-Received: by 2002:a05:622a:1a89:b0:55c:ec48:1999 with SMTP id
 d75a77b69052e-55e38d72068mr69258111cf.58.1796431788424; Fri, 04 Dec 2026
 16:49:48 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204235141.1264368-1-kelvmod@gmail.com> <p0Y8QxcKC-gxVlneR1jKaKMPDog5OPuZQ2r653WspVHIiwH01XYPNyReG_nC-4u7BLxCC85vUf41d-5UMYdBdg==@protonmail.internalid>
 <20261204235141.1264368-2-kelvmod@gmail.com> <2f0f7621-3f38-4836-82a1-1340f59224ec@kernel.org>
In-Reply-To: <2f0f7621-3f38-4836-82a1-1340f59224ec@kernel.org>
From: Kel Modderman <kelvmod@gmail.com>
Date: Sat, 5 Dec 2026 10:49:11 +1000
X-Gm-Features: Aa3M54qI-DN8ht7fdNvMwpK28t9RPYGNRUQ4YsvGPLnRb4-k61_I8mlfDzW3Ugw
Message-ID: <CAFcu4Sbys77t8KmKxTiCcF7ziJ7jHFADAV-uvESJRSnOg5OADA@mail.gmail.com>
Subject: Re: [PATCH 1/2] media: iris: Skip the IOVA reservation when the range
 is already reserved
To: "Bryan O'Donoghue" <bod@kernel.org>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, Abhinav Kumar <abhinav.kumar@linux.dev>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Vishnu Reddy <busanna.reddy@oss.qualcomm.com>, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, linux-media@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Cheers Bryan,

Thank you. I understand your position; and mine is that the upstream
device tree, when configured outside of the manufacturers firmware,
leaves me without a working display for now. I'll try to nudge radxa
on the device tree issue and hope for the best.

Thanks, Kel

On Sat, 5 Dec 2026 at 10:10, Bryan O'Donoghue <bod@kernel.org> wrote:
>
> On 04/12/2026 23:51, Kel Modderman wrote:
> > "iommu-addresses" reserved-memory node, as the firmware device tree of
> > the Radxa Dragon Q6A does.
>
> Not in upstream.
>
> grep iommu-addresses * -r
>
> arch/arm64/boot/dts/exynos/exynos7870-on7xelte.dts:                     i=
ommu-addresses =3D
> <&decon 0x67000000 (1080 * 1920 * 4)>;
> arch/arm64/boot/dts/exynos/exynos7870-a2corelte.dts:                    i=
ommu-addresses =3D
> <&decon 0x67000000 (540 * 960 * 4)>;
> arch/arm64/boot/dts/exynos/exynos7870-j6lte.dts:                        i=
ommu-addresses =3D
> <&decon 0x67000000 (720 * 1480 * 4)>;
> drivers/iommu/of_iommu.c:               maps =3D of_get_property(it.node,
> "iommu-addresses", &size);
>
> #( 12/05/26@12:08 )( deckard@sagittarius-a
> ):~/Development/qualcomm/qlt-kernel@linux-7.4-rc1-ife-v2=E2=9C=97=E2=9C=
=97=E2=9C=97
>     git show HEAD~9
> commit fd568e1139cc43b39fad1108463d1f7681d82ce2 (media-committers/next,
> media-committers/HEAD, bod-media-committers/next, bod-media-committers/HE=
AD)
> Author: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
> Date:   Thu Dec 3 21:51:50 2026 +0530
>
>      media: qcom: camss: Add Glymur-specific resources
>
> Fix your downstream DTS
>
> ---
> bod
