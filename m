Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796210942;
	b=GatzzWAmkOBIfos2JYpcxOMF3p+iYnKYxwQtdE2XN2RsfT9YV/Zdoe2e5ZW1ZbUrrdg/
	 EZ5ZOR599I9H10YOcJQkgugKH4KF6WKNbDi8hsH/9JpfkgV9tOjGl+47tZEPL0rWozHcd
	 p6H+8uYFV+T9ATMXahthVOuOgY0zGnbAQnnKLDIGVdUlZjinXoaJBicvyl0mLnBb4hOGy
	 aeX4kqgbC5qqMlyLJ5MeVJDXpGAkDua4SJYpkkQuDFKPRRGZa6zZTDf3X17ySGfIErpHe
	 caTn3OOGR0/R55cr3px8qHEw/tKxsMq+hqtWgGZj1OdJL2B9/ai3M+bMRffh32JEmlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=K7SaUXgVBnrgRma9gdZnyf8hzpI3vr5R3YB13l4SDuU=;
	b=IbmjGGv+VE2dL0uXlczYcWiwf0Sl/+1MbnyPWcsrvfVx8ld8UojuZukYHuY4tz8nav6o
	 OzkSYLDo91LCvmd6tQKm2vKVccPqYwwmEWt+hToJIKHxwqhYV9c3M9fVi+ocNJoamNhDO
	 zOgdfHp1V6agtOvjpHPGcJP02O4oRwob7FbfPyQ+ASNw5KibUAWdvVFY+yuPtxen0QGAZ
	 tD7/486l9YleTneu7TFfivQLF/ZSZrDb8zI1IFnBo7SejMkONdaxRlAC/2WmHHmDxJRwK
	 JcC28+viZ7QEoTMXxglbjBO8v4TemwiX+cilchy/pZ785jniEWXS126aJ+Kj3uv/mKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RAph8sC5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28613606A329
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 11:29:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28613606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RAph8sC5
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67da69e7c31so14619262d50.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 03:29:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796210941; cv=none;
        d=google.com; s=arc-20260327;
        b=ot1SGIk1eOZaKeyq0sY1YZmlbAqYu4SpdgyyjpjRvM0XQKXIcufLYFVGp3r/GfwmnI
         IzNMr/irr9t9hyEZ6C9M8SCYodJdwg7TgdW5xr75AQP3q2wkwj6eYiCVYxkqyZ8hu91w
         ZzJUOM0Yc7EG+e2mtPvBB4vM+hLyarQhGj0aE/s8QfFIF1ZAitvrKdC0Y6OFVBrmRhjq
         oTnnA+DvnXtjyIMTXXgXa95NlXFS37spSrCo0c+nx6khzrcuNtZAW/Pme5nD/RGm0QzJ
         mXwbub2fhbqDGIuY807tb2u3H+ZhLqOhMQTtkdY8ecrAC+GV2VKfmPi8Ydf0A9ysCom0
         T2ow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=K7SaUXgVBnrgRma9gdZnyf8hzpI3vr5R3YB13l4SDuU=;
        fh=oRRypKthiiCRgMgJBUIHpgrU3XlqULDGIudBeHJCA4w=;
        b=srorWGpGjxAmbBqTc/MO5Cr0EcpczkS0dlng3M9OredLI+cZJUW9niw7WcRwYTs7Bm
         QnOXVeryNNh2kS50pRVf9g6yIIKp4mozMLQqbxn2ZJd8K3qvahAGK9fbuy4kw+2LrSMp
         NjrnAMflPhRVRZ7gpchJd6jAlBS8SBtJn40Bo5PKlq1svmhmxm9fuTZDaQe/9TQ/bScz
         X62aawX/g0cNeuxeMGrssljmy5a9a9jZSxUYf77SgxQPIxvcfooo7id3CxOjxojre6Gm
         l2BjCXmtojk1AAJOiDyPQP13VecqLrHysGauv1Y4nzQCSSrOjpbpkgMoh/LxFll1IhDV
         yPxg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796210941; x=1796815741; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K7SaUXgVBnrgRma9gdZnyf8hzpI3vr5R3YB13l4SDuU=;
        b=RAph8sC5tJdwEalm24eon0y92DL8fVLmE8jN9bDUQ7OkxU6xtJxjhDTT0d6rY7sLYR
         lpR4FWytBcaXcDOIvxe+dcTwBvj7r4Ap8+FAnjW8MGDmYcXYdg6+iEJ+NOD1CrSM4fdB
         rCqHdt5LZl3+jg2095G9WS3ecsbbdVxcNfcuU3jHsYxqopDi1utE6buPBE1GiBiyvPXS
         t0TlSrusi67Rcuka1bIbYxo6m3O1FmnotUstq4t2jVUgiy85fErtOpfLfWRPoeaP9LE/
         pDESagWcSYU/tKR8hrmUpVfv/RQSt5V2BKsBZGBQM0u0c07rgfeJSPqItIDO5KOKMaNn
         BRmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796210941; x=1796815741;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=K7SaUXgVBnrgRma9gdZnyf8hzpI3vr5R3YB13l4SDuU=;
        b=VC1QwOJbKM0/2TJFlrUMZ2d6DVAHo9Mek889ZN8XqdIR/IDVTxr4fdtC7nQx2T3Sg9
         6dnS6Ek3FlLl4HIPi7noXDBZ2tIZ8USW5R9YAGJATW9QMVlN2qoELbg7Kf1xVy9FB51T
         KFLoI4MXar3/tJA4lWVuhP6Qnj7YoV9e5jm8FB4U12uPZKKKU+cF9YYgjpW98cVNeU3u
         OBjNoSmgtoYYzbfS+M8otT+L2igAqBy7lrBGT54yOIIO5ZBH7+fmaNQUqehr/fCa2pLP
         tPX5BzhYBuO0maVcCeukaPJPGxNA7qT/Q3zSPGIfvtPqKeSyaXUS7zAOxon7WHSEZYvX
         gmxQ==
