Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796949051;
	b=oaK7urO4GcEDjaVmSPuxjGB7cgaAM+hIyaZB7MX4weHRg3bvLf1CgjVWPikwCfplE6hu
	 tGznVi7YxvO3SpTOeijEO28WED9obiJDvYdOvOhaqNwcCpiDhDa/7++oyEpqhlZwMY1SS
	 ay2X+BesDVrzP4SZ8ShR1bjSyT2tRQhJaQS2VO9cZUez04MWWx9h2ZRR0y7qgMLIMiGo+
	 YJzEGiOM7/WFgy5XfoiDQolyG1yDudH/49C6T+/ip7QIkcaWyJED0sCbu4bHl9b5MGU0P
	 jyLAyzJdUhwoLK8IeHXmwMa++ka32OZ06Jjwgp/ySS5LpT3T2qk2QRs/McXZrkGwz9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796949051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=weM/914c6nGU+GkH7/zj0Yxs4Or3pvWd3Li2BD2TWp8=;
	b=VwsvIFR7krrPf+JVn7k8KXat1Ljeg8kTcLVk+1C+ZNExzwySW9YN9t/6qkPYjDq3mbOt
	 fdTOxsjtgpWWyVn6z5Hf6HZxNAgQbcW1sak7E0n2Jze6QWn41niPum+2HDYB8Z1FyS+84
	 8+sQZqGISL2RQI/KIL94ywaVxSjGr4gAWAmgvEzrqAY4TpUZEPmVQFO/QBmnqGclcP4tC
	 HLGOoVtwyv7A5PjkmZ++1o3J8XM2QMiHxf8plQeoHRZ1HbyUZp741MeSABM/HQ4vUPYOe
	 OGwtoSxh3lOjrQQ9Y0UEBXyEhvoCHF2fGh0tknoyQh+GwN+S4m9RJhfxKrXqjWjw2ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=djYtzq+P;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC58E606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 00:30:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC58E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=djYtzq+P
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so2945735e9.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 16:30:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796949049; x=1797553849; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=weM/914c6nGU+GkH7/zj0Yxs4Or3pvWd3Li2BD2TWp8=;
        b=djYtzq+PMg1E8sb2FF4MoGzg2GVqu+ZxM7FMRTr7sBnOVMzFuCNdaRnQNGsv02/Y47
         4yVuXnxWgR84x0DxAJkceq/jY74nDC0lz5nOr3+L444GC/RV/cWYpZHgJ6FP0WwH4H8J
         08zyXfaXxuD4aN87ZJEJ6Ml55B0EAb9PcvkLXLSSJ2qxPjnFcSstZq4D3HZpFZt3UVb3
         9j7NqSG3mv2fbp3PX6maeS4UTHhz3qBXXRLUfBqUOQBS2ym9raR88BsvUhRWhnoGhM2T
         8cHD/Mw3J9Qr7JcAqCDmBFm8jQ5aDk3IwuMkdW3pGwXFodf+WkKnadi7gfhUCtPo7CuL
         LFMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796949049; x=1797553849;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=weM/914c6nGU+GkH7/zj0Yxs4Or3pvWd3Li2BD2TWp8=;
        b=n76Yqgtysn3FYb0xeoScF+6ju1f8TFBbaEnrOrTZ8YrVoKJcvFvgT6vohaimwzFn5D
         ty9vWAKDNqsDBcY/GMHr4bwmMf5GK2TALmVe46CqLq24heTBWBscOJlLFIvtEqZUN9c5
         h/J+V8R+4sv+e0wJqsRzsGWUdaSfjyIhXpgSfQ09XFlMJALVY08W3RY1F9fDQh2yHO/y
         Ak5HE5BpWifnXf7h4G1jQO5vIk6/aCuVIaykEqNiWVXLcDmrjJzUpq6BaVsfKKgxbB03
         b2/cyo02M0RvgmVmeCubei5bI9hnVDY2x7qaqOsBnZ6osyieWmPbd8fJfB2vRZ4cTRwO
         1VBw==
