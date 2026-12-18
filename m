Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604986;
	b=eEjKTXwc1FZAyOgSTwMVGrD0VoctsX9JpEWNYm+0ZnA+OhW4IFk7qk1My3UnhbmBBkL9
	 O+DnwEFvPZkJ9CyZVevewcsbIo8IcvLVB1UgmEQmmpd1Uvn16bJ4XpP+Dl+w+ckrB6Aks
	 CvVvrqTZNj8krWX/T/Qhemyt6QHXkiqVpihhwmG256WncLw3+WlhIUyWeb8GFWLRvs7W4
	 DYt3j9twecpoZcSKFUwkaLm6CVZoQdNffNcH8iVkTmZSozipyrFJbpdyNgwS67UhaPgaj
	 nFB/6fkYjLt4EeyLYnZ7m12EXvLFqMTsdLmS8HXx4eUsHKw7Bhr1cBYm4GxdF69j9LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604986;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3cy1SXld8CZVgSFeXGZjQxzAd4WB9QQYUXcKen5CSls=;
	b=0XcFkHMrDgk4xeN6SJ1ZDy1Aqfp8ePQcFzW6RVeAW8b5UNdOZFOjGhKPTJT+QWsYd7eM
	 uEn/RWfM4LIhCRoqWH9DabJ0syhQS0T/LjRfoZK9vlJf2b3HmLOxLPXbGrGRqvNvqfmLC
	 6uZu0NeE48jeTli9nr6rK8uX2TA12R526O2GiThfifjR1zHM+MyQVUmEksL5AC0qBCY7/
	 XI8cwcQnLKAnTyfVeIvi3//85lRiWrR30VMqFFmWMjA/aoII74duccjAOapz6bQAndS6M
	 yqIvMk2E2qap8LBrWrWTGpuH6VTJb+ZSrxmEoWPMOo90kxF1Q+bNXz365jL7qD4jxQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="i1VqwC/d";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MM9snaIn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23DF6606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 14:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23DF6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i1VqwC/d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MM9snaIn
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEbvXJ873658
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 14:43:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3cy1SXld8CZVgSFeXGZjQxzAd4WB9QQYUXcKen5CSls=; b=i1VqwC/d355Gylze
	C3DYzROeuX5EI1erENMykpH7DPOD7U7jhtEKgY6+AsFKuFamyLhNWYjRuEqDJfbA
	KGIQ2NqBjgofaVIjgKb6SPW5RgUXV97EEF4f1cs85870A5UuiiQ5oXcnUW8iXL8D
	yJPSNPGzPpFKzG9hJ/Hm6S6MgU8ZPZulCJG7VDYv5uwPlbea4RqfyKG24p/OjSKA
	zYuo+/Rs/vN1rRArChHfJykSB4pVjLawlxKHW3Wu8FnbNoJb9o80q9EyzYwCSEoI
	w9H5LnCGZ+RPZl45K2tpqITzUefGg92K6D8+i9y2sDJfgidkZwd7Fwz6McDGZgZV
	bHpKYA==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjpadtx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 14:43:05 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9833e1390beso48584241.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:43:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797604983; x=1798209783; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3cy1SXld8CZVgSFeXGZjQxzAd4WB9QQYUXcKen5CSls=;
        b=MM9snaIn00uzIVusCG3TVTXL84+waTa8APm65900/y+WOu5tCo1GHChUss2e6uTAMy
         zphhecD6f/29feBGGeFJEbAxHMviAImB/Hz0VbxPkZXQb1uRkYo3GVELInVQaWXuYj/F
         6taRZW6IeLWubb1xzpWG16wPcEcMG4u7ovTILjCMHFtSuAhCaGtD3b7T98I7+iAn2niA
         agLCQIjLsJVIKbPBH5hrJ/CnNTlpDqiaom38iOe3/ZQ2YEt8aMHXtYMs7BLHE0evoIpw
         G3R8LYELqNhfWyRUPgzVo+ke2S6ypDS/oMBvx68XF+GGvM3vivwuAtV2+PRiesqeXGPR
         SNvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797604983; x=1798209783;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3cy1SXld8CZVgSFeXGZjQxzAd4WB9QQYUXcKen5CSls=;
        b=wbTTW49E9WBwiZwanmol6qzDQltZlDXzmB6Ubfjap1VDsWjuxfcL+tto39//009Y64
         h304POOa7J2oLtSo8vFhdsbfBqyNNRCN4tu9D/B8UlQ4kuLj/GHiI2SmLID+gTQqF4pU
         pvD96TTIYk4GqhDLJgf1ykAkDYHN13yJkY1vV7WBIOu2P0yLujHG1Zs2ue3a5Yhvxisp
         kJ7H/5hY0Hj0eTlAQU3m61sDhggoOyrSQ6CCYKKKUux7V3OdqfxSUr7jH/wexohfbDzR
         fHYkCaXfZlTA/JzCaZxdKZhhN3e3BLHSM1Tt5yTNG96kTRjZaulVDSqLZ9lUbIn7NJm5
         g3IQ==
