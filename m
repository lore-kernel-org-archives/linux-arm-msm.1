Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891425;
	b=elvOus0SlBaPd8hq4BU9qWRgYgi5QK6l0D02rUovwiDS28VlUxS4zb7K7Td4LK8btNry
	 Tuw5cW9uzUbdxQ0/ySWUEWofCDH0LbABDeEBimfa8sB8BclEC2k2gML+i3+zvjHAcywih
	 IYnhKMHNLwmn8ClDYv7f3SH9WpeTe/I9l7/LI/x5G+3ZJhhoq++LY1gTl4p+0yoSs8P5u
	 sR5wCAnVgQvELgNkuhlOCiPeIodM4WVB3QCLXbsQPJXJfwkyAplmXrsa6RWdu8sRq+cGg
	 dHHyuPiB7Q7rudnZuOnvnZMGMabi0zpkOJRv4qn0VtC0gV5hnafnMpepdqU7JRNaaag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891425;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=T8SEjlCL/Ujjk2hQCOgUwTQ35tvCEfQdbMLiXkviKy4=;
	b=Lmu46pYLbSm3MeZ/sjYUYiD3nC6TTL51hvnRyTqb8ri5/iVDd1K4ic88FfmkHShgknP6
	 RFt86413a4V83T8q5uTwacxXa8jmuPO5sZKoDOjsSUBaoDNb40aHhtQTYm4ehiMi1RuO/
	 839Ak8pMv03n5f7Ygx5QbUIkTAi3m34fi1zD1CnGVfmIKFt/BwRD258gs9z4W4PHv2X2A
	 p63yrpicI4vpkrWRhUK3yBKJj+cs7rTMlRt2jIOp+zplOGSVmgjTtxioodUsXEMzv1dDE
	 y0iI+qIB3gJ6Q0M59VgudIRunp/3IM67gW7Fy0F1UuYKJNa7N99Aspj6mCVUIbCQxYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Bw3wcTC/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P8fmm3Zj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33C44606A33C
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 08:30:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33C44606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bw3wcTC/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P8fmm3Zj
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA2nKAf008102
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 08:30:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	T8SEjlCL/Ujjk2hQCOgUwTQ35tvCEfQdbMLiXkviKy4=; b=Bw3wcTC/axdT2zEx
	fNzNntHhV7y5BasMyB56KiGW1tSd2floj5tHZ6AuaiNgpNqCCEASxOrbxQbhe73d
	ChU9Rz2UlyRrrQDzt1dBPA18Sk0enqP21Pw7xgeegw+BfGP85UdFWym+vNfz0RBn
	yF0IBEQ9iJNEkSIhvO5oTdDY4RDffaTTxXz8UTqs4Delq3OwwNLSWoeTb2lvXrga
	119KB2RcvM3C1k/RbCPRNYZIOcp3ouHQMwqnS6HyOB+h2lNV1DHlGpg1ta+0Tf3D
	V5C9Q36B8K0Zz3+/MVA8rMQxYrDhZQurAFpBzVHB7bbogqbaHaDn+w3Wv+D+FPUH
	pnjx0g==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfcg02mxu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 08:30:12 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so2739390a91.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 00:30:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796891411; x=1797496211; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T8SEjlCL/Ujjk2hQCOgUwTQ35tvCEfQdbMLiXkviKy4=;
        b=P8fmm3ZjqssvGd4uyojCiN+IF5nMCsmMCuBwrWr+2A7h/iJfJ4O1SvUXoEEYTEXc+X
         OtTDhGa9jpT6mOW5ZtsU9OQozd40L3PZmxqHrhfkozxQ7/8+xTMHhG2yWC6NOYN+17L6
         88HfRzQ2aLUqanqR7I02q9hK13KuVnetXr3lwdrPtB28JEO+5oeqa+beGcU21HyNPgVn
         SJwsLULSzzUYVlDz5RZ5IlW3qj11McdxSNC5dxNcMhWjealtaE2I7xjYYdyPeTAIXzXj
         TOAZ7oLwEJnCcKlS414SgQkuuiKu3scXKHjBzLn1TOxfg0ZxWRGdirVY9rq8Ye6v3Li0
         Y7uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796891411; x=1797496211;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T8SEjlCL/Ujjk2hQCOgUwTQ35tvCEfQdbMLiXkviKy4=;
        b=j1B3qiSfhjd1uM2MzUQiGT4PjQmySIC7iLHWQTiAfIYUgSOMPOeS68AjejPNdPrqpi
         +kAfR2gXycZ7tDla32Tu6y7bY7mWLfAB+jp2gW6c0J4b1ioSP8KvSFnyz25lkQjcmbny
         EB9XINN4UoT6lsxrGlALV6z79m+PzA2zTV+O+ZEzJQxo9gyWF9xeoecn2OMS42c9JceK
         U4klqZpyoYuqrZeDMfahPN+uqHfu34Tlv1AnyLaEQOheoM9MJKMXXdVbNaepHwhkE3gm
         nsIJ4I9Hm6Y3tNhBayKvuZCKGw0f9qPGn7as5z5+ePWvWdWeTXewHDjanH1xZ7isq8ux
         MxFA==
