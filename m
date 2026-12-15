Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797351622;
	b=3+1i3qpl2s5rIt+bx88meavB10xWZQWQa9Sx+zJAqW4LJtifcdGRwqTbRe82jvYHx7LT
	 KOTk1peOZc2ZGx8tRK28DcciRTy3R08DcSJdQbn5y6kHBqqe15LVVTfr6jBPMlkU5EtwP
	 sarYSFFjk8+T5bDbkHuHSSypTYBY09/effyUgobpmSDqDor8noU0hjjdVBHVRxavd9KZx
	 HXau9DR4wxNPoYSScjUX+V4N4DGo/ctR2MfqF8ND5jmA0tmL33ANmZDuCjOFDh2vNYFJz
	 JxAAZTtLN6WXWhHTvYa4iR7B2V4WrJCZ48V6UDc2Hh/Y21V4ayDJpdXscUcFXvc6fsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kSoN1SZgmyyMAYckvf5vyfFnjZPMcX5GE8QonztojgM=;
	b=ToHp7BiNg0uqG7sEzyXiw/QjlrvQ2zRXVTuKRlwftPVSMFV6XMwP9wXYNl9Qnyo1UgB/
	 rBa2mejNBXEk9LBkFDeqNxanQBvxnUI0nLcdvYSEH+oeYMlnwfj/lqHW4TgElPPjHcFnj
	 v03uJ32eiW996EFXnhO2kjbSPneEHr+cfj6d97y5AyX4QqSiqkIRD/ZhAjPPKANBqdzCC
	 CMiW5pqW950F8g8617jHObzIKfcZgVCB4yqpTBdN+tDrKNnrxlMFEkDt2g738ekLUdkiZ
	 DPhMEyGvqn3GMTHlCeHKuJPtzhEZAnjLRloaLFkMntdGgbw9iXA1nh4FBlBv6t25ocg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xitWh95g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B4A5606A321
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:20:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B4A5606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xitWh95g
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b8f071259fso125463a91.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:20:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797351622; cv=none;
        d=google.com; s=arc-20260327;
        b=lfKZeoRe6vhwIayxc3HEpXlusShN0vERR1Z0mvfmhHA9DH4DjXEs0vimKm+bKLMg91
         eJRei/UQbwr/DSKtwgsIiMCkAW7gyWkq76pkRPK4SvMeYwRB12FGHP3PLA1eYKEaqV3c
         3WDqGk9+OdwDXKkKxZqumZcJ+lE1HdlhJxPR36Y16dp6aK4t0Xm9T0AVQmjPtwHaOZ0c
         mWBhP4QoxuM1j9lNO5XgMX6d1/z2cT4fxQ0Yd+QwtBW/DUdrNS0zskjyeLfrnBDiK+Xg
         bSfDohMcd995+44/E2uZLLIm39LD/kNNgYkrtnVxwBtT14bHDuEvyDwA4JyMPK/hC7a8
         U4sA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kSoN1SZgmyyMAYckvf5vyfFnjZPMcX5GE8QonztojgM=;
        fh=BspVrhWxk1N3HuyceIWjH+juPCgv0m6PZ54mkWgcl2U=;
        b=cwWYB/6RGsMuK8BBApNa3cvAocmmKL4ZpElPXPyfrHDYo6EvYul1j98N0Sg4YNrY6h
         m6I5N8wjJ77TgUaTC5rTELG1Num9tL/FRn1mpz0W577Z96JoI7/LuxX6R5dZHYlIC4qA
         z6JwM5oWmjwadumTzHdoaCF+agvtYI0+Ld1PmPr35buP2LvwK0F0a1U7gj2czCKqsVOa
         2hfD7Vs4ehcVyy7oDy7Prxn91e6fIuSasiaLisE2fpIam167bY0RiPwXV/S+nTSg6A51
         426VgFopXv+rk7JGKFSMDa6RYvniqiwS/a3H4xfALX3LBkem5dpmJoyfJ8Xtg9S0aQ9j
         4CBA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797351622; x=1797956422; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kSoN1SZgmyyMAYckvf5vyfFnjZPMcX5GE8QonztojgM=;
        b=xitWh95g8Xiihid5Y12uj4kB+fAk7FGLKtkKUr6t4HGn9N7OyE8oT+HDWMg2s7sswE
         Mu4ogjvb60TVi6t3GjBjZI9O0a+zIU57nEfTgd+aStojxz0VgG4xW63gTX441xQ80KoR
         4plaelCNZyYAFWxzeedZLtlSoa4fJDymcCvdH+s1rZb7lRYq5QEp9eIpiruKorGaKdY/
         ESYkOj8y1BooDQ8n394LzhUonHEb6EnSdvuuioV/0+dMHSDMU7LVasGss/2WPX0bAH2c
         U+O6i1mx8q/5CUMUl6Ujrp0YaB2LQLGOs0qThEplObGrWWQEEPqB9QzZ8b854Qf6gDHJ
         n5Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351622; x=1797956422;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kSoN1SZgmyyMAYckvf5vyfFnjZPMcX5GE8QonztojgM=;
        b=rIEE0X93LY/PirGWH7Eer5OPOD74AI7lq9qw4PVFhm8bUMafGGv0Kuz7xfdVzslw/K
         N9aXNjdNzeG9o1Z6rzIUwSTokfrg913N3HsWpkIQ4fnB3CPoQSUnWA1BpaurL6ylXkmc
         MUMS/8+R6PTFqe3GsJQHnBopFhjNFpx0MvGuIekcN13TZfaZtyy3syrZKhiDgp3ORTTn
         Y0HyJAcKDmscUVQnhBYp68b2S2hCFzqVnOrfA+T7q0PbLzybO++NGiZ5EZ3dPWNkEp4f
         c469rJQTHcqVVB63iU+a3eB7sqtPKNLHrH7l/ptqU7vgm2jBTxmm5RFz/bZis/9XbDTU
         aDzA==
