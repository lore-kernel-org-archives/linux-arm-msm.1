Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453542;
	b=dVf9Q6WyVyg2mGXfqwOIpIeybDvBFcjnkE1wW3xegVhztN5t4tsCW3NusyBEBpRS/2ju
	 1W8ZGZ24FDytywTdcAI5egQr1COpxP4gB7wa95esgv1fCJlLiJGXwtp6u46jPW+pgwbwI
	 mDZ6sgVNkZUqn4q4DqWL0Mu8TjBLnwCqaucC2c2Fre+JLeJ7prcZms7XE/mNH3PGB9qqA
	 v1iE840X5xu1iF8P8Z2PS4Y154bQshdljb8/nU56V+ECISW4ASUA4zWmAf1hswNQUCkXR
	 uhXc/e0TwBJ6zxiNSc2vrsGbHwsev7YrZ0BznVkQW5J0DkOQW5f/U1QQFBQmdaglTGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=V8qriyb974IImTi/7ZppaWSXsJyXaLf5ljQVra4KOGI=;
	b=VOWZYLKz+AJzAwRKpeWkhJ73yvptBfL7TdZVXP4qEwtKZXjepselqkV4KnsbBJ/fLveI
	 Lmk4CC9YyA33PT5I1VuhXRwlSRykz8ZN7hS9qCppcjcXdzE2PkeV5pWQR+8rQULq6WBpm
	 qwipk38KemuVm6XkDQFfH0ShLjnqWqubv/liSFTOeJXBpVaBUTG6iwJ1kJKjGz6ZsmdhP
	 Mzyt3xFQmwHFIyhUMloFS8T0okI7E7EcPN7arbPEPS8e5szZM/zB9S6cYoERMual5Lktk
	 tTmTjcFjgnXvUWnCm2KynUHBaLnAdV68UuIeEwPWx+TLZLyTNopry9XFLWd7JtCJIrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=p4Gbhd5Y;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DD47606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 10:25:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DD47606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=p4Gbhd5Y
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so37839825e9.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 02:25:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798453539; x=1799058339; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=V8qriyb974IImTi/7ZppaWSXsJyXaLf5ljQVra4KOGI=;
        b=p4Gbhd5Yg9Fzj+vmMLNrlXjFWglBdRo71Qop0RJ38BttWXKmQHtsGeFekQGBj/DlCn
         qhL+Ja+H5xYzwDNYtrthoBSOxMlllGFF6J4Xmkd22YrVZ78MYW4uy3hz/M88qgPi79Jv
         rwtEUHpOpTXIvFWtfPSD6+NcgPZI3cpg9DKpixZxzvUfYld9/ap8smSDRqzy5IIlgHPQ
         PlwKV4oP0DBlgXjN5mb5ztqxPvMuETAx2wJqu7/EZOxMGvSDYKwhtkLFxTnRPt4Pss+x
         vXZ3UZFhRrhoM0pqYv4zBW7OZnwR74P/+dl3yVeQALpYx8Dz7I5l1NgvPoLo2FeTxrPn
         fWzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453539; x=1799058339;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=V8qriyb974IImTi/7ZppaWSXsJyXaLf5ljQVra4KOGI=;
        b=g1xbqXW9+aoLuk+DoVIdEtqs2XtFPs3g+gSwKMWsqg+meSzs4sb8ZFCtLJ8mrkytMs
         Oj+vzwgJaBMk2Ucq5746aL0gx+9Cm0cMKWc3GCACb05KZ/FeNrLTvHMkyJ+ksC1/i3v5
         KildfUcsGTqI94LygM2cWbs2C0g/TtayBsXCfKBbZHwvS/Wx3vob8JwYcCpgMFf9hP2q
         NxYig6NIg+/lsGf46cPXdZ3KQMI+BHb03S9IWQhaWp6zjBHwDxyXHZiuCEC/msfy+zkq
         ESDLXKZqPboWDqBYtm/qzkZnH0bQ+w3f5a7qyEVNQ01Hxw0SsuKrMB4gpRskaPKQGIQj
         Az2w==
X-Forwarded-Encrypted: i=1; AL+hErFfYSAVOX6Vj8nvx7Dfg96GjrQNx+2YeOF7TDgymLAAMr8VIXJdP2V+BAm33EZSGb8hjbO2K3GpNrld2wpM@vger.kernel.org
X-Gm-Message-State: AB4q+uETUllJyk4DBxGhJDQIn/vxxxLA7dMsLjil9HHT/y3SHNRHcyLV
	WF48rrZy/RzNFasQ5d1yrJNznKGWNVr1Qm/2ZZ0f8qv+4xRHclxlYkX1s2aD8wBgKlhR7VnygpZ
	5FFiuqqg=
