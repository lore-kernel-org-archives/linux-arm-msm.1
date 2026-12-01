Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796083269;
	b=L39AM8zAP7eXfJ6hX/A4rc6cmeaxx5tY8KVq6XV5tL85J75FZhwlugHA/9ECDIyoJq1D
	 0LPDRzzfuMe4cLstSsL8Jztlqnf5iwd3nxpfqJDefOMHDpec5Xs30zI31VCcfb/M6UPjY
	 rJDk7u2v0J1OWaHjhTq9KqOJoNlDPA+MPhUfSbMrStX8xP8BJNEJKchaFDsAM1tUV47nJ
	 qtQroUo9L1kVJfmHQO9hBbtPo0vs3hT7oCre4jDjZlAuOkQ60ttp+tJe90E3M1qTilWzo
	 uWfBjK3a0JKg3n93gwCd2u4Kj3pA7kuHzmJ2Zg3jiEoOLbI+xWppUWbj9nDNatNG/YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796083269;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=K/83T0UPKEhFBH9k5gcbj5xy9PhwJx+NwLrlakgB5IQ=;
	b=savRIHeKAnTIkLBb8Tgc7CM/vkIQu6QGIpF7KnBMpt4Gv2lJzI23uM9huC5jHgZuaQ1s
	 39omH7t99ApcaJMZlz4w/Vh7NV+7DpUWbJr6ryczNhtyoc6ws50bhh87rUh84buGW2K4k
	 U28/3c/Bv2MzmyM7wV/s7eg/Zm0OM5F4qOnrZ1cY8/R/vVCi0a+G6fEwTOLhGsOeuDdh4
	 CVceUJwp16WxP6/1I3lMh2THouLzuLOiBNHD+gkepWUTrZxyztsMHjS7Le/egKK3tEYz8
	 G5kPgYFa2oHIttgkj5UY5hO/EoIhtDYrQLrGTD8uzTFJY3gFr8RI6Qkh1J7TOz2HfvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nMT7e8Fk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EIwu4NBc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F386E606A32E
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 00:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F386E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nMT7e8Fk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EIwu4NBc
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKwPUn3812011
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 00:01:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	K/83T0UPKEhFBH9k5gcbj5xy9PhwJx+NwLrlakgB5IQ=; b=nMT7e8FkkkECESfQ
	pWFulfeoWPz5yPfNWXxp/mXAvQaoReUJdFwCqy703cksFrhvfinQezhrYHYfvPYI
	RS+IiQM/1KmkQBP9sRXGQ080h4qRoZJ7c+baZX51170IlFQbGuY3gKMw9CDzaQGq
	ZEYVeW5ZtFiTNsWs3OH0ztR9wQQXjgXV00cSRP161cPv7cASAXDW3GC5CuUClcDz
	bsh6EbMv26wVoqRZ8yMSJ678JuwtQdCNMdfQRSIvlpEk0CeX+xgCGIFHBZlAIr9O
	c4lZKLYlD3nApANpC3i06Ug1N8pRfN/1FWMKMwqlOQOeAYCLtERzhPSue92iHN7m
	qu1n9w==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbgj3h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 00:01:08 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-313c7315becso996153eec.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 16:01:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796083268; x=1796688068; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K/83T0UPKEhFBH9k5gcbj5xy9PhwJx+NwLrlakgB5IQ=;
        b=EIwu4NBc6AHU+9WVG5h49VH6WuUOKnmNUJTsC1rvKw7x1755prIsYfZTmtFb/ZuIEh
         RMqd1GGfsr4OqELleZtRTOe05Ofw+bCBb6cRCC8XYCtKjNVut4/hkEEiXOg+hOLsjGHI
         AVI3NGS1HNMtVtTPCmqQg0Zd8Es8bpmLIWiSEFSEsHReFuaWXXlUMFhPUuWZjDxQYO3w
         6mk635hC8458AFJGW+WKSSkSxfIljqyhZ6hq/eiumj7yZLvIiCwv7572IP2zWyIhfIvJ
         3XfvrqFN9MTgU/pG0SsaHAqhdOmDAOR8Fxazhhhgp9CbMqYjeaACEokgfpmJAjk6VO75
         tu5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796083268; x=1796688068;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K/83T0UPKEhFBH9k5gcbj5xy9PhwJx+NwLrlakgB5IQ=;
        b=v+bBD5icsmSs/Sq2BUEwOyzy5ZFrVLDwJYbYeqqgqb1Z7eTWKLG5Yv8/JAsKIYqlTF
         K20y4iFnJgE+/zJ0m5THHbDJh1Rrz8KG1cfrzZUAzJFYF+UKC9aff/7eDbZxjZvqXtxt
         PoHDY8seGd+JEm/hz7fflCyeaDiLshwxAsvoiaJGbmY+ZvFBDo7DoLTrZSe+VixPQPgC
         Qmrro6v6lNzFHjdxyuR6yy4bOUUOq9GwpXuOJmi9ZBYqsXgjlYV8TwX4r5yidpqtRz8c
         jbKeX3CI7hsEal4fPFp+oQr/lzPiUY8+I1FO42pyjyrrOhQ5ZsENRy1fDSvlchOxXfG5
         EVvA==
