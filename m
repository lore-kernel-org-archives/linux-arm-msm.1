Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798459318;
	b=iyoTRJ+K0YgoLhCbJvdpIqNaMjeHLM3LDG6vG+kQ0j+0q8S7/nGbezlUJFNL/J9QIDNF
	 DfiedsEVEAYUXJmuXKtWTqOy1+ltlcYNOM60VWKFaIxdl3sk8rbC4F79YEpPnfSj7f68i
	 c0EMe7aSx7sQRddyiDuMrya4ZYs34PzXIqy8ggx+musIN2S+gdGMzomOpIsu9SzIAJeo1
	 rkrCmpXbCWKyYCiFxC8hKpUfj5JMwi2daDh8+KrMLVRYs54ItKDezKKY/M5sVWz0oakFI
	 Yre2oIMLhakscBt5vj9795YD9UQMAn95GOIuZgUTOSafXCiwC8pNN1dMSpf2pesAIWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
	b=RNnVTQi2bwd4PUEXkoNsMfYcfPlS4FknKweKUsVVCWp74TxU4jXiWY0gbye0IVsBdoUB
	 Cpjk9H/8yUkVTa+xbpu/Popz7y9buuKSmhLKvWftFMDxJltCSu65RodfozITXbkY2ANgp
	 IgNbh+oMe8vDZ7V8aE35pEOP7Bx4zl8CNExxW0APX5KusF4nDyB5f9eoOT3p4o8Mafcdb
	 XTNvhAKlitVqt03vyAEFRsErQnIWZ9VlkkvR83SdjQx/YBUzlLRegfGymllSWsI34xaHp
	 3ABGKbtlSJ7YeOjp/AEiOmIPxi4i/7SF76jY5grP23CxoFr6pUlHG0IaurIKKaPD1zg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TKARfW4+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D91C4606A68D
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 12:01:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D91C4606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TKARfW4+
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-681edb86d64so3641447d50.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 04:01:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798459317; cv=none;
        d=google.com; s=arc-20260327;
        b=MhMZLAisE1ww3dYg2/nKAF3P0UwBSpM+GZdvpsDbKhYN8djwj37ssfCWowedjaUW6N
         jUWqg4GKnUiB+aZj5Nu7y2ccNws2MMmwJKS/NWeVpDq6AL+YnZXi4l08XWBFi4m0MxMa
         ARfnaWY8yNUWw76dgDDusNtBpBbwAOHDsw47d2YrA3c1ctKfMW7LMJnloOUx94G1aNYo
         zlRWERWi/he4gwbe5J2AJoONCVWOfrUuP91wHqD8674iWGJpXCyBos/KY8MkKnGjLQVv
         a4eGipusqOzRyFsEkfZUgmr66cmsQQBqg4Sc8pkwTh3f+GkweJt183VZv65e/2w1gdeX
         23uQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
        fh=Jt7+xRvBj0yTIgd0lRl4AT0uMLuiHrUvSW1Wzm6ls8A=;
        b=c8zuxfRjAUuSuMRq19hE3/ySGh8LWKdoHQf20xkvThv5h90iV6yTCC2r3S31r9Qoup
         IH8RmZ7XgPPfX66JIDcQDiId9L8NoBx77EFGnE7gs5MKEe4OBza9laL3C50vt9q4MWbo
         395ZgAMK5Hiqo5gjzFdMMZN60WhDS2xMsgv1BvSg7e2AYkKP5+tbSNMPwGPtapljOXYW
         M3lWnazn4hf88I1Vjqf4cxTtICARr92KZgee9Ruyv8r8jxBHVg2xXA4LkFVSLfEqFHsU
         RRHcg3py08XVN9WlKHpRDVoAXdnOm7iVdWpxSUf0/UGNUblV0pI8V2qjF4Dd/7PKvWWy
         JANQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459317; x=1799064117; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
        b=TKARfW4+iXvh2pR/38q7SFDrwNykuoTU4P7XAlrhT+GfaPuvjEQJqtm40D3KERZ6de
         sClwEe8CE3E/b1xZXjHtXhXzRaB5VgBKUM2xu7Sz7GbpA2S5/P+pdwRRme4AGejBvn+1
         6gfLEA3CMfBXY31sVigg5K0WliPJcIqxhD7DLttR1oFpnhEU4VJ7DpyuMPhXcM4gaxnC
         pjcupk8O7/xmjSYmfkBEvfCChN0o6aR8elP0E9fWtSzCVrW/R8udXV1lN3OCPjCvajfk
         6Bz/s4Dw8wyB2oGsgEbkSDW8D71ilhevQ3b1pFnMDTzdNXTK5fTdWuNIh2VZU7qpcP9r
         9hUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459317; x=1799064117;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
        b=EbGXLDeGCKXWPuNSxIpPYUDFtOlLWTckwqziMg6kJlk2y2zKoe2RsXbMItKmfYxuJB
         If0RFQyaRhac7xF1BPFoF9AlfWbyIMukKNM/4EoYnkhYXho1FFCuC3lH4l3gi778j+/U
         qGczDV700YYEFpqg3/TGIXCddVdlXqNJZ9q5M7zdWsFPsIp/rw+lyTUgwQz9kReMpJ+L
         sbRR9Q36jsDE3X4HVJyyur3tPD/MYbKCc8/XC0QeiV5fjFX9238Y0ea8Xy6SDumuxb04
         SpFBRVfPvJcpU2Bq4PYFY8uXhzpaCtVoS80SO2IsJOqfOPCvQQMTHphNNMM3mdeSiXap
         5Q1A==