X-Forwarded-Encrypted: i=1; AL+hErHFEkh6lcCLKOAGtV/rST/N5hT++dVddBJwXapy7JIYhYJlP5YzyVqd5CIhMYLVrZ3wRjLUFb+OfblSRsiA@vger.kernel.org
X-Gm-Message-State: AB4q+uHmSwRh9YszgBKKL2peCrlrY25HUAW8teag0/RjSMdncBFQBOP7
	rQovn8crPDGNKx+cfJMzbPSxLNb9/FAhr5k/0MgY0yuLiaJgQgDXTrL2YcIipObbZ8IliQx5ejE
	eSIS5tbqFWD6YY6GFS+mQMpX3XPHQK1bQMzQ/Lm62CWXZE7O3c2BSLpgzFkLt6ZSNyJNg
X-Gm-Gg: AZFdTZfNqXtWfFmPtVKcURBe0XD9ct0cB8RmsIB0iHg5zQBE2MfeYmPU5XUej6qgNJ9
	xRKMTBq2kPFLQZ0l26ohnRcq14v7Z+PVsW1fb+/es2762i7Hobu1OZ/RUP+uGgEDJSxpJoxsQK7
	hJGGz2Xr6BY/nYzGiGD8Kqnjclspk8PutIPMBygkhbbg3rEJRzaug3HN6wvLg3GcQJ3faStMGmu
	Wp865vDUjDPiV/QxLdp3QFqtd6JQbtbFY70LQgQJ6cYnAN91BllBFdq6mfoYqlWFKDWrNM7CljU
	/nIkRszwQRM8jEfR7g0ns7vz0zVYuOC2ZgEv+PyV+vA53XozB9sEpxn/fwozqLZ8cSAVZa0xuX3
	G99LKZpoDKgIZPJX8iTnqWys7NChoWsTyXdr37tuxIvFdiGcqOpFOIhZDlfQvMYH7+8miEBUQGN
	nUGQM=
X-Received: by 2002:a17:90b:5886:b0:3b7:e5d3:2f29 with SMTP id 98e67ed59e1d1-3b86f555e56mr5422968a91.58.1796891410741;
        Thu, 10 Dec 2026 00:30:10 -0800 (PST)
X-Received: by 2002:a17:90b:5886:b0:3b7:e5d3:2f29 with SMTP id 98e67ed59e1d1-3b86f555e56mr5422946a91.58.1796891410101;
        Thu, 10 Dec 2026 00:30:10 -0800 (PST)
Received: from [10.239.133.243] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f9436f2sm1327911a91.4.2026.12.10.00.30.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 00:30:09 -0800 (PST)
Message-ID: <a03fa0b8-6112-4982-a96b-5a609d334ceb@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:30:04 +0800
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
Subject: Re: [PATCH v19 4/8] qcom-tgu: Add signal priority support
To: Suzuki K Poulose <suzuki.poulose@arm.com>, andersson@kernel.org,
        alexander.shishkin@linux.intel.com, mike.leach@linaro.org,
        konrad.dybcio@oss.qualcomm.com, james.clark@arm.com,
        krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, coresight@lists.linaro.org,
        devicetree@vger.kernel.org, gregkh@linuxfoundation.org,
        songchai@qti.qualcomm.com, Jie Gan <jie.gan@oss.qualcomm.com>
References: <20261117073305.3854951-1-songwei.chai@oss.qualcomm.com>
 <20261117073305.3854951-5-songwei.chai@oss.qualcomm.com>
 <d299db24-c140-45e8-b712-700be8ef2324@arm.com>
