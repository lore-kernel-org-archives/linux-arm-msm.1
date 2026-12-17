Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512617;
	b=4yNRjTte+wyEnrMRGsKSZxmVX0V6gF1RWoSJGsKT0Wn9uvx6kVKISCJp4e9C6EGywUA0
	 XnjUle4MfHPHxwt9ZhAgjZZosn8BGKzmc2nUyH4RSqK1XbqhpfjQcravBP4emL3uYqyn0
	 Iqchzs+HuO7JrSuRN3yPXhyGF12vB48f57O+NyTInA0i+VGqHbpQ3Aqjx4kIEOJXzGmID
	 uNie49tfoeIM024ldZcyQHaKfGzw+wmIgXnIkIzTK1cj28X+D4zdEAQ409gqETfC8Ogux
	 2yspJrUFHZE5OxfZ9fYPfkrFU8EGvUfP2qAEuPPxBirobgg1anB9LWX2H9MSTA4p+vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=czsgLwVtgJcgiwNSdUwwcb/6J9x1TIEZ4CCmk0r1WuQ=;
	b=2rJBH5katUMNwgOzPkX6CALxDFFy1qwNLtDoi8de1te3plUwtyn7d4K6CsIBzwT+IO4z
	 D7Ik/PM/L1eBq5Qcj9n42pFTyVEYTRKFoVgtc0jObewP7PNSI0rLOkPeaadJ/CMgm6u30
	 ZejBif/9qt3c2LiPxz5DQAdA2nLSJwNw+s/Xsqs5oPMg3Kt8pTplxwiw8JsDpxETDQJ8a
	 KvmY0lV8V/rWxcmbEoUhQkgUIhydBfu+urhFDB8yFQB2zK+fAJyOVTiIucM/1KeE1PxO6
	 U9/REPqf8FW2nP1CveTznbDM+3z9o/fpyiHhike01gc0YVTj6Eq6qQWULh+R3l1BFQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=p7MZ7EzW;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A89606A323
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92A89606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=p7MZ7EzW
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-86611ce2fabso400862a34.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 05:03:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797512615; x=1798117415; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=czsgLwVtgJcgiwNSdUwwcb/6J9x1TIEZ4CCmk0r1WuQ=;
        b=p7MZ7EzW49j2fBrXCg/q1W1//gY/kw+l/Cc8EiRQshrUM3CCWIMpqvLuWCbzvz07gE
         jN6BQQSarXSoHs0WHgNgHjYo6yQfRsgfNmzTwMJBI9jqI9y5XT/YsOO5KUjs3shwDD8E
         lnfFdKkWOsIDi8+JGoVXpBQD4p/9F2HtXd7iYGdobb/DmpIS1SdH2wJiDifxqg7ql22I
         EhWt01u1nmdae779k/OIIErkfI8gcanCaJ3EHfKm1uue12NYLjKSw+rSK+qWpET4S6Rp
         BihpFJxb3+8YEnPRB+F+XmupKzGWZajX4jTVTbpuu5NemElUlG3PHU1l6wx/4VYrd3Ew
         S9og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512615; x=1798117415;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=czsgLwVtgJcgiwNSdUwwcb/6J9x1TIEZ4CCmk0r1WuQ=;
        b=dITfh59ivmfFlILUrP6/T7TNtQ03ndMOR4mGHwGO+lb+R1mXh62dKdwvTZOshJoM67
         gRu47/qw3TjFaawdfNA7mNMxhibAhjwM1y48Rbxi2NhsoPrwi3fs4w4cebn+1AAcF8tD
         fyODCs0WTmzy6BRp4yWNTL9pNnmJtNRMpyeXT6y6/GhD/4leWziahNfGRsnprBsL3FKY
         wzdbuUtj/ZYKYGRC6XWU15fWPgVEhYTBdrHVx+yJsIG/LZ2pSvPJxyLqkjKDmFDEQx66
         lhwMBzbVnY/6Mfnr1mZQluFFYDuD6X6l3f7nTdDv0lpXcIGbyzdBpAdsqMn1ukoUXzAA
         GJiA==
X-Forwarded-Encrypted: i=1; AL+hErFL/QY9Ht1tON2UbgG5UQAe5FIfI7dLFW+NXLE64zcKAG4dSjJyBSj6jYjUPBteQt7Ud7PiLqwovHXYjwWh@vger.kernel.org
X-Gm-Message-State: AB4q+uGboFfEohmBzY2OSYrcE5j1yhcF0tjmdbRQMjBBsAl5k1R8wvvD
	3ytnjdbs/exSxSA7PIizHnfwzGHjhh6NnRZs92cON+J+GbDO58juDfOnNTq41MzuCWM=
