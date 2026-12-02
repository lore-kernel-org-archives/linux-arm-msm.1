Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213471;
	b=CxV+fnNfmmI4hrnQHEoETIpRCvIIzeBPvQ5y8gCgLV+p3XgDwjFarA5t2qVhGKWzmeIb
	 NjEWNqeG7PmXREqMSNIy1zOKtVLFT955/9KwjGwAmmwnuvFtXHoVXM2BMNeTgmlWMXIrL
	 wE3CrrMsvQBuCEyrgTJX4T64zVhzVjrABDPKLyd31gWsPogHKGtwF6DXQ3F9w1C7flI3K
	 kS0W6FWhdzSdRgBzu6G5VzHmHsD61LtN0scPcphrlhrbbZZMiLvq8Wn4R/1tMVM4JJo4g
	 buEIe1X585V3lGvQlrOWqrn5Q42SX78ujlOpmwFO+fZzrMXH8xHh7b1vK7CJjxKuSug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213471;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fWnEzoq8z9vHW39km5q66gENXUEYrL60+6GGHpKMrgA=;
	b=xFxMXUf5/OFAp+fXr1rhXR1xFuyULvX7KxLh2BBr4pPIcWJfAhHOSoBDAHxghgVadw+X
	 rqy9T8GZCrwMzGFt4FFEFEbJJ7GuhnCEpaCDdqgnYdjGc1K7D9b6UY0GGKUs2Sob3TaF8
	 aHd6dB9879qvNaMVLA/LNmdFWYfLvRHRgCgq79WrHqkqtxVJiczrVS6oNpC3HP53PwbEQ
	 4lF/XPYMZ/cwUGv9MQdm3Uz/1kW3mT3tZY5AigMsAe6hjn38R/A7r8q4Gjbgy/iX5qqIC
	 CleBxg3NKRVrjbsDZvHODztNiIsFSB0xT2DXU/sbhCuBPn1/dF2+jZLu4hENeIGnPEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MbaaOWO7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QvR4mMRr;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B069606A332
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 12:11:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B069606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MbaaOWO7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QvR4mMRr
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2B2cFM848572
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 12:11:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fWnEzoq8z9vHW39km5q66gENXUEYrL60+6GGHpKMrgA=; b=MbaaOWO7H8uhJ/mi
	uxsMsYuse1uDt02/RudkyTj+UtPPHq/aP2Sofa2jgVOMZFUOsNQVXSriVLJGw6P4
	iO1N6f1XIAyO43gCuf6hgA67Gb1Z/s64CNPyedeJuk7ZxkXlp9/DJGDjFYXez7bT
	8tnsPFgWjX6IL+vjW5K8a9BdjRvZx2Vs872LSSkZTCfT0mZOlzcGZ3TzhSDXZyZy
	n/wAT3nN+S/fL49lVN1d8SGubp3IVzB2rh2FXP3EmJG+lLr0XorDRkD68GavJ2pt
	pQqrfj4dk7XHeABhpSrWkc8v/ep91lQB86ERAPK6ugPYfUzS1pihohO7MsTAA8jx
	epZSTQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj43089f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 12:11:09 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94993a54a73so130318585a.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 04:11:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796213469; x=1796818269; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fWnEzoq8z9vHW39km5q66gENXUEYrL60+6GGHpKMrgA=;
        b=QvR4mMRr2zB92JOmhe9xLkEcYqfpPYU9jAMeU2ohOsGrT6N7/MYb6FXIKtE+N32zgV
         F7h8syweChgRKxCtFQfB8DOD4bhYaF4VHQOYvW5Rj61ySodmM3zBjPLXZaBxBlvDAgyG
         BYNiMQPhWtiIGWjZAlxIZitBU6CMfSak6QRenE7PzGdwSfsCJtFE7OdijTbcj0iVY4n1
         T3FR56lr4a6uB0pb7b8qkr/UJFlPfStEs3292J2bI5aya5htfdud/Hf0/LsqhIXh4F9m
         qmSMOzJg7Qcij+57Zn2mn9wrEzOXi6CjzGrTMj0wCOZYxVlcSXtCM+YA9p8zv9NmKYpx
         yTUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796213469; x=1796818269;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fWnEzoq8z9vHW39km5q66gENXUEYrL60+6GGHpKMrgA=;
        b=SfiCci1KrtEWemnHbHOieNXAIXikK5Xs5L3bUnZLwwuzILbELrHnwOGY8xAACvBEU5
         TaIPgN3RUjyNc2LOlMXO8mwQEjXK5XM/dpMbH7OphR+6oAacvuMud8e/OhV7hX2plCGo
         jQjQLuFmDKNKFrhQNjPMsl+KfOGZP2Stxx31AWEICIu5RGnJxp7zlDE+lupuWiESzr0V
         56mLQOGxgBwtb7sKM1ZYfkD5D7FyJQu8P9IwrnsRcPldq9wxBTGTi41QW47b39PEQZxg
         t+ka+Y/d9Lm6zpV8Tt7vgNRfzhzetgSM9pIFCb2MUOckF2/AmUPsyNpaEoIGARmaqcRC
         gYPQ==
