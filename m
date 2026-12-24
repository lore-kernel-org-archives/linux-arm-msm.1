Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798153204;
	b=TKxhqMNrAW1PnrlQjUEWTY8qrzwdXUoGYg3hRoFR3LcqLX7xnv/aIKJNcsNTzaqvWKpT
	 kZad3pUaKKXYSPj9oeYH4/JB8iS75S8K0wjK1ytTsxjYnw7u9Pd0FzbJIknGv3nE8UWs6
	 7SowPOjUscdRgL1zxId1iieeclu9IadfyRrPF6KtASTHrcRiR9UTcT/71WNYtZZUKTOwB
	 Y8cBor9zVcHoyQVGPrhaco3+iRBxO19Nw0Ksn8Hwqb3GzPYIx3HlbjvWMdFMD55ODCjEk
	 PInF760KhhHu1R41SaETz2Do9XDioZAhglM+IFJeJGG+CCnpN6bbEXfBqtmhQ8WzHxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798153204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=RNzbjTn7n1tW3nYGNkpZi2QQpV0vayYtQf4OCt9kPGY=;
	b=m2biOhYS9r2VCoa3+OBLHRHzIzwOopoNC1G4XYnGi1O20ayd+M/CdmZeCVDX0FFxhjnH
	 kiw6espHR49uBL6FXpe9EfB8M+CmyMcxYtnHjLxaG5RJPYn1ft+tgr1JQ1EkKdn9Bc3CX
	 k9Jd4WpnlJ68RM+LDPMMSWN83hlEFUvsOat7VITvc2WFImp/LEFdDT0Z1M6FM22hpVwzx
	 fjXx3YPOu+2OYVt+cKg0SqbgQIxAwpC/iFTTj3/GcUdmsb7Z56wsEcxtX31yrDRfDJwzp
	 Vf/TY4bTLeHCNfwtF6yOKHbJbFgR38anov1+VDuUzKLT94wKuexQDdPAR1wGt0VCTkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="D/8pRoMu";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01642606A33B
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 23:00:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01642606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D/8pRoMu
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-681fc996204so2746911d50.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 15:00:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798153203; cv=none;
        d=google.com; s=arc-20260327;
        b=CMUWXZYj39pCVpgoJogplDvDpb8NvUv/T7BSbnnFILskcLPxER4Aw5OCQC7cfhTr98
         pw+QnEhcLUM6YGB2Dx54mU8djMss1sG7G7RcubGwmYes7h2y56aKY9hmE7AMB7j7dWdb
         GClNBvb4Wo9C49LAsCzcOXWeCmDl5A2YqbpNogNXf9r/N9xyXJvi0ncq4uOTu0ExXsiT
         9bmVBvWxxbCr402rH0q+AKudKkgjw47oVieQUEpRugVAXpAPi/Ixxae2+TRH0TdpbeiY
         QS3kqtx3ghxeu5Pzz70VG4/mZQiHtMKw0MtQ5ReiHnme7pzES3yd5rt9SBQKlED8v2TU
         yt4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RNzbjTn7n1tW3nYGNkpZi2QQpV0vayYtQf4OCt9kPGY=;
        fh=At1/IdrWJhbJCySSn+v0Wa5pU+JCViXdO5mPXg8y1tw=;
        b=cqeRmoRxoI5HVh7QPXgv+2L1h9dMCGm8Md9Pi+rF6ozsbeQvyRqOYf2vojfFGNhfCs
         MuPG8CR5ax9+ZSCEgsfVtrlsmHwKs1Y5GGfT9BWTcA7OTL+X99RDI+PIVNO6ir8HUMvc
         IJxn/zH8lEg4OWSCTM4Cr6BUVieSI55yXZaJKODlSN7o3G7MdG5HW+BGuNsJHMa6OT2g
         IqISP/IUrns0c6XpuKlZRnwm5at/d7jBUfnIyg36V3cIhaykCS0J4RXjhNGPW9tqHNeV
         A/m1h/B6+2SEc0jLyMsD3v3SjvciYGAYzA3MT5ra3K4oHPn/dApG+nrOyBGvow6Pu+PD
         9Fcg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798153203; x=1798758003; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RNzbjTn7n1tW3nYGNkpZi2QQpV0vayYtQf4OCt9kPGY=;
        b=D/8pRoMuMkvYluSsVBDSW9lKyjHSIUQvvpNJWSpBlFdVAU9gw4W3sFSkmiAYW4i8xg
         h4G8MZNFpvkMpYWmEOLD4ezM7Jpq3hCr3D09pQeec9puFeipAfIVNG1/NSFostBZYBz0
         +0QRENlqHRzIXGZGJbbQM0g7UVxltyi9LmaQKHU07Entz4EYnO8vhY1vTef8CJf8MRXQ
         bRMKVaRthVan5VL6WqwgWtzq9/GUinYfc8g+CaoyPx8rMoo7LNiQiksLwv+YX5OCSg+j
         YSgdzLxHc4K79cplphcKANcdaqbFvw0HDN6eXkMCfJL17NBI+fE2bTmPlQrC5AGbq5Ks
         w93g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798153203; x=1798758003;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RNzbjTn7n1tW3nYGNkpZi2QQpV0vayYtQf4OCt9kPGY=;
        b=hIsDM84wzSZCQ0TSa/tRIHMF8dSoukoI9UidsTgJEjp9zpc0ISqm2noCQW3KvvaAWV
         KLd9kxct6rPBJRPZGCh7fbU5stCUZTecR7vmmoXXH50273+EVQjXBDYhoMGZjFNz5eVd
         YQY1C82d6p/+lVAalDDrLn4Y2jEOleXB/UiMmQof1eQOgDGcDUUqknA4XLD9b8ylH3ON
         cuUswTMlLtTFjU5fE4Mcu9vBy9byfE+cCMsNpXD2DrGY4ARzWrL6hSM+RgWMzquyGxGt
         1te2SXduuNUfS5zzCFpxeJtfmqv3seu3G2Wc/nCRMtz0MUXLg+S/cQ5VmmNJR5m4T7D9
         ZM7g==
