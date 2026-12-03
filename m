Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313577;
	b=X/+wJN+6BR77eKs3bp2MeK0EWY5/ov22ueL3E+b9nmTtdSoBxM8VbyovfEkiU7Wv+LqB
	 Ngo2xWfRu7Zn4M5MfnSaxbxxnD4qe9+8+o/GV73S4AgMZ98DlJ50COjgD8GnLfZxAg3k1
	 /RlwKI3O/p4WnAIld6+xgbhbJDGQvPG2waDFDB0p3YxVHj0PoHV1QQMuThZwMqyapoL9S
	 zN+pP4occZFljNwq65dsY4brFmVjK+xvx3mW6qnJ6M4oA0Izpz0nX0mx+zRBwf5jKfesV
	 820PV/Nk6pmjN1J+XlglcZe01UkSurFzkelyJlCtfAjWWRps65f7f+c7oZRRUY7zG+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=KHPXOqy0r60IjBdv1Oca7co6zFFckV+iCVuhMRfZEZI=;
	b=iJpe5QqkwqeXqMEQbpv4+nSKQueQigeFjtUcNFo9y7iMNOj5jLYSZ6xKg60V/wX2CpgR
	 Bxm7fE0OsmoYouV+gp0jNcTGbf1yOu2AwjGfVw50x6vHUwj5E2GpXUAQ4GByMRgHFM1p7
	 j2HoFXmP6AmtpBzpvhqR5eBghABX+aBOWUnRn2FMlkn/Gw5pbAEr3YiZ4asEehz7m0l5s
	 kzI0nRNPOmiFccJuBt318wwGGYIQh7Oxn8785WGLi9+thH6s/5lTuIGFH4LnxKSc5funf
	 jn0476ImzZVqKmTcOJyY1L3bOZkNAtiOKH0RIWVvbJ12mzN0Y/fzElpKRCztFVg5gNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=si7Zf5bO;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3544C606A68D
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 15:59:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3544C606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=si7Zf5bO
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-862b3a39d0dso3128a34.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 07:59:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796313576; x=1796918376; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KHPXOqy0r60IjBdv1Oca7co6zFFckV+iCVuhMRfZEZI=;
        b=si7Zf5bOlKx3DIuWzurlrDT7mWYJpfDu3vqGtsFX0eezSLMjiQn8bwtuVUDqNwHULF
         K+z7GK1D7V9gEK7acfZ7mAhJp81LVgpsirQZWdoP5svg3Ci5KtSgEdvtjO2u6+ITMVjP
         6a3XyfnJQM5PD/MWq/70IkXl5xqcMkie1SiEjuskCN2PHyCblwgX3VA65s3Ah1zbw5ug
         Gv/228lGLscxB3QkxLzZ9rusUMyFUOTK5nc8wSczfME5VcLiGjSWxNoO4xCDFm9sQTNS
         nt0X7AOJ8G81mtcLyQRCc8pOpsDOZut0IRn3dAnT/WGe2KMy21hpndiMwbUUkHgh1q6q
         rmJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313576; x=1796918376;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KHPXOqy0r60IjBdv1Oca7co6zFFckV+iCVuhMRfZEZI=;
        b=VKDzkZKenSvfTLwuPSJM1VqzHQo/LVB4BPWcsMq+YOAgJM0nrqmMiFMkvZ3wF8xopn
         ayJCCwcDgTK1L9MJV7uAwJPb9J2usjgazoJzI0Erxdg8jcmVX6e4+Hs0fz8pVOcJax84
         ucSoN9s7TLUj4eBGGFZCeTK5c5htq661kHjbQc29hD54Z89LaWykozDaIitIajmyje/U
         bY4LG8pDZqMGdGGJCVP9LNv1Ysschq2LQwxNG6SCmC4u9dAHuwAWgReN78UmsTU3zCtu
         a2QYySbAy7pYX37MlL9Qr8+JcLcekii5ERnjmxTgY+9X7VBrKbch8UUlzXTYjR4Jf2CS
         sZpw==
X-Forwarded-Encrypted: i=1; AL+hErGySfHubslh/8wWKVREE3unrPndSVzN+vAhYzTBLscn9bYK0N7Zf4b2wxIbWh8Z4Uz8xRPJFo7jzC+88CiX@vger.kernel.org
X-Gm-Message-State: APuU4Z879JL5bTaPA0NvIj7ffu1QhWcMysm1ps5p4rN+KvmZLN3hKN1B
	QsCb6IB+T/zspoDfsExRjJ2YlRp5Znrxt1je3GH8S/fR/IPYhrm0mmzQsIPNYWpTbcY=
X-Gm-Gg: AZFdTZeRE/fpypvYe7tPgRs0YWmBGoxnMEXLkOdSniVSBYZ8I2jOW4Sm96fIj1blP/F
	2o5D0v3sjU9BW1F80AMy6vRkjKdulKnZm0hfauMRERMu2+Q8wVgYNhIWDUIEzureXNxpZ3n9QNW
	rlx7foZffnPERDmaOjl693omUxJlz91c7xcSgrke900gSizVHsdRmqE1D45R/eciIfkhxIItjQT
	iZwK7htX/FZTr9tFJLbEoAdB0qstmmZZatQhyWeWbEvdd67XYx/l+2VpdTZYMhORlEAzgEZAmAH
	gPVRJUInQrpFSUlNSQOs12fdpbVx951wTtDpJiBzrcdirGe90M+TxrVICWcO/mE0uDGJXkQjdlT
	lDbUOavC06K1Y+NeZodjPRg0CdmYi0W8mLL636C11amM9ekPk2vkDjWOGFt1dswx0k++elWUrAq
	q/plUw9VZ8xYXKK9qvfQFT0NQaSiorIx5RBmRQXBOHGDz74ceq+5gLCLjGnGX+vGBMoe6S2NEMZ
	UL6k9Y144pB5BexK77oF50P2o72gO8Cg+AwPz3szjOO3TBJyteeBpLwagNyVGjwNLVYcwID64lg
	Men4qtl4r/irc+CxJ9i5/PeVXmvMH4E=
