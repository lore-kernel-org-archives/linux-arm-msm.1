Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798415195;
	b=NcOXzGb4m2oT/lEkNiXtBFpmUWAtpPazCXxggrkB8SC3ZevfETyxDgb3N02sYvmTRDX7
	 w//FywC6nqbYeqlLjHaVqPuy7omOETtnixywV8u3yQbCZrTpQmbv2onQrwT0SaeKeHdty
	 OziLQKdNgnWhoLkQmY/hCk5R8gdVUCleqpgCwDXdXQQ8axJe7XhWPkwusr0Ub6Lw2nJyy
	 LEpVtOY+AxZoSlOT9q02koscAPCujdOPU3G4mPC7r1TeDwGtEDUARvTbTpwYl+QuWtamK
	 W3RlYxPQ9hyufUekPxl/B271vyAx5WJgtG7qku2syHAyvkUFfySMa5dv/o2T+TCBRcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798415195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
	b=FYRLknugsz34+wKqS7iG6zoJhbk/MO6XpabFji5JEmjghdegx/t3cgy2J3dYef8vpDYd
	 u9+R4njzXKgU6nXytV0Eu0YH+110SBBlODaTfPLu8rK14UEqvN1ESGqpuXPSUuSuLwBGR
	 5l481anD7wwN/UsS6zLvOD7VqSbM1H8Tb5G6COr4ReKePD+4v4NXH5I5ls5QPOq43TOoa
	 tyT4G2P9KKtH3MGzJBmpTmiMuOxNGso7cFhKYXkhvGCTKcF1B6qoSB+q/zSJ3VCZU9TIP
	 1X7gN1edGNBZXb4yKGQ3xZQh/OeVDAs3SRjExop/iA4hj/YIqp/Evs6NG99l7amlHhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QRKBQsgt;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 767E5606A32E
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 23:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 767E5606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QRKBQsgt
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso29840735e9.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 15:46:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798415193; x=1799019993; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=QRKBQsgtV05SpEMHnu4HkrLyPu2IcXv0XQ1hUIAOz2k8oEeVywvguTE48ExmrPGhhR
         7Np1cWP2h1sjltXfnRifOdjVgD5SPAmUTZA33j2jA1kcK8mOSJ2RliOO67UJO+7PPv9t
         zP3TW73Ic7faruOi+yJm6gXgg2VtwIhtiFWXvtjtMhMyqZpeudaKE+azbmzafdno3tub
         jkdkbAR9Jj780nhvO8KUCAz7G53xEy4LpPvMEGpJHny48xybTvSGLMSbR7wHnMvsFwde
         2qoNB65aRLSJdyCRmJ/17zW/0xLRb7Tl5KCOM/14syzsDZCDDk9ROuOizBfjj1rv+d5P
         khGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798415193; x=1799019993;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=wZsDqgbnHB0iygjGq+J47wPlkVMCFMXCddsLvhSrNVg83vUxoFNRudfbY2bvaZ/X8z
         R+Zj6MYVcDWoxnFdzmCRMQpBDFuSpLwYKYv2+/39aBoQNVCEqP5T/HrufTxDsDu7zHLh
         EC75tOhBnMOSXZdhzdsd/ajtyGsp0QCScOGv4gLMSO3dcWoP5H4cswsz2llSXVOtyUzQ
         QgIXdTNw8M/yd79j/hsvH5EXBK3lxQvI/hejznutL9rSdqarYZOf/PpsrifS/CRGn7S1
         P5WRuXA0wichH/zphtlOh9ZLESC5hp5areI5aiQJGR7xpT242ysNK9O3EhxyLsw1Bqfy
         qrtA==
X-Forwarded-Encrypted: i=1; AL+hErHE7ILohZ/pRRUh0vGIJtZzyFbeUGmI+o/2p0pfcSRl5b9QY1wIQoGldT0LgUYBSFiYpXoUXXsT9+gYfl/D@vger.kernel.org
X-Gm-Message-State: AB4q+uFDUzF70r+7ghyu6Gi2CSDhGYo4NZM9LX7xlB2NibKfu/Ae41E/
	lBsnam1FJnVDo1GOot3Q36ZLJRv5qXpxDo1KTeJ0TaMMdCWnLrwbFU4WOpV8zmcU838=
