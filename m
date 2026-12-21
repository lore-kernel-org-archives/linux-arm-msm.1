Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858236;
	b=iN0JSdd+Cjfijf4fS7Va0Xr8M1tt/BjpqiWmtyzvkgQeLbSdkWQu9LDsQGu2aWQGKUlE
	 UsNQSIAApl5VNxUhrKkKZDHZJxvi7CcFNkHLsGJlZiT9H5jpRdu9hWDEw5MVWZtDCymm+
	 FiRruwX87sYb6eL0oCoRU0NzqbgxdykdhZP91NnmyNvJFGm2VR+UFVZQAJzl4ryt2FdXs
	 xbYVfBXR7X3nhTC6Bvrp5wyN9GAeYvYiMS8R1cROeDo0Nrvp5pZINoOcyo/EJTcTE2gj3
	 XLLf5ggAGL8sP0LnJFh2Eeoa7nja/0S1T8oHu55zvHpiQTvh8SJgdthXrda+BeUx2vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=9msFC5N+5rKKo73XBrG3mMr+sGRnSTdTAXCJ5WTY3so=;
	b=QHwLltUjgrOq1aIjnIlAZkyEcov6n0gPz/cNabmOAuNezzhwZ0jbw3EBainEa4FWxS0e
	 XxobuabVh7Vvz4Sxi+UKVRm5BeR3b/B7RuqGLCip1ZH7HFIy3Nwa+auJi7wgE8qr++8IF
	 /NyihSHPWvuEYQNnUAIEv2LspSThi8NBGhFcJbFHaqKMN6Eapuz7zii7g0Fu7VvqzdUZA
	 fyWyZO2VsO/sCSdCQbO6BwGRYuOAV/L4Nppiam7wA3sN1if1GFMKOrQyXXFgON8oWB7Wn
	 yUNe3mZZitnZYKJ/uv8JP8dHBGPywT2PVOr7Zgoj6wqIvYtlaD1jCdoT4HBf2ztjFSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=BRvaeZMh;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0320F606A335
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0320F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=BRvaeZMh
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c56c646b924so363913666b.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 05:03:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797858234; x=1798463034; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9msFC5N+5rKKo73XBrG3mMr+sGRnSTdTAXCJ5WTY3so=;
        b=BRvaeZMhotjN6MK5nvK+iKPaXlEOjs/oEMQQwlll+d6y3CCDCCT+s0Ydlyz8XLs3Ni
         /uKyXOa5bOcGaChYofcNjOMwwahb8dQ76WtST8HfaWBFUW1PYibTsRmzfLwFc3sVC86e
         3ETq5VQfV1brHg6tq338xo9ZMqpzlHHt9JQ+B32KBmHQ3EZwKYXfRm++tRPTI51T9/PB
         pAGJotejPJkEqZ6HnjidFnBHNyGcanzngrHKt5OjKIgrcsdrTbUWM6EHSOr68UVBDWRP
         4jpXW4BjmMVWgkzqxhXEgT0OK6j/cuAXF1T9SVnwiVgBRCUvVDww73fv1yP1F+n1AjR7
         Epcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797858234; x=1798463034;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9msFC5N+5rKKo73XBrG3mMr+sGRnSTdTAXCJ5WTY3so=;
        b=AaCdy02QaHphlOqrA9WbqcAL37PwGH21cFwuKwCl00sG1uCJEB1Urs2HN2YGXyg6Xu
         4NVW4DhQL2y3m1a05HxFKDKaPqcS4OJMrRbp8vtP3a+8qLvr81HYFfCEGzFyXXmXcnuL
         yc8fP1fu2cK/anWZZ1Lx7SwZVcjiNS7oWkFGKxHiuzgfbbvm9pMDGArfJBPgU1wacmxE
         XLgdI5XAzJOzwzaxt9pTyoGBk/wKqgGsnmTQP/KnHY0UmneU03SlTgVgBInUCYwFiQqn
         8GFaYDQddqCeyTezC8TmKOSXTj1V7X1jhIDsb5if2SKhhEwguxcfkj+Tpw8kj7v8FsKU
         kZlA==
X-Forwarded-Encrypted: i=1; AL+hErFFqrpokTsxXpg3zLek9YJN5hzD5k2l4UyF+Yc5y9LZha0gh/uWDDuSM89MqKeL1MuOwJ9BqgneH1Rl4joZ@vger.kernel.org
X-Gm-Message-State: AB4q+uEv46b4ol8jHiST/FKgFGcUd4xsXpyePC5Ptykbm/3tHUn+UvuH
	VokeXYphIuZNbPxjdfo5bJ3ILgjpSpXe2gEWUHuX7Q3lUEyf8QJKMGz8Me8WOdsvrvs=
