Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797886734;
	b=gE+cebVIBU7Q68sfm34/9uOsWQkgxp0Gofg4fHtiZSEs/QPktdv6tIL3g/mnQ0hFrXo2
	 yWQn/pHf6VI5hmbimvCbFjNz7v5PwdhaL1faDhq5C7JChhISzQjyMDGZX/M+mKmmCdxhT
	 CKgAVd6AsWEqoEl5Jvn3skMEjX6bovTGG5I/1wqV0BDmJrR9QbYpFxJPJVF0tdAitNjWS
	 xAvsFCWDbimqe1gaRh5w8EvPNxH0HI4dtlH04NdM/p0+IlLHR7XI8ndIKqFSGfajvaA85
	 MJjxM5mKvKP0SUcRbBubxb3eNiZJ8qqJHAC/RejXqikZGffFr/iOEHcLFqxs6nH89Iw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797886734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jHmSrinia7i3WDOTD7HZv7avJ/irt5KomMNDV/AwS4s=;
	b=gWvEAH8h12v9N/3n827OHaZ1jiWbN5VbuRkImVBvBR0iQQBVKi73bqavmAhVieMlwolu
	 pNKAuVHtVu9DhfVMoYnQvTESJsn2SqydId8HO/n402Y0V3IYLLO2RIRh1eInKbm3iT5Sy
	 VmF5p66VlfUOIa4W/ClYjGUEzUmr/evZ5d9VLEzJmF+BAoIidx6yYzEOEDbe+Elu4hFOw
	 jvYhfdejdLL10eGj65UXlQFCqSqHxG6+Fq+5B6erx799K/9ZrsrC2+Vei1A9KBNIYOv0n
	 nTdJmv2CMoRzkRpsr+Wxy/OwOJf/1/GbowVRcEfBPBz7talzK/NI0glAnc1GPExvntQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CFdjcV5o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 571C0606A330
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 20:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 571C0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CFdjcV5o
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-86288992de5so109740a34.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 12:58:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797886733; cv=none;
        d=google.com; s=arc-20260327;
        b=Aw2EiexJNWR+NmrJTj+FkihNN05xT1SfD+WAWhGi0IuGc+W2jAFYy1lJh5g6H6N3yD
         f76Sst9VxHd9qcNvYS3B/Ke+ME89e8OlWiwo+VBZTnig3BvYCsTP3juG504LrdJ8vmQ7
         JEWvUZ1baP5abH0R6eA1We5MGYOFwDBEZx+fygnAo3KzIw26IWigxhje6hjsLiti306R
         fMYTG9YeXu+ivNlHa4EvJ2spDm5VxdOZk/CYriA5yTqx2rfvv7sdflD4mFPz/2R0Sg3q
         9Wsv5YQzYs1qIdjcMx89pbz8y9P5xENVP+M0YKVheWSiw0i62X7MJSgqqzoUILwsZrAr
         cUsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jHmSrinia7i3WDOTD7HZv7avJ/irt5KomMNDV/AwS4s=;
        fh=+Wv+yU1kr/bdILRQkwnlLUmcOT0nGTtqyoY7vfBuWMs=;
        b=Jkq63DEb1Yr2rov14w46qpIVqOZiJg4BQ73eMaJHW0p7dgZQeeWbEqAY39jGo3lGdE
         PYeTDgIEr6iEFx53k2A1urshoV1PANnLWimV4m+cfPrDxZo+fxco0zGf8b6RbooOIaZR
         DehfHtF4bjVCaCsMgA00EjcVAPRFOwT2q8blwvcBnbyYT8kgQ8MopyoqKs0QQSkGiVVj
         w57gpcdVTbLWI+rJIarg2fFSS/K2wMpmrCEYqN3Pbhv0hfSpuCYBnpNVj3lqZkFQqlNn
         r84a1K4YfbEzqDDM7L88SC6BZjFi1TJH885XrtOK/OGhUQGWtSAuyRzTPzFi40WTVovY
         7A0w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797886733; x=1798491533; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jHmSrinia7i3WDOTD7HZv7avJ/irt5KomMNDV/AwS4s=;
        b=CFdjcV5oU3RsODfpzOY87B6sB5BXBmvb0Y2xCOzknsKao2aGQS3iD02Jo2E8XP9z/V
         bNYFvm1XvQb/BMHmT5LBcbB8ss1KwmRh/8dWmgfdTBrFCZ4EmiCq7gcPE1By5eN//QxP
         NGfbI0gPYbYULudc2oqjueEyl0kOGKS2N/t5mHzfxRB9o4+//y+sUSVfOfS9FQtxLsHT
         Ye38lSV/JeSNA4Fp8z4tUng8mfV66WKO+fjoaGiI9nwM+y8MuZAYQucUsVAZPdRqC0A4
         K65vaxKEFo2dUUWnnj4KWTjC/QVU9yAig9EYN1MwZxm1Um5AqoLA6ImUiP/IMMntMOvc
         j0wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797886733; x=1798491533;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jHmSrinia7i3WDOTD7HZv7avJ/irt5KomMNDV/AwS4s=;
        b=ww5lxIGNRE06xgA0DPJRfRaZJLdRt/mHy573J81SOtx9xKKs0Rw7RO44qba5Gs3qmV
         URPq9gtzkDkOPq09iNCg94PFoo1yfugZ2XKZJlHJtb01TpFPEGIXVA28aISQ3wFczCvf
         JAeg7Ai71TbwwZgPfB5X6dhK6voUNPCUaQRxQuGcPj/ufEedJp2d011vQAziKVQHrgyO
         YPmE+VxEhw1o3+Jx/mfY9ReQfC8YUNHVeC/QuvrD/Z9G+XLy/Rq3SxrJnVlhoL47gdlM
         7ClHnn9jkUN3RpjCngbTzWNWL+5D+brNiifiu3ku9SVnmugsFQcP66ijGC7KjyQq1MS7
         KEIA==
