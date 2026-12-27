Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798415156;
	b=WA2zs3y79DrgsRcMuthvycsS9Lb9qyDGgSNimGgsN41Ev1t6fs/oPXOrO6pZszDzEk4S
	 qupl7I1L8b04sxkqYjKwBCI6Z/wo5uae6I5blWngdKgqpGT1ndD4qwYGGoEkeAHBuoUHt
	 l0QYBurXBQZHzUmLqHPEJiba4iMB1aU9VsVONW1WI2AghUvo8YdHg5kEY+l1eWA47OrtS
	 y5PIeXnruPS5rjA7FbHp+XvUt+6SxfmiR8xzbdcizIxuqgAsMShq8ZwmhyNSosP+VW/ot
	 f6S2M3aBp9Ho5kkkWNxJv6IjPRbqgLUP03zrze5VKsyIvGGU7lfE5lgt1wZjO5e8cqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798415156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
	b=tMcki8+JLkUcBKeTgjQfsKLpAYnAsZIJIA4LBeJ8ddaeJ1JMq7fRnLUN36Xi/T1+3K1R
	 OnA1ybRyaAOW/yHr3FFDE1uLY9kRtNXYBu/fXZYaNeybZ1no3KGxlQqO2hTukARF8Q+nQ
	 U/070lbty2lQa/9Al48FifkL+BJXwSMGYfgX9RmHAGI8zipeqoSgeX1RO44+RK6s0u8q1
	 65gwgVRb+uvGhJln47M2aAuXBfP0KX9QlYx2ANFzPMyUjfWr0NcgMSlSkl1OLW/EzVT7s
	 0kxXAz/tFJFV3yx5pqjIusxuyfuv9g4zjOqGPxLbeSPIzyz/123snYJ1jbv5UGEt5nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hWq3vKPG;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE40606A32D
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 23:45:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BE40606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hWq3vKPG
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso4421892f8f.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 15:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798415153; x=1799019953; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=hWq3vKPGaY4FCSR1Ls+7zTe7m1SHMCb4qKomSk9YypgVhU4K8L5WoCrDaFeZ8ZE646
         ybuEu9Cc3icxKqwojvOp7XkKSx2+jourEqt4e7dPydRHTOqvLUbxKy06UwAhv3mjUUdh
         JdvZhBYnssda6JfwNFDYENiVAkhGs95TtNML3bwLaoQ2R1vQRxHe+bBaNFdSXjM3/7Og
         GEzdK6cYu3TIhq2o8aXO5FY0yWmwILl+YFxoNHfCpsFyRu9DZ3oeJSLEaTU1KclcfC5K
         lwW7EsFnQQr4uASQ5GYqoQFwMqv1v/rK3J+vm2Ltfk1Dv0sy5JQ7+zzM3X0DtMGlKo+N
         F1jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798415153; x=1799019953;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=A3XikyOZEnt2gthG7p8OXURdPAUleO5sdn09yu8FJxLUg8uKFxsxI/Z5eBkZj569Lf
         ocjyL/eNXJb3Ig4qJ7tYpVTjCZEY8ZBs1JRzCUec8wP/F0O95oIJ5r0pbOKL1Od+W1On
         0UnOMumdQw7PczuEEENqc8aos6jNEdJB8+7QrqP6JBsNjZuge+qgWCjhqeqhaRKrmhwU
         SDWlyV7m4+0o1/i9d/9QBDcjR4Ia86M5bebeVQ2CoLt5oXFo8UBiR/D5zauki7kfMvXQ
         6qmmQrtIsIFKJysbwVxb4JvQbodyXffZ4OFmK0BLU73/59Z7cV1Y3LTpfPVxxCh5efS/
         wVMQ==
X-Forwarded-Encrypted: i=1; AL+hErE2v3MnNvfrmzfm33WPsBEc9zS4OCMarsId00DT5yg23nnsdJgZnuSL0j0JpAqWMRRdU7a+NXHCDJubsMzM@vger.kernel.org
X-Gm-Message-State: AB4q+uEt3oG+V7Og3lsoeIjHP167Pmg0Sykxuzd73ptlNbOu3Zom72yE
	pFkYYFzUysVl6V8oXVPohZtv1uWOoO0AgD3PIeWpE6DFDYRN+bE5Cdw+KuXw1khLdIQ=
X-Gm-Gg: AZFdTZeQiur6zkXEMYF7+gZOrU0TVHH1e1FrRMOuEDaXCvqrGCdSdavbWnVnHwQbdTl
	vri6YK5vrdDRAAk8PjN8/DU6Hax2t7e2QXKjfnOTXriwEdscFOQslm4FBBIHlqdaFCxPCRiObw0
	HxZKsA3F9PQ6cqcc7aE1KKnsh4RFB7gSn9Jr2vVmutp4Zs9O521hiQQBnw5j4taXnMtjCUeC7Jt
	pyS/HqysjbC+12lkDHm1K31mpUlPj2tOMHBG6W/RbVTV3PlxQhzmWfCm7MZQ1jKgZaA4Vb9pPSK
	lb6lGIj6lG4ncQnz9qfWF4hIC/y++DvgyfURx9B71nHSwIe2l/f8sa9YXUB7avzp6Dclxuc4j4u
	MFqPa3V1p65UDW+jbHSLV+naNRMG4pYNAzWVrCq2R303S1QNHwzS9keKfBUMoW3Z6n/VkML5L35
	YOK41n90dnMP4hasZeFzOs3pRBWM0oGU7qF/hoJKHpqnAk9KGf8OpqOyBh4phnRpnFoj1/KEVoO
	ujAjTa8g1ApldnqzlkDB7jH8McbDmeZJFjJXwjo21B+aIFBbLyEEqMa5NMeJSR2RbtOFsYgUSMc
	2lUhP5R95Q5AxjhCkJLZfMzNYEHYNpgUCU3T/vsnA4Wt09lo2n3AiFuZWPeYnw==
X-Received: by 2002:a05:6000:26cb:b0:4f1:5768:1419 with SMTP id ffacd0b85a97d-4f157681581mr14981152f8f.57.1798415152736;
        Sun, 27 Dec 2026 15:45:52 -0800 (PST)
Received: from [192.168.0.163] ([51.37.238.74])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm29834605f8f.29.2026.12.27.15.45.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 15:45:51 -0800 (PST)
Message-ID: <857ee496-0d9e-47c6-ac94-640e9f30b36f@linaro.org>
Date: Sun, 27 Dec 2026 23:45:48 +0000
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
Subject: Re: [PATCH RFC 28/48] usb: typec: qcom-pmic-typec: Support devices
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
 <20261227-b4-spmi-pmic-flat-v1-28-b3488aad9392@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-28-b3488aad9392@oss.qualcomm.com>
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
