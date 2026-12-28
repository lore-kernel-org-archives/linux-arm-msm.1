Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455424;
	b=cJAn3neZ2qMd/SYOl7A3lQNQZRBqUwjBotbW91760OpoN1Z9AraY0+DG1iAYYeJ5vWk8
	 dTzOs7NI6v8EiIsazBcizWQ+gTc7MME5hlaIjJvAVgfjjri7e/xf/36W6MxdECTHtboTB
	 yvKflCBWqVKCb1guM15M1UaZJ5JopXuW2r4eBwIIGuyETC0DdmcZKbb+G+Bqxqk7LSyrF
	 Q62i9eInRQyWJVKrwKo3eX+bvHqnyMOs7TC9n1occi2NJcEzPjYTx1LisrdIXjSxneM+6
	 uOmnaNGkN91E77SK4FI2qFOBAzewowUleINMFRJ5BKSSUgMGiIBomUX37lo2W2vWKbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=fotkqgzen3BQjfJBtL0oFGVAltuFDogY/vVx0NEtMXM=;
	b=sre56Wi4S5SOXlqB7zzPH1Xa6AIOXq5QQOcOhsfGqRWKFRW5UL0GWh7BgCCk0r9GlYqL
	 as5hukdUSzCGbhN4ijIcnAXcG4GNmFj4IgBA4Yd1P0DztQuf7gwdxGJxMsGWRO8TeK/7V
	 bq8LOpel8VE0raINXZrFaKnr8YgvQ1N07G7hpBfM9t+IkV4oF33adwRE0e5CBXtZt1Jcb
	 RG2TBixgEcoWQE2sIzOq6M+lB3TJdQVUwsgETkoEeVycTPHUb+LZcRnZKrOFKp2wA5LhU
	 UJpgTvRRnVglfj4mclGHYYhSpVvqPfaCfICqH/Kr/PvHf9M/5qPO6UFZg+XlmTqD9yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qm0ckT1c;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1DA6606A6B8
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 10:57:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1DA6606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qm0ckT1c
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so36158325e9.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 02:57:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798455422; x=1799060222; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fotkqgzen3BQjfJBtL0oFGVAltuFDogY/vVx0NEtMXM=;
        b=qm0ckT1cHFZ6NdNwHcd8TNGlqNXrVL6twUST0PzRDpFstzc84wkVezgdHjTZtcotD/
         hYt7smJN8jbysH/qfYy3hRR8Nm7ASHsmIe1bplcYzF5p4FATw8kbqatnPdBBUF628Act
         jonHLy7LpOMEt/YFp6oQRQHfLXewZ0XM/mI3gPPHctKAPNAo9T0C9cloUl02P297dZ9T
         m8zDNCoFRCEdigJKq50L7MsrY+s2lNanXJ2zvZBk5rP897Y1MXkkRYglLLoNifn2EjTi
         bWELqH0b+QEadT/PgNgWQI9Yf+jh6OhS61sn3eczpDY3+AfmeP/Uinb0M/tMFSEBMU3o
         5dmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455422; x=1799060222;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fotkqgzen3BQjfJBtL0oFGVAltuFDogY/vVx0NEtMXM=;
        b=cYm9KQsWE8P6NsQReeM2tGEPW33VRjqdpIhHzJdy5q8sDCHbZZNyHwgAjfGhzhYsr9
         LUB2JLQgACHlFCbeffpI/xv2ds/GTpxFC443RF90HA9OUaLGqNHgMujKL7t1dB6QaKiK
         VfOeZRWmpxzvq37fZyYdcIcq5PLlwkE4LhUjPTM4CCIDZZiVLFD1EhF9zkDwlG0Frb2f
         CyuRIsgoT2waF8lxXGQbxsnyBsuGLZvUyUyvMj9dt+Zal3RCfiwZ6yFh76GhKPwIrdFP
         WqOTHWXSClIyS8lTVHxyM0tO7RlkxsUbMAO/IRBaP9uBJiaYD5aijZIbnmOKZ7z3O8X0
         85IA==
X-Gm-Message-State: AB4q+uEoOWsvp2pfQVouwp4GGYgHtkK2W7Z/2CikYxofq077xLOa8Fqx
	Bs1pktQgobzwuE4B6J6PoHTsDqRjS+WcV1WZ3yijdKtVzJk+eAG5a4Cd0AoNotnJc6A=
