Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455085;
	b=miAP2QXUwI40FIDrEyjRgzbssgQlaQPXnp4uwog7ZzGO/0kBxluKbC6Yt36n0otywGIi
	 t0ytK5VIwkLP2/EILfpph4KwUcE3lK1e48LX/wUbuRgvvZ0S55AxpWbLCV/ufbVVStTJk
	 W6UKUuizv4zCIgNkelFMnKXqz5u8vbu9HcJ74dykwBVzwBtZF6Fu1xWro4mo+h79r+wLO
	 p5ByX2Iq0+/6FFQ0DskpJWDSU0FUpG8VEUeUcfGjN+0F0BesqDKuku1UjpZqUsuOU64cy
	 OqHI8v0FwsCM0Sx/dto1G9XCl/Ct0ZF/7Gz8mFpmvQ//Q+0kipI5kflmBCxU5RVQNOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=X1Kkfa7GxaXKWYwOI3VtzZ2F8tUsaq0eO1yzXbAcfbE=;
	b=IbsMvck+OsC+G5j9SbcfxU0eC8/wyd1cOJn+FhcDpVzQtG9Q7/CrvfaHSBAYYYzt9+06
	 5FpBPygns8HpN/2tUCJuMIAqTzJmPENrhGns17WCpx8m9gWNOZ5GDtdJU7Z9kBrQqfXQz
	 KLcJSJJXO76ISHSqUtsTKcQ5hFcZ9/VgvYhFaNDDaBt+Usln4qe/pMu+6TRc+N0FoQE1d
	 sRSUiXZiqj59XrCI4ZbRGnfLoQ2IV6HDOWGzFsSjDPKfe/t1AWsl/wsj+uMCuMcGNyP5q
	 0U9xOZBxRvTpLDwXXa+8x9zIe9rmTA/IqnBEuD8iKUf92pieBmxuqnXsI+qgJ7c16AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=solkMfA9;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFCD9606A682
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 10:51:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFCD9606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=solkMfA9
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so35480485e9.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 02:51:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798455083; x=1799059883; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X1Kkfa7GxaXKWYwOI3VtzZ2F8tUsaq0eO1yzXbAcfbE=;
        b=solkMfA96PS1kpHOG4zjpOq1glp2yHUz3uVDhDqaNWRYafnY/n5RYYEitWF/rmODq3
         hYj5hsW1wUAV3j0DFMOMXwNfgJyYOKYvOstZInrdbf9WW7fEhYqzpn5aaegZZ6dl2pyh
         595EcSFF5OJaLdRtp8JZQE1fwvXpDPDHMZiIF/SeoEsNb5oDu72jpTiHzfxXnMnn4IWM
         eq3O32JjoC0G4v0puDKbQy3k76/bU5BOqlSsjvU9yftUMuPICfLioewQLNj4y6ULxhtI
         R+izzJLHROz6+t1KO8ZVWXYcULEH4bN4Zzxo9C7DMRjonksqP8H5bPGMRkO9cFlPGH4V
         UzFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455083; x=1799059883;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=X1Kkfa7GxaXKWYwOI3VtzZ2F8tUsaq0eO1yzXbAcfbE=;
        b=rtAJG/fT4qpq5PD14SwT7fCr8QXfyjvQrT4B7qSDfJ2M8lGQHQMNmfjnfEOjil0n62
         XjL58kp7sUREQb8lRO/k80qEPBTwrLcU2UKdSfR4sTjObZsaPIzEeMyPpPNgyWXg9s3U
         mKz2vP9lzUfS2RkF5RS8n2ggXdctJeJecrymgbNG1BaHeJZw4llGuMllP72D5hKKTsWD
         ZyN6JNBMJmfwDfSHNWHPc1asH9uUVaUCKwiKJ+gqtCGIoIF0j9fzu+SYE2MKNOLqyh2T
         uzw2zGrv6KBunVrPwytJWEy1e86Db8M54qlYdCNvW6OBlp0RYnq78h+Y2rN70iWJkW7h
         Indw==
X-Gm-Message-State: AB4q+uGjZXpqNXI0rLWjdlrsq0zw7d3Gh75XlCek35q7VEMun3M+tER4
	bppibKAkPlznqFnZfSAOqC4WsWoJa0Tf5W0bQX4OPpVQbOp2MPPZLYhsQNMrkCbxHzg=
X-Gm-Gg: AZFdTZfmh+HWBzmRtBvJaZC2Z1PbVX9z9k3xKioJWCtpezR4u8H9ch0mC53Idh9tVHZ
	Rx2i5rWIDT7sPhF06qx1vh/iiPQqTHDL/WsTNG/Au/wmt+udqac2AWdHpT6ZupbO9taU+57jvZJ
	DoOyKC+LdGPZl9p+vrgw+ruWKaxlUGUpYZd47oV+AsSJ8/taynaEvi0sJfDiMcTwyJFQ8wS72kM
	F9sQck3fv82C0pOCOyjKSYx+I+B0q0hTeZjs7jvh+5SByDpb+rX+1LdNn/7N1c8609mk6z3KJlY
	UNYdQENWo8F9nUvfGNslDYfyEzb3eSjPx8EccsZBD3nKy7DD3P+jLjmqVRaeIwaZXD24P97/mx2
	la1BmYjufjNGXtZq2Tm59BzT5Rghz1k+1WuUCshnMWjxtJF4v7ycqBfDs7seWdfRsOKIEZ5xhwD
	4T2ahPuTWsQQYekTPn0x9kjKDDfRTi0moK5w/tvTCTW8ldHbqZfFVNLTV55f52n0HUSUb4g283S
	C82OhDiqpuxC54kNfG4UTGx39C1r/nTzHuyzA1SSU7B3BMX92sHadclhjHl46RBSmXi3Auwifxu
	Q1UMxDsdXBFtHLsOjMf1GMAu6lSfAm44Tt83KraG/6Lt9W/yzaU4a+hQXLBPFWmNprQ2/Ic5K5e
	LTE49
X-Received: by 2002:a05:600c:83c4:b0:4bb:b6a5:3747 with SMTP id 5b1f17b1804b1-4bdcf8a0addmr284838865e9.18.1798455083205;
        Mon, 28 Dec 2026 02:51:23 -0800 (PST)
Received: from linaro.org ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf61d5esm722133815e9.0.2026.12.28.02.51.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:51:22 -0800 (PST)
Date: Mon, 28 Dec 2026 11:51:18 +0100
From: Stephan Gerhold <stephan.gerhold@linaro.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH 2/9] pinctrl: qcom: spmi-mpp: Make direction changes
 exclusive
Message-ID: <azI_JgUpNsJhPkEb@linaro.org>
References: <20261228-spmi-mpp-fixes-v1-0-6892b3a73c69@linaro.org>
 <20261228-spmi-mpp-fixes-v1-2-6892b3a73c69@linaro.org>
 <sashiko-outbox-290226@kernel.org>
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
In-Reply-To: <sashiko-outbox-290226@kernel.org>

On Mon, Dec 28, 2026 at 10:30:27AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] pinctrl: spmi-mpp: pmic_mpp_config_set() output-disable drives
>   OUTPUT
> - [Low] pinctrl: spmi-mpp: missing PIN_CONFIG_OUTPUT_ENABLE in
>   pmic_mpp_config_get()
> --
> 
> commit d67827d4c2615e021c9988ab0aa77801ebcd34ce
> Author: Stephan Gerhold <stephan.gerhold@linaro.org>
> 
> pinctrl: qcom: spmi-mpp: Make direction changes exclusive
> 
> This commit updates pmic_mpp_direction_input() and
> pmic_mpp_direction_output() to disable the opposite direction when
> switching GPIO direction, and adds PIN_CONFIG_OUTPUT_ENABLE handling to
> pmic_mpp_config_set().
> 
> > diff --git a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
> > index b429957c2ce99..e91fe10db9b31 100644
> > --- a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
> > +++ b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
> > @@ -450,6 +450,9 @@ static int pmic_mpp_config_set(struct pinctrl_dev *pctldev, unsigned int pin,
> >  		case PIN_CONFIG_INPUT_ENABLE:
> >  			pad->input_enabled = arg ? true : false;
> >  			break;
> > +		case PIN_CONFIG_OUTPUT_ENABLE:
> > +			pad->output_enabled = arg ? true : false;
> > +			break;
> >  		case PIN_CONFIG_LEVEL:
> >  			pad->output_enabled = true;
> >  			pad->out_value = arg;
> 
> [Severity: Low]
> What happens if a pinconf caller passes PIN_CONFIG_OUTPUT_ENABLE with
> arg 0 (such as output-disable) when pad->input_enabled is false?
> 

This cannot really happen in practice because the DT bindings do not
allow it. It's only for internal use here.

> Because pmic_mpp_config_set() is the public pin_config_group_set
> callback, this now succeeds instead of returning -EINVAL and sets
> pad->output_enabled = false with pad->is_enabled = true.  In
> pmic_mpp_write_mode_ctl(), when both input_enabled and output_enabled
> are false, the else branch still programs PMIC_MPP_MODE_DIGITAL_OUTPUT
> (or PMIC_MPP_MODE_ANALOG_OUTPUT), so hardware actively drives the pin
> while pmic_mpp_config_dbg_show() reports it as an input.
> 
> Handling (!pad->input_enabled && !pad->output_enabled) in
> pmic_mpp_write_mode_ctl() or keeping the direction change in an internal
> helper would avoid exposing that mismatched state.
> 
> [Severity: Low]
> Should pmic_mpp_config_get() also handle PIN_CONFIG_OUTPUT_ENABLE to
> match pmic_mpp_config_set()?
> 
> Because pmic_mpp_pinconf_ops.is_generic is true, debugfs pinconf-groups
> queries PIN_CONFIG_OUTPUT_ENABLE through pin_config_group_get(), which
> falls through to -EINVAL and omits the output enabled state.  Matching
> the PIN_CONFIG_INPUT_ENABLE case in pmic_mpp_config_get() would keep
> get/set symmetric.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261228-spmi-mpp-fixes-v1-0-6892b3a73c69@linaro.org?part=2

Anyway, I added the following fixup locally for v2 that should fix
those.

Thanks,
Stephan

diff --git a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
index 4611b95bdedf..ac30c0552f92 100644
--- a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
+++ b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
@@ -379,6 +379,11 @@ static int pmic_mpp_config_get(struct pinctrl_dev *pctldev,
 			return -EINVAL;
 		arg = 1;
 		break;
+	case PIN_CONFIG_OUTPUT_ENABLE:
+		if (!pad->output_enabled)
+			return -EINVAL;
+		arg = 1;
+		break;
 	case PIN_CONFIG_LEVEL:
 		arg = pad->out_value;
 		break;
@@ -494,6 +499,13 @@ static int pmic_mpp_config_set(struct pinctrl_dev *pctldev, unsigned int pin,
 		}
 	}
 
+	/*
+	 * Neither direction would be enabled, which the mode encoder turns
+	 * into digital output. Reject it before any register is written.
+	 */
+	if (!pad->input_enabled && !pad->output_enabled)
+		return -EINVAL;
+
 	val = pad->power_source << PMIC_MPP_REG_VIN_SHIFT;
 
 	ret = pmic_mpp_write(state, pad, PMIC_MPP_REG_DIG_VIN_CTL, val);
