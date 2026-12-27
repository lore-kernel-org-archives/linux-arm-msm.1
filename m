Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.219.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798351510;
	b=dNrL2kiAW7uYlGBpw5PAqDYfPsnX+EMDpRwHISNDBBzM4IU544LcGkqxkzUmsS0Q/X17
	 NK7fcmTwC00XyjoSwbixR048s9dmeHYDed4I1HjHO7aO2FmbekayeUe47x3dI4tR0vwN1
	 5inedpW/tv+hwv7Qyk2wqxaqNRdFk5Iv8o6U6YxxAW6G7Jeb+fnwcWJvRig0UcUlkzU91
	 ZLb7b07Th8Uww0fBtNIc2tnfdT15PaBTS4Mx8axJktXgPBvyM5BMTuUMqTX96r9cuu+bi
	 j1UX2uua2odZA/l+sZ5Nu9tloX0wvM8NS0oeWbxr9nonRCCJJRcuumd9G5YH4nd0UJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798351510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=y7CKMVs3d9o9NlvHSoigUpsEhSSel9yORUx9laSukOA=;
	b=FVsssxb4Qs1mUtPLasDZqdhuArAl6WGISm4Bft8TMhg0TWL2+na0kgI3q00HveKx5cxb
	 NaltbxipgK9KB0M7owaP7UPwHgf/ptIEkeDsF7xm0jwXMwEpRvS40kbB9pX/GsJZMlRP+
	 XCtCazyN7zx+bxb/0rgzb31ECfk7rteQRyF/ETLXK4WMtQnma+jkjFA5pHF+XpAaxKwhj
	 aLkjjEUzJtB3wLP+mixGdGQ5N8ILTFu5gkW+chZUpC7DdI0XrkB+z5gOT0DHwa3OMjeI8
	 vgw9xFXWxO4e/3dSn5cbxBRJFgDDg/ITs6vaYOyJ7+M8QZ3R3+qSus5byQ1ggnvTadg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BIjFGZ+7;
	arc=fail smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9780B606A31F
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 06:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9780B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BIjFGZ+7
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-92661384fa1so22380616d6.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 22:05:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798351508; cv=none;
        d=google.com; s=arc-20260327;
        b=AAIok2t3cLtvGL2wGLpZeu6eD2tz5GJvuZriTcZFbWQJqwK3dmv5Cq42FdSGE5VVSo
         zh5NVeILKB73vs7R9rlZZAgLy2JoUmBvWtx4czyVsuC0n55Ig53DOAaSl8qfG9waZ1jc
         qIwuGRzGu4Q126Vb4Yh5Bl/SIbnBK0B3jBh2m6BmFdp1eZp7H+wJwGM39ApHW95gpHx0
         4ghq7eMCmy7vdqXjMPXCzqvw17N87JM3uKM1npFJJDvyCCsqal4eU/a0D/gyRX0/3un2
         OebSxBH65URziTLBc6Z90pCro2OSMKsslc6LGNM145xYqEwfvym6m7NOXsvCj2NVXv1O
         iCng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=y7CKMVs3d9o9NlvHSoigUpsEhSSel9yORUx9laSukOA=;
        fh=ttmreQS6CkMJkqmLBQk42IkbAVwrkH0lCSAIvR0t1Tc=;
        b=e+ymhfDrXhSzfOs1/A0OgeQgOAjQRv0PJF8+eyDlVEr/388EmbQU31IdCRMWQ+l7R4
         fvfI/PGEnIeoFK7qRnJOtGVm7ipBegWN7dxMnrWQQmoBTQMqsugTGQ1gq6CqKlNGwnW4
         7JP20IHRNS0R9mSVKkMHgYFVnHqFKenvMojntxOIZ39aOxMeOLoCQD7gKqWj3RN+zJ9g
         b9AIAmTTOH4l38DjIkoDFiwMCrTlusGPjCwKOC/uAWuKlR1FZzir3KlyKZ+zvZBw9V9v
         fzriiZRiZ3bRs28oIDRSVYSehpdZxAhFGSzedcP1zlT4goGG/GcjsSDZewmB76CsswPU
         78Sg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798351508; x=1798956308; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y7CKMVs3d9o9NlvHSoigUpsEhSSel9yORUx9laSukOA=;
        b=BIjFGZ+7iK148xYY98SZVneamms8h2ics6isrHhPeSyJPUprjsB5yBkcyJ1gOlj0FR
         ksuPqQU7zBc1r6ONmVYZvCh7/NzMYYc2O8aXiJIrGyO7TU5YoZ7SvQ+Ehw6a2FvETsV/
         Z28sGb+410gPIq7cfMuhyGdKuwzCNJs4dY6I7XcSlk+HEjalC2GOyopY/0FZ+c9AxI6y
         Eq0keRWYveWW98QtVz5zb+0o72IGGMpvSUBH+K5u5rLJTI1fhXZ5jhdkIt9fgt8PfNLe
         G/GGOaUfUIQ5ZuYQ50/x/CD5LNA28Ax9200S0zUuWhaq+zn/rqxsrbeOLnHIESiWOiVm
         Yrtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798351508; x=1798956308;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y7CKMVs3d9o9NlvHSoigUpsEhSSel9yORUx9laSukOA=;
        b=PaiJWcnD+FboEZz/dm54QQT0kgHu1CVXYMW0r68cGoAUZ9t6zyl1wUlHSx1VoVVD4k
         +YJZxEHaIKMLGgOdbaszl8Rlhbrnqb4C9FUAsFpf2fHVLePjfgmWfcg0PjLwtv1UXG5b
         bs3AvvXS1ithN2MDMaKoa0K+fGs+mYL0Twegwnq23a3ER3NUWyc/ufsCiRZFmSMHjNhM
         I7bptc8wU3U1dPh6FmYhRGejzqY1I5nFjwgYbyoh2tp9rJ5K/+jTgZNaNpr9ByBBTARZ
         OYPpiRpfV+n2jA043eqkT68SEqIW5p/YdzhRhdxFy7reCTfapVj6W9yM1bsfVb1GzX5v
         J+iw==
