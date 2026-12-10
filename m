Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796940204;
	b=HR8Fx+K0EjWbvzHV/QK88vkcGRdTSuvCHkDvcly4KtIfVNxUUijVOQ+KqQUrKmTxSPg8
	 K6WqRTkrVbyr6WzMI3hYghYPNVhQeK9frLUkt2bf8buh0W+YuYBvyDIlqp2W3Ny/gIys+
	 bpLZCxO+GQY/qJFoSHV8WknKVp1jzI8ix4GtghyxthZrTHy8QLrP38nPFJm6NMd5vMGBG
	 zrglAF3KUgY8qOh5xpr73ySlfFdMdFvMMCvg7qEc2k8o7ZhUj0tJ+lyvFsE5rLuYxAatI
	 0ZBTwtj4PuIzPOLoUAOzsUEGXFmjQ3O7m6ajn0IvcGBB+mKMEWjMvV1L3+frbD46E3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796940204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=spFDBQPS64f6TH8sg1D+heOmmSPjaDqEd7fXZnE++mY=;
	b=PUkAPms4YOaCwWidxOFReSCTiosaPtyTN424MYl3buREtl+Mbr+pW9sBIdLeOGVzjBVs
	 TQrhOmYdCKRLH1FZjUPNMHTTAJprUBDRKKgDl+51UAoNaBqcKCDxulzmYaITUYe5K6X/p
	 t/HyGzlnNKHF62i7cYK9wTE0tDMVkSw2BqXnV3zG1TMMau563lQ9vEbr+ETEoM/rQStSu
	 Ek9RjhRWo+bHveSC1tWS0rjiM8SwagVNJ5euagG1g0LGBekf9otsMkuILWRuQlVwbpDyj
	 OzoBCOsSMCVzsnLoJ0llO1CIRTDHcfM2cNIPV/g7zwavEug1RBb4S8cJODI4x8hfW/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KpfRHxOK;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9088606A327
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 22:03:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9088606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KpfRHxOK
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so2494795e9.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:03:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796940202; x=1797545002; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=spFDBQPS64f6TH8sg1D+heOmmSPjaDqEd7fXZnE++mY=;
        b=KpfRHxOKHpX/SYoAv4f9nEX4CclN1ecfL28oGGseSSw2dUGC6zXvCJuZR4/Ov2Vun2
         CMQj/ZslRA7KasjPEiJ2pk0DiUWITtUqAlYs7lCD5xsW2Mk6wOQKBidjOXPBFzwESFgX
         H/eJuX4qui0s3AKg66Fkd2a/SXUTtZ2LW7dTgBmoWM8q/Jj3yFnLkBPf7TJ6u5H/eepI
         TIdk94Tt7A2eczSTkk/C82bMbALGykwxKWQ2zMWXU4jXH3C2VafWa/l1z/AbwFvEvupt
         YD2t8Nive4L8qwWERKSBUemqxXCeax7gBEPXTNCNuAr2oS32iTmPTEdozYEhG12ZFNFf
         +Dbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796940202; x=1797545002;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=spFDBQPS64f6TH8sg1D+heOmmSPjaDqEd7fXZnE++mY=;
        b=tdnep4DOcKRfHT53Tti1ttQV1G3teFf521AlVxCbR4w80OyM4TVanBtKdLfxvYlAlN
         ONySjmvJzNNlyoTrQ+H2fAl6EhNG8ghmvPpTApbrwefNgTlTaKUJo27BFUxfp4I/DYkl
         gChOOxlByonjNNv/gVJOYIBspkLROyqhWZqSDOaVMJZQyXLjprG/MLRGA+V18BywoGlA
         5A0kv20amrZHcffGxH/KHwqCUq90szQ0Gn8/LjC9Nq4S8XmEPIvj8ymVDBs+1RzSPtmB
         w04p44fIK2qVJbdDHVdN2rfSCwhYFS/kHtNM4AWB+PLtOj/cvPuh4FTj1WjoccqqYf9v
         3zYw==
X-Forwarded-Encrypted: i=1; AL+hErEpmgNNgy29QDnKiH2OkCDiDu5K02hYQAeuX0cXmQ/jxYMJRhRyiv0eyGq+99BrjhrX0lcnD49LQB4zFkFw@vger.kernel.org
X-Gm-Message-State: APuU4Z98W5rHnjLvcyRx8ryUW0geWxNA8CqS58qU523T35QR3DDwf3je
	7zltmbgFwbM1EwyMquUYhLWKoUS4N3Q11x8Fp8Bxj2UBXEcc+6ZZLTD2pniLI307znk=
X-Gm-Gg: AZFdTZeunoGvRYCFEp8sSEgsxsE+Koy672TFMGYw1CQFWri8tBntgYl39cLyf8eidyH
	Kc3yE/jW4dy99YzB4QxgEemk6ZE8ZoDjMkMpc7gnD37EO6y5IuJOYpVJ9GeJMkTjIv4CBoT+33s
	bcHIxNTWWaJ3Vmj1pHYC+ABZa8zVVJ8H2oO7E/y4IhmCl6SOa8FB87nNSZAE/d/ANg5Mea/VR92
	genusI/a6faVIn14it1eUbYp6nUPHOkXdwa3Ae7zHRJuaN5hcx4gccjoshAkOEnyLqtTAOZAqud
	T6EaOZE0/Dz6kNzuZSIc8tDfXUA91KDTC+zr38ObiSi4em0h2d5FAXgd6Li/4T2aN688oR7Zc5J
	gDAvS2O6c3T4OsBw2zjWgeFgiQP30i+zGaJUI2hsWAvwSEnMJWJX0pHN3ajDLtp6ID709EXZGcG
	9zCOHUq3ZAc/7Ad9kMpBGlSUz2ONFHYHDwgJwRilmR9d4WytfCjuThrAIc5alFf7AbmsItwNXDA
	eG2wnX4+KVChjHEt7nUSmxJ43DbxNewZxSIVGspGA5f9WsJlyLe1ykM5zty4QERajvX03yeH7xH
	EvDGg8IV29y0Zl7FxP31tSp2URRaMLax114E+p/g
X-Received: by 2002:a05:600d:112:b0:4bb:d24b:91da with SMTP id 5b1f17b1804b1-4bc27a40fb3mr7227565e9.33.1796940201823;
        Thu, 10 Dec 2026 14:03:21 -0800 (PST)
Received: from [192.168.0.167] ([51.37.173.20])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b1d99sm967876f8f.11.2026.12.10.14.03.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 14:03:21 -0800 (PST)
Message-ID: <517c9739-832f-4fdd-95d6-b3255a5c33f5@linaro.org>
Date: Thu, 10 Dec 2026 22:03:20 +0000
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
Subject: Re: [PATCH v4 01/14] media: qcom: camss: Add csid pad to port helper
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org,
 Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
 <20261203-camss-hw-ts-v4-1-c271022b4b0d@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261203-camss-hw-ts-v4-1-c271022b4b0d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 16:53, Loic Poulain wrote:
> From: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
> 
> The function to convert a source pad number to its port
> index, and use it in csid_get_sof_seq instead of the inline
> subtraction.
> 
> Signed-off-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
