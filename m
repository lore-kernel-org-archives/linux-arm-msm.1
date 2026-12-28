Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798465515;
	b=2ogG4k5MuMJbfcPbSWOngz2rAj7JkTbrMf4RpuZYmlvCNdQZ9uLz4Yo3oyAwA7w2n13H
	 TnSeSyWbi0Uwgyr4S2sP5xUB6+yWJsasJOdwvPbxa2VF0yRXFGkY4Gq2DkT2/aPOs/r1o
	 FCiqb3SZAEctdOW4DO3HZUQt/qnO88kbWNgtbl4adlNskNfT3i9/KKdG0kB8EE1I/l/GQ
	 k/KzUl0ZvV+T426XDWxJRIJOuhlzuR391pwG8VFQkJAy7bWLDy8c3kuBCOhGDhWI8gkrF
	 sVYAyyUyp0iIbEAZV0nqUyPcQpUapIc/dH5V9uDpouALKI5yYj3mmeTa9nsmDh4pN2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Q1aw92S7il1pahElYsDi5QQSrMU3rKt0zvqUXE27/AQ=;
	b=hOL2/IOcmPjJE/F3JnaopVGZrjbboubwYJ7ZZa46KxAlNvG+n1gTDvp1l8Nf8zoYydfJ
	 g6MlzzeaTlFEhNPJds02grrtkly9pN3oU4O3nWQUyYk1uCJbG71qTHJvwCaosZBJ1k1oB
	 dBtcCsDDrSwn7mGRlke7m3ZOSW4f+o5521pIOJT8nkPhFKCogPhMIxoKNbZGuFLTCPAz5
	 s00JmBZc25qYVsQaeBMOk9qxdN7WBCRn+/YcAhPtM02DZWnNjWwOpeCuAknluE4FUXHeU
	 O1bmKYhpcSOqgzOzw0Y4C3FcxwRrPzJtVv0kbQYYdJ8+oXr2nrf+TuHs5s2QxfEa1Dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u852vtr6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B4A1606A684
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 13:45:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B4A1606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u852vtr6
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b92a98d179so27127287b3.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 05:45:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798465514; cv=none;
        d=google.com; s=arc-20260327;
        b=Rbp1UFjsjrj30+zhpWeFzcOaWFXAEZvJKUdf88ojdDHnZCI6HC1sfGeOPp/4bZLhXb
         XIKyDed0JVIZHC1W/9913EdUjXFSAyrYBDCCQBurRbZ7pYZp1rjcOBrt2GR4BQFp2agE
         j1g/LgkpFT3FxrK1OD3w3d0bGvXqYj6bFO2s3RJAtj2XHMft5KMoLjZiKaMhwaoFg02F
         Q06I/NBd1DCu4m0HzIdnMY8dCcVdP6oTYJdkQOyDUe7Na7/4yc0/n70lP34FG3msBz7g
         y6i7v9Zc/QSlEOcVd6KPDNK4Oo6fJi/A+FcAmfNXBsci67DE9Nm3xZIxptXRh4pDrt9D
         J0AQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Q1aw92S7il1pahElYsDi5QQSrMU3rKt0zvqUXE27/AQ=;
        fh=DRqQICZmclWjne3RygkxeYDQv7pRKfG5zJPUZsMaCWA=;
        b=clToxYwRRnk/b5ItusJr0HNWf+QmHMsxJJrr/TNS99n4trV86ZoM+ffiPrCHJjYeHC
         5C6ElQLUxzQb6dZgxW1flHObqYAlLpyjv0SaTRiDhGByEK8TE3V/5uWm1pUIlGeU8gy+
         UkRT+6tbbxPitN1lYJDwymF/jRCElNI3YWeP7HJ+7+yvlI1x49FGMJlou8fPZ+uOvXDG
         lEt2tVXhP20uTmFFeB259A7juuJP33VFu7cXitJYli9dqeXYEIF8bPNif+xkLr4ScWhh
         Tb4HuKUSYncGbi54KvqJNMkKv+/qfSHzp9hh2mveYCr+mj9MNCsAQy9jVHKPATCcuFPb
         3zvg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798465514; x=1799070314; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Q1aw92S7il1pahElYsDi5QQSrMU3rKt0zvqUXE27/AQ=;
        b=u852vtr6LO5arGzVtdmAXq22IoDdGUgiSWNQQrOfMWPQ2YfxZzoBd6OZrGfq/7UmJX
         OakCADJzT1RECrM1lsVeTl+SzVt6ZdSarYre1x43hOeXwqwWyxoL6DE+oKceoSCFUbb4
         uFBMFOGrPlUUx0bOiIttA9cuwPPHT2Kafh+pnQVwwbbJ1Yg0aucvNIQFdLkZXmEkHqaz
         fHlDVLZPL0MZ4ZlYCdBjmRO8JpXH8h6aWEU2z5oaPZpkv30+BxhuvQ/Zs1OXJcsEhRQd
         6dBXmo9OgKPYUePRXbI3VfpKvy8++jh5InCuNKZbnI7yDEYPuABdbJxbC05zui8yVMVT
         +i1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798465514; x=1799070314;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q1aw92S7il1pahElYsDi5QQSrMU3rKt0zvqUXE27/AQ=;
        b=P4dApdjB4JFXvV4bZ2tCypOLXpYm4swvfbfmznqZJVft/Hkue2lGEtJSP/raN/m4yM
         gZxSguiPKP4Q3XnNeo8JXrkOfP3Z0owwc6WMziuOGnpHJx4Fs56nhWJ0HOVbYaOKrwW8
         804tFxJwJbpipvsOoERzwAyl3QLlbAeR6RwgPO56AiuCJn2bvRyBf4GLkcArR2rAPJtK
         qpd2ilIMEjcWePIY6IN6xPsptk4YzoSWr1nkHlBddsPDRLIQ6l2/On0nC2enlhlin79Z
         +2RV8aleROtmjrB8By0O/OxRYmFugY7U/rYW5oAoVL8PsHHwPtgDOMeGqDJB4zobOdHu
         3K2Q==