X-Gm-Gg: AZFdTZeZGqwvOmpWHrUzTkPNFJWiN9BDC+/nHsfEXjCowh3hTwpzGK437jrvgzUbTt3
	hO4/vcXudekuLHlZ7qLTyDFSY0+IMfTNRo7jRGL1YRM/nomrYqlYbSjm1Fz/3SHqzkJoIEnZENP
	2QrPdWAjwRaQmgAF+p313dZuZA8RaLnnJ3tvQNQtfNUYGeyqoGi7oXnBMTt/sj/qqnRvZDnMtYg
	VWCX8e2iYV7gbG6lhVeSqtLMmT/i8WzLfFVsWmnZtJCxjV8a0nlrUrmDK1H0swNaopPpndakgM/
	2EEns1voODUso/MtaaPuXJqINGpGGfx0BZM0dNaRNQSqV8EgOIe18C9xdjfEETozf02jdayp0Od
	5iIXS3ILqRYuMPkgmzdVvX0xltLwDNf2d9rKBCZkz7N/TsUA5GdnsDvnOxRG9CUmtKMMD6u43RR
	mcRHI8RfvSDcqTRzRzMs7QAUWLFAUb3UvENz/cbkTCSJabxIDx08zx2L5X3nZaR/J40mKp1UfCP
	JzFlGl1sKfAWBq5rj4erS8ctfSWI7yeTfihZSUf3YUvjM40K5W6Levli4NScAliqtS90Zt0hmt8
	/iu+tGrNW36HB45Ss4ue23sBZHvtdIVWaLTpUZFR3DN85B3Ro7ROzzeaVkI7GPUJP2Oax8UfzCc
	kR0qXAZ3LC1fs+Ycc4+hL
X-Received: by 2002:a17:906:4fc8:b0:c52:750d:881c with SMTP id a640c23a62f3a-c599c71927bmr403249866b.42.1797858234032;
        Mon, 21 Dec 2026 05:03:54 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3368sm170817966b.38.2026.12.21.05.03.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:03:53 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 14:03:53 +0100
Message-Id: <DNQFJY8OHF50.3G4H13IE2ZM6M@fairphone.com>
Cc: <~postmarketos/upstreaming@lists.sr.ht>, <phone-devel@vger.kernel.org>,
 <linux-arm-msm@vger.kernel.org>, <mfd@lists.linux.dev>,
 <devicetree@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Konrad Dybcio" <konrad.dybcio@oss.qualcomm.com>, "Luca Weiss"
 <luca.weiss@fairphone.com>, "Lee Jones" <lee@kernel.org>, "Rob Herring"
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Stephen Boyd" <sboyd@kernel.org>, "Bjorn
 Andersson" <andersson@kernel.org>, "Konrad Dybcio"
 <konradybcio@kernel.org>, "Abel Vesa" <abelvesa@kernel.org>, "Neil
 Armstrong" <neil.armstrong@linaro.org>, "Dmitry Baryshkov"
 <lumag@kernel.org>, "Luca Ceresoli" <luca.ceresoli@bootlin.com>, "Robert
 Foss" <rfoss@kernel.org>, "Laurent Pinchart"
 <Laurent.pinchart@ideasonboard.com>, "Jernej Skrabec"
 <jernej.skrabec@gmail.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
 <20261218-px8618-v1-2-ec6569ea3b1c@fairphone.com>
 <c43cb8fc-5cfb-4237-8746-4d5ae7cb6389@oss.qualcomm.com>
 <DNQEVQQ2WN1A.LVM12XUTHJ08@fairphone.com>
 <54e83019-096f-4b15-9710-31b92025b8f8@oss.qualcomm.com>
In-Reply-To: <54e83019-096f-4b15-9710-31b92025b8f8@oss.qualcomm.com>

On Mon Dec 21, 2026 at 1:35 PM CET, Konrad Dybcio wrote:
> On 12/21/26 1:32 PM, Luca Weiss wrote:
>> On Mon Dec 21, 2026 at 1:29 PM CET, Konrad Dybcio wrote:
>>> On 12/18/26 5:39 PM, Luca Weiss wrote:
>>>> Add a node for the DIV_CLK1 block found on the PMK8350. This clock
>>>> output can be muxed on GPIO_01 (special function 1) or GPIO_03 (specia=
l
>>>> function 2).
>>>>
>>>> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
>>>> ---
>>>>  arch/arm64/boot/dts/qcom/pmk8350.dtsi | 10 ++++++++++
>>>>  1 file changed, 10 insertions(+)
>>>>
>>>> diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/d=
ts/qcom/pmk8350.dtsi
>>>> index 565752af2204..b846af3f5ec3 100644
>>>> --- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>>> +++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>>> @@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
>>>>  			status =3D "disabled";
>>>>  		};
>>>> =20
>>>> +		pmk8350_clkdiv1: clock-controller@5e00 {
>>>> +			compatible =3D "qcom,spmi-clkdiv";
>>>> +			reg =3D <0x5e00>;
>>>> +			#clock-cells =3D <1>;
>>>> +			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer */
>>>> +			clock-names =3D "xo";
>>>
>>> I think we can skip the -names here in bindings
>>>
>>>> +			qcom,num-clkdivs =3D <1>;
>>>
>>> This should be a hardware fact (# of instances of this block)
>>=20
>> Are you suggesting to update the bindings and driver? Both are a
>> requirement by bindings+driver currently.
>
> We can surely drop the -names requirement (as it doesn't impact
> anyone) and use index-based lookup (since there's only one input
> clk that's trivial)
>
> For the other property, it seems like there are no in-tree users
> of this anyway, so perhaps we should just add another compatible
> (pmk8350-spmi-clkdiv or what have you) and not require it there.

Looking at the .FLAT file for pm8150 (which has DIV_CLK1 0x5b00 and
DIV_CLK2 0x5c00), I think it would even be reasonable to have two
devicetree nodes for it, as it's probably just hardware copy-paste. And
I'm guessing they're just completely indepent clocks with no need to
manage two clocks from within the same driver.

Or otherwise have it like the PMIC GPIO driver, a one-line compatible
entry that defines the number of GPIOs on a given PMIC. We could have
the same here.

Most PMICs seem to have DIV_CLK1 only also.

Regards
Luca

>
> We can then probably drop the generic compatible given it was
> never exercised.. Krzysztof?
>
> Konrad