X-Gm-Message-State: APuU4Z+ELH9CKfosK6/YkXUcVhM2uaKS7I8hKzUu6MYv3ovPChjUREoW
	adGJE3WKTKmuTY101VjGAVTzd8p408nnz8wQB4dKrX7OeOae+tqBujhhWxO+ifwC1PnkzG/BxzV
	gh4Slq5XpG9Z1vhCapsQ8Jw5gXJ/o2Inkn6frU9ffzRq+32NIK6JsIqM7X/q21Cr+1hIZ
X-Gm-Gg: AZFdTZfjg63xcECrTNEu7wJP1E0s+Cm87lD3S2EffREEB9EmcFA/aBVEMd44rc30nxQ
	WfFMHFhK6divkTWB4OVRyAPU/7mj2ijlvVsitf5qnbFD4faQh5F/4Yj9k7+fx+9tq9gJjutzosj
	U9Ohig3OPXT4B2OTkkjs4o1KDzQSrboXySIFSnNxjVAZcibf/OeFCEEBH9PxDJQZwgeZW2PobjF
	7/HFnxpJvJLy73fOLf8TprHNdSeogBs7C7OK+k5bxEBDJzQoESujRx/hU7CZhoUNWX2AbhVBvl5
	iOW4jx4n5Xz2LDpMUDVZS0bBCtpRANQHCWdVxlRAnSvMlyh2HUQxARuVopSp5swsV1az6Aw8WoE
	KYjdHHKtamj+YgjTx4E0MoJK+SNsoOZpbWH1ZzBlW4PlSbVO/QLIon8Yryuwi4NVfueHNSA==
X-Received: by 2002:a05:620a:8f0e:b0:949:95d6:4038 with SMTP id af79cd13be357-949bab34d21mr6294060085a.5.1796213468679;
        Wed, 02 Dec 2026 04:11:08 -0800 (PST)
X-Received: by 2002:a05:620a:8f0e:b0:949:95d6:4038 with SMTP id af79cd13be357-949bab34d21mr6294056585a.5.1796213468280;
        Wed, 02 Dec 2026 04:11:08 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad00d2asm1386090966b.3.2026.12.02.04.11.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 04:11:07 -0800 (PST)
Message-ID: <f7ff77a0-0857-4a8f-92d3-bfb2cbbc9a9f@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:11:05 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: sm7125-samsung: add fuel gauge
To: Erikas Bitovtas <xerikasxx@gmail.com>,
        Erikas Bitovtas <erikas99876@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org
