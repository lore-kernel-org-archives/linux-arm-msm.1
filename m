Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432046;
	b=QMGNTBRz2s3U/+sJMz5LYp0kaxC/mrP6SpfkB4TEie5MDbekODNgkCTAGODJHscKY44D
	 jqCiziZpjRYnWhrF6ACFt4ZXzmMgXmWz/zkc2JGa9hVR343CNCfB9kUwmMqvxNKagaFE+
	 ZRHc+ua9slm4KWogHdWw2Ibms67luFRc82tecz/xC0OyYgxiVvWSyt9RnouFElbHBoQI9
	 Dnwbb4GZ1bONIH4IcPAIDelv5EoT9cCR52NclpJ5ATkkb3ao/AcRg7GZm1oYWSGCgjfpK
	 bZPfsY053EkCjmKloG34wzyOC5msrecVLww7gIjo30lqzMzZ+Ivvv63WUL3KBqD7HAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432046;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=b4o8U+3r76AeEXeYmz6sbcKtLj2i0d3yvwyplEmtYnE=;
	b=T0WIoOH9zeOzlzgHPCsSP22rz//o938wHwzxxMKqc8u3BYMpVOsOl9a61xD/2b+mYW70
	 blfo3Ob1Skwq7eeeIytnKAcJaR7pIEhJq+iasbYs9S/za9Ek60uJY9VeNaph2iblGdx+B
	 fSFk48b0uWkUvLM/Hct4B4Q4y3C4Fkb8v+2NMvAWaT1l6E+HUsA8hqLWxGYyZ0nW4dwyV
	 Tkf2a6q2wAehwKoNjuppf7xU08X3YEwcBgdv7KhtMuLiQ5mUmTXURe8XfgONdqaX+sb21
	 PAUtwnL5uebmPHYNcegiEDa/uMFafrs8tNcNDP2RTAqXBPbsAVGT6snkaoq/y1Yh8VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JXFIyN4Z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GX5+uW4p;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09B21606A320
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 14:40:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09B21606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JXFIyN4Z;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GX5+uW4p
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbGtT089101
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 14:40:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	b4o8U+3r76AeEXeYmz6sbcKtLj2i0d3yvwyplEmtYnE=; b=JXFIyN4ZcdO9mqeQ
	rZaUoceVoPYlN0VYyrnqWWCekyGot1rlQT2KNZeqYzNJ/NIvOhyPpfoKffuwhGsU
	Gv5sdnQkNPNc3t3w3cotNHAaifgIL8oDdEfeRWmfdPPinTwwZguCvUtn7OBrBZNj
	Ubg4AN100lFdqGz1ehO46eDAVFmaPFuN4XJNm8lsP0g8u5cwk/IL0f4js3KKQFzS
	hc7hwO9t1Ed4jVg0rkn3Xkme+Ga9KNCtL+TBy9LiASuUFxf9KF4Yw+dvHSyM8DF6
	zZjSvPqApRxKHHuty/55DX3S6y8thmRGquLhky8jd2BCLBWMaHZOGuE6p5sRxh+r
	wv4HBg==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs34mq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 14:40:44 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f0282786c5so149513e0c.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 06:40:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797432044; x=1798036844; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b4o8U+3r76AeEXeYmz6sbcKtLj2i0d3yvwyplEmtYnE=;
        b=GX5+uW4pr17kVsVYTk7f65fLMrQryKy1bvyWpAq35FF6jCjW46LuEBCL8WyXEIy0K9
         4aU2Mbr4+Fu0RVXKV6PiYgJ/5sduPE5MY/PiIocKRaV3Qi3QHWGHvQc0/4npi4YUXezz
         D5uQB5AY7b4SNEWHVaFgY1ZCqMcRUg9vr4hyxAszxBS9lJ2lIegCxQhBLWCg5k3b3mN1
         yP8S4kNsycJoeXxHtVaYBoR5kdsBfk2vRB7nIlI+HqpLzyFu2n6PeSkWvqCrLJy97VAo
         Y/bJJs0bKsZsZZx3HY3HLJfSH0YcRgi7X1L4Ia3EtGYLeXJ7sadxdhSAn372tyaMjGWo
         6Amw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432044; x=1798036844;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b4o8U+3r76AeEXeYmz6sbcKtLj2i0d3yvwyplEmtYnE=;
        b=uzE1hpuOPfGuxqNmZjzIa6S2TUZAk5GJyu0CfZBPYyZhCjo3O/ZheDzls0C17MrvQ2
         JiPNfFT+FGzMJ9ar5mpUHgjGfpGKeznEpa92FzZorHQ+Hx/c2hquxyvE9ffYGseriNms
         W4cCpIrmpTHzxBuz+Ye+29wgjJPqgP1A/mp9UdGn6eJwsUYvPRyVCZ6NCYS0NXq8dfUC
         WdYhT8RqGi/FkK1WsHQD4P072SXDS1dxXH7LGPU3yjzNlr4TazaVAtVTScBCNI5Ie6Ap
         B4aspYuXNVANrEPNR3KX7kHhMA3heixhKVXAfxmFoVCKDoXh9yCO/qw1UKgcitlA7pTG
         1UrQ==
