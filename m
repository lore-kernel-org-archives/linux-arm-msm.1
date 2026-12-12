Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797037682;
	b=mUTTzEe3Lto4A/i9oNTc7fUzqoqCW3OGOj/asvlzNGi1yZzeRwPmO9f7uj1DRwRjGTHZ
	 RBhuNhz5WRUuhEThKZ+3FtM643CAjNeNE/Egf5s2WWUm/OJxZb6pH+RqPcRifWY4NQ19C
	 cNmjSOzGJPksGjKW2R2URTVbAYFShTb1zIpkAAj39wPJAfzDiTRvYiBpXmEjjW3mxrkDP
	 S8I9LFmUqDJFmRJBnT5AWYQHI3IeRorqdJzT7DsLCn+aAhFCz6tVzjO/EQgfySr0BVAXX
	 yTTo6+iwqPfIpDb/LQK4A1AEE8MRuFnb7vVo5KTRP+kARBOiR0PkRsRCgk6vDPMug4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037682;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iYbww7JWNDpQuMfWl4sEPLOlRadpWYu1kGokr6EJZ+E=;
	b=KYNvqnUD7Vx4e8GiVE26rg4TgeTdW/e4LP+bIaIe9sOSySrzQzlingVq/GT/a843s0h/
	 a6z3OedUyFmWSCeC5AO1tvehmzMT3hEHmOeyDg+lzWKkcx3ajjnWy5Gaqw8pkubHxgTNO
	 wucWyv7wmrPOdxYKgj+YiQhVtZQOSOcFDyiKDqNWGHDAPdLGSUtbPncOcBDU77c5SgK5Z
	 odk7bEGrC55qwQPrlRGhl4isrT7EZHk7QBWbMiIjNyN1jfCMrY0B8ZWN83Da3bzXV+Mi4
	 rwf/H2vp2579SMYjmWk+pGWtME0vcz66oTRJ0too8+itRFBReIQTZKHss2sqsbhvWKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WLefh6HZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF63A606A325
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 01:08:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF63A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WLefh6HZ
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-71c590bc244so266184eaf.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 17:08:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797037681; cv=none;
        d=google.com; s=arc-20260327;
        b=fDdNIMJW29RH5tP/utyQt/rBwXpxDKNfzuWqnYUvl3ClJucdrY6pCx0r164mhygUWA
         vjgaasTKUD7Vhd5oVB7APoNWG8zBve75FA1eyW+6bMUKhErJorGKoXRGS2wXBSHm8Do6
         wF7+FiZ5QPL8Zo4fPnvGVwq1eziNC/YQ1sujgQ63CAqAWUHVuyNNSQ4YhJQHTEGbaJpc
         xWykvy2qyfNVslO+gS/rngmaQGyr4wx0ZmYLUERGg2f9w3RnJT4+QgsVAoxt94ayyWQP
         Y/+hPzepX2R2sgdesHMJXf+ns+4GbZWCBnfsFfft0BxeKBIaQLJs40DYNjdUjyq9R2/K
         694g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iYbww7JWNDpQuMfWl4sEPLOlRadpWYu1kGokr6EJZ+E=;
        fh=oAmpnA/qGMNs3R6QcKpriJf5zUrAOmjyR9UW/Z+H+/4=;
        b=dhHiqWz+ymKmfkhQHuvK6iZoZ4bwAQPStsBjrfplIm5hvbnYx3ZV1DUnkybDaSVvyl
         iYv1vNLQzlc6wlGOxxiBclqDdhEcyweVYbCy+x+rkEOdXBfDhAV9fogb6p1pe4/wbWUO
         S8HTAlPu6jj5mT/7pU8W/y6xJBRiSmSpoftLy4z4eZq+iv0/FC2q75pcTWipvnDiJuHy
         sMNlpiGexLPq2wRWOQUO028N6VhL1qgz25YVU8RRrtA7rXmG/c9XIB/burumq542cWGJ
         Xv5roii+3KslbODC7NnElGP71wPbCLoL8k7XNhiWiZJbuZhR67T2Zs6oFB0A1d+1Xzr1
         KiqQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797037681; x=1797642481; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iYbww7JWNDpQuMfWl4sEPLOlRadpWYu1kGokr6EJZ+E=;
        b=WLefh6HZjqSOBq4slPpoe98uRpRsRDM/NfttZfD7ISvOATB/jgrGmxZJwa9d13Jg06
         AfQrHbMY3FDnd6oTN5VkiEbyqGJ3tMJzaNU+13swt3midJWScM7oZDRcXcx5jdIcqar7
         MhzFyMPT8i7ByvOQduLgwhDBMURvy78tifSAU1KDr0nGzu7ZTB/TPbAOsYod+6nWXz44
         ITYiOzjomSDmMmgVTXh5qoiVpH+nh2tT1IWKM+7bzzxJkCRsqUcFn1K/VMJfynanPpu6
         /ViKr0odkku7Qwq7s4V97NBu9ezwUnZ9LhtTl2dvUYnZNOrH81NseONHrP0M5/BsGvcT
         D+Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037681; x=1797642481;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iYbww7JWNDpQuMfWl4sEPLOlRadpWYu1kGokr6EJZ+E=;
        b=aIsx0UZhBepxfCWmFG/1jHA8lWTmm5jOikZ07Kdgk3Achep9Q4oGwbKc49hy3ESoOj
         JvyG04EFtlxkZeLCjBoc5lpVNh37MYiEX43LVa7zzDbAh5Y1kP8uKud5COvzd9WNHsMO
         QicThc2LNnXT+kmUUOuegWwi4TPG7cKgt3JjYHh6XZJk+q4beuw8r4x4dS4wWlYLEuZW
         b57z2O698+EiZJdibfYZT+FqdtXWC6wn0DqpZ7uKuBiPHhhvkT8EQipWkZ+3mICeFiKg
         LquxlqrI2Br40zaY+lcvxqViq3hGvbhOCCvwihKxMWhv/BnTDs+nQVcX321nyce1BvNm
         TYfw==
X-Forwarded-Encrypted: i=1; AL+hErEI2ov0VlYxChT3Ov934AWySwcMz3YWA1oHdGQka8tkCKo734I4moSJl5dMoUgm91lOlav7gb2QJoonOLZ8@vger.kernel.org
X-Gm-Message-State: APuU4Z/bmJEDciCmDqrInaPg3RXOaj3MywP0TR9GYXL06bs4XU8rfzUd
	rZA30P6JBwYRQ5Prg/O3AT4PS1iCXxLaqODnqDgeoM0byD5ourRgt/eo9OczdM2LjK0b3JBOafM
	L8OUmNYB3nix2IuI29TUXUDvj6GnovLtZW1ENLRd8
X-Gm-Gg: AZFdTZfEK/R4aTfU+00Rhdpb+rD9xN7UfEV7jPLPU10L2XjX7XEGKpguHSAnvqtuEZY
	VGKEA1oucScwN+UPcLDbchj1tgJSgNqIf7R5ngJOGFKo1nc3iCdQdvoV3TPS0UplTJslEFby5GO
	35tMkKcKvNzhD6DweurKF6ob2zhs9S2F0BUKWQbs7IZW2WyOFGXTAj6Ia2ZKceo8QrBXIQGiPp9
	dGLc94RSgBs0UheSzgOv/iw4bYP4cyxRgOIJrs3RMNwFaddVUGoIkYbfhGe0oRfS5CrgFCm8P0s
	CutCQ6+K+ZuPuhceD4cdAFD/ekUjv95b1AJ22n9KDOL5dcPUh6Lz5P/i3wKsa5m0UNI/uF40onu
	2S0237mBC/ns5iig9VN1NTv6zt1ATu5plJy4H7QevJxjzYKcmGc0op0jyn+Z/u9+4GqLi5K/ZCu
	KibTRwMVIkjd4C6A==
X-Received: by 2002:a05:6820:210:b0:71b:416d:eb26 with SMTP id
 006d021491bc7-71c4cf03bfdmr3709431eaf.24.1797037680373; Fri, 11 Dec 2026
 17:08:00 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261112031629.396819-1-mrungta@google.com> <20261112031629.396819-2-mrungta@google.com>
 <87a4mbfimr.ffs@fw13>
