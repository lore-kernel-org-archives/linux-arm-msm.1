Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139817;
	b=JVEUw5sL5/EDcuB6stwUis4GNENjgvTv0ZwtmRIaEYPLD7cw5E1V8zWZeQuv7A78biHk
	 ChPW1mAlvdln7RrD7GCvs8Y4pxnBV3Bzyfs9jfq8jidGnqVvXH3wqqS3L/HHCPdQwOYrR
	 jqYgHPh85xNVnUWTYud87n3BgLsTvaxSTOQWXSq9u5fJpeP0tyBv2zCSzpw3l92UvOgJ7
	 /0LlNwyFBIN3ZkryucuN923e41TfCnKRC9/GRTF4m/yWtXQP9/Xcc4T1Y1iGtRupgAAa9
	 cZiMnQyoe2y18wo/0ZSWxFD27Z7WBg2aYxVL17a52cP6iTdfjK7Xjf91Acy6ZBuqD8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=1IEbUVRjDsAWTDmJyZvplXc0qppPNfcj6o8EnYyeeU4=;
	b=GjH1J5/njCULp1n+XwC+1K8VZ5xdOPRdqox2akyAo8nKi9fPXSVsSabTD3D9lxrB0a3H
	 YZglSqgTlyu5uL9ieDLfOB2l1PgtgYlU5UbB8npFht6YsV5EpZxMzW3QFnjY92nBXrNu4
	 S43IXOV0vygQz4INPTQkFgdS2gEXzqkrZKORySrMBgNN9fCTWuLWSwXbLVunVvc9FH2i/
	 KIj9UZb7unrHI5kOtLjzkVWLhaFh6G3RbkZs0Kq7cFD2pn4Gi7+V0XPZz+fjq2R0f5Zs5
	 9nkMorNhdJXqRqYL4XV+03SUEZW0vp+84t/Sly7ReBQdedq+8MJmkG/amg5/fdgpL4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=0dkcy8EE;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB27D606A320
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 15:43:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB27D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=0dkcy8EE
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6ae305e3bd9so8375155a12.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:43:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1796139814; x=1796744614; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1IEbUVRjDsAWTDmJyZvplXc0qppPNfcj6o8EnYyeeU4=;
        b=0dkcy8EEM2U6jvhR282b61oLghO0DQEE9xFf0ADMvuU1D+Jh8F5aGmlNWD/xy4cgw5
         39XCy3FDBSZmUqLPObqg/aNUww5EB/8dYrGVUuMZDOYzyAy1HUbjb98m0h95bF3dzn4L
         ZH6UB/bfQPsjD7wuGE/9fkqkkEWmBxe0bR6jbpHX7UREul7h//s0i1kKzecYZAi9P32U
         dgwVMOwuFGF2Pb3zqxw0Bh/CLyMKQ2ASr1a4rmvssSagmstEifI4fIO6Qrfye9396CHf
         J7G2bNoLGTnQTVEAXtUsMR09jXu4U7lytkaAt2XbTS7KRLO92bw9MrkwduUYu05t/y4X
         VebA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139814; x=1796744614;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1IEbUVRjDsAWTDmJyZvplXc0qppPNfcj6o8EnYyeeU4=;
        b=iKhpcGOMmPOIcxi4wMcAmbzYPP/jSTuRQDtgObcnvo+hNFhSa3zfC1Xh8XrsF5PyXW
         v5wZK0efSfE7bRKJk2dAJbfLlop868uBiXAOyhLrejXouFcybrq8Dj7udSmmj/kZWL2o
         jnOwpNUaAHol55YoC2WMH2DEdLXEUsBMpixldfVSdG2WjkTbCr3Dq3NM5HP2/hUwFDnl
         zEZBVZx4WPrzBhG+KPqgErptgpEbztnCmwtbpQtspRGJ7aU1YIE0B0KBxirS2zj/6xiO
         tIc3Knc6b43TZkWpKd+evzfm5tu492tk6i3X9eFf5OeE73rDrtKge+Qh2tzcG1gKXG9k
         XCyA==
X-Forwarded-Encrypted: i=1; AL+hErHBNUUXsjwBg1ekjiGdtnvZTsgLgpJk2j2sRZdc8O+mn+4BIu/mcLuhXpXZU32i5tOkwE4q2GZTPigWPfaH@vger.kernel.org
X-Gm-Message-State: APuU4Z8r4Yww6lJtbOTcwPUFciorx58lZZanD0IPnnUUxqB/hexXaFI7
	3M77N9Y6iu6Xn8gbkeREL2MBaTIErNMZywNFoa1SjaZdnh0Wjs0dTiopPF8Vu7eHH40=
