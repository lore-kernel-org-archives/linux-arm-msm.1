Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796031048;
	b=JuiCGEbFkkaIQSlmnBmBHH6rE9ec7puAcvXVrTZGOu96Q4T1NPuAEiSHxdX1S0mewlP6
	 jzu5lhaJfYHhanhnKyRxRNt5wFyXGWtzIKly5SZyZLweJQCNvanL08+LJ0Z1JObXAUVYt
	 ZK3RyAK3TDbocy6B6oa+ziUhVYeHxhUvHke0TZKdnzVs2w0mi7uqslhBtXND/QzxHAGrZ
	 /Yhk1yFprO5B+J6lblNFjKIpvzUCX1y1gtipGrd7wD0hQilT94oWw0k4THcBvs7G/1v/L
	 iPPjVyoXmSo6ALPlsQSHZjyqdys84tZpk7sIcQ6oKi7xnffN+UrtE7WPuHN1s0BmN7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=b5T66xin2SPlNRzdawOVavD+Xihyu+Oz4ZOdeHY/DM4=;
	b=eU18ESCE/fT+k8umNDsY/Tc5spuri4Eg9+tN1i8cFUszDSHg15/M453zmwJ10hTlFquD
	 dQ0sBlANrfvSxnVjfZWBueiAUNfh3G+MIxgTUglbh4ST2TPCnIIB+u6aYl5coDufMYpZo
	 GPFhhM3yInpK46oevWPvG3AqMmG2A05hDsDEsjhklfYLflWDUBGBau4/n6d+eLH5A/UR/
	 CPpk5zCJfitE528uxA0rzDQEKYFYy17YdENK+cAGcyugEJyHHLq40kCYbhuP8TAM6n1t8
	 Ow46nCP2wYuWrPzw7P+HowveP2jWnt8r7rGBEIy4KldMlci6SulOASY21oOBNk3IrXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X1OHdeMu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03EF8606A68D
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:30:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03EF8606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X1OHdeMu
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-4a451915d8aso7253206b6e.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 01:30:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796031047; cv=none;
        d=google.com; s=arc-20260327;
        b=nltK1QhE+RZ7/fNA5Xy21bAUl994rplht1N8LNkOBQTnQr7She1uCZWNbyRRCPnjrK
         8uhUMinlAEz3fifCBVwv9VxGQ2KFUX7CeL7oNzFz8IgrVc3X3fT/0hQ8RIFoXiOlT9VA
         8sOY0C2rE90zRDk6t8Jx+W+N7JUUsP7cRzgflOgw0VwfdysjTbsToz02bHvSkslfYWYX
         qHmj4UPQ5rTCoSBEUDwr5Hcam4daajjGyUzKVjGz5UL2DnKK/m41FWPYgbV6FJB3ZLNJ
         I9Rn4N7GG4F32omFZU1ileLxOmxVmtuWiuaJbBQTBtoPTOk8mcbvEFtWoZdvAD2VOtRf
         boOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=b5T66xin2SPlNRzdawOVavD+Xihyu+Oz4ZOdeHY/DM4=;
        fh=KX6zpr0OJ60CoI6FQqoaFp2/mtwguRPcmsKExZ0sqYw=;
        b=Axg+lrVcbSNwzdq1kE7tvCnZMrnyx3SuvtNpnsjdNhW1tEcyjtNKPl8wYx7/LjGdub
         2447QdlT38qyC2jrG3nR/HgoPPcpWrbOLgizJI5JjQsA4ouCucshsD/8qq2fAInEF2KM
         Id6rx9LAB2wmRTvDsaHVT+rN9ReTwMFeS9Dhjm+Rk7coy+YyNnlVn9jWvjhIRVUZrjpq
         F20a7qFgZGGsUzkSku5doVW1203n4Q/luLK2C5uQKDOC/iJ9sRt23yn+pexAA5XdpTa5
         H+oe0qVboqX02n+L85Fsd+cw+y8/5JVoYLm/jfdalrzH/MK5Osmam6wnWeCrDoXljTVu
         feDg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796031047; x=1796635847; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=b5T66xin2SPlNRzdawOVavD+Xihyu+Oz4ZOdeHY/DM4=;
        b=X1OHdeMu8yFDMJQ4nYQuqT5sT0QuIdzYPGUndF9bY/KKtZ3jygD76HOBxQIeOC+9kT
         5oA1xMNjRbPzE/nKL0sLsjmntDgF5fxBpCysK4BT1J3CxFof0L1L6xRvRkfeEqcG8yK2
         xUHYDA4raIvt4KPULonqEu8tlGSeNQ5HPGKtclpkAEy52qsqwjONue827Xvuw+/XFr0t
         k4YOZOCuqUHGajwgiRss6Unkjv2HNXubfvl20K5Nvi7oM9O9QBJ2Er4nHktq2OQMTHid
         heel31HPO/VlXTNFwB9QeIc4UhL2nC/5cAPvl8aGI5mt+QjXhT6NZCbhaqiWfccIjLE9
         tZkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796031047; x=1796635847;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=b5T66xin2SPlNRzdawOVavD+Xihyu+Oz4ZOdeHY/DM4=;
        b=c1gkfZ6IUJBjJ7nigmoJUnMxcLWTt9JgDufvPiQ7R4oaIMVrN8Xlf744ozIG49ewjj
         OQz8QI6FvKpu2Xpoyy+0gMWKdnVKS9spH9PHGVBxv7nSOtgsjdG/gnV5DJwhzJoA+RuC
         edAuA/kUBPPcumRGPtVO+M2SD/Yf4goP8BxlZxJ0NZZVdl1RwtWljf2vojhHMGPnVBDF
         RThyjYcJCsM+Rjs1C+fQ4nfS8mydxPihHIbk3CjN/vqwKHKPfxd+6WoB8thSghfwAiwB
         eD58mnAeh7FtkFB31Tu1DYY3MPlToJmQSm+l7px+CMm3rY7MA8FLszRsPm5c+EV/i1H3
         9TCg==
