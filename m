Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785481;
	b=QS5Qh4vcJU+oOEd+prusGFn5RXmi+MFRjBfMxV2v6w4qsg/LGVKqDw4dKGrrm85WClhw
	 clXiEnz409ihpwl/LYdyXcVECzzeYfK0jXyPDnwsJBkEsB4gEI7eWf47YUH6Zze0klyC6
	 KGECkHO54PhQcTWo4hggwtZ3SDVWhB3raZZH/tSf7AGTYxHb/+JftDMRdF0b51iNYRHqX
	 1Q6LbPYqsDym1C84PmGjv2BvCPZ+UHLeW7Deng/iBuu3K4UsAwy3dYnuD5rY7s2r4Yb4t
	 3tDGpSGgAY5PxM408O8pWAAXiM8NQaH4wbOYBM485aVvboVIX3CDHuwj1Pc7zH8Wjew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785481;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fmHU3eL81FfEIe7CDZ11IvEESn1HRWuwozJ7SoEiGt0=;
	b=Q/1JA6y6pDuJmXs3AqYS5197K59dyEri5pC5R86ME4hBx2lOsNw3TrxwK/n6YipRZAGJ
	 3KHUe4/HmawlYoBv7WmnTKzeJCgoVNBnnsOG06WHxJ7MfvLaZMchiaxjrbDAsEJWIM6c6
	 ZLcdT0dilZPQ/akXVHx6deo8GVesfe9NgoxO5dK29EHtabczoO0Rr5D6dUO5SK744b6gt
	 z47qokO9IqEd/IkhfbeQ2XS9u5U2jbDnEZy5CTeNj66YEWLFtUyAlE55mTVi1coMGaFL2
	 WA4XsKmNqadX3Afzf7c+nvNJ4TI4rFHt6Ib77reHvFgHpO0GpJKTx6ri0TCxugphsqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="b3j0/mlY";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fupa5piw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47020606A32D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 03:04:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47020606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b3j0/mlY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fupa5piw
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B90EgNi2291793
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 03:04:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fmHU3eL81FfEIe7CDZ11IvEESn1HRWuwozJ7SoEiGt0=; b=b3j0/mlYUJCFOkYz
	/EF5arQchU9uVx8eUPianD9J6N51HKedd6h+HDGuQRGER7Cqqh8akEZYWb11S7GC
	x0h2zsInuVKd5D3w0oRMSyN9gMchT6hgGYNy1+smi8qRKCi9khxtF4DMtxmDFyGG
	vCNzBKSgmTR3J2ArwPJYah8fQDlDFs9GjhV0oLZLzIz1UaMqWTx2ZYaTFv5GTSzY
	WVVrhU3pV7UGVgukn3y9GF3l0MXZP4eevO5Wl1D07AeQ2r3fO90vD5PcXL6kqRbo
	fUprzkXsPWWYkN8SSvTpvgCC6eCc01mt9DPW9/vDge9SXNk76nK6l6nAmEkqqbQ6
	XY3ggg==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9a8gq8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 03:04:39 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92106c98714so9044656d6.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 19:04:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796785478; x=1797390278; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fmHU3eL81FfEIe7CDZ11IvEESn1HRWuwozJ7SoEiGt0=;
        b=fupa5piwEgSnk3zdrgkfzYTjMkpdrDjMs3rGbFXORkibqxUC8UJombrp3WWL1cN4cC
         7xWODnTPy1fFxuznMHZzKa3kmpwUcNFZi2R0r1BQgrUx1b5Y7iZDF1igT6lKpJXvpVoQ
         proUeRN18luxbVH1mqWT+tcaVDDOODguqjqnGDhHhik9v+YfpjQpZMyjf6Suvge/wGy+
         XdkuRoboBRtg2pIWa9IUYqIQloZ32WPbpl4xO5a6H0lLi7EuWVKEf3149QOvcAIuVIsX
         UoyLVH0xif52O6q6Nq5zawNJyaaxAEM/eKjlfdltppuSudD/jHtkMu3f9wR4BCSMT5L7
         IezA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785478; x=1797390278;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fmHU3eL81FfEIe7CDZ11IvEESn1HRWuwozJ7SoEiGt0=;
        b=FbkdIVkTOqHJd5gFJu8iAXDx3O/Wr1fq/eI3NP3ETTKvOK2QL53fC9oY4ohrlMrVy+
         eu40OQMX4UtaUoRtHkciUKNIy/GEe4qoGPTOvAlkD/JuSzQMEFHLvmvpHvWv3ordPrLd
         LhKoa25zFh0mt+pOYWhT8ZHDlB0IMfBMM139AW5tQUigR6wFwsZXP8PWX2P60QJZA8Kw
         uGA2pj0GccbfXl+Pn7JmqSqTAKeAw/N/2BIuNru3fmlspbk98f0+QyiN1n3vgjxghVF+
         5yPqmr/Y4s/6mYjcOPFarAKjJCnbG6xhCkafu7cLPLKqJUvRw4Z0XZYfu9+udpuedPI2
         QGgw==
