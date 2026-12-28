Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798465464;
	b=Lw6Qkjrmb6aZpH5ShnGwSpjZbrbxedM3iqulVZ22pGxERZ8/NdWzcYygoLdO+dVTSlsX
	 /iG7OHjcEKFCLFMxb8Od6X4RzzPTmqJOWZf9eMQOGTJVWOvyFallCXnIirHFNZjzEMcdr
	 dhhWQiYmB+GjVS4XxQcrF9ZaphETqgZzBg1JYvfnCJpFPQUkzOcGb+IsRi11ojZXZsnY5
	 IL2QxXakJiwtCrGQpL9L8Tx55A+IDfZ1j7J9y5mCJdIRIdvumt1jZN4f+HEq3KjykgcbK
	 2Kc4TeCgT4d0+T+TZs7gui7P+E7OQPZrXERgT1YQUQl6g4vU+1C+zKt+IdMeHGdA4LA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mtAH148lNj+6QuBDSlvYyVqFVDgc6UTGWCEf/i1boBY=;
	b=l73N3DMd2zfkQTTxzvhqIHMylBnGS+EJl56JNFVti3u73Lqr8Ur6561iC/A7fxeM6I7E
	 qaR0EqsUSQzkc5mNsxp96L4uFfPjrKUEb5CsCH1aap6Zz29WbVCXB66Yb0vR9Jh1kAkIl
	 9XpW2NTUYU5c3hNnelHxyW/+wE9PtVmmqgR6wpIrRTNX01XHqwrrs86G3Dv0lnFIZv5l+
	 vfmc2uheQurPKi96iwpOSkPyWoySFVO6NZFnyWhgePsSyQxEND3axTJkTmEacEaoPrlQ/
	 sXazRwe1M7d9Dzd//VdBvCWJjgIIheZcUBhAo2n1GDToRblqjjkz4o88IG0FhJS2VsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mYFiaWtw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2748A606A683
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 13:44:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2748A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mYFiaWtw
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b7d0db49c8so43361657b3.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 05:44:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798465462; cv=none;
        d=google.com; s=arc-20260327;
        b=V3JYat7IwWfr8uSuY69vk1XizTDPLuQVxmiSp4KPHA86cOTGtWHA8ivoDz/5DnFlmf
         ZuOElcWK/dhcKVC5Hd9svIWp63F2+tGxZASbErwymYC7//vQY9Kl8+OUjOZcqcUaUWHK
         Q0WfBnC+dnjYIsDSkiUVWx9FrGg7Q2mGdhylpN82ok5DoZwyVv1HqvGOZqJMYsGj8Agp
         JGfK5S4w3QR9Syvxf86a3LNAX3eD7InoZwr2wBgftHkfwFThU4Xal/TI87128k7uFu9W
         Bff7jhSy6JdtNcwoqsnEsq302h4LN06Afpd/K7ehPEKB5fpq7tXwhqHap3JnYNyWN+fl
         b7Gg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mtAH148lNj+6QuBDSlvYyVqFVDgc6UTGWCEf/i1boBY=;
        fh=G+gUpDvqtfmxEMOEGgLkb0BNpEBM0yyVGkJxbi7mJVI=;
        b=L6Vo7foEpYFlNEUY2nqDrrfKjAF32g+6zzIJpV0hhRCfbqdOIpUsRzok4forK9SqJo
         BdkseT8pAoj1V2PjJfzvfg09JjwRNSk5eKx+Ke4vNud1g7RRUcpG+hrWlQKdNu3ue7uX
         rath4yRe8kq2KfKTt7DWPz416TyI4Cnlxuara/lol8NgERHawDRZTDZC/cP40eIhegHZ
         6eHYjvyBsMnlLX8tSt/wqmqzQmTRFvV88nOFjQblUlk3X73Z+wlg928rcwlhRrbUupcg
         KeMKF2g+N0PiGeNQcBHwGpkYhxJ7VnuZ27utL6znoPrSNIRwtRrTr9Kf9YKMrVFvnbgt
         06bw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798465462; x=1799070262; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mtAH148lNj+6QuBDSlvYyVqFVDgc6UTGWCEf/i1boBY=;
        b=mYFiaWtw8zsDQX6PKlKvet24IID+tV0Ji0OWKLdL9buP15fQ9bUSlTRP6SGG7pZW/3
         mLHdPemwCoLPV6+jql+p0Mn3+7iOLavKz8H1Ma4jqYed8iQ3ROQLXQ37cOcomeRV1+jf
         3Ws/1OSMIkDoSIBdPvbDROmndK0AYqE6YtBaEUBnAHj+HvRNdwp+4dyUQgh+Zf9CnGyQ
         f5YmcnlRNcCz7uJqYiq75gUaEsDghQwEampSjo8cUzwdnKStb7glaVgAiYjJbnKhoOSW
         50T75juZSq2XNrLex1a6X8cSvLC9Rt/gMzTaKX044+If9vplIiP+AGCNXPI+hjJZNrKk
         cGww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798465462; x=1799070262;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mtAH148lNj+6QuBDSlvYyVqFVDgc6UTGWCEf/i1boBY=;
        b=lGgphHk5cE1F8znDKeJcxtTzRafn9PhLXUWnikirZ9JH4cQ/vcA4Px9hcsTPnzVYLn
         8W3Ao9mIMxS4gbNz8IbQpp1c+0dmKLg6RVzZhE7P3rdWKq+I4Qrwbhh4Ws++rIhzvL1W
         3Om2c+n47k33CVVce2dPAnQwcfV3NV3lijxCa4AhPAXFaKvXyeOsAntrR9kxbMGGBJwb
         GBLO17awOGFeTfhq4MECoqECqQcBGU/3r1g2jLfZebovQLFWs2RxLUtmCeRc8CNOoXUd
         tl4h8011UBi0425SwTxUC7x5tRiWEE2VmDsvti92r68cNqBZRbhqMivIku4EghqlMM/8
         DhNg==
