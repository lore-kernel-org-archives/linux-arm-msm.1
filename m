Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797999531;
	b=0HgvDk93IIyTMV34Wfv5cZcSjCK0Vg2xn70NS5odv+EXS5Vayenlup3lXbkAYsAFnLF/
	 aw8qlffdlREzgdIT1psYyduCl1Q2Rr7DRmOSUSf4MKnqf+uLlUGlhz94LZXxMmh9hGKtg
	 m5IheaRuLgUG5PmCZzI/3D7GXHW5IZ+GtQQDVzNSqKd5+bCnsWNHOl4DdZwvdDZ2/PyPD
	 66TmBVIGHp45jCtz71PX/VfxAnxQFxEOcgxaY9pM9BO3zb76Rf227sEVyHyrgvxzW6EIt
	 Z0tFiVTnvbjEpSXvJYzOHGBzuyIBErueK3Fz85FQasP1zGRdDOnwls0loLNPAe+4eog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797999531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=NCQj4UfUlVqIsixZy4XvTAzOM9cQXUrgg3nX1v7EGjM=;
	b=c2ZPaNkGHcX09crDEHXmOXE3nMyNaWQ5bEHBhAoQYa1k1AuGiQY6wPtv8F2ViCe69XIm
	 sombv8E7G1DypLD5kT5ey+FQJCx/vkATa3484tH19tiTVWxr66wzzfMnQu1psbiczqf8Y
	 LZF6JQmODuOBUvd7hcgXDD/iNnfpFRht4TV58VGQ2tfEmn4yYzGuI7kob6sageEkRIYQy
	 EKSetc9SP8n43t/TADj4J9/GtnEwwlFdZ4DaC7B0ORY5Mxgs9lw0m3jNSxqVs6eMHfF/l
	 /kkY5/sYnS8R/lsbbz5/FJ+KflAeSrSmYDsTOd6HI4Ktf/Q1+XQpYkn54L/eKCcxE9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=uWkNLPzK;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B287F606A333
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 04:18:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B287F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=uWkNLPzK
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-7321702c4f9so872814eaf.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 20:18:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797999529; x=1798604329; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NCQj4UfUlVqIsixZy4XvTAzOM9cQXUrgg3nX1v7EGjM=;
        b=uWkNLPzKUC09qTuqljdinaTYwREZpXMAzb3GDEexAhC5Zga3aQbJcUIxz8IJPmV2Ln
         Ovw82/jY87UHZHlK1IvfZQ+nppctWlcqm6KSJH8GQHsA9/eANmQpzK+2xXKCgO8TUJB/
         rt7LO/5DFsl17EyElavgrfWXRMsb4WFmIJKiWPVtI7Hw/O6HUjQGSs4/DKF5LPNlkLjK
         5IJKx26c5YPjnOVG2rPV0goCjyn7tLeRfSYBoYgip+EL/OEUaZpSYQG6iMZonIUX0JD0
         7Ebvffx/7kJlaQnvN3oVyl733EaqTTXqbjA+CdN2qIkf74xIxu/D2dqwuGlLjdGCJfrN
         45eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797999529; x=1798604329;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NCQj4UfUlVqIsixZy4XvTAzOM9cQXUrgg3nX1v7EGjM=;
        b=DW8oApt4m5iAtvQFcUVIM4KoqGDQX2gDG3vANr44+5gwEDbXSQ2oadM+7N+eAjdTgZ
         nFcLPARYLTkbqKLaltJDxd21PTdXgOUIohmaqawuMioyeYces7WHJsqdROTUpMJ8Yzhn
         JnqTw4++GdJRgkb0pEG1lNbb57psJts/S+PjaofpQAURb6uxiEBo8Ob0Ire2GTzbL+2r
         Hg7/80smSVirDXz1EhzdGGC5ptWX/OqV1zsYXBFqXGe/6az87cKhYSMSlINruc9Ku/bJ
         FTTzMYf/CR/XbR9DL5nqaIQQgfNDhT4Q5k4ffd4AfMBu6h+z9/7IQ6RkqX9CM1N0YD96
         Hadw==
X-Forwarded-Encrypted: i=1; AL+hErFFSrsVUTe6tvIgF/Qnsk2cU7Bbcec1muhqxI0ooTReMhXwAAziMR8hGfTtPUz/XukS3+me9wAXi/N4SBY5@vger.kernel.org
X-Gm-Message-State: AB4q+uE67QMn3C9K3Wx6NWqoKDUIHYTykOCTsoz4goOm8kdsXp5oEU8N
	hGlPM3yENF74L6AvljlzJXILG+zgusxNjrsOIApGA2+Z5a5bNjq/vKmnuvH/A1V7EVI=
