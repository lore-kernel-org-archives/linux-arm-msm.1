Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497174;
	b=BGxLUnex9SShTVP9TBvOs0o6zp9WFCkkAt6vDzEfDIcXJfRW4XMsY83nzFwi42HcZqDK
	 CCD0QguauCYilZBUC6sFPQ6jY38gXKj1CCN9y/weuo3roMdP6aYsrl6k38xfjeRDE3Z2Z
	 lAEkH5hhpoFnIhGYn1t5hsLdQJ7BmjXKXdOWI9hynsOccLp/IpZfYRdyZAX+MWRATvImc
	 8m4c+diUTKKxN3I0BOQp6Z4OPyZt5mNdQXit34zHSGtBzXIVIL299Lxq+BqFtJwJa1aKG
	 1wvgQwCXBcgsDMG2C7xfbLfB6qMcqqt61riLxkNRaT0twjiQr//fuuOeCPwZfbJMU+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497174;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=jL14xo/OTmz7/YUGYntAaOv5OGo+l2TYiFNTTCHDnD4=;
	b=T1Ihp6Hf8ZJNgpD1gZEKatv5G7W0hMol9OBsXpVwRPZVBxESSJZ75iomTfvzcqG2BiAq
	 ZPy8M0/Cr3oXg/NFTv9cpVor0yFJkPpkt8es0PEvmrgNeQJ+6sIk6SkwPfxY6HN3uVy7A
	 w7i6LrInlHRudtka2SA0AYZL8Hg9QkGTSCh+8QnYC0uoK9YAOEdHg6WoXYLY4QLkq01BT
	 8aEu1xtKHYQd23FbOWhOVitYhj2189/gD/Fn+7mWGauESuETP6mOSBRhIXglNoIddRRpa
	 KCWZmWNSmGVb1GWNwym124LCK9Sq+rpRga/7nej//wEgYUZ6dRAkcUAXmqxyUg4rgIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ics0FLSf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Ib/Obtvc";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE97B606A698
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 08:46:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE97B606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ics0FLSf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ib/Obtvc
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7bwso2395355
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 08:46:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jL14xo/OTmz7/YUGYntAaOv5OGo+l2TYiFNTTCHDnD4=; b=ics0FLSfv6QB7EpY
	V8CW0J0h1XZXpVGw88UHJlcOpYJnsGNZ5eKjnM4L1Iqxc/jPvP+WFKpsJvsiVUzR
	9ceIkkgijMvCJd3wF3eT/irbOIXPDHsn0qIxJ9064DjtgSDTTccLZsMV56wMcMM3
	lfti2opCW6HIcGDtSb7eCg0znzjJZ4jBKaqTtdT/zdHlBiZ2dt18tTUmtMH/T+GI
	I1JF1F8A38AMtZHeR3PccGnrexoxEqFBGVr2vr2Xz1Jltay+HdeaZdtJVv8mTSJn
	JZzkmb1FBqGaK6fptff3aMLyw7xk9fK17+sBYNy8TMOEaj60TaU8tcIB1lPdZNqA
	NgKpHg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxkdjj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 08:46:05 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9493e89d4f9so86751985a.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 00:46:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797497163; x=1798101963; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jL14xo/OTmz7/YUGYntAaOv5OGo+l2TYiFNTTCHDnD4=;
        b=Ib/ObtvczNMDt1qc3dUyKrn4kkVJG97Fuvu816eOGq2h4IfbnmJ19cNyeljpOBbHZo
         ZYbDUlzx+pDw4mI7MsHweMYAZ0fewEnDEL4x3uxEdMrCYJLUUqNwXQvQJ03qij0mk7r6
         uv9XcbqIrNtYOgRQ4/6yxRMzXP9p5SxpPPvc5oP685lo42+LZHbVQ1Idqt+95yWM5QRQ
         lkTZFtsruvPg75YcnU+C6qvqwRSoSfZEMyFsJ89Z+VZdeDciv3kQKNEYfCf2AmrDiUOV
         oSpO0t5o+DjO0bCaQKTjCR9pd7E/31kf1SDSyQ4OqTExNiqO9i+rzwI84ZusK6yx3Jvq
         h92A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497163; x=1798101963;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jL14xo/OTmz7/YUGYntAaOv5OGo+l2TYiFNTTCHDnD4=;
        b=l4N/zxJz+kJkJIwh6XoOhzTsSKUojjtvbMHYeH+ElH9B1g1zY2t8sChcjW40Tn29Cp
         g/Qnhk3AJYjAWtGlCq/hj+phU774PtsLxO2r3kk09gVq4Uowg5N0LXYU6HnEmP04sVkL
         SzlX5VRF9BX/N1ORyP6yJ/KMg3myvH5KipXUiZt2ujDchNTt9lVzXRy436n9mZ520Qcq
         AX+HZIG9cyEptS3X65MnJEJDzfgEUXUJiSsAXqRU9f5q9cfGJqA5N9IoM/jz7UmnX/mS
         u4S04B84aQERRf00rbXN+HNfqw5Yr+KI5y+PONDj+4wlqAqxt/u8N1QmxyuveqEqp9Ql
         JQuQ==
