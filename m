Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315351;
	b=RJ/U3eSJgMNcWiL7x8vQBg9f29MpjAfLKiu6LzaBWwYOdgQnHVpOrKu7uKYS+0RQcIc/
	 iRk7CKp2pwnfW7VWE37bIpnDnzigQx2BeFOJWvw8Rt9TOVhdt7baFAsQIezoLW7OoyfOL
	 rhlyYK7RYF7wmcr9oKh3fl6BXEI46TKKUxLBVxPr2pQNENifAgOuwJmBor9nt9887NyiP
	 hcJL7ha+1ZQig3W640OUF890yHqRJY6iocDqfFk/TjnNe5mPyFF2WP0gxzy8PnNuACbsR
	 Ht5l+jp0+t8DeQHWUqwpsjlC1WOTnad4lNr7EVetB+lCiPx015uX6MrcnbN6cOoZHag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=CEKwoUlDo74zvlWeyC+2Mn6N1lqv2MYXZUsUUsgJtuQ=;
	b=SFBg+6Ew8sVAB0su2qQaNCtXQ7Pg7oPs2CJfQROq1S71fVj1mpyk5BUyDSAXj1EQpUQe
	 ZaODEXXy4OTXDIRb0yWkvup/WAvcv9NFm6OkLPWrn8W2QDmkbYeyPXQmF5oesDHPcYk8P
	 vZyypfMAn+8gYD1yuMPu9hdCdneM6AmPZclT3wVEqknpPLP3jGcTFqs3tirVRO0y3gsGC
	 XL1BplY4wVqsqJL1CmTGiNjM1urkOpjHWSjQNa4O+NKJuF/AGh30EIDMnwE9+TNr6TUdh
	 atZwwgtdEK1xIDd79hdCV/tAmxDHl/exXC4JP3/FwiyhzNGzyhRozicXrX9Wa/8XMzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=pc7lL3Nk;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9F3E606A33B
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 16:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9F3E606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=pc7lL3Nk
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-702fd86d674so9981123eaf.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 08:29:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796315350; x=1796920150; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CEKwoUlDo74zvlWeyC+2Mn6N1lqv2MYXZUsUUsgJtuQ=;
        b=pc7lL3NkU5dRwlpdMfpjY6nGL/vfNbAAmP+WSHhQFozyjbCDPs3V4p4oeLnRticyS2
         o/QWwC03wj7+pef/cDJCZUqWmb6zAA3VKlz2vZTNpJgcz4E7h8ndvBGc09LTb9SL/svn
         z+Y5RtwRKugFgLtQdsMOoqdWi2gf7rai4EUSOKfGMWFFd8xDz7rj2GMglysO6o1os+mf
         uxXkrpTDdbCr1ODuRo0KA1+5upI/7Ra8qDrWTCmkTEATUCoFpUzm70IeN+nwnhqSSeNh
         iqThfGTixIdBcqeLdOmKw5H1LZLo7tRLQ3l3/2sc17lkFFNoxoUwNIHeOiOnMQg2OAvY
         rGXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315350; x=1796920150;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CEKwoUlDo74zvlWeyC+2Mn6N1lqv2MYXZUsUUsgJtuQ=;
        b=iWmcIVg6UyhFYccbU/SMipAypBAmaxSWjmQqaVid+lI/VY0HpyrpIG/zpy8FIX+RGz
         7hJ7BRobgMEyEgegz3eVDg+Yb21nvsjxyGRJ6mMLNnE5a1GWTIAdUdB25r3T7bkqOc+i
         iOQgkf9SpvuRb0rb9ySATIWB8qJWiZPMyMj0xfrp1okWL8gT69nxqZicXNWieduiMHpY
         PpuXAcK4y3Z0V4faRyyhMULfkBCUH7PcAxd+ExdlFYhz8sxk6+hm9YPdXPaUyU/sJh2Z
         41iwPWFGYnFBpiajzUore0wL1VpJ/qEvO0AB0pq60V5V2SaITCM39si2v/pUEMMtoYe2
         X3fA==