X-Gm-Gg: AZFdTZeAhzToyc1Crt+jpy9KMbIceJSMHP7U1c0Ic3mKgRBp6oQMwU2NDylm1jbZJWp
	RsySqpfL3pFyvXzgy+AoAbTp/lvnAMPypvjydg+wZqRK3pclArOm+bNhNsXC5gCEW77IjUNTKp9
	jE6UIxdtZGWAf8KC8a+n1OjGBQ4AGrhGy/Rv1Y2d1Jp0zZilCdCdARmqaQdP0rLBMChh4KuTObY
	fIkrwjVi18CWOcyhnPGnNpdap2OMyiQu9DP6qvb49dN4kHdYYnXtx56BLsaGQPfbyZGRswwFWTR
	OfEwXhh2xbeKR4fIsNJvajgaipnLsNB9dKxREYg3EqtDcrsw2h53RyVLLY2TvFEvGxUqPGvqLfb
	UhFsKMm2u9aH4V4R1cnb2wS9Kf7P3q/e3KXmtGBdKDgsybv66S8p5wCd6qospCY7t9Z5jXZBckd
	jpbvg3tflc/qAwC3qadPVXhGOkn4pMp9My5d5yi7Jlk9Yv0IEpx/jJYTgxh/x+COUwDt26L9TIZ
	5xOTVi1W2yYtc68u8iam5b4c8gBYLUuGnmkHUKpgu/Z1SWhO1IMHHjkS5sMWvwLJb7Bt+tEuvdk
	zYeRBXtd6tPfWVeWL3+ydFWECZRwlNPqu8xvcVnXwe4h8x2R4/IrEhvEW05pcJCDCT/FhPCrdA=
	=
X-Received: by 2002:a05:6402:210d:b0:6ac:c1fc:8a98 with SMTP id 4fb4d7f45d1cf-6ba37ec77e3mr29249632a12.42.1796139814218;
        Tue, 01 Dec 2026 07:43:34 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb11ff543fsm8174694a12.2.2026.12.01.07.43.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 07:43:33 -0800 (PST)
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
Date: Tue, 01 Dec 2026 16:43:33 +0100
Message-Id: <DN9IFB18B5ST.PTF44W4P0SNA@fairphone.com>
Cc: "Jonathan Cameron" <jic23@kernel.org>, "David Lechner"
 <dlechner@baylibre.com>, =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 "Andy Shevchenko" <andy@kernel.org>, "Rafael J. Wysocki"
 <rafael@kernel.org>, "Zhang Rui" <rui.zhang@intel.com>, "Lukasz Luba"
 <lukasz.luba@arm.com>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Laxman Dewangan" <ldewangan@nvidia.com>,
 "Bjorn Andersson" <andersson@kernel.org>, "Konrad Dybcio"
 <konradybcio@kernel.org>, "Hans de Goede" <hansg@kernel.org>, "Jens Reidel"
 <adrian@mainlining.org>, "Casey Connolly" <casey.connolly@linaro.org>, "Val
 Packett" <val@packett.cool>, "Daniel Lezcano" <daniel.lezcano@kernel.org>,
 <~postmarketos/upstreaming@lists.sr.ht>, <phone-devel@vger.kernel.org>,
 <linux-arm-msm@vger.kernel.org>, <linux-iio@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-pm@vger.kernel.org>,
 <devicetree@vger.kernel.org>
Subject: Re: [PATCH v4 2/5] dt-bindings: thermal: generic-adc: Document
 #io-channel-cells
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Luca Weiss" <luca.weiss@fairphone.com>, "Rob Herring" <robh@kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261117-bat-temp-adc-v4-0-14d5d309ebfa@fairphone.com>
 <20261117-bat-temp-adc-v4-2-14d5d309ebfa@fairphone.com>
 <20261118164229.GA2892053-robh@kernel.org>
 <DMZ2LUM6AWXG.4IUB01OTC2NF@fairphone.com>
In-Reply-To: <DMZ2LUM6AWXG.4IUB01OTC2NF@fairphone.com>

Hi Rob,

On Thu Nov 19, 2026 at 10:13 AM CET, Luca Weiss wrote:
> On Wed Nov 18, 2026 at 5:42 PM CET, Rob Herring wrote:
>> On Tue, Nov 17, 2026 at 09:23:12AM +0100, Luca Weiss wrote:
>>> Document the property to allow using this sensor with io-channels.
>>>=20
>>> This means that the output of generic-adc-thermal can be used as an
>>> input into a different node.
>>>=20
>>> As a specific example, generic-adc-thermal takes in an ADC io-channel i=
n
>>> Volt, outputs temperature in degC, which can then be consumed by a fuel
>>> gauge driver to provide the battery temperature readings to user space.
>>
>> But this is already a thermal-sensor provider, why wouldn't the fuel=20
>> gauge use that provider?=20
>
> thermal-sensors =3D <&my_generic_adc_thermal>; could work, yes, but IIO i=
s
> way more flexible and can support the required use case very well.
>
> From what I can see no device binding (or Linux) uses thermal-sensors
> apart from thermal zones, so actually doing this for another device
> feels like re-inventing the wheel when IIO already exists.
>
> Please also see the cover letter from the RFC[0] under "1. Do not
> implement IIO device in generic-adc-thermal"
>
> [0] https://lore.kernel.org/linux-arm-msm/20251010-bat-temp-adc-v1-0-d51e=
c895dac6@fairphone.com/


Do you have any more feedback for this?

Regards
Luca
