Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797124597;
	b=wAze93i72NPBQdwH+Rj267OyxfsRZeFit1zDNyEd6utgNPp2IZykMgPDsnuLhx0VgTSQ
	 0iapZ7h58Xh6EikLnkGovb0nN9zVRqU86ROe0zBl9pMb6Izocqd7jTy1jlFgStWhM+asf
	 6xXxLkOC6iyCnMu2SbbLMfkNrwUopDoonGbmIhVFnFr1s3JmE8MMhGpyUDAJw3A19Tn2x
	 hK5LTqv+Sgx1Orxy7LcvbYyRlVbl+jtsxb+NpwRYAZaE3oW0+PWbA1K8QMMIUweX3V56U
	 tit5ttIsOJzkWD8aUOILnEI/uEpPHbM1LUL+Q6WjGY0/7iJyHO3qEI/3u7GHvbBYSVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797124597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=/1/Jjn2cHcufKGliplTOEcerzqryROoFD76m6Kl7K40=;
	b=Tdy2186tKAErHXta+VLQ7is1KW5ZxwisLgzWv8ySUbfbVNWf2jvAW0nfFAcmFD5bdWVU
	 idTfoBCZuzXAwosHixPutUGpwlUspHdox9xMFFYG288kHaFyqBmk0bG6PoRWntvCOnawT
	 qAWqRy/RYYyrAtvO/4AXridm5+hsPd+C/VNOqfEW9Miveq0Zwg8Qpll2HE2Bjx8/qWmAk
	 WNqmpGyU7VPItPpAiKIu9/pYellsSNekUNDSZNGL+j2DaN68U6yJMzIz0lk54weNxi5WQ
	 ATIYT684p2kTg2SBcRqZmQmGOIeihJA0clLrQSmTkxIkRsgRd1lBA2IZ7QR60cKu7sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lIkd+ROI;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE2B606A32D
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 01:16:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BE2B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lIkd+ROI
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc2bef5e0bso13676035e9.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 17:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797124595; x=1797729395; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/1/Jjn2cHcufKGliplTOEcerzqryROoFD76m6Kl7K40=;
        b=lIkd+ROIit+SnG/e8QqpZbkGnyZdSoMWe7Yu2hVPJHsFJnwvDLujamKt5A5GBwN+RR
         bKpszXZb7CS6LC8rbOhmI45NQbqYz9ht6j15PcY9LVt1lkC4iBoVN8Y8ixFFHS0Atewx
         sV87f4PRzHH0SjDoOFRw2yRHZaXPQFQR+FIYLvURKKv4EgreMHJiMokvet8zOLC2MQna
         bqkHbNyu092Tdty6Tjd39TK3VgFBtgrdXSw+oa8Hq8BjT5op46HMFGkNU8F2aLUMUKni
         PeS4BKbd3Hknv3UeSXDX3Hww0/aavJaVVyHCTZ7hAKiDGGpNTw+wlGfHOyQeyAOARE5a
         ffEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797124595; x=1797729395;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/1/Jjn2cHcufKGliplTOEcerzqryROoFD76m6Kl7K40=;
        b=dBOaD0KdSKkfefeq050rP0mJ65KU77NDHnRQpvVXXBxUhOGgeoi0wqRDTlxrjWmIMp
         m8lDuKK1h8Nih7ebsOC8yE+c/hIJ8a/89hiuSmlNuAUta3rbbFHTo4k6rtW8rEFDzRDO
         kVmIPGwx3omC3HVxYdP4nRajPpZL7vbh9BpjXOBBxAC9KHumlFTVX8SiPdhqOEAkRTPB
         d9nMl6xLtgXwmZtBKsihvXO8yqCLitPmSMbfzS+ez7ZeNtVM/n65WsvZanEUWgixJbhM
         arzwKbrkW2sTkWyd2h4ecbgzh+gHkIQIoSs1j9GLF19L6ba9K6wgm/FLbrSXSU8V3gRB
         0YZQ==
