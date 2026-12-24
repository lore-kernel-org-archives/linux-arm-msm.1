Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798131891;
	b=Pgglb4I60cD9LiIfJlNfGgiQjjysQC5URtMlRitfwjAmpYKzxsK3gvuUYGi4gq1Q5xHS
	 t1SfvpoG5tq3HqG9M9Tm9OpeoAUoVsaEdEtO4ztX5FxpP7CqZBnTm93Oil8qj3yXqm2p8
	 oX3dVB3g1VWURvrweRzqS7vYaR2yzA+U64I7WWkWlOJjD5LKZcDHQpXmvpdGByQnzriW5
	 RriqygJ80AyWk1K5aceCLtGEq2DflhrYvyx3u7kghlcmObTcAnT4OXTSQl7pkM/FwZd04
	 KHcWdgyB05D8s31wASR68n0EcQscjDkrydsfxGlpMAINVfkPKlSVKaJwrapAwbXZbyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798131891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/MvvPkYQp/ckSqwl3FYw2vh0rzS6PeY0UYCKvhecC+Y=;
	b=ssglD8HiD8dAP01HT6aMMStgkNKykHqCFRQ9+UaVDaJE1j7Avc8ytXXhYMGoFTqQN7j1
	 RfIoaia3Pn3W29XdCFe5vLKWKhdi+vMrHHd7uPiW+rhXUXM24C7QdV3iF9oIu0oPt7OC1
	 1ELDBhEBzUSd1Lj3+AlksXLqwqDzT0M8MDZTAgzMmFAmcivgQzlbCnTDeGe8bLxBh6fBs
	 TZFuRrY2V3UdWqs0XpL9mkt/JBZOGofapMj0Yn3FpG88ycf6gJNeMIa6huesBP4e3b6zf
	 4yjx7AJPevTSoqiQeX24V/bi/+dfr5ErrdcVA/9WK06ycVf08RlObaci7RqpOn6WTcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kuigXWcs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AF9B606A320
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 17:04:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AF9B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kuigXWcs
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b9217a01f6so22190457b3.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 09:04:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798131889; cv=none;
        d=google.com; s=arc-20260327;
        b=hyFCmXcdOgZvjOhmL8zsw0wGbJSDL5tMOFLjyxD9ZM5BZcZd+plhQNlgsehJYmasFP
         gYeiSr33yTN6wIvLu1nPzJZCamQt5ZL9Y1rdb/tNHumligTmvAdJItduHgH6PJ3klym7
         fOS6FujAqMrEqSRwwa5H/zb2lV2En1B4Mc3Yt5rL3JhyLYZk2Pl5LLmcHsTDwnXch2Ge
         l1nP7SQLAkS0Mf7SWTogd7KhsTDDvFX49BlMFPVfNRh8UE9haDOv8Mh4aCyLa168Ys9U
         a7w3EwlsunKpSAnaBImOBh0RWGPAunIq0rtU6fQ8EvzoVDA8h17XDzWJQ3kmg/5aoiqp
         wU7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/MvvPkYQp/ckSqwl3FYw2vh0rzS6PeY0UYCKvhecC+Y=;
        fh=6q0weJmoT+8FUWcRv/KltfRowu24le0BTe0dGUnA3So=;
        b=RE18Hgw9GtotPE9zcGpb80arQ036wpoN+uBxxjUTNIhqs5pth9alGSWZdc9LsXlnt6
         fny7HuX1jTLsU295sypHq3NV6CkdfwnflZlblYYGFyLuNwJSKUCoX3jCUGkRLQ+WcYtY
         phGj1EO6qbvETjMgm/psGFeKcmBt5Ut32Ybfn0643OR2U6hEGnae6EfSGs+pDrRzrf8r
         0LDN4M/PLGeD6QbGYURl6OPcza/lONpdyOALAU/ZsFn2lAJPsrxx2t2nkPzd+OCSJsAv
         vzXW5nolnkzS2b7rDZ5HgazkdE9uR+H1gsa9bHs/zmIjUkcDAchAkkaE5B7d3XU6eFdW
         WRAA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798131889; x=1798736689; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/MvvPkYQp/ckSqwl3FYw2vh0rzS6PeY0UYCKvhecC+Y=;
        b=kuigXWcsYoVPXdsPpunuOprjB5SMbPCAYD3tW5s9QwFPfYRm12jix5FgzHsmLNahdd
         hdR+W2M0QHwPZ4t82DebupDe9H5sbAf1LAkCNQPJXVogmyufSocJsq4OBPWitrTaQwBy
         EJAA02DpTRlmtc7hjcLwK1W4RFYN4ut+HFw3NsvkN7JTpe1VHpRWTp/F5UHuiISVzNRF
         HPAweI/PVPSvKQEnA/b2dUMyMQzQzHCHk3wZmrE6VHXBWVlGO7+OKwCfTa1vdoB6CLTP
         KTG8ujkjpuDrGCD4Pk7LlYiQhoBOIyceXLhHT/azY56U+pp+ki2HQveSQ/v42Ms5APFP
         +pgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798131889; x=1798736689;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/MvvPkYQp/ckSqwl3FYw2vh0rzS6PeY0UYCKvhecC+Y=;
        b=RnZknfEQYgwUPaeL7aniEoUCTXmZsexMv3I4fXfcekdMNoFdbclb1ZxJtTI3thfFty
         NWpY6GdmY9emUbcmlTiaBXd4ZXi9h0hAqGaJrpt87IWQb3qGg5CJt81k7miDdPMIiCZ2
         0KBWgnAwc24USyjhdR+GVdNPmtiXjPZ6ZfFtObrkYC3eU2wk+4YA+VSNNUD6RUbG0090
         TqZfaHOQyqQ7rsf8Fmwc0ew4QZ8PXNnbjvLVH4kMTOoLX4BsPtCzv5NC5aC6JIFJPmVs
         mYimXwKCbCTXJm3QTqqOJmAEYwojuSRTPZ2KJAi22WmT22RHmvvvAkFt8LL1nc0H0wBD
         UyhQ==
