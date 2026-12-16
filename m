Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420385;
	b=nctpZl74936fnvvrV3qVU8FxI+bpKPpo8JXVkgyhp7V/z+NTvYE7WBEBldepJPCc+KvE
	 rRrJCeOTod4c6YSSi1nCan1xu6+m06VqMaS3q3aNVn0ArJj+bh+YNIvzbkON5FbeFW/HO
	 AfPKPnLKRjufSqSVPTwv7Jmabp+F+Pk/X/3L2r5M8QCfNc6HYjEbL4M9DzRC20UP8HkfB
	 +QwQ5Aahm+KLCaPP8NI90qd586vWZTaFpVz/XjUwhpf3kob9fEX+W1u/0y98e0MvPQr+n
	 nK2X8s2TI5rXykgsA3/4Hc8Xm0+wFkHYvA1daCGDXfL464lOrJ/ItYniivpCKbBlkcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420385;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bfxpo4O6AVFJSaNYxz/+Fzy7fe+jCJHyJevHk4P0A0Q=;
	b=cY21z8D7m4/4DBoPPLXpullTlvizIny6FlUtF+GXVJ3tPlkN7HJ0H1+b41P97hHqdiF/
	 9gPkQXHFVzz0kdYpbQX91LavZ3PGwabe8mCNZsXh/8mDZK0Y4Z/ZRWDMWE0BWA12gGEsX
	 SvBiDGFVmKCbuvqsE6DHxaOx69FKl2PQs+NfoAsRC/rTlZTS+8nckz1T5katbyKpNffOi
	 HXVust6l4PQayN8qFerL4vGGrjuSX81Vt8eCN3N1ykdS+QeV6xLbaxfJOzka6d2Y+muQE
	 VmvYz9jzn7VPfOw0M66R8FyS1ZFgL9wVZhKqlNl6enOGg7RqXcOYc2GELmzw/l3qjng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Mf/2Vyno";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="KMWfZ/v5";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18298606A321
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:26:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18298606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mf/2Vyno;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KMWfZ/v5
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG9qEov009131
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:26:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bfxpo4O6AVFJSaNYxz/+Fzy7fe+jCJHyJevHk4P0A0Q=; b=Mf/2VynolSQDF6gE
	zkMxwLIwOptMQfcfV3UMKAg5QtpeEiBoBze/Zryj5++A4VM0yxnqIxfu+LGGtMEO
	QYTByRynwhRJZ+BuCCNekxka8ZEYoa8t+iaGWXcFeRvOyqLNm4Vs1PzP8zw+jmDX
	RvJPs2RaT8qgPyVezgPTEty1spyscCHdFugN5b3IcbLxZRJjzUhrd8MK9SkVU17A
	DdMY+MEHD9V1YdMJie/D6oiOArudBQjM5WALoHtU6qQXZS/yzDNUkS19PlpGEjQJ
	H2vb4J8xNoEvHPV1tWO2GAwrQfVwcMJvi0gBl9PrDnvZCz2RDLq7+JGhDxIvecjR
	X6yc8g==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0gfw2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:26:23 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55ece5baa1eso2546101cf.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 03:26:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797420383; x=1798025183; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bfxpo4O6AVFJSaNYxz/+Fzy7fe+jCJHyJevHk4P0A0Q=;
        b=KMWfZ/v5Zf5PvTeKlPV83PlX70IzeUApR/LUuilMHrWC5aDiuTC4H8OEzsJqGqX3SZ
         JRopoMNWGEjB2u1pkUtVnGyvNmSUFgfZP0vwOfauu0MDiaGulCmh8QDCUPQ0hs3yHgGS
         PHR3E8jnGcn3/hDNw01wVdit+L3A6Qy747NiJYXg7AHOe9X4WEyhuJObthj3fkSHO9Un
         oqOu+fkqU8pyhhMK+jLE5UOjLcw51HpPxgDc62Mt5hy2Uf9ZDMwf1+qxr94CimGZmmOe
         q0SCBENd9RUWx+8hTAnVWj2stW24W61rDFHfbabMDY0l7221jajhJvVj07mQ7R69sV/7
         JqhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420383; x=1798025183;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bfxpo4O6AVFJSaNYxz/+Fzy7fe+jCJHyJevHk4P0A0Q=;
        b=A1lvXKC/QN63joxX3vKMpGYEq21cDhUGx79md7wnC8YK0OAONQ4NfM45r+Pnexxs3T
         wJqT75NRihyR8mZTvdX7AaS00gS+mkflNTzzctvmrObxo1fV/krC8dviwYBrtyqqk29l
         v0PJN3o6HyMRrr6m48xmPzrmYIBM8z5hZ7t4NvnOikUBSANq6tLXhx2MrtwaK0bOYiEO
         T7MV7OKEfHQxh0YMdK4K2uw10jdlBMPEtjBN4PZyyQ3iAinI8GDiKv1dvVQXPCE6QAXR
         UpOhUFkTcR39pKDUOMba3+jQg70u4aDXXkGgGyLGfJF/jl6CEY0Ui1A2Zir5YtEnauxm
         J7KQ==
