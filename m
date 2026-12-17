Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797492629;
	b=ZiXEwAlKqg8aN44yq3KX7gq8Mf1wZOFP2Nv0CQGaAojTI5LPN1G9JIVax82uO0USmNVm
	 0JAJ/TyaziLYoHB7ltrMnscbpueDZCzMgwBgiTcuRPstCeyJOQbp8/YPHhPyqOSoXfS0t
	 fqWYeEJgp6RbVizxgo5o05uxlDItr1ThPNjAjKaD33r/TzVMUDTTb5ah0QyrqheDoBYe8
	 E9oY+hrAKCaslYbVCzC2lNJ5RqStMEc3pZMTN2QNkHWsLOPyN7V5hasRf56dssIXYsdXo
	 ndOpKWcEOs0MBd7ccoaqx3/SbwN3lwduDaTtrprpYNVxDGpHbiTOLKaeYyxizYDYV+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ry6RWetbXg9Ga2yas5gD0/OGm88DtYIuh1kOtGC7SaA=;
	b=FZX5b2LRZySMTU41x5EoZSOi0AeX09gRIqPZTBt9L5bIVlT2CdLyHI26dhgBYT9908XQ
	 cr9kQ6mN+Oc4vyZsvgubt3qNBdtVl5tf3t58E+udIygp+o9/hMw/84oAhnrkiTnS340dW
	 RzRgbsjj1O128nbf51axInSADcnFOkWqv357zPvzLvK3OxwmNkA7oMMQxR8oUzEIEdyG9
	 4nrqN55P2qzrw3JK9wD67FN9EhUT801Ee+1RvkZT/WTGVy4IQ29ZPI/hLSRznITwnN2sv
	 7eR5MqkJsMlA2mhV7RINACInXDwHordiC1jNShRuh5iyA9NbIKdeoZLO6C/vHcobbNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z+UWIAuQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDBF5606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 07:30:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDBF5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z+UWIAuQ
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so293732b3a.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:30:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797492628; cv=none;
        d=google.com; s=arc-20260327;
        b=JdLstnH8/oV3TZ7o8soS5WxJZYZew12rPrs0lArdlyy7Ymanwbuvr7vG4VtFTlmb6i
         OUAiQOyqTy0UXuiIsl4AzOVOuP26Nc9GZD55QRZHiKzP7LVSCpnSOWbXmIcOLCiUwzui
         0qVcVtDjEY/NhhgwCow0heG76fm0yVTBtWoQuVMrozIqVPsCKxHfs/PTfDtOppK7R8HG
         dn2zPDyQo2H5Jrj3ptZJlY8EC06jz4MUo+3SHGzJBBVSn0R8nnpMh8A/aWUcnJyxorUv
         5/dooC9ktCG5zg+OxRR6RLBQ+JPUJTMWybdY0iRVLUvXKaQocUH3GdtsoprfgbUU/Ufg
         IGkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ry6RWetbXg9Ga2yas5gD0/OGm88DtYIuh1kOtGC7SaA=;
        fh=662RPbMSVdl2pGwbml/4iQhKEWrtFWB28UKDG0i67hc=;
        b=BNvSv0J9W/9jdyRFLkNeKl8OJ6JYSUtLSnkBfuZJbLKXgUrBvzdr6UqdzELSJjGbVV
         vr1NEpHeUAx6LjOPdgQBf5opoabC12hf9gSmdv0RubmZ8E20rrvYp3WwOLl4v3KFGGDT
         Gu6hBe4AJihrLUUNFA9U7RGRUuy8yAZZR/0p/0D+YB/THqs3TSMfGzOpXyCCvfb+ra8l
         LlOFTo6p0wmu48NP7Om6GTs6OXKeM+WdUx7FXVCtrLYvGYALPUY0v1M1dJjoSpv8Acnq
         7w+U3OYjSEEweRC5k7dmTgQphjHzqR7pOYFtytsRiduPdPLKuNuP5Jnve6j1FfrG61rD
         TW/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797492628; x=1798097428; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ry6RWetbXg9Ga2yas5gD0/OGm88DtYIuh1kOtGC7SaA=;
        b=Z+UWIAuQj0xuDC5AwIw4NIB0TnJpTADjrfdlvQUYylHz7Ee9uGdV4Mzg8/2OShNOLm
         TNLnQqtCoJwb/l8NJLpMLU8DRMnpEqAzb+EoMq0zxVefTJLX2gawThiHJs5k8l6M5X06
         ar2zoei7BsgUu8xny/L46sij4FACgGKfxV0qXe7ApUpYn7tEiqVAMQBtIUsjQNyoEWoE
         00XDyAcozeTOU9ldJGThioBgkwUf3Txpwn3W5y0AMAc0KhyDrO5T+ioOyJp+rovbgPWg
         Cgmrqal5bAY6AYt+YTZa1KzYZ46WRv7gpG5Ed2Vbf/bwFHoZ0BdampqvsSrFZJnRiIIH
         /IsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797492628; x=1798097428;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ry6RWetbXg9Ga2yas5gD0/OGm88DtYIuh1kOtGC7SaA=;
        b=JZ+317ESWgo7I4ANvVEviclEblKnK5cKurJSup+PHWJzHgqzgAca58U8KZjUmqdcVG
         LDrRzvJRX2eJgRK7RXv3jL/4TDml0+lNMNchKSoqjIaEpkG99yfl8zTroadp1JVzh7Nl
         /TAECDU8K4a/X+tA21lrbz/0qTx3+A1k7U609Ka5cJ6ixFPDY4Sf/apxc6/39RtfRA9H
         595ql+o0oKDPofOSq3XrNdDP9zaIPSjf/JT5J0UpMW841SMXyHKoE4kRQ8+N0UrJmWFX
         Etwbaj+uarndF6PvRojeSCnf0iVdjDLM0Hr315Wai8UUV/H9pQwNAHPJFdOBrcter99/
         urKg==