X-Forwarded-Encrypted: i=1; AL+hErF4mYR6KcFTsJQQvN9pHbCa56MMci5KKvJrZ7V1RKqd9K/0TPPzi0CKEwKfhVWIgMHASrqbQbJQnEGpd/Y7@vger.kernel.org
X-Gm-Message-State: AB4q+uE4GTcFQEd8rHf2LdkJn0bNAOHbyzuSEulT84Rk4D8xLBbZlo06
	iJHAUUFpibe8ipSg92w7fRE/XC4KHw2euG7gPP6JrtEC5Y7UDJkdUNNlBtvxGUnxNOpZl9zwVJ/
	IgraUMaRg+q9wOndDi+VsPP8tK3K18Eo=
X-Gm-Gg: AZFdTZeul2uxGT5RKR4IbrLCDKaMddWbiBGBcSP7ROqyYmceS/KlMmn7UO8aqPvV57B
	juwN8r5QciHMqqjAyFPgWDDmZyEssliMRaV+3TUXzsBX2oVesAt2BT4MUoKZD1r0S/BKo4aQ9bl
	d5nEpMb2KfYOKMTJvH5ivwOeC9byfSlAxtE2iaPD6ct46eTywI0LgpMyPqLpkatS6yyJ05MXHRe
	G5DlgYM9v7CT50ySr/tvlzgXkshHJ1uVG6RAeUgdsl6LmbsyBEs+tthmt+Vea0Vs/di955fMSZk
	pPqH2Ti2AMm/mbP1vVRvikQ7CkT36GfMt/RadCDsp++GnZ8aRm5TPqIynGuLQxDQCpoHH3YQVwK
	uIgmmPvjMw3gN1qkoB5ZZ2MncoMQzUmG/xe+yvB0ijJnJQZoyvFl1x1sdX40s/DbkM/uDjiXnbn
	uAqgTSINc0c/SeeriXJ8RKD86dl834JTtvTbcnni0OoQoS6fvephEw9gmSIOxTGr2GX2gL+/ZD+
	SA=
X-Received: by 2002:a05:690c:498f:b0:8b9:3834:15b6 with SMTP id
 00721157ae682-8b9383419a7mr11158077b3.32.1798131889291; Thu, 24 Dec 2026
 09:04:49 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224164554.970498-1-robimarko@gmail.com> <20261224164554.970498-5-robimarko@gmail.com>
 <sashiko-outbox-287548@kernel.org>