X-Forwarded-Encrypted: i=1; AL+hErF+6pXe7oUhVkaXu2VgQuNW0XLlUebkua4Ryzdujjr+fT1lZeMirl5hE2LtVXIxN60NInBFSb7S7QrpFihg@vger.kernel.org
X-Gm-Message-State: APuU4Z9sAd3k4h+jEw5OWj6PefdjLBmR23W9Gm6V9WyCSNZLBAOD8t4s
	9tEAcXEJKWu3EUm3XlujGCBtxkMHHzZwmZ1AaP4/J7OYNOKuAkYxdxeFT7K42XPO1T4=
X-Gm-Gg: AZFdTZfAOzqw25uQLCjtHTQRqWkutJoCHqmjOVexKqFXWDcruX1ZdjK/HMyQvqNOR+h
	koM+qig2gcOA+AuhrNJOH1mgMUaSJAcE2u+tFnFL/BbNZou/1i/6vmd1Vb6JBP2QVEMMH+rpHOZ
	wc7cfGKGyw23APBAmkNUTc+VFZWCmvyWnrGVuFRM8x+hVxV+Jh5rWvkLf+mnSn5Zcz5fRQlphHR
	UTggEHJA2VVHRRD3KeZlGQaE7jIcONAA9Tp4T+cx893mIoecD8+EL/B+ri1ak9CLge2DmYsroNj
	t6VRTZbJY5wYKhWb4cANqfLFeKHZt1Tiseyk9bdID30E5GrD5BsNUuMgE6EcLAl75YiCmEFQ4i2
	/260pf3BCX9NVnMhutiVQ0uXfxop4SlAz8uwK4L+xWQ/OVsmCX0bPN4Fv8yGuZ/EgAO3MQzm5vy
	sS1pj5L/MrnisqLXUEyG2HIpEZqDyfUIykYXzTNHiOCd8CWCPnt5wpuNW3EYQJ/SQ4QUzv1QVWw
	vF4bzEYfRGHmUHD6R+8v+gQK/OnL02S7wx70BVRDnIvLK3bWCXSEOR7EFh3TMm50e47DfZw85kH
	jgir+FxajovviN1Ace47arf6yfInBa77aZ4MaKasxAmBM6hW1oBKggKhA2cJ/w==
X-Received: by 2002:a05:600c:5486:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bc27a34021mr17016715e9.20.1796949049315;
        Thu, 10 Dec 2026 16:30:49 -0800 (PST)
Received: from [192.168.0.167] ([51.37.173.20])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b366csm1808097f8f.16.2026.12.10.16.30.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:30:48 -0800 (PST)
Message-ID: <b0b65929-7c1e-44c6-ad13-80ac64719c55@linaro.org>
Date: Fri, 11 Dec 2026 00:30:47 +0000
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
Subject: Re: [PATCH 2/4] media: iris: Fix NULL dereference and leaks in the
 iris_open error handling
To: Gourav Kumar <gourav.kumar@oss.qualcomm.com>,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Stefan Schmidt <stefan.schmidt@linaro.org>,
 Hans Verkuil <hverkuil@kernel.org>, Vedang Nagar <quic_vnagar@quicinc.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
 <20261203-iris-core-open-error-fixes-v1-2-c932ddcee73a@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261203-iris-core-open-error-fixes-v1-2-c932ddcee73a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 10:22, Gourav Kumar wrote:
> The decoder instance init uses the format structures right after
> allocating them, without checking for NULL, so a failed allocation
> crashes when a decoder node is opened. The open error paths also leak
> memory. If the instance init fails after the formats were allocated,
> they are not freed. If adding the session fails, the control handler is
> not freed.

Break up your NULL pointer checks and your error path fixes. Also nice 
catch on the free() of NULL can't believe that code slipped in.

---
bod
