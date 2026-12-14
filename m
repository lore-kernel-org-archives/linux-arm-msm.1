Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242306;
	b=rYr5m5rvWy/bFMhuJl7b0RhWuHWd9r/oNkwYY6LhYVm/sqgyRJj0lDG4HAb147pOClkq
	 6aKkgDbyrL302eyYzckJlvyJtytwWXzJKrRmXwsB2JQKTF8oyLx0L0ElKf4Z7SiUzZqOo
	 0RscC41lqYf82d08A2kT18onGysz5opdU4LLEmiiSSFViRRGXM9d+Fak+znv1EuGM3PGK
	 oMTyAyRl7fSWZJJ51ZOyK8y2da3mtRQtXttEezxM4uaG52uULaXq0H01zojSY86MfJWTW
	 ECm+wFmvY8KV1X1Y7pyYqXMWlhrKjcCOkljPxcmJ5SMHoM9nMFK+lRFh1MOseccY3Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242306;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=crnQeA5yJxCvPfmdUsXP77jv9NmpNz3QimJ6OuDF5+E=;
	b=N0P4RdsKPX4hq0gNlU9Jrcyws3mhJMGQ/eLIKG4k32JU+D+vt6dTVHsEZwMxtxayMOoh
	 ynNdvZLKBfBZggEp++jNRKl+bKOuKuwl9RJhGmjUzciNnf0NkmF1ewJiqc5BGfmKwFmDJ
	 kf5U/qYbQF3hq9seDSVFqgXyBrTuvlWwT9BBCqr88h/bfECkC9bj35ttrogVU+GibJ8ns
	 PokfrmRpWjOZmWWzrCP55VTf4vzqzeYq/6W46bq5DUkRfJcpd0jn27RpYaF7T5Qh4OHVV
	 c0hE/V2s4ptcFgYy4ttnqDAz36IFx4S9A3LV4cQpw1g75CHGGHieIXBSvpFI9ja5jaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VmC+RugT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e6Db4+u0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04E7B606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:58:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04E7B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VmC+RugT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e6Db4+u0
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE8oKbu3892679
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:58:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	crnQeA5yJxCvPfmdUsXP77jv9NmpNz3QimJ6OuDF5+E=; b=VmC+RugTMFzNUt9R
	oROWSz4HvG3Rf4ikMVTpB8SsRGEPvPvc9ixIN4CiA2KaSWjgAg89By/T9kswIUHD
	AEjAyZbX0LmKNONEAOZHUF7kcdP7TmDTPEyffcjoT0VpmD59iZh4CugO0vxQnKFX
	3kJY/V4wNQhTHagQ7SrVTDY7xviiWJcoQbOhKpkAh0gnYUr95A/mV/zmdDjuGhmd
	UjVYxlIj6kLxiiSaU3SCazdKcpoifgsj4X/WQTwkwyBvGC/JZMODrBGHWbcFg5+7
	QeS3a2S6tLaSsu2TkIObVYZJlVFJ/SMcsddwwyTFgyUq+gpg8uFD5/A4WnIjyDUR
	LsYgLg==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2g94t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:58:25 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce1a8a7930cso903370a12.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 01:58:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797242304; x=1797847104; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=crnQeA5yJxCvPfmdUsXP77jv9NmpNz3QimJ6OuDF5+E=;
        b=e6Db4+u0C3wkkM1agXL7FYyO1T68FWlNIJZw42Rm3rLTddLDKAEhBj1xPZY4oIhg6f
         Y5nm2C6N/0+t0Lw42fy1maRmEfzatfHEnpzoMWryP8G0D+eVQ9JyotoMhg28z8pSLm1r
         7AvjDrVWxythmYrRxiNlAHb0fw6rO+3WzEtOPrw8gGrKxhjd9NnOOYlimpu+N9+sGrsI
         gVzcvZGELCMQqIXACVnXnVSZsaQmegU/bp2NFWJdWeE8yow+OwSm70Okfw57XF0qLW20
         mq50Xs5zt7BijJG5CECTATxnMaGpVL0lNi7l+F7wMyBn4Iq4pBTVh3gT3/aSLMCWTOrl
         qDEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242304; x=1797847104;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=crnQeA5yJxCvPfmdUsXP77jv9NmpNz3QimJ6OuDF5+E=;
        b=iBXfY+YjM+NKZulbc3UOrZ1m9PNz/dVyEg7t0n7/2YuHiN6UvCHcUFyknYFiBSpoFK
         EIVz+2s9jveEpf/PtmxVvYBZdo1DD/aVrdA3Lmn1mvqQlV9TRPU5FWtYzGIn2PolBUBs
         e3TY0voiE3AjsLnkC6/AUB3734fVIxM2z8vvAqIsx3qevIobwGZd7tdiiSRWi1Hpci0D
         EGIVu+LXPTI+j/alu/aPvU+2vf1Woqbp3RhqHRz0Lv0C4sYcrYaR9H2zKjfg79/AOtrH
         WN3mF9F/a2UA6jH3WSpuScbWxNrLTMpxRZDi72d6OT3LI5orWsj2/N0FTApkfYU5UIBQ
         9ikA==
