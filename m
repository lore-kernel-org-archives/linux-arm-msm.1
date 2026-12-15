Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346247;
	b=H6FhgtCwZrqJhkLtyxTr8bfRuJz0Sl4kZDBMvzniTzErtg5mpnLHWXQW5ecQeLq/AUrE
	 54XhnV8Fe3xLn9mLlaA7R6dehfbJNWUOQvw22YRbdaqZ9lqBej9IXLeDxoXkkQNgDWe2b
	 MGZVaoWX41f5dtmMlLIeBvqIDBSN4DVSbysTjmBtBpjN6isUW46Cncwug8bKvBUQ8jl+f
	 Ewwoc0urpNhVtWMqR4/w5dS9Y7RVGpJ1KzcJtw8myehPczG6AedoxjkQ2rwlZvVG6RVVf
	 oYu5aM1+LLAisLBJZfndeuVRHC5GV7HVi6TBTyS82npMJiXc8oOflyh2C+pvaRFlFRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=0v/8WdDJ3W9yJ7wV9G4Q9SXqFdKYrvEhx621R0T7J2s=;
	b=wC86pMHEKnLyRwSETHwS1IJN5Xbk0IH7dc013CT5jO7ZWrxfapXLXkmGjsQrNnibudKh
	 uE/FB6ot5NuUZ87R+mcSuuRvKd9taN7CUHI340mVDSxR4OTLS/UEnxDti3nAqqNTZbJQO
	 k11ZXxMj1Yt6DCMj6XM+hmnyLj0ptzt4Ml8pC+j9ov1bPXWBLn/u36/v8AtzcxAjYcPD7
	 nkO+x/ft/wSLMyxdAAdoJ3+tm+pPVottyZUt/SX/xHqS0wYIBnhiF+AIYns57QEyybzBD
	 L0c4iizDzVrNhovxBNh2Ap38dWzQdBATTVuVWhOI1cs3U1mOq4f5bknVeJ5impnBThQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vj8VR+Dl;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D11F606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:50:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D11F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vj8VR+Dl
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so8481215e9.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 06:50:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797346246; x=1797951046; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0v/8WdDJ3W9yJ7wV9G4Q9SXqFdKYrvEhx621R0T7J2s=;
        b=vj8VR+DlHLXfed8LFR035jDOQaW76O0wxg3yrRmyLEf2Hbvpl4sRj/uuYYg98LNcbT
         iu8IhYPwjFGkvnCE1elQjc+UkGrhzJo2JGMXT3c3Ndp+khO5l3ufq3QCqfUkmpBMwvAS
         E6Oy1ljHmFZqos70vHoqODh1to1r9dImUrp/4iYlDb8EYkqvtIv66Y4tupjV1QmKTcNk
         ytg0GGsAoiIMOywoerAKtRp9jact4qOhzWt+EB275RJRD86FD0JKbn2gBMLTb7Sfof0B
         FUKP97qa6/P4OE7YDKPl8uiGW31hT2nLxZ1Z9B7r79MXkMqKDLJ2OWknjzAcMUJGXNVW
         CttQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797346246; x=1797951046;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0v/8WdDJ3W9yJ7wV9G4Q9SXqFdKYrvEhx621R0T7J2s=;
        b=J5vD3PZUvgD8M4qVLzZ+2NluSYcrTinGiIkh5ZtGASpHWKcde5gpvmoT5cZtYUddlX
         5wRPZB5cLmmY6kuAK83x+pU3qYaPTIAE7K9W7aaULb/TZD2eRF6+vsGNcnuGBXSy/52m
         2IScpiXYd0wuHbIZqRjIfqQtJnu/os1CPY/jjttEBHBi4Ov0tEESlpxoZseg8J9UPHTy
         6GQeykbEJlw+VVp9EprQkRzqq/IdAnzADiUhPw5yl5UIvs2ii1Ad7q3D1lFT3XkpVqvY
         QJLyQojgaOw9BdT5vrXXfV4vSv8eVjGKhwUQw+ia+DPoDrl+bbePlKtSivM8mPZdLY4a
         Daeg==
