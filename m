Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413004;
	b=mYPR6QxIhHyE6mt36aPcPWap+fsxYhIlMhzvUmza09zwwUM99AjBGukY2ZFMhd5Nyn3k
	 dVAeyPPPOdFc41xiRgpW7xGgnchZTqO8yiknyerk8UcReKUq7xKcYQkin/lfoxF5IAlwK
	 jUzMjmI0FFHd6Sts7D3IpcntZ/rKe+feEBmsvPitQ3HJyiw5cMdGt9oK/O/P6nWAMxMJU
	 OMHTwNj0XAN1tBT2g35qqPa/5YlaJYG60jKJ5H0KWI1Mj6fvlL3uQJgIz+SZngu1ocMj3
	 AwCnyqUNqACbhN8a+z1iAEkni1oRyC7A+mhzCIC6dgSD+Um24TtqmE/7SA2VWA4CSrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413004;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bn482wI5NBwHitdaM37itVERqRS+qGRSonilUuDLGxI=;
	b=5svRB8OqHBtca9Iz2wK0iIhQCiC9q8w2KuANi76ZIl78DowjqR+YEgwv/6rX4tnjVLpW
	 GdSLl7wTMw7lYXrQqAXwcoI/56LHY28GRkqYyDxjc0SR8cqg4zXssIH4SLDitmav6w4Bh
	 xibF6Dn6koDtYqeYyGDsF8FUz2Kd7vNbvEHK/4+xy1o2vCaq+YCBaXcOa5lmFPOEw7TRa
	 Gv1zyF9bpK9/04kYYh8xRcgSVoCbYPXtSfUCf57PqhL80EmcLrzbdN9N2TyyUhZwo+2VC
	 nRZj1NPKpIy9zrgHDjqbWFY+meZyK63Qb/OIHLMSIzAOXJ1th/xyEbHsn+vS35ynCXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JIz6N6uW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HfhZ0Mee;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9950B606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:23:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9950B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JIz6N6uW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HfhZ0Mee
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8B71P1859996
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:23:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bn482wI5NBwHitdaM37itVERqRS+qGRSonilUuDLGxI=; b=JIz6N6uW4cA7eqVD
	X7fgP9O4iTCzvvbSsKrhoktBXrLqh0sGk8BuDAeWegSg8hYRE96WW09lM1y593nr
	CC/o7cGsimKZffkDiYbA135Di5qVtSYb5X0rp5MscFhhngNAQciBLqJlK4NHGSZl
	67M5jg4Ni/pX7Tp7GiZ+aATkKwc3pbc6VragNp5c0ZXc10V8CRI1atffH9V1QJI6
	qLw8aceTYPkdxzdfdAIFVJhFJ8p3dgr11YZYHWPU1IphrYJICjAqQtjFt4FeWDF+
	yjCnUTP3JP31U756tJ9g85Qu0wP33QNH38a1kWkao3bVDZBNBLq+7BjibubjDFSn
	9zNrqg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn52w26-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:23:22 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f1f1f2ecfso33377085a.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 01:23:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797413002; x=1798017802; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bn482wI5NBwHitdaM37itVERqRS+qGRSonilUuDLGxI=;
        b=HfhZ0MeeqYPrOLl1osJvxVeP4u14pnVVnW/mVc1EVjT2POoORMmVG2xRBUQ2wE6lFV
         ITjrYTQDbd/8r0KxXKtEehY4Qv8CoV7Bix1zL+iYaMoEMq2Op4OrgIqYaju50+oDWJlH
         xX7dfQmcWxbY/iG/dIPWMB20Zdv9mMbU0gnMDvS3xS02vI0Wgh2wNA0CohYqz/1RCZB2
         ViWk0lO7cOd3UBVLZuRHFKLiNsRErSJSQIW1m52Yds6YZRAkRmpqf4dFduVT5uxVaxh9
         Rixpb/ljkvsfdRTi0urF4kFdGQi3YPqNH7G2OK4eJvhbwO5krFIoykBtpkeMbj0zeYvC
         SGaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413002; x=1798017802;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bn482wI5NBwHitdaM37itVERqRS+qGRSonilUuDLGxI=;
        b=g2s2DropImHPSez82fEtb5hD0t/cZt3caVuY2bdZWP78FUxosUvQlxUzT4/eRxgQSl
         rLXdJ5SdVwkyk4Ho85Dj9u+YSgMUd6o2AK/fGwNqmfcfytiOGf3U52EBRkCr6qX8SiU5
         AJx5JnvvI4f8R/TDVBIkuy+AWMBuPn+hRg8WahwiZV3mGokFpcldp9FrhwKOtO/O15CI
         BDKSsG5QoTbLz71nQhhMkzmML83iJ46DLhIgpMSGyLqNDuTN3IYfPvOjxkJ+HEJ7SBf2
         kIIZ9UpXDVIzHWEXtRCY6goIpa2jK1la0M0W7L6EOPHaaIrWnMtXLIxQ8qm6efOdJHCB
         mb7A==
X-Gm-Message-State: AB4q+uHNHjcUWEWokxjy8MZcdLsNvUffX9MRJFbLv5sOYTBzQyuqGJql
	SVeIfv0Q28Vdhusu/R7qZpyy/vEPUgORvTXCVv1WF5Kpp1IE1fm0hbXzJfqlaGs28PnoRpCB7yA
	JY1FV2h8CFdJjXItE9KysanXmkmJ46al1emox6AMRZ3PvOm1shnFzUAvTeTILnzktgH5H