X-Forwarded-Encrypted: i=1; AL+hErFZLpDPn2tSmgqwj/yv1uqXj3DHDsZV5jmZ5TR6Gpu3gQeqAAkrvHOv4+a6qGLtvhrTiaEJqwpHynJTZMsO@vger.kernel.org
X-Gm-Message-State: APuU4Z8zlyvr4i5x+mPJnF4l63+0yr1coquAmjrbVpTBYIiybHZb9RqK
	MzEQogmfmCFzn2IUBuLoEyZ9L3OejiqDrNu5MnNk3R+NLjxQ1h+YjrvUHdFIDxVfa3ql7B0spyM
	x9hvd7ghI8frqgPoNb7gUkzLiaEMPG3GnpHlwfw5Ra8AeF9034GLVWW4A8Gn4Ze/1oRck
X-Gm-Gg: AZFdTZcjOkvf7Wu5YdFf+F5Kd+nL7OMl8AqmMEzTQETANV09MFI6dRPRJZvoFHnPs8k
	wFwl0aMUWp+fA2xfHJfxoQo+nGIR5c65HOCvObaHkm0dvbG3Ou5/4eIdXU8KPWgveZCkPiYNt2A
	tNDy0PFukJAj1bmG3H7QRnbyzz3ASOjqziSBA59d9vPN6ai0f6pxgnAATnhqkDChLf0nYwjLJrQ
	5w4zWE9hNaUwLk1pr40/0w7nXo/JJ0p9MfZdM4/3rYmiVsoii1pmYXnb3fo59wrSEOmIffDTST0
	SuPwIM+g8ryv8yxBhJ4cwtou1yKCMUHIwcqf3Rl3T0U7Z508z6vlImXaY8s7hOto6t9nrwaGyVY
	7ggcLQMtYwx3zxB519JMVVAR9jFywQbXBx1Zs19SJjMGKrNXh0j7cHak6UM3DgDBvuY5mr5iTjW
	RiClBsuyU3Mn2JjaNntaTrnBht/pcl1RqZsh4=
X-Received: by 2002:a05:7301:1a08:b0:386:a698:6755 with SMTP id 5a478bee46e88-386a69868cbmr42171052eec.0.1796083267446;
        Mon, 30 Nov 2026 16:01:07 -0800 (PST)
X-Received: by 2002:a05:7301:1a08:b0:386:a698:6755 with SMTP id 5a478bee46e88-386a69868cbmr42170971eec.0.1796083266645;
        Mon, 30 Nov 2026 16:01:06 -0800 (PST)
Received: from [10.110.62.177] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm176422149eec.3.2026.11.30.16.01.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 16:01:06 -0800 (PST)
Message-ID: <6c4ca9bd-a247-4598-a46c-fcbf26aef81d@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 16:01:04 -0800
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
Subject: Re: [PATCH v2 3/3] arm64: dts: qcom: mahua: add iris video codec node
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261123-mahua_iris_enable-v2-0-b1a16b16afca@oss.qualcomm.com>
 <20261123-mahua_iris_enable-v2-3-b1a16b16afca@oss.qualcomm.com>
 <92f6d14f-1f81-4605-806d-57c13e30126d@oss.qualcomm.com>
Content-Language: en-US
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
In-Reply-To: <92f6d14f-1f81-4605-806d-57c13e30126d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0e0e44 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=M9DFRg2REVVN5eiE2aUA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA5NiBTYWx0ZWRfX1ib11hGWi/zr
 cFhGOHQm+UvssNI4aOgWSfN1mEoW6XurDplSZXEN0SEw24rCYekZERxtUvhb7Qb76za6SmNQNAx
 xRcvqhVVZwoFlaYDbWB2CrPApEQKYPM=
X-Proofpoint-GUID: kwi-r-z_6D3slFa8iouOjll74RBXm6uu
X-Proofpoint-ORIG-GUID: kwi-r-z_6D3slFa8iouOjll74RBXm6uu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA5NiBTYWx0ZWRfXx3t5yRXsQRXz
 Nax5QBz2fNGIWCZHBvKk679+2tyK4MPqkIH0sPje5KZ3HLZmj7MnRR7Ez3IIG5fU65OXA1uXlkl
 RIa92YAsMfzZRc3fEvqaD1Lp6CBLLBsVHoXEX54dtTMzPgdg8FAi184W5DYT1lM9IAz6ZocLcAG
 JuLy2cdjnJYsCVCY2yi5T1j3cJfKAxSCld9yhmW1GRkci4Zh3IiByvQqe5x3CNzWLePJnZ97wCd
 OMcPT5Zut+2+8yia9CrncoEMjmVgyCHHYx7AhfAjibRfKMF/eNx6iMHRlAWeMe41RcNlxRBgbWk
 an9q1K76UGINa3maz1HGcZ/+8PMMssfVd8Z8fNJQE2XrGWmhNW8IF1/x8+1RdkiX7IP6leHOsp3
 qfDNYgBBa/gIrnMmsACA4Ruj63/OedBTkvZWVic3HoamEYAeVpA5xv3YOP+y9o5Y7lPJuNl6glN
 9qiXhZPKqR/uaNn8zbA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300096


On 11/27/2026 2:56 AM, Konrad Dybcio wrote:
> On 11/24/26 7:44 AM, Deepa Guthyappa Madivalara wrote:
>> Add the iris video codec device node for the mahua SoC, overrriding the
>> fields clocks, power-domains, resets and opp-table reflecting single core.
>>
>> Signed-off-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
>> ---
> The glymur series is not yet merged and can't be because of
> dependencies, so this patch can't be applied either
>
>>   arch/arm64/boot/dts/qcom/mahua.dtsi | 67 +++++++++++++++++++++++++++++++++++++
>>   1 file changed, 67 insertions(+)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/mahua.dtsi b/arch/arm64/boot/dts/qcom/mahua.dtsi
>> index e7141f8c9e0d372aa30f2ac1ecdc5941d249311d..4f018193be50a9f62bd9b0b403a5a6b0a9f6b6a5 100644
>> --- a/arch/arm64/boot/dts/qcom/mahua.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/mahua.dtsi
>> @@ -150,6 +150,73 @@ &hsc_noc {
>>   	compatible = "qcom,mahua-hscnoc";
>>   };
>>   
>> +&iris {
>> +	compatible = "qcom,mahua-iris";
>> +	status = "okay";
> This is stray
Removed in v3.
>
>
>> +
>> +	clocks = <&gcc GCC_VIDEO_AXI0C_CLK>,
>> +		 <&videocc VIDEO_CC_MVS0C_CLK>,
>> +		 <&videocc VIDEO_CC_MVS0_CLK>,
>> +		 <&gcc GCC_VIDEO_AXI0_CLK>,
>> +		 <&videocc VIDEO_CC_MVS0C_FREERUN_CLK>,
>> +		 <&videocc VIDEO_CC_MVS0_FREERUN_CLK>;
>> +	clock-names = "core_iface", "core", "vcodec0_core",
>> +		      "vcodec0_iface", "core_freerun",
>> +		      "vcodec0_core_freerun";
> Please match the style in the glymur submission
>
> Konrad
Updated in v3.
>> +
>> +	power-domains = <&videocc VIDEO_CC_MVS0C_GDSC>,
>> +			<&videocc VIDEO_CC_MVS0_GDSC>,
>> +			<&rpmhpd RPMHPD_MXC>,
>> +			<&rpmhpd RPMHPD_MMCX>;
>> +	power-domain-names = "venus", "vcodec0", "mxc", "mmcx";
>> +
>> +	resets = <&gcc GCC_VIDEO_AXI0C_CLK_ARES>,
>> +		 <&gcc GCC_VIDEO_AXI0_CLK_ARES>,
>> +		 <&videocc VIDEO_CC_MVS0C_FREERUN_CLK_ARES>,
>> +		 <&videocc VIDEO_CC_MVS0_FREERUN_CLK_ARES>;
>> +	reset-names = "core_bus", "vcodec0_bus", "core", "vcodec0_core";
>> +
>> +	iris_opp_table: opp-table {
> You need to delete-node on the Glymur table, otherwise this shadows over
> that one
>
> Konrad
Understood, updated in v3.
