Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414572;
	b=KCjx91k/R0kIZr8iC32LWs04d9Dyuq22qDBIwdvizlfkEcEC7HujE06o0JeYUul/GT/j
	 0rNnWggmNIpGpINFottEAJoAsb+KkKCRzXlBPFGCaKJ1IJvcGLAMf794tkZ8qzxNDiREq
	 Rie14cx/P2Q+nm+gxa31tfTkK2zn6V0IHR+5bZX7scZQq1oS2YP2rnZBG7Hbpxuay9Qg4
	 4ZI4us0o+o9g4FoZEDvahBBeP/8yNkt7jRnJgYCaQTEDaZuC4crXBhwf3T4UAB2b+WX2n
	 X+EtTaBgwi+QSl7qzU/B7IeD+gidDzNYOFAI5g4Ak9jyGdsbivNT7PDJ3QvteTpSG9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414572;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RxnWIjyx65599chmxDNC4IjX0fK2KKxZVNX4DVdHqN0=;
	b=Uy3Rhiv9/d513FuCCxvfPktt3oqpeRpBlqxBGn8eqjXwgvev84V5CCWzn6DMH+UWdicM
	 Ql2Vmq3XnHtSyZ/8KBpB9X9MTd+c2layfOmMHGIRW1JGdm5TJb/ldj5oTB1WkMD5RinTO
	 3DOlerHXCii0pkt5C+3s7kJ1xyYMkmDiHFNSE6d3Hqmx77jZOlpQFGCM+T/6OP8VEeMvN
	 wZxde2uTx1gvcGA8xV3RWwfsFVfwgVX40GgaOGmdQBVLbn/98PH5NE4xZzXITLcnu+I1I
	 IFl0LtjkJuOvS4ox3c1fshEQEL/MJAQX/gu1NN+tqSFER2l1/ocdJePB5folK61MD0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TReiu6zx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UcfGE8VP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D24A3606A322
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:49:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D24A3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TReiu6zx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UcfGE8VP
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BBJ3423373
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:49:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RxnWIjyx65599chmxDNC4IjX0fK2KKxZVNX4DVdHqN0=; b=TReiu6zxbwu3HANm
	uJe3gnyIowJiotRUsGpzzCHAq86S0paAe8V1lEvVAEfUTCQ5m3IdYHktfH4TSBps
	KYB/kgmO5ofcMFybLgdHdXIpApNoNd3TtzXGH45wiAbcBm1rrkrfD5ZLPA95fOvN
	kxLWPAChPPuJFBesWlxE7W6yugwT+Cc6s4cx1qdTBsOefQRPtmxY6thg3GGjBNLT
	3BQ/Bw3xW5p2b77dk3cksccLB3IERFoICO1me0y7sH0DieSIlV5tYc9EoCekpdWc
	v2410YtAJ3PR47JxHgecfK/DPXXLreSnKEB7Y3+KBB4WMCON150HV3qfu0vqavHr
	JIcyuA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1s2dk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:49:30 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-530cd3dff25so2635051cf.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 01:49:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797414570; x=1798019370; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RxnWIjyx65599chmxDNC4IjX0fK2KKxZVNX4DVdHqN0=;
        b=UcfGE8VP3s+Bt5TSKcQ6H9wnqOIgLTNc/DHk9RncfvCqg7agY0D7iOIoYVzcTnjJ5i
         vhtocN94bu9k0yoMHX4Jy5tHmfspG6/wx6kU8Mjq0BvcnhSuZmIQxL6a6XmapMs0QRMP
         eQABX8Br4DSuysAjRX4ykOj3D72DzxbJmpf4wjWof+0ZU4I2j9kV7+yWX3bDpig4ELJy
         Bo4GUeu6mDDeFet4a2xsXO3bOSN5cYDyN/m1EhiTfA/cj103LazAxeSrG4PEiv5xagNj
         JoAORktVlfKZcA64SFkGqBiygqxSa9BOCDYujq3EySrgevyC4K013oArErwohhsz4pIB
         PPyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414570; x=1798019370;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RxnWIjyx65599chmxDNC4IjX0fK2KKxZVNX4DVdHqN0=;
        b=cwlRgk0M/3RICqj8GJS/jbnN0zsKdidqTQhMuq5AZ4pIEaNVZVS2ixlcvGoFNafhkk
         KxlfXUPFWFpzH6lzyfHCJM88UmL5dpD0hca3/PVUrjBWPw3V4YnrvdrzoJ8pT1w02hsP
         1qAuCnpNvSbr6a1tOFLDB7HEukN9Us1Z+L2k+E/KH/k64722izGC7M+tHWVat/2ghD6w
         B3FUaFzKGzkVlqLWKjvuvoTWoOUMtVg+OrrxvR7McR81oONVOId6nlNTTsZ6K8tq0Mx0
         pvkq8tk+AeYobzcPAz/8fAPf+yddZSU+1bPL26WJNqLGNexSyt4HVUAASpoBhlrTBZWP
         Co9Q==
