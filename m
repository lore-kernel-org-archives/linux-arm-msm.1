Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463884;
	b=S1onRwHuhePNxsqjhF0nuCXLw3uyU774hLvjLN/lY3sqKq4SgMZYfBLJZguAvyOPwLt+
	 PzT5Ed/FH8ATxFCbk0hSUGYBCXwt6zfgSKLEFHDu3B/2ddcYApg8GSqUm6khTXEPzO0K7
	 IPJ63zUE4mBIlACslSP6w71LkdJsft3UTNPjTFgTOv+n5cXyoKQQyCjQ2KJ7SkyOh/Lel
	 0LQVbatiMw/WJa2NmQY4PXQomS/1ZlqNReb2aZ5YVdOwsoWa8/1+iCBA65PAAumh95dkE
	 V6UjAWcZXfgERFlnPqs/fUiTk8dG0qpMB//z3QyNmoXjkO/twVtfbUGCTtENml31LBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463884;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JFhUPWXI6aLFr2sBZLcix+bBTFcqwsQdSk1i1PgSelI=;
	b=FSMtX/lPdKSV2S1ZkPvjZyj0Tu2FBafHCtPorAmYe+0IPdw0YF4KU/jSFS/L/KAByk8q
	 Yj9M0q8rweS6SzjGwseZ+tZH3tKWfj0JaOhSNDOodLEGTE5oKrjpeCKtkDdcsm6eWNJmH
	 JZwgDZUXRQWyFvGMwOPCeHRlCCNPbA+Lk0q1Yd4xRdWHcJNpzL58O4SyiSnmvSNwUIKTd
	 B9QywUcb+QWXFDWiptVcDSNwNAOdUa7x6ZBJ/vuRfC3EaDu/lZJx8YxcPWOuOrMrJrNpQ
	 U6BMWGInWRRyr8Sn6VWeyxT0sYlx8nAoHcJ5t+iDnGmtddotuRMqDD9dc/AK2ku34NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lP1gc3CT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aIMhekZr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC522606A682
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 13:18:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC522606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lP1gc3CT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aIMhekZr
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSBpVj4909872
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 13:18:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JFhUPWXI6aLFr2sBZLcix+bBTFcqwsQdSk1i1PgSelI=; b=lP1gc3CT/aoA266V
	wX3Cx7bjPgUiii1gBYfGy0Ovv/ApvljDEUWL9YNuUuuJckU/ktMccRhxNKA/6i3L
	+Zt5U76tbkKEMQzYwlrVlRe5j1yrrJMFytxHVqZ1qHSkuSZkvTZIMynAhJM0IpE6
	tICJPWXZpag5swOs7ii31jny7Bp4RqlzLe455wtNzfLrMPNf6ItHqKZWuk0+y74T
	yEUge1Z1ClKsdryZeRoXuwKWTRvztq+Up31VsbG7/dfV5k+Y1haWbUm8/2Qto0Gd
	lhluPh+jyolHz1xkoYUZ1JUDaJ+iG328JatCd/DZno3t6BAM0mY8BVlSKUfPvynI
	93DJNw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5ns5a4c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 13:18:02 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e2f375c58cso3957543b3a.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 05:18:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798463882; x=1799068682; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JFhUPWXI6aLFr2sBZLcix+bBTFcqwsQdSk1i1PgSelI=;
        b=aIMhekZrzGURNLgnqOPjJMmRHKa01EVZcpOMMUITZmpH7kCoYBhxVvph8uS7RDTE+E
         yPXGKKcUW72Ghb97XghheStky6WlWZ8C/tC2/CtNZmoUuPtsoeTpgI2tim31bZgoYfue
         Pynan1yqctXERsNPxPUO2Kvind87FhqYaxJGT0fKvFjPhgaBPDLwK3HDySBu6Yp+gFqV
         ZTUsHrCKf+XHGKhPuHw/vj001yZhGuKin4qamk1eT18/fjzKAOIGGahTUENKYepzuY/O
         lrGGAIIBsjuX59vexhSp224jvAOfYVuT26QbRH6pr/MVGxh0/8DUp+043EMxCbVUHqt7
         khRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463882; x=1799068682;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JFhUPWXI6aLFr2sBZLcix+bBTFcqwsQdSk1i1PgSelI=;
        b=vpg7IYHeUxrAar77l69qHQFpSWkEnHLNdJpNAfOuKe4RGgsD+nU5PC9TGDvyxxT4TR
         gmvWbW3QyDLEv8ocJpaM+nTwrzcsCBYPWafzO9Z4FYHzMQrCnJIPkZxieRYZSHAXZ+Dk
         pU6DGzYnZcASpa8zDKfSz7elxVo1aqTO3H1B+/V98yVv4M02Gy8h+58XMK0gdZSzcOS4
         muGN4Y1cpHTklowuWzQuDJ1ZWoM43wTPI6Xu2IQYw7l7sgybkZalHDG8OJZjWue525/M
         YWMCWzBsQNlQGs9jA/EhNSnNETi8di4zb4sX4FrBM2pWrFSmsCqUwHe+Zi0aOh4ufTO9
         bT8A==