X-Forwarded-Encrypted: i=1; AL+hErFmOzQjlLlovD90RazPkod5AeTNpgKCr93A+Ovy79n+gk35/7FCNE3FEuq6agpdNgw9wWq3C3uk0Lpj5Fmb@vger.kernel.org
X-Gm-Message-State: AB4q+uG0S8l7PQIVEabT2TlvJt8RFCzCfzd7Xf7Tw3HQXlPGdSGYiVv/
	8rZmAKoD5ObqDuIURvvn9RnCMpeAaDfG47zBec6b2TnIwxUmnIN5Dc1ZJtHpI9Fo/7HGYdiZc2r
	e/X31gaSKwcl5OOM2Lo4SUpycE7jud8A=
X-Gm-Gg: AZFdTZfXC2tfQgjKHAG8G9/oGyd/TFbsPUHtM/1TDzonocLXnkDq8ok8tEWP7zszAyc
	GssyfDAU/BqWsKFT7Gf3Kw3hEKRrOLoHHe4A7gj7DhXHMsWncwJ/Zu8YYMtK/+YhmlzvMUxIS4v
	EmsIm13QHVJGumqLNsbuIe8YkLmcxFRJS/02yfZhGqu76w6k8JIR7Y2uwwFyU6N0UIoa3/N0KaO
	FuPCXS2etY4d2hgefY1RHOg81WplBK83xGURfd/qw1S68KN3E50v4FYWZUyuQF12JByTPHEa26W
	hh4w1lY+uclyOLASe+K6iX2W6k/m4XNptNSwoJxvfjs8W8UD8wIKgsKUV7FMVwT+90b4SDexIUU
	+a8eoirQ4p3KD9hxu7anNp2rKmQNG5ZvehbysWfVa+r5GA9uzbXjWw1bVwi00+6CKhbIEkfuvdx
	aCuvMJYYthB4OqCA==
X-Received: by 2002:a17:90b:4b85:b0:3ab:a188:b898 with SMTP id
 98e67ed59e1d1-3b945eead11mr15952a91.2.1797351621551; Tue, 15 Dec 2026
 08:20:21 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-drm-msm-preempt-counter-v2-1-c4db29e89d2d@gmail.com>
 <6d804e62-fa3e-4fef-89e6-4e8082ef3a5a@oss.qualcomm.com> <CACu1E7Gz5S1wF=S-75iqkwDToYjJq4q4hNknVOhC8Dmb3oSotQ@mail.gmail.com>
 <589d8791-4e48-4299-a9ad-0f16d7b5c867@oss.qualcomm.com>
In-Reply-To: <589d8791-4e48-4299-a9ad-0f16d7b5c867@oss.qualcomm.com>
From: Connor Abbott <cwabbott0@gmail.com>
Date: Tue, 15 Dec 2026 11:20:10 -0500
X-Gm-Features: Aa3M54oTDrBhTtbV07uKtxE2qAe26lMEDkeXRoCr_-uOFTXZXnakW7AR923SgN4
Message-ID: <CACu1E7Esd8fXv9dXCwEwPPGOVc19bSt2sweOVkKM3eDb_pjdgg@mail.gmail.com>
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

On Tue, Dec 15, 2026 at 11:01=E2=80=AFAM Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 12/15/26 4:52 PM, Connor Abbott wrote:
> > On Tue, Dec 15, 2026 at 4:02=E2=80=AFAM Konrad Dybcio
> > <konrad.dybcio@oss.qualcomm.com> wrote:
> >>
> >> On 12/10/26 3:58 PM, Connor Abbott wrote:
> >>> When we initially brought up preemption, we thought we could skip thi=
s
> >>> because we disabled save/restore of performance counters. However it
> >>> turns out that the counter record is also used to save/restore
> >>> RBBM_PIPESTAT_* counters, and these do need to be saved/restored. Cre=
ate
> >>> the extra preemption record and set its address in CP_SET_PSEUDO_REG.
> >>> This fixes save/restore of RBBM_PIPESTAT_* on preemption.
> >>>
> >>> Fixes: e7ae83da4a28 ("drm/msm/a6xx: Implement preemption for a7xx tar=
gets")
> >>> Signed-off-by: Connor Abbott <cwabbott0@gmail.com>
> >>> ---
> >>
> >> [...]
> >>
> >>>       ptr =3D msm_gem_kernel_new(gpu->dev,
> >>> -             PREEMPT_RECORD_SIZE(adreno_gpu),
> >>> +             PREEMPT_RECORD_SIZE(adreno_gpu) + A6XX_PREEMPT_COUNTER_=
SIZE,
> >>
> >> can/should this be a separate buffer?
> >>
> >> Konrad
> >
> > It could, but I don't see why. We have to create and destroy it at the
> > same time, and it needs the same flags, so it would be more code for
> > no benefit.
>
> Non-trivial sizes bring about non-trivial bugs.. Hopefully LLMs can
> watch our hands there.
>
> I don't _really_ mind either way
>
> Konrad

More buffers also bring more potential bugs, since there are new
failure cases when only one allocation fails, more places we need to
free it, etc. In this case it's simpler just creating one buffer.

Connor
