Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796562355;
	b=FNpV6qU4U6K+eNbPYSgaX9qFdzuSXPL/h/rvTok24Bx0f0O4Y5qZvZjd3gH1TtTGB5dU
	 NGPEcrSRRx1Er/i306THyicsAt1qR94bGJu50QpYZSREkzlZrsovBeyqngxx5ILtaxCvc
	 Tar4Ekn0U/vpwz8YIK1ZnUR5n2HKwK2YPZogOmKcERzMOShEgkFU2irP3ew+nRsDFpkze
	 ZbpyIbShSRz0cc1B8hGZ04Wr/TpwquWh/Xy/NRPeRNDLe2H9Cvoout/sgI0q1/Q4Vea/c
	 yl5Nc/ewId4KyUfKibKQaSSL9RPI6Zfc3WlW/FSGpdPBlE/kna65abcVt8mNphQ0Mrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796562355;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=Mx+x3nKXXNygDqeSynnMo3OF0K170QL+xApVDsrj1Xc=;
	b=KiCwpMzFEDqTztWC/GJh9KAo9fRGDdNI5dbSsUJjqCrahgxc37ZylXjud+ra9YFmgfos
	 1vXsWKrLTkDKkX3lx6ca9uX6IabmypO0C6kcqgP4/HXWhqPc0SwXLX8FKTHVxaJ8FQiFZ
	 TIIOQLYZGp90jz4xbEZVyR4QYSWbM8odn6hKXuYyYh2uyl3uAE4iHijgCKjdNElejHXyN
	 baPlipeGiVBtfbchPrlAEvXzJuyaHg/Q6ZOqSH6NKmWTCQCU7KY9utoDndvwwUCmXe/Yh
	 IzUuF+/sA/IgjZ2cTcoXADe46WTQdXtDjflZyksqjqfMQLDBr3lELDUNgtPa4DuI7TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UiRR2DgC;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAF14606A31F
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 13:05:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAF14606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UiRR2DgC
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 47C2E1A19A4;
	Sun,  6 Dec 2026 13:05:52 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 19F8F604C0;
	Sun,  6 Dec 2026 13:05:52 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4123511EA1777;
	Sun, 06 Dec 2026 14:05:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796562351; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=Mx+x3nKXXNygDqeSynnMo3OF0K170QL+xApVDsrj1Xc=;
	b=UiRR2DgCqN10dbnOllSlAOx9sm6yVbtYzNHtFXvn1Qdz2hh4j1QTrB4rPm1V9YcKBg9a/H
	IoY2vQmYe5Qi1X8MrkbXY40+CsAHwHv+EczZ/HqBp10zyTOpdp5CcXHvv9nVnNWTLDThAS
	hAGtfI8zhzB7Ef1WQs5nU1gk3a9GRKgYanF8eJx8qOR0c8pElCpMAdHdtUBDV6VYpRa319
	4mUQkYEw9Df0hc9FEJJSt4x1bHplDLrMeGZh5TEtVKMK6OobmSyPeWj+ej8VNSR7hIBFgS
	crTVJ2lZ9u1Ksin98SOVK0nZx+U9jK32AvFqVfez2LvAN1GOtAnmrI3RamjINA==
Message-ID: <dc35e7c1-6408-45e3-8355-229d515c9e27@bootlin.com>
Date: Sun, 6 Dec 2026 14:05:27 +0100
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net: stmmac: keep RXC running for atomic filter
 updates
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Russell King <linux@armlinux.org.uk>,
 "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
 Jacob Keller <jacob.e.keller@intel.com>, netdev@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261205-stmmac-keep-rxc-running-v1-1-35f8cb71cb98@oss.qualcomm.com>
 <ab898725-46fb-4793-82b5-8a9aba269910@bootlin.com>
 <axVP7a_l0kHA3ASk@lore-desk>
 <40dbae2a-5ca1-4f04-b48f-a74aeaf11ab1@bootlin.com>
 <axVV6GHVE0IyufXP@lore-desk>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <axVV6GHVE0IyufXP@lore-desk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3


>>>> That would introduce some power consumption impacts though no ?
>>>
>>> Yes, you are right. I guess this is a trade-off between correctness and
>>> simplicity of the fix.
>>> If we disable CONFIG_VLAN_8021Q (CONFIG_VLAN_8021Q=n) there are multiple spots
>>> (not just ndo_set_rx_mode_async()) where we can access sensible DMA/MAC regs
>>> while the RXC clock is gated.
>>> I drafted a possible fix in [0] but as you can see it is much more complex :)
>>>
>>> Regards,
>>> Lorenzo
>>>
>>> [0] https://github.com/LorenzoBianconi/net-next/commit/87da83ada7e971e78908ccbd5bbe104b00654124
>>
>> Quickly looking at it, it's complex but not as bad as I expected, this can be
>> a nice series on its own :)
>>
>> It's important we get this right, the RXC thing have been a never ending source
>> of problems with dwmac, and we have the plumbing in phylink to deal with that,
>> I'd be very happy with this being behind us !
>>
>> but hey we know how it goes now, 3 patches in a small series, a few sashiko replies
>> and suddently we have a 20-patches backlog...
>>
>> Do you feel like sending your more complete change ?
> 
> sure, I am fine with that. I will test it a bit more and then I will post it.
> I guess we should target net, agree?

I'm not quite sure anymore, net is overloaded and we're late in the cycle... nobody
seems to have complained about encountering actual problems with that so far, and as
there's quite some cleanup/rework involved it's likely to be a headache to backport.

But OTOH without the LLM flood I'd have sent that to net...

I'd say in doubt, go with net-next ?

Maxime

> 
> Regards,
> Lorenzo
> 
>>
>> Maxime
>>