X-Forwarded-Encrypted: i=1; AL+hErFdGB4bXbiLAJhdQ+d0y6014doX8B+Sy7O5RL4iTAkx+FDYGvTUk4Bs7B0hkSx5FDSZH4fYK0N3UEVvWFXx@vger.kernel.org
X-Gm-Message-State: AB4q+uFUNUnCrx4THEcjkzB0fAO+Kwd5UhXu99J4kzONjHiEJiRzrrTz
	8c9rtVbiHVzGiyoS92CIIR3zjO7Tg4yZs7q7U7wC7TEon+Y0D3XKuePGlDJ0g4rDNHO298fQaT/
	Un8Uery10z3EenYwSNONk7e81J8pJ1gJEB4BH7buDnA/TIVLwl0X2UvzNuY4R0YLm3KmI
X-Gm-Gg: AZFdTZcu9550zbPchGA1xJM7Kxns0gf+VikZjqriASQLe4L1ypaTVeY0QgHPivo1FcB
	9fVgL3xQeXVlMFf25cY7MxNGLzb1VgBVE3S+bjLaf38etWRY0DY62lTzj+6AvXHEoIVifkUBYo+
	mfR5/DuUyZubuqRVHnO36OEaMynr3rVU6GvJBg0WhN8DD6VkKGFPBXDy4IGtBc+6nZwUWos8LH4
	39ih86hdfoJeucdBwbgKOuwOpBof2DA8SGsiHpTY0nGOCjPJm1tYS6nF1Qp4sY/mUB7/5zEWA/v
	rOi1LSyX8alkP6ZQgxqH7Y1tjyv5WyO2cigPdK+LbAcpGdtjAsC/uINEuls1rIg7fqMJ5sdKWTj
	rCwFCONhn5FLc7EUrdmEe1V5BlyeolFZkn2YnPNtbv3uqhrkYrObafjWc7ADjPhEgJOBeLgdTq6
	KZcvgua4cC+icOpTveeIALh818SOjQsKDSfqf4YDHJiFEuUHhogSsQoRQ0HJ6IcMneKt14T4x4V
	Q==
X-Received: by 2002:a17:90b:4c0f:b0:3b0:c11a:9026 with SMTP id 98e67ed59e1d1-3b8e07213efmr5578670a91.55.1797242304465;
        Mon, 14 Dec 2026 01:58:24 -0800 (PST)
X-Received: by 2002:a17:90b:4c0f:b0:3b0:c11a:9026 with SMTP id 98e67ed59e1d1-3b8e07213efmr5578649a91.55.1797242304005;
        Mon, 14 Dec 2026 01:58:24 -0800 (PST)
Received: from [10.79.117.126] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf00470fsm16286862a91.5.2026.12.14.01.58.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:58:23 -0800 (PST)
Message-ID: <a8de09fc-1703-42f6-8a45-20a31ac7d470@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 15:28:18 +0530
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
From: Iranna Mundaganur <iranna.mundaganur@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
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
Content-Language: en-US
In-Reply-To: <7a73d847-ee43-4a8f-9149-2471230e3969@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b1fbdc1 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=gtA6OWlSOCwiRRUoedMA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-ORIG-GUID: 8EpmqsCslu47qM50YrtzuWibD9-2_1OZ
X-Proofpoint-GUID: 8EpmqsCslu47qM50YrtzuWibD9-2_1OZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzOSBTYWx0ZWRfX6Hl4nO/rAZYz
 5C4Uhe6c/zksEnzAoewoIWRenjeUvl7dfj6WgD2F/fu3cx1PVDGTeHWYDnZhTZyrIop1yuhFIKO
 slw6N/KFqkwpyjPXYzqCu6XHVmrhtyVYNSsZg9DrlYYFcCixNcBsNpCGl/CeQS7Ups/MACjOB7D
 AtTplNehR6+I3qee1DRJhixWmvCpR3pnwADcWzjlqxUtwmF1XpIQ4e88ZPumVCH/WpJkQB1PB/8
 FluUKvlrhTSP3cAN1pZbptbvhVq2go9jmgT8yCgTnzrE6IWzSVhReygTplRHmBVRTavJqehUPlx
 Vy2o3KDcMsZ6Lynj7uWM7tlaoYRW0ZC9+eZNnfIijd2xkImfK7KEShtOXxWvo0h8+tEHHVXV5m2
 Xd9bc3GwToVPMAqA8wc/nrlwNrWJ7vlSYdLMbDzFLKBDSO5yHhFsQ+TunEXpg0aTuas4PzcvPNL
 3DUZoqLXRb1nMAAi65Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzOSBTYWx0ZWRfXw6el5DiaCwdF
 rE+OAJvXqp849U3eMXgxHCzg+5gE38Cy9iuSe7Vb1b0+bU503jA0iUvY4RQpwF9H720t64MNbUs
 irdA/Hi3O0xpdJZ6B2vxFNAHEXzqH5I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1011 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140039