X-Gm-Message-State: AB4q+uHhZ24n4Uz/8A2i3WQdJoHU7WFI33i0Lci6aLjOntIKBQrv8T0z
	ympfeEU8u96LkfYr4vDTW2yyxhEX+JTUE3G5WZupY1OOxw03nfnd/UGCf/6uqFtPXqeCbvOJGHE
	NYX6T8KhtvcuO4rG+tTTGX+CTTHYEPjab109BSLQPNueRI7iOVw2U1PXeQWmBT2oXdJ8mla5tlX
	De5Sg=
X-Gm-Gg: AZFdTZf/0bT9WDAI2ygYV+IzJw+/S5EUh+z0gbwMESDfwjXua6j/SKtYiWEXSSou30g
	N1+aHvu0vnAL0oP+XTpSYzEEtlUTwKuEjSvmmc2JtHOXcFLdL9KD8/1FnTRtwumyLiE10XhTXAx
	l/cvreCTF9zDFLIr4OV0UFgvsbLmKPXfivRs0BfP9aFGTC6ljrOBZeHdeD1SzDXhKYSo+HxYRDQ
	0o4OEFpmSBQG+5aiTfwSUKzlEH0EuK3HOQj71kw9H6nBg3qdlUP6BCVPMpBrfeLfK73QYUvPzVz
	fEf4uuBxU0pC+0e5LhEpbdmh9pC9K5HRRuVRW0GbKZxxcEF4Ykm3sHa8+PUJk/67Qb+FzamYw5M
	HUj+PiDcK/xS0sMBE1u5vobpnSNfF/Fpc5EXueF7gtXBi17oghGvNTC6fd2sMBTCW+E8teFiZjl
	uEYtZHMnRUZZ9HUe63m2mm4bpm57AJCzKuKA==
X-Received: by 2002:a05:6214:1248:b0:921:d78f:93d0 with SMTP id 6a1803df08f44-923c3702932mr19675816d6.35.1796785478238;
        Tue, 08 Dec 2026 19:04:38 -0800 (PST)
X-Received: by 2002:a05:6214:1248:b0:921:d78f:93d0 with SMTP id 6a1803df08f44-923c3702932mr19675476d6.35.1796785477788;
        Tue, 08 Dec 2026 19:04:37 -0800 (PST)
