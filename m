Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489479;
	b=UjyP70OdykGwH0XPhA9TB7HY6EIgF5MFDDlGbFv1SddE0LObyqTNwS32PE21FY+3EUoY
	 ZedTf/XPMjYkjfn2h+yiXI78520bO1jTNLF4wIKvXhrrMz8nCedu4ZFtrTpAcj+CW6NFv
	 Sfv2riOr/YO+4JYzMFFdXGr35fYo3v9Www4agTc+gBnnKsTXKRmgy92xa7eNX4qkif8nz
	 MWAyk/OuZUSz3pYFR8Rfy6WX6j7wOSfsvuMAghV+4bw8TRQS5PG2JrTIst7EHjMtX52Fr
	 9M7PcfSdrvfuDPILt78aJdhQPR21dVz5b8SANSN1itjai21m9nFpDHQUi6ArqLSeYPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489479;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=upvmvP+asZebzKz3ErxYRx/Ir/dJjNWxpJivBgWUISw=;
	b=Z9IHlrlWK6x7zPvAhIGEec+WXxzdf+I+jwqnD8PhLdm5QENhBGyBFedmSMF38vpzmQOg
	 2PvTCXsUncJB0BRAqj8/Av6hBBIjWYrNxEWzjPbAMGZsP17RL0ZCvh6hqRHPaWxONRT0Y
	 fnYZKj62oWIg3xGXVKJOGBiYxFh2BkUeywHuoZA8gueJ1wzmo7K2lMccyhQ+iI2uZV/dv
	 zIqliMchs5VsoD+DPiyKoBS01BScPuZ9yFL2Wlj2tCIzKGOJhHXDvMvLIw1MzWU1PFL7Q
	 fVLuG+vn688kRIr+YtUmSIuy/HTHunke+w4yzQKULiW6d804/MLS+CkHj5HhrOtfm0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hg4GND2M;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NNOYvKVM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0483606A324
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:37:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0483606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hg4GND2M;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NNOYvKVM
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bObq1452083
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:37:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	upvmvP+asZebzKz3ErxYRx/Ir/dJjNWxpJivBgWUISw=; b=hg4GND2M4QkoLU7E
	wLr7rMfB9qsl/4yL6WPlteVi1Vpmoab0s3TeXnsqt5URr9W3HS62IL8b4XpwYMDA
	4pU+dLtgLZjNIBh2HiLyr9rip9J8UwsFe5/BJ9ZI58aqbWTEXNG9YIz3hDp3YWMF
	9UExiaq34CYXyETZG1m/IrenXR6yl/CVII1r+oannGFATkkcSfqUDa6ZnMd74Cef
	ZnmzjYJXa8xHsQ1jTU7xxydGl6TVSjBd4lZfEVSYT3/QMPLkImoZHX6l8/oggEWN
	iq92wrIsjj+EJULN2o6BDI3M79IPCxP9WzdZz68WfEcq41Xgv3rM+1keQmYcxnfX
	7gNC3A==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxrbjwad-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:37:57 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b505a2bb1cso396639a91.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 22:37:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797489477; x=1798094277; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=upvmvP+asZebzKz3ErxYRx/Ir/dJjNWxpJivBgWUISw=;
        b=NNOYvKVM0fYJF7fGl9PU3xR5U3sCjPXs/g7dziD/N+MJry2hAPZW8dNpp182Ga6VbH
         nJPWsgvuSrgn2N6f5V1XeQDfiF/1H90Oy6DZjmzi4v+m+Buf5K7t9J0cOfmr9I7NF/g3
         ZebPQ+Af/HF9IJTr38Lgein25PhNDPEHeL/m6fo1m2zWQYHvFp6W9K/D9X7fDl8MSX6y
         soI9xJwls/8tEdlP90G021PCYxtJ4HbMwRY8kHXPOGbmceyQRxQ3Nga8GCeu3/65YHXN
         ViFxoaBPjK5W22jtwb/9dUgd5oYPKP+xCK9MgRSzaWR58B58UK+wfZz2KzeZAwKNsq7h
         lKKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489477; x=1798094277;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=upvmvP+asZebzKz3ErxYRx/Ir/dJjNWxpJivBgWUISw=;
        b=xJ1oJLbvOupFXu8bkdV21igThQREJumjlJqXHHwFAlo4TqJ3wNZ9/nopwzybzHAmri
         Dl8mR2GtmQb6ay3tyFa4K9hLD/edrHLb3hzBc5HZm8wnz9mnlWQYfcqGCAF6eHIlKLdZ
         Sllx5yKSodNQHmaDVFf/AH0wOEh3p8lhJnDoCRAMrEHQ7LO3GE9eVutY1iN3UIE4iOFM
         o9tR5wwWBvkW9zyaaD9r3fzX66kTBVBi/zivv0tF6cgHeR7DpoO8VUzgHtIo6DwPbCFR
         awQas85amyWkdQo7NKDJAOm1kxQnJDB91967r+oEtrOhgLptmxqYVR6N1C192y6nMAJv
         hq0A==
