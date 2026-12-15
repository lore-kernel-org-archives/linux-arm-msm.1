Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797300442;
	b=ecHpB1Fm0vzadzMskuMNb8+RIe57q5v94ZoPn46XDyYYSQfqdvgSaa4pgGw/GtvRLJX1
	 MUa/6xIjYB8ermqGiv5G2sMMQEZGi3BRBhEoFQ/0InpgMgyaYnuqFnoc/KsmKtaP9bSrr
	 7OcW+3wnDgSz/D+hS9BMkAKAdvKNt2TUugswg4v0JpJnxc6tPWJvTEstVbLw2eE/o/iZf
	 UdUCBsk7NgVY5OSI07zfCbMd1S5cxSQENYyd94rhWw3eNdkluy3GF5+MSn/RTXMz+eE+F
	 FCxB+IV4ZJHg82UzI68BJEJBgChO0qAavO8XcGZ454XYa4ydrO94sMLDVa7lZW4RYRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797300442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=l9nKTd5ZLQiI7pbVWdl1bzbbDHgELRwhhrYCvKTy2S4=;
	b=fv4xK5qFAi7PbE1VczEZlduE5ciflnx7H3RiM43HKzgKbL5wW89AKbcNB2m/XPh4EwRY
	 3pZxyMjsRpFxLBZlFg51wYGahHi5g2dHhAS0PRZcZVZF2v0ZevX8NVvB/Teg4j1vMLpiR
	 tee6cpHXvL1Eu1XEtiruTxhgKmDqWYMozF+viVZj1oiwkNIKRBHCRouck9ppjFJqrTKo1
	 MOKYvtncE98VtyDIJYFkJwokGvQ4ZqDmLTh/7PHTKdvSCFln4OyzJVtjGTEZVGaxpTU3o
	 OUBW+jSfm8kvY/gDpshmWzSQF2KzFcN45mfKCSYnFkpTW4vt8HY5gfdyNsdDtrEOqQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QCPRilu9;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0918A606A322
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 02:07:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0918A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QCPRilu9
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f0464dd6b6so1477365ad.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 18:07:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797300441; x=1797905241; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l9nKTd5ZLQiI7pbVWdl1bzbbDHgELRwhhrYCvKTy2S4=;
        b=QCPRilu9zMML2yX6XjuDJHj9Ntb5fqqnsFkJFwvWmhqUm+5mWRuWslVf8DfSw+yEcf
         9vBawQiac8I5AvaI89K/+HM+qD37xqRfeKLOKHv94L5JhV8ePH4owQWb73hpkDwuv0z6
         6Z/WGPXq95Sgw8c9fItVGT72sVp0agnal8S0sIQIQ8raP1+95mopM5yjT2dTBH14JvFL
         mwc80DxbT2sbeAB/B5MNSopcD8vz1CnJCrIhUXyFKIlN5iEQA0wYbqGBebZrZXjMzsV0
         tHkvxCOdEX9jXCV3+1Jryv86URD/ysh4OO/rnAFSv9ZvLHL7jO3WRVTmPYkKtd4yd7yD
         25gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797300441; x=1797905241;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l9nKTd5ZLQiI7pbVWdl1bzbbDHgELRwhhrYCvKTy2S4=;
        b=XAMH2LNZdUMrNKVms9lw02Mtotj6ZV+6FTLyZdJs4t9/q6p5vvdFxUiTwDFKk4pcu1
         DhjqwnfnAXbaCFoK/t9ItNYu4xy7Wg/ys7DzRl2Cg2q03B9PoLJa7aMeWHhewi4AU261
         Ghc4Qsn+9mrTCgxGtmNIWeYjJxDTXZLiqjzdP+5QCNGd68TA2clCite5DvSOw3hZxC+z
         Biw0hq8LN8S/s7Lr5902wr/SXWGizJKHGhhB+f0eodUlF3LzFembcupDDhL7a3zKXqQz
         5HEMNk3wUWbZpLyMNxuvGPYOl9ABkyoqotbFs2PtxZQkR1KE0Zhxg4rCZl3GzyaAa3CB
         h5Sg==
X-Forwarded-Encrypted: i=1; AL+hErGpNFkMEJkzzlJMOlK4vDRh5eqofJB7c6LzJb6kkOSF3k09Jd5ynqf6tU1N4/T8z00ZIgOPSl47CHCZlIpb@vger.kernel.org
X-Gm-Message-State: AB4q+uFn9cEFFgHiIY2iNm/amHh51qhZr3rHFoEJTvUTNH6HDThVqN21
	lOXUuN8ZTsqJ8jph3Fj4WvriWh93K5KTJkglA1Q1611FTwTAfwUuKq+y