Received: from [10.38.246.115] (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c3126023sm8608316d6.12.2026.12.08.19.04.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 19:04:37 -0800 (PST)
Message-ID: <ac549a6a-21f0-40f4-90ee-dc92cb805abc@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:04:31 +0800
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
Subject: Re: [PATCH v4 07/10] arm64: dts: qcom: purwa: Add camss node
To: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-7-dd77cb623734@oss.qualcomm.com>
 <063dcfe3-3dd6-427c-8754-78c7aece3e8a@linaro.org>
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
In-Reply-To: <063dcfe3-3dd6-427c-8754-78c7aece3e8a@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b18c547 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=2aKeeLi8BfuhIhXFTkwA:9 a=-2rmyTvOeeaioSOb:21
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-ORIG-GUID: W39zgEzA3oP80Lk6k_7Z6UpeyK3zTvqZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwOCBTYWx0ZWRfX5pl6wGBwNnLA
 Ue13JM6s3Y0oMNrsykEHcBT8KIfwiZts8ohzM116ZXjoe13VpcK3dIkPKFdVUW7B7Yka+2EB/DD
 ETZ/zJ52R1+hM4F2GJpMZCjHHUWJbzwA1Fwsqahx0fGoQ/oapmT38Ll/6V4eNLMZFVc/Bl5SaxX
 xFL6AJhWF/l1mp1LOWBZj6KSSa9O3/0RAbPowBM5NqyuZp0q/adlCbNCmm7ONbRJevvTc8dC2Gs
 +pu26TgYlFtqhswTdjHzBnztLc5D7d6JDXCyVdqQZ/bymxeRJiQvIj4PTwEy2bT2rc9foS4f8GL
 HS5NWjn5By13nyw+CBDVE6hDoi4edtHjGzVy23IBChRXqBvbc7bJrBCOvYdfo/P9t+Z1AUxuvJ4
 cwahS3nEan6S+Jq5BUu838SreK4Cfjsnai/NKjVmvMw3PPKkEMm88nl7UVKtbNUSSb6pemNkHUS
 hdAzfJTYmIHW+yl0aDw==
X-Proofpoint-GUID: W39zgEzA3oP80Lk6k_7Z6UpeyK3zTvqZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwOCBTYWx0ZWRfXyPFDajAf5R+m
 /uhOBPmjfrLJ/O8MShZz8txmqOmJfZWD8Hgn0xXiP96MWhzi88/Vxx8RPxgMzKkksi443LeknXi
 +YU4rqCFjv8+5fi41CPO30ofOU2T6fw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090008

Hi Vladimir,
On 12/9/2026 7:16 AM, Vladimir Zapolskiy wrote:
> On 12/8/26 12:23, Wenmeng Liu wrote:
>> Add node for the X1P42100 camera subsystem.
>>
>> The X1P42100 CAMSS is a cut-down variant of the X1E80100 (Hamoa)
>> CAMSS. Compared to X1E80100 it has:
>> - 2 x CSIPHY (CSIPHY0 and CSIPHY4) instead of 4
> 
> CSIPHYs 0-5 clocks are found in the camcc-x1p42100.c driver,
> please confirm that there is just two CSIPHYs on the Purwa SoC.
> 
> However X1E80100 CAMCC also provides 6 CSIPHY clocks...
> 

As confirmed, X1P42100 only have 2 CSIPHYs.

>> - 1 x IFE instead of 2
>>
>> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
>> ---
>>   arch/arm64/boot/dts/qcom/purwa.dtsi | 103 ++++++++++++++++++++++++++ 
>> ++++++++++
>>   1 file changed, 103 insertions(+)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/purwa.dtsi b/arch/arm64/boot/ 
>> dts/qcom/purwa.dtsi
>> index 
>> 4348dd3d1dc5909ed16fc8963c2ecdf90f9f05a3..1f37512cef5cef0b1dd94350a42a11481e40cc89 100644
>> --- a/arch/arm64/boot/dts/qcom/purwa.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/purwa.dtsi
>> @@ -9,6 +9,9 @@
>>   #include <dt-bindings/clock/qcom,x1p42100-videocc.h>
>>   /delete-node/ &bwmon_cluster0;
>> +/delete-node/ &camss_csiphy1_in_port;
>> +/delete-node/ &camss_csiphy2_in_port;
>> +/delete-node/ &camss_csiphy4_in_port;
>>   /delete-node/ &cluster_pd2;
>>   /delete-node/ &cpu_map_cluster2;
>>   /delete-node/ &cpu8;
>> @@ -19,6 +22,8 @@
>>   /delete-node/ &cpu_pd9;
>>   /delete-node/ &cpu_pd10;
>>   /delete-node/ &cpu_pd11;
>> +/delete-node/ &csiphy1;
>> +/delete-node/ &csiphy2;
>>   /delete-node/ &gpu_opp_table;
>>   /delete-node/ &gpu_speed_bin;
>>   /delete-node/ &iris_opp_table;
>> @@ -39,6 +44,104 @@
>>   /delete-node/ &thermal_gpuss_6;
>>   /delete-node/ &thermal_gpuss_7;
>> +&camss {
> 
> There is no good reason to keep the Hamoa CAMSS device tree node and
> then completely rewrite it.
> 
> Basically the single inherited property is status = "disabled";
> 
> Please delete &camss node and write the new one for Purwa, also it
> will give much better description of camss_csiphyX_in_port nodes.
> 

Good catch! The node has indeed been almost entirely rewritten. I should 
have removed it and added it back.

>> +    compatible = "qcom,x1p42100-camss";
>> +
>> +    reg = <0 0x0acb7000 0 0x2000>,
>> +          <0 0x0acb9000 0 0x2000>,
>> +          <0 0x0acbb000 0 0x2000>,
>> +          <0 0x0acc6000 0 0x1000>,
>> +          <0 0x0acca000 0 0x1000>,
>> +          <0 0x0acb6000 0 0x1000>,
>> +          <0 0x0acf6000 0 0x1000>,
>> +          <0 0x0acf7000 0 0x1000>,
>> +          <0 0x0acf8000 0 0x1000>,
>> +          <0 0x0ac62000 0 0xf000>,
>> +          <0 0x0acc7000 0 0x1000>,
>> +          <0 0x0accb000 0 0x1000>;
>> +    reg-names = "csid0",
>> +            "csid1",
>> +            "csid2",
>> +            "csid_lite0",
>> +            "csid_lite1",
>> +            "csid_wrapper",
>> +            "csitpg0",
>> +            "csitpg1",
>> +            "csitpg2",
>> +            "vfe0",
> 
> One IFE, but 3 CSID I/O regions, that's odd...
> 
> Does it make sense to remove the unused (and never tested?) CSIDs
> from the scheme?
> 

Since the bindings and DTS describe the hardware, I think it makes sense 
to keep them in the DTS, just like on Hamoa.
>> +            "vfe_lite0",
>> +            "vfe_lite1";
>> +
>> +    interrupts = <GIC_SPI 464 IRQ_TYPE_EDGE_RISING>,
>> +             <GIC_SPI 466 IRQ_TYPE_EDGE_RISING>,
>> +             <GIC_SPI 431 IRQ_TYPE_EDGE_RISING>,
>> +             <GIC_SPI 468 IRQ_TYPE_EDGE_RISING>,
>> +             <GIC_SPI 359 IRQ_TYPE_EDGE_RISING>,
>> +             <GIC_SPI 465 IRQ_TYPE_EDGE_RISING>,
>> +             <GIC_SPI 469 IRQ_TYPE_EDGE_RISING>,
>> +             <GIC_SPI 360 IRQ_TYPE_EDGE_RISING>;
>> +    interrupt-names = "csid0",
>> +              "csid1",
>> +              "csid2",
> 
> Same comment as above.
> 
>> +              "csid_lite0",
>> +              "csid_lite1",
>> +              "vfe0",
>> +              "vfe_lite0",
>> +              "vfe_lite1";
>> +
>> +    clocks = <&camcc CAM_CC_CAMNOC_AXI_RT_CLK>,
>> +         <&camcc CAM_CC_CPAS_AHB_CLK>,
>> +         <&camcc CAM_CC_CPAS_FAST_AHB_CLK>,
>> +         <&camcc CAM_CC_CPAS_IFE_0_CLK>,
>> +         <&camcc CAM_CC_CPAS_IFE_LITE_CLK>,
>> +         <&camcc CAM_CC_CSID_CLK>,
>> +         <&camcc CAM_CC_CSID_CSIPHY_RX_CLK>,
>> +         <&gcc GCC_CAMERA_HF_AXI_CLK>,
>> +         <&camcc CAM_CC_IFE_0_CLK>,
>> +         <&camcc CAM_CC_IFE_0_FAST_AHB_CLK>,
>> +         <&camcc CAM_CC_IFE_LITE_CLK>,
>> +         <&camcc CAM_CC_IFE_LITE_AHB_CLK>,
>> +         <&camcc CAM_CC_IFE_LITE_CPHY_RX_CLK>,
>> +         <&camcc CAM_CC_IFE_LITE_CSID_CLK>;
>> +    clock-names = "camnoc_rt_axi",
>> +              "cpas_ahb",
>> +              "cpas_fast_ahb",
>> +              "cpas_vfe0",
>> +              "cpas_vfe_lite",
>> +              "csid",
>> +              "csid_csiphy_rx",
>> +              "gcc_axi_hf",
>> +              "vfe0",
>> +              "vfe0_fast_ahb",
>> +              "vfe_lite",
>> +              "vfe_lite_ahb",
>> +              "vfe_lite_cphy_rx",
>> +              "vfe_lite_csid";
>> +
>> +    interconnects = <&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ACTIVE_ONLY
>> +             &config_noc SLAVE_CAMERA_CFG QCOM_ICC_TAG_ACTIVE_ONLY>,
>> +            <&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
>> +             &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
>> +    interconnect-names = "ahb",
>> +                 "hf_mnoc";
>> +
>> +    iommus = <&apps_smmu 0x800 0x60>,
>> +         <&apps_smmu 0x820 0x60>;
>> +
>> +    power-domains = <&camcc CAM_CC_IFE_0_GDSC>,
>> +            <&camcc CAM_CC_TITAN_TOP_GDSC>;
>> +    power-domain-names = "ife0",
>> +                 "top";
>> +
>> +    status = "disabled";
>> +
>> +    ports {
>> +        camss_csiphy4_in_port: port@1 {
>> +            reg = <1>;
>> +        };
>> +    };
>> +};
>> +
>>   &camcc {
>>       compatible = "qcom,x1p42100-camcc";
>>   };
>>
> 
Thanks,
Wenmeng
