Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798459704;
	b=WX/5Oyv0rODQrfMHfKymxbT4Mbl72km15T6G8IGbilxwTRgFpgtqUDBOmd4IvqzilZ6B
	 wymoj+XoV0GBcUs+WVjth2VvTGzfmPk2ilJtCnlhbHzxvp+YdFzID5PPkmIpF09TC3+wg
	 E5ndjvNaJ1OBmxk1vrrgawGegdxcm4Xbu37Kxjs4US2Tosj/AbDRDAM2k2o9QDuh/p5LK
	 GF519+sgkYEv3iEWwp7Z2UuQB295tp0/8VucGNq+XGOKX7d+Ge1wdzLp4JEq5DaCYu9qZ
	 NMQq8tY/gsa2YAyve13QD0FYRoRkWPBZM0S+XcAn0Fk9HFdaLGPTM7hO0RlYcHB5lVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
	b=DbYCWDaQ7S7emKQWHOcSBXP8g3lYZqPeW+fMR85CgfwK0yijVHJswp1j4HSiwKUVyScN
	 I1rNGVPG7OphO9HLnaHDXQ2QMGMBjJjDFPeroHRInMB7taPz/om/Od9FQJL+GPlrRRik2
	 a+M4aXb7qglgmGFZgxkqg8rdyrHm7AjFgK55NOnHw2kt5saiYmxJWbhlGdW3bjC91Isrv
	 G5st3il+/w7apc8jasGiivpwdPLvcZa2CaYYmsiQDQcUqhz9WgkhOphsl7rtsZnTH8P3A
	 AZd1XsU7sfaVX15Svy9DMrJRnBSZph/fq9wgQamBt1q0Ppqz6YRf407QR7f9qTU64Kg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RLppBd3+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB11B606A68F
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 12:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB11B606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RLppBd3+
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-681fc99628bso3548128d50.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 04:08:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798459703; cv=none;
        d=google.com; s=arc-20260327;
        b=soie+xLUdli5JEQ+qDB6zmECizMKpLSdetf+A7W8lmZfOQGDFfaZOkG7VdtQYixsjN
         kHBwe0h9a77SyMU4y+b+VklDrlLnlTiqSqtC78AQFIxzV7XYSrjDtT3LmuDP0Dhw+rOZ
         nYrP5CYb3KXfZLSLCeQXbSWcm/yi/vhzykYSoPUvT1oa1kyqkKh3jOezV/Bg41aJ3g+w
         TsOHekxIpslRRcEgVDIdNtAGSEsyOzCDEZ3JunmmilBNhBR7BNB/23DasyjeLJSt44Pp
         64ZaUdlQ0rY2wWEGgX2OFAUfjmH62CJfiLMD3Wa7jcOBLy5TTfvpHHTG+nckwmaC7dhH
         Rf/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
        fh=DHHO72K5pLvRUcIkTbTA6w6gOHKLUr5UtztgbCJxh4g=;
        b=f11jpbvcF1Rtn89/nMsffaTcxwSSTv1uMscp7cnlKcGsf6QPJpu40eB62XLSje30kG
         hOxiQOaggV+fVOki06qK7qwi4iLmZokvRyjS1CsROy8+tOWcX7snHRuudL15HtfyKYZ0
         WOaPvU0g30kqpel0lgv5Fi7UJ1Bd9ylhzu99ZEzLjYsbdXims+VnA8ZrnckN56OgM8IW
         /j/GbJXM4czPYfOv+M6yFcHe6uD8oagZmHsBqmYx063wp0I1M/yGUC3Gqj64SleCx9oF
         FtsKi/MgNrybnHe2KnjSl2pOkZuOEFVpM6PuWD3FDeF638+hF3gPM6kNdUD1fXvfaSS/
         UDpQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459703; x=1799064503; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
        b=RLppBd3++Kk6S/uoWFMNw0WnSWqNVGdebhN12IyTQ2ElSCH12Zom+/DFJ0e7+SVfJb
         ZIZImFVWX3WpXqEEe3YZzark0rZGy+ykrVbsXs9ZQt0fjeP/kQz4SeSvyG9PXl7kxqAT
         agZKtUBfPcn4AeC8gdIff1Vv0ig9R9OmGYQF2wRI7MlLE978uHI+DA+iHLLOhlYTUqh8
         oJtZvipV/Na/lZkGiqiAPQCztbbuBdRJHkrEYLA4WbVD9qkXDvXFUQizOtLSfa/AY31W
         khUzJ29ZQz9Nxrtx+1UcNig07EvG2Ql3KV2qFuXkoKKV8UQX4/Xn17yhqbl/S84C/wfN
         RezA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459703; x=1799064503;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
        b=o2Z2iEImMkUYiZlUYukBbTuLYH7oxSpGYaEUtJco/baoZ+w/QCRjyeMG66iyW2rW2e
         R3/DvDnhHZNzAOz1VXrS4aaDl2Cq5vzYvpJ+XWBm6hNu5ByYBJVj2zfgJcgiTX7FVV3k
         6zOFdMhPnD8keuRFJZhbbN1zaAKvBc2+HNcecfRR0QOTeH3JyK1Vgrfbo2hFM+A1+n4r
         ykrpIca+JdgiaqgpuXpTuPkWQGxrL7ixFsz9YL0Li72NZHQ+QKix2Ay2C7tnFonGexZG
         JWsbMe+ELqhxEkREI97QR91VtJHDUAY6XFKdZxgrALegHCrHf946K127TDp6Pzd6Micd
         GSCQ==