X-Forwarded-Encrypted: i=1; AL+hErGcLek76UO06j1OKNJFmAnbsRma1mva6M7LqBUPeENfw4oB60+eevWvc5+Bwyu5nNKNkPyg8q5pj5nRQCyJ@vger.kernel.org
X-Gm-Message-State: AB4q+uGhk/u6vQZTc5yFDrWA5wbgq0vKD5/wSqTqb3WajceaqKnTCgqt
	ogyj6rVFZTQRa33Q46VbzbPTUvuqrAS4hwGuOZ9n1886D+veytLAXyVcdD2hs6SHXrriTWmf8pF
	DySIg/Whut4+KT/6pVVmOiHE2ZGnyV+A=
X-Gm-Gg: AZFdTZe0Aewa6NUj7NRIy7b6ariGai0s/oZ4cJ41aZXu6ZHVJQbVsqV9C0e6kC2DQtX
	SwGB+UFxiWtGQXkWRC+bZrMjL1Vm96OURgtnB1tCJ8Xz8QQ2yB5BIYrT4dDepRCNeVhNUwqUVhh
	iVaLwLhfNCU84bzoMgyT587prb8lGkrYkjjMXgcVmbk6rJn8loq6+/FbB6ax3XnPKEwJxCBt46M
	+yBF7ijMs5KkubtsDiGbjVFY19r8nX4ghEiHM1ujct+fv7Yy4ZyohYN4n94DIssIxw+0NH86AbP
	DhgNznNenz3qdDvSBYUXoXBE/Eb8+hPxsd8s0KF77udpY3Ie0QQmsJC3Wy09cez47hQONJrDSBC
	Q3FMxnGi0Seenv4Ir+Oi9lhnbnLp5T/acaSaG4s9U80wlC9gb/0Wi5SMCkLuFMM5CBjB0Q28Mzd
	v52EC4djEeXJstcqfx5l2CBxymC31noPAvQwil2fuxZ3vXVwZDAV+JhrphyNgSxstBQWMDIDOo7
	VzdfGQj9aFsp+FNjP+TkhmE8RveGkTy6sSsw9kqEzBvOdCMjAwcf8KPCnVNC9X7ZKfDFFCV/pac
	K4JPu3NkD3DyCvrA6A==
X-Received: by 2002:a05:690e:1919:b0:682:f1b:680c with SMTP id
 956f58d0204a3-6820f1b6a9amr5744454d50.35.1798459316680; Mon, 28 Dec 2026
 04:01:56 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-4-b3488aad9392@oss.qualcomm.com> <20261228112652.21317503@jic23-hlaptop>
In-Reply-To: <20261228112652.21317503@jic23-hlaptop>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 28 Dec 2026 14:01:19 +0200
X-Gm-Features: Aa3M54rTrtVoq80pDXNL2DO73ViIgIvMGAanHyNvumClvFGdJ10a1ugBJRtrh8M
Message-ID: <CAHp75Vf5zCyiwsRDi4kr7WBqCK2amL0Gi68bMqP2tHnE7598GQ@mail.gmail.com>
Subject: Re: [PATCH RFC 04/48] driver core: platform: Prefer IRQ resources if
 the OF node is reused
To: Jonathan Cameron <jic23@kernel.org>
Cc: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>, 
	dmitry.baryshkov@oss.qualcomm.com, Stephen Boyd <sboyd@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, 
	Bjorn Andersson <andersson@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Saravana Kannan <saravanak@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	Konrad Dybcio <konradybcio@kernel.org>, Srinivas Kandagatla <srini@kernel.org>, 
	Amit Kucheria <amitk@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Bartosz Golaszewski <brgl@kernel.org>, Linus Walleij <linusw@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Alexandre Belloni <alexandre.belloni@bootlin.com>, 
	Sebastian Reichel <sre@kernel.org>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Nam Tran <trannamatk@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Jaroslav Kysela <perex@perex.cz>, 
	Takashi Iwai <tiwai@suse.com>, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	mfd@lists.linux.dev, driver-core@lists.linux.dev, linux-pm@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-iio@vger.kernel.org, 
	linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, 
	linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, 
	linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 1:27=E2=80=AFPM Jonathan Cameron <jic23@kernel.org>=
 wrote:
> On Sun, 27 Dec 2026 05:55:08 +0200
> Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@=
kernel.org> wrote:

...

> >       struct fwnode_handle *fwnode =3D dev_fwnode(&dev->dev);
> >       struct resource *r;
> >
> > -     if (is_of_node(fwnode)) {
> > +     if (is_of_node(fwnode) &&
> > +         !(dev_of_node_reused(&dev->dev) &&


> > +           platform_get_resource(dev, IORESOURCE_IRQ, num))) {

This might issue a warning message if there is no i

> >               ret =3D of_irq_get(to_of_node(fwnode), num);

This looks like fwnode_irq_get().

> >               if (ret > 0 || ret =3D=3D -EPROBE_DEFER)
> >                       goto out;

I believe if you invert the conditional order, you may make this less
cumbersome.

--=20
With Best Regards,
Andy Shevchenko