X-Forwarded-Encrypted: i=1; AL+hErFdKQcFPsASyDJpnxmfOsMv57zOjpC4xPrDFlO8xmDxQWoDMzHLOoaZo/MyZsaWmqnbkcoJLSYYRiT7w98/@vger.kernel.org
X-Gm-Message-State: APuU4Z86N7tlMmUqoRV3/9i65VlzGShLQAFjYyDFqZeqhL2z/PLFavTS
	vIvGPKgmlafsejFXPdPaCZeV2yzJmWWEzwzZIzuk9+FyKldlFydg5wd/hLvG8ujtRcqyMQop+OI
	QekhmHnWW3xF5CxR1Mgl5xyRD6WhU3Iw=
X-Gm-Gg: AZFdTZfNXyERzWK8eNvzmW3RlQU00QQyZVKehqZKlPun//+6p/ypBQi5hg/74AR4Rru
	vMGcLA7gAQtptNf0PRYUo8rYvE+ZGGFj3bXFBdZtvMWVl1f0o/js5norxU4pcOsSHm5AdgSRku7
	27yInmS5XdhE7WiPkiBwZWW1z6Fynxl35V9yNrHFt+7fl1Uel8EcgDl5HcrFNGqlAFyhJElEppC
	uePeVhUcbWXJ5/qnOeXgizlFuLJTap58hl1+MKR8p/uf0XEbWvcrK/5m/CaVCqFK7PjpvQNd0TC
	PcnwdMWPhK4AxptM5Wrv5hPQ2BLxYZUPh1UdgmfvxvN23O4ygSPrrSN1R5qlmD6RoaN0omHPTBB
	G/7qgpu6DQu+Iyfr2ldQxm2p93hHMk4AhEt8CwX3woMS6J03NWccsrJ6s1Q79e9pHsK0dVgJ4xW
	ughacn634HCZ/Q8EYO/uObmYiXvdna5yCVd+36TWshSD5LZOYY0twQ
