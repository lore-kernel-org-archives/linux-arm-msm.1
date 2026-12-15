Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350512;
	b=tLtdCHqUj113pkZOpVBag471HrrkiksXuLZ0hdcwPNiwRqZLxW8q+3Ydbs8Ohk7vKoaq
	 swbwH+1Om8iqQ9H/2r2z+aU1fsfjUHhDRrI5ZLAu8XC/ERv7NnyJwch/bYO5rdTrmfmpq
	 /SldmYc5V0cXmS0ENSJuNmeCjH334pP4saxWM+iWfl5inRCRYaEtkO+mF8GO7ndkXCY0V
	 cnTxPQbO/yDSupZ4SJdKmy7x55V2w1muECw6OFGicq5DoN2LRhpGiSo+HnZZvMsxRPzEh
	 /amulfk7AaPNpFaEI72tFT1EmPrl3+U9RSJwJgCFH7PNSzlMV03voCX38NfDObRHXsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350512;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SnA5wtFBysBN8oTZadaEuyI2oAvRC65ShpnOvfXLcBY=;
	b=2ZcAojTnk8uVqgBDhE6Xm+KlwUWpQ+GT6umnhyHHCHscds7X9JLlQa6j+vqgELUfkgqT
	 wf6pHiaWjXREv0CYl51SzGRTOQnHoSq9zOGueUTPnqd3q8RlhiaTuQsF0gI02lEx5IGVJ
	 BW1U4FfzpGbw5xPa2P2/iJ9yPvYeacRrXn2NiaJPRo5enkDLgoDi6iQpgE48+sK/9TFo/
	 5wSHAmCTe2iHBkzI9tJ9ogAKOTjP6T9BwgBxGKSvw/fX4UgryF4a6bEPe6rw9u2JJMQ4F
	 OspcACK8Pzsn3uucsv2TdUaXlI+FgmtnsTYr5oShgSW+oJzQcQmBNbE6gUYkZN0nDog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OhPMNAyd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ckxZhDYL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C65606A321
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:01:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34C65606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OhPMNAyd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ckxZhDYL
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1DhP2602885
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:01:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SnA5wtFBysBN8oTZadaEuyI2oAvRC65ShpnOvfXLcBY=; b=OhPMNAydN+M94RrV
	EZnhRf5huNc4zj0m/ZpWILV0IOXDTrzmcATAgtgmGckD2aKmtX9MQYXXSEvbto1i
	FhDI2dBy5ANtZVarDSundevgPfKg3Vv4SdnblE8Vb+glr6o9xgSgFLc2whMLIeOG
	qWp04bbfzq5athxMinbBnEHr3+fbuarK/qaS0naruGzFuuIDtCmpBuwrVVRN+lq7
	eqxIMLl4deT7eNvqaitYWp/J85wm34sQRxe+uGnYRVoZtpdldYZbiGDmzu3PlgXv
	jeGTVejhTg///nqIVB5Po4mMnd8wP7Yu1ZPqc7SAy+dLD8uX07Rb1CkBSn0HXU7s
	dj0j2g==
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma2ep8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:01:44 +0000 (GMT)
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-865d811c888so158953a34.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:01:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797350504; x=1797955304; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SnA5wtFBysBN8oTZadaEuyI2oAvRC65ShpnOvfXLcBY=;
        b=ckxZhDYLOo5z43wun6nC3LCXV7B8TnHguSmQ8tHOaf0LA1cnc8yEtPwCfNEf10HL6r
         jaugfJTRubbT1CC3IdQIoEER7AfhybQQKR7RbKOL0fPhYbdEWg5Puw/z0Qhi/Jj+kxPH
         KTGBph4o1CVluy7AdkbVZtvL+QSxhBNNhPl5UnZoDBEzZ4A5VPdfxJ1dfv0eJ2Acl4su
         RIvSao3GaHtpUvykRjRM+MFaefv40Orbs6HDJzj2U0jDdoyLT8rN2oihbup+mB1brSr1
         nTkb97cPbThnvBs0oGoVw0SRIPHuQz+uJ5tdlrhvk9w/FmHqAGWYTFTMjQsdW816tcWu
         Dl3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350504; x=1797955304;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SnA5wtFBysBN8oTZadaEuyI2oAvRC65ShpnOvfXLcBY=;
        b=GtFsDWGOF4emy64ck74ZrTuRK2C4Fq1eABoF23Lvsg18MAcMUeiYuUUlnR4vblbwi8
         oUtLzy8r4t228bqj9KTr4/7SYgAUeRjWkSV1X87EkU3iF3yR5r/BMcOAFssAirD+fNWL
         QoYNuAcvUtaLpqyXrKtOkuYN/soE64WI9wRrVi8pPUSxZljkzxaaeGK2j21eOjEY84aN
         cdn4Pm1gSfSwT1uqit3+dphm8nW+Mvk0bAEEmsZM8RHX1hRThylldQvPKcGVYUHYV/hQ
         NMvYtuYNc21YNsxIHMtmZCm0ocGQl2veTfRmGAY5Y3+losq/CqWtMGAyrJ+hB5okoxnI
         tPGA==