X-Gm-Gg: AZFdTZedKmmmMWiqB0qMe7ft1eXmnB8JbKTMv6dh5c/wwFQ7xi1/7QXsFOroZ0Xeudp
	bkoqGMVfK9q9l0S4Z9Nn336d+iiZm59BYUTwUfExFUI++evTK60GRXVW9+92vSV117iPiShyl3X
	Ef00V1RKzrgkqONZ5dS24gOozlye2AMPsGpeDJ8WThfx6YcbhOXCK4mJ3Pikobn/i1WFSEu80oh
	56KhzYT/pWApQDrKz0T864Z52J7cruQbsIfmXMuTd68cynWINNeyQlgPzPz6bmR3BQ8gRDUauxw
	f/U/4xulNzKCbTKJsAToLVAu9XpZJXHs1znxpXocYxx+ASUudG1L8VKzvQY7ObnmRa+j4I1yvXJ
	SZkSykB1OP/O/QAvMlZrHGDU6yzZOYFhaTEJJ/n+IjDH98VXfh6Jq1pfnPXnPPdNKsPJBxAxNsw
	r+gNB/sjjjAbIrS+uo0A2yroUGGaqzCh1qlKF3YgC2QkbZYwwZvlVXGrhcAj6rYDFojT0XtvOto
	BDhj0QepRoMOa7PIrIWOJtByZLdaXWzC/vjVtmE4GcpWOKWSpGjJCq+Qu8m9iGiJsdrXO5c883/
	ZV/OjeFxzs8f0LEw2gegTIfakNcJ+xbDZMUe7fTukSR6TBBqOo54Zkmec2G3jaydkHoCZWJ6SOC
	Jm3fUg0DV0TUYp7c7V5XZsMA=
X-Received: by 2002:a17:902:d2ca:b0:2f1:950d:f7d1 with SMTP id d9443c01a7336-2f4a8e483cemr65909255ad.0.1797300441316;
        Mon, 14 Dec 2026 18:07:21 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc41f3sm2169965ad.59.2026.12.14.18.07.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 18:07:20 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Dan Carpenter <dan@pereq.eu>, Dan Carpenter <error27@gmail.com>, linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] regulator: qcom-labibb: unwind failed OCP IRQ setup
Date: Tue, 15 Dec 2026 10:07:18 +0800
Message-ID: <179730043802.1585171.5132603990452092294@gmail.com>
In-Reply-To: <64f2d219-3050-4b3f-859b-72f59231503d@oss.qualcomm.com>
References: <20261201070615.3115855-1-shunsheng1218@gmail.com> <64f2d219-3050-4b3f-859b-72f59231503d@oss.qualcomm.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 14, 2026 at 12:19:37PM +0100, Konrad Dybcio wrote:
> > +	/* IRQ polarities - LAB: trigger-low, IBB: trigger-high */
> > +	switch (vreg->type) {
> > +	case QCOM_LAB_TYPE:
> > +		irq_flags |= IRQF_TRIGGER_LOW;
> > +		break;
> > +	case QCOM_IBB_TYPE:
> > +		irq_flags |= IRQF_TRIGGER_HIGH;
> > +		break;
> > +	default:
>
> I guess we can drop this entire hunk (as a preciding patch) to trust
> the trigger type provided by the fw

Will split that out as patch 1/2.  Before I send v2, could you clarify
two details I noticed in the driver and DTS?

1. qcom_labibb_set_ocp() also manually writes REG_LABIBB_INT_SET_TYPE
   and REG_LABIBB_INT_POLARITY_{HIGH,LOW} (0x11..0x13), which are the
   same QPNPINT registers that spmi-pmic-arb's qpnpint_irq_set_type()
   programs from DT once IRQF_TRIGGER_* is dropped.  Should patch 1/2
   keep or drop that manual polarity setup in qcom_labibb_set_ocp()?

2. pmi8998.dtsi defines ibb "ocp" as IRQ_TYPE_LEVEL_HIGH, whereas
   pmi8950.dtsi (and qcom-labibb-regulator.yaml) uses IRQ_TYPE_LEVEL_LOW.
   Does LEVEL_LOW on pmi8950 IBB match the hardware design?

For v2 I'll also review the changes directly and trim the comments and
commit message.

Thanks,
Yaohan
