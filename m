Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797349935;
	b=Q+s7HouWX8fO01IlHT0SRj/SGjZYec/ipfjYEQsA2+ilIcWEjZTTv+3hV5M+mqJM0/Gt
	 aSi7y/hpy4/F2m71EkZbzJ4JABi5O16XfMI2VYTfLMz8Sr2lmG67E+nFzw6yRULXCZfl1
	 vZN/CeKVwa6arHB0ad0UAMBo4iyOkcKxnHL6Tp3573ljyj8q3sct5XN/rBk31RPjxO1tm
	 FOmH+8MYNCr9IUUOGBpBjEH7qBUEC/C6B/vsvVVxHLUF9xD8KG1SsQwWEPuhiKdnRktfV
	 /Exs0m6oexoOX1thBzY2aTvBf1BmIxeIzAVWw9WpGUuJNqLMg/quQXPJdfMUt3yGNZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TjgJIU6sOcs+iyOpn+K/2UYB0B8SqpT8bJ2jDT2jKLQ=;
	b=T1UlTXLwjgRvyqrcqFPvc3UIhza+y0Piss1oDLFlsd1SJHxjNSxEM+Nwl+HtgiF47dfH
	 YEwO0KtYaS1v9w6N8/7SHwY4fqu/WArqRycKVKDomKHmZeYDIVkBT05FYWpN2ZKNET1tP
	 Epg9bzn7dKZ20iq5GyfRcd4Rfve6Nta/YIvXhoNEoTUAPfewOkN66atsvhIDk0cZcpYvk
	 IuZ+6Sqqio48Zj6oIBJ7Bk9wneCIVSM3hufHJZYIhHM7OymA9XgD/y7hKUCTsROt5BDhu
	 sCwzJp7itcpCKLkCuCWaFph1KBb0cvP95EYX5hiZy5qNZAyWkNMc0MU891kKzhwDGag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oXyT0uUN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33816606A33B
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:52:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33816606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oXyT0uUN
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f11b4d6484so1454305ad.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:52:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797349934; cv=none;
        d=google.com; s=arc-20260327;
        b=nEEIPyq2lMNyT5R+H2IxHLABbT8z51f/TpMvCORXzxG8zSzslpl8NyTUwmbiyCfqlv
         FxRJZLuNoYqDWq36ez1dKG7BMLphE2yJmrNvTMk0JJqCKPlsu5row0Lj87GFMnccT4DQ
         KEbcmxneRMEJ6DiGFX7i5yO3yjUSejAECEks8eFXYpRFQ10nVoRQmGCh8rgubDoAhtkT
         pUl5aVE4uKFkNSMECzs7q2MoY2/2YloZByLHBFjHWJ9EcNRr5asZeTTqZniMKu5yfswH
         GLeAzmQ29rTr/NBKg1W0rNXkefLnx+5M2cW3XwVnQwu5DujjBm+IYMg9Nnjb2gDLEflZ
         ax6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TjgJIU6sOcs+iyOpn+K/2UYB0B8SqpT8bJ2jDT2jKLQ=;
        fh=2fYPLgNg70v8vn/g7PQ/us04JstZT6VGzp7pCO8cHc8=;
        b=gzNWVVmYGDqQgjrbhCh0Uq4fBfwcApJSu+G+cPX7XTVMtfIIKCxt8LsMsHOoPIA9fU
         YnK6sWl1JPaTXviC0pmNXSG/xpqqH62O53fAdY2vxWiYMExcSsYJo/3VeHteqG83gwpZ
         xN1bBU794DW6tlXXLLqhR7xrjLlyLyqQ5MNX2C0HWjJyQUziPxRhieNs6BDgxH1FWnCp
         aL+VTajCOHfMwdFkVGLTvSPsuG86dmrm1aGpRD9IdKzmtRFiJdkjUiJZN6EeUmgCwBIj
         k+sjEadAiSqJSnP6/BBOKMijn40moKXu6UrwNMzLgWX1QtKgB/gWV8ECNm59lhhAB9+6
         YiDg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797349934; x=1797954734; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TjgJIU6sOcs+iyOpn+K/2UYB0B8SqpT8bJ2jDT2jKLQ=;
        b=oXyT0uUN970VahkcsCKucmTtUG5MNOuc2wOqKtZErNmZyzSN423hEPV9yanoCF32yX
         1a4s0j6Y00XY1l2vVEJ5Qz0Lf2Wsp94Wi9s/5tITUYluzWunp3mpXPsDO93Rz3D6tKqP
         yamlPoSOIYIBgr4rVPAp3CtvjUO2feVio3+4TuC33N0anG3JDD5x3Oym1JSTTnRj+hh2
         Fcn5ljg/4e8r4dv+ZP5TyWySTnDqXNIsWuYeEVzlA7Ri9Uoa5tbSRlPNuew+RhNtX183
         dLj7i6e8lb6rf1Ds26TSyd7vN2EdBiLkyi+6xhUnXp78GMJ+SkNhts8PYEMV0ti9pbzC
         lAhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349934; x=1797954734;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TjgJIU6sOcs+iyOpn+K/2UYB0B8SqpT8bJ2jDT2jKLQ=;
        b=yNFF0No9RMzb2Q6XEqfuQR5Zf+bRwtyDhYVFtiHs38thA1V4IkITABiEE0QfYp9wZJ
         B7ro+3LoO5DOOSJwjYNXGyTiVbynFO4w3XCbhSHCIz0AmI2GC7GnaFrrZZ97N4nVMGIA
         Hqfs7w9O+5/NymfO/tIAT3ro1Uuq12gWgn20TzWg0OYgu1/KI7c1BI8eF2psNNcM7Xx6
         f175ikyBjzhi9BVVl7ada1oV9ZCKysDM8kKAavhNcN/JaI1M9sKlVS+Qc5wcYALk/R8f
         QvMUgBCk/YSNkpJUQmcggCIbh9G9VYPjxSvq2DLpUvmRXzJmSPak5aQ7NsPSPgiE9EFj
         sdFw==
