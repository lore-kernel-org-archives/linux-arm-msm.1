Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798165216;
	b=2agx2NK0ZLKy8Xpt+HlvtOckXv5mnzTbKzXPCZWD60xYz2aY/NqRW3IcjDfdSnc4xpD5
	 i7efRqZqiVERuksp4hnsMnZl3JoAffrj8uUlxEIfiZXwrV48GuBgA6FOS+kZteKCTuKds
	 dqU7o1NpogwHsT+dwcil4UaTjdCEqtubo7suwzDmaMVMXC9UcBZATEA93zb1Fu6p9PpWO
	 /x2F0F5pPVDIgClyUwr/jsNjanzx7Q9jT/QliYNiHjmmB7uq8cSY4BO2vQquIQRqSKtEQ
	 5ehqMpknNtUie8UKbOtVwqRss8CCbNPvTCoiUKhzqPI42BIb9VhE4PInT07UYZWxD8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798165216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=++eiznmvzc5fB6e5GeLl061iJLyFq2nnV9zZq1ZJL9o=;
	b=MC24ob1xrbtusWOSricFXIcnYUTeQmbizZG2WjLMJw80UFTESp8Rvx1wzyfQGLrRfQ2o
	 fds7+rGBInbrYydo1vGJKknnbStqEJ9eo1LmG6h7X5BhP8qBEBaa8wU1g7Aevg9dK5hGz
	 TwdyJHFO1aMDB41a3vbZd4qmJ2M/JcTJuCS0aXVR1KGNNEWqhwW4njgfiwgZitV6IS0Up
	 p3AAgyW2gKJTVqlvNy0/SGTZRWtIefSa1M1lnYvM/pj7aCfeFpdT1gsStm5+5Ftp7UzQ2
	 c3zxKePzEB2JRcWB829Ca8I4MiB3OdGQ4wlqfDRDB/HxW80Nt3S0cU6US5oSk7Ilrxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NPE+iOvP;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 8EDD6606A31F
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 02:20:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EDD6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NPE+iOvP
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a2a394335so4393569eec.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 18:20:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798165216; x=1798770016; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=++eiznmvzc5fB6e5GeLl061iJLyFq2nnV9zZq1ZJL9o=;
        b=NPE+iOvPkn19Txg16YTn1ARrUJtF1vYm1ra8ujlws82t0EpJ2ECu2pjS2RcUDlXRBR
         iYrPJ2ypBJ6KqhRel4hsUelwfNJx1zMVdvYfeHuakQesydUZqTmETDi0kgiCwCpRnnwI
         VgFc1UjBFaDAA8pXMzl2w9NJ8uNL3a/PoJaQ3snK9UqSMrDhXjyjHcLwRBSZB0pRfKoL
         y8+WmkD1q+pf1xJV89SPMyqsQ9+8fUyzt2xQOnuqZ84UGcfvajx8deAopPDU4yaMA/L2
         kJaIiV13tQZKH6jE4AR7OuXx2TMDTXRiwu5OyG8F6Z6BfzGXM4ZFRclbBgoL/VTzw9Vd
         nF6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798165216; x=1798770016;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=++eiznmvzc5fB6e5GeLl061iJLyFq2nnV9zZq1ZJL9o=;
        b=nUCFCAHNTApKKzXfMur+gRnliB6Vm5V011cW4U9HcZDgly5eOV/1cO8spxQJU+QG20
         4Vw0Kkp8upKHWLHKOnlF0keEgaUhyGUOpzvPAJ+EdahNSazr06V+0RDR7CPllIWYpluS
         fSOjjP5fnO9C7iLCBh0yqR1d/bj40h598zk0jknsDuOnOKHypSDHhaKzJYTPIX16vZkJ
         6eYejSbGtNPPQwThfD0lAamBcdiw5h+dhzXo6F4UJU4D4yOagUkiX84Pnbk/2W4WOmQf
         wre12ijqflwQ0uexs9jgHFFPoIxUjtI+Qi2Z2laB7lLU0MRGBHOaSdI1h4mqCJAsTqEr
         lvsQ==
X-Forwarded-Encrypted: i=1; AL+hErFSo5nCuf0SSrp8Hzg1YOiwiTYc6UbI24dnwSXuyal5QBlPL0NxFY9TvK1N304FRvqGHDo7yKUonScSUcbs@vger.kernel.org
X-Gm-Message-State: AB4q+uGqhZjtWzysn/kG3nXO1FVLonlltPuUCYrUu0q2IZQQltMgoYMr
	7Txswt0AdnW2FBB8dBkf/1nFgLJ1Loxr4nEOWKzI2p0JZdQsbUcbH4X7