X-Gm-Message-State: AB4q+uFJNkF3ZpboOMzWl2ElcKOpT94mxnvIMelWFNp26lTG1fZJcY9v
	7wCYEajNGskLg1FYMzeJTj+9X7mgiYaXumyIx8YTLkOqvV/MVWHpa2QLfSU2nS+2D7iebwLmCLD
	/5xS3brwQWmk3sDovetUDgKUoMpS3fWH1Tzup1QvfE74J2Ssv/JgulHBqmlgvlWTJ/33p
X-Gm-Gg: AZFdTZe+pt4eCRiHGit4CO4EwfDlaD/qbVKNKykSYTOF6EPD663iiYC7fB41687HVgP
	/AhUbGm1h4e7QBC1ex21TIzw8aUvzYLE/8VATrYJzaCb1G320Mn8mtT5/o/IcT5b2zZg31eiZNV
	FpZlulOJa0gD5pgT5lnepzhfa+CsB+TybTHOTPvOuBNljH3ffRsh8ak4KE47MGnb3++WV7dLsHo
	O7tHLqgj94pZi2fiGmXm0EDGu3t05GaITy8Rgx2bJ3aZws5XqAiwmM4iTt11gkFzUJtSAlJs28P
	Ju+DpYjo16k12/7AsC37I3zKYW32M3sKjhfsZbtyfzbF30EZGV72S1xsvn64ihh4TxWW12ZwtcE
	gKAzdQSnlj9rmsz5bDdStQyvCnUK1X0giWhmGGc0kO9cPt1U++TYCLJW/7iXwLfOXfIOqqiji4y
	8B7jd0wuQXek48auL1Du11VOv1KQoM1QiTKlmZD76vsnp7U26pu+3jIA==
X-Received: by 2002:a17:90b:530b:b0:3b3:fe22:2739 with SMTP id 98e67ed59e1d1-3b9702ecdb3mr625315a91.54.1797489476616;
        Wed, 16 Dec 2026 22:37:56 -0800 (PST)
X-Received: by 2002:a17:90b:530b:b0:3b3:fe22:2739 with SMTP id 98e67ed59e1d1-3b9702ecdb3mr625299a91.54.1797489476138;
        Wed, 16 Dec 2026 22:37:56 -0800 (PST)
