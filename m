Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797157542;
	b=N6Cr4CF0NFhbzwXYkGkyoqQ6/F5dKkoin0yeNIU1bnxbgpwNnzydXI/AqPcmSw1SpXND
	 djtMqyTHLufx9aE+Ud+MttraragSH5CqU1K+TgwzbKn5yvr+YzwiYpGRXoaPVjlc8aU24
	 EyEfxgmVKEW24xFj82kiiu061TLVjWlXmIrlYTyPzXTAITey4X7kPj/I6ZC69cYYf1+Gj
	 SHsnqwz9IpBpLoSAK3oM+w6F+nogio6WEMc7FGXONES6Uz6ezncwLArX3guKSQM7Byg1n
	 dtwpC+2SO02NG8nxeJak9itPZtJhoydiGjjaDHyKf3n4fsMfKy1Av2vsmunNeSfBWVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797157542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=WeXUQnG4eyLiUBdVdmlhMwmMr3ULfZixoa0H6qKspLs=;
	b=gWgXgIeDM08fBPEMrh2J0hreQUpf1gcnjptxFyDOm+kzKxLXLHcQmELGmnU3uBigT46N
	 vz18aOL4pDeNx6HI3AHbuGsHZJwCu5KVryVI0CyM4vNVQEf7Ku2IoVGrJO3M6k/OdQWlg
	 ZcHXxzOKf3hqMIuf2BwIi20fn5aWxiJy1SkW+PBF9z7YFSHWqSvIlbE9X/tgItSop3Lmm
	 o0UbyjcDc4Y2C6ICY4ljvv8a+8PfLwy7No2c1liyTXyHDsLOtI8kD32+SlZHsKdZ1lO/I
	 51uyakOWNl0+/Ykfw1Z/XpGKUNtfIcFGa9byis7GJjQ5L6tB2i5opvRYkjMv0A8n09w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="gCw0Og/7";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8438606A327
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 10:25:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8438606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gCw0Og/7
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a9be758734so1194608f8f.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 02:25:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797157540; x=1797762340; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WeXUQnG4eyLiUBdVdmlhMwmMr3ULfZixoa0H6qKspLs=;
        b=gCw0Og/7wtjIBg0Wa9sK5YmfoQKQkUqnXw6E4ZUF6tKthWxSRth1mxIDkV4nm9b09f
         gdZld7yEtzD0Q0Ure6fRUPuvgl345K2/HRGmXV0GCf7mxo2vyLb4QgJZl+Oo02qzgVgM
         W0khMgEDOOKXoQV1Lxsjw/Eq+uxoCj+p1sfzpbsoOEkLXW5RGLU6quDSnAZx0aBtg6VK
         7N3kx2ZdUOQRS26qbYBTUP0b4xnPaGiaugdGqGBJaFhcGqho4LkFViPx7G21amd+InGk
         ARyM0X35NkMvn+b4C8qz+OdeuKc9ynuhS82jUFWvrNmk0YH5RDb3k+jXsHsvp7OcfCiI
         9R7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797157540; x=1797762340;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WeXUQnG4eyLiUBdVdmlhMwmMr3ULfZixoa0H6qKspLs=;
        b=XOOP4WsRb+OfeljddrBioVRhzLahS4+sy/pSqtcHT83QFLoc1WXu2AhAa0QAJrYkqH
         UEawX1aXCPDqbGHn6q5IBxMZfztCXgMFLENn+UTo+BZQWwp/atZDSWCUC9kBt38ppS09
         LZCDhfjgJ/6QkDbYrrIcQ7nd5He8Et8LsD2WrdS7ONTHzaaHkJpYccQmeOmJgNpc2DQq
         S6V4m5hh7CuS1ihIdLRrMDWL0HAizKB6H8Zc29fe95EROWtrE0S1QI912wnBLK7SxhKx
         F0K8nk3Igeyv+bJBUeq1HUF4EkIDEHA2WUyAV4kvqSK9HYUH48kfEPwRCn0H3+nVfNrS
         T8ag==
X-Forwarded-Encrypted: i=1; AL+hErGf3oUcvXfVgQI5Wb0hIDU78zO8grf/hR3X1YpZWupvg3GugNMWlogkxqpixvy/MbOVbPzVzSCEjVhrHvyT@vger.kernel.org
X-Gm-Message-State: AB4q+uExUSW0kOW58JDXebh3Rki1y8J99Loxh16XCrApsRbIvJuzE65S
	/dFOUkPu2VXtWV99SPXb9zraVXbSpB8thFlzgIO2ILEeD3kUtdLFD5/C0qKtDpEGeCE=