X-Forwarded-Encrypted: i=1; AL+hErE2Yu6yVBLIA3ffMKsAqP1SadxG+ND7MX2b/WTHYKRAuNSmTwkLdwefuG4qgqaik91ZEq29x193N0YQXV5H@vger.kernel.org
X-Gm-Message-State: AB4q+uHb8xMam2m4yVTEkngEzibtc1ElGpGHrMp1d22TQVSTjYdUnVSX
	0/1LkaUkseND+2GQFnMjTR3M7dx/IOsgZpJbZ8A7g+1zqq33wyPjrfHTHq/v/JEsC9EjTbLieYM
	R4/1fQYZ/QNacbQ6acJy737a6VskBIZs=
X-Gm-Gg: AZFdTZe8deHfSdf6ueakZwBRPiDT6TxBD5mxLdRrmU6fGOHJ/erOrZ1heCS+Zh5bJK6
	P1H1O005vk0cRP0QBzddfA/mTIS1RdYHryIyO01iGE52HMpc/Wc1Js9K7Z0R3FdT11Q/sSaNO/T
	YhKL/yXjLnOhl4U4pDTwG0egwo96uDIyRuTteNjixdkOCi6hqvssbYz7Zel40glCLdozlLq3wqH
	pr8BGNBtAn3r8l3sGzz8rPL7Mj5gARt7Q3tWULbTMMAD/uN27PK6kJL1HbIOTc7Yw6srbvi+GMX
	RplfeLMUeuBM10nVysLFQlBTDHu6a4Yqqnlk9vnDpQ/pm8qy89YWUMtUWtUyr0ArXQrdKH3okN3
	UzOAyykPcljv2Kll2w2xlgukO6xXbysreFCm81+x8Y+d6GguwoNuQ/5J8NC3jr2hsNI91VmQWys
	BvHw4Fo6yVXng34QUzUC3CmtU7LXPOuX4OSzOPSN2QbtZRoctZQZy4phfADFM5ljxqGZH079Bz9
	g==
X-Received: by 2002:a05:690c:34c9:b0:8b9:3800:b664 with SMTP id
 00721157ae682-8b93800c2fbmr34198067b3.67.1798465461942; Mon, 28 Dec 2026
 05:44:21 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228125528.482525-1-robimarko@gmail.com> <20261228125528.482525-3-robimarko@gmail.com>
 <sashiko-outbox-290430@kernel.org>
