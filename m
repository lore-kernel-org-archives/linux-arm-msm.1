Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222833;
	b=JIEfXrv13ARgRmdP48qR/N46wjQduqtFKfsK7CCmARG8hyc+Xy7TFzlKtn0HUMzLSxbt
	 6rkVDRt43RYX1ZJ4Rr5GJKcyaI6aAr5JjAsUXmq5Mk4jnV2NSd0tG36GFqhT9dWwN98HJ
	 fSrUGB/w4ppGe4p8xI/0fUtblTVsmnMEgyWc4MyDuFnFPtsr7IOX53Gsy6LvJOTkHfREI
	 2Ce0nlwEa5goiW772LK0zxkrqYo8V+ztAgtb47b/V/OraB8TrlXmZDxNNw00qZNM87ECp
	 Q8AP/i62gphoUo+pRRL5FECwuyU3VSKRlBgOflZHBpTxm2cbWZF0hhSnbtud4h62v4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222833;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ofHFylpDsM5/KKuh0+0vYjzUMb48hXOT/i6MWkv1G5M=;
	b=kGQsu8GRFHHs8FoxFen9fnv0lFmm20O/jIKUfNtYa+B0mASibu24s4awyAWH4NPQipPs
	 23rb3I0tBQh4eW8g99Uv+B1mMbUt1jQXZ8ixYRchAT5+sfJ+w6aVdATfbI1d5UEv1WVi7
	 T61ZdIACmWMH94kcaEjg4Qb/qWO/BzL+t+uBYDkHpKPiH4PGrYMqOPTNnBJ/IygUOhJ5P
	 URE8exnAjlrgatqHTJUw4mYlGnrbeok3QtmBBFp2tF/bXfu/0VZrLzd4/DDUKh2cDvOKM
	 bQ8/8PSpqsCSOxgeqMqdWT7PJDjhysUL2mhg+wjFeWVnn9yBkpuUxyQUKZqR2nXgLlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OBbt5P1c;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gfRXdLPC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A06AB606A323
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 14:47:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A06AB606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OBbt5P1c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gfRXdLPC
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQIro1054645
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 14:47:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ofHFylpDsM5/KKuh0+0vYjzUMb48hXOT/i6MWkv1G5M=; b=OBbt5P1chEDQGPlu
	JOeuF7AYrB14yhRlekbPnbbjTDGfvqbeUpAbZE26GAeDD7Nz5kltfDOT8PuMagN1
	nhiW4aRGAzF/1Kz1FD6RCmkgeW6PY0mdJDqcKkj7kFo6brRRS71PEIVSEpiCgdy1
	JE6u7Sr32uvPmdzDwoBlZQXLn+EuOOK8vyc6YysP6E7jVziMZEU9zJJGYriSLQsk
	klTmAfg9HQp7TkOFlwz4v096Km8SUNuQANxdunTDr9AN+aVs+gcORLgOMdNz2G+4
	P/0aYQ6+Mbadwoyv8foOzz/BPOuhmVKMevFjZkJ4b1m6n7Aic28lGOv/3xXbQfZ9
	j+Z9hQ==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamhyradx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 14:47:11 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5edfa7703ffso726781e0c.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 06:47:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796222831; x=1796827631; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ofHFylpDsM5/KKuh0+0vYjzUMb48hXOT/i6MWkv1G5M=;
        b=gfRXdLPCl39R1I2Hb/lo9avvvCx2p6uEia4OnypjTTsaj8X3tshpSPb/R1apeKucP5
         DNE5u1KpwhfCLl3yxwQAM6JlDUoG4i1kQ/zQDu/h6bO35UNlDSfu+HDTyAZFD7Fa3kLS
         H7i2N8oWmki27O4t6LRIAjbGd9nUnLDYvH4tahVbYotLR1wtj6T9h12s5F9Pqe9jeQXr
         KRJNWcPLfHTd2t7F0ybqX9hEKKF2yC57A++gR8ZplN2H/sQZLf9VGn90v95ocSdXeutF
         cJAybGpmVMsoBYUjOSjMbdjbmHkNKtZNdG+bf81jMUfeuq+baOkqPcP4rGTOMoEpLVk3
         2HiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222831; x=1796827631;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ofHFylpDsM5/KKuh0+0vYjzUMb48hXOT/i6MWkv1G5M=;
        b=beo97TxETRzwa9c0XwHZWw5b2QIxmdRMz8vP5JBLVzS9yxyazAXHmVJtL0Sf1iYEJ5
         42luMFqXl+PrIzFvSd1biWw+ZCRvHYpGOQbCgUij+5TBb8Dhm/YrLUWYk140+k9+LQrH
         kIX0mVm3WQC6CAeDst2HmSnE0sCJy7HMlIFX9Pu7P8oiSqrzPo7ostyAucGAAeXKMLiW
         8qt9Q3DM8c4CNprT1BhkhBhMFDJupsezNoak/CLtLfLK+ZXOeGfthvbDDeA9sF+de42x
         ZcIF+XbXj+qjY5A7EXWinFjlGbtvZfhpCDoTyRG358khkqadDaatRFJRAmrppGfRKJie
         bRrQ==
