Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031966;
	b=FCLDEyFHzDytfy4Y9m3C1ncnI0K8uedm9N5Vq9k0ecsZkTHZm6S8rSZkBx5y8fJ6M43d
	 PvzCHEedGlC4LIn8+hy67Ldu4Vlz4iNS1LllHgEs447RfJ44TOG9XXZWBLPghOmyULm4n
	 aRIiANSN/lViJXkZCcFkM6itUX2lKbbm5fn7131MzDco8mATZnJXU0LM0PpQBToj5wA/e
	 H9vbIu48wCqbKD95zmRi53XaGw39BFgovjGfJkr11J/NhliOoJP3uiljgsVv4piKyO2rW
	 IQL4Wm66OINuUzO+bp2VKF5P16Ud2652vh+7jEKrIyDfO5ySP8ff3XK6Ca/ZN3eRtiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031966;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=37E4XPmk+LuTpow5cPLBMenDCWxsq8T7zb0qzj7Ne5U=;
	b=j40EE8bXJP93e3/RSWNTnQkT38wWRHwTK3q4odM7vARjCEvSdIa9/e0G3a8HqYMIBEOp
	 TYjtKfCxH9iRUHDPmWvWZGxRQ3QfhYa+DHKJMX4rNp9T4aTH7egBxtGxkUd4Tg6V7FtdM
	 bMDgW265+/metZ7IV0LBmeVG7p73OyP7XxBNkE/nDBhAt84PwhIMiKaHFMn4gJnf7Tjol
	 unURfyz8EC6jb4YrnxRDSHPp2wEYrufkmpBnG+2utUtOQ9i8r1C6NmM/Eno+zvtx3AiG8
	 MytB5LHRsJ1HMRcP8u61ghPnoGn+REdeqfr5MO7n/Bt0xBcMbxHg9pQlICHHbnjEwEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WlOPnHs7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="fck/9EB1";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60D0F606A336
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 13:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60D0F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WlOPnHs7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fck/9EB1
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNCaoEm2272901
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 13:19:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	37E4XPmk+LuTpow5cPLBMenDCWxsq8T7zb0qzj7Ne5U=; b=WlOPnHs7QnpUPWfn
	vTiWrrE4+4HM8/AlcuP+fukvuZmOTmu4heSpCAzvAWmisHscK8GTzdVk1otZDRay
	vF1A4ppvViXbxv7AYNtmAydIf4bkBJCnUJSP6C1bQfSlkDT7kmrCVkc8bGio+hCt
	GLzKd+iZI69yt/sl+UyDIeXwr15ClL3Jn0f5s8GeyfeHIwTZ6ta53mDVi29gRowV
	Oh/bzDuDbCZ87Rc5IKd6cv9Mzv3Z5IVatZ4VOQbaPIPlT1S6GG0HAQlj9lpnC04U
	BjYHg2Cymnk0cKIMnq/qr0x6HA9VD22cVc3Kz+7ssP9MjnetMOvGRmK4Lw4KtG5z
	lminkw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbax8txu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 13:19:24 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bb94cdd277so1601499a91.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:19:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798031963; x=1798636763; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=37E4XPmk+LuTpow5cPLBMenDCWxsq8T7zb0qzj7Ne5U=;
        b=fck/9EB1y7l7BSJow5XsOJxB7J+gbgwfw4lcpvN4XPzE5+cqZaD5Jv5GnnaI506yu1
         vnJEJgcW/WYZEox7ytctVesQTATIUiF0KLkViMfPdKHPDSvJSm2PTOR5+pPRUqikKy30
         NtVMSE+rMuBaZghFoL9TIs8dEz8oRlJg+oaStKgyDfK6i9lbih7TJ9YAi5EMrZrQYn2N
         XL50MUZrPUvR4XtXf0eEJKUM+VxBlnIBz+1Qt89NJD41nPvXpLRglaMdy+PtjEBxJv1A
         rCtgl33OYbM2I50YDDnXLl4LuWrwk+uib3VkIzkEQPkBJaQzniZgfOTurEGdKJ4uNZ6M
         9lzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031963; x=1798636763;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=37E4XPmk+LuTpow5cPLBMenDCWxsq8T7zb0qzj7Ne5U=;
        b=ofOoThqExA4708nnvFNdCvbNrB8u2SSBgKCM56tS6JNNAQMCB9jtimto4L/0Dtwe3s
         9WJ2hoMYGwDY5E+cK6WKBwlLjs0jlQAeqqM0Qktv+RoxPAhGphU0m3lLQhtiPzvrix/8
         ugimVmX3uPQbIgfe8CtjzbVTt44X9OSi1RrWC7UrLrBbNWFZOPon4bgvavnZv38a9gRl
         vK7m5wyMnZss/3mzFKnTT6dK6ap+OVAxuzHNjg/LtUyZkdsIFvfJX2JDRCMhmWWZvLDe
         jyY2mKtQ4ferJcI5/Np2XQ6DWS2NcTlrEOwPHgCrfbRcvc8rwF528AFTJwJj3iVuo4xd
         IACg==
