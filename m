Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798509935;
	b=ugHQpRjL8FbChmCbtWNhBp9tyAGj/twKvADz/bEaNJpQNdK3QourPTIQywxYnvnBtFGM
	 GIEgSepJOytxHPSssYOMbI2Zkora/BZxuWSkrcZYa5NvxXVlHbU3UKzDfNjDjqpEvJAoW
	 qTIXkos8jHOKEkw/hvS0+Brd2MFgOq4ZpimYAPE+x9F8VFruw640pe+d8ZQKoX1Edc05z
	 mGu7JkjtV1+j5FSNgsmxyogdxPYpKimrHRr+vh6RwuuhyGHHtjECiv+CblsPu7fWTZbTG
	 Ou+KqlJGaT6/Dn/vMAoGB8UXlwfcMisVNU9PWc2ylHZau73apSQLBmZWCKKPHrCKwxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=jJ6+NHTK0KOdkCx3HKPJMwev33bejEZqCF4XxK2W3dc=;
	b=dRfuJsuvNyxKAsPLtcpF72k6mUl6O3ncnzoQL6LUUoKI/yESa0fe7M5rHsKg3mCaWg2k
	 4QW6TQubybg7EpRq+YjET5+lUWfh0Uo5i9dKY/R2JXcCtzSWh+c4CWfeb0XcKfwTNDBKf
	 fXsXS2RdFlRbf9A2/1eH0P9o903908yksy6VZsQPwlT/Y5ikXL0jYzridxpFH9aFzyELY
	 g4Wy7bgL/unRmsu8zzJgrTQ132hsPCl9RXP8P0yG4yMljEK6kuEQwc+eLPeeOqUnK6+bb
	 HLozNt62UAYpQfdSi9D5Q4NycootBDy7tnSFM0YP5BUWv3tWNR5B04dvFoDaO4dKEzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xabQLap4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E997606A682
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 02:05:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E997606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xabQLap4
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-681ed7a1f78so4037052d50.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 18:05:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798509934; cv=none;
        d=google.com; s=arc-20260327;
        b=WflROsgTBZVkINMscyox3sdysvYW3kKszyRkrfl3bZcxcAa03tO22C2vVK7ArdLMJL
         sFbQbpcManBe+Zz9srM6uJOh4j/ETL4LJmTgT+Y6HRXnElBi/IiCscGf3afh5NkBz3JC
         kr3o4JbfeNbtz3Or0slpPbxtxR42r26zx7aeUbj+RrAInso4OwMr9NEpqA5PtLoGIPaF
         CsAgqE3unChWsF74P2O0ZssmMw8SdLtqbgYvlSnTsQ5/BACdmSfoYQOOuHr9/+YXZ8qi
         KPmAEzaE/MjrGL4MVrq72QELUG08xR7r213YmM9ncHhRtGmyKbugr8q8bssc0Ql1MZnb
         0xng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jJ6+NHTK0KOdkCx3HKPJMwev33bejEZqCF4XxK2W3dc=;
        fh=0tqsJFp1A+pzZ3n8HS4aj7ozD7nxneFXw1MgUJYY8dY=;
        b=FG6n01i/3IMogcfUyw4Og+DPVE8tPqxgLzHVVmiEd6Opb5Uam/lzQJahIZOZyc3COh
         tYT2o4hpOzcCphPxhjErGun7TS29t/PvLg7wp8fUapovCpH9eAxjkUO6xcUJKb8IKNmd
         CtI06YeHQ6Az6IZUdsTBUTsJNuUF1TSvqhODRh/XiIveatkclW045B4493R36mcKoJET
         +mGAa6LbvEEFrXG/i5skun5cLoJ+f/J1yO/5HNZh5opNtKzChTV63uc3xIsW/T1fZrxJ
         TTn4diKgQNvq1rFKB+9X6AdXuQe9W9ljfJ7ui08Wei1QBKfSwiM5FXFr2yvK2GxJ2U78
         RRsA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798509934; x=1799114734; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jJ6+NHTK0KOdkCx3HKPJMwev33bejEZqCF4XxK2W3dc=;
        b=xabQLap4peKcd7KA6M0q6IGFCVKRIobQCd864nQDYSgb+z7c/Q2p+uPKRlKKkuA9KC
         VrV/z42Ry5hX/bGM0wHhQqPXwlfTSTpG20o5xCZN2n4/AGa2QCeCFiqhhf+bFrt+V6Tl
         MCe28VoC50aKGTjrhgn9YffudyMK2LjxBAhId0pphslFWjvHW2XyxUp0n4GBHbU06TLv
         HzSVmUR5x5lr7r8gHO710rf2HppAmmaaGjIOK2kaOHpxkinCgn6gnsOEF8cBNrH9Qfvh
         vQ1UV9ZfD4OyHgPF6jja95mAAvQULddOGBtVILhW7+QCTMtWoDpzfgkq9MwRZp3pUCV8
         3NpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798509934; x=1799114734;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jJ6+NHTK0KOdkCx3HKPJMwev33bejEZqCF4XxK2W3dc=;
        b=2DWBQcK8FHMHt870FnUK/4ryJ7CrD+qRT9Vapt1vEicuz8OPwKuwk3HoNNsV5om8tX
         rC++XswYakQGt4Rg75+9iAGRPoNl3P1dWvNOtL3maubo0Y+5rj448MIH0cMRD1tZPCvA
         vsYgoHgFE9fixuk4dkG9d12f76ITrK4E/Ndq4AosKYl340qvbVvsmLyHdx3nNnAFh2pf
         6KsS64jOWJ2DYH+vASXDjK+sDhT4Z9mmjXAS8L9gL9KcgWSQDFGpRXfYZjEH/2VmPzYl
         3HXpyuigdl5/h8qSDQitwfgvXQC17qX0UzqC6yfvOLcWTt2UWguBeDqj1hLktOyLxqPH
         176Q==