On 03-09-2026 09:47, Iranna Mundaganur wrote:
> 
> On 31-08-2026 21:55, Bjorn Andersson wrote:
>> On Fri, Aug 21, 2026 at 12:54:03PM +0530, Iranna Mundaganur wrote:
>>> On 19-08-2026 17:16, Konrad Dybcio wrote:
>>>> On 8/11/26 6:44 PM, Iranna Mundaganur wrote:
>>>>> From: Sairamreddy Bojja <sairamreddy.bojja@oss.qualcomm.com>
>>>>>
>>>>> Add the missing SIDs for the LPASS eNPU masters to the ADSP
>>>>> iommus list. These masters are exercised during audio record
>>>>> use cases where Environmental Acoustic Intelligence (EAI)
>>>>> models run on the eNPUs.
>>>> Could you share a bit more details on how we can reproduce t his?
>>> This use case is not enabled upstream yet, we validate it downstream with the
>>> AudioReach application where EAI models run on eNPU0/eNPU1 and need memory
>>> access from those masters.
>>>
>> Even more reason to provide a proper commit message, clearly describing
>> the actual problem.
> 
> We are discussing this with the team and will get this fixed in the next re-spin.
> Thanks for the review, Bjorn/Konard
> 
> Thanks,
> Iranna

Drop this patch, as the required feature is not enabled in upstream.

Thanks,
Iranna
> 
>>
>>>>> Currently all transactions from these eNPU masters will result
>>>>> in global faults; fix them by adding the additional SIDs.
>>>>>
>>>>> Fixes: cd1d174c75f7 ("arm64: dts: qcom: glymur: Add ADSP and CDSP for Glymur SoC")
>>>>> Signed-off-by: Sairamreddy Bojja <sairamreddy.bojja@oss.qualcomm.com>
>>>>> Co-developed-by: Iranna Mundaganur <iranna.mundaganur@oss.qualcomm.com>
>>>>> Signed-off-by: Iranna Mundaganur <iranna.mundaganur@oss.qualcomm.com>
>>>>> ---
>>>>>  arch/arm64/boot/dts/qcom/glymur.dtsi | 4 +++-
>>>>>  1 file changed, 3 insertions(+), 1 deletion(-)
>>>>>
>>>>> diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
>>>>> index f04058d2e089..6b06e0acbcf0 100644
>>>>> --- a/arch/arm64/boot/dts/qcom/glymur.dtsi
>>>>> +++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
>>>>> @@ -4084,7 +4084,9 @@ remoteproc_adsp: remoteproc@6800000 {
>>>>>  			compatible = "qcom,glymur-adsp-pas", "qcom,sm8550-adsp-pas";
>>>>>  			reg = <0x0 0x06800000 0x0 0x10000>;
>>>>>  
>>>>> -			iommus = <&apps_smmu 0x1000 0x0>;
>>>>> +			iommus = <&apps_smmu 0x1000 0x0>,
>>>>> +				 <&apps_smmu 0x1040 0x20>,
>>>> The correct SID base is 0x1060 (although the mask makes them equivalent)
>>> Yes, will fix this up in the next re-spin.
>>>
>>>>> +				 <&apps_smmu 0x1080 0x0>;
>>>> This will bind the eNPU streams together with the ADSP firmware stream
>>>> into a single iommu domain - is that your intent?
>>> Yes, we've been told that these SIDs would need access to all the memory
>>> regions ADSP firmware stream is given access to, so we want them grouped
>>> into a single domain.
>>>
>>>
>>> Thanks,
>>> Iranna
>>>