X-Gm-Message-State: AB4q+uEehfXS+RKIlEFKbqyEwAiG4zZQN02bYwfw1/fywNApFZKWn9tO
	RfkSzkfMJTYf54kwl6YgVSfMXpY9pQ2C9PyLGn6ss/Nf/fBjMsP/yCxEL/DcdMigUc874kxVdI1
	1s8tZbgsGuj+H33FGHH2t2LftlUeVOLP/uBqayxjd8xazwSamJpe40ZafZ4egIAEWjcEJ
X-Gm-Gg: AZFdTZePE7UT4MY0n+e3LnaGjlo9f2MkIf+PW2frOrpwP5j/UKxsAwSjiJsNKAn8gZ0
	fm66zldJMAZHuCT/u/ZmCrq1ZFwcaYDnZcMQOJYFCgjutKqCaNMRsykDZQPgqAU26FSp6wiTvOF
	5qe0d/CSCOnRbdkPFCrnwh5OXIxRNvhtBEpSEXlfUgMRVNnmCNkxNVkm80x+gKuus2NJVt4hJh0
	8WZfT95edLSzuRJSw3CtZ3DEaSA/SJ6iKWjjEFlr/n4bl0KR+YxJYTJSPCZQrqEo02iosAJuoiQ
	/Q8V0t3/jbhLOwyn36TPJey0t9VdjaXWm6bIvaqPk4blnHPOSoQmKv46Eo+jRXoUbTQhp9P22jN
	+9J3GK4loBMnigiVacC5RPAliXiRKv4GqFjIMOIOfsTPvkfB4YyQI3hQNLZbhEAHoJ9ocbF0mrw
	V06YhnCfpjgdrx0WU/taRhwuJUziOfLiNuCr05GYp6gGsrbjRjlmRi
X-Received: by 2002:a05:6a00:331a:b0:8f2:2852:75e5 with SMTP id d2e1a72fcca58-8f274b9dbf9mr13195894b3a.6.1798463881711;
        Mon, 28 Dec 2026 05:18:01 -0800 (PST)
X-Received: by 2002:a05:6a00:331a:b0:8f2:2852:75e5 with SMTP id d2e1a72fcca58-8f274b9dbf9mr13195874b3a.6.1798463881167;
        Mon, 28 Dec 2026 05:18:01 -0800 (PST)
Received: from [10.133.33.27] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246264551sm20220041b3a.30.2026.12.28.05.17.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 05:18:00 -0800 (PST)
Message-ID: <528a8272-27a2-4af7-8b26-1f64a8127728@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 21:17:54 +0800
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
 <3c8fa6b5-b92a-4cf7-8b99-2dd12c6dd77e@oss.qualcomm.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <3c8fa6b5-b92a-4cf7-8b99-2dd12c6dd77e@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA1MSBTYWx0ZWRfX6obIfUNjvfcs
 nTHqQEhffpGVY9aIAXXDAXMrBeVVEPAnMrLNg85giZeX+NoPh722zV0/jD+vPYZDZh2foB0ofRR
 QhBwUIySpoLt3hfiacBZ+ZG1XpzrPjY=
X-Authority-Analysis: v=2.4 cv=NIFAaE6g c=1 sm=1 tr=0 ts=6b32618a cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=_KkHUdeVJZvP9sD4_NYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-GUID: QKhQH4Jk9Yyga0cBh-wmu6cM7Y8qW7hO
X-Proofpoint-ORIG-GUID: QKhQH4Jk9Yyga0cBh-wmu6cM7Y8qW7hO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA1MSBTYWx0ZWRfX8oQr7KsF6ONU
 lClSr8iuiMzp41xDC+nm/VCap3rrIyj8rAgbiZp5esHlL5WfRMErf9ZcHQglT1kK0D2gcL/uJ+Q
 rj/YSEKGl4KRVj5Cdy94cf6QFNl/BJohlhu0tPX851inrsElbiZcFuEFv+oNsG0JGtuXVEmDnCj
 MEuGm5VcMZybNLi5MUkAj43uYJRHfpGeqqO77I3/d8zoYiULrE+F0jo+XLWw1cvQXKPs6HfAZDK
 ApDfUfE3SkQxEWEXZZ6txvaaOnUEKZix4L838kAVnyNKu+rQEwTsNhJ9e7HfCyJxhDeIaDlynDB
 5/X8oBXmAPI4EyUwjZuG6Csc0ZUxBMMjh39hXAaoI1EDCQ+VEmo2j+Ex86KuIN5JGmWiVJwcQGN
 TG3PaRZD/7AxHmY+ofb/2dqYZPWZUbAg1A2Xjsi+e0pVdbkGXkkMBLANqgp3wMyin+rRh0bybfp
 HK8AHEkOlaIZEwXpNQA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 spamscore=0 phishscore=0 priorityscore=1501
 suspectscore=0 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280051