X-Gm-Message-State: AB4q+uHR4ngcE4KdNfCNUCrCF98Fw1YRq3+7podIuiu+Q7RADxTfMd6w
	hKoj+l+/fVA0+FnzVHZ/fdMM/RWFuCzVf1lQxiI/SNCJduYtly0mzK4280jrh4XxDDt6K34XF78
	J9I7IqOpyS0xIxVjKlHwmf6J6EoNixbY=
X-Gm-Gg: AZFdTZc1XaNbOayuF+8KT2c7eROb7tP2omdQu9+4lGenAPv2C9S+XhuoaF1WoIK1LGi
	tsuZ0IxSyZXob4JCzyij5pNKDusS9fm+BpP+OBt8NSXbwhUyA6ufw8hlNS2a7BDgVgBjt+2QUnG
	OqZxYYZHLlBhiogRT7ViiwJvVV5JTIwHMkmkfY6gJHWsHMmFFPkFw19Jrmo2cMRMHvMEznmGLcO
	8mcngji+l6ByNAcwkWB7g/bO+UDwd75UkWTv3QV55CWW/sMVE0kDfXb4AGD7uiLIq424IrH0HyQ
	oIxBhVxBtzffwv+BvccSPEOP18U7J5UYPt6yPBATGdxbLLlAqmLZ2V88DyLM1Mr1f+wvv77D6Ld
	WbVpr7r4LbrE0AXH+W1XxCT+FRJHf+I4+ZJaMTtvpUtR8TYTTbRzv0JpMn6/7Ta6/CvKC+vmLFX
	PVY7hJ3CSLpLzD4qCHlRAKyF0QF6x5yDeKGDKX9J80r6B6bDI=
X-Received: by 2002:a05:690e:1698:b0:67d:e6f2:bcec with SMTP id
 956f58d0204a3-6820ebd7abemr7193543d50.103.1798509933548; Mon, 28 Dec 2026
 18:05:33 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
 <20261228-mica-adsp-v2-1-4605bb83dce9@gmail.com> <sashiko-outbox-291045@kernel.org>
