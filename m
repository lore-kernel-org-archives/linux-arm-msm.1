Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501483;
	b=g4h0CdX0HAo25o6FH09HniJskhcC2b9qHBOensL1obBWsNBaEPhIsYeVBMPKPZ2Fckiq
	 /zsQllHjZoX8qdcgTLxN53Syynbr/YIoK2rMnYNFSs7wW8Ep1G5UB+YySk6prW2cJLbY6
	 Fnwj6SSZduE5D1HV9ZGiSbTC/m9XCWaIYdYM8R0JN74S6nB7sLuxzJHeRDfWqzqmISSNh
	 PNnWJbe34vYXVkLDM6lO4jUv+LJfNx9/aF0WlIoPle3c4/B74SqfV9kEWkK2IJe4895mu
	 kgcL847t8V4EJfRko1uweg/AS8df3Gh86ga4go7DGoKxvFmH6Aw48qhlB6ccA/T+PUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PRyJosDfk1zyxGNjlCubfuSsFPqwn+hLC6BwrvLWYPM=;
	b=d2wKjUMtYw4Asbo4fG53RcsHD6RiQMe2ui6W7LqHLF7iLg/yCViDKv0Bwt/NVefNWMbg
	 +1jKDVCA9QcuuRctG5GMKCxsDd+OQTe8Bl3bi/NM75mcAZLA2HlDMZuiN+q8tIgXBXPV5
	 0ia+rK5keAuCrQhijL9Jj6aCag2eUI/ViB0p3OAJ4KLVPC1Qsaor25xaz19xRitVbFetJ
	 sYqD4XUnnWyx0uJ+QZNBh7OgLsxDL91ldMfOR9e3GrSwO83/ZQRJMm1aZcuiGJIItp/cp
	 5hnXER1PkLisglSOQQeLz1DTW18CXxYWXOc6CSxDgfs0epxN6ed1RbkazT+C+X6yljw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JYWDwo+m;
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF085606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF085606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JYWDwo+m
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c565c047fcso981e87.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 01:58:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501481; x=1798106281; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PRyJosDfk1zyxGNjlCubfuSsFPqwn+hLC6BwrvLWYPM=;
        b=JYWDwo+mKTCb9dlhzTKLD2ihf+O4lu3KPvG6YiBKdrqVviQoUgKbZ4Zq/2M4Y9qb+x
         zudbO217FOshoepcyWIxN7UEJKeivIraxFrbMugp+dP/aaaKJ6HUWSRj7ZC9BZ7CZaXv
         OMBhwqAUsICfB7m6+gUaWGk9V6EK6akuFHDQ870dFw1LHBciy2lQRj9X/Zt+lsCzje7N
         DnkDlhSI1v4EeUasNNOSTSV/je4rSjjyQL06iRQ40EUMU/ogHEZ1E/bjiad8ZX7eEJLu
         FNPfXp3HbUwAC3kMcxqmHwW4bUyW1mHiQhL+qNQtHqfKMZK+TiaBr1EuSYjNDCNNeyaY
         06Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501481; x=1798106281;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PRyJosDfk1zyxGNjlCubfuSsFPqwn+hLC6BwrvLWYPM=;
        b=sgRrRW0QXFmyGtvzJ2f++9w8Pdf9g4zFKMXfZIbgGQ6bAKLAWJ5VOl+lu+diGj4mWk
         7UBJMrwD/iAhdeA2Y1yL2F/n6/ZokK23pYiZmTDg0ZOimeuIPo1igGLktOSY3kfZXxh3
         MV2cvvL4+nFOO07ZuA2y6ehHiz5XU6aZyJgCt+SqXOOCHT2iArtSR+SNU7uES5GO5qor
         rT1CN2SHyW/n8iTvCgvm4k0VvTJYxrioRU+59vIyd52ti82Z4FVr0H/+WLg5Yux1yiTV
         HEl8zuKf+0fwm5v17RSZplNrjoki9R+XEniyfQjt7ci7/Cs+4xBuTKQZaIQ7AUROShCs
         BVKQ==
X-Forwarded-Encrypted: i=1; AL+hErEORNcKy02Y6Rih8bK7Tf3e976z5gj0RKRbuRrqTYBGLIGTTXnk7vnadQzdBIOxgrLS4tU8blNriB7V010k@vger.kernel.org
X-Gm-Message-State: AB4q+uFKNahSZ5V3XO4/UtHTx89EnaVAlnerF0VUFjT4xsvT8t1cAJdr
	+vjL+JNdqAGVQNHWpfJ4JDsyNTaWOI2MWE2DBfSmFib1+4nAVMLg+xuS
X-Gm-Gg: AZFdTZfLeqd9WI5h5sNEhDy7io3Ldi8HFt2tu+ZfOA0t81XqG3rLRmaJwKCkwlOuYYT
	X/AA2cxh6Epr7KyBQ9DwdqDwygqkkgo9p31mA3kpKzNxUDsT1rUz932IBslZftCExgVvhEQgBga
	/v2IXdtU4aKe4TCdatGrG66Va2qlfePSuSQ/lGkotKEkxIdoxV3HXqs1GH2J97B0Nym7/hRLGiQ
	E+h+1tFBlEGEL83TeWjYk+o8GCRo7JD2NjujgbIIzOM9QIs8oMoDjCzrftfr5yuUO5Jld6ftZJY
	q3T93AlmxYPOPNn4o7XthLtr5QUa1+MgVhsvY9udZMxMDTqeJYiLkhWElGt1zMaGAGJhoUuG1FM
	VClvgFdNW6AJuXPJL9gW+l3KYDJK+Lcm2E31xGKy726LvyrRXSZ8EHWuSHtuy+StJB6j8wHqOgE
	AfoAiZXrANhITJVMNoCrgngWUMdbFqsB2XdW6nm9lZObPAK1MjMbW4UuhvXml0Zg3CS0yvhxYdI
	zdRqcZX/b600tqQLTmYX2rO+/46omNA8O138r9/AIbCtFgGCbB37N1/cld434jHRS1wg16BZode
	vGHmhyycf/vJexM30xJ5fo9alH5AuCHvRv7tZXk6twygsqdA+WFPl9sGuAR8jFYhZ1ZsTas9Afk
	mgZhemC0mQnP5T4VNTsyWeg5phaPOMJ1ypq+CKtMxUzTK5M/golOyX28WjC0c1hqD38iSRWdx3x
	tY434fs6QZWgHjG5voiZJyfv0HQchSVeWQUMuM4H7txzaKN12Ikz1f
X-Received: by 2002:a05:6512:6192:b0:5c3:9bb4:a30e with SMTP id 2adb3069b0e04-5c55b02da5dmr349926e87.56.1797501480702;
        Thu, 17 Dec 2026 01:58:00 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272337sm1679606e87.12.2026.12.17.01.57.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:57:59 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-remoteproc@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] rpmsg: glink: set up the endpoint before sending the open-ack
Date: Thu, 17 Dec 2026 11:57:49 +0200
Message-ID: <20261217095749.930954-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203170512.3597156-1-gabin278@gmail.com>
References: <20261203170512.3597156-1-gabin278@gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Gentle ping. The qrtr-smd patch for the same problem was applied to
net-next today:
https://lore.kernel.org/r/d3c4d1ef-e142-4e49-94c4-58f9faf7f63e@redhat.com/

This patch closes the other window, where GLINK drops the packet before
the endpoint callback is set.