X-Forwarded-Encrypted: i=1; AL+hErEKVzNgNUYjnHk8xMWIgZ9tLIoSNhrWcvt5bdBWxUzKmwS/XwuBLGyeawH2G4e3DFl5n7+chgoPxUt6p7r/@vger.kernel.org
X-Gm-Message-State: AB4q+uGQsGRbBcnpOMgAsLOGBiUB9kQOB80v2sMrR8RE/hMmjjEffCJb
	vVsj+IK7l8HLgAVJI7MbpCPA/3dlacaOsOVFvLLTHmPamxM4hcb/tLS+oTIpRi5WvbTQK18tHBW
	CtMCid1KqvvFVWlsq8ueRe6MUR0f7uf2oyFIUZT0dDy/ijzhQ8gdkgk7XFlvCDkTKexzO
X-Gm-Gg: AZFdTZebMCOUaIm7zMT52eouo95quBJzzzJPlfSkOcUGQUAvNTnJJvIiQCsHvgPuZbs
	4Uc5/O4aLxLwVsIRz+tX496e9cLBbxGqjt+CeP3LWtAVp7hX+PEqYZvfEFhkU/cWKqC4dGtP1JQ
	jVLs4XcPyuu1/EalTEH3rMzweTJQhkJeREwKdq6XD1tiHpdgSAzMttWCJ7Pl2lVrfTOh+ll8o+a
	xJcvKpnTs7L+S8WF75YueSzxCqdAwt42UKlY5AIMKKM9h5HECRZoZCgFlU6fP8UZNn63g7X+JFl
	ozzWwmd81zADWN/zLVNNawTbRaW6tTo8HoOMTFt4O1aZhLyCB1BRErla8ajXLG92qo9KO2KAeZS
	HaszF+SvCps0/FlBSWbKRirYDkE3XmEZ6QyJiPeB7/Vx85P9/dpzSGzHhFqdepryE/dbZHVookd
	TJavnSzQ==
X-Received: by 2002:ac8:140f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5603dda30dfmr40102001cf.3.1797420383225;
        Wed, 16 Dec 2026 03:26:23 -0800 (PST)
X-Received: by 2002:ac8:140f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5603dda30dfmr40101741cf.3.1797420382764;
        Wed, 16 Dec 2026 03:26:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed40aesm68258966b.65.2026.12.16.03.26.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:26:20 -0800 (PST)
Message-ID: <38d22867-839e-4f51-969b-9a208d0dcc63@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:26:18 +0100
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
Subject: Re: [PATCH 06/12] iommu: qcom_iommu: support non-TZ-managed instances
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Luca Weiss
 <luca.weiss@fairphone.com>, linux-arm-msm@vger.kernel.org,
        iommu@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com>
 <20260809-msm8974-iommu-upstream-v1-6-87f5cd492560@oss.qualcomm.com>
 <08bc7c0c-4e15-4e76-8ed0-34dbee36a6ce@oss.qualcomm.com>
 <a2fy6smhao73nr4od6wo443622ym5exlj6qp4nb6wdfzgx7nkb@35a3nyftkhur>
 <zxkhd3uytuswubndlqs6racplzss42ri22schi43moeyhi5y74@mlgaoepn54sl>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <zxkhd3uytuswubndlqs6racplzss42ri22schi43moeyhi5y74@mlgaoepn54sl>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Jgr4cpl66lNNH5Vfj_ZsNrEcjI2g6BaJ