X-Gm-Gg: AZFdTZcRMGhVI3IGfSaOL1XWQVzHE3GIhTtGIZxw81kyU7EymhhGGU9IrStRFr1RstW
	C/kysLYE/afA3QSzGueWn4LqXRP95zw+NdDWBuFJyRWY7bPbVT/ZsFTnasjLnKkr0S7jrLg5Hws
	w38gESS7qLy/zbEx99BPi6hP1acngyMR07lJubY2a/jyaaSfYYRVB/48Yva7PD4tBUTMW1VrBHr
	G8JWIKF3Hm/ZXIaI8iJyqLHWU4jBtNtLnrkmF5lpCSeS+SdQdXMyOH9s8PuoAgrC/JbcWv3e7KM
	b+oMygQftg3YIERUe2jBDV9zcXZEDy/vZhppJCk+d6lSqssReHOyb+8srGy5WW+Rhkr0E+Ah5E2
	34E++2OiJSfnCwBRzrNR+4RWYuJn4kbUFAQAxJf0S1ldPpmps4MazMPzyTdog15DaUA1Kp7pEsG
	iQBbw+RcTAgxDdQ5/bnOZYaSGl9Nm2NpCMiYAnRr+HPAh+YRsViYeRNo7Gi23lhgmPmk11qqPAg
	XRM6VOXCH9wEcpyXLFK+hC962yOyHLMrmkh74bhEUe4iaZtYXEV992aaPI6IGYn8jWC8ucUZzVh
	Qa+4Zxqw+ow3sWdTBOutiIGQAPydGWyEsfGtrnUNEX/QLKM16ndNChZC4A82LM1S7NTPHt6c9Lw
	=
X-Received: by 2002:a05:6820:f011:b0:727:5cf6:5fe0 with SMTP id 006d021491bc7-7396c4dff39mr3918796eaf.37.1797999529600;
        Tue, 22 Dec 2026 20:18:49 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5142ce364c3sm8838771fac.14.2026.12.22.20.18.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 20:18:49 -0800 (PST)
Message-ID: <082146de-421b-4a90-865d-f7f33e9b311f@riscstar.com>
Date: Tue, 22 Dec 2026 22:18:47 -0600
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
Subject: Re: [PATCH net-next v3 2/2] net: phy: qcom: qca808x: Add regulator
 management
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, hkallweit1@gmail.com, linux@armlinux.org.uk,
 daniel@riscstar.com, ansuelsmth@gmail.com, donggeunyoo.kernel@gmail.com,
 mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
 devicetree@vger.kernel.org, netdev@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
 maxime.chevallier@bootlin.com
References: <20261217001248.2558159-3-elder@riscstar.com>
 <179755494298.3147.9098095213155782489@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <179755494298.3147.9098095213155782489@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/17/26 6:49 PM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.

These reports duplicate reports from another message sent
by sashiko-bot@kernel.org.  I explained in my response to
that message how I would handle each (but I repeat briefly
below).

  
https://lore.kernel.org/all/b10cd4f5-f9a3-4c71-b59d-4285d0003252@riscstar.com/