Content-Language: en-US
From: "Songwei.Chai" <songwei.chai@oss.qualcomm.com>
In-Reply-To: <d299db24-c140-45e8-b712-700be8ef2324@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: lBRC4ILfm0yFmZQ9A3PHAZsLLO0KtAJF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzMyBTYWx0ZWRfX9wJyHpyKxp/R
 7+imjqld7A05lp1Qt2nDCqXVAmmwMZPJDBuchN32be/bpUJaMG55PGr4K/RecWAG/BdJvpEUoKG
 KY/HrXNsiTvZNNVn4r7KlTbQ1mDPSrjrXBP+N5VGa3sY9n1BYUHqA5o12A6KLSkYAqOhQ5JVlyM
 J49kgFG0dN6IBWraYlOPHXIa2N8koubVtWnQav4oMAlhQDwqTc9SWGC9a2pjVOHidUfZcnYzsM/
 HKOxaoToGolugEJ0pJzwmpABccz+C3qxtRjci22pkx12VYr1NttJAeD51eTINhoX1stlMVGwPCW
 QVrNeIqBB8uPgqx7Q2NngcLMOZ/erWzkR0kGstzhdLDUhSV6WlOeKm5IfLaZLsUanoVobNd3y1P
 cJmimQU/PKfIenJ8CmgGwumhfkEkFgDinaagrL2GfxDLd8hhwZf85qU6gH3whxv1eGR054F9Xtq
 CEl/+5m3QCW8SUmFUmA==
X-Proofpoint-ORIG-GUID: lBRC4ILfm0yFmZQ9A3PHAZsLLO0KtAJF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzMyBTYWx0ZWRfXw01yOTdkAE4/
 e4HgVnVXEA3Tq++fGgxpYugU0yqyvMZmBdWY8qLnkaK8gZ6NoiN4ymggb0MnYKDlpuQZbRUOqXy
 27ENFiVm7+4Q8pOEjukWyRbsrz1yb0k=
X-Authority-Analysis: v=2.4 cv=FoiQbGrq c=1 sm=1 tr=0 ts=6b1a6314 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8 a=g0MoZ9GjrM9kK2AaFwwA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100033


On 12/9/2026 3:20 AM, Suzuki K Poulose wrote:
> On 17/11/2026 07:33, Songwei Chai wrote:
>> Like circuit of a Logic analyzer, in TGU, the requirement could be
>> configured in each step and the trigger will be created once the
>> requirements are met. Add priority functionality here to sort the
>> signals into different priorities. The signal which is wanted could
>> be configured in each step's priority node, the larger number means
>> the higher priority and the signal with higher priority will be sensed
>> more preferentially.
>>
>> Reviewed-by: Jie Gan <jie.gan@oss.qualcomm.com>
>> Signed-off-by: Songwei Chai <songwei.chai@oss.qualcomm.com>
>> ---
>>   .../ABI/testing/sysfs-bus-amba-devices-tgu    |   7 +
>>   drivers/hwtracing/qcom/tgu.c                  | 211 ++++++++++++++++++
>>   drivers/hwtracing/qcom/tgu.h                  |  79 +++++++
>>   3 files changed, 297 insertions(+)
>>
>> diff --git a/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu 
>> b/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
>> index 798a0e51e27a..3be0b912c937 100644
>> --- a/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
>> +++ b/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
>> @@ -7,3 +7,10 @@ Description:
>>           Accepts only one of the 2 values -  0 or 1.
>>           0 : disable TGU.
>>           1 : enable TGU.
>
> ...
>
>>   +#define tgu_dataset_rw(name, step_index, priority, 
>> reg_num)              \
>> +    (&((struct tgu_attribute[]){ {                                   \
>> +        __ATTR(name, 0644, tgu_dataset_show, tgu_dataset_store), \
>> + step_index,                                              \
>> + priority,                                                \
>> + reg_num,                                                 \
>> +    } })[0].attr.attr)
>> +
>> +#define STEP_PRIORITY(step_index, reg_num, priority)              \
>> +    tgu_dataset_rw(reg##reg_num, step_index, priority, reg_num)
>> +
>> +#define STEP_PRIORITY_LIST(step_index, priority) \
> > +    {STEP_PRIORITY(step_index, 0, priority), \
>
> nit:
>
>     (struct attribute*[]) {                \
>      STEP_PRIORITY(step_index, 0, priority),     \
>
>> +     STEP_PRIORITY(step_index, 1, priority),  \
>> +     STEP_PRIORITY(step_index, 2, priority),     \
>
> ...
>
>> +     NULL                   \
>> +    }
>> +
>> +#define PRIORITY_ATTRIBUTE_GROUP_INIT(step, priority)\
>> +    (&(const struct attribute_group){\
>> +        .attrs = (struct attribute*[])STEP_PRIORITY_LIST(step, 
>> priority),\
>
> and:
>         .attrs = STEP_PRIORITY_LIST(step, priority),    \
Fixed, and made consistent across the other patches.
>
>
> With those addressed
>
> Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