X-Forwarded-Encrypted: i=1; AL+hErH6XNrzzljeTWLmvJw3AiwYT7S4CFkBMV25g3+khxTfr/6+Nqww42yr+n8FxuLpmzj73WpkKp43B6Z1ViLT@vger.kernel.org
X-Gm-Message-State: APuU4Z9FPqQ0SkBc174PUGiuBhRIgAacwZ+f1Kk2eGhAGYcjbdJvQ6dC
	tSxvuvs1jJv8L1ZZMeim7DYrXV0DIGocEdrXYMn/VOPZpCW3+EBjznHG4hkwwpUNUQk=
X-Gm-Gg: AZFdTZeydKeqkBTsF2++xwVNXXLcqBryJobYdDmw6v0AYkI/qgcHSUZ31yl082A3IU5
	ptuQJvQxg00UeUImpWzZ46ItivYODKJh4nPCXbikI+ZwgsJH98m8KDHCSNHiHbV4nl77zFnmaRn
	FGECN3H+LybUY6SVnA9EAGW56tjxqig3zB1PloqWz6Hf9NbUSPtrtHPzGsky5KghrosJuC4O9N8
	sHlF3377SJKXgi1U9sccXOh/XXMfuV+SM9Ba30Lyh5kMu1T9GPa1PRtZX0UegBsJHNy1hyq8cd9
	GjPcb2nR7hxE3Hb2X+nWEzil7RA1Jz8FWrfXQMxms/qE3MKDeZR2uiZaqP1ZEI112pVv7cy/12p
	Wjk8CXH4LE9Q31K6Qt/8F0QdfJTSzxKeQGxftwm5vBOaK/9C55JOsBKmz7gqtT3KaDOk6LhJt7p
	cxDyGrd/yT9W0WgldsPKSTNbxpeJoQiqZpxTXV/iv1bcQEFBn1+o9xNGgq7Cx1r4YKUMzIpO1o6
	nJ10g6Xccibvbqz6gqaVH5/GwLGAZlKFlnmpZFNhVivHssR2CcdObfiEms3WgcA3DBWImRuYFFB
	iMOfvsYzFAqb2CQDZlxe1b7SkeG8fnobyFbYbnX37A==
X-Received: by 2002:a05:600c:4e41:b0:4bc:587:fd64 with SMTP id 5b1f17b1804b1-4bc34d849dcmr48927215e9.24.1797124595360;
        Sat, 12 Dec 2026 17:16:35 -0800 (PST)
Received: from [192.168.0.167] ([93.107.73.184])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a152882sm848860f8f.3.2026.12.12.17.16.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 17:16:34 -0800 (PST)
Message-ID: <2827be3a-e506-4b86-83f1-41a0369db5c6@linaro.org>
Date: Sun, 13 Dec 2026 01:16:31 +0000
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
To: David Heidelberg <david@ixit.cz>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Todor Tomov
 <todor.too@gmail.com>, Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, Allan Siriani <allan@fatecpompeia.edu.br>,
 phone-devel <phone-devel@vger.kernel.org>
References: <20261105-camss-fix-dma-v1-1-74e9ec56e518@oss.qualcomm.com>
 <03d17da3-a7b3-4945-b5b6-fe7f65f6187c@ixit.cz>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <03d17da3-a7b3-4945-b5b6-fe7f65f6187c@ixit.cz>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/12/2026 16:41, David Heidelberg wrote:
>> Fixes: 0ac2586c410f ("media: camss: Add files which handle the video 
>> device nodes")
>> Reported-by: Allan Siriani <allan@fatecpompeia.edu.br>
>> Link: https://lore.kernel.org/all/20261104202313.72494-2- 
>> allan@fatecpompeia.edu.br/
>> ---
>> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> Hi Loic,
> 
> I'm afraid this commit made a slideshow from imx519 and imx363 
> (downstream code, thou still, not shiny ccs driver yet 🙂 ).
> 
> --- LLM measurement and reasoning below ---

Too much LLMing already not enough animal humps problem. Simple 
reversion is the wrong thing to do.

"Sorry, Mr. Kim. You may be the Captain someday, but not today,"

- Check the DT for the presence of iommu
- Set flag if missing
- Use contig ops if missing
- Else use previous method

Transwarp achieved.

---
bod
