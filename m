Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289835;
	b=SOwwLbddtL3/E8aDuWxvoL0xY/ip/8OQFQMxuvO3DDQ1w8tJmWmUKffpYXtXqmlGXhVa
	 QqSxY+z2TQfLKINAtuberixVGurAS5aboQ8SqmDkem1fGxJ4I9chnodll9esHdcQh6Tm7
	 SrbsXVo/7Tiq8npBqDINq5hQherTbvz5VqWGr8TxQm5LFudgGJDl/Vy2fpVbigKKTGrd2
	 z+k7pryxKiBjAamFl+8v2bFqRf0nMRVqhb9Uoe2i03O+AUpnNs7oTLIy5o6bmtou/6iJ7
	 zQ7Q4fPJzwVY4acGHH7v38oBbV+7Ubh7rCWaPxR3iyhuK8qev566tmFB6Vu2z/VZuzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=qp7KrShtxiN+IuqaMIqAX0lwYJArqIRhQolGDluYQoY=;
	b=FcTfzFNhbqznUZBnoRDEALfbS5r+9BedXwZfeImpu5cbsgjhan2kHSkBtGWiEn9Jm/+w
	 V3LV6YGGiRHUsKyPm0xhTLXH52IfEfQl+fklgMT+8b7HjEQvy1dsHRSEWAAXrdWBjJkxC
	 9UmgLPZJ3gFIqpr8XM6dvGNwwv97vYVjpkCSWnxRA8wblgGrptAYH5s8FqHP9HH/xIFUn
	 6GSm7Mh/KjlrB5zOSwJkR/IfXYky3C+jbDqO9A6FUHWP6EoW9r2tTjAEimXWx4SDsadD1
	 cgnPIZ7ZLGsgtcOYpYOlUEHL4vZnyi7tM+jvT4RA5hAJCe35sHjNkH12R+y9lV3H84w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rE2TAerr;
	arc=none smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E3F8606A330
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 09:23:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E3F8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rE2TAerr
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3aff7489c43so191481fa.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 01:23:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796289833; x=1796894633; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qp7KrShtxiN+IuqaMIqAX0lwYJArqIRhQolGDluYQoY=;
        b=rE2TAerrnCu3Qwiqs5UDSRYRBfgPNo5cJVTLWl9me5ZvSARpBUQUFn1evYi38ogkWQ
         vXCvgYJNFpimCB86PIASN2YHmzgXer0EiBrkTyYky6rfu5owMHyG46C6+pvjbr2pqmME
         Q/W7WIYHS599Q5A6zvpj8nrq8i0pH5xm2RLzFkRDuoHe+t/wdYr6+w/VdKwvay/c5DZK
         yIdIRFj1/2fj9Be+Mjs+GS5bKXbx1kVgcgvjyFqnFRTiSYIcMGjdBDJD9iF3aQ+O78B7
         HYpNFY01xmOGlNxGViTdUtQ/uPoXYfBLWOVq8hW54nLNco+0OYTrmH8KdHuvdoo+xl49
         4tVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289833; x=1796894633;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qp7KrShtxiN+IuqaMIqAX0lwYJArqIRhQolGDluYQoY=;
        b=RbwZMSp9OiYWDk0UPkgNK/v5RSHcwj+CTqanOfCcnalOpYhxeA/x9LC2ix0OsTdTap
         m4eLoljMxDPoo84WbwODSUTEYcG0XClJXI2LwlvVDQOjNugyqSRlXhONO8NFeCsmre4v
         kz5ziZzhd1VG3SN9pXBE6EvML/HW4K+XoINOVx6vlKF8YIUVAFt+VLXXCUrKACS3Dcbn
         C4MQknkMK3qQTYA90ovLPp8wEkqpsE+YSGpoN70EYj9Q1YGZ77TVXJqX6EEmx6QP8Cba
         9asW5xKK98bp2QsBdOJUPH2/6FW2h94tS3C3+zRU2VYkCfCYO5LHEm7juO8iaWSLAW9+
         BgFw==
X-Forwarded-Encrypted: i=1; AL+hErEc64TdFWpwXIF0eclu7P1euMthjeVnJetAPHIysguz/KbEt8Z085JH4VIspZzVHiD4VkWLt8KW5/iOdTEd@vger.kernel.org
X-Gm-Message-State: APuU4Z+jC8DGjEt1vXUWtxNiQjnAqAMY8HtMkHdArtL0q1+avyoAvncG
	hpbtyGPsoKoFJctWBM8uufBMokve4964YLGNzBfUEykp+wBBGRsqTvPbHQEX4tf2DVI=
