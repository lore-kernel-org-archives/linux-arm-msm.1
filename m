Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508936;
	b=h6CK88W+RosGAQa1e+2sI6TcX05w59/rzSkAEG0wa+jFAiuKAs00rdw8bdSlVngff+tH
	 qP6jhVtAKbK84bm2yKngGeAbxlB6Tdm2bxFx0oetw/eILiz7DgK48yacQZmoJ/YWXhQGu
	 R+8uSOaVo2D/EPYhkVJD2Eqr1IMxE7kb8TDjDB4GZQlhacSKudcSXU4Ns/ielaApy/UHl
	 yl1o0y2cAIDH1Dkm0AsLsNXcMBbpHBkutAXm1+1tEbaODVMEfpVbNpAsOJAOU8WFpE2zv
	 mbJCevTTYJU//YLIcDiDwy7lr0E0wcJxNxXJxGXiEZU5HLHLUixhLoi53EJRR0fDJ7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508936;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/IFiBFiTaPBel+2NMttJfqeZpZ4fWWk13vcbpP5KtIM=;
	b=HIOPCJFMIlK0LZI+UPAW/XUzqyR5hrTRgj08G3z8ur2wxgoFOTYwdgk09QvOz7SbCdgj
	 bC7vfI5WeCC/nvoPaQn0yaiTuDTXsliW/+Qov/KUTkFmLWDK2H1qi9gM+M04vW83733I8
	 ny8M+TGKdg7Br+kmjo9lDtK7rrasRUzhkwvBB6xQHtfFVFkRwZ2GQjctG0kGKqir2pqTO
	 ZwPJKLKVo4xn9fNhQOC18WYhVZ8633oAH8Nzt9+KHriaAFQPyWxSS0onFrUYH01hy4ci2
	 XVzIOjsJOsHxIaIA3fMLBi4NLyA8zXUpBR8Nd54ZUPddRlwcvvtzIZElcLA19vTO/Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TMcM5Aov;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jo1fScHX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 344EF606A32E
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 12:02:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 344EF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TMcM5Aov;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jo1fScHX
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQaC64090554
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 12:02:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/IFiBFiTaPBel+2NMttJfqeZpZ4fWWk13vcbpP5KtIM=; b=TMcM5AoveiOpCI1c
	UJI+WJadFvTqWjn2/l+0H3R672s1Nn3FIdwzez0V8RL+Y7pEwdm9lN2iClwzQ6jW
	J6Yesk/o+kYMqdNHmEH+8YpIamBPbGC8l7TsxnlaePCTqFXNh2iIFX4jT2S9bNCx
	m4rrWEsm/qH4GXPaGx2T1Yc/LxPk8vIBMe03bJQqN/cSYIg0Yz2W7+m4Y1N60ZsG
	BI05c0VvtoNOU2dum2VjbEmcQ54PTRaZKWmAXSkXq7/qp87Z+SGnr5l128kms6Sn
	mWsEQtTpXtpFaP69XpMaiQ47/HVPUwj9LUEbT/UX5Jt6z2awbox4taTCnxfqMDwF
	2v4b1w==
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce8gme-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 12:02:14 +0000 (GMT)
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-57c59d5865eso138342b6e.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 04:02:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797508934; x=1798113734; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/IFiBFiTaPBel+2NMttJfqeZpZ4fWWk13vcbpP5KtIM=;
        b=jo1fScHXzkPc28kxAAfho5wtbCh0gGcsXbn+6ftg/xSHr3miQCIHwLtzNFfy/nH9Bq
         9Zx5gEOiodEDRl2nHdE4dCpjUZgtXpw/C8YDCJfx1D7SOkq13tb34PcgPIMKSMU0L2pj
         jgPCDg7NlwGK8EvxLFTpfz2eIFLYf38Ju3R5VT8o2+ci1nnn2GfqVpb1oJCiOwqxG1uD
         xJkGZRQ7ZHNMlSMgo78qFvKo/BRZ9qzBWiWl124hYhxv4rlMQVtXXgcTL/DQplc8W5Gj
         25PLab0EtQsoTynio7xWN3djH1Xewd9nKcKFUH6KWUaBSMVAJsA5nvzIxk5h+T28RF2L
         k3Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797508934; x=1798113734;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/IFiBFiTaPBel+2NMttJfqeZpZ4fWWk13vcbpP5KtIM=;
        b=kEnpP/6DmMR3uyEjJYpBdOTyAhmD4E1IoUs/XyLdYzpccZ2X5zEs3jaAu38B5T2kAF
         ccEVSO7mm+dEWiQ8R2Z8NnG5ZHFoIfQ6IWr/pD5VdBeRv9iCnJa4x5pD495Ivnjpevss
         zl6ufvNX+QoJ40+YmTZfDXBWxY02pq3D/WrolRdxUd5slbZNgDaTJ5NSumYZ7kOHYUTm
         mtr/rn3MjRqAk31a6KO6V62cq28GlCAuAWhLYKILa6R3ePBlf+nbh+QsdBzaiqs6QDl3
         QKjJWW7YCm7+wZXz5VHUtQ74ZEZfSgDr1Qsoi5orOshHeucuQ1ex8ekWRC82gd0Gxcm7
         9gKw==
