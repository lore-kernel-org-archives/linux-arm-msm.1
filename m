Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798153397;
	b=1QZh7S8HgyelJTTFjbwEtcrUK81O5QHh1GzXyoF7KCzg5pZtfa5gukkcqHcEgbxFhJfy
	 JkKa/kdg2Uj5JO8waZW0+Yb7UGXSLGBxDA3eBzrMKeGPVJjZehEUSEUW5jCs/GvAgjr/q
	 g3BHA9nbkFUSG3jiU9lRWotkEb7b5Zc61oTMc0YK/NPR19Y8Ghm3CxJvmHYVj/RDRCz0j
	 K/rOXPd2YI/AXiLlrADvnDQpp5x26+3hGv402Tu3ht/XaTUUewaGr08ZWsAVctM4BpHt8
	 3gHk/xeYzP2V6UXk/GUsNIHRhyinMdkEJrekkTME8XWJ9bexhZFs+2pAn3FymQNYSaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798153397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=I9XpLL8qg5qJG6tH+HwnxXksYNubKssH3uoz14jzh+g=;
	b=1Y+6YTdSeqhU28U3xYJ50QZ8BKOeFRjuLVaSQ60Ab1HfPiHIjJdT/0++pCL8iAnYDGdR
	 ZmCGdyffu3lsliIKMNvrkMMdnvKDTVrT4cTC38swUUEIcMZ6ZiM+J00X2DgrPhDkNY6bC
	 U9lHJDlmEHFoiWp9oW8zYInZImJj4Vo+80DE/cWibccNVv6cSlrcJWiAfha5it591KUck
	 un6fPZkcfLoBPjxcqvDd4mQ3NyCT+XKV7OrNqBK02J5HUZW6dYoXhWYchrENNjXYhloQE
	 DtrHQwnhVRWDAuDDCeySncpz9i47xfsNDeSYW9pzg4n9ls27fIGsYxD2x4eYz1STFXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="WU2C/asP";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62F4B606A31F
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 23:03:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62F4B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WU2C/asP
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b8f37c79b2so32250107b3.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 15:03:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798153396; cv=none;
        d=google.com; s=arc-20260327;
        b=iLUzInsfS6O1iQHc5XfMYG4dfzf3Lzh1KOgDKRxB2plZlr3WXoBtMBW8IC/N7Or7bG
         HQmBWeJWAv9NLdeXzcD1eUFXhHEZLvf+FI+HKnrjo2Rlhf2d1rHqX20x02G2MoAPdBIq
         MTVA2YZEhei50wEnzoc4I8HmAc6YpmNYR9Zov0znTdI4GBiUWx1Iu9FadAc/vDq08WIj
         VJ8KAneYqHp+VrAhPgEh4wWiB7d1efaN/OLE0t2fVvrSRGv98ebjZXb2Dxfh8HsWSHy/
         +QStsg1S/cebePWZhZunc7MI7O3yYfp9uQIYQDDWSrXFgXwKtW7wizFLHHJjhyEyj/fE
         HQYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=I9XpLL8qg5qJG6tH+HwnxXksYNubKssH3uoz14jzh+g=;
        fh=At1/IdrWJhbJCySSn+v0Wa5pU+JCViXdO5mPXg8y1tw=;
        b=nx3O1dOXZFgCGcY1fAXbX1DsDIlfYlV6mDNhKenbBD6JqIUI5l+dlqQDY1kNe0CmTD
         f2Kti3aIksrJIddDX4uS7MPK/6JIAe9JI/JiYO/mxo8iFdW9q4yNuNBuiwu4uiW8Wlh2
         /xxGEgDbd5oqYcl1Xp2YnBhoWhwDBy3xKbLUw+Du4eTGR3sc1KFpUFmi+2TKCqrKvrBp
         idH5aLWh2v/Sic+K1jzifHEeu3Osyzct9S6oK7OnfogFMK9NL4bGRb5HJVDdLXc5JlGZ
         BWEuYzw8A61/2wo/pNcjL8TFmiba2gsf9SR97SIZcEFFCjxuyyoOTPcSl83ArwYT25Ri
         70Bg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798153396; x=1798758196; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I9XpLL8qg5qJG6tH+HwnxXksYNubKssH3uoz14jzh+g=;
        b=WU2C/asPGquENLMoStsW+7ZI7d5XB79H1BYKGRXk2dnDEySREgNmRqVMmz/Bon+3+7
         7/+8np0AruwGL1iomzhig4XxXNfsZ/YsopMbKSCv6Bue+hbGWmE3zORYBbUJ39ylnxo+
         aDZ7aMHL06smtwnCogyVeSu5L+k30hGQPHn/Plml8em6lGsOGS4SwGl0L/06oGyylDKq
         M3DlRApYe8K7VR4f0GTY8o+O24qSu4ZpDU++kGfjVwyibZFJBkrINyEKD68zGwcHMrfJ
         8yOTDghWP2C/660kS4W5IRuZvi6b0Wt/h5aKcfJL96d9aa2noxgjJGJwsTnuFgeAoJ1P
         SQEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798153396; x=1798758196;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I9XpLL8qg5qJG6tH+HwnxXksYNubKssH3uoz14jzh+g=;
        b=C6zRIvO3I3NzeTww1XM2PWAO7zLFS9iUzuvX/51GBb5EULmr9QUlquQswGpWCKmVIf
         3EzNTY+5hIVrfm/rcifJmmqToE1vDgk4+ORMoUj2nA6t5E2eIHKnSL4+00jioWBHrY13
         DaTDDLlj0q/PfbscCz3/zVFDRjxm16oadrNjRzxCfz2aMbp/ahuWzBPewBw16ZIGAfuy
         Yua6fvXUpb5mBVeEfzG3TFKl9P2xtsZxZ4ZIqBlugBx0GH758cgtLQ3WDZr3aRVcx0Fp
         dE56aD5nm8si/bTYaqkJQmdgUQFqdN6pHC0Uo16IUku/mjJkLD6RIG0kgS/GCUYMLpFj
         ttBw==
