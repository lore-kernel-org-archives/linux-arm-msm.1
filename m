Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797262940;
	b=FwzB0LjUt50P1cOHT1NzIhAVOpe2PML4MhjKn1cxy8nctsXe7rXPtv48ILEs8YtMMME5
	 bzMG/u6T1uXQDGc4vw+vqZLcXW64FNOaQ1Glf98vqqLUQUwKT0r/fml1HRxJbpYxEmakz
	 c0Jnc1r+HEDeDVaxRyaNVUhtZuO4fQpsBROZpGL1UuxRmXzduyhvMtGQRdHpoDyOvGIvl
	 WJrnbluuqxQLhHQpIK16+7fK05P6Ot6jvkh/j4NwfOUr0jcPgMyq4hclFVf9ZSfBPa6M9
	 58f+Ngr81jSdU7SX4vilpl4W34YNRYUXMGHeTIg6qHhRGuO6cNLy4eAheH2if7bf2+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sWohNH+Estjrh1ZH1n8VLoZnJ3mfe+ezGsiu5qbrIlw=;
	b=Znf3RvkQLn4V7Z9MKO1ai7w2Fbf9+yyDElua7HGRDOW6qe8ZgfWOCd/P7OHugmddl08U
	 kr1Pi9LSVzdjaP2azFPlmymPXLsjm2jcF8VUCBscKQ/KHvRZhAfsZ74GHIE8K2YEctsV0
	 dHm2I99RxFKtDNaM4EhaVXuWwtqO10z3JJbA1ajBnztDVUF7LEWtWsWALK7gcqM+AbOga
	 8pDAx7NUyN5sLB3mlQMfpiuassqdWgHCeHqcph8fXOa8MEJB7Wm33e8VSBuSvG6qq98+S
	 FY87zwC6Db9GNsdV1D7uyc+4dWNg09eOHyPzyVcqvDQy7t0hIzVA7XytOygY381upWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="X+1T/Ayo";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 324BB606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:42:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 324BB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X+1T/Ayo
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso2362554f8f.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 07:42:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797262937; cv=none;
        d=google.com; s=arc-20260327;
        b=huZ+QFELwlDtEAyIzZdYcupdc84PMviTjT61S9Ar41R4h68a1Qs0CcfW6N/sGmYNXy
         s49jJy8U66BwtY4uyebtUR+On8sIAD0OUTjwuHrw8y0shH+qdvq7khqcxo289pbFG+Kh
         Qn5MFXCX3mCDlqTeN10Wu+BuygGZMOa2AuyHLpOIPDqeSPqRwhoUsDLSGtP8wbsoIkU/
         CRml9mF59yoX1+IZPx8OGXYkU5vxdAWZejMcIH7DwxhVMLixdaaaDPb7G6ZSfk05wB3c
         Pv0ppJzXsvD4zbyBPVDZccT9va6yMqIi86g4q2BJHbgc89qboXmUvL+h0oYHgnsoI86M
         4Owg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sWohNH+Estjrh1ZH1n8VLoZnJ3mfe+ezGsiu5qbrIlw=;
        fh=yUvyvvhMjAlYW/7pNcSKVfG/LHQtvFPAX5GKipT1Ljw=;
        b=Xi5ME1fV6ir8gjTkCbrF9FUXq5uEqNZqBzYRbGQ2a0qi/zfRev0c1s13wPmRUG5anb
         aJhM3+KpK7ZY8ULjTurlCQv9qsfpHtrvMUWHT8DZJ/3X8dQa6XVELtlbNCkNjn1nu06d
         XrjYNJZCDNjS8IhgNE4avCROfwxy0Iu9LkSUDDnVhGnh9NntQCqVQ2hpn2WYdh6+A+7H
         xAfQtWub3k9utwFGtL+OcwNJy0ZrHvA+gX6YciSxukDZkDN7wItlggVkw05Pre4kUJ08
         ib2tHdFgEV4DfHMenbLWsvlPiMfulJWTs1XDn8G87KEd2zYPFFabk3LBZdqIrmGvTNuh
         /r0w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797262937; x=1797867737; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sWohNH+Estjrh1ZH1n8VLoZnJ3mfe+ezGsiu5qbrIlw=;
        b=X+1T/AyopLBGK8X5UY6n4Hm40RvFbKvKDrfhTZrQWsTlssJJn1DPZUcd966NsAAn2M
         i6lJrT5DP1zt2WJUp8jXyx247ipPzq8ysovDc2FMKv8A2pqHV3Hguoe7I5CSdyEUo2ta
         A5QPrxaDu+xIeaEkuxaQXlt/B8Z6kAZLfaPracJX+uL6RDJhn/PpDMlDeV5csto+eC6C
         Mj0mjYstiXZKwud/GPoU/XAk9Tg7MtnRD9aanFZSEL+/y/8SLQnxM+dqmY4f2F+EwSMw
         /cUl4gYKkfrYDDTkQ79hnJtrrrnmSpgyATxL6qeO8Z2NgB45cEFPmqF7wr9HIqKuAxXb
         CKyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262937; x=1797867737;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sWohNH+Estjrh1ZH1n8VLoZnJ3mfe+ezGsiu5qbrIlw=;
        b=PmrV5Sqz3DhnzJkXUWTeaLYSgyBuxxYmrmcuJYgIS4TgV83fIokZ0rAHZG5XVZU1MZ
         UNSO2vUQxH9WORYFdJtVtJHYs3qQ0wVOxrTdF/OFz1GgenyIoSuJ19R4RZ/7KwOTmjQQ
         N6xrawl7I2OluKUIgLxRzvsuGcCOCW8Sj8dtwqt0KWP/L2iHcXa+6Hp0QQYqvPwSMBFH
         zwz2jutoJbzVusnTkZIvdLPPBRWHvV3e/BhowtKK2sHN67R0V04gbgjjeDHbsc2qv6sv
         biRYCwFErdk2FgV1zLbJOfnsPmtXWE2sMEcJBbI/Qy/bOtPhBWcQx68uQ5yco4nBHUm9
         QhJQ==