X-Forwarded-Encrypted: i=1; AL+hErGwha1b+jqO7tVI8jx2RhVBDON4vg7AdOn3e1xE4dXFuIJd5176L/ZULaiqReeC2SPg3g//NFVWll+2Pn6Z@vger.kernel.org
X-Gm-Message-State: AB4q+uG086du5gPXS+PYTjJMbjUdeT65yuW6tLDpM1RFPnQklO9Sp1Hc
	mBOCF4WwEWVyoLm8sjmOXZuyqfakAiwLOXUTVMKNPm/qR9DOATft+aJKYj+kGR0cKhiXUNZ+/Eq
	mDenWfkjDaM/tW2a7VbQAHY/1yIFdDqhkjQ+z9/ws
X-Gm-Gg: AZFdTZdiJeTbkt6HpAwTpZ1bWS3tyZVJbMTlE7fGH+P1svghTHAdMMoVK2IkIPg2p5x
	2lDHqkwICIl/1wt1K7PF4+tN+iDZX1dRD/700WCORsxBMeSIMatKDxqAZVTx/e915Szag2QDXab
	Rm+AlcGV6UC31hoOwLmhPYB1m3qVSV8JvKJNAwuvPrGHaKPePNR5ww7lnWgyXNr1r4JNUueYYys
	nFNdrTYoTxYMKHwFSjnn/Gekpjwtqyf00xhKPkqwv0DOTMrjDUJdj2kqgHKvfc5IeVmrgEmpLea
	tNuKvRaZIxWPvimQqPViYxxSv9nuOa+UgC5hRUdbk6UOGxRGdyftf/WWf+XOxJPnfv7eGGwAqwS
	UEnjcQXdqGJtf2ZybI4RnSZjTh2de3uhaJJCl2Wam8W4npjyvy0acAlKcHKCX48d8k+t/DiTlYK
	AJ7SneLuU+S3FZ1ma+0W4C2Zmwpz6sIW1LT7Dj
X-Received: by 2002:a05:6830:84a2:b0:864:4cf7:f4f2 with SMTP id
 46e09a7af769-8667b50c24cmr886014a34.25.1797886732873; Mon, 21 Dec 2026
 12:58:52 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216182337.2106581-1-mrungta@google.com> <20261216182337.2106581-2-mrungta@google.com>
 <86zeu4tfge.wl-maz@kernel.org>