X-Received: by 2002:a05:690e:1187:b0:67d:b7ed:26cb with SMTP id
 956f58d0204a3-67df44c5c8amr20042737d50.84.1796210941008; Wed, 02 Dec 2026
 03:29:01 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201213534.343361-1-robimarko@gmail.com> <20261201213534.343361-4-robimarko@gmail.com>
 <b20bc8cf-3e9a-4de8-95c4-28e2d78a36a0@kernel.org>
In-Reply-To: <b20bc8cf-3e9a-4de8-95c4-28e2d78a36a0@kernel.org>
From: Robert Marko <robimarko@gmail.com>
Date: Wed, 2 Dec 2026 12:28:49 +0100
X-Gm-Features: Aa3M54oDz4TCF9JQLW0aoC4trF4aMS0ugg-ZzINV5lG-9SvVYdPmoVRHrTnBFbs
Message-ID: <CAOX2RU5jVu1zge0UtE_pmVoTY=HTSXoWDZC5HeoA02OxcR4iPg@mail.gmail.com>
Subject: Re: [PATCH 3/7] pmdomain: qcom: cpr4: add IPQ8074 APSS support
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org, 
	ilia.lin@kernel.org, rafael@kernel.org, viresh.kumar@linaro.org, 
	ulfh@kernel.org, lgirdwood@gmail.com, broonie@kernel.org, 
	angelogioacchino.delregno@somainline.org, devicetree@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 2 Dec 2026 at 12:19, Krzysztof Kozlowski <krzk@kernel.org> wrote:
>
> On 01/12/2026 22:34, Robert Marko wrote:
> > Add IPQ8074 APSS fuse corner data, ring oscillator scaling factors,
> > and voltage limits to the CPRv4 driver. Select AC or HK CPU OPPs from
> > the SoC ID and provide the IPQ8074 array power mux operations needed
> > when the supply crosses its voltage threshold.
> >
> > Signed-off-by: Robert Marko <robimarko@gmail.com>
> > ---
> >  drivers/pmdomain/qcom/Kconfig |   5 +-
> >  drivers/pmdomain/qcom/cpr4.c  | 120 ++++++++++++++++++++++++++++++++++
> >  2 files changed, 123 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/pmdomain/qcom/Kconfig b/drivers/pmdomain/qcom/Kconfig
> > index 7a38fca694e6..37cb042add1d 100644
> > --- a/drivers/pmdomain/qcom/Kconfig
> > +++ b/drivers/pmdomain/qcom/Kconfig
> > @@ -25,12 +25,13 @@ config QCOM_CPR4
> >       depends on PM
> >       depends on NVMEM
> >       depends on REGULATOR
> > +     depends on QCOM_SMEM
> >       select REGMAP
> >       select PM_OPP
> >       select PM_GENERIC_DOMAINS
> >       help
> > -       Say Y here to enable CPRv4 voltage control on supported
> > -       Qualcomm SoCs. The controller uses ring oscillator measurements to
>
> I do not understand this change. You just added these lines.
>
> ...
>
> >  static const struct of_device_id cpr4_match_table[] = {
> > +     { .compatible = "qcom,ipq8074-cpr4", .data = &ipq8074_cpr_desc },
> >       { }
>
> Neither this. So previous patch had empty table? What is the point of an
> empty table? How previous commit could be a functional solution?

Yes, the CPRv4 driver commit itself is not functional.
Initially, the CPRv4 commit and IPQ8074 were one commit, but I wanted
to preserve AngeloGioacchino-s authorship
so I split them.

Though now I see how its confusing, I am open to any ideas on how to
handle this.

Regards,
Robert
>
>
> Best regards,
> Krzysztof