X-Gm-Gg: AZFdTZfD+3Lb+fo6LmeMdSmVy8chRgOSpPBfgigSgEv+eWpZYdBfgDkxNTWFy1ZBuSQ
	RKbHsVAd4cKSIvCMmzetnUyz8OnfPcr8vbwO6OMnl5ZwpLIBdPQrJIqr9DbAr2AJgGpU/A1CwAa
	UIz+8dpW/KBES65cwjCC6fqrQDztGArDdcn3dNz9VTkr7IuMzSYWfVn3HRxDpGj0ld3K3i8stIk
	bMZEykjuDADfFIlEkx3omJoS2MuXZYgUCVTJGlwPaFTNG+ATaNOcXrGeu9+T330meya9lHy5CJx
	7Uqh+ImTGtDEL9Yj9/wWq0LWn7eWd5a3IKVoU7Smw5a585QpPly6mhsUJZVae8WP1Mzy582piyf
	jW+wzDmwkfOw72bP97Z6yzoD3O6wtXSOna7AxO6KUA9TyNtmgukCRs073sFiDNic3SffLXJetU8
	aDpD7Yr1LxPsPeij/ODpxN9MHRv7fCHwcGL6Liuw6/E7ZU844b/JcLbRmHBNCrrp3Fczs5RiywY
	amyyT283KHXoNVKy5X3sfWByvQgfGy5PBoahGbdiEf9KHPPq4zVZcy6aeWLaZXKMGiMCOupgYnJ
	zT13DNcZMs25pcwJNNsvMchy7cvZO99Z9Av/we0cjg==
X-Received: by 2002:a5d:5850:0:b0:4a6:4862:28f5 with SMTP id ffacd0b85a97d-4e4e35ef942mr7097100f8f.3.1797157539632;
        Sun, 13 Dec 2026 02:25:39 -0800 (PST)
Received: from [192.168.0.167] ([109.76.11.222])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cff1sm2810590f8f.42.2026.12.13.02.25.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 02:25:39 -0800 (PST)
Message-ID: <bdd19646-285f-4bdd-b19f-8cf6d8353a80@linaro.org>
Date: Sun, 13 Dec 2026 10:25:37 +0000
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
Subject: Re: [PATCH] media: qcom: camss: Use contiguous DMA buffers
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: David Heidelberg <david@ixit.cz>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Todor Tomov
 <todor.too@gmail.com>, Hans Verkuil <hverkuil@kernel.org>,
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, Allan Siriani <allan@fatecpompeia.edu.br>,
 phone-devel <phone-devel@vger.kernel.org>
References: <20261105-camss-fix-dma-v1-1-74e9ec56e518@oss.qualcomm.com>
 <03d17da3-a7b3-4945-b5b6-fe7f65f6187c@ixit.cz>
 <2827be3a-e506-4b86-83f1-41a0369db5c6@linaro.org>
 <CAFEp6-3++EhtcvF2w-7tbjCiiURaU1HVDLf_ZQq7S-xW_gisWA@mail.gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <CAFEp6-3++EhtcvF2w-7tbjCiiURaU1HVDLf_ZQq7S-xW_gisWA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 13/12/2026 09:30, Loic Poulain wrote:
> Hi,
> 
> On Sun, Dec 13, 2026 at 2:16 AM Bryan O'Donoghue
> <bryan.odonoghue@linaro.org> wrote:
>>
>> On 12/12/2026 16:41, David Heidelberg wrote:
>>>> Fixes: 0ac2586c410f ("media: camss: Add files which handle the video
>>>> device nodes")
>>>> Reported-by: Allan Siriani <allan@fatecpompeia.edu.br>
>>>> Link: https://lore.kernel.org/all/20261104202313.72494-2-
>>>> allan@fatecpompeia.edu.br/
>>>> ---
>>>> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
>>> Hi Loic,
>>>
>>> I'm afraid this commit made a slideshow from imx519 and imx363
>>> (downstream code, thou still, not shiny ccs driver yet 🙂 ).
>>>
>>> --- LLM measurement and reasoning below ---
>>
>> Too much LLMing already not enough animal humps problem. Simple
>> reversion is the wrong thing to do.
>>
>> "Sorry, Mr. Kim. You may be the Captain someday, but not today,"
>>
>> - Check the DT for the presence of iommu
>> - Set flag if missing
>> - Use contig ops if missing
>> - Else use previous method
> 
> I found this nice/long thread, I think this matches what we want to
> achieve: https://lore.kernel.org/all/20250102-b4-rkisp-noncoherent-v1-1-bba164f7132c@gmail.com/
> 
> Regards,
> Loic

No I already investigated that, the LLM suggested it but, user-space has 
to churn for this.

We 100% have to change what is in -next right now, this is a regression.

Adding q->allow_cache_hints = 1; and churning libcamera is requiring 
user-space to change because of a bug we introduced.

It is also possible to use q->allow_cache_hints = 1; with the existing 
previous buffer allocation scheme and the one you introduced.

---
bod