X-Gm-Gg: AZFdTZeh0ZtdrXxfhL+vLR9DCUTZvvFnxxIgQ8PiZzzxJ3WzgXKm9yYD/17Br+sIGww
	KP5riQqY89OXWvy5F9tYDhY+5NchLAGMseGtRnLBHGr7j18qBRGhJqdPB4cCLw5lg1M9qBc5UR0
	vr5GKZeGvBAyV15JLrZMyRIdb8IeIPXy1Shwdu3ZgaGkq+9nJZ1/MRz6cactEoBHWTgayEVBMmN
	TgMcRSAhroF4T6IL99eovM3gBOStlifImCBs9AaKyd2sz5j/Slkx3pV1OIrFeljh53xnxxkAq3x
	OA0dkNQV37v5vS9f+Y/LcWYnShbcY7Ye1I5gnq4Q/FKOsCpjeKI+PSnWB/P883ddCGHokYDhkh4
	ysCbycMBeVdo9eS+YJg8kMaFMNy2xJ2nyjZuO5UA8nZizLdy6B+IwsMmhUjCJJ6hnnDO7PsGnuI
	gWwmEJ34dREk9R+j2fHEGv9YXQAlNWe8QMTN9pn4o6+Ks3ShnuEaJQTiVTRqe4r+hH5mU5r3wsz
	rIvbz1EFGKmRj0hrjEvqiJamf4LowGSroO6OW2kBFoNRMPI1rCTpDqGeSGORlXoG6+t+TLuzZ8L
	sum7WP8sVxlaNTMqEJOtAfAPMYDp11FEY9av1kSFap6u9mas7JPY4qNR9ofkbs8GDK818o/pfLq
	wb2NThzHaQUhpPM4kJGNdw7XnC6oM
X-Received: by 2002:ac2:51cf:0:b0:5c1:57ce:d4b4 with SMTP id 2adb3069b0e04-5c37afa9cd9mr456462e87.2.1796289832969;
        Thu, 03 Dec 2026 01:23:52 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd079047sm10302679e87.76.2026.12.03.01.23.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:23:52 -0800 (PST)
Message-ID: <a17130c5-4ee8-4b0b-9d21-ac1bb6ee220e@linaro.org>
Date: Thu, 3 Dec 2026 11:23:51 +0200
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
Subject: Re: [PATCH 1/8] dt-bindings: media: Add qcom,sm8150-camss
To: gauravsuman007@gmail.com, Andrew Gigena <mail@andrewgigena.dev>
Cc: Bryan O'Donoghue <bod@kernel.org>,
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Sakari Ailus <sakari.ailus@linux.intel.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
 linux-media@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261109-sm8150-camera-v1-0-3d2e7b407516@gmail.com>
 <20261109-sm8150-camera-v1-1-3d2e7b407516@gmail.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261109-sm8150-camera-v1-1-3d2e7b407516@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hello Gaurav.

On 11/10/26 00:38, Gaurav Suman via B4 Relay wrote:
> From: Gaurav Suman <gauravsuman007@gmail.com>
> 
> Add bindings for the camera subsystem on the Qualcomm SM8150
> (Titan 175): four CSIPHYs, two CSIDs and two VFEs, plus two lite
> CSID/VFE pairs. Like the SDM670 binding, only the CAMSS core blocks
> are described.
> 
> SM8150's camera clock controller has no SOC_AHB branch clock; the
> slow AHB clock source is listed instead, as the downstream driver
> does.
> 
> This was written and tested with the help of an AI coding assistant
> (Claude Opus 5.5, Anthropic); I reviewed the change and the results.
> 
> Signed-off-by: Gaurav Suman <gauravsuman007@gmail.com>

Thank you for your time and efforts, apparently this series competes
with the SM8150 CAMSS support done by Andrew:

https://lore.kernel.org/linux-media/20261106-sm8150-v7.4-rc1-camss-v3-0-0103e8a0bbcd@andrewgigena.dev/

In many aspects the latter works seems to be cleaner than this one,
perphaps you would like to combine your efforts to bring the CAMSS up
on the SM8150 platform and boards, participate in patch reviews and
so on.

-- 
Best wishes,
Vladimir