X-Forwarded-Encrypted: i=1; AL+hErHUYYnsfmRdjPylPRCk+Cuugd6VXnhHaQxTCWBCL/3F29CyYS5uX6HOveiklqBp4Zr8raCL4uTS9+E7mKxu@vger.kernel.org
X-Gm-Message-State: AB4q+uHsHBUIFgwpchjVoVPzbu9Z+xkQhejD/R9KGpbpSNpEGWLdGW3c
	YPmia+WQF5VWgOv0rFwbUt3OsqFdKXS92HQtUZOkLiH5YdK/mySq51GYpF5V8J9j4NJNow9wu2e
	Fbc2HPDFwYCSH77BA7Ze+LHygqeseu/aPr2EnJKE+VasbMVbmtbwwshqAAuoCA9DIIbOE
X-Gm-Gg: AZFdTZdCIRxiseBh3Xc5jVy4yqZLYYQfWgMAE4984hnVF1d4AXlQTlKVK8jgC2AEdW+
	UtkyVBGv/OlF9DP38kLmLkSSC+3J4JaIoq6KndD1+Gq+smhzxw7KyaUxpWRY+RYQIX/Ijny/a1W
	f7AIyog+DTgsn02uZihP4FPaRcqgfXiFlzpKOpqgPLR6/g5JM5rLNk58bqXpeZbf17u34kxBMrF
	6mkwef3R2QcQ8duDdO9IeRXGZcdWaj1zy2U25zPqz8g//x0JHDHfdL8WjI4xWe97RGtAa1i0wQx
	Dgc/W+oe8Qt21KBU/BGBIWeOBVwNy162F7TtvYjGrSrOSxhyHe5OJ91EkXvkJ9Dteno7MjZc0rG
	VyBJa+fXBW/xQjSQdHDZ0ngXRjWqaqrftkguS/cu1reaQlWpfSLs5JUk3H/e2WpqtL57rdXw=
X-Received: by 2002:a05:6820:4d54:b0:71a:e6d2:1e80 with SMTP id 006d021491bc7-71dfa11e16emr2495498eaf.2.1797350504079;
        Tue, 15 Dec 2026 08:01:44 -0800 (PST)
X-Received: by 2002:a05:6820:4d54:b0:71a:e6d2:1e80 with SMTP id 006d021491bc7-71dfa11e16emr2495437eaf.2.1797350503320;
        Tue, 15 Dec 2026 08:01:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d8d15sm831191a12.34.2026.12.15.08.01.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 08:01:42 -0800 (PST)