In-Reply-To: <86zeu4tfge.wl-maz@kernel.org>
From: Mayank Rungta <mrungta@google.com>
Date: Mon, 21 Dec 2026 12:58:40 -0800
X-Gm-Features: Aa3M54q7tikr8BFNok73_uBYuRYjMXHcb09w59Vw64FuFltGcvSqtscFMUyoROw
Message-ID: <CABz7rdDUE1GXB3BhH44VuZwSC_RGBPOC=-u75hjJYj_yMyYN2g@mail.gmail.com>
Subject: Re: [PATCH v5 1/5] irqchip/gic-v3: Make NMI EOI safe against
 concurrent affinity updates
To: Marc Zyngier <maz@kernel.org>
Cc: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-watchdog@vger.kernel.org, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Douglas Anderson <dianders@chromium.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 1:38=E2=80=AFAM Marc Zyngier <maz@kernel.org> wrote=
:
> [...]
> > @@ -660,13 +660,17 @@ static bool gic_arm64_erratum_2941627_needed(stru=
ct irq_data *d)
> >       range =3D get_intid_range(d);
> >
> >       /*
> > -      * The workaround is needed if the IRQ is an SPI and
> > -      * the target cpu is different from the one we are
> > -      * executing on.
> > +      * The workaround is needed if the IRQ is an SPI and the target C=
PU is
> > +      * different from the one we are executing on. Because handle_fas=
teoi_nmi()
> > +      * invokes EOI without desc->lock, a migratable (non-per-CPU) SPI=
 NMI can
> > +      * race with gic_set_affinity(); always apply the workaround in t=
hat case
> > +      * to avoid reading effective_affinity locklessly (IRQD_PER_CPU i=
s
> > +      * immutable while active).
> >        */
> >       return (range =3D=3D SPI_RANGE || range =3D=3D ESPI_RANGE) &&
> > -             !cpumask_test_cpu(raw_smp_processor_id(),
> > -                               irq_data_get_effective_affinity_mask(d)=
);
> > +             ((in_nmi() && !data_race(irqd_is_per_cpu(d))) ||
> > +              !cpumask_test_cpu(raw_smp_processor_id(),
> > +                                irq_data_get_effective_affinity_mask(d=
)));
>
> I don't really see what the irqd_is_per_cpu() check buys us. NMIs are
> rare and few, SPI NMIs are almost non-existent, and those that would
> eventually be global are a count of exactly *one*.
>
> Please keep things simple.
>

Makes sense. I will drop the irqd_is_per_cpu() check and simplify this
to just in_nmi() in v6.

> >  }
> >
> >  static void gic_eoi_irq(struct irq_data *d)
> > @@ -688,10 +692,12 @@ static void gic_eoi_irq(struct irq_data *d)
> >  static void gic_eoimode1_eoi_irq(struct irq_data *d)
> >  {
> >       /*
> > -      * No need to deactivate an LPI, or an interrupt that
> > -      * is getting forwarded to a vcpu.
> > +      * No need to deactivate an LPI, or an interrupt that is getting
> > +      * forwarded to a vcpu. Use data_race() because handle_fasteoi_nm=
i()
> > +      * runs EOI without desc->lock while sibling state bits may updat=
e
> > +      * concurrently (e.g. during affinity migration).
> >        */
> > -     if (irqd_to_hwirq(d) >=3D 8192 || irqd_is_forwarded_to_vcpu(d))
> > +     if (irqd_to_hwirq(d) >=3D 8192 || data_race(irqd_is_forwarded_to_=
vcpu(d)))
> >               return;
>
> As I said above, I don't think this belongs here. Either the helpers
> are always safe and the annotation belongs to the helper, or this
> isn't safe at all.
>

Understood. I will drop the data_race() annotations from irq-gic-v3.c
and leave gic_eoimode1_eoi_irq() untouched. I'll defer to Thomas on
whether the helper in include/linux/irq.h should be annotated.

Thanks,
Mayank