X-Gm-Gg: AZFdTZcWxwMBs9VgSBuHUNHI7AsgoaVCypXiEUZ9lGTu4vLRzZ7Ix2UuA49mlysURch
	qDtNzZEmhP4mPxG/ZdIGjKnd3s+u1m4iEtns/Nc1Cd14TI5xWuOTe1sJwJvHiInZoyVXYM/rcho
	XIC6cw8bqsZPvVAtUDYFMVuKT3tDNDd1S2BK/KgAFmrvol3qsL49lHRSdhCUSW6MheO0kT9iMoM
	NIqhWjwoU42iQWUvYNXX79Ntc8D4ifqhx8NgQJT8Gc5UcOuSkkjDAMhHHNqcAz9tNkNoNOFd1At
	6J4q4WJYYrGdS5rFxInviZyrkA32YwNMOt4Eohhol5r7w0CD7Pyt/w8e1NOqr83U/r9uLN3gZg4
	vqfFrtDH4KBOHw4KlkodUJGrrbuhvLe2EJtTu0U99S+8hsXgNC/DTFKDSYqA68/Db2X5TjLlogb
	Ok8kOC5IxAb+tDha378/CCowfoXwoig0988yQ5kmDZ5b4GPlAaT/RGZkKFgfT/YHCkd5Is47l7E
	jtI9U1Mnza4zr2/aYPks+/6Wf9btm71YqCeMuyCjHPs405pUSOzbN0JWwAuLqR06rlFz2kP83Yt
	U5sDai8XBycezKmXOPmYwnI8RfvBc4+GFClol/ZvOZgUacrLJVntItAtEuA=
X-Received: by 2002:a05:600c:1d97:b0:4bd:ae52:3308 with SMTP id 5b1f17b1804b1-4bdcf8d69edmr298846265e9.20.1798453539591;
        Mon, 28 Dec 2026 02:25:39 -0800 (PST)
Received: from linaro.org ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm747763445e9.13.2026.12.28.02.25.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:25:39 -0800 (PST)
Date: Mon, 28 Dec 2026 11:25:29 +0100
From: Stephan Gerhold <stephan.gerhold@linaro.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] ASoC: qcom: qdsp6: q6afe: Pass TDM data-out, invert-sync
 and data-delay to DSP
Message-ID: <azI5GdhbLDFlruaU@linaro.org>
References: <20261222-qdsp6-tdm-data-delay-v1-1-afa0e6c9617b@linaro.org>
 <sashiko-outbox-284176@kernel.org>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-284176@kernel.org>

On Tue, Dec 22, 2026 at 11:04:49AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] ASoC: qcom: struct q6afe_dai_data growth causes order-4
>   allocation in probe
> --
> 
> commit 6fb332d8645a9903d70725f1addb49aad44c6314
> Author: Stephan Gerhold <stephan.gerhold@linaro.org>
> 
> ASoC: qcom: qdsp6: q6afe: Pass TDM data-out, invert-sync and data-delay to DSP
> 
> This commit adds data_out_enable, invert_sync, and data_delay fields to
> struct q6afe_tdm_cfg and propagates the parsed DT values from
> q6tdm_hw_params() through q6afe_tdm_port_prepare() to the DSP.
> 
> > diff --git a/sound/soc/qcom/qdsp6/q6afe.h b/sound/soc/qcom/qdsp6/q6afe.h
> > index 1ac70eb628574..079fe28d10f34 100644
> > --- a/sound/soc/qcom/qdsp6/q6afe.h
> > +++ b/sound/soc/qcom/qdsp6/q6afe.h
> > @@ -190,6 +190,9 @@ struct q6afe_tdm_cfg {
> >  	u16	sync_mode;
> >  	u16	sync_src;
> >  	u16	nslots_per_frame;
> > +	u16	data_out_enable;
> > +	u16	invert_sync;
> > +	u16	data_delay;
> >  	u16	slot_width;
> >  	u16	slot_mask;
> >  	u32	data_align_type;
> 
> [Severity: Medium]
> Does growing struct q6afe_tdm_cfg push q6afe_dai_dev_probe() into an order-4
> allocation?
> 
> Adding these three u16 fields adds 4 net bytes to struct q6afe_tdm_cfg.
> Because struct q6afe_port_config embeds all six port config structs by value
> and struct q6afe_dai_data holds port_config[AFE_PORT_MAX] (205 entries),
> struct q6afe_dai_data grows from 32192 to 33008 bytes on 64-bit kernels.
> 
> q6afe_dai_dev_probe() allocates dai_data via devm_kzalloc_obj(), so on
> 64-bit 4 KiB-page kernels this crosses 32 KiB into an order-4 (64 KiB)
> allocation, exceeding PAGE_ALLOC_COSTLY_ORDER.  That wastes ~32 KiB per
> probe and increases -ENOMEM risk under fragmentation during ADSP restart.
> 
> Converting struct q6afe_port_config to a union (matching union
> afe_port_config in q6afe.c) would avoid the order-4 allocation.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261222-qdsp6-tdm-data-delay-v1-1-afa0e6c9617b@linaro.org?part=1

For reference: This is valid AFAICT, but really unrelated to the fix
I submitted. I sent a separate patch changing the struct to union:

https://lore.kernel.org/r/20261228-b4-q6afe-port-config-union-v1-1-08e126e4103b@linaro.org/

Thanks,
Stephan