X-Forwarded-Encrypted: i=1; AL+hErFsMv15RCcynpaHi2jb2TNQIKs/5oaIYqo+SKi1/5Y6O2QC5YP1K1GqiFle/3IXSnKPCTnHKCo7ougdoNLC@vger.kernel.org
X-Gm-Message-State: AB4q+uG1U8GIhQfKwM9wpuPNWkp5J8GSvVMuS0h/jmNVzCTdYOUdZu7r
	yhRT3LTR2vxmMolaLGp7SeOLGTvKuGVGweV4UjVPKS6qTNCsm7CdsQ//rjqwWYk8jsar37TtJt6
	g9VHCQvEnNRHgnf0eKvjGzl5hBazEjZ8=
X-Gm-Gg: AZFdTZcWyxVVhH2abs5k4nFapvCi6GDPPQYHUm6tpEBJXI7G8OlvUIWzYjH0eAQhuAe
	eSsD2FpwCpddkG49pS6mKGXE9sVfd+AmsdsfH1pFpHWNHwu5/cOIjQ+JCKyDXoBxU0TjT5l8cMe
	DwRuE1PPVjIX4hJ389JnE9U81TKOH7p5oYxnMOK9WTkWRpG+DcuEGG3+L6l9PXPVrXiieeFhJF2
	T2bOCnAszw/TdCCOXBmZGajIyMu4UVpYM+SYu8sU3UszdzohIAN+LP44BDDMSKa1BMJjcvO/enz
	fpEDIcvf24I59uq05xa6M2G+TQWLDVKmYndCa+m7keSaHC4Xze7OaeQ45ZjMxJMVHdB6NRw8wr3
	HRdl7JsRgmFp8HshKJTn7hAxlG74ZZ9iKuNoXS4a0xA4t/oFgL+bew2A=
X-Received: by 2002:a05:6214:490:b0:924:7c29:df3 with SMTP id
 6a1803df08f44-9249cf37cc1mr298112796d6.2.1798351508568; Sat, 26 Dec 2026
 22:05:08 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227-lumia-12-mdp4-irq-postinstall-v1-1-934daf634b34@gmail.com>
 <ejkg2b3kk455lr7akybrd2iu6skotwxffb2atmalqsnyqmfxi6@jcu5hkmkyeqa>
