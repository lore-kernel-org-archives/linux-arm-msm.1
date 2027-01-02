Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798902151;
	b=MgXL/q524Y/3XpUAKmSvE1ylCu7jybC+LaRM91aHxkH3NPhJTyfZk7dTSeiZz+KrNhe+
	 xXZcVkv68zRmHEx1q64zTJHCz9m0YLvExygrY7Dlb3pUeyHDFt0te2vbYdywIDAzPTnEN
	 /MIGV0gvUdY4AFVOBzuH80z5iYab/8UBHCuppeQ54RDIsiWi2lUDb6mcRK12tH/BE8zQu
	 p4j5jSbBV9XcjsLWjEEFs/pDhmbG8E+yJASvq1w+Z3EZksG1dfVcFmLdHd1Xuy7tM5d0C
	 WckjxwnfFr6Eu/Vt9y/eTKmXketywNlEj/KfVxY9O0OHm6qxYUWzaOaFqIhIcIRuCOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798902151;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NwfanHPAAM7njkamPHmX7hePDpB2o+i0HQFCrAehcA4=;
	b=ENpStRoiDis0v7eD2KYaUUIIiuE7rB3DvspVPhmtR7XpjqSfBvUVM9uhKNsk75VnqLRC
	 KAmCp3E0yV71g6+vGfRy7ilbB5NvAsDA7w2u1dJ/Z3JgIw/2WGaGUGxNhWazlt8otdRs4
	 3BS3CNyOBLMG4v16NjJ7nhFJagr0mU2H/Aa/oooHZPVSEyFOBKsLarne5xIpfz8xZGTbK
	 Vx4qadqCZuGPv/k4Um7i1zRsvfwsHr/I2ocoTW7nc0wjuvL6YUSbeSZlP8KEXv557uzND
	 9E/DiilSKaShELbFTIktvI2nf+SGeliPreQlV5kwcl1+/LqntpnydO1fvFs1zgPxCQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hPt23pb8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a1aC9KmT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F992606A31F
	for <linux-arm-msm@vger.kernel.org>; Sat,  2 Jan 2027 15:02:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F992606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hPt23pb8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a1aC9KmT
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 702CY1nl2834035
	for <linux-arm-msm@vger.kernel.org>; Sat, 2 Jan 2027 15:02:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NwfanHPAAM7njkamPHmX7hePDpB2o+i0HQFCrAehcA4=; b=hPt23pb8VCixCB5M
	azeNZTyvG5M/bKs/ftqUt/NaQSM4GxfUqItHaCnKR93PYeX7KLJn7CwmqqjP6/iy
	JQbKM9Lwc8Y9pbeUWeUJn1PjBm5oLNY/+7vLrvHQM7tPfLZuT1ar2sMri/bQ1yj7
	ovdYrbOUUUjpbuSDasMKxsRBnU16V+GL5Q9Q5BZZx6N7DrhgaxcN7LkFlDFncKEX
	d340BNWx9fU0rMwwLoT6H8iJiq9i9o1A0NhvyxOOoGGVY9SIhBeq/iB6F4YIR2hS
	vmuvckF1E5qlSabKmraQy5xXHkcYdvirMhm1dSFK1UaQDPYPO4gjgGwf3m1dF6BD
	orWFhg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jxr8711ku-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 02 Jan 2027 15:02:29 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bb93a6b92eso11219129a91.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 02 Jan 2027 07:02:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798902148; x=1799506948; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NwfanHPAAM7njkamPHmX7hePDpB2o+i0HQFCrAehcA4=;
        b=a1aC9KmTsKNDPy1zKRur/8fD0nGjlup5gceNhLgrfQSFESD/SOf86MQguTIpXx/L2o
         iAyKXBDuIfAR2oxa9Nk9Yv1mbYV9t/O4oDio7AXpOannM8OW2zQAZ8m38Tz9U0F87sa8
         QG601VdhsfE1cBUtGffCojHLkdGZ2qtuhUQihvajhLDRqVnBTOEPyrS9miIX0hXuzk4C
         0tl9thUr6Qv2NJuA2OIA7f81YJH0OVVHy2Yl7AS7c1u5jAqWIOHIrWnIH99ZoQCzrgvG
         JX1VijJaUVf7x0QFQtHCTm6AmhX+Njr76rgNS0SR1ATJthnmxGaNWn3bWMcof9QqpaCx
         QiSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798902148; x=1799506948;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NwfanHPAAM7njkamPHmX7hePDpB2o+i0HQFCrAehcA4=;
        b=eEE6RKCM1sN0jez3DUlZreEtKT09D9pq+Qkikdmy5dEMc3QZk/8wbXR+FiWuTMnukf
         ah4v+IAuZCzItkuLLmg66ALYx00uqnGl2dBybo0JcLZyfqZZ9Xx2Iq+9NhYV711EBuMH
         fNUFFrvCpZTQ0RblPkezbgDgjQS8zwWtlzqUulNCbHXt4Zrsh2pCQ93ae+FaEWw+g9kz
         MKyqTcaXk9MsidiVQHgRFBt8afehS1KABKDPqSUEIVMt3dYE1OXK+ZgGCZK7KePTpQt6
         h5n4EOigxxDVZTPXmvFgwg+YH0uMgkkzGm8F+2aVxaKI+7BVcPLJieaNGcAtT7P5WLTx
         UqBw==