X-Forwarded-Encrypted: i=1; AL+hErH/v1M4E3JUgGIktrXqtKZqcWWMXrKQBE8uNmSor2rYXGRYKK2jEq/X2w8p4rAM1Tu6uajtPZypvNL2lvoa@vger.kernel.org
X-Gm-Message-State: AB4q+uEEBuM7u2sIZ6A/yFuMwv6iaDymp5X2Fkl0c1hD81hRaywdvuIq
	+HB5739GeE8YPr24T+qbU7ZtlJm4Av/bO7xGC7rOA6MNIxJJWtjbo6QUKTyvWytWgYu5J9nwUop
	8HfIQhcJuOL4Ux8CVDQZkxP7DRQddPcUE3lLwoCrFGS/ftmZ92ZTxMTWV/WYctQbWu9Bz
X-Gm-Gg: AZFdTZdrPc1kOYCc7oKNVDc9AtsvzsHe1g8cTiw9sn2Y5k4toadoEhdDqMd9kQT+VAS
	9cyZrNaXCUM5Dvno4zt4dspNNsmMCCQrtrOjtvRuRLUui8p5Z6ueD+DeeQ7Bw/4WEE4ZSrZnNKx
	4H4IukYFZc/ccLnKXgJLQC8Z/XwNSWjlLbUil4pXVVm77nED2gijgmVZg8H5lXG/rN2di1LkbzR
	PuoE3CJ5sahxrGCGhaGg5kQ1v8fjroRW3+lRdslm8QsOWy8Ia5AhYukUKelFWB+6j1O6RtAINif
	e3BQ5jTgmpiUwArIVgMT023BZPla13zzuAQjfxUOVCe0Ta5cnptMd+lSB94efuo6WQbqCzWBRTS
	8sOSdN2eURYTiISha7WUFuYlhrBU/NiaY2H+wVXrlr1ZbjzwAjQl5OgiHO6Wv7XuIUhWLnHEtBc
	NxN6wf/Q==
X-Received: by 2002:a05:6123:420f:10b0:5f1:b04d:dfbc with SMTP id 71dfb90a1353d-5f1bfaa977emr2970787e0c.1.1797604983164;
        Fri, 18 Dec 2026 06:43:03 -0800 (PST)
X-Received: by 2002:a05:6123:420f:10b0:5f1:b04d:dfbc with SMTP id 71dfb90a1353d-5f1bfaa977emr2970774e0c.1.1797604982671;
        Fri, 18 Dec 2026 06:43:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed40aesm263042266b.65.2026.12.18.06.42.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:43:01 -0800 (PST)
Message-ID: <8599090e-8c92-45ae-80ea-5ddaf90111e4@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:42:57 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: glymur: Fix missing SMMU stream IDs for
 ADSP