In-Reply-To: <ejkg2b3kk455lr7akybrd2iu6skotwxffb2atmalqsnyqmfxi6@jcu5hkmkyeqa>
From: 512KB <0x200kb@gmail.com>
Date: Sun, 27 Dec 2026 14:04:56 +0800
X-Gm-Features: Aa3M54oflMYZYJ7J59hHoB3M9Hk6d_rbGtL0nKrbqsyeedMHJKPi2b7atE8uK4A
Message-ID: <CANBr_bpzDTEMVtjX7OUuqOvV8vv=NTVmyO5KQpx4PcWWvt0YMA@mail.gmail.com>
Subject: Re: [PATCH] drm/msm/mdp4: Enable MDP4 clocks in mdp4_irq_postinstall()
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>, Rob Clark <robin.clark@oss.qualcomm.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, freedreno@lists.freedesktop.org, 
	Abhinav Kumar <abhinav.kumar@linux.dev>, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, Jessica Zhang <jesszhan0024@gmail.com>, 
	Marijn Suijten <marijn.suijten@somainline.org>, linux-arm-msm@vger.kernel.org, 
	Sean Paul <sean@poorly.run>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Dmitry,

Thanks for the review and the note on tuning the Fixes-tag lookup!
I already sent v2 with Fixes: c8afe684c95c ("drm/msm: basic KMS driver
for snapdragon") here:

https://patch.msgid.link/20261227-lumia-12-mdp4-irq-postinstall-v2-1-b946ca=
a52b64@gmail.com

Best regards,
Bin

Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com> =E4=BA=8E2026=E5=B9=B4=
12=E6=9C=8827=E6=97=A5=E5=91=A8=E6=97=A5 11:19=E5=86=99=E9=81=93=EF=BC=9A
>
> On Sun, Dec 27, 2026 at 02:11:41AM +0800, Bin Kong wrote:
> > mdp4_irq_preinstall() and mdp4_irq_uninstall() bracket their MDP4
> > interrupt register writes with mdp4_enable() and mdp4_disable(), and
> > mdp5_irq_postinstall() similarly wraps mdp_irq_register() with runtime
> > PM. However, mdp4_irq_postinstall() calls mdp_irq_register() without
> > enabling MDP4 clocks, causing mdp4_set_irqmask() to write
> > REG_MDP4_INTR_CLEAR and REG_MDP4_INTR_ENABLE while MDP4 clocks are off
> > during msm_irq_install().
> >
> > Bracket mdp_irq_register() with mdp4_enable() and mdp4_disable() in
> > mdp4_irq_postinstall().
> >
> > Tested on Nokia Lumia 1020 (MSM8960 MDP4).
> >
> > Fixes: aa80a4a5190e ("drm/msm: kexec fixes")
>
> Please correct the Fixes trailer as suggested by Sashiko. You might want
> to tune your AI to look for the actual patch introducing the change.
>
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Bin Kong <0x200kb@gmail.com>
> > ---
> > Base: linux-next (next-20261221)
> >
> > Tool disclosure: an AI coding assistant assisted with auditing MDP4
> > clocked register accesses during IRQ installation and drafting this
> > patch; verified on real MSM8960 MDP4 hardware (Nokia Lumia 1020 RM-875)
> > running Linux 6.12 and rebased onto linux-next (next-20261221).
> > ---
> >  drivers/gpu/drm/msm/disp/mdp4/mdp4_irq.c | 2 ++
> >  1 file changed, 2 insertions(+)
> >
> > diff --git a/drivers/gpu/drm/msm/disp/mdp4/mdp4_irq.c b/drivers/gpu/drm=
/msm/disp/mdp4/mdp4_irq.c
> > index ddcdd5e87..35dcc31d2 100644
> > --- a/drivers/gpu/drm/msm/disp/mdp4/mdp4_irq.c
> > +++ b/drivers/gpu/drm/msm/disp/mdp4/mdp4_irq.c
> > @@ -51,7 +51,9 @@ int mdp4_irq_postinstall(struct msm_kms *kms)
> >       error_handler->irqmask =3D MDP4_IRQ_PRIMARY_INTF_UDERRUN |
> >                       MDP4_IRQ_EXTERNAL_INTF_UDERRUN;
> >
> > +     mdp4_enable(mdp4_kms);
> >       mdp_irq_register(mdp_kms, error_handler);
> > +     mdp4_disable(mdp4_kms);
> >
> >       return 0;
> >  }
> >
> > ---
> > base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
> > change-id: 20261227-lumia-12-mdp4-irq-postinstall-cee1b9b14413
> >
> > Best regards,
> > --
> > Bin Kong <0x200kb@gmail.com>
> >
>
> --
> With best wishes
> Dmitry