X-Gm-Message-State: AB4q+uFZrhFRPg1UeNqjHrVuJgbgHojf6aL/3uwzLiVtO90aTGgwXgch
	OKcqdZUMhssMiX2JTlVD/TrEITeRxDoDSPj2VSmCiubijjXBaPUvp7JMMBEtnV5NiNEu1biCfEl
	0LDHfvAF8kF5sMFmpYotZk+NGooCihuxd+f7REz+yaEcwDKYsnt5jG3BgAOtsszWkqpQK
X-Gm-Gg: AZFdTZeIEYyOzhqeqwfKQkFaaktLp2T0H80ox1Sdis7WGyE+fzFwXIJ4GZ0ge7rpn9y
	XvqXG1sOX83LK2ckdHm9Op5npRHk3eW73NXCQjNdIQ5059O9EoHccF7ksF6nO11qmv6VkX0oaob
	sk/Trhe+ZzyB5RlQmfrt2k5c/6UeR+k0pX46Fcfjvvi1sye+puxamV+f5dlpF1repwUwNP0BCdW
	VLEJPO940TR4P768cmjnupKMa9us2hv0HIr76tbbQyLnY9z50gNhoSFOmIUU+57W0emE4uu5RfF
	H+BDCXsmHXkq5SjdTRzXOJ7nZ4ohz1hx1Er0acxXTedQihKDl9fU/TQLAA5WCgmLc/uAphJf+A1
	yH1wRCAHJVXB3XQ/yv+WBa7EwpGAsECI60swioengadeUSfKeeN69Wwh/zjD3DFP2bEm8lrlsNV
	raclENdJzcRZ7Pf5uATNfMhOR+GRc3o22QnYh6RE5PvGcjPg==
X-Received: by 2002:a05:620a:8c8f:b0:94b:4841:66bd with SMTP id af79cd13be357-94f11d04e68mr117764185a.19.1797497163131;
        Thu, 17 Dec 2026 00:46:03 -0800 (PST)
X-Received: by 2002:a05:620a:8c8f:b0:94b:4841:66bd with SMTP id af79cd13be357-94f11d04e68mr117760685a.19.1797497162474;
        Thu, 17 Dec 2026 00:46:02 -0800 (PST)
Received: from ?IPV6:2a05:6e02:1041:c10:2ac4:854a:c10b:98ac? ([2a05:6e02:1041:c10:2ac4:854a:c10b:98ac])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec9c60c76asm276687f8f.6.2026.12.17.00.46.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 00:46:01 -0800 (PST)
Message-ID: <bfa390b0-025c-49ee-9b02-70b8f3123ed1@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 09:46:00 +0100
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
Subject: Re: [PATCH v6 1/3] dt-bindings: soc: qcom: Describe Qualcomm SPEL
 hardware
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Troels Vognbjerg <hekatombe@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261215-qcom_spel_driver_upstream-v6-0-ba9d6842bd2c@oss.qualcomm.com>
 <20261215-qcom_spel_driver_upstream-v6-1-ba9d6842bd2c@oss.qualcomm.com>
 <eeb7dc40-d73b-4291-b635-032461832447@kernel.org>
 <4a844159-3d2e-49be-a834-af210e955d7b@oss.qualcomm.com>
 <e671314c-10f3-4f91-8cb2-63e509f9addb@oss.qualcomm.com>