X-Proofpoint-GUID: Jgr4cpl66lNNH5Vfj_ZsNrEcjI2g6BaJ
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b22755f cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=SXPox4hB-qmAgDONS-MA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX2Fu34nZWMqsT
 BaJrttEbvRu5vvrcraGbn2KIXjsl7pruTdEehipXI+XLNJVqCFpHk5RLRwalf9n6UzQoqaSuyBK
 u7XbWSQLLfNIt+wL5WjBt8Rd3w685ho=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX1cWQvAQlC4uz
 vpe36T1E43kwSYwZybpth74T00xvFgHOv5HZgZ1Gx9VvwDNUn9lQ9kRQiU+8foyFTiQ84eYqVeL
 3BcOZ/RJjOo6DZOLz0uCTws03IKgoNS7kRz2o1hXG76zQWFByaa30bLlWpAllJvQ8pehEnrk274
 2V+Tp42EeIJUGLcBkIqfOuFkuL4U3NuoLVyjYdcq/zUUuC6Z9ATKyQv+qtDJyhico0XUncIytuP
 aLxESUwKXZe8iCxzO8ohmuL2J8LE+y0fxrEuMpOdDetYXmTSNRLTQQKgnWjR9gUrbfiwlO87iOT
 fiW7NbOhLdqSCw4HCW7fiqU1LpWEDL82aG3hawU8jyMRaY3Ir0Gfg8nnY6RR0R/6dQub/UBWTCZ
 Ccl1NKYv1XZw06xEsRkLgR2KYma8v9d2YvyqCHX4CFsDkIZLdIKaKYdQgnB32ttrGMTkNRrX2UU
 BjxKxePI/fRq80s+UaA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160045

On 12/16/26 12:24 PM, Dmitry Baryshkov wrote:
> On Tue, Sep 08, 2026 at 04:27:52PM +0300, Dmitry Baryshkov wrote:
>> On Mon, Aug 17, 2026 at 01:40:43PM +0200, Konrad Dybcio wrote:
>>> On 8/9/26 10:15 PM, Dmitry Baryshkov wrote:
>>>> The GPU on MSM8974 has never been usable upstream because its IOMMU
>>>> cannot be driven: unlike the MSM8916-style instances this driver
>>>> supports, where the secure world owns the SMMU global register space
>>>> and the OS programs just the context banks after a restore_sec_cfg SCM
>>>> call, the MSM8974 GPU IOMMU is not managed by TZ at all. Nobody sets
>>>> up its stream mapping, so attaching a domain leaves every transaction
>>>> unmatched and the GPU faults on its first memory access. Verified on
>>>> the APQ8074 dragonboard: restore_sec_cfg is only accepted for the
>>>> secured instances, while the GPU instance exposes its ID registers to
>>>> the OS (IDR0 0x78034404 / IDR1 0x10000003).
>>>>
>>>> Add a non-secure programming mode, derived from the downstream
>>>> msm_iommu-v1.c driver. When qcom,iommu-secure-id is absent, reset and
>>>> program the global space at runtime resume instead of calling into TZ:
>>>> clear sACR/sCR2 and the global fault state, invalidate the TLB and all
>>>> SMRs, install the per-instance stream mapping (SMR/S2CR/CBAR, with the
>>>> downstream MEMATTR/NSCFG/VMID/IRPTNDX values) and enable the SMMU with
>>>> fault reporting enabled and stalling disabled (sCR0.STALLD, matching
>>>> the downstream terminate model). The stream ID map is per-instance
>>>> configuration data since it is not discoverable from the hardware; the
>>>> SMR index allocation keeps ASID == context bank index, which this
>>>> hardware requires (downstream msm-3.10 commit 4d92ea10aac3 ("iommu:
>>>> msm: Use CB index as ASID")). Also set CB_ACTLR to redirect cacheable
>>>> requests to the L2 slave port, as the downstream driver does for every
>>>> context on this IP generation - on MSM8916 TZ owns CB_ACTLR, so the
>>>> driver never needed to touch it before.
>>>
>>> At this point, would it make more sense to retrofit this atop
>>> arm-smmu-qcom.c given all of the differences vs 8916?
>>
>> I'll take a look.
> 
> I gave it a try. The GPU SMMU works with the arm-smmu driver. The only
> concern is the VFE IOMMU, which can be either OS-managed or TZ-managed
> depending on the firmware. But, I guess, if we ever get to that point,
> we can let the board select the "hardware" compat string.

Can you share some more details on the "either" point? Does that
depends on the SoC? Or maybe on revision?

Konrad