X-Gm-Gg: AZFdTZfHkZjUFw8EyrpsTXKNtORYRq8odSceOo5WKKTsWvomUI2kMIcQu/mbhivnE+m
	960HJOLUArqPP2LJ/9iuH6DZmTZyLo9izG5s/nNwd8iGNEPPdQJL3rrqmGHrJbi/5E4dWJi7r0X
	8ATRhlJZkr3ywkri0qEfdXDlcZgzxLPw4Oz6BBBKuRe2ivD+Yvz1qmY2NoWrQ/V+LnJySgQPj5h
	ycPYyk2ycnWLWNLrFbGQ/7xn2gMhqRNv9F7SN9DF3eBswd3PAMHfY+wWgs5yXA//6E8ddBR54lE
	6X9CA7gxGIYU5eQJaVs6qNVqu3/P4K/kKpA4FkU+Gb3iQQl4sPZAohJBmrD7Q1MCWZ0BP1miHrG
	GdMGiVMunk2INyPN1PtaiBu0cUc5Ol7n2IqzXDg4WH3gOxJCQ4xstj0X9BsmFWJUSHlOfjQmvZa
	Hx4LWZiA==
X-Received: by 2002:a05:620a:a7de:10b0:94a:e44a:b3f9 with SMTP id af79cd13be357-94d4898e352mr331073285a.3.1797413001609;
        Wed, 16 Dec 2026 01:23:21 -0800 (PST)
X-Received: by 2002:a05:620a:a7de:10b0:94a:e44a:b3f9 with SMTP id af79cd13be357-94d4898e352mr331070585a.3.1797413001053;
        Wed, 16 Dec 2026 01:23:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625fc5sm1699501a12.3.2026.12.16.01.23.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:23:20 -0800 (PST)
Message-ID: <8ca2cf12-82d6-4dd1-a426-f9ec29ae68f6@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:23:16 +0100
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
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <DNM1AVCFG9V0.1LQ7HV18BSDOL@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 1NPHOTWsy2pAaD_ZSD41YtSkSo42D8S6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfX32Zrl/cYK52s
 VKh4zhDtffNDmtDHVpZ/UA2Wl0bGe72/YXUScXBOchXcvz/H/i9a7yhAmsIAvV87Qnj8xEIzb8t
 zbUWpIvSC2CX/+3J75RlXCrAkjTRvfg=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b22588a cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EjmIwaLd5PXH7R5RTJIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfX0DdtgnsUGSUf
 4mSOh5Um4g7mA7D54PWIy4mlPZbjysdTNY67LbCOTtElN/tE/vCLngsFXmIP4rmGpKFmlG3iz4C
 N6kMXygJdnxjfUUDMbH6Pc4gtXM5RywmXQu+yN+pP/NUFBSXTF6NS1KMu7iceeK0/CIZB2/PRn1
 p5gY7P9zTjSRNcVKOV0F64F/ojLhpG8kqsDjvYAJETr27aB4FB+bbDjs9T13nsBWTC5/vLQ+sRs
 pAVmtBeUqqfQ8znBhSAUbNZPY3/2bm7pbmJoW72BjHZCNuDNyOM46T++RPyMdp8LIwCHoCPAe/w
 mK9uJ9iVg7Iobj2b8LtDlpYJIwCgtsMggx/VXzjXEsVNykbVKHMeizU3VlowJHe7tJ1P676ib2z
 wY5H1ygle3Q+V3vdM2LIl4bnCcFCU5R2ABSMaAUlyPfkcFvHmEFtlq1EMbJOFe0vLNJBTNdLTfV
 +A4+RUmJ+fWDHVh4Jiw==
X-Proofpoint-ORIG-GUID: 1NPHOTWsy2pAaD_ZSD41YtSkSo42D8S6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160037

On 12/16/26 10:03 AM, Luca Weiss wrote:
> On Mon Dec 14, 2026 at 5:24 PM CET, Luca Weiss wrote:
>> On Mon Dec 14, 2026 at 5:16 PM CET, Luca Weiss wrote:
>>> On Thu Oct 15, 2026 at 9:59 PM CEST, Michał Szczepaniak wrote:
>>>> On 09/08/2026 22:15, Dmitry Baryshkov wrote:
>>>>
>>>>> Qualcomm MSM8974 platform has five SMMU instances, used by display, GPU,
>>>>> Venus, VFE (camera) and JPEG encoder. Each of them follows ARM SMMU v1

[...]


>>> @Dmitry: I still need to try your suggestion... didn't have much time
>>> for this platform lately :(
>>
>> Quick self-update: tried with this diff that I made a while ago and it
>> works much much better! When starting up kmscube there's still a hang
>> but after it works.
> 
> So I tried a bit more now, just oxili_gdsc is not enough but ".flags =
> ALWAYS_ON," for oxilicx_gdsc (which also keeps oxili_gdsc on since
> that's the parent) is what's making it work (with that initial hang, but
> still)!
> 
> Dmitry, any clue what a proper fix would be?

oxilicx_gdsc powers the MMU. Downstream also takes the gx(/non-cx)
gdsc vote on that (also on a4xx, but not on a5xx onwards)

Konrad