Received: from ?IPV6:2405:9800:b661:3f9:b526:2b7c:876d:edc6? ([2405:9800:b661:3f9:b526:2b7c:876d:edc6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93531d3d9sm13901316a91.17.2026.12.16.22.37.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 22:37:55 -0800 (PST)
Message-ID: <e671314c-10f3-4f91-8cb2-63e509f9addb@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 07:37:49 +0100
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
To: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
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
Content-Language: en-US
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
In-Reply-To: <4a844159-3d2e-49be-a834-af210e955d7b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: mSzlfqrLbP1-X3qazp8gFSBqKQyvnmo0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfXz/pXn1fitEFC
 L+REXmCmo7pcifueNlyRet2sTSqydJ2gEbO23Z5AfiL6aLaWQnnY4X38Ns6ENW2wjX77665ckDa
 sR4qyFmpQUiox1xQmBjMUsZZ6TfQzUg=
X-Authority-Analysis: v=2.4 cv=BLgmP1QG c=1 sm=1 tr=0 ts=6b238345 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=XtZBYczjblesILEFfuEA:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: mSzlfqrLbP1-X3qazp8gFSBqKQyvnmo0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfXz+vZVue3tu70
 a1SjZ0IFKCEUT5HwT7xyKmYafdMjIfIlhZxpI/5WORHeyBagEP4VB12/o3hM+CdoScQCysB1pty
 JOLKndCRsciyLJa7pVy/Lu1CmWlEF5+q1bjymza9oLI+YXRXjF1/dZI9YRD+fdd9uaY+aIsUEt3
 nWaKrfItgvt8jEWfCYe/cQVVyFVTYNEnLCGRK3aZXR8/PDmXRKmYAx5YeU+XaVfpxYIcgfiP+S7
 HZxVntv5KnbEZDsdtNq/Vpq4EFTFcd8+WFn0p6apAS+YQbLXRmc2IV4SEpKg2YGzDFMwFu3iN83
 Rks1bf46GTSP1XjRQAnsToo9pXgmGmMz91RHOlKNibj/PNpzotddRdV16x/MhCJ0cZGzHP6Xa46
 zPCEVPtwZBuCMoC1tYlXgOGvlFO6mu5FJZBaRf0FQC5L9y90TIMG1vKkWzNOmP3RbnDpwDLxQAA
 XPsmnakwlsss6J0+adw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170026

On 16/12/2026 13:32, Daniel Lezcano wrote:
> 
> Hi Krzysztof,
> 
> On 12/16/26 08:43, Krzysztof Kozlowski wrote:
>> On 15/12/2026 16:13, Manaf Meethalavalappu Pallikunhi wrote:
>>> The Qualcomm SPEL (SoC Power and Electrical Limits) is a hardware block
>>> that provides power monitoring and limiting capabilities for various
>>> power domains in Qualcomm SoCs.
>>>
>>> SPEL enforces power consumption limits to prevent thermal overload,
>>> maintain system stability, and comply with platform power budgets.
>>> It provides:
>>> - Hardware-enforced power capping with configurable power limits
>>> - Time window controls for power averaging
>>> - Energy counter monitoring for each power domain
>>> - Automatic throttling when power limits are exceeded
>>>
>>> The hardware supports multiple power domains including system (SYS), SoC,
>>> CPU clusters, GPU, memory, and peripheral subsystems, each with independent
>>> energy monitoring. Configurable power limits are currently supported on the
>>> SYS and SoC domains.
>>>
>>> Add a DeviceTree binding to describe the SPEL block on Qualcomm's SoC.
>>>
>>> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
>>> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
>>> Tested-by: Abel Vesa <abel.vesa@oss.qualcomm.com> # ThinkPad T14s Gen 7
>>> Tested-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com> # Asus ZenBook A16
>>
>> Drop both.
>>
>> Please drop the tag, this did not happen.
> 
> make ARCH=arm64 -s -j 32 dtbs_check 
> DT_SCHEMA_FILES=Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml
> 
> make dt_binding_check 
> DT_SCHEMA_FILES=Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml
> 
> They are not applicable for the Tested-by ?

That's a build command, just like running 'make CC=llvm W=1
allyesconfig'. We do not add tested-by for compiler stuff, which is the
same here. We credit tested by for people who actually test on hardware.

Best regards,
Krzysztof