X-Gm-Message-State: AB4q+uF/RhuJxlfj5KVKDYQt2J3T9GpONa58Q5VfFkyzSt3YjHMSPCZe
	dutZ2HNP5rOP+hlq0eoGjpaz2/bGrEQkLADp2K+BTxW73oXAneTa3TGlw9Jqpfmch9qnfo5Pnsb
	GGDPbAHuQFU45nfUkRdgGtAV4bknr4Velwvo9wtz7YVC1isshKdkG38gvQgjh+pUMXLCS
X-Gm-Gg: AZFdTZdeFdAXl7yeFHWigEYe/NBiaaGgZs98PY1qONaD62v12xwIUk7MCZlxR7i7X0F
	EqkBj2Hu5X3SXekZW1YxieOS+fAq/EXG1W+psxYy/ZX2GjUQqeh3bTSB5H/zwP3un/BcJunzBW7
	X97ZhYDqO45nuecXJaXqspaxfmDYrmli4ITwGNlk3yeU40qvYUjoAws999AhNdJnRfonZdHNdOT
	2HAJttoyLIVSCg/LIAOiyJjDj2PJ0jb4pX4eaHtcMv9YDLHF36z9DZZ/EjcxPvTqXC+RZ2D594u
	ki0ZiSvvKBqMU3C4tJiTir99D8/Qdd6OVi1/wEzxDD7ucFRAXKPbL9E6nvr5lTmcmFg2D2kfMgY
	Edlh61J2lH5hcfwJhlFV4BdQ+WVan3LFbEDLhyfk9U3mbjosMyWzSqAJieNEYGMFGwPY3kAqJeA
	lTobJZovD7ZT8UFlA1HSGkCuM1GbMJHM6RL9s86ghuizhpOpl99++yDQ==
X-Received: by 2002:a17:90b:58eb:b0:3b9:b404:bb91 with SMTP id 98e67ed59e1d1-3bbbb6bc280mr4445154a91.49.1798031963161;
        Wed, 23 Dec 2026 05:19:23 -0800 (PST)
X-Received: by 2002:a17:90b:58eb:b0:3b9:b404:bb91 with SMTP id 98e67ed59e1d1-3bbbb6bc280mr4445129a91.49.1798031962678;
        Wed, 23 Dec 2026 05:19:22 -0800 (PST)
Received: from [10.133.33.197] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbe762eb75sm1631892a91.3.2026.12.23.05.19.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 05:19:22 -0800 (PST)
Message-ID: <3c8fa6b5-b92a-4cf7-8b99-2dd12c6dd77e@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 21:19:16 +0800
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
Subject: Re: [PATCH 01/14] cpufreq: qcom-cpufreq-hw: clear hw pressure when
 throttling ends
To: dmitry.baryshkov@oss.qualcomm.com,
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Vivek Aknurwar
 <vivek.aknurwar@oss.qualcomm.com>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261223-qcom-cpufreq-hw-fixes-v1-0-5ac11efbcc23@oss.qualcomm.com>
 <20261223-qcom-cpufreq-hw-fixes-v1-1-5ac11efbcc23@oss.qualcomm.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261223-qcom-cpufreq-hw-fixes-v1-1-5ac11efbcc23@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 1IS9nsHvLRLdOs4QbVChrXSCjsf30A3m
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA1MCBTYWx0ZWRfXxE+i0wC3MDn/
 D7aYO/XFqZx8rCM3BTbPHwc7PdfoHRzGChXyfiawczvxBteKcH22S3HvJ1Q5YCu6FGNh7PJa514
 uVKWAQRcy4/oZNf4WEe3YM1vnZD+P/I=