X-Forwarded-Encrypted: i=1; AL+hErFwgT1z/tFRMpuC7kgTi73hgRcaCwZYwYHVE1wlDUmbauoG5q1wlNaSIwtE4sxZ2CRDTkxMu21seaoPX3cY@vger.kernel.org
X-Gm-Message-State: AB4q+uGR8x3BgPLqd+SifS9hpr8PoAQB1OWP2eN46sEjnkPkX7S5i8gy
	21TEyVQF0aYPc8xOfaybdWNfa8PglsfWQwadaP+RMykRzfIGjmar+upJ39MBI+gJEH08VyzKEGQ
	Ull4Nb8LZL+zu8MEPAMh1kR0s+ttfB4b4HMfA6XTzNb+FfRFEP6NrXaqOLDKlZvhRTIHl
X-Gm-Gg: AZFdTZee0GH1YDqAbbte2Z2Mgkohou5IU8nQkED/cfq5oHRo3SfGkEaxvwaK28bOQ3R
	Sh4vch0XzagkyKw4SON4R4YSxmTQTSW0DzuGebLJxttFbySmQDWi6g4Fmgz4HIuXZM+hKK3QzZ4
	AAl1000i/gMBnyMplclUDsliIEMwOLqX0uQYthrabQb0FKLaId2nRfhYwPSuvoZ7ve+25pLWyFK
	x2DAozjMuWKHsUnx9m70l2NgtFUaN0UmDZDojDSTObJYqUxR4dM/dZ+SgAbCfZ7qbdXsu7VJP33
	R85sc2QsVZpbwpItI22Svkg3NFiEtx3+3R7QcOTYrrNGcOdamo8oYWkEB4w6w7Gk1Z2msFZVc7m
	IYjZYlwQo4gx0/UWCQec+24kgTChubwEATIhhDZDD/hq0qcUgrgxI/M0i2mvcPV8Q/WFvmRNrIb
	I8SxsV4YRMOG0rfALmBBUYijHkdALMtV9Z5RZ5CPsUuQ==
X-Received: by 2002:a17:90b:1a8b:b0:3bb:8fd2:d7a2 with SMTP id 98e67ed59e1d1-3bbbaeb843cmr24800293a91.2.1798902147923;
        Sat, 02 Jan 2027 07:02:27 -0800 (PST)
X-Received: by 2002:a17:90b:1a8b:b0:3bb:8fd2:d7a2 with SMTP id 98e67ed59e1d1-3bbbaeb843cmr24800275a91.2.1798902147341;
        Sat, 02 Jan 2027 07:02:27 -0800 (PST)
Received: from [10.133.33.115] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd376a0c2sm58046941a91.13.2027.01.02.07.02.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 02 Jan 2027 07:02:26 -0800 (PST)
Message-ID: <947a8ab5-9ee4-416f-9ade-a7767b02b460@oss.qualcomm.com>
Date: Sat, 2 Jan 2027 23:02:22 +0800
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
Subject: Re: [PATCH] cpufreq: qcom-hw: Mark LMh IRQ unavailable if request
 fails