In-Reply-To: <87a4mbfimr.ffs@fw13>
From: Mayank Rungta <mrungta@google.com>
Date: Fri, 11 Dec 2026 17:07:49 -0800
X-Gm-Features: Aa3M54qQumEdfjr-IEsPDEOx2Cw2s4PlMggrI6uNDtRGpPaqrHDQs3a1e9WF1YI
Message-ID: <CABz7rdBiwZgSObSG_PWfm37aNoU6KzJeKswGvtC0pEgGJf4Usw@mail.gmail.com>
Subject: Re: [PATCH v4 1/7] genirq: Synchronize in-flight handlers during NMI teardown
To: Thomas Gleixner <tglx@kernel.org>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Radu Rendec <radu@rendec.net>, Marc Zyngier <maz@kernel.org>, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, linux-watchdog@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	"Kirill A . Shutemov" <kas@kernel.org>, Douglas Anderson <dianders@chromium.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 4:27=E2=80=AFPM Thomas Gleixner <tglx@kernel.org> w=
rote:
>
> On Wed, Nov 11 2026 at 19:16, Mayank Rungta wrote:
> > diff --git a/kernel/irq/chip.c b/kernel/irq/chip.c
> > index de754db414d1..565cb0233fff 100644
> > --- a/kernel/irq/chip.c
> > +++ b/kernel/irq/chip.c
> > @@ -364,13 +364,19 @@ static void __irq_disable(struct irq_desc *desc, =
bool mask)
> >               if (mask)
> >                       mask_irq(desc);
> >       } else {
> > -             irq_state_set_disabled(desc);
> >               if (desc->irq_data.chip->irq_disable) {
> >                       desc->irq_data.chip->irq_disable(&desc->irq_data)=
;
> >                       irq_state_set_masked(desc);
> >               } else if (mask) {
> >                       mask_irq(desc);
> >               }
> > +             /*
> > +              * Mask in hardware before setting IRQD_IRQ_DISABLED so a
> > +              * lockless NMI firing before hardware masking completes =
does
> > +              * not observe IRQD_IRQ_DISABLED, skip its handler, and E=
OI an
> > +              * unmasked level-triggered line into an infinite NMI sto=
rm.
> > +              */
> > +             irq_state_set_disabled(desc);
> >       }
> >  }
>
> If at all this want's to be split out. This patch is doing way too much
> things at once.
>
> The current code is correct because it's fully serialized, but it's
> arguable that the state should be set after the masking even without NMI
> in mind.
>
> Though this abuse of non-NMI safe state is just wrong. See below.
>
> > @@ -792,21 +798,32 @@ EXPORT_SYMBOL_GPL(handle_fasteoi_irq);
> >  void handle_fasteoi_nmi(struct irq_desc *desc)
> >  {
> >       struct irq_chip *chip =3D irq_desc_get_chip(desc);
> > -     struct irqaction *action =3D desc->action;
> >       unsigned int irq =3D irq_desc_get_irq(desc);
> > +     struct irqaction *action;
> >       irqreturn_t res;
> >
> > -     __kstat_incr_irqs_this_cpu(desc);
> > +     atomic_inc(&desc->nmi_active);
> > +     /* Ensure nmi_active is visible before reading action or disabled=
 state */
> > +     smp_mb__after_atomic();
>
> Seriously?
>
> You want to inflict an atomic operation _and_ a full smp barrier into
> the NMI hotpath just to be able to tear down a NMI and thereby
> inflicting the penalty on everyone. And then you use a racy access in
> irqd_disabled() to figure out state, which will be flagged by KCSAN in
> no time.
>
> The point is that the NMI handler has to be as low overhead as possible
> and the overhead in the teardown synchronization path does not matter at
> all.
>
> Though you decided to "design" for an easy synchronization path by
> making the hotpath more expensive, where "design" means "add enough duct
> tape to make it work".
>
> Stop abusing existing infrastructure and create a mechanism which is
> explicitly designed for the NMI use case and avoids all this insanity.
>
> It's not rocket science to come up with something sane.
>
> But before we debate that I want a coherent explanation why removing an
> installed watchdog is useful for a production environment. It's surely
> useful for development and testing, but that does not justify adding
> overhead to everyone just because it's conveniant to you.
>
> If you can't come up with a coherent explanation for that, I'm not going
> to waste time on discussions about a proper design.
>
> Thanks,
>
>         tglx
>

Hi Thomas,

Fair point, putting atomics, full barriers, and an unsynchronized
irqd_irq_disabled() read into handle_fasteoi_nmi() was wrong.

To answer your question directly: there is no production use case for
removing or unbinding an installed SoC hardware watchdog. The only
production requirement is that qcom-wdt can be built as a loadable
module (CONFIG_QCOM_WDT=3Dm) for generic ARM64 / GKI kernels, not that
it be unloadable or unbindable once armed.

If we make qcom-wdt non-removable (builtin_platform_driver() +
suppress_bind_attrs =3D true) and register/enable the NMI with
IRQF_NO_SUSPEND at the end of probe:

- Patches 1 and 3 (handle_fasteoi_nmi() tracking, __synchronize_nmi(),
and disable_nmi()) can be dropped completely, leaving the NMI hotpath
untouched.
- Only request_nmi() and enable_nmi() need to be exported to qcom-wdt
(not free_nmi() or disable_nmi()).

Would that approach be acceptable?

Thanks,
Mayank