References: <20261123-sm7125-samsung-fuelgauge-v1-1-edcdef00a6ef@gmail.com>
 <ae9fda95-6144-42bf-ac4c-ed9c59628c40@oss.qualcomm.com>
 <354e99d1-da3b-4ce8-a52a-aaa4db41cd62@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <354e99d1-da3b-4ce8-a52a-aaa4db41cd62@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfXwwvAjA8+3vdx
 nkoD3TQ6BFXL1IU2QuU1RuJn6jl0uWfrpf3K82YRpRWGYRtSL2jhPzgCtS4qL9QVUEHkNhGSVwU
 35Y7cJ5vNpwp0jY76FlIyX0M9y5dLRvVPxW5jVJLm0MrGx+sZAH0O5RTBg0Qgym3BPc6oXet+v/
 rW5uS73mFyV4M+eiE63SigrRASLeA3JNfTSWy9DEaUdn3Af5UdNhsvynz2UCdOBf9zGOV3MrNda
 UFdRIVmB6xSIPUr3pJDzJoOF/HjZd3PW2VF05aHesTzbOybgYUaYmDgC4L4mzoet1sqBYJGlSC9
 sCJoZky5nUaeAl1oBFTLOckeq0dL8bh3WCmMKoJGrBW9886SpPsX3oZQAPn953o3pmZaSsKZBYX
 vyOsLo53NMZSp2NKjFf4rgssXb1DeHUiG6n2zxQfOiUUzJmI+8UM+p8lZCSkTu6Gf3iDp2MXa6f
 7zViheAgMxbOCa1CTbQ==
X-Authority-Analysis: v=2.4 cv=X7nHu2Te c=1 sm=1 tr=0 ts=6b100add cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=OQN141zOAAAA:20 a=cPpcPW0Zx1CZm1M7MnwA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfXyEGZ//LmODB2
 I5XxNneE2DF5mCgl2HVaAokXZiIKALDr39lXol/T9cnqYr+WlOwK/V5wrSz5Xv/NEHqTDQrIytg
 +5Xm1sgALKTh8qk14T2z+gdJRECxnrg=
X-Proofpoint-GUID: rG6-vDYzxW4aLcoOIhJD0D1DFx0lkEHf
X-Proofpoint-ORIG-GUID: rG6-vDYzxW4aLcoOIhJD0D1DFx0lkEHf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0 clxscore=1015
 priorityscore=1501 spamscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020048

On 12/2/26 1:04 PM, Erikas Bitovtas wrote:
> 
> 
> On 11/30/26 13:01, Konrad Dybcio wrote:
>> On 11/23/26 2:02 PM, Erikas Bitovtas wrote:
>>> Samsung Galaxy A52 and A72 use Silicon Mitus SM5714 interface PMIC,
>>> which includes a fuel gauge as one of its features. Enable GPI DMA and
>>> I2C controllers, add battery bindings and enable the interface PMIC fuel
>>> gauge.
>>>
> 
> [---snip---]
> 
>>> +&battery {
>>> +	charge-full-design-microamp-hours = <4500000>;
>>
>> This binding:
>>
>> Documentation/devicetree/bindings/power/supply/battery.yaml
>>
>> accepts a million properties. Does your downstream tree give you
>> data for any of them?
>>
>> Konrad
> 
> Hello Konrad,
> 
> Samsung has its own bindings for describing battery which are different
> from batterydata:
> https://github.com/LineageOS/android_kernel_samsung_sm7125/blob/lineage-24.0/arch/arm64/boot/dts/samsung/drivers/atoll-sec-a72q-battery-common.dtsi
> trickle-charge-current-microamp can be taken from
> battery,low_temp_topoff and constant-charge-current-max-microamp from
> battery,max_charging_current.
> There are probably more, but I'm not sure.

Right, these custom properties ultimately translate into some
values that are either directly written into registers or that
influence the values written into registers, just like the
upstream ones (which carry different names but often similar
semantic meaning since they both describe a battery)

Please throw some clanker at it (or well, I don't insist on that,
you may as well do it manually) and try to map them.

Konrad