Message-ID: <589d8791-4e48-4299-a9ad-0f16d7b5c867@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:01:38 +0100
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
Subject: Re: [PATCH v2] drm/msm/a6xx: Create preemption counter record
To: Connor Abbott <cwabbott0@gmail.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Sharat Masetty <smasetty@codeaurora.org>,
        Antonino Maniscalco <antomani103@gmail.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261210-drm-msm-preempt-counter-v2-1-c4db29e89d2d@gmail.com>
 <6d804e62-fa3e-4fef-89e6-4e8082ef3a5a@oss.qualcomm.com>
 <CACu1E7Gz5S1wF=S-75iqkwDToYjJq4q4hNknVOhC8Dmb3oSotQ@mail.gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <CACu1E7Gz5S1wF=S-75iqkwDToYjJq4q4hNknVOhC8Dmb3oSotQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MyBTYWx0ZWRfX082bnyEFLA9+
 psf6BQtLhmLC2PwyAkB0gYrZN40fHUtBG+RQK6J+HRhWk64gkmSqIpjqt87PI8noEeMA3vma1YL
 llG/xh6RhkUuMsJMbUihRJK6DeutBjU=
X-Proofpoint-GUID: 7Ewi48rJqgg-RipSa2-jdm7yAqC4XU0q
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b216468 cx=c_pps
 a=z9lCQkyTxNhZyzAvolXo/A==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=kiGxK6nOR8XbVlsaaRQA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=EyFUmsFV_t8cxB2kMr4A:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MyBTYWx0ZWRfX7E0jWWMBhLiE
 jrG8RtbRNaUgS9gpBFQaOwzzpDzwruZDXJqy0UE0ezmLJ5mxPbmzqgefDo1qlFaq6ZR28L9BWK/
 oEW3+QNpp/UpKvnhJN3hTqQsTopoSvN/QEU24Z060D1YQVbU2bWAMVpJvDIsBuqMFXlfMNNQJig
 WGpPNJjYcrywziF23ate2ITZ6AR8ZPUaRDZNeQaFsqw92KIETg3wQlWhEIPeZ8eAptS0IP3xXMX
 sqHV0YZkkSJKKFFd26Xmw2laMZ2SnH7eZkRDa2DfW3T8LM5sZpnmUleOb732r64v4HztL7XEaqv
 im219tI8Z7ubOji8TYCUcodTvSQ4jLg5kAP1HqJ8ccKWnIViRu1XnIJxJwJMJTSXFagJOp9BnLY
 LbUmjSsXYDc3k3JS/3O/3tXtamldKCeu3aTK19Fe+b+VrgSkoVw2ggA9dNJEp/KemViBONM8jtB
 OtGakUoI+i26vesvpjQ==
X-Proofpoint-ORIG-GUID: 7Ewi48rJqgg-RipSa2-jdm7yAqC4XU0q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150063

On 12/15/26 4:52 PM, Connor Abbott wrote:
> On Tue, Dec 15, 2026 at 4:02 AM Konrad Dybcio
> <konrad.dybcio@oss.qualcomm.com> wrote:
>>
>> On 12/10/26 3:58 PM, Connor Abbott wrote:
>>> When we initially brought up preemption, we thought we could skip this
>>> because we disabled save/restore of performance counters. However it
>>> turns out that the counter record is also used to save/restore
>>> RBBM_PIPESTAT_* counters, and these do need to be saved/restored. Create
>>> the extra preemption record and set its address in CP_SET_PSEUDO_REG.
>>> This fixes save/restore of RBBM_PIPESTAT_* on preemption.
>>>
>>> Fixes: e7ae83da4a28 ("drm/msm/a6xx: Implement preemption for a7xx targets")
>>> Signed-off-by: Connor Abbott <cwabbott0@gmail.com>
>>> ---
>>
>> [...]
>>
>>>       ptr = msm_gem_kernel_new(gpu->dev,
>>> -             PREEMPT_RECORD_SIZE(adreno_gpu),
>>> +             PREEMPT_RECORD_SIZE(adreno_gpu) + A6XX_PREEMPT_COUNTER_SIZE,
>>
>> can/should this be a separate buffer?
>>
>> Konrad
> 
> It could, but I don't see why. We have to create and destroy it at the
> same time, and it needs the same flags, so it would be more code for
> no benefit.

Non-trivial sizes bring about non-trivial bugs.. Hopefully LLMs can
watch our hands there.

I don't _really_ mind either way

Konrad
