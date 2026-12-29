Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798525878;
	b=00yrOrazrWVklhJ7KqGt+10InkBgAHDNdtDJsJzWLLmVhv5LFBZaKeugWkYcBJ2G2Jdp
	 Y0+kWrmfqpi3tAI7laBh3lY6COEWAX2HSCSLoF4EI5sPM7+2aFA1LYcTM+GkxmJ+6DrwO
	 jiNW4LpzjUL3ACDK5DaTMhSJSF06N4037Opk6JXIFMXDtjrxrZQhmCYUM/ulwCtY2izxn
	 gnNblbfBLpfJMOz3aCH7bssnqWZMhbYoZ8IHpt057aqzY7swVwkBDLLP88arAK7A0dtlO
	 FqZvk3TKgCep8VeUudJvGmzuqr11kPIs9ZWltD1n4bdrVVkD7/GI9ydlLfrFWa9+RVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798525878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Th5yIdzww7GRLymwQALb95AYm0p8VxMeSiusBKZ2rho=;
	b=bP1+0RKCxFfew+kCJSlwxOn5Tqro4fWlDrAInWNtEm4ZPL6bJtUPm94yAYLIbQCsoaXE
	 /lD0u5hfmQsLux+l7KJai9PRp4kvVTyRrW1mesmO5VtRa4r5k68kkyDAu9N7+ynl+ORZj
	 zS7kZvQtwrCspaVlUEvD0xVG6HVpaZJwCb+14KJC9zZj4iDSeqM0MjZCM1hOFeb7MQG0K
	 CMlAO1Q1x0Pug5dOB3kWjsJJi+sNkgvabq5wdSqvwQIHQGwwNPoGhJOUTJK6Ew53Tcvou
	 FYyHfZaKZb5DS/3qlfUCoXaokx9An7NrIb/SCUmBqPorOitzm/mEakOwZ97V6zq988w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=s0tywOeF;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D9F2606A330
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 06:31:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D9F2606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=s0tywOeF
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1c00498b978so3291147c88.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 22:31:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798525877; x=1799130677; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Th5yIdzww7GRLymwQALb95AYm0p8VxMeSiusBKZ2rho=;
        b=s0tywOeFgM4Y0tgM18FRH91P/AAzaPj3yD+WJMLfLvCcCWGvj9gn26O5+3rdkWJXg/
         7c1MMW2q+lY46SwOOPoNEWdH0l6RcJjTQ2UGhNw+FRtePKBB7WeWq54E4JDp+zNITPNv
         46ALP0KBmEC/Yn38TiNoEO/WFY+WAX9XzpMBDoflXBpPVuOYR/8MM3T+OmCv7t00m189
         Q/qbldCSDSgNGmfhHs1sjsJY4kY0gHlW6NT5Gb9LlzCZfdyGdNRdR7w5mh0y31uFklin
         /1to5NfphKbqfiMuIqi5mA1FgwwQvVKpic1ysxcwacIiaPvyhOvvXQ6ckMvgV6tQgo93
         pmRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798525877; x=1799130677;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Th5yIdzww7GRLymwQALb95AYm0p8VxMeSiusBKZ2rho=;
        b=Bdh01UjwFbkzvp56CVaAOB1HO5Nwc3DG2hD042RROIRXLMZZwYlLnpptPcwVYfBWmI
         JrV6MHE8sQGSR7+atXfiOttwHKYTnWdMtHXiuvF+yfZsuSO+YwdAQi1Y186HalZ9k4t3
         OGz9IYtHsyH1fNQQCZUUEelQ2ZaJE9WoyO5fgsS8CEFhBVn3/nT0oRxlqG3fopClKyhI
         6gWwzeajUJL2BdvEIG+tGSLLh6dKZreLciOuLQdgbvTAp2knCDT9w7s5WYfs28T6wgpk
         D0m4xJg21wFz7wkIAYU/nFitA2Jn3Kc3V5YSz5dbwOp1z2qpWZBm1Sz2q6uYUpIAsgxZ
         trOA==
