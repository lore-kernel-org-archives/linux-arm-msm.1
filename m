Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966122;
	b=CpKWGaJ+uo90vUBo7lh2uPv2Za/2yICpMed9VmnTc9x/REahMAvlR6XZmVLWoNVzI5xs
	 fvxpJedy2CGr8kGU9adB1NIMDSSsoL9aJCgbc3/cYdlSuB8kCX8Tv0Laed/kn290ydJUh
	 uUYua4JsCZlALuHDS443qFBDpAZAdP6VXGEn6aNzLVB0CtDkHvO7bDlGm5Aj+mmcEyIFO
	 vY6XloPeBYLgY4FUIX6X2nwz0qDTaQV/S/PV9O4nPZ1Ti2/tdme/1VIDgPzvEOfQlOrrm
	 u8FBEu85oVMHyxBKqMxEGyEWOa+8BC+oofDiz0RtLFYxGqZhnVMrryfUYMkYZ02N+MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=taNOoqX/RWr3vlAYFJVisdMlGrfx8R6gVbzR6ksALmg=;
	b=AMdWUxti2UOym+gtYMvWlLI/FLWXiCysN3iL2vMcfgaVg5hWqvRC8zIAB6YCVYTta6UG
	 ZyscWtRNp2OyVANkOQx1v+kRtNRpYe9WwVNsgnhzsOxayLmhsw7h4mmjg9SL4c8OSvc/j
	 7dF3xACfAjofsQaiAc3eNp5Lu8qvp2Avr1gWyuS5+T3Q7eOwjeLodoYzALa6mK6NyZ17L
	 iOe4Yj/Qsr6kFhabM/tYiNy70GD9e4cWxVH+AsztcLdTKve8xvNJ6+pjquaBPJROeO+XG
	 iLC9EGkOTXY7o6iBtdCBFBZuOn7LFb4vRKiWfeg9RBR2Yy44MSwcn+RK1ewLWtr8uJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b="wtJKjv/N";
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3698B606A336
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 19:02:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3698B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=wtJKjv/N
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-85a5455bd3cso645536a34.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 11:02:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797966120; x=1798570920; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=taNOoqX/RWr3vlAYFJVisdMlGrfx8R6gVbzR6ksALmg=;
        b=wtJKjv/NlRghtughaEIwc25dJsSe95o3UhlFQ3g8xpQoM828XHXuStBP3yreM5oTKH
         MC+DOpOG+0Az5Z0tC5qBhKi7sG1s2rKV92DjwHa4kQsHe3Z1mCZiUKV97D9INd22JaSf
         dEUqHv0+uGXD/ZhrJ19DA2SEimW3ZYUjIQpxbOi4kCtGXtq6ZjZVnsjIGZaldordHkJM
         vkMD7oomxBSDM6eaT6RZHXadoPHoiSbK4BIgQtd0A0SNNRemRVP1xMD18Lv6+jXs6/0a
         AFPntVE22CpfqJh/aUUL6QkZDnKkl9E+Vdx3AS3G5YkkKOWNabVl9b+k6FOSBWMMyRnU
         Dubw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966120; x=1798570920;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=taNOoqX/RWr3vlAYFJVisdMlGrfx8R6gVbzR6ksALmg=;
        b=i1CcbPYDaV4mlP2jcGw182LRakCsWPi83tpDmX4eMzmrvAq1mXF15M02TV8jSGrW1T
         r5tRi/805nvNCDmwt/rxk725NTCbdRFtCYNee/pPEZd0FZ7osDu7LYeNe5bpysNUh3X7
         f7cfu0gtnBNGd84DztZKROUH30HAml2vszNwuX/D3I3ol5c+hhmYFj2jdXAC0TDMhwQ9
         HC6rmK5zX0dZbxQw8K0JjsrbOA8tnH3ic3DCUi1c1tB3ta8vITdlkwiJqDw01sedwceJ
         f7gfiAhcyv0I9PNjPKI28vf/OsXBL4bHDcmmEnh1LPeDFdPDPIKeGtCMdjJXFxvlkUEy
         m0/A==
