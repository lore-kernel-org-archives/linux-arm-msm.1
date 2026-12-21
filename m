Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861570;
	b=wB7zL6eWVDpU6hGfwLV+x0hEg7mIrJkz2Cv8Ax1DQy7/x23weLiEVGBCvRfaZ3Hl5Cu+
	 pagkuYIWnpehaXUYlOxQ5r5HLlKdFiro1ZTYr0oL5J8RtPT2yh4LR+RgUGq+z7xKJXaBN
	 3XfeTn5YPiVgGT7CLk/v9ZAF30o2iiEyc9xGW5BdIzQWhxGjWA6DjtiNa4RvSJoPQ7s9Q
	 gacibUXZMXWFPKJR991JzAyEpDN+XPT7xD6X09ehQOp/qmAppoJEN/blLHH8iccj/w8sB
	 UKz4GV6QUgEmevIUYt/fCvqfPsEkhJpkkmZbSaF2DJfo2RE8j0l1DqNOtWH2v23vA/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=1ez/C7Y8rQWKx69AxLA9LT5x5S0Ioz9uv79uHERkjCA=;
	b=vE3E5Z288F4wEaMe5B55o+k85aqDuSNCK9gRyvSli61s+f7UvRVqrAiPu7ibPqXihTZp
	 W7oduJIzqZ6sK+lxAP0A0lJjCtXUj9eYghVNF0DiNWbOK5kIz82y12ArwXkN4BeENV3Hh
	 9Zjf5g4zIya9Ie+oLlbYd0L8aRLfM+xfoY3O4D+qiT93lxur61WBsOkRSojtTvF/WvYmB
	 qE57x8lp6d8NA1IMAp6nUtO/xyLhlgB+L8rKOly8+cpXKghGW+fzzG+AYFVniuiQPjLbR
	 m9tbfX7CcjOuW2zH+hPh3brVZuSIxl3FEttO2BDX9vk0LtbdKWU6nS1daLlOy3YuS1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=WE2MK1E6;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D07A2606A335
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:59:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D07A2606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=WE2MK1E6
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6c7627eda34so4867963a12.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 05:59:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797861567; x=1798466367; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1ez/C7Y8rQWKx69AxLA9LT5x5S0Ioz9uv79uHERkjCA=;
        b=WE2MK1E6eck03VcMUVce2Hgep4fkQeQHLQivmfEYvMe4Tf8/cebDYR5m/ifG32dGoe
         8bYs+NW9vlnIoFx7N7ZUZgynAtwy8EyRABPmqmV6L3t+Cz2pXZa7Z6eTOuybxHo1V1zr
         IieQ9AXiAMRm/srWFKDZmyuZsZmf8C2b/FrN7xotcsp7V5LrO91nqpcKDwcjF/VX5bik
         xUD8t1lRTZ3eqFOPVQkb2SMEIc6hqbWmC722K5gqCBn2nScq+/RItuafT1jaqg0QrB+M
         Mldw6bUrpYrAqqPRLWumYY3rlWSdvjBXOwSgZxX7zKW5vbKybl4Q/U2raxa6SjblGe80
         A4bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861567; x=1798466367;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1ez/C7Y8rQWKx69AxLA9LT5x5S0Ioz9uv79uHERkjCA=;
        b=FBUTK+rgqHvSqGjNkaRqQ3MnqKZtu5pI6WXpvnE5zfOQIsCCfUp+ti0cf+0HdT1ZlF
         T4h/cATma0nHsNGqndkZyUfXQZ51SdLtMf8rwWyiO6lUnsQhVah1B/BnQ4ztCwbj0y7f
         NxjBm0q/HR8E0LxoL9ZD9GqEVS2LJHpgPOX6fpgIDszSLYs5b8u9g7yqjGOrmKG3s2VR
         fZtxyMIRIbstusmNx0+tubxH7PdhcQfw+iGWTN3ESIRmJ3PPmRj3rnRwlAH4xuFevRGB
         vLwZU2ouuxPCnBDd0fS+7rkCqvPPMHtk6pTSRDXEJl5bHCfxuDZtkUckc+EDfZuXlv4t
         hhww==
X-Forwarded-Encrypted: i=1; AL+hErEkyWjahDmBY8lKUUrYc2xTEtfXtv/xdZh+G8OKYm+WPxxa7TPfq3WL7e+u5kTuAaTClv2wfhubmk/e30V7@vger.kernel.org
X-Gm-Message-State: AB4q+uGKDnXAxA+DGbFLWzcX/TY7eHgMb7IN1TsOeEH8cQ8E2xI/+44A
	jqSY0SjB6MyCagaSHOfDZiHRBsreAQhvLilLlBEnMzXpsW3R4Y4MDQNML1sIXkxHmfo=
X-Gm-Gg: AZFdTZfUEHdP4AirnnMm9H9db+/0V4uSwCPyHbNfc0Xyxs/yT2LRsLYRsAAV2Jm/4nO
	c5EXQEfJ1Bd+76ORaXrTt+gXgrixxV1znjnlnc1eWVlc834A6hkGWesudMkwWviQu4me+Q8/ETk
	pQqLOFZi20jPUpTM2Ucw0xDT1U2YLr3i7N6t2lX50ZykGzqcWLtCf/zZIXdgDMEiuN9kw6YQA/9
	d84J7F+Q/yVUYbdLohA5eLxTZ0IKJaM/hRIjcwuPg3vxOxBRX77QIiZReHL0Y4lMrbkj8ZTXHsl
	EHAp2GoCIrYDTcpiHDyXB4S3irSuM6lgp/NOSg4qWvQxSIgEM74h1+U602aeFV+Z3gEh2DhC7np
	eRinIJtEPT0VfybhhaRb6uByWiFn9I5iUuJ5+8kbApiI4deU5uvUOTzv2PJn5GKt63UOlBoyGm+
	qMDemDh7CKDWYF3Vgo2Atp4pLGfcmLGdyq80hw6Cv6ipbLL/tr+a/mEbcbwvsa5zhzQeMY6dn1V
	wgR1FIhXU4kIdlJy9hKF3TdhiJcQaJltPHCNwxzQw/pzuPzyTHc8uP/Z3ieHcG/m/c1OeRmP27+
	3R9ZGkcqtFyJ6ExsS1PzS8My45ML9fJBJH7eaYRL9KClIHFnjhM37evVQAcdz+gA+vfuCaABBtG
	SwG3aeF5+0OuOw1Mc5GM=
