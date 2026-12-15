Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346900;
	b=t+SoDzB0vnd2F1Zr4332AnoNvu08CqKRLdXNARmNmd2Rv3pCs3Spj8fz5mPE39Jf+bM4
	 2l3CkTQaHUPy9dO4D91e7LT3QglEVyyj6akYBop95VEU4ulOjoScdnluqBSDAe9y5gEN8
	 eKzndDnKW2GI2GHP4UB/sa7OLrmI3mEzq3rOxkewn6qKtB+rley9P6YN6WtI2hQKR/y9j
	 Yg3yosQxa7uVnhHZPNAFFgoLC74k6liTxKfAF92DMZFe6M564gwV/zmFBSt0P9fxb3tUJ
	 7ZLA633I5Yk2YzIzykjKiOnSqpf+/utJD3P/zd8ertjvMemOPtW2BipzHcuBcfFCkOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346900;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UQW8eIPG0IqD9WfC8hyy+cFNxKFIHDQK1PIUsYUUVTU=;
	b=KNTd+QgpQw5VxrzdYToO+BrZBaG+mSQKDhfitF+IVKrozD8a3OY64AEfI4d/53S89LUj
	 y2BysNB1xTqM8W1yhRZsija5gBryMoy2az/LoOOSz8pAlj9QMuDJ0Uu/50j6oqi+9SLmy
	 7d/Fv2++8VSFuYrKAfG3I00py39dVTbd2O3/aCrKt+7j7iyPHJj2q0P14GxoHt4kGJJcR
	 wCOsaYx5/L2OvOOs8tDZeJl1tDcm2ifSGu9+n+lSejmINoIa8h7TYdoZus3Rhe/1Xr4O6
	 oQgrTIfqzgnGB1ugoxMLxy2aCcjosYtlOJ1foz2hohTC+0oU1dX/i18O2dMH8+j2Z9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mQfM1T3E;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bVTKsgu7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F7F0606A326
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:01:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F7F0606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mQfM1T3E;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bVTKsgu7
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD18dI1238280
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:01:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UQW8eIPG0IqD9WfC8hyy+cFNxKFIHDQK1PIUsYUUVTU=; b=mQfM1T3EX5uJSldl
	y0nLCBSFRopw/HsVMpBS3AbFzIq8FbAZtCh9e7AwDdoSyFqAxRuEOTqewXzQjCSx
	HrxwDjLmCkLEBLydRlPozNb3alSwboo5CboN/3xnlmwxbqSFRc3an4SMSI4yHSOU
	C9rt7nYivgwcYqHdKcpeLxtZoUkwzPoRMidyPgjLK1B37Q/NWdq7THv3qiKBakMo
	Z5J/PMLyruhSmyUp13n1XXxcrtsrcgofKuSVRCIjJApk3q9sSwEOW1elAHr5vooq
	AfjQ2FMRUfojQ7UVPtw1/xDOU5t8Fg0EGSBcPJ0la7Rk7dcQz6huIhgQt5vAhod0
	KeV1tA==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mjgqw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:01:37 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7db10ddf63fso132243137.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:01:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797346897; x=1797951697; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UQW8eIPG0IqD9WfC8hyy+cFNxKFIHDQK1PIUsYUUVTU=;
        b=bVTKsgu7mpKyKj13Bl2pMznSpRhd1vX+mCHpaq9/qDZ0KIORr75qT+2BHsjMNkpAd7
         ztv8QARloewBJT419Ae6uPjegZrmE/kXSGeap0lkvKigp7wRVbyseqjfLYvoMKkesaOJ
         vqCZPH0gnk4pKNdhfmpRgMqnpau7A+sjpB/Cbj7YlIdN2GqNv7koy73km8pS9sSM6Jjj
         +u/jDm/hAEpKD0HQP6HbX7QAKqyJ7rntnDQZHM6q9jQv5RHVTp+Fdn0GNC54ohXE9B57
         QLplb1pKC0DrzOhpq50X3AbiWYW58t4YDjudP8bXL1G0x6QS90JjVm9fHKvSUDgY4cgW
         2dEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797346897; x=1797951697;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UQW8eIPG0IqD9WfC8hyy+cFNxKFIHDQK1PIUsYUUVTU=;
        b=ySKhOc+noJjJuPTUqVh8ZGUsTqFvg5qCLreNqievBgoSM9eCeVdD9W9U25Xc+LVeGS
         DjaBpW+qkUB9Tu1bSJ0UdjfrcaagIa2QXl6LjCrQ2mOSKQ10570eqW7XUSvGytt60y0S
         lTtYg6HEmd5+ElADuP2kd3yPmlo5mZohNn2FCf1Y59RP9zaY4LOWqCPSYsLRJgEtuXzd
         pCJlq+B0ZttYjYEBrXQa/YYHj1EteVhDT7BiRiwgzk2sEoQPrYyq0ki39/lmJsYQ4oBZ
         aJ8yVrtWgwwEEOR70bvbeqfBIlc7M+X5ZciHRpKV6upA+RYAEZP6CkvpboD84vima1Wu
         PshA==