In-Reply-To: <sashiko-outbox-287548@kernel.org>
From: Robert Marko <robimarko@gmail.com>
Date: Thu, 24 Dec 2026 18:04:37 +0100
X-Gm-Features: Aa3M54raBKTRb9UOyD9UtucpqVZzOXjKMC_U1h43Fl372ALcSoDsRyNPyNEZxWQ
Message-ID: <CAOX2RU7SSBgBK_KNyDHuKPfT4KzACMzE_R-Ar+dq0wm1pUTCRQ@mail.gmail.com>
Subject: Re: [PATCH v4 4/7] cpufreq: qcom: detach IPQ CPUs before CPRv4 removal
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, 24 Dec 2026 at 18:03, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] cpufreq: qcom: indefinite probe deferral in
>   qcom_cpufreq_link_cpr()
> - [Medium] cpufreq: qcom: qcom_cpufreq_link_cpr() breaks IPQ8074 DTBs
>   without CPR
> - [Low] cpufreq: qcom: private links.status access in
>   qcom_cpufreq_link_cpr()
> --
>
> commit ef751649876f02ced3dffd7c1244c0452123d4bc
> Author: Robert Marko <robimarko@gmail.com>
>
> cpufreq: qcom: detach IPQ CPUs before CPRv4 removal
>
> This commit adds a device link from the qcom-cpufreq-nvmem platform devic=
e
> to the IPQ8074 CPR power-domain provider before attaching CPU power domai=
ns,
> so CPUFreq tears down its attachments before the CPR provider is removed.
>
> > diff --git a/drivers/cpufreq/qcom-cpufreq-nvmem.c b/drivers/cpufreq/qco=
m-cpufreq-nvmem.c
> > index 74abb3f47081a..eaac7e206ac62 100644
> > --- a/drivers/cpufreq/qcom-cpufreq-nvmem.c
> > +++ b/drivers/cpufreq/qcom-cpufreq-nvmem.c
>
> [ ... ]
>
> > @@ -471,6 +473,7 @@ static const struct qcom_cpufreq_match_data match_d=
ata_ipq8064 =3D {
> >
> >  static const struct qcom_cpufreq_match_data match_data_ipq8074 =3D {
> >       .get_version =3D qcom_cpufreq_ipq8074_name_version,
> > +     .link_cpr =3D true,
> >       .pd_names =3D (const char *[]) { "cpr" },
> >       .num_pd_names =3D 1,
> >  };
> > @@ -487,6 +490,44 @@ static void qcom_cpufreq_suspend_pd_devs(struct qc=
om_cpufreq_drv *drv, unsigned
> >               device_set_awake_path(pd_list->pd_devs[i]);
> >  }
> >
> > +/*
> > + * The domain attachments belong to the CPUs, but this driver tears th=
em
> > + * down. Order its removal before the shared IPQ CPR provider disappea=
rs.
> > + */
> > +static int qcom_cpufreq_link_cpr(struct device *dev, struct device_nod=
e *cpu)
> > +{
> > +     struct of_phandle_args args;
> > +     int index, ret;
> > +
> > +     /* CPR cannot bind without PM and the CPU OPPs require its voltag=
e votes. */
> > +     if (!IS_ENABLED(CONFIG_PM))
> > +             return -EOPNOTSUPP;
> > +
> > +     index =3D of_property_match_string(cpu, "power-domain-names", "cp=
r");
> > +     if (index < 0)
> > +             return index;
>
> [Severity: Medium]
> Can this break existing IPQ8074 DTBs that do not describe a CPR power
> domain?

No upstream IPQ8074 tree has CPUFreq support of any kind, so there is
no regression.

Regards,
Robert

>
> Commit 0b9cd949136f ("cpufreq: qcom-nvmem: add support for IPQ8074")
> enabled CPUFreq on IPQ8074 without requiring a CPR power domain.  With
> .link_cpr set unconditionally on match_data_ipq8074, qcom_cpufreq_link_cp=
r()
> now fails probe with -EINVAL when power-domain-names lacks "cpr" (or
> -EOPNOTSUPP when CONFIG_PM is disabled, before even checking the CPU node=
),
> disabling CPUFreq scaling on older IPQ8074 DTBs.
>
> > +
> > +     ret =3D of_parse_phandle_with_args(cpu, "power-domains", "#power-=
domain-cells",
> > +                                      index, &args);
> > +     if (ret)
> > +             return ret;
> > +
> > +     struct platform_device *cpr __free(platform_device_put) =3D
> > +             of_find_device_by_node(args.np);
> > +     of_node_put(args.np);
> > +     if (!cpr)
> > +             return -EPROBE_DEFER;
> > +
> > +     guard(device)(&cpr->dev);
> > +     if (cpr->dev.links.status !=3D DL_DEV_DRIVER_BOUND)
> > +             return -EPROBE_DEFER;
>
> [Severity: Medium]
> Can qcom_cpufreq_link_cpr() still defer probe indefinitely when CONFIG_PM
> is enabled?
>
> CONFIG_QCOM_CPR4 is a built-in-only bool option requiring QCOM_SMEM=3Dy,
> while ARM_QCOM_CPUFREQ_NVMEM allows QCOM_SMEM=3Dm and does not select
> QCOM_CPR4.  When CONFIG_PM=3Dy and CONFIG_QCOM_CPR4=3Dn, the CPR device n=
ever
> binds and qcom_cpufreq_link_cpr() returns -EPROBE_DEFER forever.
>
> That leaves qcom-cpufreq-nvmem on the deferred probe list, retrying setup
> on every subsequent driver bind while suppressing errors.  The same occur=
s
> when the CPR DT node is disabled or fails probe permanently.
>
> Checking of_device_is_available(args.np) and returning
> driver_deferred_probe_check_state(dev), as __genpd_dev_pm_attach() does,
> would bound deferral cleanly.
>
> [Severity: Low]
> Should a consumer driver take device_lock(&cpr->dev) and read
> cpr->dev.links.status directly during probe?
>
> struct dev_links_info and its status field are internal driver-core state
> updated under device_links_write_lock() in drivers/base/core.c.  Reading
> links.status without driver-core locking while holding another device's
> lock couples this driver to undocumented driver-core invariants.
>
> If atomic supplier-bound verification with link creation is needed here,
> would a driver-core helper or device_link_add() flag be a better fit?
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224164554.97=
0498-1-robimarko@gmail.com?part=3D4