X-Received: by 2002:a05:6402:52d8:b0:6d2:3db4:130e with SMTP id 4fb4d7f45d1cf-6d23db470a0mr223172a12.20.1797861567182;
        Mon, 21 Dec 2026 05:59:27 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce43f60cd2sm1797648a12.11.2026.12.21.05.59.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:59:26 -0800 (PST)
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
Date: Mon, 21 Dec 2026 14:59:26 +0100
Message-Id: <DNQGQHK24WB1.1R5DIY5NPPJLQ@fairphone.com>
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
Cc: <~postmarketos/upstreaming@lists.sr.ht>, <phone-devel@vger.kernel.org>,
 <linux-arm-msm@vger.kernel.org>, <mfd@lists.linux.dev>,
 <devicetree@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
 <20261218-px8618-v1-2-ec6569ea3b1c@fairphone.com>
 <c43cb8fc-5cfb-4237-8746-4d5ae7cb6389@oss.qualcomm.com>
 <DNQEVQQ2WN1A.LVM12XUTHJ08@fairphone.com>
 <54e83019-096f-4b15-9710-31b92025b8f8@oss.qualcomm.com>
 <DNQFJY8OHF50.3G4H13IE2ZM6M@fairphone.com>
 <0813f42d-5cd9-4e30-9216-dc5765da00ef@oss.qualcomm.com>
In-Reply-To: <0813f42d-5cd9-4e30-9216-dc5765da00ef@oss.qualcomm.com>

On Mon Dec 21, 2026 at 2:54 PM CET, Konrad Dybcio wrote:
> On 12/21/26 2:03 PM, Luca Weiss wrote:
>> On Mon Dec 21, 2026 at 1:35 PM CET, Konrad Dybcio wrote:
>>> On 12/21/26 1:32 PM, Luca Weiss wrote:
>>>> On Mon Dec 21, 2026 at 1:29 PM CET, Konrad Dybcio wrote:
>>>>> On 12/18/26 5:39 PM, Luca Weiss wrote:
>>>>>> Add a node for the DIV_CLK1 block found on the PMK8350. This clock
>>>>>> output can be muxed on GPIO_01 (special function 1) or GPIO_03 (spec=
ial
>>>>>> function 2).
>>>>>>
>>>>>> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
>>>>>> ---
>>>>>>  arch/arm64/boot/dts/qcom/pmk8350.dtsi | 10 ++++++++++
>>>>>>  1 file changed, 10 insertions(+)
>>>>>>
>>>>>> diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot=
/dts/qcom/pmk8350.dtsi
>>>>>> index 565752af2204..b846af3f5ec3 100644
>>>>>> --- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>>>>> +++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>>>>>> @@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
>>>>>>  			status =3D "disabled";
>>>>>>  		};
>>>>>> =20
>>>>>> +		pmk8350_clkdiv1: clock-controller@5e00 {
>>>>>> +			compatible =3D "qcom,spmi-clkdiv";
>>>>>> +			reg =3D <0x5e00>;
>>>>>> +			#clock-cells =3D <1>;
>>>>>> +			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer =
*/
>>>>>> +			clock-names =3D "xo";
>>>>>
>>>>> I think we can skip the -names here in bindings
>>>>>
>>>>>> +			qcom,num-clkdivs =3D <1>;
>>>>>
>>>>> This should be a hardware fact (# of instances of this block)
>>>>
>>>> Are you suggesting to update the bindings and driver? Both are a
>>>> requirement by bindings+driver currently.
>>>
>>> We can surely drop the -names requirement (as it doesn't impact
>>> anyone) and use index-based lookup (since there's only one input
>>> clk that's trivial)
>>>
>>> For the other property, it seems like there are no in-tree users
>>> of this anyway, so perhaps we should just add another compatible
>>> (pmk8350-spmi-clkdiv or what have you) and not require it there.
>>=20
>> Looking at the .FLAT file for pm8150 (which has DIV_CLK1 0x5b00 and
>> DIV_CLK2 0x5c00), I think it would even be reasonable to have two
>> devicetree nodes for it, as it's probably just hardware copy-paste. And
>> I'm guessing they're just completely indepent clocks with no need to
>> manage two clocks from within the same driver.
>
> Indeed it seems like an exact copy
>
>> Or otherwise have it like the PMIC GPIO driver, a one-line compatible
>> entry that defines the number of GPIOs on a given PMIC. We could have
>> the same here.
>
> I can't really decide here.. maybe it's 51/49 for separate nodes..
> unless someone else has some meaningful argument

That's for the binding folks to decide then..?

>
>> Most PMICs seem to have DIV_CLK1 only also.
>
> Yeah I was surprised to see that too

I dug around a bit more, and pm8998 has the most (where I have access),
with DIV_CLK3!

So even for those PMICs, it's just 3 nodes, so fairly limited impact.
It's not like a PMIC will suddently have 20 DIV_CLKs I imagine.

Regards
Luca

>
> Konrad