> Critical: 0 · High: 0 · Medium: 2 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] In drivers/net/phy/qcom/qca808x.c, qca808x_power_on() turns on
>    the avdd18/vdd/vdd18/vdd125 supplies.
> - [Medium] The QCA8081 rails come up only after phylib has released the
>    PHY reset, and no reset pulse is ever issued once power is valid.
> - [Low] net: phy: qca808x: unconditional fsleep() in qca808x_power_on()
>    if !REGULATOR
> 
> --
> 
> net: phy: qcom: qca808x: Add regulator management
> 
> This patch makes qca808x_probe() turn on the optional avdd18, vdd, vdd18
> and vdd125 supplies for QCA8081, using devm_regulator_get_enable_optional().
> The regulators stay on for as long as the device is bound. If any supply
> was found, the driver waits for the reset-assert-us delay before
> returning.
> 
>> diff --git a/drivers/net/phy/qcom/qca808x.c b/drivers/net/phy/qcom/qca808x.c
>> index 59084c03e7a95..ec05b77b99542 100644
>> --- a/drivers/net/phy/qcom/qca808x.c
>> +++ b/drivers/net/phy/qcom/qca808x.c
> 
> [ ... ]
> 
>> @@ -181,15 +182,43 @@ static void qca808x_fill_possible_interfaces(struct phy_device *phydev)
>>   		__set_bit(PHY_INTERFACE_MODE_2500BASEX, possible);
>>   }
>>   
>> +static int qca808x_power_on(struct phy_device *phydev)
>> +{
>> +	static const char * const regulator_names[] = {
>> +		"avdd18", "vdd", "vdd18", "vdd125"
>> +	};
>> +	struct device *dev = &phydev->mdio.dev;
>> +	u32 count = 0;
>> +	int ret;
>> +
>> +	for (u32 i = 0; i < ARRAY_SIZE(regulator_names); i++) {
>> +		ret = devm_regulator_get_enable_optional(dev, regulator_names[i]);
>> +		if (!ret)
>> +			count++;
>> +		else if (ret != -ENODEV)
>> +			return ret;
>> +	}
> 
> [Severity: Low]
> Does count still tell us anything when CONFIG_REGULATOR is disabled?

It does not.  Adding this avoids the loop entirely:

         if (!IS_ENABLED(CONFIG_REGULATOR))
                 return 0;

> QCA808X_PHY only selects QCOM_NET_PHYLIB and does not depend on
> REGULATOR, so this file can be built with CONFIG_REGULATOR=n. In that
> configuration the inline stub of devm_regulator_get_enable_optional()
> in include/linux/regulator/consumer.h always returns 0. It never
> returns -ENODEV.
> 
> Every pass through the loop then increments count. count ends up as 4
> and the if (count) guard is always true. A kernel built that way calls
> fsleep(phydev->mdio.reset_assert_delay) on every probe, even though no
> supply was enabled. On a board that sets reset-assert-us for its reset
> line, each bind of the PHY waits that long for no reason.
> 
> The impact is only a delay at probe time. Still, the count logic relies
> on a return value that the stub does not provide. The other optional
> stubs, such as devm_regulator_get_optional(), return ERR_PTR(-ENODEV).
> 
> Should qca808x_power_on() return early when
> !IS_ENABLED(CONFIG_REGULATOR), or is there a better way to tell that a
> supply was really found and enabled?

No, I will do exactly this.

> 
> [Severity: Medium]
> Does this power the chip up with its reset line already released?
> 
> By the time qca808x_probe() runs, phylib has already deasserted reset,
> and these regulators are still off at that point:
> 
> mdio_device_register_reset()
>      gpiod_get_optional(&mdiodev->dev, "reset", GPIOD_OUT_LOW)
> phy_device_register()
>      phy_device_reset(phydev, 0)
> phy_probe()
>      phy_device_reset(phydev, 0)
>      phydev->drv->probe()
>          qca808x_probe()
>              qca808x_power_on()   <-- supplies enabled here
> 
> Later deassert calls, such as the one in phy_init_hw(), do not toggle the
> line, because mdio_device_reset() returns early:
> 
> drivers/net/phy/mdio_device.c:mdio_device_reset() {
>      ...
> 	if (mdiodev->reset_state == value)
> 		return;
>      ...
> }
> 
> On boards with a reset GPIO, the PHY therefore never gets a reset pulse
> after its supplies are stable. The reset-deassert-us delay is used up
> before the chip has power.

Two things:  We are going to delay for a fixed 23 msec period
(not the reset-deassert-us delay).  But second, we will re-assert
reset before enbling regulators, then deassert it again after
waiting for the delay (if necessary).

Note that the reset pulse could be avoided if we looked up the
resets separate from enabling them, but the logic gets overly
complicated in that case.

> 
> The reset pin is also held at its deasserted level while the chip has no
> power. The same sequence happens again on every unbind and rebind:
> phy_remove() asserts reset, devres turns the rails off, and the next
> phy_probe() deasserts reset before the rails come back.
> 
> Could reset be asserted with phy_device_reset(phydev, 1) before the
> regulators are enabled, and released with phy_device_reset(phydev, 0) once
> they have settled? at803x.c in the same directory already calls
> phy_device_reset() from driver code.
> 
>> +
>> +	if (count)
>> +		fsleep(phydev->mdio.reset_assert_delay);
> 
> [Severity: Medium]
> Is reset_assert_delay the right value to wait on here?

No, we will wait a fixed 23 msec delay instead.

> 
> That field comes from the reset-assert-us property. ethernet-phy.yaml
> describes it only as:
> 
>    Delay after the reset was asserted in microseconds. If this
>    property is missing the delay will be skipped.
> 
> Its existing user, mdio_device_reset(), uses it only for that:
> 
> 	d = value ? mdiodev->reset_assert_delay : mdiodev->reset_deassert_delay;
> 
> This gives the property a second meaning, the power-up settle time. That
> meaning isn't mentioned in the commit message, in the qca,qca808x.yaml
> binding or in a code comment.
> 
> A board with supplies but no reset line, like the binding example
> (vdd18-supply without reset-assert-us), ends up with fsleep(0). A board
> that sets reset-assert-us for its reset pulse width gets that pulse width
> as its power-up delay.
> 
> As soon as qca808x_probe() returns, phy_probe() starts MDIO accesses:
> first phy_disable_interrupts(), then qca808x_get_features(). The latter
> calls qca808x_is_1g_only(), which treats any read error as 1G-only:
> 
> drivers/net/phy/qcom/qca808x.c:qca808x_is_1g_only() {
>      ...
> 	ret = phy_read_mmd(phydev, MDIO_MMD_AN, QCA808X_PHY_MMD7_CHIP_TYPE);
> 	if (ret < 0)
> 		return true;
>      ...
> }
> 
> Could this drop 2500baseT_Full on a PHY that has not finished powering up
> yet?
> 
> Would a dedicated, documented power-up delay, or a fixed value taken from
> the datasheet, work better here, before device trees start relying on
> this meaning of reset-assert-us?

We will have a dedicated, documented power-up delay.  It will
be defined with a comment that explains that it is derived
from the PHY's datasheet.

					-Alex

>> +
>> +	return 0;
>> +}
> 
> [ ... ]
> 