X-Forwarded-Encrypted: i=1; AL+hErGCU1spd9Q371qF3sE3p8V4E27lVCuYgJ1ampRviBl6eg2GKBYlL+fQfZIV8Ji3B6F9PU+haJjGZtX2WGEv@vger.kernel.org
X-Gm-Message-State: AB4q+uGJ0RDJ0wnCNb2+yGESsegTs8hxB+EDvZEgN1E8Dl+5BewWsjqY
	0VAb2eNL+in8ongY6aIO9HJoMUSgM2YWfYjSfEvfeiUkeCel1itoqA8TqWLlqkwieOk=
X-Gm-Gg: AZFdTZc/lnJKBIuBI58DvkyVqmaxQE7Bm83j9v2c/uaXzPLiqTGQp/NhXo5Cj1A/rRw
	9B0ZvOnt1rOrvySVMI/b2MekYxSHTLN6A+fZAIURwjGC+Jrsh++I7guxPCMXsk+l0M/toyQfnyO
	oI4Pelq6yqu9F11gu2yUVkJOIYJI9UCxhvGptkzval5Ag12zz/VAii4LCoPkmjvKwvkzBVZvwSv
	Tr/zMPlmzcWbkjeDzsWGPTel5TXhSgrS04F8dK/0zuCG7M1tiVYK9Nr2dUYtuhk5+MpAF/dXP20
	kqdO43h/T11XJZok2nzVaM8ypgxRZOFjTJgaSHectUnnuEEJ2wMzRtCWcASLFDMtsBQSTsdOsxg
	CxBhynVtOpYeXFm3wbrKPauQaSjyPKiCOF2uzoAKg+16uVi4/Nl3Z8875wh8PTzqhUuOhyTZYvH
	F+ebiLc7278dsKfWRFShlohw5gTgfYX+K4jWjLwe7pqhkRpGm8Um0Bs4Dkx8hKV1J9hQcqi7GTH
	7n4uxwjtSyucTRm2H2e+RX4L5iFzYe1NscDTCr9PK/FGy55LV/jB1FI9vJqexi3fufxfxqztsjP
	q5NQpkP0uTW2EaO4HspyeM9jWZvFv9BrgEGXWTXBmecPcfRMKpI=
X-Received: by 2002:a05:7022:296:10b0:1b7:ab79:3321 with SMTP id a92af1059eb24-1c8b6996b99mr23436761c88.9.1798525877098;
        Mon, 28 Dec 2026 22:31:17 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm86193535c88.9.2026.12.28.22.31.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:31:16 -0800 (PST)
Date: Tue, 29 Dec 2026 12:01:13 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: dmitry.baryshkov@oss.qualcomm.com
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 02/14] cpufreq: qcom-cpufreq-hw: report the applied
 frequency on OSM platforms
Message-ID: <azNTsR9OIGzzdR7I@vireshk-B250M-D3H>
References: <20261223-qcom-cpufreq-hw-fixes-v1-0-5ac11efbcc23@oss.qualcomm.com>
 <20261223-qcom-cpufreq-hw-fixes-v1-2-5ac11efbcc23@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261223-qcom-cpufreq-hw-fixes-v1-2-5ac11efbcc23@oss.qualcomm.com>

On 23-12-26, 02:18, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> On OSM platforms with an LMh interrupt, such as Qualcomm SDM845 and
> QCM2290, cpufreq_driver->get() returns the frequency from register
> 0x704. That register holds the LMh frequency limit rather than the
> frequency the cluster runs at: it reads 2995.2 MHz whenever the cluster
> is not throttled, whatever cpufreq has requested, so cpuinfo_cur_freq
> reports a frequency the CPU never runs at.
> 
> Bits 23:16 of register 0x700 hold the L value OSM applies: the request,
> capped by the active limits. On SDM845, QCM2290 and SM8150 it follows
> the requested frequency and the LMh throttling. Report it instead. Keep
> using the limit for the HW pressure, as it describes the capacity
> available regardless of the current request.
> 
> Fixes: c72cf0cb1d77 ("cpufreq: qcom-hw: Fix the frequency returned by cpufreq_driver->get()")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/cpufreq/qcom-cpufreq-hw.c | 26 +++++++++++++++++++++-----
>  1 file changed, 21 insertions(+), 5 deletions(-)

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh
