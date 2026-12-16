Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408779;
	b=01CsbOgZim5DYsoPvHF2gew2UChzb10LGdILqi3l9tLY1DzJdc9ZDJiSHQAr5GEvIbAL
	 AIFSAlui7qOyEy2JcHpbKlxqAJkRveF+59zbo9qtSTpoExDYifB3yFKsfFli2gw4C/Yb+
	 GgNx6cBMUTqZuKezBG4+PEkFJ8AYBWI78vpXUJj1dknJi1OUjnhDz2Vaa0HY2WKbnVCBz
	 kEf5F9OCBc7Tq3hJCa/9ZbqqBRHRlRvUyPUMS1+Gh1BTILDsS48L5qCzjSCvUvOTM0saj
	 j9K7CIR/uXmaHOnqXrB2y2Nn8ZOiV+YBTu9vboUEjPPaSchZOEuKO0JVgp8DvoF6kPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=eG7eBduCJpT+7h4iPB5EVNTJgzjEcYkc3qGwEyGWmB4=;
	b=n9BqsiY9wDUVRqAsH4m7VdiRrMAbXP0qx+VU8i4UaSSivSUavkuwcqKaN5pwOimIN31O
	 1VC2vOMEsrs2L/ZwLbzm0p570XdxPtsIdxTS82goGbNbzHZ6uHkLVpRSJfOdfmpyt2cVD
	 5ExyA7sCxhY9HZO2tOnhJAQN/TOWWW97H3Lh0kD6liSevXmca/DBgMLdohldexfgKrvQi
	 romEt75D77zzXPECZRAYV1j4vizI2jlfDdx31S2drJz4l3T+sXfYRzLkN9Fzz0do7DIbo
	 TfT0/P0kyK0egGQIPk5LrhyD0XtMZwLB/J4sEDZ/x3Fb1tm+2nysqBh/3DRxwkY7hLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lqhR3mZJ;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76989606A321
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:12:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76989606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lqhR3mZJ
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48dee593f18so1245828f8f.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:12:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797408778; x=1798013578; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eG7eBduCJpT+7h4iPB5EVNTJgzjEcYkc3qGwEyGWmB4=;
        b=lqhR3mZJ7vBOx3Wn15PTRjGWz72dEE0bPeRMuYp3Euymxdlll+LN36giKSXW3uJR89
         i+EqYDsvf74X0uooCDcNcmlRcacB9EqoCmMpeLpda5KO5cI7kiPnXX1i7RR6isitzCJX
         tQvjS2Tc6vWQ6iGWShoGDxa03l8jpSstquAoibO8zL2e9hgtg2N4Ue+o6GwBU4mttPpG
         d65PbrIugnsNqWsXTC+woYmenvo0zcXZUzJLI2Sqgc8G7lXLyXre1gY2QKUQz4CgYrQg
         Whs5XvrYODjdo3dNicqCXQXq+2Ryyy0Ewmu9NtULA736ta2yHgDKEmKSI4yi6krvS2Fp
         kxbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408778; x=1798013578;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eG7eBduCJpT+7h4iPB5EVNTJgzjEcYkc3qGwEyGWmB4=;
        b=S9XWLpWwl0A0cRszqGW1mofyqmecfuVRb6Dc6Mi4Fk5x3vyHWvN7m+emJ4OFb3dilD
         apQbdqgHRPQtrWJEeOE/UzLZA1QwAO7PBqo3RYDjj0JOm+i6tMFLJsmLCATtLmfNssYE
         X9/h7ZpSt+EDMy2/Pnqk/0imYu7jW0KR1HzDn93uKW3QS+duY+lUGgJV2aogKVo7Lsnn
         b5EQTrg/31FbpQ6rHFwljXEJCR/RQIFDZbo2InQrDmjqkh41L9k4cko+4ocQifqyL0n0
         psmHzTSa7WZOx5NbOmzk3flwOsk1KSZ5XcldwOxMwsv4CJ5fJ8qGWqKhKmvmJtudfw1s
         ZyYg==
X-Forwarded-Encrypted: i=1; AL+hErHTU7CTEsZO9fVPjVX/h9ei9mtgfw1nnV7XRufqjHr1xoUa6oFsCUlIKQCk7T/5dCcOouwYHAl/lne40NeJ@vger.kernel.org
X-Gm-Message-State: AB4q+uF0rc9A5sOHH9tphZk78iYNXN2bK7HAeh7bb0o8reWVUHbx8R+f
	knl984BEDxWbUNH+i+m2lPG8Um1fynil88XuMZE+AzOfFBmrlPaRjTe3lyPmdWexirs=
X-Gm-Gg: AZFdTZezE9UNaXUXRkolRObT+6ANROA7yDhOkamrKfXQhngy1rbEKKE0bxOaZ0Kutxf
	F2ioE8q2e2T2ga8P6lSel5uWwiLZxWvrqaGLZj621AT+VqZp3kyeNO1jYzk0jO58tFwLNV/EzBX
	p4oSUol1OMwFsz4qB6SncdMhBOyTA7EIaiV5YZgvRfyjczptidP8RHRbqIzGewRSRTeXxQn3TNw
	n6R0Z3/+OSXrhJJDjK9XPtw/IfyFIImpBqoOrlcZHRYAU+ZGhqGGvltuscKma2Y/igaZ1A5gvzI
	bNJ6fAvKGD0MA/OUN0iGhFh8pv9KC8u5Hc4/qss92q8XZXTGWxEDfUl91XMV6Atfwz5QPcW888z
	gsGPJJZgaPqaqLwbesgTS4TiPlM5uNn40/9Sg+NlAubbQfMCT25s3DsjeERUC5gjDY+fE5T21ZL
	cR+gsvAd5bBHgtZBJgpF3p+IG/KBtk1cEWmYLfjRxPVSiZmrc33/j1Us9oYUXbMr6DVFEYtG8cL
	4l3Ftrc/UvTMvaoX/lKrC5FzouaibXBz2A3WQmv0rFjK20nG5Sk1LvePwL9BfFEn7KvqnMifPo3
	FvPGkD1PQrrrkPSiUL6McY6g64B1ioczAxcBpx/lU7ER0mAhpOdAAj7mdW323A==
X-Received: by 2002:a05:6000:4304:b0:48b:9d2:1a6a with SMTP id ffacd0b85a97d-4ea7a886aebmr2568446f8f.1.1797408777841;
        Wed, 16 Dec 2026 00:12:57 -0800 (PST)
Received: from [192.168.0.167] ([109.76.4.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5d4cdsm3822939f8f.31.2026.12.16.00.12.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 00:12:57 -0800 (PST)
Message-ID: <1d0a96dd-39f5-46c5-b5fe-5d256af86945@linaro.org>
Date: Wed, 16 Dec 2026 08:12:56 +0000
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
Subject: Re: [PATCH v3 1/1] media: qcom: camss: csid: unwind the power-on path
 with one error label
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>, linux-media@vger.kernel.org
Cc: mchehab@kernel.org, loic.poulain@oss.qualcomm.com,
 vladimir.zapolskiy@linaro.org, vijay.tumati@oss.qualcomm.com,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261216042310.3583631-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261216042310.3583631-2-xiaqinghuan@mail.ustc.edu.cn>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261216042310.3583631-2-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 16/12/2026 04:23, Qianhui Xu wrote:
> csid_set_power() repeats the same cleanup sequence in every error branch
> and gets it wrong in the first one: when pm_runtime_resume_and_get()
> fails, the parent device reference taken by parent_dev_ops->get() is
> never dropped, so a failing power-on leaks it and the matching VFE stays
> powered.
> 
> Replace the four open-coded unwind blocks with gotos to a shared label
> chain and route the pm_runtime failure through the parent put as well.
> No functional change on the success path.
> 
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