X-Forwarded-Encrypted: i=1; AL+hErE4ZczfIZNhR+mWTDGNNgUL9YqgAncukg8hX07WuziIo5fDM0IauariHg337K/dKsFdYtvI2HYDbAeCvsMU@vger.kernel.org
X-Gm-Message-State: AB4q+uFi/5583tJMhIq6q7HCf4GJ0ncMJYur7/RBWOox7S64SDmNtAI7
	sV1RsEslWQuypc1WAMpibqOUJZIPM6Wp0hoOaP3HLfq48V6CYzxa/Q6LJtPHEFAJp8c5v6WlXHF
	6TOqs/45kU92X8hmyT7oljNbfpwb/Ja9W81mtODjQo1CuvFDzmpK9pmdrWv69YebWkkVUGKDW+A
	==
X-Gm-Gg: AZFdTZcE0fS2+pHDjX/1vHoU7NtaF0j1tNAFOZCw8quxQSiGMsGO1heNV83lTFBnilF
	3syWsCKs0TUn6O+xZPDZr1aO9OmBKKqo+IB73QI+Bnf3tSYZ0033yN1wHjeeBlfwTh9IfJh13XZ
	fWKaoisDVnyd2CcuuolOkLQG7B+QCf0psHH58F9NNKjM4VayzM9X1Z5ZVZecmRespKKizTi/HjK
	W2NOpwCYYYt07XGOink7dBhXkBlPrslo2O03q5+M/afpBIMocaw7BvQFe9dzM3fXlPMKTZwBb7a
	3prdlhSqbBXlT//ppnhm3VQfkUFQOzmoJ4pRWxAQUfmEpP5h42LaL+nydSc1DhcZkcRH8jiatMU
	KpoJrN1IHA7AT0ArZaPJF0srVBmCgeZRML+eBXX462UTtW88zfpmkSlyb2/HR8lXfwLvxr7Jghx
	2Ha6nxjklrbmq3LU0aDpczIqyJZmQiFU8u8Oc=
X-Received: by 2002:a05:6102:390e:b0:7db:177e:826a with SMTP id ada2fe7eead31-7db8df42fa6mr4605395137.15.1797346896910;
        Tue, 15 Dec 2026 07:01:36 -0800 (PST)
X-Received: by 2002:a05:6102:390e:b0:7db:177e:826a with SMTP id ada2fe7eead31-7db8df42fa6mr4605292137.15.1797346896174;
        Tue, 15 Dec 2026 07:01:36 -0800 (PST)
