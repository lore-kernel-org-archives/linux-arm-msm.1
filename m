Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455368;
	b=vWzQW0JyIJ/POP0CZpjNnUuQIKsvzoIekyN42ig7LlGH4hgwwV+g5VNxIx9OUqEmFETU
	 GChc//LBJPZEkSpwGMm738QESszS9TvVxVK0Or65PUv/8WLl6CORwZuvVex1cnMEdBt0b
	 Ms1rco5bX+lxC4MeuKXsGRZCflZ0z1TqCnbJ069iEbptD5WcV2A9PnlqkBmHedGtwomQp
	 MGAImY749wT4MBqudbAwOIXrBXLNrgZ2k73soXPPBHKgZpxV7gasjIxMebraZPXuYwKrS
	 Ply3oLMWcMsvCVd9bYVNbcHH1uRo3HyjvSFBfSNZxYSlKoS2Gn9wkSE17ZIVtZZFAdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=X6sQqrS1zoPALFnRi6ZW9SUNHMJ6p3YSZAkjm5SWSkY=;
	b=VIy7BbrOHSzH8/C2blOEumNunxcj2me6SsSgLsLT+/2kZ6A/mbek0Pqr0lniKkWv/gNN
	 eM+BrvRvUYqItQA1hDgIcOSKoTpIEC73EbuhMT/VGnZyH4AT0w96Ff34uy2QpzAM75BC5
	 QYX0gNVW0IWKtgFJz9joXya6Jwr2xkhn0ZS49vwS3w2OSDZW3qDxRzC7cJjcoffeBbZXR
	 8n8f84+Ua7X3YzTUUCTV6BSkvvG23pi0JT6VNANTfZHTSgf8QkrSE/wIKbJwgUZ+AhMMW
	 P5lpnK7VBa+f+dElUT5BNVwvq0iCHuTvSbk+RNzQ7kVEHmSLaCl50VBIR40t/6JjMfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FHXhyWUE;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CD43606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 10:56:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CD43606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FHXhyWUE
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so36069315e9.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 02:56:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798455366; x=1799060166; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X6sQqrS1zoPALFnRi6ZW9SUNHMJ6p3YSZAkjm5SWSkY=;
        b=FHXhyWUE0VmRBx8zKXk4bbokv2MX/s8lqvp3pU+5zNbhPgHrEQmLSE5olLvSrNV5Dd
         Em5Zrj0YPp5K2uyIybMMhMKFwfCEGQWkJOD0CVnN9/v0Bo4c2i/CbaOBIDzTVywlbpkJ
         skfUth1kIheORqYjHZ1toKIAyzo6K3VFej77QDPEhCVpxItQVU2gwhmigc/hAiGoSUQl
         5LIjg9iLq4qhSHrJV3UdLUUsLeZGCBr4RKx4FlB6lH8e+aTMg+DTbW0dNASYmo6Hg6RH
         AYTeU1ARPvl2sdC9wKT19ZS56fVIaq1YtzjwLPqyLX+yMjiRfnlGCr3OiB7lGUTkABuh
         BE0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455366; x=1799060166;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=X6sQqrS1zoPALFnRi6ZW9SUNHMJ6p3YSZAkjm5SWSkY=;
        b=Z7pNdn1UEehKBokTnBFNzoNYjK30AWMLAjGT2Dnucff4jt3YXyiLymodnhrPfFiIdu
         B09gZH4JKRd3hOJwE3J+quyz7/XHVRFVuRSYDSQoBzWZEUOGKXucawr47r4bGqvkmZ6+
         7JskftECoVeaPS85gkKD8gpiMol+VuhuMsYEIHdLYEaJa6eKHCjh+t/C6sXRhk2xgXju
         kw1+3k3+Ds4/ZCG5w+7SMnAXo9AJZbLhfB8m7iXgmSzQWNs2HC/48UNDofYhhqcDevpW
         XDf2ZPYMXizrfzGWsP9TGPb1w+UWsqI5jRCSPPkL9aiXTJyA2kDJeEyQctpuscTYp+Vl
         lwFA==
X-Gm-Message-State: AB4q+uF9B2+abyFmlcxHOLpUSkKbC1uRV9LU25503MKaksuEVgVzYKUm
	Cv1Oa/dwVvZEHuCtZlVUrh6kG59wahqqi1LsNvTVUkpVCqj9NIb4BPXDHR3+jtl2zZY=
X-Gm-Gg: AZFdTZfiaU6NtO/a7/WlSPNuIAwcyeZt6DUX6qzTsKk87s8bc91i1QqavgvXZ8D/CXL
	9qzilMVB+REwLvYuPelOBm3R4BKYHW84mUivfWB/VJ/EEUPqKCN/+sdr519G/uK+8jjb9dPYQyj
	ttNcqbTyeDvISu6A351KQyK8YS9WUMzl3pyec7U2Tt8ljWl03hbj2JUjQPPRwy0CPEB6BuFg8G1
	kbNjSlmPPyZfJMl9wQqhJllvSePb8m+ClbLbiQ+ql+5tBWpstMS4JRYIX2HuwXRsI79UrJ0LNSQ
	U5Pg0GX1ePWBpaIFEwHF1daAisnDn6B9napji3bcmW5l0qCvo62VCFnTh6+z6q/Kof5DI236N9q
	9vOBhB7Fc/TMk06b/S+gvwMhaQnsEXdMNMMgLUds+vQsaeC7eVHgTiJ9GJUPx+IN7eo821SqG/N
	I+RZFsbQVJSU1akRF47TaeZ501AwDpxmf090bNH7MQ/vO/XnUovYIogkE14DZgcWv2Txljv3hdV
	dlpW8ntUPoNn+OZxspnsjORId1rlTTOu1Ah2V1+Lq1OyiVNyEqXIm0CfGSHxqtiFJbVIAxzOMDM
	gqaMy2S05iJMtsG3qSBIoZmrp+4R3Nsozq5A4cADsbJl+WX04+R63GFj2bs=