X-Forwarded-Encrypted: i=1; AL+hErGl0xCpt/lLw9LK0m2OJ30SzPEkJDL2WK9tytvW5C6RNIN5FG3kXEHHUm+0gO5n5rAFnQeRmXT0DdSw/uA2@vger.kernel.org
X-Gm-Message-State: APuU4Z+srnJb1PeD9ddKFsVrxNcCr8myTtaeP6darbnfYRJX2dCaDipU
	tnEeGAbxrYuBKwr2sI28914ossMN87CPTzW4Qra6pY2g7Jic8ldekzExVrAW/iVVfLVn9oZctqY
	pZKxfoWIyZxBcDKSXtbyPFeQnqOfgaAE=
X-Gm-Gg: AZFdTZd1vgvnRkwRR8TgLbXXPiWnAqqtofOk4LczHPrDqJ7YBM7tB9jYkuH58Cz+HmH
	brvqRmPcBRci/6aBtaACNmAXyxYc8Uk6R/w74mTjtMN527CUDWhZaq4Ug618f7t+K4TMaj7ccG7
	+G2ZA4kKsVHHeq7xvEyF0RyHRZJDqjFHbFyjsXGFXNoyrl47lOv/csULFhmRqHSgojbgxwJQgaF
	+CapjRW4b1wzsPPl4jiVVPm2qdSql+lzVZl6LyBFcPwswRio+jLgtRPkQzfAD6VHtBpXP3aqrat
	JV/j80JoILOvZhjxvaqPx/iQyV80//U/lVRD5uFijhCjYAN81tOUyZdeZeqm8ISTGgbtVqErbSs
	bn3WJkhf1wdvmShQrLaUG2W44IvtPTO5OTuJNQoHlNT2MxGlIT35S4fBCN1CQdLXspn4=
X-Received: by 2002:a05:6808:1483:b0:4d6:92d4:c804 with SMTP id
 5614622812f47-57a0a917df4mr35452542b6e.60.1796031046690; Mon, 30 Nov 2026
 01:30:46 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 30 Nov 2026 01:30:46 -0800
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <7807a6d3-1bdf-4a5d-9f55-3a8c2f107aca@oss.qualcomm.com>
References: <CA+m4KrAaEbbZywwCq38BqvTuh9dn2+23br6N3FYxB-mix_+R6g@mail.gmail.com>
 <7807a6d3-1bdf-4a5d-9f55-3a8c2f107aca@oss.qualcomm.com>
From: YoungJoon Lee <getfeus@gmail.com>
Date: Mon, 30 Nov 2026 01:30:46 -0800
X-Gm-Features: Aa3M54o1phE35-ReHQRgHfo83Bb6v0MxetAZkrIEHAb9JxKW9klvLP0i7cr7Vi4
Message-ID: <CA+m4KrDHi8xZVhnRY2m5A1_B2RtCGch8hzrir3GUcMaOED-3Bg@mail.gmail.com>
Subject: Re: [PATCH] soc: qcom: rpmh: Return the first error from flush_batch()
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Maulik Shah <maulik.shah@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Konrad,

Thank you for pointing out that later batches can contain independent
requests. The proposed immediate return would prevent those writes, so
I agree that it changes more than the error handling.

I looked at retaining the first error while preserving the current
behavior of stopping the failed batch and trying subsequent batches.
However, returning that error would make rpmh_flush() skip the
individual cached requests and leave the cache dirty. Its power-domain
and CPU PM callers can then reject the low-power transition.

Is an incomplete sleep or wake batch expected to allow the transition
to proceed on some platforms? In particular, when an earlier batch fails
to find TCS space but a later independent batch succeeds, is the later
success intended to make the overall flush succeed, or should the
failure be retained and the transition rejected?

Knowing that contract would help determine whether to revise the patch
or leave the current behavior alone.

Thanks,
Youngjoon


On Mon, 30 Nov 2026 09:54:45 +0100, Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
> On 11/27/26 10:31 AM, getfeus@gmail.com wrote:
> > When a TCS write fails, flush_batch() breaks out of the inner loop
> > and continues with the next cached batch. A later successful write can
> > overwrite the error and make rpmh_flush() proceed even though some
> > sleep or wake commands were skipped.
> >
> > Return the error immediately so rpmh_flush() stops and leaves the
> > cache dirty for a retry.
> >
> > A mocked TCS writer returning -ENOMEM for the first batch and success
> > for the second reproduced a zero return from flush_batch(). With this
> > change, flush_batch() returns -ENOMEM after a single write attempt.
> > The ARM64 kernel and modules also build successfully.
> >
> > Signed-off-by: Lee Youngjoon <getfeus@gmail.com>
> > ---
> > --- a/drivers/soc/qcom/rpmh.c
> > +++ b/drivers/soc/qcom/rpmh.c
> > @@ -334,11 +334,11 @@
> >  			ret = rpmh_rsc_write_ctrl_data(ctrlr_to_drv(ctrlr),
> >  						       &rpm_msg->msg);
> >  			if (ret)
> > -				break;
> > +				return ret;
> >  		}
> >  	}
> >
> > -	return ret;
> > +	return 0;
>
> I think this is intentional. We may have a number of disjoint
> writes to different endpoints in the same batch, and some may
> fail, while others may succeed (and not have any dependency on
> the prior).
>
> Konrad