Content-Language: en-US
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
In-Reply-To: <e671314c-10f3-4f91-8cb2-63e509f9addb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: tSIu053mxyRy7hYwbn2dQP5x2bp9hylZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNCBTYWx0ZWRfX4A44l6dv+nBr
 VKV7Tm4D7Spr990h6dGrzwYVgT892cZ8DX/0ZL3Y99GlsXm3vKY+ifkqIntAM0F9r65D2vIwNAs
 ktmXE2WMoyVE6bp9pTpploW9oQzWgpk=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b23a14d cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=xTnLHweAqILS-DJxTeYA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNCBTYWx0ZWRfX00HlJfvgQbHt
 bxVKxV3To4Xd6Q5L2HZ6tASzlwvIy5OzKpiI2/0NoEJ+n0oi5ADl3FDjz652me799BKmhuvrbI8
 bQumvsbqAY/E0AqxpGDvfkZmqhX0t9TDT1V5H5CBNsuXLpkLb3jt0dXskhujzFRGGYwVVsnD5x8
 SsOK/9rDmCEUNl053DSW82bfODzYbeDAdYvbQ+JBCEeLaBuh6hjiIDQMEnfkLFBjdu0GYHC54AN
 FQU7rS79blS+P0miltqMcvVSgyxgdeLyezA00v6w1UIvYIYuIkSRA5Cc5DvbXHLoDEKxPZJD+w/
 tEFsuOzhKHYPw0sLnvhqWEcnEtvfhfmIL+WUTV5PkhaBdqqZ1DbiOuhDlA0LsANVfJJtKBAiN38
 T7uCgLdfr/8e7UBGi/nhN0qq/BJBJjEOHYrUC/CC729Of1FsE8XncT6zW+IbpG1vzUABKLHdzLm
 1o2Z0EObuMIBl6BkPOA==
X-Proofpoint-ORIG-GUID: tSIu053mxyRy7hYwbn2dQP5x2bp9hylZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170034

On 12/17/26 07:37, Krzysztof Kozlowski wrote:
> On 16/12/2026 13:32, Daniel Lezcano wrote:
>>
>> Hi Krzysztof,
>>
>> On 12/16/26 08:43, Krzysztof Kozlowski wrote:
>>> On 15/12/2026 16:13, Manaf Meethalavalappu Pallikunhi wrote:
>>>> The Qualcomm SPEL (SoC Power and Electrical Limits) is a hardware block
>>>> that provides power monitoring and limiting capabilities for various
>>>> power domains in Qualcomm SoCs.
>>>>
>>>> SPEL enforces power consumption limits to prevent thermal overload,
>>>> maintain system stability, and comply with platform power budgets.
>>>> It provides:
>>>> - Hardware-enforced power capping with configurable power limits
>>>> - Time window controls for power averaging
>>>> - Energy counter monitoring for each power domain
>>>> - Automatic throttling when power limits are exceeded
>>>>
>>>> The hardware supports multiple power domains including system (SYS), SoC,
>>>> CPU clusters, GPU, memory, and peripheral subsystems, each with independent
>>>> energy monitoring. Configurable power limits are currently supported on the
>>>> SYS and SoC domains.
>>>>
>>>> Add a DeviceTree binding to describe the SPEL block on Qualcomm's SoC.
>>>>
>>>> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
>>>> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
>>>> Tested-by: Abel Vesa <abel.vesa@oss.qualcomm.com> # ThinkPad T14s Gen 7
>>>> Tested-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com> # Asus ZenBook A16
>>>
>>> Drop both.
>>>
>>> Please drop the tag, this did not happen.
>>
>> make ARCH=arm64 -s -j 32 dtbs_check
>> DT_SCHEMA_FILES=Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml
>>
>> make dt_binding_check
>> DT_SCHEMA_FILES=Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml
>>
>> They are not applicable for the Tested-by ?
> 
> That's a build command, just like running 'make CC=llvm W=1
> allyesconfig'. We do not add tested-by for compiler stuff, which is the
> same here. We credit tested by for people who actually test on hardware.
That is precisely what I find confusing. When I provide a Tested-by tag 
on a cover letter, I mean that I have tested the series as a whole on a 
specific hardware platform. This includes the bindings on which the DTS 
is based.

The definition of a Tested-by tag simply states that the patch has been 
successfully tested "in some environment". From my perspective, running 
a binding check satisfies this definition, as it is arguably the most 
relevant test we can perform on a standalone binding patch.

If I understand your reasoning correctly, does that mean that all tools 
propagating Tested-by tags from the cover letter to individual patches 
when applying a series should explicitly exclude binding patches?