X-Forwarded-Encrypted: i=1; AL+hErHGP4j0kzuHPaIkAfa3hWY8EI2oB6Wdgi1ZW7ocf3g6MigVHmdt8JeNIVz/Q8mxF6oNG4foOXk/DR+6dzXK@vger.kernel.org
X-Gm-Message-State: AB4q+uE0tp/w5Du8EsPWIS7+EAdkkSqclbg3IWW1HFIEmwL0NZjYLDOX
	n7TFgEBZTW7yTE/We9i1EWDtTC7Z6P8NBqPya7F/90JkjDl3AbdJziTwb2jHNC/MIkuom1YQfVj
	Z/4gNukztdAVUklsoU5itFwOhqd7IFepC+874GUJ1qQ==
X-Gm-Gg: AZFdTZdvLNr82sYgtiaEXuwOVGZZqFEIZg1m3cZIGwYyuWxrZDHReYP7c1dyEef0eYC
	EQ2uhaQ6Ux2vejrdMtBmKCAVUCyBxD00lVL0CwkSmyrM0CSDsq8V4YIxFZczf3ROZwupuE9kdtU
	lVtaRuCbweQQcUUgvf8yuH19S7PrMigzXvCwMXjvuQB/woeZ1+J6FRU/NBiUM3WJAHE2dv2L0K8
	jtRxRgAXmCwBXhKZkIMu2aBKYdBnPN7bwr76m9eg7jvFvD2/MYuZZEtdfmmhDRjO4ekRD2+L+jx
	0FKsdz2N1OFfnmdHiR6d4ncja98aTtNSye9CJ1tqz/Sfwoo3hQ05IfM9anyIqIw7TwR5Tab+1v1
	qQwmoDfkU9i/Ae+r2Dusf+gZ4+M7zmAMrQvX4eMA67L70Xl8EWIjNSN46cLQGlX/BhHQAWtul/8
	oxsaSBYyABThvslHv9j4tF5sc7yb2+Ccj4WJ38bo5VNVjJBQ7YcbZSchaoTSqo6VQvs+7RRL0ao
	bE=
X-Received: by 2002:a05:690c:f13:b0:8b9:3456:48a4 with SMTP id
 00721157ae682-8b934564ac6mr35823977b3.29.1798465513534; Mon, 28 Dec 2026
 05:45:13 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228125528.482525-1-robimarko@gmail.com> <20261228125528.482525-5-robimarko@gmail.com>
 <sashiko-outbox-290420@kernel.org>