X-Gm-Gg: AZFdTZe3SWSbgLwcaPguzqC6bGDooptPuvtU42/rsn2gDBcPnJ8GaEO9pB17QB9CKiX
	m6eDNvCCT4YiCHDya1QCbEbg7/nm0LjZc9chSdbXSIYlkxYuCBSdB0KgqTlCo09WQiyvSHuHrV7
	+Vdz9xtebQUGAowJ9qakSrznYHXYqIPWczDlKopBQOJoqDWI/m0H83ta39SE2J3PkKuJJI1nibn
	idh+3IiSYqli3tl+BZkheAaKFVaio24rFMg3XdoXqEr36Kgu6VaDyvZGnXNfsFPhWYGo9m5PXbj
	dgbQD9C23So+3U79EzXY5u4XvS9gkxITtGnSppJl5TDbB+Nr6PwdjeIaL4xPpF0am/Yaw04Bk9V
	bzmMnLEqp2oumq28O0+0dxMmCeOarMMS+WSH6GaYtLUclvDpdPAWtSSOXP3c+glPaKQ6FhMxfeQ
	xeaftTC+HHsq4FSxQVDj1c+jOkn3flyiGy7oXdl0K1dcnzUF327DcPAFYZ84D2TtUQrFRksW0fp
	pRe/zBryLFGWaZN3ZbT/MYOk4OiduSucsqulEahctBL9MVJ+71lmH6jxK3M4Vgd3IbBJnfKCKD7
	SLV0LfOOXEesMM3YwyhlyYiUgG3meUn2yQuFmoq+9QqZZTyI+8oc7cJDPtHnCg==
X-Received: by 2002:a05:600c:4f06:b0:4bc:67b9:d1f1 with SMTP id 5b1f17b1804b1-4bdcf8beb44mr289497765e9.7.1798415192925;
        Sun, 27 Dec 2026 15:46:32 -0800 (PST)
Received: from [192.168.0.163] ([51.37.238.74])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm637774855e9.14.2026.12.27.15.46.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 15:46:31 -0800 (PST)
Message-ID: <74ba3a4b-f1e1-4695-a0f7-8897a70548e0@linaro.org>
Date: Sun, 27 Dec 2026 23:46:28 +0000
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
Subject: Re: [PATCH RFC 27/48] regulator: qcom_usb_vbus: Support devices
 created by the PMIC driver
To: dmitry.baryshkov@oss.qualcomm.com, Stephen Boyd <sboyd@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
 Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>,
 Bjorn Andersson <andersson@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>,
 Johan Hovold <johan@kernel.org>, Saravana Kannan <saravanak@kernel.org>,
 Marek Szyprowski <m.szyprowski@samsung.com>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Srinivas Kandagatla <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>,
 Thara Gopinath <thara.gopinath@gmail.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Bartosz Golaszewski <brgl@kernel.org>,
 Linus Walleij <linusw@kernel.org>, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Sebastian Reichel <sre@kernel.org>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck
 <linux@roeck-us.net>, Nam Tran <trannamatk@gmail.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 mfd@lists.linux.dev, driver-core@lists.linux.dev, linux-pm@vger.kernel.org,
 linux-gpio@vger.kernel.org, linux-iio@vger.kernel.org,
 linux-rtc@vger.kernel.org, linux-input@vger.kernel.org,
 linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org,
 linux-sound@vger.kernel.org
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-27-b3488aad9392@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-27-b3488aad9392@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 27/12/2026 03:55, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The driver depends on the device node of the function for the register
> base and the match data. This prevents it from being used if the
> function is instantiated by the PMIC driver, as such a function has no
> reg or compatible properties.
> 
> Use the helpers which support both cases and add a platform device ID
> table, so that the driver can be matched and loaded for such devices.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