X-Forwarded-Encrypted: i=1; AL+hErGorbqRQ5XNfPmEdAYL0pehZOHRGoBvwSral4Fds5wvZgLo7xUcmzIsDfQrZ2wq4mJiNZc+J4Mr92V1UDJJ@vger.kernel.org
X-Gm-Message-State: AB4q+uFif2MyCuSk0xEBatvGaMLj/gC0cs+VGvOITtNb81pbA7mBcKii
	aEkjjFe/x3uC1L/vG/mRTNx8rVPz+4zAn9hyx7CdZNWoqxL4SCmRBhT802dI2ybs4g5T0b4MCtd
	Ay3z8bWMl5f4nUtpo5ut4Uq/dnNH8qeVjRsDGcGIRT4a1ymQ32TMk+zrD2F23PhGt1Uky
X-Gm-Gg: AZFdTZfU36zBaBXEOJM2xvbfY0cRmRi199qQK4Hgf90WhDG3XyEzWUsUjEkVqKjjWZ6
	VSWGJDRYgilVt2QygWs6K6/U8s9+NwQ2KsGdhsIV/mJr4x6s/TXAq8u3qI+I90ZIZl6NnEvVl2b
	koQo82G4gRypyyZbDq3N1vbpCQhHrRfJ2hAieeLT8oYd0g1paV3iTT9/rEFy7fb+3IxQXXzI0ZC
	Bef2ro01IIUxJKDD1kd7QnWn9S3+AClbFy/0y56Oc3IQZfcI/yw82N/WUt+nHpvB2uBJCZMVb6/
	4bV3Kzw3pvY4qLq59ApeyLpYYyNp3X7GJSKpdhN4dlq8zsrkHhRreMUGDedQKQJNg9o4exTFCpG
	svKqPdUEgMtAa5aJxetszZIK99N3ZkK/rmtVKu1SbbFeTivo8e14b68cF+X3QqM3+oIKYqbR7ZN
	Jbx155Ng==
X-Received: by 2002:a05:6122:4a02:10b0:5f0:6027:a2a4 with SMTP id 71dfb90a1353d-5f1ab6a52e8mr1622859e0c.4.1797432044081;
        Wed, 16 Dec 2026 06:40:44 -0800 (PST)
X-Received: by 2002:a05:6122:4a02:10b0:5f0:6027:a2a4 with SMTP id 71dfb90a1353d-5f1ab6a52e8mr1622847e0c.4.1797432043689;
        Wed, 16 Dec 2026 06:40:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e934f3sm84543366b.21.2026.12.16.06.40.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:40:42 -0800 (PST)