X-Forwarded-Encrypted: i=1; AL+hErE6hveJG8MdigKkYD5sUV8NX9sNxP8TY/oA6e5SfsiEqWCrNuf/JjWCuXSeBwvyNbidO9HXB62UQj+15O8C@vger.kernel.org
X-Gm-Message-State: AB4q+uGmxogFbX3RAMRwjpb3QGwBvghpuDIiem0zNakiloc7XLQ/mUTP
	BWaWq+xt2H1S2LNNAOiHO11EXB92/m4Al+7ypmj1zFRffeVq6CHSra5suYgCem/EZIcAi0V5rSW
	MQB4PDDz6AHiwWiRUdF4muyoEteriG84=
X-Gm-Gg: AZFdTZd1CONMfX1zk1obbX6SVucfD1IPph+V3iXWEZRXSyG4oMME0zJ2QtphgknJObE
	C8wTCPdttRla7tuFlbfsAwBbM6zJmlFCmsN3RyQSJods0+T6TxorBPLENuePxeXuLw6J6bKxiwh
	RrRnb5mFLQWqFpZ7a3p48picFNQO7fryI5mqKd+l8AHsV+Xwa1gN7wAMkyMcr8qmhDbdjwh6pEA
	Uf8tIjbOVQ7EgZ9F4+ZCcYKqHfIFc6scEJL7pYfOo3Lolu3Hk56TwodI5ShspGbWWoBm2YDagxO
	3GfNoyHD+f0/QJBt+DzNLAsqDxwgZSF4oAwJePLIEzYg2aiB7RXpHm8LIzkr4bIWbuTgaVjAISM
	HVGyHRAkVL/X9RsF1mnfMzIAbWkhixlKL0RBfRQVfZRyrGewHPyHP4bYqB1J+t85wNz2PSIjJ9a
	joLI8o/uzAT/FS2ck=
X-Received: by 2002:a05:6000:1868:b0:4e4:b28e:f15d with SMTP id
 ffacd0b85a97d-4e55bcf1d25mr11179014f8f.48.1797262937216; Mon, 14 Dec 2026
 07:42:17 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127163447.238-1-shyckless@gmail.com> <CAPx+jO8DLDVBFiCJLWauiekioMYYOdaAtpvUbfrQ1wgR+0jZ=A@mail.gmail.com>
In-Reply-To: <CAPx+jO8DLDVBFiCJLWauiekioMYYOdaAtpvUbfrQ1wgR+0jZ=A@mail.gmail.com>
From: Wong Steve <shyckless@gmail.com>
Date: Mon, 14 Dec 2026 23:42:05 +0800
X-Gm-Features: Aa3M54qTCJBFDMefZp5DV0_490gKnBtpGHypOmcOFYWBY3lscacW0QKN6MHxdEo
Message-ID: <CA+X8SdjtUTcPzGEWCttro2Hgf_de5w4sOJ3YkYsVs5-rMbqZSw@mail.gmail.com>
Subject: Re: [PATCH v2] mmc: sdhci-msm: Disable clocks when runtime resume fails
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: ulfh@kernel.org, adrian.hunter@intel.com, konrad.dybcio@oss.qualcomm.com, 
	linux-arm-msm@vger.kernel.org, linux-mmc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Konrad, Ulf,

  On 12/14/26, Konrad Dybcio wrote:
  > Sashiko has a number of concerns

  I looked at the Sashiko page for v2, but it only shows "No regressions":
  https://sashiko.dev/#/patchset/20261127163447.238-1-shyckless@gmail.com

  Could you tell me which concerns you mean, or point me to them?

  While checking v2 again I found one problem myself. If the resume in
  sdhci_msm_remove() fails, the clocks are already off, and remove()
  disables them a second time. I will fix that in v3.

  Ulf, I will also use dev_pm_opp_set_rate(dev, 0) in v3. With a rate of
  0 it does the same as dev_pm_opp_set_opp(dev, NULL), and I will keep
  the order Konrad asked for: clocks off first, then drop the vote.

  Best regards,
  Suyuan

