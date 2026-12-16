Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797386286;
	b=ZQNraVCDZAqE8T3ak9REinuK6FSc2rnkpsuU2o/7uOSEjq+GsjJwv378u2L7ZIXafWu0
	 /fHdnb01HoJ4hHH3yAPejVXGRS3ZFDYZBwiV73uC9Oo343lcxsCDk6v1aV9witmhT8ePt
	 9zyRD6OAEMkiYWPBxsxmMp6+H0yP0KmTSOaSUzWalcla/9EN525NgQckFIn+6S6huddUg
	 +ZB9Y2u2OyS6VsnObxznE63uITokyoQXqElqJ/DYGY//oMqYmmvPGnozYv58mJTuWzB7h
	 NL0wr+BhRy8TYNuyNfYVrOqIVKgBibaumyk+WjBEK/p6BY6D4bqHOeSozfGMhBYUqGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=sEady0uiXJV1zrt7ZdmhCJGuq1qwWK6rl9YqUcwIVgA=;
	b=tc6YMX2M9v1IGTpa1KrnQeygCBfPXLJLA8BpGNhYqMvrKVvXdd3K3WwvtCXS4KuxkXHb
	 hasc5mbTdjuL89qoCCTML0imJ6TU25Gjl1vZwnjxnKNx1KdG+8kmKa1znBdd6xXu7HKJ1
	 edfKnRgorKkBrDP9p0+MYGjQ4aQHsXh+1gkYjXxBkkoaFGerL1Q+9cgc3rBE540q3pXx7
	 Q7IejYXqnTN6vOT9CMxWJ11ymKEsfja5dHI/bq59KrrfyI3r4f68RojXJ8ZRTvRGV/Phf
	 KGBOGVdoqaum2zrYHEXhZ0Bzd3BWK6s/hzI+YIkQkjPmjHD1mIWGtzt5VDoy57Dna2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nQJbX8F0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A4DF606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 01:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A4DF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nQJbX8F0
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-921df8ee95bso13050826d6.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:58:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797386285; cv=none;
        d=google.com; s=arc-20260327;
        b=YHYaUrzPxvwhWrFwjorYduBn9pBy6bkFvIBBBMd9WkpcsJQugBZsDMZ8Cte+7LKsGI
         KGzGwU2cCmdZAXHxADb3IZIvrYYHvAMwbyWukryF0SfkwWiQ/TMWllLffQTzr7LVUQDK
         DJLdo67ZLCvE/ZvL8dUL0FSMgagtGGQ1rEDqcTb3MGWOx9VtjxEGDyhhpXtsIHhSYhzI
         XmLBsY4mCSbrxdy5DkH+hcZUtZGQD5xsET7SKIcr/LPUagTTQTS8IF5D3InBsnM5Vj7c
         Nwhh3HncYJMxOo26PXuN5pxvpy9FQkeWkTy8kpznYMuZoSt+EW/6qGjDBqi21wEj75mz
         WAsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=sEady0uiXJV1zrt7ZdmhCJGuq1qwWK6rl9YqUcwIVgA=;
        fh=YI4RlstfB+rjnDgbvr/q3shWwt62m0qvGjyBR7fJxTE=;
        b=V+wZ6LEXnSEElTKzEMCWdbpXRvaGIyYwlqpXfGvFSvM+TyUDOWBuX0V85g2vkfGkA/
         LdZ/2RAr27KLWraIG3nQdG2WuqbN+8KIKJsMHxe4AD2BzJVVs7N3neZfsg2Svy65HcjX
         zNpP6CGM35sa/m6ntztT8BUBw46sGYTwMlWZ/wKUS/bg2aVc0o+zhh4GUlWNOq2Sts+e
         UPtSLTmCTLy27vE9cjF8cOINokUBTYpmTUaidFXUPn91cBCLZ8rxQkFrTbAYY4TAWkSo
         GXb57+2fMDU25l3A4xPO7DJZ3RbBOJ1q0mScFFEk8RL4HJiN1Ju4ZXsDh/snWX2KTn0n
         +I1w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797386285; x=1797991085; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sEady0uiXJV1zrt7ZdmhCJGuq1qwWK6rl9YqUcwIVgA=;
        b=nQJbX8F09pdHzVGCbAa36+dlnoWsc3utbOMXquYTLO7NQbGFmp2SGO3NiOUAaqSONy
         iNLec2dXLBC8zN7+dlhl0bAFOY0pno7ON/fJdD1U4flBS39476kFhELBSWGvmwx3N5JB
         GRVAcdpxg0RL3r3Sc8Qw4UCIRkJUCjRH684z9b1gOLNVrDu9X2S8LJzE0h6vI6RSx+yp
         RtR2i8KLFdpSLEY8Et0GgeoS2lTkJxbr2qpBsv15/ReL5XGuhZVfuaREAX3R0fUd242w
         6STUiyz0PxNiy98qp1QCTJasIeJYn+lkFysZcJc73CEY6HoqNpaOO768q737sXR4aEQE
         9CHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797386285; x=1797991085;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sEady0uiXJV1zrt7ZdmhCJGuq1qwWK6rl9YqUcwIVgA=;
        b=J6G2zJanqJ6hQHN27yamUwGNXny/pefWWRmMt3N+VJLZeIgCs6dIh08tK4amw+KHEi
         R3B7idtZGL6KpFv5NTsClf+7jgzOtg9pGF+6o61/ZQt43fx60Q0l1AzybFCppD0J0dDR
         B5d0uQQX50vXH88ZaMOBVJ0y8lmcpxq/dIasfTCGq5KW9BCDk3jafFcYsAyb31Z+eQ0l
         L/AIj8PO1TwJE5FoefRofM0/hlZ12MLDrjyDokYlncDDpkGauXMhZ060Du1PLZLcFgqu
         //jdlD9aHw6XI6sUiONBkXbVqYoD+bTZuE/95NShfrtDi86Wht1nJ70LjypfSAICv+v6
         rtiA==