Message-ID: <282f437b-7072-4e94-bc45-11797b254f71@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:40:41 +0100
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
Subject: Re: [PATCH] regulator: qcom-labibb: unwind failed OCP IRQ setup
To: Yaohan Li <shunsheng1218@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Dan Carpenter <dan@pereq.eu>, Dan Carpenter <error27@gmail.com>,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261201070615.3115855-1-shunsheng1218@gmail.com>
 <64f2d219-3050-4b3f-859b-72f59231503d@oss.qualcomm.com>
 <179730043802.1585171.5132603990452092294@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <179730043802.1585171.5132603990452092294@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b22a2ec cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=CodXhbswZwCHeWpB5fEA:9 a=QEXdDO2ut3YA:10 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-ORIG-GUID: oqtJCFz5f4b_b0xLJCbO6j-XgIwwmNy8
X-Proofpoint-GUID: oqtJCFz5f4b_b0xLJCbO6j-XgIwwmNy8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1OCBTYWx0ZWRfX0K1hvhjYgct/
 UM9d7fN9FhnJJecD5hRA/Huag0Q0NW5Tj39H9v/5KHkzwHm83i0DF+zxA230NPBtkdVNRTmtAsu
 qpYarn8rTn/7QjFar8cHEeUyH5ubZVs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1OCBTYWx0ZWRfX+ywCgeTrHxDb
 S+DAS8ZMh0DYtU+e/cgCXazEd/fZGcV+9nd8LNifRa24vZbDAjyP2vFxakFEsx/XwleJkYIqfr3
 WCI/H2ddXKPC2u80yDCQVEf5H+wqjMcA5B22umKz1Svlzq/PvfqbsD/ctQwlVbqrXhIFGM0VF/1
 oKI9YNzlTS8peQAt4ch66SepAnzCv9y1eGvMoUKKykErZ167ZR4b+GK6la7cBOgxOZvOY7XhECX
 DmufA8LDs9FgBZXS9qaY07yiVxtlxRs/IhOpRK5wP7XLKeV/dE/ziNHugPRBJ+d7dYMyWaNxmSm
 ZhNPZc1H9lqSOa5L3Bz6u5PAcnE/hEZnBj0juqQyEd/l3cQLl2UE/he1OGC2zD4ZdQCW6NfrHK1
 4Ghq3B5LvveoZNX/Z2CgbwSSEHy0M1lHkSEySQpYyGfAAdfx4fQyglRph0EwwtX/yQ+t+uyrWbe
 irlCVlFBeVEsI58noJg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160058

On 12/15/26 3:07 AM, Yaohan Li wrote:
> On Mon, Dec 14, 2026 at 12:19:37PM +0100, Konrad Dybcio wrote:
>>> +	/* IRQ polarities - LAB: trigger-low, IBB: trigger-high */
>>> +	switch (vreg->type) {
>>> +	case QCOM_LAB_TYPE:
>>> +		irq_flags |= IRQF_TRIGGER_LOW;
>>> +		break;
>>> +	case QCOM_IBB_TYPE:
>>> +		irq_flags |= IRQF_TRIGGER_HIGH;
>>> +		break;
>>> +	default:
>>
>> I guess we can drop this entire hunk (as a preciding patch) to trust
>> the trigger type provided by the fw
> 
> Will split that out as patch 1/2.  Before I send v2, could you clarify
> two details I noticed in the driver and DTS?
> 
> 1. qcom_labibb_set_ocp() also manually writes REG_LABIBB_INT_SET_TYPE
>    and REG_LABIBB_INT_POLARITY_{HIGH,LOW} (0x11..0x13), which are the
>    same QPNPINT registers that spmi-pmic-arb's qpnpint_irq_set_type()
>    programs from DT once IRQF_TRIGGER_* is dropped.  Should patch 1/2
>    keep or drop that manual polarity setup in qcom_labibb_set_ocp()?
> 
> 2. pmi8998.dtsi defines ibb "ocp" as IRQ_TYPE_LEVEL_HIGH, whereas
>    pmi8950.dtsi (and qcom-labibb-regulator.yaml) uses IRQ_TYPE_LEVEL_LOW.
>    Does LEVEL_LOW on pmi8950 IBB match the hardware design?

Hm, it may be better to keep them then..

I *think* ibb should be high on pmi8950

Konrad