X-Forwarded-Encrypted: i=1; AL+hErF5jJE7a7y1t/DoO1GDSuqBVE9ZjOR1yIaDjd81eyzNkt0SnDrBNdytTJDd1yIbGs4m3f05lRNX1/CVL9dY@vger.kernel.org
X-Gm-Message-State: AB4q+uF2uIUmw2OQoxcpbw6Ow4jXKb3ruLMunq6n8ekETcUav+z2L7rO
	el3uXwVBeCjfB1eVkKl/WU1ZriL/wTJrkvtRuNUysIpQ16dSOtV4v3L4GVLKx0Jbj7pNRC4i+MG
	dVAseVygAdacnT9nLpLfQUyhPilDPKp8=
X-Gm-Gg: AZFdTZd9IdQtYwF5CYOILsS9XKRJJtbjmLG+NGLY/f+uabkqA1LLFN/LNYToLj8PiJa
	HxiuxLEVbYSCTwEhyJPAf7lP6ymvjrjJvZPp4BOSRr+CGLdhibvlYlptMaguAxvWF5dLZCdqKfD
	D8hAfBvj1cSOnUeyVMog8BgnD035+26oYST5nwr/ifWeA0ltzx1dHYGEuzDh8amYOry6Cyoguuw
	VdaeBGhWxZaZn1UUh5RoisydMnPDTA2tRWGRpFdsLFxWAlyw9bq8cQfr2FZhWFCCg81AjaHahx0
	h36kExykVZG4D3/r46NrOemQertYxTbC0Kh2mDz8A958noEonndNpP6XCHk2Vf0m2+RAsIL8zeq
	JtC/r9t4+IJyYM0bth9DtbXSZn+/lmpAR4dlRpKHH8QKlSDEPXY1bhp3Nuy7t7ZLRJjJ0ZhFByj
	n2V5dbC7gtKhZd64LN
X-Received: by 2002:a17:90b:4c89:b0:3b5:728d:2d18 with SMTP id
 98e67ed59e1d1-3b96f55add6mr843295a91.2.1797492628151; Wed, 16 Dec 2026
 23:30:28 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261019-pscrr-framework-v17-0-69ea6cdf4731@oss.qualcomm.com>
 <85e8effa-dc1d-441e-a721-e4078388c9ef@oss.qualcomm.com> <A12AE726-6439-438B-B9E8-721179C47710@mainlining.org>
 <ax-ygsVKYVAGFGU-@pengutronix.de> <CAPx+jO_D+RwSHBFpKGYqzctLQa7nDktZ5ecWG8c1qv_ucFZSpw@mail.gmail.com>
 <518537f4-7b54-46b3-8368-dd01dd67e2ce@oss.qualcomm.com> <A776F6A6-30CA-48C3-A156-75C7D89EE810@linux.dev>
 <ayHt_maLIjz7onaH@saturn> <9373e386-da9e-4cf4-b8c0-48672e6af725@oss.qualcomm.com>
In-Reply-To: <9373e386-da9e-4cf4-b8c0-48672e6af725@oss.qualcomm.com>
From: Matti Vaittinen <mazziesaccount@gmail.com>
Date: Thu, 17 Dec 2026 09:30:17 +0200
X-Gm-Features: Aa3M54o1ljZwJ-jqRKh6UvZq8LcpRiPZtAlYEX3YYRXvykRTxHkdO0iZVT_6NBU
Message-ID: <CANhJrGPT=OcZzDW8bb-mMNS-m_vUgFWSZNscQE9Z-W+hdHS=vQ@mail.gmail.com>
Subject: Re: [PATCH v17 0/6] power: reset: Introduce the Power State Change
 Reasons Recording (PSCRR) framework
To: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
Cc: Sebastian Reichel <sre@kernel.org>, Bradley Morgan <bradley.morgan@linux.dev>, 
	Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>, 
	Ulf Hansson <ulf.hansson@oss.qualcomm.com>, Oleksij Rempel <o.rempel@pengutronix.de>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, akpm@linux-foundation.org, 
	Benson Leung <bleung@chromium.org>, Tzung-Bi Shih <tzungbi@kernel.org>, 
	Guenter Roeck <groeck@chromium.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, chrome-platform@lists.linux.dev, 
	avaneesh.dwivedi@oss.qualcomm.com, 
	Umang Chheda <umang.chheda@oss.qualcomm.com>, Ulf Hansson <ulfh@kernel.org>, 
	kernel test robot <lkp@intel.com>, Francesco Valla <francesco@valla.it>
Content-Type: text/plain; charset="UTF-8"

to 17.12.2026 klo 8.31 Faruque Ansari
(faruque.ansari@oss.qualcomm.com) kirjoitti:

> Sashiko feedback, the ABI Documentation timestamp and copyright-year
> updates to January 2027,

I have never quite understood the copyright year updates. Why that is
done? I have always thought the copyright year is the year of the
first publication. Year when the copyright begins. I might understand
updating the copyright year when major changes are done, if it is to
avoid copyright expiring. However, my understanding is that the
copyright expiration is something like 70 years? Thus, to me it feels
we should keep the first date just to avoid the hassle if someone has
copied the work and published it _before_ our advertised copyright
year. So, to me updating the year is counter intuitive. Well, I am no
lawyer and there may be reasons I am not aware of. Hence this genuine
question why the date should be updated?

Yours,
  -- Matti

-- 

Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~

Discuss - Estimate - Plan - Report and finally accomplish this:
void do_work(int time) __attribute__ ((const));
