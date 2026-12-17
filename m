Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501847;
	b=G9u8c8xprRD+6HCwS6pO5joGYoxg2BZ+pRVaFt29FugCh+ismcaf7AUs3QPBnn9/7JZZ
	 agF8zxXvqwIaUGovkPxrpkSxNA3z1MMC9gK1HSzI6kF+cr+mQOTiT8WqU/ceVApi41uja
	 4StjAlcagA5GK3b/upEL77UJLYKxjDiuNqVzi3ECljD5ZRWfyIVY6RgA+w9hI3zsYJHyT
	 8DWjubPJqHOerbaDNNuAbx5s/k++vb2umCdyEz7LE06hVhN3XkBNNr51PJ7sBsitW504k
	 +NiNeI+4GjOfHp5gtWFaz0HpSoX+MU+stTQ1LC5XgxRHwP7j1udMMj2sTBdNlKNn0Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501847;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zPW+DGSzWSFaXDLeChGfp4djnWaHNn0jcNiucYL/d7U=;
	b=QMYYjmUiVgH1eoQofS9lolAVtid0GTXmOriFnYyFaRJS75Pph37EQL82xIqxT64LrYZs
	 lMgi9wTAkk1H5TKpsYbEO+xPl8ImFVV59GlupOizVF+LddUs8V5Kf1E2vKamEIzd9IHcv
	 kiLDIl0aQ2rnhedbg1FVmHzk9Rz+h6fRIbWWSxbOM3sePZca2ISGnY7XrKcdplRwB7GuQ
	 mLj7mNB/tyGwgRG/24bWpBJU51tizHT0v5UvPETf8rTgrT4DA6jrEh14cfUi4dkjoWuMk
	 4uXByegJDvc75OL+Hqm3QLdWN9q1B6PdtWsRxfqL17+EOk74kqPxK2WKtC0mL2fi08g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kBvtAEQS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OjZUDDVN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 953DA606A33D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:04:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 953DA606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kBvtAEQS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OjZUDDVN
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cSqj508750
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:04:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zPW+DGSzWSFaXDLeChGfp4djnWaHNn0jcNiucYL/d7U=; b=kBvtAEQSAx1BFUzF
	KSrI2CotKM8dYSm8+tDA+qTulAgn9KvxYolpxN0BMnB6N26IsMf/YvMCmMnbIPlU
	hKKpyOLHRkV0EX0A8dg7dMuO4cL0WYPTursUge3zWNvIh7i7aQ5azuoMZOEO6J6Z
	ZDtf+UXrYaZM0OWVSmznIm7NdQaJk99Qm//xnkWfcaAcjSy+X2ujV0v8I6qFAMxM
	tOHxdoF837JFUJn/6l2Zv+qZ/pniPBW4Wj54EfOhO3k4l7/a+oQtCt6FQEJbxIC3
	Gla+yreZnD+fd9HQQoQj1T5wQr4+ZXZsVFIZ7oG3+T70Mcbkrs0qG9twhU1pa4n3
	IT0ung==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn32sk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:04:05 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55dc507006bso1324361cf.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 02:04:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797501845; x=1798106645; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zPW+DGSzWSFaXDLeChGfp4djnWaHNn0jcNiucYL/d7U=;
        b=OjZUDDVNW8wXhj4cT8UqdZHjttT0aTayLeUjAAeWsIO42RndHeWJUh/vAkjqz/Bj8T
         zl3VgV9wksIwQwFz2uKCXVbuzU2g9K7b9iLMpJXrQuktd1ZpnEdP9o5vWyD2ZEDEn3Sf
         e/0Fmlvvezkm53isPAxMsKWI5e7XJGdmXBbGjKop8u0XTNhZ6PZ8EEL1Q2S04Ugdtxz2
         ymE6M63c1kbeU5AKavdL5xcRmOX+53jE0E2NhicGAQDMgBo+nCe8PuktXX5/geovwqah
         e95pGfj/pC5LnVd7NTS/gq8NhB75czdcm6HbpQW2nUkqcCQcHUO18NGD7uR1MuLK/6yq
         NsSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501845; x=1798106645;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zPW+DGSzWSFaXDLeChGfp4djnWaHNn0jcNiucYL/d7U=;
        b=v20GbINESwZFgAiZLt8cOkRMunqT1cLxvUbM88CBpAVui50sqDXvCsi29l2ezKAc97
         iZg0o1CSKFz7Gn7fzOG3ArcHlUvsH8syD0tG8K2k8rdt2mDJn05azjbMiwiJIuU/NwFn
         YXJa1z+NXzV69v2eGi7JhIagOp5cArbXySwJjmzRdVinkdwctWWdRAVbh/jNTaW7yVly
         59nlQ/PT2Z94mADRfObMoElkUVjbvUJKeqtdANFj9I1Irz+U799KQgsmOZPYp2iNxsU2
         16i/mNyKlp3qf3HcY8EIqFHvfAQxq4i0HzUyP61eAG8Ig1CwdfWyB0W4es6XORzOpeza
         BpRA==
X-Gm-Message-State: AB4q+uHrgR92x3wwCEhpAqnFztIu4U5skjdco6n69ocRZtR37b0T+LyS
	E2f4PeofFQsGLO3rJ0s35T1tKynQ4d0g34hjnqxQZ1GUaKE4//C78dGiQcgBFFp2g/k5OlMNQRz
	70hNXwLmtjutjsUgHJazCW1BoPT3imLDLiAy0Xi4WYMfizxgVtbeZ/cuBZ9b2lFbwy5y8
X-Gm-Gg: AZFdTZdUQU+2U1O4dkz271bAK1HbQLgeH/FEafSMDyTh5TgKuJ7i5pZ/7VaoFhsQ2bR
	ebwwiiAX7YU8oHcnLbZKAZlY8ekEq1SWg8y35eIFymp48WboA1cwifALY+9516dxpr23+KdXTlf
	mpl66Bu54cdGkOmIo6Krf7BNZ5tMjwg56fcoZbFlNEt0V5TTSfG1AT80pBfQoJlhhGTEZHls5mf
	YeU2cwlxUJsmVTDmsX0rSoOrafp13jWnltggVqVRGLYZtUcxI+ZVOP8IdizW4gZm2PzIL6KJxNE
	HLIL0z99LGerXZJgR/bePd8Onjg8rSnIuCC7L7X5fVsDlLt/Ag/5vhuMYvGZU810rGEknmJm4n0
	VBdAcAKOeeeLraHWUIgBufv3v0f2UAD8+58MZbJGypxWo2Q9Ga4x98AyCeQCqgkomNCBEJn7zIC
	eYueY+Cw==
X-Received: by 2002:a05:622a:738e:b0:560:48fb:6f4 with SMTP id d75a77b69052e-560508f60aamr20369521cf.3.1797501844600;
        Thu, 17 Dec 2026 02:04:04 -0800 (PST)
X-Received: by 2002:a05:622a:738e:b0:560:48fb:6f4 with SMTP id d75a77b69052e-560508f60aamr20369041cf.3.1797501844091;
        Thu, 17 Dec 2026 02:04:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c567895047bsm136038266b.51.2026.12.17.02.04.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:04:03 -0800 (PST)
Message-ID: <2473f501-b45f-4199-8afb-824f0a03647a@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:04:00 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: sc8280xp: add missing Iris IOMMU SID
To: sophon@radxa.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        David Heidelberg <david@ixit.cz>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, dragon@radxa.com
References: <20261030-sc8280xp-iris-iommu-v1-1-1e3fb8562b3d@radxa.com>
 <e1d97fe8-3af1-4429-978e-9f2ce59e87b1@oss.qualcomm.com>
 <A31EF798FBEB36C7+17454013-501a-429a-8918-1087baefd339@radxa.com>
 <8771620c-3ef4-4d8e-8c7b-cfc7681753c4@oss.qualcomm.com>
 <7DF8F9DB83C67399+e67b4453-437b-47f9-af36-6612604a54a1@radxa.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <7DF8F9DB83C67399+e67b4453-437b-47f9-af36-6612604a54a1@radxa.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: glhoQp-4k9YGGffHbaAMQtZ8PYDQ4tBw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfX98dQ/m1/5sGG
 bxiD5RNy6uoG55XoNWvrUua/f9PMAkZasQM81/NLtEbTDJJ0G4e36Sz9S7Ramw56FpwhhmjPp13
 8+kasKN8je9OgzZ5hWpLMF4hkSZTDyl3axFukgBa6VL3CHyu/iCyDxGniy19HCPj2ho8JH3WOuh
 Yl/zyYMS2CAH6stB13nabfHKon2l8tkioBt6V4LYX4M6JYEkARo5jjS6qfXIZc96D7kBddY4HYX
 NxLzayrYGfqGtVhdxpDCbOVmS+DqjVzHtSpmWeY7f6WhzTdPGFGflj64A7qGCbW2hKo/nxmmhEz
 5GCppCVI4LRxwZsaC7vxOSYWoS5Nb39h2un9xHgDYwQlQe0cYSmsxpTX3UHNhB1CpW6yq7Pqjuo
 +eI+yOsfXiijAdBl5IwafyM5ONVB+YyjYJj4RkM/x/ELY0O/kRynssG+gA1UxijhBO5UqrBvtmA
 c/VlD5TpVCwrSn5zBNg==