X-Gm-Gg: AZFdTZfeuDE1518ghQSteUswoto0RRUew7mNmpIkassj4E++9WQzf0i/dOf8o5dxDqD
	8f4KWYwqxrKjfkQs6YWI0bcZrVxpm8CQ4yvSZdw4DQhTEwZ1mvADxeo6wRnrgZF/0HPDO0yVfgE
	YHz/gyFYmdxQ3RnjqIP4ghg8x5J1eiK1l0QrpbqWfHw+g9+U3gzMXWgl/70f+G1TyKx7q0an8EV
	U5UVsqkz3qA/3bJxgV5JFDLPLmgGSSekvth8P2PLyTiPknksl5+yReqmOXSXisFrtsAUSktgrlc
	zbrgRALGtaKStZFBkRIbliWxUefoFmCr7Zeo6EGPYmNuh2Hqc5FYW/Zjur7YAih48idp0CubIEy
	j3E8Ee9O0jR4YxS4D0Z7RU7RZei+Lq8ibHX43910ieDfjTAc26Pa0XAsxjEZwZf7NwSV15Gt2Xx
	fo5LQczwxID56T0OvVhfIIFbkY7ESUZYhzOUGSR9bL23VuaG3qMXcym7R0Dfi29jkKvDdU0uiMZ
	FuzyKBTTM5BhgFTjf38rzGy/svOOIKtZOVXGtISYdkyRrcrlOR9PTVvfCQjTXmhEaTgohVJIjfM
	M+2e33TnoYvUUPWqnOwES4pO5E9foUPRVCpZQBc/mloOfk7x2gEGbSiIw+0=
X-Received: by 2002:a05:600c:4ed3:b0:4bd:b775:74eb with SMTP id 5b1f17b1804b1-4bdcf8b89fdmr323122885e9.29.1798455422321;
        Mon, 28 Dec 2026 02:57:02 -0800 (PST)
Received: from linaro.org ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm492887875e9.4.2026.12.28.02.57.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:57:01 -0800 (PST)
Date: Mon, 28 Dec 2026 11:57:00 +0100
From: Stephan Gerhold <stephan.gerhold@linaro.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH 9/9] pinctrl: qcom: spmi-mpp: Don't add the GPIO pin
 range twice
Message-ID: <azJAfGCg-X44qDF0@linaro.org>
References: <20261228-spmi-mpp-fixes-v1-0-6892b3a73c69@linaro.org>
 <20261228-spmi-mpp-fixes-v1-9-6892b3a73c69@linaro.org>
 <sashiko-outbox-290220@kernel.org>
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
In-Reply-To: <sashiko-outbox-290220@kernel.org>

On Mon, Dec 28, 2026 at 10:28:05AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] pinctrl: qcom: missing Fixes trailer in pmic_mpp_probe() bug fix
> --
> 
> commit 8feb255c4b7792fbce91ebdbddafe480aecf631c
> Author: Stephan Gerhold <stephan.gerhold@linaro.org>
> 
> > pinctrl: qcom: spmi-mpp: Don't add the GPIO pin range twice
> >
> > For device trees with "gpio-ranges" (required by the binding nowadays), the
> > gpio core already adds the pin range while registering the GPIO chip. The
> > driver adds the same range again, so it shows up twice.
> >
> > Only call gpiochip_add_pin_range() if the property is missing, to stay
> > compatible with older device trees. The SPMI GPIO driver does the same
> > since commit 149a96047237 ("pinctrl: qcom: spmi-gpio: fix gpio-hog
> > related boot issues").
> >
> > Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
> 
> [Severity: Low]
> This fixes the duplicate pin range registration from the unconditional
> gpiochip_add_pin_range() call in pmic_mpp_probe().  Should this include:
> 
> Fixes: cfb24f6ebd38 ("pinctrl: Qualcomm SPMI PMIC MPP pin controller driver")
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261228-spmi-mpp-fixes-v1-0-6892b3a73c69@linaro.org?part=9

Maybe, but the change is mostly cosmetic AFAICT. Also, the original
driver was fine, it started duplicaing the pin ranges later when
"gpio-ranges" was added to the DTs. I think this is good as-is.

Thanks,
Stephan
