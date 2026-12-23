Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798058498;
	b=wzyQ8OQZWJffAnP/uDS/dkyREWKDVgoAw9SuWWPJhwEP/3JKw+6kPY8uUFwSTjGWYXDl
	 ZseWKUjnQ6NP+HzVfY84r3++ToY0z6eZ6RFeyrU1xSTyPLfQuAHvRWRlqOwKr5doEv97L
	 JUAxS2ByPbEnL3TwL1AOL7aRo9aoK12UQGhs/2cMmZ6pbqx/V9Jw5EIRcrAIuxIqpZ8iL
	 5TGIXtCFXTYz2/mh0Tmdk6qWfP7H1NAVeBZX+0Vd99v6FZRC+QMAZvC6FKl5yKt5wbVxH
	 4Crn0tFhAtyjcCLgp9dv4SH5Q/cezPYWTtz10dGqB2pMbQnz94x0aAdv+p5Tg+NTBOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798058498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MomM6T2AXOZVgEMeHL4rmIbb6Oe5Q6uVe8JZIMTUKTU=;
	b=NCAtzFP33ywIzqPnFPO2/OnPrUDDbJTKdbZn/eheaVnw/1dONbJ7UEQnc/iza+HDmXcK
	 BvWQfk5MusGFJtl8mZ/RsODB+wYCEKnd5w3dteGZyAply2RornZEtHUx00gcUmzWy4uwr
	 FAuG7ZIQBd9kF50ecOdVXu9l+DN6inCuxmSzn8/eHEoe/nRmukvHXZ30tp6FOxvZpmQ7K
	 jrjo8gUopalOmwcAXf1hPJgr4G07ksekcjaAcwbchR9khfQym9nD2SNcSv6TUDK4vtmyY
	 K/4IM3yv7RUieRnau+SfU5QyWJoy+5vgzif6PkQ80jAZLw86I+Q6uyoJEc6VPFLJzsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qbCIMo0d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1B35606A336
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 20:41:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1B35606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qbCIMo0d
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-6821834b7a1so1607333d50.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 12:41:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798058497; cv=none;
        d=google.com; s=arc-20260327;
        b=HjJO5FtzHPcUiRb8X2PegbyeCWWOltGiTrFmv36+P8Q6XEiHsAmy6bby5HvSnKbUUU
         g38h0BjwiFmrhto3yt4K7VEUwwmQGXBySToOuP2X1VwPS+8I3G6OS6zCTITuQtLSFc/L
         7r+DjUKR1z/0w+swXDSeshoM0Eem/KLqub5tYA/e8mtVL2hJbOhd8QqpG5okXkYOCN7P
         hkuLClP+ETxKar1V7lQFeCSoYIzbFxQVlcae7JHQpInOV4eVejRXtgbvHnraJ+rNKvjZ
         an5UgV2OYkaeEyyg+XrWRsnlHR+hURPaqi5m76SkLbONzVhPWxQvvp0kAZPg25UsjgHd
         NTQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MomM6T2AXOZVgEMeHL4rmIbb6Oe5Q6uVe8JZIMTUKTU=;
        fh=xb5OYv1CjHxVKUIdJHMMypgRDgLiDua2RnuahNOsq58=;
        b=DAGUYmIYI91GSh/j9OgOBprP4xW4aU7dD539O3fi6W21fFUq4uyzTG90wLIE10VDWr
         NYL5TfjFfPoHDZr6st9NR3mT9u7Geli9QJgAIe86tNkj6L2HkpCRjXPhiuRsMImBkfHN
         NZlc9qCgMNcoJSRSdOnOCUKJWTDjOvGExXqXAkB1bYydRl4BOUCM2rMjxXqABgoaT5S9
         NRZR++sjpJUwyTRswgZdjeA4h/66ctdS+84bgg8TdrhA9Y0Ncpa81IOJAuODNmU6tpnk
         cVxMQPlzHGyolJlf0YjnjPEoygzjI8FvvaFbjmRXlVA7VBq8zXWyhNfj72C4Ei4rHA48
         AUHg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798058497; x=1798663297; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MomM6T2AXOZVgEMeHL4rmIbb6Oe5Q6uVe8JZIMTUKTU=;
        b=qbCIMo0dhS9wbrGSGmd2kJJ/5lraxAi3CFOumFwhI4Y6Hvn9UgFxIfouq6cTA9A7hN
         neKQAPp0KPqC+uyqd1qsEEqifpRwSOl6T+/ok6aZ+5Dc5F+mb2NzBgJMY+2mP50MBJg+
         ttBs22VAMPRG0XIQbakkTCqpg5wJiL/2Bf2ex1xwKAKQp38Nc8SjNX9zPxCE3HVZelQ3
         eWNPNSGZhOl5N+7JL39Kue3GYEc/z+Ajd5TQGoVmimM1cSX26EYNCRMcg+vS8ALJ3cR4
         DNL2Qeac12stL+RISsQ74K3TLALMbCa55ETHr2vKlK9sLSUQiSKj3T9G7/939OsCWqhj
         vtZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798058497; x=1798663297;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MomM6T2AXOZVgEMeHL4rmIbb6Oe5Q6uVe8JZIMTUKTU=;
        b=1Ie+QoqE45M0tgqSWLbQsycYQ4wrdFEdARvHDMdeqGWZ5HVOTcPY/uhAvbaKvxsIbl
         pBE+okxHIFUoodXrPeYWkTlttzopI/TjmC6EFeGtV/L8mqlph89fPH+hyXxT1o9N5Hg6
         Ya5fKqURG/5DJffJ27JcuNqhXsxeQ9Gwv4p6qNJAHNNJ8YjpO66MsSSq3nqzQKOqgPQG
         a8QUTYnkJoVmDsn0V/AcPowkEaD28KKcNngIbakh5riyMRrJWcB+FNp19f3Pw0lk5umT
         FjVNlifdvUbLcl6/PhGmxYmMPwwHmemA+kPQFwrH59UJaU+WK9mTNqkC3/lb/JK5twwG
         q21g==