X-Gm-Message-State: AB4q+uESovVnkQ3D8tUfhJfVuGD2uFLB8RBiuT1Z2BRXgXwISQYIKeF6
	a41AtJslZThlTmU291J/9OlL8EatyekPpJnDvgswZY5ioi7k0cwGOi/Z8X/WHRtIEjqbd36svXm
	aqSZIwJMjjkyTkIZZXmQmGsfjp+iEpCeU08c9eLctPsPh+UMZSaDUZhp1oRe7qFXRE+tb
X-Gm-Gg: AZFdTZeBgV4cWI787arpq/XMkGmiwKwCfhhemGMPC5neCyfoLWMPwd1Xm6LLUGYuvi/
	56NSQhcjO/4JXEEn7KV9wgPg7ku1gYEWoxrQDsbQEgFvEemM803IFQcFvPn8aIkxhjUQBjzOTjz
	EaaqCaG2ftn7mSjJbMKxW/siahAsM9MXDtdG+CQcsc94Oimwqp36g+Uig8l+vEwFnz/O4EogalS
	EumAtutSj1Z3JHILSzM79T+FjG/kXRtEPsg0vWt7i9XVgnqNSCUEl62nFeOkv2WWUou67SLihMJ
	V5tBnXx66uQBfgyzn8DX52VsNLOBXdM5NVr6nni31EsAAtCdXkTFlfPqPICUxDx155gYzf5fRhI
	Y00l7iAcwxldWzCbcJlrFxsxemwMUISTb+0I5jHonnCWuhgfr4fXF3XhsD93z59RQafatjSemU2
	T7LtCxTQ==
X-Received: by 2002:a05:622a:5c1a:b0:560:370d:1426 with SMTP id d75a77b69052e-5603dd99193mr53548811cf.3.1797414570006;
        Wed, 16 Dec 2026 01:49:30 -0800 (PST)
X-Received: by 2002:a05:622a:5c1a:b0:560:370d:1426 with SMTP id d75a77b69052e-5603dd99193mr53548401cf.3.1797414569506;
        Wed, 16 Dec 2026 01:49:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb4ca1sm62425066b.47.2026.12.16.01.49.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:49:28 -0800 (PST)
Message-ID: <ef475eaf-7ee9-417f-85e9-902aa7f60c3a@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:49:26 +0100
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
Subject: Re: [PATCH 00/12] iommu: qcom_iommu: implement support for instances
 on MSM8974