X-Gm-Message-State: APuU4Z+FIj57sjaG8cTcqSfrhbGLBa4GR+gDv7cjYYQN0TqGpLqFeNGZ
	TJajuN1yCVQ7HIKeRwgX0Q3qykWYqUrT6wnVFQU96KVDXM436FJwXhiUTR0Vsa9XJJQkPEdk2Wt
	RGvATqvZQw8gVOR5t5gv0eN2yG5c8ALJAVu+xNmzsk7R3Grwn5P7Ivmkou+Lz7RGfEN2d
X-Gm-Gg: AZFdTZfWqmoR0vMPzej0LwG9nW4nLLQGwm9z1vPv84ncx+iborqYPfTe+qkKr+APO1w
	6at/MdsrekDzjiqJE0Bl2tLE15B+LhAGxSRpHv8IhTqKC81s4AE8CtpIvgkj1XxdbJHjbatCmlZ
	ejzM9eV1qDAoXY1mYDqqcrqEo0Yo7kam5l1EDZSMqboyyiK0SU/0xE9u5rCzfl2bpBj14LNuh2W
	3OFnFUDUW18ZJnuRNUtQWdrnONCT7EJRfyHSJCMb9/ishRaLSoBu2ROqKBVDoNY7WgwG4d6pUq2
	tAibtd+hHA6g3t9OApG35HfKlDrzFKdTyJekGy3u+jTbE1P0uD4TY+1b6u4T1ngLnXDtAfn5s4/
	QV1LB2HjfW8zc+N6T/8SzSNoKkvOSBFS8ZmD/AkDVldfijJiSIFaW7J7sw50fNARfuQaGhg==
X-Received: by 2002:ac5:c00a:0:20b0:5ec:afc2:c0f6 with SMTP id 71dfb90a1353d-5ee8ae00500mr33437266e0c.2.1796222830786;
        Wed, 02 Dec 2026 06:47:10 -0800 (PST)
X-Received: by 2002:ac5:c00a:0:20b0:5ec:afc2:c0f6 with SMTP id 71dfb90a1353d-5ee8ae00500mr33437188e0c.2.1796222830232;
        Wed, 02 Dec 2026 06:47:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e355easm15875495a12.3.2026.12.02.06.47.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 06:47:09 -0800 (PST)
Message-ID: <1f30ec8f-add1-444f-b358-a6dd2be3fc79@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 15:47:07 +0100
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
Subject: Re: [PATCH 3/3] arm64: dts: qcom: seca: Enable Seca Ride board
 support