X-Forwarded-Encrypted: i=1; AL+hErGiUlQb+f8F90zkjGP/ub4bqbwnG77g/ou6Wg/FHCFUPaL6L+YtHvTNfh2ivlIC5biSiJEL5p7vE2Zf80ng@vger.kernel.org
X-Gm-Message-State: AB4q+uEe4DBSJnZwy439IRVl+hEEbFhAJs/ofB72Xod2E+yt5uMBlvsS
	4T6XY4i0rbMPEIdfK9kHsnXm9S6gupob3l5mOGr7+9cXZy4fx45Atrm0A9YhiVQhd3uwX4yO9rk
	V+m2EfoSSQy7VjcnoCzqRYcg1JYad3PN46PGKQ/UBaLzLDoZPZ0kfjbT+pgdoAmNTlN3z1LMZMX
	vk
X-Gm-Gg: AZFdTZdslbb7PxPG7OHSrI6QN9mp6SKKnUv6HMET9M2yVEnOn7aDop0Dmv3MrricVBE
	vf0rUyd3nHBShoF0jQF72EYhR6amv1a+IuRR2qCDDOY++agnDQ041HOCaIDqlJOm3pYMKU5HspB
	k4arU1mD09QH3fusmZuXmPizYBngO/xnIeMyzWbHNsIZdBVE1gKR54VwEUcEUoaF0gJmFJP/UOO
	NZHYalGlGqb5Ex2f2XQA9NPyry6vN0AFd/XTqf/TTHJgFWg+lyW4L59o4GU1O0F4Uyg95vFj7z3
	C9rkNNJB3P8Q4ZG9x3cUJWeCtsm+weq/9OxsRLTMRvvf6ZzZUnazdRxmf5BPmGSvcA4h1Z4gvWx
	q9uTiF//eaIvZshN841QIf4BKLsiNIzfdN7wzSFZ/i/Pc4GYI0rGV9qkU+A5qH3XeRJFMoQEfyJ
	fd0CfQdA==
X-Received: by 2002:a05:6808:88c8:b0:53a:5069:cdef with SMTP id 5614622812f47-58272c9c7cfmr1101272b6e.4.1797508934118;
        Thu, 17 Dec 2026 04:02:14 -0800 (PST)
X-Received: by 2002:a05:6808:88c8:b0:53a:5069:cdef with SMTP id 5614622812f47-58272c9c7cfmr1101207b6e.4.1797508933573;
        Thu, 17 Dec 2026 04:02:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c567078191fsm170053966b.0.2026.12.17.04.02.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 04:02:12 -0800 (PST)