On 12/23/2026 9:19 PM, Zhongqiu Han wrote:
> Hi Dmitry,
> 
> On 12/23/2026 8:18 AM, Dmitry Baryshkov via B4 Relay wrote:
>> From: Vivek Aknurwar <vivek.aknurwar@oss.qualcomm.com>
>>
>> The LMh polling loop updates the HW pressure with the throttled frequency
>> before deciding whether throttling is over. On the last iteration the
>> throttled frequency is only known to be at least the requested one, which
>> may still be below the maximum, so the loop exits leaving stale, non-zero
>> pressure behind until the next throttling event.
>>
>> Report the maximum frequency once polling stops, clearing the pressure,
>> and update it after that decision.
>>
>> Fixes: 275157b367f4 ("cpufreq: qcom-cpufreq-hw: Add dcvs interrupt 
>> support")
>> Signed-off-by: Vivek Aknurwar <vivek.aknurwar@oss.qualcomm.com>
>> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
>> ---
>>   drivers/cpufreq/qcom-cpufreq-hw.c | 12 +++++++-----
>>   1 file changed, 7 insertions(+), 5 deletions(-)
>>
>> diff --git a/drivers/cpufreq/qcom-cpufreq-hw.c b/drivers/cpufreq/qcom- 
>> cpufreq-hw.c
>> index 2f731ec31774..8c9e5017278d 100644
>> --- a/drivers/cpufreq/qcom-cpufreq-hw.c
>> +++ b/drivers/cpufreq/qcom-cpufreq-hw.c
>> @@ -353,9 +353,6 @@ static void qcom_lmh_dcvs_notify(struct 
>> qcom_cpufreq_data *data)
>>       throttled_freq = freq_hz / HZ_PER_KHZ;
>> -    /* Update HW pressure (the boost frequencies are accepted) */
>> -    arch_update_hw_pressure(policy->related_cpus, throttled_freq);
>> -
>>       /*
>>        * In the unlikely case policy is unregistered do not enable
>>        * polling or h/w interrupt
>> @@ -368,11 +365,16 @@ static void qcom_lmh_dcvs_notify(struct 
>> qcom_cpufreq_data *data)
>>        * If h/w throttled frequency is higher than what cpufreq has 
>> requested
>>        * for, then stop polling and switch back to interrupt mechanism.
>>        */
>> -    if (throttled_freq >= 
>> qcom_cpufreq_get_freq(cpufreq_cpu_get_raw(cpu)))
>> +    if (throttled_freq >= 
>> qcom_cpufreq_get_freq(cpufreq_cpu_get_raw(cpu))) {
>> +        throttled_freq = policy->cpuinfo.max_freq;
>>           enable_irq(data->throttle_irq);
> 
> It seems that this makes the exit branch report zero pressure, but the
> exit condition it relies on is pre-existing and broken when the first
> CPU of related_cpus is offline (cpufreq_cpu_get_raw() returns NULL ->
> requested freq reads as 0 -> always "lifted"). Before this patch that
> case still reported the real throttled value once; after it, pressure is
> always 0 while throttled. Would it make sense to use
> qcom_cpufreq_get_freq(policy) here (or address this in a preceding
> patch) so that the new behaviour does not depend on it?

Besides, on OSM 0x704 is the LMh limit itself (see patch 2), so
limit >= request doesn't mean the cap is gone. For example, with the
cap at 2 GHz and the request at 300 MHz, the pressure gets cleared
while the cap is still active.

Should OSM keep polling until 0x704 reads the max frequency again?


> 
>> -    else
>> +    } else {
>>           mod_delayed_work(system_highpri_wq, &data->throttle_work,
>>                    msecs_to_jiffies(10));
>> +    }
>> +
>> +    /* Update HW pressure (the boost frequencies are accepted) */
>> +    arch_update_hw_pressure(policy->related_cpus, throttled_freq);
>>   out:
>>       mutex_unlock(&data->throttle_lock);
>>
> 
> 


-- 
Thx and BRs,
Zhongqiu Han