X-Forwarded-Encrypted: i=1; AL+hErHq05UG+cn9UZRvwT7GYOq1DyLMfrfiY1tlv72e1X4g6ZZAktOnXu6GRJ4Wf81/BUrkDMbYwDrEDMzg1lZf@vger.kernel.org
X-Gm-Message-State: AB4q+uHxxOdDCaMZ/kS58d05uQ2U4eTY9WWwox5pAdUnqEdYU7Q40V80
	nGyLQSEEOy8NqdAI6D5BbzdH0crAqoY+80WPVhuKD+++KDX/EznbqfwdOKXDqlpKIDWLyjIj/Dl
	weD5r/YQ6m/QEcIDsgescq1hzjeRzZUQ=
X-Gm-Gg: AZFdTZf75AM6PYmB1fHRdu5En5GUd9iZUd1XNpfmYAXO3zpzg7TiVenygX8L/zLw63U
	zklwy5OedeH08N/3HScU+fqK3so7UerxMdnRJzQXniRdau6saYZT7bLUy5+2Q0cAp6Kl75WXjR7
	uOSDbZrRN0RvQWWH4qOt9DLLrXsgPJau+axCnRMCJ5Mo4AirVCS8kloBf3NNKmPPlzGmbhU156C
	fCwgA7LZ3jp9j4NqQsnH4QvSk4kV+3yPyfoTvYFinBpNphZ2LsCKTFXjgTXMP/h9HDZD6gcpSjX
	ftyFkCCRxlxyqjp1Di9iVHDif8SFhrxgXY4GvB3240F/U6kI2sN5aZ/PZ1lhQiCQNwHwKUkYdgx
	jH0APMWYdFWpzWWYYXL05pM3LHVImlhAbjDsy24WP1zULrnqpsGlbRriAFdffjx7Qr0J8nCKFJn
	SPvSZhHEeT9VJ5N+hSRVM+SrUb92MHu5c/SOtJtqa/mchd4rG8hOCdTvkWvtMSxpi0sN/7Pwhje
	ec=