Message-ID: <bfb4e80a-284a-4c47-a2ec-b127744e6c4f@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:02:09 +0100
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
Subject: Re: [PATCH v4 02/12] hwmon: Add Qualcomm PMIC BCL driver
To: Guenter Roeck <linux@roeck-us.net>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-hwmon@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
References: <20261005-qcom-bcl-hwmon-v4-0-50b9a8c730b7@oss.qualcomm.com>
 <20261005-qcom-bcl-hwmon-v4-2-50b9a8c730b7@oss.qualcomm.com>
 <b7bc5c82-6812-4df6-9820-122a4c957036@oss.qualcomm.com>
 <f51b9be2-acbe-4d4f-9f81-bf5b289eab0c@oss.qualcomm.com>
 <5397149c-5ce0-4519-975f-fadd8d94e2df@oss.qualcomm.com>
 <f63d6b11-3286-4c5f-80f3-7c756da83a76@roeck-us.net>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <f63d6b11-3286-4c5f-80f3-7c756da83a76@roeck-us.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b23cf46 cx=c_pps
 a=yymyAM/LQ7lj/HqAiIiKTw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=DBlh3qYbkfOjP6_FUZ4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=efpaJB4zofY2dbm2aIRb:22
X-Proofpoint-ORIG-GUID: V62vrKLw1OyX08zY7oRUOSkwC28v2kRn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NyBTYWx0ZWRfX/ISldPv3JU+I
 S2o5yMuqVQ5BFPIkJcXtvKx+ttcvdsT9TRgai6AZFio3/qtAkLWyp+2j4xDeWKIC5tXP40cToMd
 oyLCcQC/g4Cq0EytJbybLo8K4mkXmVI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NyBTYWx0ZWRfX9GlHarqLAeNi
 7iP/EQs2wGBd6H6HTIaJvjkLynUCfeYMHiAwt47Lq3xJD8yvjDHIydW6vbzWrIdlK90KwKjij/R
 Sdvw4/di/XTzlbT7KQc47Y+nWiU1FQ7McOOE1lwBVArnEYo1g8HZUpSy9c373wO5ohwesmEg6QR
 BeGQ2qMlzFoHiScL4lOfGIYy/aNwx0yoGI6w8//pJd9bKkZ4dJo41GsBzVDP5TXg3M9qg8Jo6Yk
 OfsiE/jCUbe/JEkCQ1q9g97GA0W6J9RnlvM5TmB8pm96YGnyFR7mh2T31rPfkTLjhmhdzLkeQbx
 5uAwwcOHJ7iANfP9WxqEE4HPGQ21EJwXvTQfuyHDkifNjsYHasHSQx9ce4Qw5pob+0MsKMKUzxK
 hvX1l1Wopv4NCPezVYq70/wmyTPURCqhNfquBs33hHjnlUny0gDtpkmF2FNhvxR8BOIy0OEAP8i
 2//Ia9nF44Xh0KwcWFw==
X-Proofpoint-GUID: V62vrKLw1OyX08zY7oRUOSkwC28v2kRn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170047

On 12/17/26 12:42 PM, Guenter Roeck wrote:
> On 12/17/26 03:02, Konrad Dybcio wrote:
>> On 11/4/26 1:26 PM, Manaf Meethalavalappu Pallikunhi wrote:
>>> Hi Konrad,
>>>
>>>
>>> On 10/12/2026 4:59 PM, Konrad Dybcio wrote:
>>>> On 10/5/26 2:24 PM, Manaf Meethalavalappu Pallikunhi wrote:
>>>>> Add driver for Qualcomm SPMI PMIC Battery Current Limiting (BCL)
>>>>> hardware monitor. The driver exposes battery voltage and current
>>>>> monitoring through hwmon interface.
>>
>> [...]
>>
>>>>> +static int bcl_hwmon_write(struct device *dev, enum hwmon_sensor_types type,
>>>>> +               u32 attr, int channel, long val)
>>>>
>>>> Do we expect userland to program these, or are the default limits
>>>> sensible?
>>>
>>> There are some usecases where userspace needs to modify these settings
>>> like in different ambient condition.
>>
>> Can you elaborate more? You're adding an interface to let one
>> completely reshuffle these settings, so it'd make sense to give
>> some background
>>
> Opposite question: Unless I am missing something, those are standard
> hardware monitoring attributes, which are traditionally writeable if
> supported by the chip. Why would this chip be different ?
> 
> In other words, this is not an "added interface", this is expected
> functionality for a hardware monitoring driver. If writing the attributes
> is supported by the chip, it is expected to be implemented and does not
> require explanation. _Not_ implementing those attributes as writeable
> attributes would require explanation.

Right, my point here is questioning the in-driver presets to make
sure that this hardware is reasonably configured OOTB without a
need to defer that to some bespoke userspace daemon.

Konrad