To: Yadu M G <yadu.mg@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <cover.1795517711.git.yadu.mg@oss.qualcomm.com>
 <73f8ad18d65b6a6c5ad22d8a9730d7213f03627d.1795517711.git.yadu.mg@oss.qualcomm.com>
 <f7f9ac19-8142-4a8f-8eac-5616eb27295d@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <f7f9ac19-8142-4a8f-8eac-5616eb27295d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: nq1zu9jkkRKz5NGLAoVca1IkeDRSuAdF
X-Proofpoint-ORIG-GUID: nq1zu9jkkRKz5NGLAoVca1IkeDRSuAdF
X-Authority-Analysis: v=2.4 cv=EYBd0/mC c=1 sm=1 tr=0 ts=6b102f6f cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=Rp8XkGNd6ay4YFfWdmgA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfX1RAYkArYyeX8
 dEz8xFzt2SQhCMJ0MAxdStVXVwbeAR5QQsx7IwptPudAVIbNY84GfiQJfSlJu6+hdns0mLaamOb
 0Z++TuXeUNYGfIj6+gETCS88BCqrATw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfX6a9Nd1Uw4Qb3
 nRx100+nshfMXsY/O1Dk7rx4lJuCXro0XwJlPNZraDde/jr07acs6VpTUrbKhc/dJzYeD6Hx+nD
 WMUYTchd0orwjO2u8b69OXYwEzlWM9Rp23tw0VLahCUQeQEL/khdW1yBssS2ENej7cL8rLyK22p
 TtObpeHXf5Pr11uPI9R7qG4M6uPd/NA3PN/bwcpNnzEYjSdEiBQojlJtwFd4SdxRavjDhOnQ26X
 lVypp+GtiqyEMMBr/B4OqE0c7AkwT58k/n0+VKBmzfaKE1GxNrqZsd/gG+b3GcSEFOkJsNU20Nl
 jM6MI23AAZOYf4hMIrKbTOmr1yX4z+KWwzBT4gMdIIBZgFMZSb4VJb7mFZm/PvhClzZ9Q9XSrVM
 Cih3qN5nqVFoKPIGTTQ8VrVP1OyZcq8EM5jOFVmMeIYJMHrKqE9Ubmmf6ltVils1nqeFKbm3OB1
 jwPTVI+jJNHFyb4pPXw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 spamscore=0 adultscore=0 bulkscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020058

On 12/2/26 3:46 PM, Konrad Dybcio wrote:
> On 11/24/26 11:55 AM, Yadu M G wrote:
>> Add SoC-level device tree include (seca-gearvm.dtsi) for the Seca
>> GearVM variant, where a VM controls platform resources (clocks,
>> regulators, power domains, etc.) as SCMI server. Each client gets a
>> dedicated SCMI channel and Tx/Rx doorbell, so resource requests can be
>> issued in parallel and aggregated by the SCMI server. Communication
>> uses the Qualcomm SMC/HVC SCMI transport. It currently covers:
>>
>>  - 64 SCMI channels using power domain, performance and reset
>>    protocols, backed by 64 shared memory regions reserved at
>>    0xd7600000-0xd763f000
>>  - Four QUPv3 GENI SE QUP blocks (qupv3_0/1/2/3) with I2C, SPI and
>>    UART controllers using SCMI power and performance domains via
>>    scmi9 (I2C), scmi10 (SPI) and scmi11 (UART)
>>  - UFS host controller with SCMI power domain via scmi3
>>
>> Add initial device tree for the Seca Ride board, built on the Seca
>> GearVM variant, to boot to shell:
>>
>>  - Configure UART15 as the primary console
>>  - Enable I2C18, SPI16 and UFS storage
>>
>> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
>> ---
> 
> [...]
> 
>> @@ -0,0 +1,81 @@
>> +// SPDX-License-Identifier: BSD-3-Clause
>> +/*
>> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
>> + */
>> +
>> +/dts-v1/;
>> +
>> +#include "seca-gearvm.dtsi"
>> +
>> +/ {
>> +	model = "Qualcomm Technologies, Inc. SECA RIDE";
> 
> "Seca Ride"

Correction, "RIDE" all-uppercase, Seca sentence-case

Konrad