Ulf Hansson <ulf.hansson@oss.qualcomm.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=
=8814=E6=97=A5=E5=91=A8=E4=B8=80 23:16=E5=86=99=E9=81=93=EF=BC=9A
>
> On Fri, Nov 27, 2026 at 5:35=E2=80=AFPM Suyuan Wang <shyckless@gmail.com>=
 wrote:
> >
> > From: Suyuan Wang <stevewong@hust.edu.cn>
> >
> > sdhci_msm_runtime_resume() enables the bulk clocks first. If restoring
> > the SDR DLL config or resuming the ICE fails after the clocks have been
> > enabled, the callback returns the error without undoing the clock
> > enable. On the ICE error path the OPP performance vote also stays in
> > place.
> >
> > The PM core then keeps the device in the suspended state, so
> > sdhci_msm_runtime_suspend() does not run and nothing drops the vote or
> > disables the clocks.
> >
> > On both error paths, disable the clocks first and only then drop the
> > performance vote with dev_pm_opp_set_opp(dev, NULL), so the clocks are
> > never left running after the vote is gone. On the DLL error path the
> > vote has not been taken again yet; the OPP core returns early in that
> > case, so dropping it there is harmless.
> >
> > Found with a static analysis tool and checked by hand.
> >
> > Fixes: 21f1e2d457ce ("mmc: sdhci-msm: Re-initialize DLL if MCLK is gate=
d dynamically")
> > Fixes: c93767cf64eb ("mmc: sdhci-msm: add Inline Crypto Engine support"=
)
> > Cc: stable@vger.kernel.org
> > Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> > Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> > Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> > ---
> > Compile tested on arm64 (W=3D1, sparse). I don't have the hardware.
> >
> > sdhci_msm_runtime_suspend() also drops the vote before disabling the
> > clocks. I left it alone to keep this fix small, and can send a separate
> > patch for it if you want.
> >
> > Changes in v2:
> > - Disable the clocks before dropping the OPP vote, and drop it with
> >   dev_pm_opp_set_opp(dev, NULL). dev_pm_opp_set_rate(dev, 0) does not
> >   touch the clock, and calling it first left the clock running without
> >   the vote (Konrad)
> > - Link to v1: https://lore.kernel.org/r/20261124-sdhci-msm-v1-1-75c70ed=
6569f@gmail.com
> > ---
> >  drivers/mmc/host/sdhci-msm.c | 11 +++++++++--
> >  1 file changed, 9 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/mmc/host/sdhci-msm.c b/drivers/mmc/host/sdhci-msm.=
c
> > index 32b1bcba4..967843a30 100644
> > --- a/drivers/mmc/host/sdhci-msm.c
> > +++ b/drivers/mmc/host/sdhci-msm.c
> > @@ -2978,20 +2978,27 @@ static int sdhci_msm_runtime_resume(struct devi=
ce *dev)
> >         if (msm_host->restore_dll_config && msm_host->clk_rate) {
> >                 ret =3D sdhci_msm_restore_sdr_dll_config(host);
> >                 if (ret)
> > -                       return ret;
> > +                       goto err_disable_clks;
> >         }
> >
> >         dev_pm_opp_set_rate(dev, msm_host->clk_rate);
> >
> >         ret =3D sdhci_msm_ice_resume(msm_host);
> >         if (ret)
> > -               return ret;
> > +               goto err_disable_clks;
> >
> >         spin_lock_irqsave(&host->lock, flags);
> >         host->runtime_suspended =3D false;
> >         spin_unlock_irqrestore(&host->lock, flags);
> >
> >         return ret;
> > +
> > +err_disable_clks:
> > +       clk_bulk_disable_unprepare(ARRAY_SIZE(msm_host->bulk_clks),
> > +                                  msm_host->bulk_clks);
> > +       /* Only drop the performance vote once the clocks are off. */
> > +       dev_pm_opp_set_opp(dev, NULL);
>
> Please use dev_pm_opp_set_rate() to be consistent with
> sdhci_msm_runtime_suspend().
>
> > +       return ret;
> >  }
> >
> >  static int sdhci_msm_restore(struct device *dev)
> > --
> > 2.43.0
> >
>
> Kind regards
> Uffe