X-Received: by 2002:a05:690e:4814:b0:680:98f4:7a75 with SMTP id
 956f58d0204a3-6820eb1d9c0mr1451380d50.26.1798058496857; Wed, 23 Dec 2026
 12:41:36 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223203117.1652562-1-robimarko@gmail.com> <20261223203117.1652562-4-robimarko@gmail.com>
 <sashiko-outbox-286579@kernel.org>
In-Reply-To: <sashiko-outbox-286579@kernel.org>
From: Robert Marko <robimarko@gmail.com>
Date: Wed, 23 Dec 2026 21:41:25 +0100
X-Gm-Features: Aa3M54qzVELXSaTfVKzFUynW1Ry_XWXTPzdlqhCECR57rnohPBMctZlaLslBlMg
Message-ID: <CAOX2RU4pWfkH=fY_GTSa=kjEbYtS-E76xy5TwMqYG_QAO+Nnwg@mail.gmail.com>
Subject: Re: [PATCH v3 3/7] cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 23 Dec 2026 at 21:40, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] cpufreq: qcom: mandatory cpr pd_names breaks IPQ8074
>   qcom_cpufreq_probe()
> --
>
> commit 600ff3ac17433ddfc179a8276b693d2f77876f03
> Author: Robert Marko <robimarko@gmail.com>
>
> cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain
>
> This commit adds the "cpr" power domain name to match_data_ipq8074 so
> qcom_cpufreq_probe() attaches the CPR power domain when setting up
> IPQ8074 CPU OPPs.
>
> > diff --git a/drivers/cpufreq/qcom-cpufreq-nvmem.c b/drivers/cpufreq/qco=
m-cpufreq-nvmem.c
> > index 3f933a4345262..74abb3f47081a 100644
> > --- a/drivers/cpufreq/qcom-cpufreq-nvmem.c
> > +++ b/drivers/cpufreq/qcom-cpufreq-nvmem.c
> > @@ -471,6 +471,8 @@ static const struct qcom_cpufreq_match_data match_d=
ata_ipq8064 =3D {
> >
> >  static const struct qcom_cpufreq_match_data match_data_ipq8074 =3D {
> >       .get_version =3D qcom_cpufreq_ipq8074_name_version,
> > +     .pd_names =3D (const char *[]) { "cpr" },
> > +     .num_pd_names =3D 1,
> >  };
> >
> >  static void qcom_cpufreq_suspend_pd_devs(struct qcom_cpufreq_drv *drv,=
 unsigned int cpu)
>
> [Severity: Medium]
> Does setting pd_names unconditionally break qcom_cpufreq_probe() on
> existing IPQ8074 DTBs that do not declare a "cpr" power domain?

No upstream IPQ8074 tree has CPUFreq support of any kind, so there is
no regression.

Regards,
Robert

>
> IPQ8074 support in 0b9cd949136f ("cpufreq: qcom-nvmem: add support for
> IPQ8074") did not require power domains.  With pd_names set,
> qcom_cpufreq_probe() calls dev_pm_domain_attach_list(), which returns
> -ENODEV when genpd_dev_pm_attach_by_name() finds no "cpr" entry.
>
> Probe then aborts without registering cpufreq-dt.  Because qcom,ipq8074
> is in cpufreq-dt-platdev's blocklist[], there is no fallback and CPU
> frequency scaling stops working.
>
> Checking whether the CPU DT node declares the "cpr" power domain before
> attaching it (while still propagating errors such as -EPROBE_DEFER when
> it is present) would keep older DTBs working.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223203117.16=
52562-1-robimarko@gmail.com?part=3D3