X-Gm-Message-State: AB4q+uHXvtCu/rmsa555eXDSWgZ1wdJdSiGi+nVhyekoirgNLlR7Inuv
	ONSRutbuLZP3muc/X3s2EnZzj7eyBP3zBJNtLQ60mCGuivfrBrlIFP8Wsq75ShFAzZlI/lquU+8
	qvJn13LepMNw3lMklVC6wsCWP7qmuWS8=
X-Gm-Gg: AZFdTZf3AFIhWM02BcbzLGQEDmbipgNd9yVwmPGtmDeiVDSa6sLYNi6+9EZqzNvIeWs
	Cb1wzNoSY2h6rPBFWxW61YcowCpcI7i0xCeoO3+r6wOtZtuLJ/liObfMmITh5hYHAEhl72rGkPt
	CmPt9DFPyXao3zMwtnXCy0wYfyzd4herxWerjzlRwFHg4vOxvVQM3/i5YMNH/i4eO0c+Df4Feh+
	55dY47Gy9GQmWhA37LwjT6dUdMiZfjZkQ1+TXB5APu7nh53Ek2LbuDaZ8q1/OoF+L8R8/KIqJ/h
	Hc1pLkVUk199N4G2t2dWpuu04uUtwLHR07I+rtzld+kJwQbAgHpTHN2Ps3BfWpAGXVp+WHRKBhN
	dsnCOKK6EMxzVC6O3m2OIhuhu3NXOeMBhqe26Ew//1rsS8x66faO06xegh9usnvPG0r0zBJpyd4
	cdMEqD3Y6SpY8HcTdWlEHByVbX14AxKFyRnGyxkOPsqCuTWg==
X-Received: by 2002:a05:690c:ec2:b0:8b8:ff0e:4307 with SMTP id
 00721157ae682-8b911a6d8c2mr41398427b3.25.1798153396279; Thu, 24 Dec 2026
 15:03:16 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224-mica-adsp-v1-0-798e8b7f7390@gmail.com>
 <20261224-mica-adsp-v1-3-798e8b7f7390@gmail.com> <sashiko-outbox-287679@kernel.org>
In-Reply-To: <sashiko-outbox-287679@kernel.org>
From: Chia-I Wu <olvaffe@gmail.com>
Date: Thu, 24 Dec 2026 15:03:04 -0800
X-Gm-Features: Aa3M54rKwCnW3lBzg4d5b76jD_4EI0EPtLls3hYVqHHYWMAQTxPi30kDjZlcN5E
Message-ID: <CAPaKu7REhJUTDyS3F6hnki7vqrQdfR+5UNHActBzRqDLfkFMAQ@mail.gmail.com>
Subject: Re: [PATCH 3/3] remoteproc: qcom_q6v5_pas: decouple has_iommu and use_tzmem
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 12:45=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] remoteproc: qcom_pas_probe() clears has_iommu under global
>   IOMMU passthrough
> --
>
> commit 6f23b40746d03d1c8dc153c62cf172647805de9a
> Author: Chia-I Wu <olvaffe@gmail.com>
>
> remoteproc: qcom_q6v5_pas: decouple has_iommu and use_tzmem
>
> This commit separates use_tzmem from rproc->has_iommu in qcom_pas_probe()
> and clears rproc->has_iommu when the device's current IOMMU domain is
> IOMMU_DOMAIN_IDENTITY.
>
> > diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qc=
om_q6v5_pas.c
> > index ff2483529d739..eda35ee2ed6dd 100644
> > --- a/drivers/remoteproc/qcom_q6v5_pas.c
> > +++ b/drivers/remoteproc/qcom_q6v5_pas.c
>
> [ ... ]
>
> > @@ -948,6 +949,18 @@ static int qcom_pas_probe(struct platform_device *=
pdev)
> >       }
> >
> >       rproc->has_iommu =3D of_property_present(pdev->dev.of_node, "iomm=
us");
> > +     use_tzmem =3D desc->needs_tzmem;
> > +
> > +     if (rproc->has_iommu) {
> > +             const struct iommu_domain *domain =3D
> > +                     iommu_get_domain_for_dev(&pdev->dev);
> > +
> > +             if (domain && domain->type =3D=3D IOMMU_DOMAIN_IDENTITY)
> > +                     rproc->has_iommu =3D false;
> > +
> > +             use_tzmem =3D true;
> > +     }
>
> [Severity: High]
> Can this clear rproc->has_iommu unintentionally on systems booted with
> iommu.passthrough=3D1?
>
> For Qualcomm EL2 PAS remoteprocs where qcom_smmu_def_domain_type() return=
s
> 0, the IOMMU core attaches an IOMMU_DOMAIN_IDENTITY default domain before
> probe when global passthrough is active.
>
> Clearing rproc->has_iommu in that case causes qcom_pas_parse_firmware() t=
o
> return early without loading the resource tables, and rproc_enable_iommu(=
)
> to skip attaching an IOMMU_DOMAIN_UNMANAGED paging domain and fault
> handler, leaving the remoteproc in SMMU bypass.
>
> Could qcom_pas_probe() check the firmware capability directly instead of
> inferring the fallback from the active default domain type?
Will do in v2. It can also fail early when get_rsc_table is not available.

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-mica-ads=
p-v1-0-798e8b7f7390@gmail.com?part=3D3