X-Gm-Message-State: AB4q+uFZBd/sPXKSNC6kyiFP/v1HtE3SHIZYlv5/r5sDPhyXFo9yu2fw
	Vpgc/9j0qxpj4W0vezTF1zKx4FReUz9kHPFv/VGcW97pytEKeb0xAlG3q27kwFOZoMXVErT7bu2
	CfL1vcTW3qhFuOpfjyhLzxKkirOd6PCo=
X-Gm-Gg: AZFdTZfzNQLjW5PvwzkNBjF9mJVH274rkCGwPgqSUZbmZCm+vkbPY/B8E6weuTo3Uko
	JnvCuEiTBZzJ49np23XWLZOFhbaNwSCDzHGZ9+wrHJfLDcqMgli7g6t6Y7Ik0clRF7iAzpQtGGW
	eH438WFSlSuO496Ywnhn/TqwnjO3l1n7oQCsk1ueh5N2ZC6hQegNrMkjzUIVkOPFHAGI6ZVuP5E
	IeiP2mZxH8va9muqedU99AOk59tXz24EZO2RA2pEEEbyz5KBuW8Iuoet0XuGmqzVUQgFr3dEYYR
	V0GZ3uOh1U8nQAMYCLIvovgi89avXkW1qnW+feo3MR33BsDjNfQbsKDEI/BoWeQo9piYRMCY1/M
	WdgqK5jcmf6qweEc4UxQJMC2vplp0Z9VnxmZdRNkefFRDufJTx/+rdF8k93FyGxd+KfnrLos7Or
	mm831wfemiUBdgH/BJzFVWmla2oNwI/Y47HkfuAF6ww8195w==