X-Gm-Gg: AZFdTZcRtR4DYQg7PWu008LdRRtyG9ymN03mFpUlWsJ3jDZJW0ITAa+fzYVecpjZHx8
	YImrJkvfoc0ImhnzXGMF9MPomKuE0tMrQ/841r7OTNZuBoz072G9KvEFhQaRJv7ipNQYhtDgxQv
	HlTyTmdK+IzHt3zxE6LQIhPgujx6N9DXFERenczkr6nnOeG9vwXx5zyLWQzSskGJHdjNrPUrbiR
	ai+tphbU5Z/n5clOlY/guCy8hKN/+q8W+fLWmkLFn1TZdTBfzaOtfYQmaw0FadWHK41PQUUV4fw
	/IpYNizOgq8Arets7Xd4C7N6JjYinRtP/TL6mWbLl17srlvSgCLDMMosgfD33pgtCHb2572FYSg
	GfrYE6MQ3OoNM/RyCoyVPt+q4ytJ0hAsc0F2hkgGvFQV9LLu2Ifr45Prm9JxtNBQEas6aWsp4pu
	9HuYOORxK6vrQ74p8/tdXgV5skYbMheMP4mMGtHM9Abz8MIFBjTua0Jgje942AescEoxYZcnjQp
	TPjfOx9ab2MwhQhBQLLx0VI4TUEEU9BNeSUjT2v7zelbU0IeI7W7fQNozytXzjlkclhteRtXkbb
	qAZjT7Y8EORw+LptHMQLBtRhN20C8a3MoqEVuePqAfchTKtavh95spE=
X-Received: by 2002:a05:6830:2708:b0:864:4c58:7c97 with SMTP id 46e09a7af769-866302e232fmr1291011a34.0.1797512615353;
        Thu, 17 Dec 2026 05:03:35 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617c87esm8539880a34.11.2026.12.17.05.03.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:03:34 -0800 (PST)
Message-ID: <56330ef2-be6c-4aa9-aa54-81378dde10db@riscstar.com>
Date: Thu, 17 Dec 2026 07:03:33 -0600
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
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, hkallweit1@gmail.com, linux@armlinux.org.uk,
 Daniel Thompson <daniel@riscstar.com>, ansuelsmth@gmail.com,
 donggeunyoo.kernel@gmail.com, lorenzo.bianconi@oss.qualcomm.com,
 devicetree@vger.kernel.org, netdev@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
 Maxime Chevallier <maxime.chevallier@bootlin.com>
References: <20261217001248.2558159-1-elder@riscstar.com>
 <20261217001248.2558159-3-elder@riscstar.com>
 <ayOGQ7+UwDTlsN6g@oss.qualcomm.com>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <ayOGQ7+UwDTlsN6g@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/17/26 12:50 AM, Mohd Ayaan Anwar wrote:
> On Wed, Dec 16, 2026 at 06:12:47PM -0600, Alex Elder wrote:
>> From: Daniel Thompson <daniel@riscstar.com>
>>
>> QCA8081 appears in embedded board designs paired with GPIO controlled
>> regulators for its power rails. Add logic to allow these regulators to
>> be turned on during a probe.
>>
>> In order to avoid the complexity of tracking state for suspend with and
>> without WoL we take a tremendously simple "always-on" approach to
>> regulator management, essentially relying on BMCR_PDOWN to conserve
>> power when the phy device exists.
>>
>> Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
>> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
>> Co-developed-by: Alex Elder <elder@riscstar.com>
>> Signed-off-by: Alex Elder <elder@riscstar.com>
>> ---
>> v6: - Added Maxime's Reviewed-by tag
>>
>>   drivers/net/phy/qcom/qca808x.c | 29 +++++++++++++++++++++++++++++
>>   1 file changed, 29 insertions(+)
>>
>> diff --git a/drivers/net/phy/qcom/qca808x.c b/drivers/net/phy/qcom/qca808x.c
>> index 59084c03e7a95..ec05b77b99542 100644
>> --- a/drivers/net/phy/qcom/qca808x.c
>> +++ b/drivers/net/phy/qcom/qca808x.c
>> @@ -1,6 +1,7 @@
>>   // SPDX-License-Identifier: GPL-2.0+
>>   
>>   #include <linux/phy.h>
>> +#include <linux/regulator/consumer.h>
>>   #include <linux/module.h>
>>   
>>   #include "qcom.h"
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
>> +
>> +	if (count)
>> +		fsleep(phydev->mdio.reset_assert_delay);
> 
> Nit: should we just do fsleep(23000) here? Since "reset-assert-us" is
> not a required property in the binding.
I do like that better, because the number was derived
from information in the PHY's datasheet (so shouldn't
need to be variable).  The delay also is not what that
devicetree property represents.

I thought about making that change, but thought it might
mean I should drop Maxime's Reviewed-by tag and left it
the way it was, instead.

> I am fine with both approaches, so:

Thank you.  I'm going to give others some time to comment,
but unless someone else objects, I will implement your
suggestion.  Something like:

#define QCA808X_PHY_POST_RESET_DELAY	23000	/* usec */

	if (count)
		fsleep(QCA808X_PHY_POST_RESET_DELAY);

					-Alex

> Reviewed-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> 
> 	Ayaan

