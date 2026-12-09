Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809243;
	b=xhC+bExKTubsGa+FUF++Mu0ZcAsGyiECP7lwQ7tbphBKMxSGRevgUi4mHLlPYic09RFE
	 Wvpt6wzD+iXzeRE1ggAVwPDoAiCBW+e9OnxNRNKt4EYwcn3m2c2ue0Kx6p6cwMh9/FOts
	 7rNrCcxJ6BeZ/TWx5b5mDiF92YwkgtK6FEKrqBrkhmqPqO7POU8lYs0dpQtOI+lEvvAcu
	 b0gxvW8rfOn3KzAxfJbzPn1xwGwqiqKtM6Bz5RRx8BoujdAZXcqmnaO4r88p7y2Khn2q0
	 +2awSba+QbN8zYHGaFsXUuBld2x+ly0kOwzq2XGq1IZx+5PwH1kAAYU1IzT1UcfOb4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809243;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=m1NoTMXs0xszFroIpyLeFOXWbjvw3UlAcIJALtqZIbk=;
	b=wDXVWwXhHlZ+zySF8Ho4TbGUKEWsJL5pYqRllXNh0QkJYwrQfBb0IKzO2aR78GcUHZL2
	 KjU1grj0iOvzydU38FcfMeWFIXcLXWf7L3in4AhqhW0XNgncluyRTv+P0Nyd20I0974yF
	 sEBlXC0PPki1aTETxzRRhI88iW6Z0k9KoRzlFwLD2M7b3S9N5PCxDygDWeU6U3qCYMzec
	 T0/ez8iddoI62KQW1jgupDcYNkH/VoF59tFQ+oMgMEPtItDl574c1a9M0O5D9igsZO8YA
	 /qEiqSQZd4ckSZpLDa3vxmOVg4sKClCT19xW0CBZT/2Fo2rI7tS1AaJ5tT9mY7pRkQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pydj9uUM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eTySJuo1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0169B606A32F
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 09:40:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0169B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pydj9uUM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eTySJuo1
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97a5Vx3273140
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 09:40:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	m1NoTMXs0xszFroIpyLeFOXWbjvw3UlAcIJALtqZIbk=; b=pydj9uUMXsiz4T1B
	dJU1eWHLQyA+jCUz/mVIvhWq7/roKhY4/CctY4MWTvviHgj3sBTtvtQ1iYdFm+m8
	3l9gStfHEGxgF272SLDLJMH8JKJXSkvcKWizaUNCVasbiz0+vay1vinApGLlKGbS
	BTcYUAYhMFlTL2oOGGvE4Opf8C8+A4ReaVZ04R2DNaHEV+Vrtm+UIx9KKcrnzd6o
	kh8Jj407KpM7LJ525+Q3MKf2/5T+R63ITvbWVisPOM3aMYLDwaXm1xGfvHAUqSI6
	OT7PkyJ+PdjT9GtgFcN1l5NBeDAQaCPK3hL0j537wp+wpu0Je1W9jKxaH7f1Sn81
	a8TQ9g==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9a9ug3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 09:40:41 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a82728c30so16133285a.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 01:40:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796809241; x=1797414041; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m1NoTMXs0xszFroIpyLeFOXWbjvw3UlAcIJALtqZIbk=;
        b=eTySJuo1jj1YmcvV6eUTm6RUxfVhVkB+dKq/QMBqwvEMFHg1V5Q9UAJHoYfb5lXClO
         jnupLe8nNh7dUOeSOqKXIJ1749yTRbUTe6wd8Euf/BhcptsrtuNZCKwDgZeUWOwJHxzM
         9C/DQPUagjXgIOAMFcZTMCDmkGBRh7ZygY/vhPsZhr0q8bVv2/h5yjKoyXg231A9cr+4
         Cdmb95eVIzoo0PQwlWtRsN7vNb1TsgEkN0IMebDk8ptnL8LpOpfo2b0YagnE46D7YQ56
         +VCRUgfT2o06gsl9Sk28fJQ2Cje15P49H9T7M3YMTf0VAn7tb9rV8u8K+vEiKvoqZWCL
         vxcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796809241; x=1797414041;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m1NoTMXs0xszFroIpyLeFOXWbjvw3UlAcIJALtqZIbk=;
        b=OL3TV/VaIYmzXAv5XhAJyTChg+bAWN2qWOPKV4FNnEnXwpuZD/Q7p/DcrUUIvwFqeE
         ve35bnvp4XVSGuYG8dPvsWYiHP1JlKAS/iWBoV6om5bASvkpTz/GmrJDI1qtIYqrMrN1
         CJ/1Tga8N2KPp47wVmp3d6CzRkspFJmakFl+L0h4CCXbksNKidxST9MH89+M1KRIgrlu
         5AYK1Z3bSruEaU0z5QZ2KFMJLtX1eppcd7MCpTO2I5mUt6Sb3WkmW+6+7ex4YT+q9afA
         qUbrSch4Ju9khxvSn+JFfGBkvYN9wq954xEdetDSuB6DVkBrnZNSYuNYjb9HIpnV4Uh1
         6UTA==
X-Forwarded-Encrypted: i=1; AL+hErF2AmAKSNNa9KUOOxfegBoaJIbq0XGtFkjQYc2g0xC4ZSNsp9ralZH8nOeZbS2n5dAyDsJEI5teCBTE2sk5@vger.kernel.org
X-Gm-Message-State: APuU4Z9GG239LWi7v2cLl+AiVLkwv8yzqf/Le+Y3oyCh4eUNEfiu8sHx
	hFvZvYgaBcyAb6v/oSsI+tL2XselDhpRK9TX/w/9XgZAIZBqhCspVgKXYbcRODLfp4UysbbkDQX
	4IcDqPg8R+WnnwOyUslGfFH8+OssZ26bAnMNqgJ9y4qav5Nc9E7lgHYWeYx9r9y80DK7p
