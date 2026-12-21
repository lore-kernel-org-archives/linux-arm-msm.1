Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856340;
	b=XoP5bGbFRlq4NThM6OmQ9RMItw7IUY0afVc63abvSrBmy2hjWknPYAgWJdcx1jQHWSW0
	 LftGBtpY5u7MzYFQJjcoR11jYvtzEsRi6f/hRJTcVPcBozJ3mcMOih/CXbhILRV0nLltc
	 2hjm8WFarFJednQf4GdYY+7cWpqvF/6NRcE6GtH+NDRhX28OB/YFXCq4H0Xmdf3Ydkdn9
	 fud0rdp6/ktv/zFt0+d6scXCK47ozq72P8xNamY2CDBVD8mtO/xJLrkQVwiK3EP53fC4U
	 42vk6l7Q8Zyjtkn0qaBXBsl5yKHh/xx/n22qEy2QviICT/5RGhGzOuDHlnvnVqQGzVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=fj0Z/jeWekzuf+wln1C75hYrKZJ+TEnInvy8xWN/Lw0=;
	b=Hpoi8REiAoepA8PVaoVrg1zyp/vejx+xHXKxIpBML/8i+UEwWByeJhu+55QoNjAVVzbZ
	 q+aA+/7bqUA3GKDm6Vd/UPsQyYyG9jp9L/K6G5P2s41XyYWNhh6WGfBDGyQCsnmAHaxfu
	 u8YMHdRc/r6OAgKEpkff1nRxVpwbz4R1oH9LqvUcOb66RAtm1fYZs8XBb8qG/Y8joQ1DA
	 8ZXQo3++WMOL/S7d31GYQ3qka1yRNLUHt/spo6huvxKNJ99bQ1TMLMiiLpXK8y1uesOYY
	 4Z+mfS2/M0j9Y9p1mhVY290me8REoZMheBUnVx37nNYyAFYTG7vS3VZCpRWJkEeU72w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=PE8vhsWF;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02ED3606A332
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 12:32:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02ED3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=PE8vhsWF
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so4550378a12.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 04:32:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797856337; x=1798461137; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fj0Z/jeWekzuf+wln1C75hYrKZJ+TEnInvy8xWN/Lw0=;
        b=PE8vhsWFThQ+mwsH07adTcp13ScciElt97razWDNXYH6UZfbKHVf9+4RBs8uUiupmc
         n0VCb6gj+8zwrNE7oI8rAFfJWvitQVnxXNq6wBsc8OH29INRsrloEt+spR4fcEbGsTyt
         hRmn2JBny0Mvc+RL0826BxNnxd6zqfmP1nFFi94iaeKxn91wUlTjpw+pN4TRhkggwo56
         6xILoAKQ7/sKJxaDPZDzEmfWkTDrv9oUFn3OFcFqYIPRZkdQsXOpyTE5UnJdn2WSx8ID
         eVTJYBQepCiOXksc4uk8kfPFHdeUQBjEwk2NgCD1nNCf1+HUyezCAXgiy+vUUBsAFIae
         KMYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797856337; x=1798461137;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fj0Z/jeWekzuf+wln1C75hYrKZJ+TEnInvy8xWN/Lw0=;
        b=VsYOatutuofckkIBEnrLW0ZXUYXXtsZ8RHYgRb8ipr6/UftruHCfXKPI46HYQxZkY3
         1HO7iZH58bm3fyvPlkKqA6VWF5bnusGOiiWif9ZIB/+fAgO0VIyV+WgXOVUDtNNyKmQ/
         C/ieujTFZj05/4oBSFUh/jHI9tJ7C3/3+qFfPOgXEZfuG4Bwp90Mrpbs7hrNe99A/+x0
         8HE2JIvqzTFlu7TBkmdTWPiS9kRkKOgcXKDtprO9SaD/gUNVHAbQ6xtZKvG8k58xeEi/
         Brev2zkWYr8XdyHrl/Cf9P4KLL/d3C2Hk2orQZeiHl0HEHbb9jrjne7nPs4sErNU9jQ1
         k6og==