To: Jiawen Liu <liu1298662399@gmail.com>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>
Cc: linux-pm@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20270101074556.268-1-liu1298662399@gmail.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20270101074556.268-1-liu1298662399@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 1W__dG0I6Mr8DQbEbzGR0dPWCuGmEt4d
X-Authority-Analysis: v=2.4 cv=MsLHeGae c=1 sm=1 tr=0 ts=6b391185 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10 a=s4-Qcg_JpJYA:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=c92rfblmAAAA:8 a=pGLkceISAAAA:8
 a=cb9UmL4tth8GRPXKn7cA:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
 a=GvGzcOZaWPEFPQC_NcjD:22 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-GUID: 1W__dG0I6Mr8DQbEbzGR0dPWCuGmEt4d
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAyMDA1OSBTYWx0ZWRfX8BMmV2q1jIzy
 li5k1ZcPA5qMx42N7RrRCNX34HagMIk5Hk3Q+G1LHbIQO9CLI6oUP06sZQG3svVl+YEzK6ZWu7P
 Gh3HjFX+oBk4Y606j4pbsFnjrzTa9Yk1nD41Kq96V9JWggE2j2lkJjWaDSQSagI1HIrCMpnd1TB
 D8Sq/s+67MCWYJDV+TQ6ojgq3vIOLj7lb1o7cV7f1iO+rcJ+QEVVTe+j0qRK1k6eZ7S0iApK5Qa
 cbadu83QiII9mtS3MDGcN0WYqoI/kMDTAc7KiOjpFeVg6KTGbAWWHONEu8dmMDa6e58hrP7Fjbs
 g9Z6kzZP1UFzbQqEKBGD5MTgLSzv/PNDk5EuvtpZqFKqxYrH4i0LjAzb53vTm2VVRSQTQhtdcPt
 0mkREbdwCt5VEUhQ9+qJGPp1L2mBwfSfN5FvK2UzRV64RkAwhCUlMv/v+WLLvX1tMCOP6dO3UqS
 YH1hxnJQpz7khG01Lww==
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAyMDA1OSBTYWx0ZWRfX30BtEEuL/CoJ
 zEojhD8ED6bgnu9odEZnYmLaJeMETNlwmkVBq4R28ryhnwE2Wm7hE1DFKqNdKNonVIaMMk4ebGQ
 7kTyLI3waDIwFGmx3kgBZlPG6SQ+5xU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-02_02,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 impostorscore=0
 phishscore=0 clxscore=1015 priorityscore=1501 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701020059

On 1/1/2027 3:45 PM, Jiawen Liu wrote:
> LMh IRQ setup is optional, but a failed request leaves throttle_irq
> holding an unowned IRQ number. Later cpufreq callbacks can enable,
> modify or free that IRQ, and the frequency read takes the LMh branch
> instead of the LUT branch. This case was noted in the linked review.
> 
> Mark the IRQ unavailable on request failure. Cpufreq can continue
> without treating the failed LMh interrupt as installed.
> 
> AI helped review and draft the changes. QEMU/KUnit used an already owned
> test virq to make the real IRQ core return -EBUSY, then exercised those
> callbacks. No SDM845 board was tested.
> 
> Fixes: 275157b367f4 ("cpufreq: qcom-cpufreq-hw: Add dcvs interrupt support")
> Link: https://lore.kernel.org/r/ff263bb6-1e0b-4cd8-a1c3-82ee162427bf@oss.qualcomm.com
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>


Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>


The race window Sashiko points out[1] predates this patch: throttle_irq
is still 0 from devm_kzalloc() in probe until
qcom_cpufreq_hw_lmh_init(), so __qcom_cpufreq_hw_get() already takes
the "throttle_irq >= 0" path in that window. That's better fixed
separately.

[1] 
https://sashiko.dev/#/patchset/20270101074556.268-1-liu1298662399%40gmail.com


> ---
> Validation: ARM64 object and SDM845 MTP DTB; QEMU/KUnit IRQ-core
> conflict and callback checks. No SDM845 board test.
> 
> diff --git a/drivers/cpufreq/qcom-cpufreq-hw.c b/drivers/cpufreq/qcom-cpufreq-hw.c
> index 2f731ec31774..9d690b9011e2 100644
> --- a/drivers/cpufreq/qcom-cpufreq-hw.c
> +++ b/drivers/cpufreq/qcom-cpufreq-hw.c
> @@ -470,6 +470,7 @@ static int qcom_cpufreq_hw_lmh_init(struct cpufreq_policy *policy, int index)
>   				   IRQF_ONESHOT | IRQF_NO_AUTOEN, data->irq_name, data);
>   	if (ret) {
>   		dev_err(&pdev->dev, "Error registering %s: %d\n", data->irq_name, ret);
> +		data->throttle_irq = -ENXIO;
>   		return 0;
>   	}
>   
> 


-- 
Thx and BRs,
Zhongqiu Han