X-Gm-Gg: AZFdTZeVTWieGNeN4K/SKqO9Td9TGGEJKVLYlP1UvZ94P1VFVN1S6E7Qs0+AnmC4S0L
	J7xHjvpBMtk9HfQ+vW2u9HxW4UcyBIYHzpMaBC0ivec0rB3LmM9lOEXK5LFphrL2w5nMjozb2Ey
	yyn/W21kFteWjsD9bxD0KN1KICG8JnNiEKOlJASqfy3X0yP+LtxWhw5eVv4tUuwihPhu28ak4yc
	lcdFByGojirCFJBonrsvBDZGpJml6vfmnT5A0DTyXilQwvGkVOS5suSn5agJmQL0d8G1Y5dBBV3
	QCHhwxnKSN/vF8S8ciM4cndJmfAuXgsPazyyzdmNrnD9GXv8AuZhYMXDMJ2XDgKv4Vcmaaak5R6
	c5FV5lqGQO2KyMTNgwWY9BKCDuzYbMi7r73cAqvEfL2Ijw9XGTE69+vRmZrVNMzYzTIKdVjAXud
	zCvWY0BCDBnStyyR+3ttGoSZYB1XtARXyDq2MMTc+/XAmg/CQdu3F3a6lgwouvIPSEhhoR7D3Gz
	FX3GmVkcYwzxhDBLSffjMjrkEQTl9/2hE6SrwFYIGinsjSnpLTTsKu20rysO506DeDBS+Hcz2yg
	3D0cueC6v36B4xiuhSoN2ciGf1WMBjyU/a9Xt4RpHOp3xFbO9rXBAuBvMA1+cIkaqod3EBCKC6x
	NKYHumAJlaueoEA==
X-Received: by 2002:a05:7300:578b:b0:38a:8823:f54b with SMTP id 5a478bee46e88-38b277d112fmr14673526eec.30.1798165215484;
        Thu, 24 Dec 2026 18:20:15 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:7dbd:9648:a47:5f94])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm62433701c88.11.2026.12.24.18.20.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:20:14 -0800 (PST)
Date: Thu, 24 Dec 2026 18:20:14 -0800
Message-ID: <a756e6e6795591a589584304dfa8ba9f@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-kernel@vger.kernel.org,
	Abel Vesa <abelvesa@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	phone-devel@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Guido Günther <agx@sigxcpu.org>
Subject: Re: [PATCH RFC 0/3] Input - Tap to wake for FT5452
In-Reply-To: <3e1eeb64-5db2-4c68-afdc-1c4992a08124@ixit.cz>
References: <20261104-ft5x06-double-tap-v1-0-5a1bd80449cc@ixit.cz> <3e1eeb64-5db2-4c68-afdc-1c4992a08124@ixit.cz>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi David,

On Fri, Dec 04, 2026 at 11:12:08AM +0100, David Heidelberg wrote:
> On 04/11/2026 13:54, David Heidelberg via B4 Relay wrote:
> > Sending RFC just to validate if this would be the correct approach to
> > implementing the tap toi wake functionality
> > 
> > I've tested this patch, it does wake up the phone.
> > The second assessment is let device shell to react to double-tap input
> > device when phone is only in screen-off mode, thus the second input
> > device to bind to (when touchscreen is in the runtime sleep).
>
> Hello Dmitry,
>
> would you like implementation tap to wake like this or should I figure out 
> something else, or do you have a better approach on your mind?
>
> Your decision early would help, as for full testing is better when compositors 
> can handle this scenario with two input devices (when screen is off, but 
> touchscreen is not suspended yet and need to show unlock screen after double 
> tap, for example).

Sorry for the late reply. I think we should keep these two problems
separate instead of adding a second gesture input device and overloading
close(). When the screen is off while the AP is awake, the AP can
already recognize double-tap or other gestures from normal touch input
and decide what to do.

For waking from system suspend, we do not need to synthesize KEY_WAKEUP,
which also fails if the wake IRQ tries to read gesture registers before
the I2C bus resumes. Standard PM wakeup signaling via
/sys/class/wakeup/, like ChromeOS powerd uses, lets userspace decide
whether that wakeup source should turn the display on or keep it off.

What we do need is a way to tell the controller which gestures should
wake the system when device_may_wakeup() is enabled. If DT maintainers
are OK with describing this in DTS (similar to wakeup-event-action
in gpio-keys), a flat property in touchscreen.yaml such as
"wakeup-gestures" parsed via device_property_*() is cleaner than
event-* child nodes with linux,code and works for ACPI too. Otherwise we
can expose it via sysfs for userspace to configure. When unset,
edt-ft5x06 keeps its current wake-on-any-touch behavior.

Thanks.

-- 
Dmitry