X-Forwarded-Encrypted: i=1; AL+hErE5W+cfoWXRpdt6LyJWIm/dr/30WbWsLKNTYtK+7k7p78Ng2bg4T6SQMkUlIRgh/ibogtQ+QnwOc5FU/WT+@vger.kernel.org
X-Gm-Message-State: AB4q+uH8Hy+FXwxb8bvU7RQaYncd7Ht2QjPqr3cMqpNbQBflIsmmJbd/
	SEET/Mfz0h4aedcJVFiC2WONpgnyIa+YQ42d/spQ05OiHTLvlOOKzA+ekNikazA9ceo=
X-Gm-Gg: AZFdTZek+MLCj84GC8fl8EmBPmk2GpoN4DpLno/Ok+pcqFv9KbXx35xgC+baXH6ncF7
	Owe/dWxQpolAbqiYBijvT4TNYdEfq3iBOyA6UEuXmBFj9X5jI/MgPgtZx0BbagyIFkznHhOZkcn
	rasJL8y2abmD05cfxvoxCszIBBfDrG970W9Rd5CGtmtkS4i1oSY29/hBsnifzay/g0z8QcBj2d0
	Bc5HzOScjFveBCMnntCE8mwiLyQj/MXZx0K5TLbg/6OGdfXvCWhBS1XBgMbO9KpwZnregIB+oc2
	TfB2ioUkfSEryH5Cl+tWTKEEhkYBXEaqFkdPdjayn/1QgIP1BtdS+DK5sZQdIKlTorpIMEXu7E+
	BtFKFQ/AR49ZVpik8xawmmxRKLFZ5wSuJEwy/mr7RkuTOFN1jG4kjdlFoMlZm+ybGMnXrrxEx1U
	vqNIzS3l0r3yh7PsM+5boZaUfEPevmRFcDI/eFfS96ahTqMpWSw2ELpjzWkFdadAxnRu2pfSwWY
	sqi3R55sRE5vD9C4aPW8hQHHrBlygb+DRg4eqilhEkExTd17uTdhFo608QW03Enx9Eku6cuwCXr
	EjDexN28ibD/nQmvaa93TtWxXGH4pCGL1ju3R4OYhQnohob/8UvLclJLfxd3xJr9nARXojI8mpM
	TQhvczlMUcXaCVjhaXmc=
X-Received: by 2002:a05:6402:cd8b:10b0:6b4:329:109c with SMTP id 4fb4d7f45d1cf-6ce613e309cmr2329271a12.4.1797856337215;
        Mon, 21 Dec 2026 04:32:17 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce44443c77sm1898875a12.18.2026.12.21.04.32.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:32:16 -0800 (PST)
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
Date: Mon, 21 Dec 2026 13:32:15 +0100
Message-Id: <DNQEVQQ2WN1A.LVM12XUTHJ08@fairphone.com>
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
Subject: Re: [PATCH 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
 <20261218-px8618-v1-2-ec6569ea3b1c@fairphone.com>
 <c43cb8fc-5cfb-4237-8746-4d5ae7cb6389@oss.qualcomm.com>
In-Reply-To: <c43cb8fc-5cfb-4237-8746-4d5ae7cb6389@oss.qualcomm.com>

On Mon Dec 21, 2026 at 1:29 PM CET, Konrad Dybcio wrote:
> On 12/18/26 5:39 PM, Luca Weiss wrote:
>> Add a node for the DIV_CLK1 block found on the PMK8350. This clock
>> output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
>> function 2).
>>=20
>> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
>> ---
>>  arch/arm64/boot/dts/qcom/pmk8350.dtsi | 10 ++++++++++
>>  1 file changed, 10 insertions(+)
>>=20
>> diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts=
/qcom/pmk8350.dtsi
>> index 565752af2204..b846af3f5ec3 100644
>> --- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>> @@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
>>  			status =3D "disabled";
>>  		};
>> =20
>> +		pmk8350_clkdiv1: clock-controller@5e00 {
>> +			compatible =3D "qcom,spmi-clkdiv";
>> +			reg =3D <0x5e00>;
>> +			#clock-cells =3D <1>;
>> +			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer */
>> +			clock-names =3D "xo";
>
> I think we can skip the -names here in bindings
>
>> +			qcom,num-clkdivs =3D <1>;
>
> This should be a hardware fact (# of instances of this block)

Are you suggesting to update the bindings and driver? Both are a
requirement by bindings+driver currently.

(for clock-names I realized that even with status=3Ddisabled the
validation fails, so with bindings as-is even clock-names needs to be
moved to .dts)

Regards
Luca

>
> Konrad