Received: from [192.168.10.120] (146725694.box.freepro.com. [130.180.211.218])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c8d4sm104421795e9.4.2026.12.15.07.01.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:01:35 -0800 (PST)
Message-ID: <a1d67d77-cc12-4b37-a9ec-c1b73751b7e4@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:01:34 +0100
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
Subject: Re: [PATCH v5 0/3] Add Qualcomm SPEL powercap driver
To: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Troels Vognbjerg <hekatombe@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
 <ax5K6IAd_gZAVVxU@hekasnap.home.hekalab.eu>
 <d8006251-f784-4a4f-af8d-1a2cb2de83e2@oss.qualcomm.com>
 <7f3d7b5f-e081-47d0-9b53-e9d13dc46d21@oss.qualcomm.com>
Content-Language: en-US
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
In-Reply-To: <7f3d7b5f-e081-47d0-9b53-e9d13dc46d21@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: RD2rptlcs-dRDTOB-u_5JO0E6CMvx8QL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfX1mIM+JKo4nvy
 TLwX3+48H8eybgt6LByQvaaI02xMAwwc7fulvWpzgBVNb82gN+CauTLKO/Nw/TWGw/hun/72kU1
 EZQvv+vjWMM3C+iCou5jXsohD3YUex0gPt7hz2YUwLoYeqlwKizgxf4QJtgOEJ5gc0zqvObwLKl
 fY9MwuqvHm3eep7/0RcDYlG9VzKmLfsRrTgTd2j9mhaAAWr2z4GqUJRl7/mmKT8gwiZBHdtW+SK
 IeUIcBxgVDZPzGQn/GnGtRoO4jJCPMaQ7pj0Q1r0PJZRYeq7aaY+UAeYm/AMpRe2s06bYkG+aCZ
 WbWhavnTh79/1m5FkXuDkYoLLaeevEgRPu6bJZSCj/y3siBWno9lIih3ylOOGBkHR2iWCy0MOJE
 ZbASRui/clRKjCUNd7cN9VhQ6eC7pLhCIyb4oJ/lXJ90Gqa0gQ/0cOeL4cZwpTKyW3WCkJbjDNq
 FNmffR6MDHZH2rOnN4g==
X-Proofpoint-ORIG-GUID: RD2rptlcs-dRDTOB-u_5JO0E6CMvx8QL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfX1rsjZCwUWDP2
 PYXaKvgYXHoEw20XxjDgGkvLD8KBlSz37ZVJHLkDSm6qXhNOdK7GO7xFF4mi/M2gDpKYhzbgzod
 M9Nz129ArqQCFWycSM2fqNHFwKVQ7UI=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b215651 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=uw/3876vWhRnNVL35W6mqQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=oksX2AK4rizoCuQK20gA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150059