X-Gm-Gg: AZFdTZcEmem7qOcNmo27wZL7+RKOELNxo/1V/EdNT7o0oGIIU4c726rT5mK9FUmWDyM
	2loUYHnwJRMG9PMTk8+LBnLQAE1ZzdrX6nusCnX4rqOXTDVGdcGme1Y/Kulm7+ZohWCvuoSlIrM
	nar+d5rL8YBV1U+GYzgTvj9ANhrW7H3x45l1KEHHHMGpeNvQVAeYA6nf/4G97ZS+DdgJmWbe5/M
	xNeqhr5IH99XONvlQeKAP1gQBj9dsXk9y1selvCmLFSpGLcpi7cfCZWaJ3ba/LZG650MkorRb9+
	JJdtbqcXqwDk6KoA3LKBePVF4+RNnY7ySA0ouoACS4uRxkl1Ey/gxiKLBuJGFvBGoDBnmz6+9fm
	jqH1dsQH55sGTudqEvgrWIEIfc6F4P7BYilMHy7V7woYPlr0GCylEsQyBr5f1EYaL7ysMgg==
X-Received: by 2002:a05:620a:4623:b0:949:7a4f:1604 with SMTP id af79cd13be357-94ac943f9f6mr146574385a.5.1796809241107;
        Wed, 09 Dec 2026 01:40:41 -0800 (PST)
X-Received: by 2002:a05:620a:4623:b0:949:7a4f:1604 with SMTP id af79cd13be357-94ac943f9f6mr146566685a.5.1796809240101;
        Wed, 09 Dec 2026 01:40:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be666410a3sm542267a12.17.2026.12.09.01.40.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:40:39 -0800 (PST)
Message-ID: <2352e127-ec5b-4520-84bd-c19b0a440d44@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:40:37 +0100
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
Subject: Re: [PATCH] bus: mhi: ep: clients: loopback: fix double free on
 multi-TRE DL buffers
To: dankdown10256.dev@gmail.com, Manivannan Sadhasivam <mani@kernel.org>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Sumit Kumar <sumit.kumar@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org
References: <20261209093116.39035-1-dankdown10256.dev@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209093116.39035-1-dankdown10256.dev@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b192219 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=pGLkceISAAAA:8 a=HyhCOzS-3OcrjAo7uegA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: koYs2SZsDkqJY-5XS74PFB8vOxZUnPDO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNSBTYWx0ZWRfX9Zlx2aD2fPCv
 rKqBZt2NE++S2uJtA9Fp2Nrx0yQ9Lnw601Z7s6wAb92kFGnpDROR24F6aGY0HQXDg31slMdtlab
 yOEM1DCyZYVAfW3kvpjy7/lBf1A/HjD0j548mTKy5EbsUc9T7+IjK88jL1OnkJBoIhSxBUwDoMN
 b1rwM+CQMk+yNORT3/kVQGY5IZR26LjRCcP7Slw0QJ9sqXSh3GgvIZeaT8grixaRv7ArWohEsTQ
 ukRmRiZk/EbQZYYGnBKoWBjto33yoNAjxjQEHexIJLXTgQtmh7Mdw5CjSOdGyuFp0wEO2q9rUKK
 vfPxCU6oYuJ/URzJty4p7Jo43NVjEcIa8NkGOxN8IoUiOGMUD87jILDwwyRUkIdCwNIS3Lr2e4c
 mRxrzhlpI+SXpp7gcwScYTeZGoIKITVP7K6Jg32is0W73cd3CIsmGtO3X+F3LqiIa1cHq0ZRC9T
 S7n912TB92MY1pktPiA==
X-Proofpoint-GUID: koYs2SZsDkqJY-5XS74PFB8vOxZUnPDO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNSBTYWx0ZWRfXxYBHesmC6eEu
 Ukfi7KDjiHwf59nQRKe80fF9xRHh7JaSRVMmymHSbKCsq6iSjRa+yKoxwWr14koyfJGcYUuCfPh
 3XYTLoBQLn3vdisjJulM6q7/4gKsefE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090035

On 12/9/26 10:31 AM, dankdown10256.dev@gmail.com wrote:
> From: Lucas Poupeau <dankdown10256.dev@gmail.com>
> 
> mhi_ep_queue_buf() splits a buffer across several host DL TREs when it
> does not fit in one, and the DL transfer callback then fires once per
> TRE, each time with the same buf_addr. This is documented in
> include/linux/mhi_ep.h.
> 
> The loopback driver frees buf_addr in every DL callback. When the host
> provides DL TREs smaller than the received UL data, the buffer is freed
> after the first chunk, the next chunk is then copied from freed memory,
> and the buffer is freed again. With the iATU path of pci-epf-mhi this
> happens synchronously and deterministically.
> 
> The same double free happens when mhi_ep_queue_buf() fails after some
> chunks were already sent: the completed chunks free the buffer from the
> callback and the work handler frees it again on the error path.
> 
> Track the number of bytes not yet completed in a small header placed in
> front of the data, and only free the buffer once all of them have been
> reported by the DL callback. Also ignore the disconnect notification,
> which carries no buffer.
> 
> This issue was found and the fix drafted by an AI assistant
> (Claude Opus 5.5). I reviewed the analysis and the changes.
> 
> Fixes: 0b1883ca75c0 ("bus: mhi: ep: clients: Add loopback driver for data path testing")
> Signed-off-by: Lucas <dankdown10256.dev@gmail.com>
> Signed-off-by: Lucas Poupeau <dankdown10256.dev@gmail.com>

nit: double sign-off

Konrad