X-Authority-Analysis: v=2.4 cv=Q+NHcI2a c=1 sm=1 tr=0 ts=6b2bca5c cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=jtF1GkdFwrp61M-Y6doA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: 1IS9nsHvLRLdOs4QbVChrXSCjsf30A3m
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA1MCBTYWx0ZWRfXzDRrsp/BkVL5
 5I+gi1ACo1Qp1Uz5x9hhYhxtFE/igKnnY0zDzAnBMaBoLxg1NqYEJpRpj3F28yN5WkKgqAPcKSW
 qtM77/V6pDBlNdM3UuR5BuI+rlPdvtru+mMvH8N67OnFmMVMHkKYWSnF7cyc97RYyyQZNbKxbcr
 twj7pmgTCYsyXZWH/wntB/NBPvGb8istnXSd0mO3NxTkp4dha3KFKzkLoCsXXl97V7iXkQSacKQ
 EgGRXQchp0T/EeMCkzTE/tXBpmVYpe3laM1f7S0ioEnGAoYtletQjkVXv378hV47qvIR1YNToyC
 /ULxelXVFwHeSF59vMJcwjPPTZHutahpiBHY/nxI9PfkFbX+bEFW1GKIUHOxWfaIdDx6x9cZRfy
 FcmRoqG/811VWVovo9SJd3e1Vlmq/rP3sRMlufxQOMByncuNRz5o2hyiK6l2OaGmOW/Sb0lJYjM
 Xhr51imiD+JCdg9L9HA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230050

Hi Dmitry,

On 12/23/2026 8:18 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Vivek Aknurwar <vivek.aknurwar@oss.qualcomm.com>
> 
> The LMh polling loop updates the HW pressure with the throttled frequency
> before deciding whether throttling is over. On the last iteration the
> throttled frequency is only known to be at least the requested one, which
> may still be below the maximum, so the loop exits leaving stale, non-zero
> pressure behind until the next throttling event.
> 
> Report the maximum frequency once polling stops, clearing the pressure,
> and update it after that decision.
> 
> Fixes: 275157b367f4 ("cpufreq: qcom-cpufreq-hw: Add dcvs interrupt support")
> Signed-off-by: Vivek Aknurwar <vivek.aknurwar@oss.qualcomm.com>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>   drivers/cpufreq/qcom-cpufreq-hw.c | 12 +++++++-----
>   1 file changed, 7 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/cpufreq/qcom-cpufreq-hw.c b/drivers/cpufreq/qcom-cpufreq-hw.c
> index 2f731ec31774..8c9e5017278d 100644
> --- a/drivers/cpufreq/qcom-cpufreq-hw.c
> +++ b/drivers/cpufreq/qcom-cpufreq-hw.c
> @@ -353,9 +353,6 @@ static void qcom_lmh_dcvs_notify(struct qcom_cpufreq_data *data)
>   
>   	throttled_freq = freq_hz / HZ_PER_KHZ;
>   
> -	/* Update HW pressure (the boost frequencies are accepted) */
> -	arch_update_hw_pressure(policy->related_cpus, throttled_freq);
> -
>   	/*
>   	 * In the unlikely case policy is unregistered do not enable
>   	 * polling or h/w interrupt
> @@ -368,11 +365,16 @@ static void qcom_lmh_dcvs_notify(struct qcom_cpufreq_data *data)
>   	 * If h/w throttled frequency is higher than what cpufreq has requested
>   	 * for, then stop polling and switch back to interrupt mechanism.
>   	 */
> -	if (throttled_freq >= qcom_cpufreq_get_freq(cpufreq_cpu_get_raw(cpu)))
> +	if (throttled_freq >= qcom_cpufreq_get_freq(cpufreq_cpu_get_raw(cpu))) {
> +		throttled_freq = policy->cpuinfo.max_freq;
>   		enable_irq(data->throttle_irq);

It seems that this makes the exit branch report zero pressure, but the
exit condition it relies on is pre-existing and broken when the first
CPU of related_cpus is offline (cpufreq_cpu_get_raw() returns NULL ->
requested freq reads as 0 -> always "lifted"). Before this patch that
case still reported the real throttled value once; after it, pressure is
always 0 while throttled. Would it make sense to use
qcom_cpufreq_get_freq(policy) here (or address this in a preceding
patch) so that the new behaviour does not depend on it?

> -	else
> +	} else {
>   		mod_delayed_work(system_highpri_wq, &data->throttle_work,
>   				 msecs_to_jiffies(10));
> +	}
> +
> +	/* Update HW pressure (the boost frequencies are accepted) */
> +	arch_update_hw_pressure(policy->related_cpus, throttled_freq);
>   
>   out:
>   	mutex_unlock(&data->throttle_lock);
> 


-- 
Thx and BRs,
Zhongqiu Han