X-Received: by 2002:a05:6830:6e4f:b0:863:a0e2:39b2 with SMTP id 46e09a7af769-863a0e23b21mr19436797a34.3.1796313576230;
        Thu, 03 Dec 2026 07:59:36 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8639242b7eesm16687448a34.24.2026.12.03.07.59.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 07:59:35 -0800 (PST)
Message-ID: <6810ccef-042e-4e5b-a0a6-2a0696583b3a@riscstar.com>
Date: Thu, 3 Dec 2026 09:59:34 -0600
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
To: Philipp Zabel <p.zabel@pengutronix.de>,
 Jerome Brunet <jbrunet@baylibre.com>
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
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <c81b6076e3c9db151c033850df90dbdace78507a.camel@pengutronix.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 8:56 AM, Philipp Zabel wrote:
> On Do, 2026-12-03 at 14:51 +0100, Jerome Brunet wrote:
>> On 2026-12-01 18:11:39+01:00, Philipp Zabel wrote:
>>> On Di, 2026-12-01 at 10:08 -0600, Alex Elder wrote:
>>>
>>>> Define a new auxiliary device driver that manages resets implemented
>>>> by the Toshiba TC9564 SoC.  The TC9564 clock driver creates the reset
>>>> device, which will bind to this driver.
>>>>
>>>> The reset controller uses two registers to control a set of 13 resets
>>>> that can be asserted or deasserted.  Only a subset of the resets can
>>>> currently be managed.  The I2C and PCIE resets treated as CRITICAL,
>>>> meaning their state should never change (and any attempt to do so
>>>> results in a warning).
>>>>
>>>> The MMIO region containing the two control registers is mapped by
>>>> the clock controller driver, and passed via the auxiliary device's
>>>> platform data.
>>>>
>>>> The reset driver should normally be present whenever the TC9564 clock
>>>> driver is enabled, so have the COMMON_CLK_TC9564 config option *imply*
>>>> the reset driver's config option, RESET_TC9564.
>>>>
>>>> Co-developed-by: Daniel Thompson <daniel@riscstar.com>
>>>> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
>>>> Signed-off-by: Alex Elder <elder@riscstar.com>
>>>> ---
>>>> v4: - This is a new patch containing a new auxiliary driver for the
>>>>        reset device.  This code was previously included in the clock
>>>>        driver.
>>>>      - Checking for attempts to update "critical" resets is no longer
>>>>        done at assert/deassert time.  Instead, the reset controller
>>>>        defines a new fwnode_xlate callback to check it at "get" time.
>>>>      - The spinlock used to wrap read/modify/write updates to the
>>>>        reset control registers is now handled by guard().
>>>>
>>>>   MAINTAINERS                  |   1 +
>>>>   drivers/clk/Kconfig          |   1 +
>>>>   drivers/reset/Kconfig        |   7 ++
>>>>   drivers/reset/Makefile       |   1 +
>>>>   drivers/reset/reset-tc9564.c | 190 +++++++++++++++++++++++++++++++++++
>>>>   5 files changed, 200 insertions(+)
>>>>   create mode 100644 drivers/reset/reset-tc9564.c
>>>>
>>>> diff --git a/MAINTAINERS b/MAINTAINERS
>>>> index aa52ede9a1aa3..8fe319f72eace 100644
>>>> --- a/MAINTAINERS
>>>> +++ b/MAINTAINERS
>>>> @@ -28744,6 +28744,7 @@ M:	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>>>>   M:	Alex Elder <elder@kernel.org>
>>>>   M:	Daniel Thompson <danielt@kernel.org>
>>>>   S:	Maintained
>>>> +F:	drivers/reset/reset-tc9564.c
>>>>   F:	include/dt-bindings/reset/toshiba,tc9564.h
>>>>   
>>>>   TOSHIBA WMI HOTKEYS DRIVER
>>>> diff --git a/drivers/clk/Kconfig b/drivers/clk/Kconfig
>>>> index a3d89c55f17a5..c78c5a817adec 100644
>>>> --- a/drivers/clk/Kconfig
>>>> +++ b/drivers/clk/Kconfig
>>>> @@ -187,6 +187,7 @@ config COMMON_CLK_CDCE706
>>>>   
>>>>   config COMMON_CLK_TC9564
>>>>   	tristate "Toshiba TC9564 clock support"
>>>> +	imply RESET_TC9564
>>>
>>> I'd make RESET_TC9564 default COMMON_CLK_TC9564 instead.
>>
>> That was my suggestion Philipp. Both are Ok Kconfig wise
>> The idea with imply is both reference are on single side
>> Both Kconfig and driver string are on the clock side.
>>
>> With default, the Kconfig ref in in reset while aux driver
>> reference is still in clock. It feels a little less neat to me
> 
> If you're fine with this, I won't object. I just got triggered by the
> optics of a "reset:" patch touching drivers/clk/Kconfig. Because of the
> shared dependency on patch 1, I expect this patch to go through the
> clock tree anyway.

I can do it either way, but the way I currently understand
this, Jerome is suggesting using "imply" as originally done,
so that's what I plan to do.

					-Alex

> 
>> The reset needs to select the AUX BUS though
> 
> Agreed.
> 
> regards
> Philipp