X-Forwarded-Encrypted: i=1; AL+hErG/fRAZEow7YpRmw+w70/GK0eEqTdT3mXLI8IRfn7qdkWPLwU6VU4zkZ+u1ugUsnbJbmqUilgjzcLAKLTWn@vger.kernel.org
X-Gm-Message-State: AB4q+uGmfqfjON6gOwK/fDrQKVBTa9+6sTtvI5BeCKUWz+E7z2vqZmSU
	7I0VWLA+miBWRlp2pRiQz7fuE2Zpk8CkrT5L1h3D0aVrkWSJuF6aK+oPFzy45B7n+bciXrWbbFV
	tplkwkXfJNMwy9DwgvFk89xmNQf53gTQ=
X-Gm-Gg: AZFdTZd0Z+jvde8K2n4sKCbdH94xBVXQdX1iSixovfTC/AXHaPxUGdJ4e1qBHVCEYL2
	y4vlIscEtkoX/BkDCiNoWJBSN3/X+i9mutoNNnq0e7umGfr+1SGc10tRtFmZI76lGH4MaMhJGgq
	Bm+s2ejDEKnpdy3YndqgI385ap7uwNsCBlbD0/C1pF21aADXoEOTgOZEUwB0u5HeEpG5cHgZ7aI
	q/WBi4HMlWes8EIKZAd6H7GqQ4jOPbd+GHtG7qbPMbl+TkGgkICvq5c7rhNFE/sVLTgv1w4vSg9
	tJD7vLdYPugYtO9YP1BjIuxaGwdhg+gsSqlk8oU8RAemBNZ8WwUnHW3k24U22rQiiAnNNjoGKXR
	kj1OKEoIpKKzPPSFXUiHcHa/nTVtwDx/Z61D1UWL36fPmoGIiEXTnIzBcmCeQzrEL8yW9el05oF
	CbDx1lapOUxFjWOvIYFes5zsv/5sH38dirhqU=
X-Received: by 2002:a17:903:1aad:b0:2ef:da10:beaa with SMTP id
 d9443c01a7336-2f50441f19emr43321535ad.1.1797349934366; Tue, 15 Dec 2026
 07:52:14 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-drm-msm-preempt-counter-v2-1-c4db29e89d2d@gmail.com> <6d804e62-fa3e-4fef-89e6-4e8082ef3a5a@oss.qualcomm.com>
In-Reply-To: <6d804e62-fa3e-4fef-89e6-4e8082ef3a5a@oss.qualcomm.com>
From: Connor Abbott <cwabbott0@gmail.com>
Date: Tue, 15 Dec 2026 10:52:02 -0500
X-Gm-Features: Aa3M54q2nPzNvV88m26usrmHl6bTW7hSwAjBHX3tZXATXfC3UHx4rgFIOC96o5w
Message-ID: <CACu1E7Gz5S1wF=S-75iqkwDToYjJq4q4hNknVOhC8Dmb3oSotQ@mail.gmail.com>
Subject: Re: [PATCH v2] drm/msm/a6xx: Create preemption counter record
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
	Konrad Dybcio <konradybcio@kernel.org>, Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
	Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>, 
	Jessica Zhang <jesszhan0024@gmail.com>, Marijn Suijten <marijn.suijten@somainline.org>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Sharat Masetty <smasetty@codeaurora.org>, Antonino Maniscalco <antomani103@gmail.com>, 
	linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 4:02=E2=80=AFAM Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 12/10/26 3:58 PM, Connor Abbott wrote:
> > When we initially brought up preemption, we thought we could skip this
> > because we disabled save/restore of performance counters. However it
> > turns out that the counter record is also used to save/restore
> > RBBM_PIPESTAT_* counters, and these do need to be saved/restored. Creat=
e
> > the extra preemption record and set its address in CP_SET_PSEUDO_REG.
> > This fixes save/restore of RBBM_PIPESTAT_* on preemption.
> >
> > Fixes: e7ae83da4a28 ("drm/msm/a6xx: Implement preemption for a7xx targe=
ts")
> > Signed-off-by: Connor Abbott <cwabbott0@gmail.com>
> > ---
>
> [...]
>
> >       ptr =3D msm_gem_kernel_new(gpu->dev,
> > -             PREEMPT_RECORD_SIZE(adreno_gpu),
> > +             PREEMPT_RECORD_SIZE(adreno_gpu) + A6XX_PREEMPT_COUNTER_SI=
ZE,
>
> can/should this be a separate buffer?
>
> Konrad

It could, but I don't see why. We have to create and destroy it at the
same time, and it needs the same flags, so it would be more code for
no benefit.

Connor