In-Reply-To: <sashiko-outbox-290420@kernel.org>
From: Robert Marko <robimarko@gmail.com>
Date: Mon, 28 Dec 2026 14:45:02 +0100
X-Gm-Features: Aa3M54p3jlmnmEgtuANGks3uAcdoFxYpKoAhhwhckX7l4IbV-RFdQkXqibclMlc
Message-ID: <CAOX2RU6Xu+RvHqgknnQwgoWjX=fFaG_V7b1r5j50-LXHkzi_eA@mail.gmail.com>
Subject: Re: [PATCH v5 4/7] cpufreq: qcom: detach IPQ CPUs before CPRv4 removal
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, 28 Dec 2026 at 14:06, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] cpufreq: qcom: private links.status and device_lock in
>   qcom_cpufreq_link_cpr()
> --
>
> commit d4929e54a970c5861d2da068c626e3953d009d18
> Author: Robert Marko <robimarko@gmail.com>
>
> cpufreq: qcom: detach IPQ CPUs before CPRv4 removal
>
> This commit adds a device link from the qcom-cpufreq platform device to
> the IPQ8074 CPRv4 provider during probe so that CPU power domains are
> detached before the CPR provider is removed.
>
> > diff --git a/drivers/cpufreq/qcom-cpufreq-nvmem.c b/drivers/cpufreq/qco=
m-cpufreq-nvmem.c
> > index 74abb3f47081a..1b9b8c154a50d 100644
> > --- a/drivers/cpufreq/qcom-cpufreq-nvmem.c
> > +++ b/drivers/cpufreq/qcom-cpufreq-nvmem.c
>
> [ ... ]
>
> > @@ -487,6 +491,51 @@ static void qcom_cpufreq_suspend_pd_devs(struct qc=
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
>
> [ ... ]
>
> > +     /*
> > +      * Hold the CPR device lock until the link protects the provider.
> > +      * device_is_bound() stays true while the core drops the lock to
> > +      * unbind consumers, so check for an unbind already in progress.
> > +      */
> > +     guard(device)(&cpr->dev);
> > +     if (cpr->dev.links.status !=3D DL_DEV_DRIVER_BOUND)
> > +             return driver_deferred_probe_check_state(dev);
> > +
> > +     if (!device_link_add(dev, &cpr->dev, DL_FLAG_AUTOPROBE_CONSUMER))
> > +             return -EINVAL;
>
> [Severity: Low]
> Should qcom_cpufreq_link_cpr() be reading cpr->dev.links.status directly
> and taking the supplier's device lock during consumer probe?
>
> dev->links.status is private driver-core state maintained under
> device_links_write_lock() in drivers/base/core.c.  Taking the supplier's
> device_lock() during consumer probe and calling device_link_add() under
> both locks couples this driver to internal driver-core locking.

The CPU devices own the power domain attachments, while the
qcom-cpufreq-nvmem platform driver is responsible for unregistering
cpufreq-dt and detaching the CPUs.

Consequently, an explicit dependency is needed to ensure that the
CPUFreq driver is removed before the CPR provider.

The supplier device lock is held across the state check and device
link creation to prevent a concurrent unbind from starting between
these operations.

Checking device_is_bound() alone is insufficient, as it can still
return true while the supplier is being unbound.

>
> As noted in drivers/net/pcs/pcs-xpcs-rk.c:rk_xpcs_create(), driver-core
> discourages taking a supplier's device_lock() or reading managed link
> state on a consumer probe path.  If atomic supplier-bound checking with
> link creation is needed, it should use a driver-core helper or flag.
>
rk_xpcs_create() also accesses the supplier's links.status directly
and explicitly documents the remaining race with concurrent unbind.

In this case, allowing the CPR provider to disappear while CPUFreq
still has active power domain attachments can leave CPUFreq accessing
freed resources.

I agree that a driver-core helper providing an atomic supplier state
check and device link creation would be preferable.

Is there an existing mechanism that provides these guarantees, or
would introducing such a helper be acceptable?

Regards,
Robert

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228125528.48=
2525-1-robimarko@gmail.com?part=3D4