X-Forwarded-Encrypted: i=1; AL+hErHDdSH1oyciHBdboA9RrDsT6tMRQwtipFMk+fa93d+IzeotDHRs26Y864N80KsMJ7bkhG1f/tV0S0YzMopG@vger.kernel.org
X-Gm-Message-State: APuU4Z9k/ogjjnUzaVF/2TT4X+wf7mg2chmuj8OJBR5iej9B3/B65vWz
	bXxPCE9hGc5aZDCTBd8Ek7kpw20NKj6BfBbviwR7nVhtxWCmYbgWFrVcX+32NFxgG0k=
X-Gm-Gg: AZFdTZfOkG2t9fB1ZS7OZCeNtjj4ME/RFNT3L+b+IcFC3yaM06kSpIw4FaLiY9BK9Rb
	D8V7qUZFKUoFkH0Yh1WCOCx3mCqI6v7f1JA/+6OvlaK/Ybutg/wiwocawCUuBAYjCLWDtzyjxGl
	+SGu5l6NRZjtQ4gJ4eFlTN5CueY0JT0tNbS8iIrcITEhmHdIB87N7A7lrHW8lIU7yh+/9iWfoOH
	83i/rzZxS3P7uMDHM0CM6Eah/3Mfva3bXmNBW3odMPF5JWYqvgE7SUbn2YJGMwhcgfbUCiqRM0s
	rzF+h/1yvHREDX5eMbhOH8ljNQgNMxvwGbunPkiTuznVbciGP85qIi+iBbxKm7E1Jz8+wS1P9Wk
	cQA2T4YOhniv/KDMe6G/QLgZk7oohznDuCteni43sf1P4uq2ffNTKCBpy+Hb9w2cofuyWoJNYid
	EIEkbJ92BGjIwE2nQllFA+mb5AHFHW/3GtV3InsbDorYNXk+7AZL2deRfzSXrGsXae2GLzWUpGs
	9ztpP9KUqaR6meiWAQYOlYcFfqvZZ9leMTVhwqCcJDBaF/eX7RTPURjmED2Mo73UFnaELZnkiav
	wbgPwLR8C0BCpvF5GLIXIKc9DYvygyE=
X-Received: by 2002:a05:6820:618:b0:71b:436b:6f91 with SMTP id 006d021491bc7-71b47fed4bfmr34076560eaf.40.1796315349927;
        Thu, 03 Dec 2026 08:29:09 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef0ce888sm37222eaf.4.2026.12.03.08.29.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 08:29:09 -0800 (PST)
Message-ID: <e224d6fb-2d42-48b4-9a89-6986bc20dd52@riscstar.com>
Date: Thu, 3 Dec 2026 10:29:08 -0600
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
Subject: Re: [PATCH v4 3/4] reset: toshiba: introduce a TC9564 reset driver
To: Jerome Brunet <jbrunet@baylibre.com>,
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
 arnd@arndb.de, gregkh@linuxfoundation.org, daniel@riscstar.com,
 mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
 fabrice.gasnier@foss.st.com, alexandre.torgue@foss.st.com,
 marex@nabladev.com, changhuang.liang@starfivetech.com,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261201160810.2422466-1-elder@riscstar.com>
 <20261201160810.2422466-4-elder@riscstar.com>
 <177dec54772e01a5ee48feaf27fc600f7fd4708d.camel@pengutronix.de>
 <179630588443.3767986.11954138491151588195.b4-reply@b4>
 <c81b6076e3c9db151c033850df90dbdace78507a.camel@pengutronix.de>
 <179631471105.3767986.8257648807787287380.b4-reply@b4>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <179631471105.3767986.8257648807787287380.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/3/26 10:18 AM, Jerome Brunet wrote:
>> If you're fine with this, I won't object. I just got triggered by the
>> optics of a "reset:" patch touching drivers/clk/Kconfig. Because of the
>> shared dependency on patch 1, I expect this patch to go through the
>> clock tree anyway.
> The reset patch shouldn't have touched the clock part, if the order
> had be been right, as I pointed on the cover 😉

I will send the reset driver before the clock driver.
The Kconfig for the reset (RESET_TC9564) will select
AUXILIARY_BUS but will say nothing about the clock
driver Kconfig symbol (COMMON_CLK_TC9564).

The clock driver will follow the reset driver, and its
Kconfig will also select AUXILIARY_BUS, and will
*imply* RESET_TC9564.

That's how I understand what you prefer; if I'm
misunderstanding, please correct me.

Thank you for your quick responses.

					-Alex