X-Forwarded-Encrypted: i=1; AL+hErGC1WKIgih2iu/jiwfiwNN0r6ly19fUfULIJ2xcDA2+RXK5mZliOR5sTmMLFX7YeB8o2nycg/MpAWGDSviv@vger.kernel.org
X-Gm-Message-State: AB4q+uHjPtITTZPOPxWM6UXW7e9NzrZEC8ztdHipF4SOfSXr8rH6XPop
	iP8XaV+1bmLTZlYT5TMG9C8wk1jaiU8ls5IEVd0vi0GAvorJ4pcWVhcHOtVobiSrd9E=
X-Gm-Gg: AZFdTZdiqBat8L879JdhnFup/RZDyaB9rfATeeflDFRZZ4JrRERMZDN6ImVBdx4zA4L
	dn0IuC1hrG8faBUh92iDyPPfJ2ezZe2j89krr8/eoHTqWUMHkHriHkFjJjUXbhHrwybdSq+4rX2
	02UF9L/mNf7tCrTnpVmkr+XKDLDtwAVRfS6MEQlxPlGOKLBNkprF8t7LqT+WgWp+yy7K/Q+MSYB
	U3zkEpRc3OJXjOVDrxk29uDFa9kSLEC9Hwb46/UqLsDMaeO72YrtRTXynhXotZrx27MyZ1q8mrg
	24BeQa1uLuTtiuKOJOk1UZUecCUCJotPpIfPk54wnnPkooLY4ZvEIZXaGVSmdJHTqY+cCXsU2ck
	B6rTFagkKXE4U30MuH05nQ7UIQlSHLc6Iws2DNZ1uhH0iqiyG8km6vEqqsAFdF9x5rwhDZhw6BU
	Puxq5cS/5Jcps9o6SUV8FPOavZMn4H08d1PNoJz3hGsPsUcipBX+9jf3fzGBk79mxAwHRR7upBH
	a7yqOy2L2mJHi1Lsnn0sTk8wK45+IkSUDJVIG9qti9T1nmVrKjMghRurmwMlOge3l+RFqdQz9M6
	VG40CsDwt3ghJg42YUJH8OsoUiAcBMdZG0PZP5tClAw0Y+y5hvARQu34dY+S4E6kJpr5xXlyYdP
	7ZOEukrbtszQ=
X-Received: by 2002:a05:600c:83c7:b0:4bb:8711:fcb9 with SMTP id 5b1f17b1804b1-4bc368cadf5mr163445505e9.33.1797346245822;
        Tue, 15 Dec 2026 06:50:45 -0800 (PST)
Received: from [192.168.0.167] ([109.77.132.124])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2b3dsm60265015e9.13.2026.12.15.06.50.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:50:45 -0800 (PST)
Message-ID: <741b68cb-2c25-41de-9b82-c7392f4dd350@linaro.org>
Date: Tue, 15 Dec 2026 14:50:44 +0000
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
Subject: Re: [PATCH 2/2] media: qcom: camss: Suspend PM clocks on runtime
 resume failure
To: gollusciolorenzo@gmail.com,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261215-camss-runtime-resume-cleanup-v1-0-5a262995f188@gmail.com>
 <20261215-camss-runtime-resume-cleanup-v1-2-5a262995f188@gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261215-camss-runtime-resume-cleanup-v1-2-5a262995f188@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 15/12/2026 13:12, Lorenzo Golluscio via B4 Relay wrote:
> From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> 
> camss_runtime_resume() enables the shared PM clocks with pm_clk_resume()
> before voting on interconnect bandwidth. When icc_set_bw() fails, it
> returns without calling pm_clk_suspend(), leaving those clocks enabled
> on a runtime-suspended device.
> 
> Call pm_clk_suspend() on the error path under CONFIG_PM_CLK.
> 
> Fixes: e4a73365ec8c ("media: qcom: camss: Add PM clock support and integrate with runtime PM")

Not the correct Fixes:

---
bod