To: Iranna Mundaganur <iranna.mundaganur@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Sairamreddy Bojja <sairamreddy.bojja@oss.qualcomm.com>
References: <20260811-adsp-smmu-fix-v1-1-a596d284c455@oss.qualcomm.com>
 <40c85916-6694-4976-95be-6ce2a2f19732@oss.qualcomm.com>
 <6ae07fc4-fa79-4c05-9958-67154e850563@oss.qualcomm.com>
 <apWp5vxhRYozKQ7Q@baldur>
 <7a73d847-ee43-4a8f-9149-2471230e3969@oss.qualcomm.com>
 <a8de09fc-1703-42f6-8a45-20a31ac7d470@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <a8de09fc-1703-42f6-8a45-20a31ac7d470@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1OCBTYWx0ZWRfXwX7cKNIlDX8c
 Q8A0MIVNqJNIkZr8TtZcabU3o0/nLoz1NUAfB/Ha1uurzp2CJwywpPRaNY2PS9W4uMRU1LVz+Cp
 EI7rJSyc/V6vZlh1d4RDgEepoZTVJV4=
X-Proofpoint-GUID: aRmgf67xHcx97DoEWFZYmUw9yBoknpi0
X-Proofpoint-ORIG-GUID: aRmgf67xHcx97DoEWFZYmUw9yBoknpi0
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b254679 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=MAioL6xkPJsH6kv9ze8A:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1OCBTYWx0ZWRfXwPm81vTAiQMy
 8cLQRrXdiUJ2bq+BZan62wttwsTpJlP8Sf3hQy1rM/0Qc8IHB2PtlcZF8rJmwklrPYD3kTZNnL9
 ARNvWqNXtEDo6tnphCe4wjpOi7Q+EFwWsKu+JgqiTSDyKhaHR3J6QF1bli4qUgIhieY/ah0kAvD
 Pw+qa6+bviA9ByvtjG1D+lMgOUqa/lxnEJhSDe8QX0lBvNN35Y9x7d7u5082kQpir1K83Eo6ddH
 Wq+7RBeHSfZTEKkiO4vqfsuy4+XF4YbiI1YQ9iiYMcGbEOtpRidNHPC6VzNSFNxQMN5E+0hk4N2
 EouVYS2WQzDgnMWhcBh+p3lU9+mR0yPJDk6FWDtFwfz7UXim4T6rH87j9wHNi780UyvstRQ5CQG
 PfHOS17OQvmzQ4uhkyceE6LbqMRqh9JPBTB2T/f50fWemMK7YQCNVSuB03E2T+p6l5nA1rkc1Jb
 b8Ybh+I3dIHqapOJIXg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180058

On 12/14/26 10:58 AM, Iranna Mundaganur wrote:
> 
> 
> On 03-09-2026 09:47, Iranna Mundaganur wrote:
>>
>> On 31-08-2026 21:55, Bjorn Andersson wrote:
>>> On Fri, Aug 21, 2026 at 12:54:03PM +0530, Iranna Mundaganur wrote:
>>>> On 19-08-2026 17:16, Konrad Dybcio wrote:
>>>>> On 8/11/26 6:44 PM, Iranna Mundaganur wrote:
>>>>>> From: Sairamreddy Bojja <sairamreddy.bojja@oss.qualcomm.com>
>>>>>>
>>>>>> Add the missing SIDs for the LPASS eNPU masters to the ADSP
>>>>>> iommus list. These masters are exercised during audio record
>>>>>> use cases where Environmental Acoustic Intelligence (EAI)
>>>>>> models run on the eNPUs.
>>>>> Could you share a bit more details on how we can reproduce t his?
>>>> This use case is not enabled upstream yet, we validate it downstream with the
>>>> AudioReach application where EAI models run on eNPU0/eNPU1 and need memory
>>>> access from those masters.
>>>>
>>> Even more reason to provide a proper commit message, clearly describing
>>> the actual problem.
>>
>> We are discussing this with the team and will get this fixed in the next re-spin.
>> Thanks for the review, Bjorn/Konard
>>
>> Thanks,
>> Iranna
> 
> Drop this patch, as the required feature is not enabled in upstream.

I think everyone would prefer an outcome where we get to the bottom
of the issue and make sure this feature is enabled instead..
especially since audio processing sounds quite desirable for an end
user

Konrad