X-Received: by 2002:a05:690e:a44:b0:682:2886:517f with SMTP id
 956f58d0204a3-682288654bfmr2131587d50.55.1798153202924; Thu, 24 Dec 2026
 15:00:02 -0800 (PST)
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
 <20261224-mica-adsp-v1-1-798e8b7f7390@gmail.com> <sashiko-outbox-287678@kernel.org>
In-Reply-To: <sashiko-outbox-287678@kernel.org>
From: Chia-I Wu <olvaffe@gmail.com>
Date: Thu, 24 Dec 2026 14:59:51 -0800
X-Gm-Features: Aa3M54oDIgOXla-Y5zaH8B1O529xuOViq4E1WXpuwy34hCR47bftLbKdAuOb0-Q
Message-ID: <CAPaKu7QHZyWGx90iZUzXMwbLnvW5Fy2-Hfg_HLAHHAj4y9zKAA@mail.gmail.com>
Subject: Re: [PATCH 1/3] firmware: qcom: scm: add qcom_scm_is_pas_get_rsc_table_available
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 12:45=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] firmware: qcom: scm: new PAS availability helper bypasses
>   qcom_pas
> --
>
> commit 9e3cce611c3e9dfd81c706375133adbf2ecd8538
> Author: Chia-I Wu <olvaffe@gmail.com>
>
> firmware: qcom: scm: add qcom_scm_is_pas_get_rsc_table_available
>
> This commit exports qcom_scm_is_pas_get_rsc_table_available() to query
> whether the QCOM_SCM_PIL_PAS_GET_RSCTABLE SCM call is available.
>
> > diff --git a/drivers/firmware/qcom/qcom_scm.c b/drivers/firmware/qcom/q=
com_scm.c
> > index ee2d801892b0c..1da2bc5544243 100644
> > --- a/drivers/firmware/qcom/qcom_scm.c
> > +++ b/drivers/firmware/qcom/qcom_scm.c
> > @@ -1038,6 +1038,19 @@ static bool qcom_scm_is_pas_available(void)
> >       return true;
> >  }
> >
> > +/**
> > + * qcom_scm_is_pas_get_rsc_table_available() - Check if PAS resource t=
able
> > + *                                          retrieval is available via=
 SCM
> > + *
> > + * Return: true if QCOM_SCM_PIL_PAS_GET_RSCTABLE is available, otherwi=
se false.
> > + */
> > +bool qcom_scm_is_pas_get_rsc_table_available(void)
> > +{
> > +     return __qcom_scm_is_call_available(__scm->dev, QCOM_SCM_SVC_PIL,
> > +                                         QCOM_SCM_PIL_PAS_GET_RSCTABLE=
);
> > +}
> > +EXPORT_SYMBOL_GPL(qcom_scm_is_pas_get_rsc_table_available);
>
> [Severity: Low]
> Should this availability check be exposed through the generic qcom_pas
> layer instead of exporting qcom_scm_is_pas_get_rsc_table_available()
> directly from qcom_scm?
I can add qcom_pas_is_get_rsc_table_available in v2.

I plan to keep qcom_scm_is_pas_get_rsc_table_available because
arm-smmu-qcom uses SCM directly rather than via PAS.

>
> Other PAS client APIs, including qcom_pas_get_rsc_table(), live in
> drivers/firmware/qcom/qcom_pas.c and dispatch through struct qcom_pas_ops
> to either the SCM or OP-TEE backend.
>
> Because qcom_pas_ops_tee implements get_rsc_table via OP-TEE rather than
> SCM, querying QCOM_SCM_PIL_PAS_GET_RSCTABLE directly returns false on
> TEE-PAS platforms even when resource table retrieval is supported.  That
> would cause callers to fall back to IOMMU_DOMAIN_IDENTITY unnecessarily.
>
> Exposing a qcom_pas helper in include/linux/firmware/qcom/qcom_pas.h
> backed by struct qcom_pas_ops would keep callers backend-agnostic.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-mica-ads=
p-v1-0-798e8b7f7390@gmail.com?part=3D1