X-Forwarded-Encrypted: i=1; AL+hErEpUzucyjl6lJ4/GisIcNFBW1uBv2nw9rDU3WZpnlfiXSnMPeihnAynlOGF8jSUkxLAeOtYLXxUGJvunn8I@vger.kernel.org
X-Gm-Message-State: AB4q+uHOt9z3bWwhIbq1sRNDHTS9h4W8Q/NqiAdPbIJnI9yJwVL+daZe
	r7lbYxL34s08zOi9+UasSmGj2MJDsLxN0esOUTezIEgsZfEsTdGWKtDRghjKCplHgieWUICly41
	Nh+e0Cml71yD4L7yr7KStPVPIXUeKHv8=
X-Gm-Gg: AZFdTZeL1ohGzECsvjZXl2dOpTpr3rfYO7mT+0sxMi5iaB6wlmDu1/NZECFV8mEZWy7
	dbbap6T6ZH0kFM6xHovr37eGspXGhtzOXpzo+vV+BbgJwLd7/a8Msoa6jHoKNPi6f9Q4tZWPwbm
	tap5VhEj/M0ZFDDOEEEWfyKRIx5FVLHpvJnuv/Y3v2wP2PBB0Xbf50V1pVy1WH0BB0feyxyPUzy
	NPcqP/F10kDNdffQ2qlaqYcd4CXwi8KJcn58Mjfo2kjpLi4Z6TAeloOfT6nYjSRHW+S9/Ra09AG
	24S84HAAFIqPlFT+s/1w/kZNQrPg9buHHufNqVvSqfZSww8G1U/lqBIlL60Xtr/Ec1xr+k/0b1q
	uz9DyvYHu2/VIyLQ7BFzCBQ3t5w24LDSsA5BFM1IC1VRqUh2bTWzd+cE4KFJmu6hPFYucjriiqy
	6LpcDtaPXwe7QSDSSIyHBrR5Su2ATsehcxrklWmmi8wUuUCSFPtF0/Q2Aek4zFUzghQrEuCGexc
	hwsjiOwaBysKl5NQBDiRN9nid4HDaBHQ2qM8rZPeheDEzJrP9o1rFCKwkD+rBvyB3Sn5mSVyTHk
	vltzXyOWSlY1hnoj3seYlJlQs0QPVruBWZ8KWYA=
X-Received: by 2002:a05:690e:4006:b0:681:f5f5:3ea3 with SMTP id
 956f58d0204a3-6820eb723bbmr6153248d50.37.1798459702649; Mon, 28 Dec 2026
 04:08:22 -0800 (PST)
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
 <20261227-b4-spmi-pmic-flat-v1-5-b3488aad9392@oss.qualcomm.com> <20261228113320.30109780@jic23-hlaptop>
In-Reply-To: <20261228113320.30109780@jic23-hlaptop>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 28 Dec 2026 14:07:46 +0200
X-Gm-Features: Aa3M54pkHcfDxmNy-8sOirGOKkkxZTpWqf2ldsrdy3S4no96dvfQP_tazPZ7-cg
Message-ID: <CAHp75Vdtm6hwy_DwNoeb0vxKgBEQRX61Ey2N_DTh9qqRsJtLgg@mail.gmail.com>
Subject: Re: [PATCH RFC 05/48] driver core: platform: Add platform_get_match_data()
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

On Mon, Dec 28, 2026 at 1:33=E2=80=AFPM Jonathan Cameron <jic23@kernel.org>=
 wrote:
>
> On Sun, 27 Dec 2026 05:55:09 +0200
> Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@=
kernel.org> wrote:
>
> > From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> >
> > A platform device can be matched either by the firmware node or by the
> > platform device ID table. device_get_match_data() handles only the form=
er
> > case, so the drivers which support both have to look at the ID table en=
try
> > on their own.
> >
> > Add a helper which checks both, similar to i2c_get_match_data() and
> > spi_get_device_match_data().
> >
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> Good.  I've asked a few folk to do this as part of various driver submiss=
ions
> over the years, but it never quite happened and I never got to it myself.
>
> There are some sashiko comments on possible use after free, but I think
> they apply to paths that don't matter for the ways this will typically
> be used.  Maybe it could be hardened though so take a look and
> make your own choice.
>
> For me this is good enough!

The very similar code was already submitted as a part of some other
series (and I believe Jonathan in the Cc list there as well). Since
that one is not an RFC, I believe it has more chances to land first.

--=20
With Best Regards,
Andy Shevchenko