X-Received: by 2002:a05:600c:a47:b0:4bb:e7e2:ad1b with SMTP id 5b1f17b1804b1-4bdcf8b79d0mr332208365e9.6.1798455365968;
        Mon, 28 Dec 2026 02:56:05 -0800 (PST)
Received: from linaro.org ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm687494795e9.9.2026.12.28.02.56.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:56:05 -0800 (PST)
Date: Mon, 28 Dec 2026 11:56:03 +0100
From: Stephan Gerhold <stephan.gerhold@linaro.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH 4/9] pinctrl: qcom: spmi-mpp: Don't cache new config
 until it is applied
Message-ID: <azJAQ1HKVrLDufm6@linaro.org>
References: <20261228-spmi-mpp-fixes-v1-0-6892b3a73c69@linaro.org>
 <20261228-spmi-mpp-fixes-v1-4-6892b3a73c69@linaro.org>
 <sashiko-outbox-290224@kernel.org>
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
In-Reply-To: <sashiko-outbox-290224@kernel.org>

On Mon, Dec 28, 2026 at 10:29:10AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] pinctrl: qcom: spmi-mpp: unlocked whole-pad RMW races in
>   pmic_mpp_config_set()
> - [Low] pinctrl: qcom: spmi-mpp: mid-sequence write failure desyncs pad
>   cache
> --
> 
> commit 3427966c725a2db281d9ed06f89cba8e03f09821
> Author: Stephan Gerhold <stephan.gerhold@linaro.org>
> 
> pinctrl: qcom: spmi-mpp: Don't cache new config until it is applied
> 
> This commit changes pmic_mpp_config_set() to modify a local copy of
> struct pmic_mpp_pad and write it back to the cached pad only after all
> register writes succeed.
> 
> > diff --git a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
> > index 98bc53f472c4d..bf13689ce77f5 100644
> > --- a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
> > +++ b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
> > @@ -406,12 +406,14 @@ static int pmic_mpp_config_set(struct pinctrl_dev *pctldev, unsigned int pin,
> >  			       unsigned long *configs, unsigned nconfs)
> >  {
> >  	struct pmic_mpp_state *state = pinctrl_dev_get_drvdata(pctldev);
> > -	struct pmic_mpp_pad *pad;
> > +	struct pmic_mpp_pad *old, *pad, cpy;
> >  	unsigned param, arg;
> >  	unsigned int val;
> >  	int i, ret;
> >  
> > -	pad = pctldev->desc->pins[pin].drv_data;
> > +	old = pctldev->desc->pins[pin].drv_data;
> > +	cpy = *old;
> > +	pad = &cpy;
> >  
> >  	/* Make it possible to enable the pin, by not setting high impedance */
> >  	pad->is_enabled = true;
> > @@ -514,7 +516,12 @@ static int pmic_mpp_config_set(struct pinctrl_dev *pctldev, unsigned int pin,
> >  
> >  	val = pad->is_enabled << PMIC_MPP_REG_MASTER_EN_SHIFT;
> >  
> > -	return pmic_mpp_write(state, pad, PMIC_MPP_REG_EN_CTL, val);
> > +	ret = pmic_mpp_write(state, pad, PMIC_MPP_REG_EN_CTL, val);
> > +	if (ret < 0)
> > +		return ret;
> 
> [Severity: Low]
> Can a mid-sequence register write failure leave *old out of sync with
> hardware?
> 
> By the time pmic_mpp_config_set() writes PMIC_MPP_REG_EN_CTL, up to six
> earlier register writes (including PMIC_MPP_REG_MODE_CTL) have already
> taken effect.  Returning early leaves *old stale, so pmic_mpp_get() and
> pmic_mpp_set_mux() act on outdated fields until another call succeeds.
> 
> Updating the corresponding fields in *old right after each register write
> succeeds, once parameter validation on cpy finishes, would keep the cache
> consistent on partial write failures too.
> 
> > +
> > +	*old = cpy;
> > +	return 0;
> >  }
> 
> [Severity: Medium]
> Can this unlocked copy-and-writeback clobber concurrent updates to other
> fields of *old?
> 
> struct pmic_mpp_pad has no lock, and pinctrl_commit_state() invokes
> pmic_mpp_config_set() and pmic_mpp_set_mux() without holding
> pctldev->mutex:
> 
> CPU0                                CPU1
> pmic_mpp_config_set()
>   cpy = *old (PMIC_MPP_DIGITAL)
>   pmic_mpp_write(...)
>                                     pmic_mpp_set_mux()
>                                       old->function = PMIC_MPP_ANALOG
>                                       pmic_mpp_write_mode_ctl(...)
>   *old = cpy  <-- clobbers old->function
> 
> Previously pmic_mpp_config_set() never wrote old->function, so this
> whole-struct overwrite is a regression.  An IRQ-context pmic_mpp_set()
> (allowed since chip.can_sleep is false) can also lose out_value updates,
> and *old = cpy creates a multi-word data race with pmic_mpp_get().
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261228-spmi-mpp-fixes-v1-0-6892b3a73c69@linaro.org?part=4

Both of these seem correct in principle, but not really straightforward
to fix from within the MPP driver. I just aligned the SPMI MPP driver
with the SPMI GPIO driver here, so I would leave this as-is for now. Or
we can skip this commit if you prefer, either way works for me.

Thanks,
Stephan
