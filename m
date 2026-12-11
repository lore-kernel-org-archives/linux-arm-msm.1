Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796949418;
	b=SCZNRdxCnag6kBBUnUUYZcnlRJBViTw1b+nmKV9NVg3OvbW4ofkIAI+drFdxhtrYvuBZ
	 z3PoYOX+xycSz/B14Jlnxk+3GfJ9lW6GqAi4vcLbP+YNTL3AlxTA+9fBXVwZmOGsbqJT+
	 84/V7WGqfXFfXsxUkRxjDGI/ZP24AHUqWUqh/3nWFvYX244RH4Tg2C5aEfBaejKwDvBFV
	 9SJHQ9y7H3mA8gGDo79LNyl2b1PElDjYJQ1NhE8Kj5VYp0YkOQwxsJHIlbp+fnlVVN472
	 yWfRbrubAsn9w2C4IXB/Qfj6zRnV1D3EYz+/AiVYMypQm+GDPMsEyNj41yXgLIUnvYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796949418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=PSbk/bKSsNBb/08ieEvpecbtqnIOBvWfPrF82c3Qi+o=;
	b=1Z4xfi8UKWA8Pu4r7j4ql3LDcsItLRv5Vb3pyGYxdFcbXMcHy1cmdGgKwlYiTnwHOrWN
	 4fZL7EsX00fF2E3tYIT5FrF6cTTDLOMBYlCt2HUOswB9/xMQVg7owghn2yQ5szi7ynTpV
	 V4Fkwv2Yaalif9w+DAOjU2ceJGpk/dp9/QXmiGYnP1KQ0Tp9jGTQ43QrOitWEOfxiEeft
	 oR/uDHvszmXb2GHf95OyNERxImBIkwvL2pjMf6aCxMHFo8qsNIOkirNpn7xc+iTF/yaI8
	 kdxfd8q78ZwzvetMqPWfa1VGyDwDgM/sH1tk/vvYGGucKe5Yb40P4JSTFbWbvW2tM8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="R1Mi/fiG";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C12AE606A325
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 00:36:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C12AE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=R1Mi/fiG
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so3533285e9.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 16:36:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796949416; x=1797554216; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PSbk/bKSsNBb/08ieEvpecbtqnIOBvWfPrF82c3Qi+o=;
        b=R1Mi/fiG3h0JM9JpxFaUApXwxHkj+r1nGsccXr0QbH7tp4jNJfIeb9B2Qku5tDHrsa
         xI/QSp7//g26TTImQlElZorXBLX08o5qJKsAg0bG6BRfzadRumH6ab+uCAjQ0uEZYsXp
         t/7BV+/nPCJKRyBNVSiZiAgT6c+8Kl/z5I/bhARxp7z5ySW0ApT0vU+Ij4Eo8HX8POyd
         zS5eGA5FhrLENPsMO/aWeidMgP2D7wt5mN8wR2cdB1s6T1eqXlWdT9rvadFsp9UX8ur0
         YL8ONzZjLwOLNzcWtNJyZ1Es7obKTJyAJSs1e/xw5Jt1T2wJcuyrSyJrb3VpOyARH15m
         q9lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796949416; x=1797554216;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PSbk/bKSsNBb/08ieEvpecbtqnIOBvWfPrF82c3Qi+o=;
        b=IIFbF40sgwd6LNO9inyzrvteKkYA7JKYkEqAth6EVqWWRF+AA2ztlYRREpmsH0lVzn
         d6sNY0D/5Yv9jImm1WNFE28j8NidEGiUht4i539nGpoLXeptSTKXUgPD5zoRxXRnzXEh
         fa+uZ5RtCZqbWadXfHUfDEOh0KPwzFRKdjqxB7WrgUdok10fdAqz/HV+jCtuKTZN63fa
         Wtt/xxVD8qD/Pm6E2ifUBO2XMX/pldL0lVI82czN0FIgQNBO2ti9leTonMOgt0jN7qrw
         QbEur9OsKsyTwyHK9XZcrlDU13r73RrsOEgU4nR1HxQ8MnvJ1c/LVvuSjvehTvvJdxkZ
         bFsw==
X-Forwarded-Encrypted: i=1; AL+hErEpgmgNsGNB1HHjykT8OiP0SsY36aQzrpNIKZPemIzzIb7gphIp5gSvROaQGuBbYYVEYSSLDvjwVHvohPxx@vger.kernel.org
X-Gm-Message-State: APuU4Z9l28XvhL6l5YtdnQqFNASXFzLytXAJ3Qz6jY3JH155z0aI+ug0
	ae8xDVQlAJSiay6pS1lD+ULp4Z/y5p6KrflFaHCB8EEsDX2Nin1fUgxjWsUQMFucwBY=
X-Gm-Gg: AZFdTZfEdGyY4pCaT0fXR+CwwWrQBHZww8p6MIimuvGELFilDZcfD7bh70mAW37GUjd
	chE4s/0G4E73N0kVlgoBHB1CjUpxLJlddGk+LjFbF7dKdeamxrxjRZA5BBBqMCJPDxRV2emBA20
	HcRHzd91JFdtFCtma1DQEdAM00R2SoqGorp1g5BvUvcRDbS+YC60/FGYjWre+2CofXVVsT3LEU/
	G2vtjQ8ujEJ/UKAz1MS+RTrXZz1NeFBNbWVhc/g46cneeryCwaVtaij1cW9kPatgrPkTr1jmXiQ
	rgSpwsL81V8gTVcJAfQW+4hVHzsVi0kE/SBiG7GAL5BnoJJnFmNCu4kUZSBf+Wen+6viAI379aM
	W9/Ibq2LyO0h9p9kBTTgkQs0Q7El6WvzMTWnP/v0PKZCC9HCoTFzNYDgPfDNqH9uvmtXpQ2jtCf
	ubjjPY4u6a7js8STTFaX/vWicaFY38G/UAc8Gbd1Q3Sa9d9xLXpx2z/J+yrfkZ+ngGOyvpQJE1p
	zwsU50DuI1xhmjods97Lgoh/N1YUdSccew37HWYXp+gXwR/f/w26ytO3kRHiCVwJHYcQkXHMlrF
	jIxnFc5jhMz/Dq05tMfMJDdbq8AbI/UNDUYt6GY0
X-Received: by 2002:a05:600c:3ba4:b0:49f:e772:6ddf with SMTP id 5b1f17b1804b1-4bc27a4ef4bmr17761225e9.32.1796949416022;
        Thu, 10 Dec 2026 16:36:56 -0800 (PST)
Received: from [192.168.0.167] ([51.37.173.20])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b33eesm1712011f8f.9.2026.12.10.16.36.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:36:55 -0800 (PST)
Message-ID: <9e14dab0-cb4e-45c4-a763-6a7652c8e62f@linaro.org>
Date: Fri, 11 Dec 2026 00:36:54 +0000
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
Subject: Re: [PATCH 4/4] media: iris: Drop duplicate defines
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
 linux-kernel@vger.kernel.org
References: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
 <20261203-iris-core-open-error-fixes-v1-4-c932ddcee73a@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261203-iris-core-open-error-fixes-v1-4-c932ddcee73a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 10:22, Gourav Kumar wrote:
> Several defines are defined twice with the same value, either within
> iris_vpu_buffer.h or again in iris_buffer.c, which already includes that
> header.
> 
> Remove the second definitions. No functional change.
> 
> Signed-off-by: Gourav Kumar<gourav.kumar@oss.qualcomm.com>

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