X-Forwarded-Encrypted: i=1; AL+hErE1R25Og1wLO6ERD9j+4Y+fW/b3rOiUH7hzQ0pTSzSyzg68QdKy5OGZnNZXs7PX11euQdyug+IycGRF5yuE@vger.kernel.org
X-Gm-Message-State: AB4q+uGgkTX9EGnez4GY4zHT+aiIdmPTzOoxZTq3Is1UHmXlJEO0Fvzv
	o1LAgQ7cJO9QvXa4n5sC2i7mhzM360nD+fTpbeczMLYbFlSCujYkraz7Qo8F9YWRoQk=
X-Gm-Gg: AZFdTZfk5QwECocKYeGW6/hu0QSFn3IhQahtums1h5Xnkmfr3TvLnwSkMDj/DmiZ2ZB
	NTGojoU2o/kmYP/6r0J1ItcKNyS7h010twEw4kRjnQSSbVzer/WL8bgtWi0AA4LCN2Mi/hVOj/U
	kWzKZhEPmfXBoTnBCW3rKiatnRvtpIGsSxBG+Sh0GoHRMsEcyU8WMGmhus5/WxlcUucwbDMR5H4
	alae7sPHxiaJyfjzmy6NaWnTOBJLvc15oTXRO/p1Bvh1JRlPWmtFGGVl3pVCODsNdke8H4Gqy8i
	6ZE65hEld02Sr67d/Fv3qJ+OudRzPslipLkkCoe0iCfVO9hZ1vLp+MKCfut3psz2s5/6ez8ctbL
	pRyoxHbaYfNSU/eqPQ8ej4CZXmMweCEHAp88F8avOSHNXvKRdIxN7cu9Fxi9OzZ92Doh+OegPzk
	cKnMD1avqV10IDC6kv4r48fzpAph1bKhSsTquDtIOcE+/t3S84DiJqGO+sf00Vjos3YEhHIztNJ
	/uWhAuX1Va3q7nlCLDl2w7ln5CMZHvEDLz5+5ROblcJziFfATks6ipEz01EEP9OqRSDcaBsp8eh
	44Zbeppe68flfF5zVdvSr8KuKUs/9FLUrCkAJeHzgMCjsWrDKYQuVQ==
X-Received: by 2002:a05:6830:44a6:b0:866:592c:7a3a with SMTP id 46e09a7af769-8668406f906mr2482535a34.30.1797966119884;
        Tue, 22 Dec 2026 11:01:59 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866540e8e91sm10921420a34.23.2026.12.22.11.01.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 11:01:59 -0800 (PST)
Message-ID: <67dc7ec5-971d-4903-96ac-069a0b9e2afa@riscstar.com>
Date: Tue, 22 Dec 2026 13:01:57 -0600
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
Subject: Re: [PATCH v7 3/4] clk: toshiba: introduce a TC9564 clock driver
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 p.zabel@pengutronix.de, andersson@kernel.org, konradybcio@kernel.org,
 abelvesa@kernel.org, arnd@arndb.de, gregkh@linuxfoundation.org,
 daniel@riscstar.com, mohd.anwar@oss.qualcomm.com,
 lorenzo.bianconi@oss.qualcomm.com, fabrice.gasnier@foss.st.com,
 alexandre.torgue@foss.st.com, marex@nabladev.com,
 changhuang.liang@starfivetech.com, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261209141839.1235590-1-elder@riscstar.com>
 <20261209141839.1235590-4-elder@riscstar.com>
 <CAMuHMdX0DyAONBXUL1id6cLa59k7=hNi-eWZTAAPtjzsKq9KZg@mail.gmail.com>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <CAMuHMdX0DyAONBXUL1id6cLa59k7=hNi-eWZTAAPtjzsKq9KZg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/15/26 11:53 AM, Geert Uytterhoeven wrote:
> Hi Alex,
> 
> On Wed, 9 Dec 2026 at 15:18, Alex Elder <elder@riscstar.com> wrote:
>> Define a new platform driver that manages clocks implemented by the
>> Toshiba TC9564 SoC.  There are 21 gate clocks that can be enabled
>> and disabled, but currently only the clocks that are (or will soon be)
>> used are defined to be controllable.  The I2C and PCIE clocks marked
>> as CRITICAL to prevent their state from ever changing.
>>
>> Two registers in an MMIO region manage the state of the clocks.  The
>> region is provided via a BAR on one of the PCI functions embedded in
>> the TC9564 SoC.
>>
>> This driver creates an auxiliary device responsible for managing the
>> reset controller implemented within the SoC.  Definitions found in
>> <linux/soc/qcom/tc9563.h> specify the interface between this driver
>> and the reset auxiliary driver.
>>
>> Co-developed-by: Daniel Thompson <daniel@riscstar.com>
>> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
>> Signed-off-by: Alex Elder <elder@riscstar.com>
> 
> Thanks for your patch!
> 
>> --- a/drivers/clk/Kconfig
>> +++ b/drivers/clk/Kconfig
>> @@ -186,6 +186,16 @@ config COMMON_CLK_CDCE706
>>          help
>>            This driver supports TI CDCE706 programmable 3-PLL clock synthesizer.
>>
>> +config COMMON_CLK_TC9564
>> +       tristate "Toshiba TC9564 clock support"
>> +       select AUXILIARY_BUS
>> +       imply RESET_TC9564
>> +       help
>> +         This enables support for the clock controller embedded in the
>> +         Toshiba TC9564 SoC.  It is also required to support the embedded
>> +         reset device, which is represented as an auxiliary device created
>> +         by the clock controller driver.
>> +
>>   config COMMON_CLK_TPS68470
>>          tristate "Clock Driver for TI TPS68470 PMIC"
>>          depends on I2C
> 
>> --- a/drivers/misc/Kconfig
>> +++ b/drivers/misc/Kconfig
>> @@ -574,6 +574,7 @@ config TC9564_PCI
>>          tristate "Toshiba TC9564 PCI function support"
>>          depends on PCI_DYNAMIC_OF_NODES
>>          depends on PCI_QUIRKS
>> +       imply COMMON_CLK_TC9564
> 
> This conflicts with commit 50116671ec4397e3 ("irqchip: Introduce
> TC9564 SoC MSIGEN support") in irqchip/irq/drivers, which already added
> "imply TC9564_MSIGEN".

Yes, that's bound to be a problem because several drivers
are going to use "imply" in this way.

> 
>>          default m
>>          help
>>            This enables support for two PCI functions implemented by the
> 
> Surely all these TC9564 Kconfig symbols (TC9564_MSIGEN, TC9564_PCI,
> COMMON_CLK_TC9564, RESET_TC9564, ...) should depend on some common
> gatekeeper symbol, so people who configure a kernel without TC9564
> support aren't faced with a bunch of question about it?

Yes, that's really the intention, and TC9564_PCI is meant to
be that gatekeeper symbol.  Others are meant to be buildable
separately, but they're only supposed to be enabled normally
when TC9564_PCI is enabled (via imply).

> Perhaps TC9564_PCI can be that gatekeeper?
> As that symbol already implies the other symbols, perhaps the other
> symbols can just be made visible depending on COMPILE_TEST?

Yes, that's exactly what we were aiming for.

What I can do is just *not* update drivers/misc/Kconfig in
these series, and after everything is accepted, send a
patch to add all the "imply" lines to TC9564_PCI at once.
Sort of like devicetree changes.

Is there a better way to handle this that I'm just not
thinking of?  If not I'll just do what I describe in the
previous paragraph.

Thanks a lot.

					-Alex

> 
> Thanks!
> 
> Gr{oetje,eeting}s,
> 
>                          Geert
> 