Le 15/12/2026 à 16:00, Manaf Meethalavalappu Pallikunhi a écrit :
> 
> Hi
> 
> On 12/15/2026 4:46 PM, Daniel Lezcano wrote:
>>
>> Hi Troels,
>>
>> Le 13/12/2026 à 08:57, Troels Vognbjerg a écrit :
>>> On Fri, Dec 11, 2026 at 19:48:46 +0530, Manaf Meethalavalappu 
>>> Pallikunhi wrote:
>>>> This patch series introduces support for Qualcomm's SPEL (SoC Power
>>>> and Electrical Limits) hardware, which provides power monitoring and
>>>> limiting capabilities for various power domains in Qualcomm SoCs.
>>>>
>>>> The SPEL hardware enables:
>>>> - Real-time energy consumption monitoring across multiple power domains
>>>> - Hardware-enforced power limits with configurable time windows
>>>> - Support for up to 4 power limits (PL1-PL4) per domain
>>>> - Hierarchical power domain organization (SYS -> SOC -> subsystems)
>>>>
>>>> The driver integrates with the Linux powercap framework, exposing SPEL
>>>> capabilities through standard sysfs interfaces. This allows userspace
>>>> applications and thermal management daemons to monitor energy 
>>>> consumption
>>>> and configure power limits for optimal power/performance balance.
>>>>
>>>> This series is based on top of the powercap hierarchy patchset [1], 
>>>> which
>>>> is already part of linux-next.
>>>>
>>>> [1] https://lore.kernel.org/all/ 
>>>> cover.1793666444.git.daniel.lezcano@oss.qualcomm.com
>>>>
>>>> Signed-off-by: Manaf Meethalavalappu Pallikunhi 
>>>> <manaf.pallikunhi@oss.qualcomm.com>
>>>
>>> Hi,
>>> I was trying out this patch set on Asus Zenbook A16 laptop (UX3607OA 
>>> - Glymur) and the
>>> wlan power readings seems high to me.
>>> What is covered by the "wlan" power zone?
>>> Are the numbers I am seeing expected?
>>>
>>> Measurements  and calculations:
>>>     # for d in /sys/class/powercap/qcom-spel:*; do printf "%s - %s - 
>>> %d \n" \
>>>     "$(cat $d/name)" "$(date +%s.%N)" "$(cat $d/energy_uj)"; done
>>>     sys - 1797146497.399841265 - 1574556640
>>>     soc - 1797146497.403290791 - 416479492
>>>     cl0 - 1797146497.406641410 - 38297851
>>>     cl1 - 1797146497.409338061 - 128548828
>>>     cl2 - 1797146497.412391228 - 144178710
>>>     igpu - 1797146497.415738461 - 13119140
>>>     nsp - 1797146497.418881837 - 475585
>>>     infra - 1797146497.422992987 - 86732421
>>>     mmcx - 1797146497.425857661 - 5271484
>>>     dram - 1797146497.429378074 - 55445312
>>>     wlan - 1797146497.432394156 - 836980468
>>>     mdm - 1797146497.435532064 - 0
>>>     dgpu - 1797146497.439200864 - 0
>>>     # for d in /sys/class/powercap/qcom-spel:*; do printf "%s - %s - 
>>> %d \n" "$(cat $d/name)" \
>>>     "$(date +%s.%N)" "$(cat $d/energy_uj)"; done
>>>     sys - 1797146508.899871381 - 1931773437
>>>     soc - 1797146508.902295060 - 527566406
>>>     cl0 - 1797146508.904701186 - 40932617
>>>     cl1 - 1797146508.907538777 - 171462890
>>>     cl2 - 1797146508.909714640 - 188040039
>>>     igpu - 1797146508.912117120 - 16180664
>>>     nsp - 1797146508.914704291 - 475585
>>>     infra - 1797146508.917318285 - 104117187
>>>     mmcx - 1797146508.919815611 - 6354492
>>>     dram - 1797146508.921845378 - 68367187
>>>     wlan - 1797146508.923840874 - 1009947265
>>>     mdm - 1797146508.926073561 - 0
>>>     dgpu - 1797146508.928714065 - 0
>>>
>>> Time delta for wlan readings: 11.491 s
>>> Energy delta (uJ) for wlan: 172966797uJ = 172.966797 J
>>> Effect: 172.966797 J / 11.491 s = 15W.
>>> Wifi card: Qualcomm Technologies, Inc QCC2072 Wi-Fi 7(802.11be) 
>>> 320MHz [FastConnect C7700] (rev 01)
>>
>> Actually, the 'wlan' label is misleading because it is a legacy from 
>> the hardware documentation where the register reading the power of 
>> this line is called 'wlan' but it is not the wlan only but also more 
>> M.2 devices, 3v3 connected devices, or anything a SoC integrator wants 
>> to connect to.
>>
>> TBH, I don't like this name given its multi-purpose, I suggest to drop 
>> 'wlan', 'mdm' and 'dgpu'. Keep 'soc' which is 100% correct regarding 
>> what is measures and its purpose vs the powercap framework.
>>
>> Let's add the other nodes after clarifying their purpose in a separate 
>> series while having the base for the SoC power capping.
> 
> ACK, I will update powercap zones as mentioned in V6.

Thanks !