In-Reply-To: <sashiko-outbox-290430@kernel.org>
From: Robert Marko <robimarko@gmail.com>
Date: Mon, 28 Dec 2026 14:44:09 +0100
X-Gm-Features: Aa3M54pkhBfV-RKu0ZCuUAM2xF8nwUGL2TrGzH7WPcz-c_aAX0fj7l8hZQwL7lE
Message-ID: <CAOX2RU6WsewzM_qFgdyri9cj9hehkTVr+Wwrp0v5wKB+Ks53PQ@mail.gmail.com>
Subject: Re: [PATCH v5 2/7] pmdomain: qcom: add CPRv4 power domain driver for IPQ8074
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, 28 Dec 2026 at 14:12, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] pmdomain: qcom: cpr_ctl_disable() does not wait for CPR4 busy
>   bit to clear
> - [Low] pmdomain: qcom: cpr4: cpr_get_apm() reads private
>   dev.links.status field
> --
>
> commit 1d959d7348ae8442959273e6cec4e8a7b1731b9c
> Author: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.=
org>
>
> pmdomain: qcom: add CPRv4 power domain driver for IPQ8074
>
> This commit adds a Qualcomm CPRv4 power domain driver for IPQ8074 that
> derives CPU voltage corners from SoC fuses, exposes them as genpd
> performance states, and handles closed-loop voltage scaling and array pow=
er
> mux switching.
>
> Link: https://lore.kernel.org/r/20240708-topic-cpr3h-v15-9-5bc8b8936489@l=
inaro.org
>
> > diff --git a/drivers/pmdomain/qcom/cpr4.c b/drivers/pmdomain/qcom/cpr4.=
c
> > new file mode 100644
> > index 0000000000000..418090c787f91
> > --- /dev/null
> > +++ b/drivers/pmdomain/qcom/cpr4.c
>
> [ ... ]
>
> > +static void cpr_ctl_disable(struct cpr_thread *thread)
> > +{
> > +     cpr_irq_set(thread, 0);
> > +     cpr_masked_write(thread, CPR4_REG_CPR_CTL,
> > +                      CPR4_CPR_CTL_LOOP_EN_MASK, 0);
> > +     cpr_irq_clr(thread);
> > +}
>
> [Severity: Medium]
> Should cpr_ctl_disable() wait for CPR4_CPR_STATUS_BUSY_MASK in
> CPR4_REG_CPR_STATUS to clear before clearing interrupts?
>
> An in-flight measurement takes roughly 25-30 us to finish after LOOP_EN i=
s
> cleared.  When cpr_set_performance_state() switches to a corner whose
> voltage equals drv->last_uV, cpr_set_voltage() returns immediately, so
> cpr_corner_restore() and cpr_irq_set() run before that measurement finish=
es.
>
> When the old measurement completes, it latches CPR4_REG_IRQ_STATUS after
> interrupts are unmasked, causing cpr_irq_handler() to step the new corner=
 by
> one regulator step in the wrong direction.  Polling
> CPR4_CPR_STATUS_BUSY_MASK before cpr_irq_clr() would prevent this.

I instrumented the driver to sample CPR_STATUS, CPR_CTL, RESULT0 and
IRQ_STATUS before disabling the loop and for approximately 100 us
after disabling it and clearing the interrupts.

Testing on Qnap 301W (IPQ8072A) across 5051 corner transitions yielded:

    captures=3D5051
    busy_before=3D0
    busy_after=3D5051
    late=3D0
    late_steps=3D0

The following is a representative measurement:

    ns_after_clear  loop  busy  result_busy  irq_raw
    before          1     0     0            0x5
    938             0     1     1            0x1
    13073           0     1     1            0x1
    24271           0     1     1            0x1
    35365           0     1     1            0x1
    46459           0     1     1            0x1
    57605           0     1     1            0x1
    68646           0     1     1            0x1
    79792           0     1     1            0x1
    90834           0     1     1            0x1
    101928          0     1     1            0x1
    113073          0     1     1            0x1

It appears that disabling the loop causes BUSY to be asserted and
remain asserted while the loop is disabled.

Interestingly, the downstream Qualcomm CPR3/CPR4 driver also explicitly
waits for BUSY=3D1 and LOOP_EN=3D0 in its interrupt recovery path.

The driver already clears IRQ status again before unmasking interrupts
for the new corner, and I have not observed any late interrupts during
testing.

While these measurements do not rule out an in-flight measurement
during a same-voltage corner transition, polling for BUSY=3D0 after
disabling the loop appears incorrect on this hardware.

>
> [ ... ]
>
> > +     /*
> > +      * Hold the APCS device lock until the link protects its regmap.
> > +      * Check for an unbind already in progress, as device_is_bound()
> > +      * stays true while the core drops the lock to unbind consumers.
> > +      */
> > +     guard(device)(&apcs->dev);
> > +     if (apcs->dev.links.status !=3D DL_DEV_DRIVER_BOUND)
> > +             return -EPROBE_DEFER;
>
> [Severity: Low]
> Can cpr_get_apm() avoid inspecting apcs->dev.links.status directly?
>
> struct dev_links_info::status is internal driver-core state maintained un=
der
> device_links_write_lock() in drivers/base/core.c.  Reading it directly fr=
om
> a platform driver couples cpr4 to driver-core internals; this check shoul=
d
> go through a driver-core helper or a fw_devlink/syscon supplier interface=
.
>

I would also prefer to avoid accessing driver-core internals here.

However, device_is_bound() can still return true while the supplier is
being unbound, as the driver core temporarily releases the supplier
device lock to unbind its consumers.

Furthermore, device_link_add() can successfully create a link to a
supplier that is already being unbound, in which case the link is
created in DL_STATE_SUPPLIER_UNBIND.

The APCS mailbox driver owns the regmap used to control the array power
mux, so its lifetime needs to be protected.

I am not aware of an existing driver-core helper that provides the
required guarantees. Suggestions on how to achieve this without
accessing the internal state would be appreciated.

Regards,
Robert

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228125528.48=
2525-1-robimarko@gmail.com?part=3D2