X-Forwarded-Encrypted: i=1; AL+hErE0cRkdCRaLxAnLQv86bGbt32gnhzD47k6v8+VmO3GY7F5BZ31yk2NLXOWu9ssIM8N7+jlteoiztCiHrTht@vger.kernel.org
X-Gm-Message-State: AB4q+uFd7p4ygNrKly8K6IVJP2L30qKh+0Da8CFdEOztCx/3E71kSW5c
	KPHxjgWfeiOfNP1OGnUxqfD27LjktfO0o6OIZDnTgmlVLQ0S5xeWwNlmk3AW9ItmY+OSQ2a98nS
	+qI2Xb/VWqw1AwpWuHok3oIEZ8dejkCVF1KebtYs=
X-Gm-Gg: AZFdTZe+rLDewL2OYlBQJp0fkTxgfCYl2WrDDV2DI+ccqSgahsQL40RVrBwpDNd6hWz
	zPv8tgtdq2s0dlrXZN9K5UupTVP2FltlHLdRXiUWYbi6v8UG8tR9h1EpRteBYAf2P0RlzJ3gClb
	abRPunXbmdFMshPRuBTCfLy9Z10OTMOV9MhYTX0JOTNf7OCrfkUnlzsmU1vXVYVAEqx3Rzgd0K6
	BA0gEqOtB/g6mlMxGMH6S66uSTCWqZ20ek+baleQTVM0wbrVANCVm4HLrgVJ/GoLdo5eXnbfWTK
	RczKGWXpASJ/bdseuUBbNf1xOMgdi/6tqbk0QFLzoGdgukVi/74nM/FErpFAz+LI88tRl6tyFBS
	EshnW8UHTl6N0ligYmSQuVPuUj1AavNHedQ4ZPQn65F2SHgl9a+yxCgXgtxXHwYxoUkG5qHOGM3
	PSNQTfYTlmz3PXLLY5iWg=
X-Received: by 2002:ad4:5d42:0:b0:924:258d:2158 with SMTP id
 6a1803df08f44-924366e182dmr18133016d6.26.1797386285221; Tue, 15 Dec 2026
 17:58:05 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 15 Dec 2026 17:58:04 -0800
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 15 Dec 2026 17:57:48 -0800
From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
In-Reply-To: <7608bcf9-5328-4205-90e7-cab94c899394@linaro.org>
References: <20261215-camss-runtime-resume-cleanup-v1-0-5a262995f188@gmail.com>
 <20261215-camss-runtime-resume-cleanup-v1-1-5a262995f188@gmail.com> <7608bcf9-5328-4205-90e7-cab94c899394@linaro.org>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 17:58:04 -0800
X-Gm-Features: Aa3M54qU05H4u_mGxRMtgOFV-rMEhIzVWl2x2UBfEIhWrhvk0TzGyMUHImCJxiA
Message-ID: <CALemegGcHFC0CEqbKvZ0nYogZ7yf8w81x_qfrHOY3X8V+O3gaQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] media: qcom: camss: Roll back interconnect votes on
 resume failure
To: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, 
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
	Loic Poulain <loic.poulain@oss.qualcomm.com>, Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 15, 2026 at 02:47:50PM +0000, Bryan O'Donoghue wrote:
> On 15/12/2026 13:12, Lorenzo Golluscio via B4 Relay wrote:
> > Fixes: 5ba38efb2622 ("media: camss: Add SM8250 bandwdith configuration support")
>
> That's not the correct fixes tag.

Hi Bryan,

Thanks for the review.

5ba38efb2622 added the four SM8250 ICC paths and the early return on
icc_set_bw() failure, leaving earlier votes active. The leak also
reproduces without the CPU latency QoS change (b2aa42597d06).

Which commit did you have in mind for Fixes: here?

Regards,
Lorenzo