In-Reply-To: <sashiko-outbox-291045@kernel.org>
From: Chia-I Wu <olvaffe@gmail.com>
Date: Mon, 28 Dec 2026 18:05:22 -0800
X-Gm-Features: Aa3M54oGmlayD-bMW9OLn7MV2-CdWXLN6Glq55h_dhfO47G7G5zxnedzAUVM_pE
Message-ID: <CAPaKu7T-aULubYDLtqXgMoZ-WaVPe1gGtDT-22BBirLwOD7hiw@mail.gmail.com>
Subject: Re: [PATCH v2 1/5] firmware: qcom: make PAS get_rsc_table optional
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	linux-remoteproc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 5:45=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] firmware: qcom: racy ops_ptr load in
>   qcom_pas_is_get_rsc_table_available()
> --
>
> commit ea75a01f58d9886e117a0f3071c9b0f9be8cb6e9
> Author: Chia-I Wu <olvaffe@gmail.com>
>
> firmware: qcom: make PAS get_rsc_table optional
>
> This commit makes qcom_pas_ops.get_rsc_table optional, adds
> qcom_pas_is_get_rsc_table_available() to query whether the active PAS
> backend provides it, and exports qcom_scm_is_pas_get_rsc_table_available(=
)
> for arm-smmu-qcom.
>
> > diff --git a/drivers/firmware/qcom/qcom_pas.c b/drivers/firmware/qcom/q=
com_pas.c
> > index 7fb3eae7cedd6..ebf3df9821e72 100644
> > --- a/drivers/firmware/qcom/qcom_pas.c
> > +++ b/drivers/firmware/qcom/qcom_pas.c
>
> [ ... ]
>
> > @@ -327,6 +329,19 @@ bool qcom_pas_is_available(void)
> >  }
> >  EXPORT_SYMBOL_GPL(qcom_pas_is_available);
> >
> > +/**
> > + * qcom_pas_is_get_rsc_table_available() - Check if PAS resource table
> > + *                                      retrieval is available
> > + *
> > + * Return: true if qcom_pas_get_rsc_table() is supported by the active=
 PAS
> > + * backend, otherwise false.
> > + */
> > +bool qcom_pas_is_get_rsc_table_available(void)
> > +{
> > +     return ops_ptr && ops_ptr->get_rsc_table;
> > +}
> > +EXPORT_SYMBOL_GPL(qcom_pas_is_get_rsc_table_available);
>
> [Severity: Medium]
> Can the unmarked loads of ops_ptr race with qcom_pas_ops_unregister() and
> cause a NULL pointer dereference?
Yes, but similar issues already exist in many of qcom_pas_* functions.
They should be fixed consistently in a separate series. This series
can be rebased against it.

>
> qcom_pas_tee_remove() calls qcom_pas_ops_unregister() on unbind or module
> unload, which clears ops_ptr with smp_store_release(&ops_ptr, NULL).
> Without snapshotting ops_ptr into a local variable, the compiler can load
> ops_ptr for the non-NULL check and reload it as NULL when dereferencing
> ops_ptr->get_rsc_table:
>
> CPU0                                CPU1
> qcom_pas_is_get_rsc_table_available()
>   if (ops_ptr)  /* non-NULL */
>                                     qcom_pas_tee_remove()
>                                       qcom_pas_ops_unregister()
>                                         smp_store_release(&ops_ptr, NULL)
>   ops_ptr->get_rsc_table  <-- NULL pointer dereference
>
> Separately, qcom_scm_probe() sets qcom_pas_ops_scm.get_rsc_table right
> before qcom_pas_ops_register() publishes ops_ptr via smp_store_release(),
> so a plain load also misses the pairing acquire barrier if a caller invok=
es
> this helper without a prior qcom_pas_is_available().  Loading ops_ptr onc=
e
> with smp_load_acquire(&ops_ptr) into a local pointer avoids both the data
> race and the double-load dereference.
The expectation is that qcom_pas_is_available has been called. Let me
know if smp_load_acquire is preferred instead.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-mica-ads=
p-v2-0-4605bb83dce9@gmail.com?part=3D1