To: Luca Weiss <luca.weiss@fairphone.com>,
        =?UTF-8?Q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com>
 <1a469aa9-e4c2-4d13-b544-104f4065a14a@gmail.com>
 <DNKL9N72PJ8H.1NHBYD5SQGLCA@fairphone.com>
 <DNKLFLCVV31F.12Q4E2JOYZZ07@fairphone.com>
 <DNM1AVCFG9V0.1LQ7HV18BSDOL@fairphone.com>
 <8ca2cf12-82d6-4dd1-a426-f9ec29ae68f6@oss.qualcomm.com>
 <DNM1Y8O2Z2UN.2WPZMZ2YEWZP3@fairphone.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <DNM1Y8O2Z2UN.2WPZMZ2YEWZP3@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfX4MKbtls5qfkF
 eBxlrLETfzmVkmodYOqUhIrcGZAYWYPebBizkmqsPXbEjXyShdbVM7z5Yx9wwhXdJOMJfB+OuSV
 1AhABD6p6YOihytbfkoiNNV5oRosVQ2tKk6mBhKuZUvSst+wMJUiCHagY3kHrV6CD7tYXQwv7IB
 3qZQ4VOAU1ITSYehr4tCf9TzfHLD4XZHKztEF2il46eUSuheN4bySC2A/7xvFAIoJQapfRfyDc3
 /ZYztDEpUKVgRjMRfpvkd5UhiR4L1/1/oliBd7PzC6EJClxlaLddK7GGMRbPLGkGtFTruC/r/7f
 rk7uiKO+bmvyuKwV3XCFO6t4GzFQoPy+jtlT1wq0TGGX1pF+Vy/QqZB7/lB/1Y8MNqSa3cUkn7W
 vRVgYGuLLPqkzDvq/qZnw8zdkyAIAkJkIHlLckRBZnC/Xx1Myd6FN7frDmEE0yIO/DhnOXCtINS
 ThEuY1i/2MTBONt2esg==
X-Proofpoint-ORIG-GUID: vtkg6EeJb87EobannUYCUxJuM7cdTvcT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfXz1cdDOBZp6/3
 FWwGQwlX+o8YEPkrQZ7rcR12DEHRwN8SvPanQHkSUrVUjNqm/rsrNSofdiiAsMjxqo6ILqIloUv
 c+N/7wlUaGMnwn/vHJZo0uHcHaV70zs=
X-Proofpoint-GUID: vtkg6EeJb87EobannUYCUxJuM7cdTvcT
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b225eaa cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=gD8edJ-M6nVBg6rRyhQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160038

On 12/16/26 10:33 AM, Luca Weiss wrote:
> Hi Konrad,
> 
> On Wed Dec 16, 2026 at 10:23 AM CET, Konrad Dybcio wrote:
>> On 12/16/26 10:03 AM, Luca Weiss wrote:
>>> On Mon Dec 14, 2026 at 5:24 PM CET, Luca Weiss wrote:
>>>> On Mon Dec 14, 2026 at 5:16 PM CET, Luca Weiss wrote:
>>>>> On Thu Oct 15, 2026 at 9:59 PM CEST, Michał Szczepaniak wrote:
>>>>>> On 09/08/2026 22:15, Dmitry Baryshkov wrote:
>>>>>>
>>>>>>> Qualcomm MSM8974 platform has five SMMU instances, used by display, GPU,
>>>>>>> Venus, VFE (camera) and JPEG encoder. Each of them follows ARM SMMU v1
>>
>> [...]
>>
>>
>>>>> @Dmitry: I still need to try your suggestion... didn't have much time
>>>>> for this platform lately :(
>>>>
>>>> Quick self-update: tried with this diff that I made a while ago and it
>>>> works much much better! When starting up kmscube there's still a hang
>>>> but after it works.
>>>
>>> So I tried a bit more now, just oxili_gdsc is not enough but ".flags =
>>> ALWAYS_ON," for oxilicx_gdsc (which also keeps oxili_gdsc on since
>>> that's the parent) is what's making it work (with that initial hang, but
>>> still)!
>>>
>>> Dmitry, any clue what a proper fix would be?
>>
>> oxilicx_gdsc powers the MMU. Downstream also takes the gx(/non-cx)
>> gdsc vote on that (also on a4xx, but not on a5xx onwards)
> 
> gpu_iommu already has "power-domains = <&mmcc OXILICX_GDSC>;" in
> Dmitry's patches, so it should already be on when required.
> 
> And oxilicx has set the parent to oxili(gx), so that one should also be
> on then.
> 
> Then I'm thinking about gdsc flags but I don't see any reference in
> downstream to any flag that should be different. I think I've seen
> patches for various SoCs to change PWRSTS_OFF_ON to some other one. Not
> sure...

Can you enable pm tracing? Maybe something silently drops the vote
when it shouldn't be..

Konrad
