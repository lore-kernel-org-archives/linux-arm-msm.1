Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421689;
	b=GRvQrHdiMjD0F3vwStjWXJeBGDTyBQ/9pEtV6GZZB8vBQ5BpdgaKy9K2QnWFrCR71Esu
	 uH4Y5y59X498X3tCZVE87TA6/6Jah4lqb23cjB9gaM8kXez3iMNRfGvLDqMZmXiZDet1W
	 +8ETUnkut9lswTy4GaXpGommuUn2pJa7pT2+eahzBHwBktEg9lQMgOxVAIFPUPS1mI1JX
	 mGeACSBCfzj0QA/MEDUaebTugjrQQBCf7ctlSmnyiU2GTC3F0VCvL5u8YHzDco7QlG9Uw
	 5rpja8cqXf6sxO8YXieXmLH7GD8yPGFuM7J9RvD+cB81FjcwD4ErDcb+ZGgXjjUsYfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421689;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=p2MRL81xe1fchMnvU8LJFEYakLCaYe8L6d19VdtTE2I=;
	b=3iUPJCTic00w15OKriUiwYQc7uuHoL5f2mcnEfIyeV+c0mrEGPyI3OQcP22mLew+NxSJ
	 5VL4JvQWSTmq0dqV8j8znj63830OIqTxz0/yxQ1f3Xnn+I7XcmBazJo/P4IrOJKKljWWM
	 905c6P6dwfvCgciD5cOBkXqWHvNHqZtxVhUlsOc+osy9ghhY6FiXIUqwQfw+Rm7I6gOZR
	 6vIKypkyybRY3QO5Tin2PTp82doXkPqelqy9b6To9J9OH5hHNcvEb1hBVtvO0wnBOSXqn
	 2XlA6whLJAjDc1ZqO3OzOz5jLokzBALmiVURYgeE0LDtDIQY5F/MWtWhsBOG71Q4Sig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZZclCSZn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iYtZnVj8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABE00606A322
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:48:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABE00606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZZclCSZn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iYtZnVj8
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbEUa3506337
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:48:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	p2MRL81xe1fchMnvU8LJFEYakLCaYe8L6d19VdtTE2I=; b=ZZclCSZnN7fa98Pf
	ZjhqVJv5v9oUM6W4PTB6UNjQAUCAvg9iaRzqhSlzlMowfuN4M38RePuMyo0CVQ+Y
	+4TmTwPIiHj7qxfGuRJMkVCRUFbwCT9npf+oCvvqb3RJilb6HY1YeBwuPMtxDye0
	aa0Y/e+dJ9zS0B3WgMeTeMw1YKnsMdOoE0Tcn76Nq3iAfBDzbwbD1G4iYeU66DuL
	vK7e1nTDBIGMLfRX7Z+BnaBpf5BfXkO4ssWKAXKNTL4zlDm2+foJdx6qtThuMXIO
	WEpzGNfE15JYQ5JWhTi5e0nej8ctoja/5qkQyp1hCXG62tu/0MEKYxptFRjay7XN
	kd+M1g==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7ts64-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:48:07 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55ece5baa1eso2605721cf.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 03:48:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797421687; x=1798026487; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p2MRL81xe1fchMnvU8LJFEYakLCaYe8L6d19VdtTE2I=;
        b=iYtZnVj8003mykADjWg3xxsf3oqTnC2f1lHRnXMTbSkuFqCO/hJbit0MdILhZqXxQZ
         AZPvN42NL2NHgb3hFIpFt3uX9db3cQFORZRxIGgl5aif4sizSViBVbE7gokDv4fOt+FC
         ltrQjZJYac5qlLizaLwU+t5zr3KRu+3miEKH4CqbfLNTwoE+CKl5eqPQgQpXBYZ5SLsP
         OfNZ+8XC2zLVclYF/00gnTRIH+WuEbDqulN3ku5wu4O/88BGQSo75i6pW7CZG/RrmXWv
         m1Pfxt0Krm8NkcY7YzkXqgB6W+8YzfyXEaLmUe3n0r4QCj0Xv5kf1/jsKL7THKeF7smq
         I7qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421687; x=1798026487;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p2MRL81xe1fchMnvU8LJFEYakLCaYe8L6d19VdtTE2I=;
        b=QndSF+/yGQjAMGVgWJzjlB0VogrWpEE69WIlGDV8cr0ib3IBbX2WeNQQlnzk4897dH
         j3EWBkZD7DIapCc+KNpmE2LyApYHwAGZLrb85gZ3JoDTxKf9N9K4m8kTna/XB5jjkejd
         slFnpbwu8EtmzR7cTe+coXVt9dQzX/OMnH7JATpkCXyBlaTTGzZzehYX7q31kEykPA/S
         nw4/+bloJoD5ElrMwEfEsYbNpxjqgLkLMg2kNHQ3qHHizMwuXUlV+yetR+An4ovJGa7i
         gAIhBT4NE4Gr0VZezBlS5Fzv8KdxoLGCtIKWqcnQX9GnVOEFHck8Pd05dxX5XMCijLAz
         8dUA==
X-Forwarded-Encrypted: i=1; AL+hErEgLcfHh5EL0Tnh7wvFVQBhKAG+5kx622ZcGh8reGFdMLlcSYI1++BtO03eIgJoEwt8IowhYMfjKx2Ytu6Y@vger.kernel.org
X-Gm-Message-State: AB4q+uGVA+bob9ZOZWVnbEf0UMr4+sJ47cZW5ajDfZdr1hPb1UHYdCVK
	caKuP3ETX6wEDu8yodyG3QdeKHNKtw+jV1LTYevJcPulQYLnzm6jCP5yJjsiEImnZuTECsURtNP
	C1K/MJfUXZ0gGRuPxbmVid4sdPloA7HZFfyW8nrBMGPv7yxjwPjGOURjEf42WuqYWmPUy9BLO/4
	af
X-Gm-Gg: AZFdTZeG9No30q4Z0UlE6l9ZAg4n3d7RoLw02evYbsWIk7Pk6aYMpRM58lN41fBzQfk
	v/RFr116Kv5jSd4lppK9fq5BtyPsjFlZ1SW+bL9w7/1xQSyE9sX8sARcXmJejWpExSNJW/Q9YNm
	5NO4AU8n4kP/tdO5lNdIkEtp4if3wD6dRDvnHryMgMs2h+ia2OwuxSPi5SyQjr3l0YtvAfh99J2
	gvOFk49s7MH0xU8TVIQFJkI+MGQy69QNtrKrU/JrAt0mvjPLx05YaXSFYvN91wjVjH8syLrHAAq
	jpCRf08JtmhADuW/li4Od2KD/hPmm2KvglSbRmNhbe4I26GgsiEgc1SAKC2i02ScXjLU+qPmGd9
	FTaxWZbpMhSi3uVuSbYjwwZ1+zsVlKhD6tOw2fSj5eOjQV9mvMIVwvcLK3b6FmeAs6x9fNyupWy
	AEdFDkwQ==
X-Received: by 2002:a05:622a:8c6:b0:55c:2657:9cb8 with SMTP id d75a77b69052e-5603de02fa0mr55039741cf.5.1797421686882;
        Wed, 16 Dec 2026 03:48:06 -0800 (PST)
X-Received: by 2002:a05:622a:8c6:b0:55c:2657:9cb8 with SMTP id d75a77b69052e-5603de02fa0mr55039341cf.5.1797421686346;
        Wed, 16 Dec 2026 03:48:06 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae31csm73179466b.12.2026.12.16.03.48.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:48:05 -0800 (PST)
Message-ID: <66b06433-3463-4630-af91-db5ec9cc4bd4@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:48:03 +0100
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
Subject: Re: [PATCH v2 07/10] media: qcom: cam-icc: add the SA8775P data
To: Atanas Filipov <atanas.filipov@oss.qualcomm.com>, djakov@kernel.org,
        bod@kernel.org, linux-pm@vger.kernel.org, linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
 <20261204075339.4077387-8-atanas.filipov@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261204075339.4077387-8-atanas.filipov@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NiBTYWx0ZWRfX5x7QIow6lcMB
 4DR/CV4oz8B1mfHNfisf18gdzVN3jOE/YeI9vyvNwjZ1v1vd47bC0B775jBWwFbawAMXK2oLrUS
 BS8f/2jJCXAnC24RJdNseonV2I1LkfdRJdbTC+cMS/DUDIG/xE2hdWfIVCJaCxAXyGw2RZiYdfZ
 YQdYuG6VELquD1wAAd4sQBiq0q99nOrDti9i/wYGGDgOEQKz13RZGWocyCJv4jRPooSN6lI96qb
 HhCpTRDrCKPXl1egiM71TpH1nC6YHhvNDZaFz1VASEkOsdMbbghWaowDtOFCTkJpO7qyibBhBc9
 AgfZYSJJOwB+1oKBGXVOEctvN7JRaSQRuhqw4lS6ojp1F4wxldGs4LD/Q79E8G3ZDbLmUdGLqhv
 2N8+picq3eKRSr2Pslpa83l6wZMzvn1lABpbKxA7CRdK4TjeUSl83jxe9HWZn29eIrbf9G/phWn
 nUIdSuvBiPfHskl1z0w==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b227a77 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=QK44UmQ26xBUvoXE8iQA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NiBTYWx0ZWRfXzFeDOalvsU5p
 g5GXDBNYQNbv+d3e4fRl4NL07JYQowAL0nXjGJ8GKDYyoSGcQ61ynjdvTTVOIKGU3mw6l0iBx7y
 1l4SAFC6Gi8//958Vf+QmYbXH2dAmck=
X-Proofpoint-ORIG-GUID: ngNSlsaY5gF6ysmwEdvL5ldnbdBWGC8v
X-Proofpoint-GUID: ngNSlsaY5gF6ysmwEdvL5ldnbdBWGC8v
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160046

On 12/4/26 8:53 AM, Atanas Filipov wrote:
> Add the SA8775P camera NoC nodes, MMCX and MXC rails, static QoS
> settings and error interrupt sources. The port list, the rail levels
> and the QoS values are taken from the downstream camera driver of this
> SoC.

[...]


> +#define SA8775P_RT0		0x6200
> +#define SA8775P_RT1		0x6400
> +#define SA8775P_RT2		0x6600
> +#define SA8775P_NRT0		0x5c00
> +#define SA8775P_NRT1		0x5e00
> +#define SA8775P_NRT2		0x6000

I think it makes more sense to keep them sorted by address

Let's also match the names - 0x5e00 is NRT_1_NIU_SWID etc.

Konrad