X-Proofpoint-GUID: glhoQp-4k9YGGffHbaAMQtZ8PYDQ4tBw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfX8KE8rtMDP1H4
 8eFUEpaNloAcLaWmkXGZNbOwjlDxAdwml81Q6BrCsRvT09DwOViZbY9SLYtbua00RZCyg+J2Tbp
 f37/JXfWBn38Co7kTgx8AVZz92UV4Oo=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b23b395 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ksxQWNrZAAAA:8 a=v_iMiq4B6vuxTWRpY4kA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
 a=l7WU34MJF0Z5EO9KEJC3:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170039

On 12/10/26 3:40 PM, Xilin Wu wrote:
> On 11/27/2026 10:21 PM, Konrad Dybcio wrote:
>> On 11/27/26 9:31 AM, Xilin Wu wrote:
>>> On 10/30/2026 8:54 PM, Konrad Dybcio wrote:
>>>> On 10/29/26 5:14 PM, Xilin Wu wrote:
>>>>> The Iris VPU on SC8280XP can issue memory transactions using stream ID
>>>>> 0x2a07. With only the 0x2a00 SID described in the IOMMU list, those
>>>>> transactions are not attached to the Iris IOMMU domain and can trigger a
>>>>> non-secure SMMU global fault during video decode.
>>>>>
>>>>> This was observed while decoding H.264, where the faulting address fell
>>>>> inside a DPB buffer mapped for the Iris device.
>>>>>
>>>>> Add the missing 0x2a07 stream ID so both Iris access paths are mapped by
>>>>> the SMMU.
>>>>>
>>>>> Note that the issue was observed using Gen2 HFI firmware.
>>>>>
>>>>> Signed-off-by: Xilin Wu <sophon@radxa.com>
>>>>> ---
>>>>
>>>> Any chance you're running into this?
>>>>
>>>> https://lore.kernel.org/linux-arm-msm/20260926-vpu_iommu_iova_handling-v5-0-0322ca5dc10c@oss.qualcomm.com/
>>>>
>>>> Konrad
>>>
>>> Sorry for the late reply. But I don't think so. That series is about context faults on the non-pixel stream when an IOVA lands below 0x25800000. What I see is an unidentified stream fault for SID 0x2a07, at an IOVA well above that boundary. This is from the TZ log, captured with a minidump:
>>>
>>>    SMMU:>> 0x15000000 NonSec Global Fault: NSGFSR=0x80000002, NSGFAR0=0xcfc03000, NSGFSYNR0=0x2, NSGFSYNR1=0x2a072a07, NSCR0=0x280406
>>>    Fatal Error type: TZBSP_ERR_FATAL_SMMU_FAULT
>>>
>>> 0x2a07 is the VPU's non-secure pixel stream, the counterpart of 0x1947 on SM8550. The Gen1 firmware sends all non-secure traffic through 0x2a00, but the Gen2 firmware puts pixel traffic on 0x2a07. No SMR covers that stream today, so TZ resets the SoC.
>>
>> 0x2a00 is the video non-protected stream
>> 0x2a07 is the video non-protected pixel stream
>>
>> I believe the subnodes patch will solve your issue too (and also
>> guard against the iova limitations)
>>
> 
> You are right. I tried it on top of v7: with 0x2a00 in a non-pixel subnode (with the iommu-ranges restriction) and 0x2a07 in a pixel subnode, the Gen2 firmware decodes fine on Dragon Q8B and the SoC no longer resets.
> 
> One question before I send it: SC8280XP still has the "qcom,sm8250-venus" fallback, and Venus binds it when Iris is not enabled. Venus does not handle the subnodes, so it would lose its IOMMU. Is it OK to convert SC8280XP now (and drop the flat-list v2), or should it wait until it is moved off Venus, as the v7 cover letter suggests for VPU2x?

I think we should do something like

0016f9cbcf87 ("media: venus: skip QCM2290 if Iris driver is enabled")

And given Dmitry's semi-recent advancements in gen1 firmware feature
parity, I think we may just drop venus support for newer-than-sdm845
in a cycle or two.

Perhaps someone with enough tokens would be interested to move that
needle even further back one day (+David?)

Konrad
