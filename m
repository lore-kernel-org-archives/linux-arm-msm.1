Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796453517;
	b=lqVZgm6wU15BjW3QA+YlFIo4w4Gm5S7iK/kmHgHnWpAcF146gU2S74rX6ca8XdHYS9J+
	 zSgK5drnujsep61imXK4IQYaL1bNwjtBa59eSx9xEDitMnaWVORY22hmGyO5kuIA8lwSx
	 yLsaUxJN4cjiwf4f4QCbK9FtlHsJYjfKrIg/kqgAE7gZqXT2K6Hwogci4JH+JOwcLV8Uz
	 F2maQQIOzisC42P+18ich60s9K5Ok7+ISr/9QBUbS7wduBd+m3XJNQAOk7XWmW1FFyQOD
	 eqcB5m3JywnnCMRMaw+MQtNQ4pP9KwVEmhhL0MF6QJ/63FPydMjLTljOeqk+C8oujOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796453517;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qcHJEdoc2C43qp8WCaCBietmPeBuejiliXsZNDirGGA=;
	b=1w5idIsNj/WlAjx2xvJM7hswYDR8GEFMPjRcd3VmzGMilm08kRm40YoHHHriJAOON1VT
	 d1KTlzd8HJ1m5I0v/5i1hbE7xSOI8ai96RuuZf7Qz1y0lEvx7trBF5Gy/KizqKIAuj1Q3
	 Nc3Dq+3e6epHwY8jcig6alubnOiMzpT4AJPjL8A0yKJSzW3Gwpv8nCnnFBdbQ0dUSqmnD
	 gVTncNO0dLKNiwzLT+gO7Zzrc050WKCUQR62zLcVBY9kqKG+Rs/88Nj88ivYPQi1NWQpe
	 WnfjSkR+z0+mMNlPMaNt963lnc/ENmE3JtXtE/ousny98I07jfV01iJbFTe0sbaZxsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O54OuZNS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="g/zOWGvk";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96E69606A330
	for <linux-arm-msm@vger.kernel.org>; Sat,  5 Dec 2026 06:51:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96E69606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O54OuZNS;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g/zOWGvk
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B55G5PL3114531
	for <linux-arm-msm@vger.kernel.org>; Sat, 5 Dec 2026 06:51:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qcHJEdoc2C43qp8WCaCBietmPeBuejiliXsZNDirGGA=; b=O54OuZNSWWqXLcFO
	J5eiC1IKcBasP0+5gSQ8/9sQyQ5ftvzo6X+wrNsGQK0F54XiGDDcSIIOb2Ka7xcV
	4CAqJBCdR4fdLeucJSAZwo8OmA1/dIjWD9lhYs4fW0Ghnr82JUoYBcCVgCRhce9R
	8Ngk8ESuQLmbQ4RH5lr7Vy27VptxxvCSdngTucNVMm03jawSzj1HvFaNZ2O+S5+/
	3Ybf9vxVdEMsKAgl6mkaE/3LjuLy3y62BXgNETqMSLfPBCRKE+9QPAUosehQzFW2
	KnKGy3BhD4jDwQJjfJ85ee22s6AUhOXpjL9FsH8qQYHuxJBncXn8IX/7gn1r2iSV
	6iZ72A==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvr89q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 06:51:55 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3aed37745bcso2366468a91.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 22:51:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796453514; x=1797058314; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qcHJEdoc2C43qp8WCaCBietmPeBuejiliXsZNDirGGA=;
        b=g/zOWGvkNtsW+DA8/vba8RMWFgwni0GhonLAojCJdmwteLKh76rINWeSwJJnOVFqj4
         2BND3eJhdudjDjECoFRVUM3fGTHo3pJlzhlcEk6WJE9UXhP9iySgfKNQnMV8SHNeqUD3
         4i6dDB6c6GVRcjlvUIm6a7wmQJAWjV9Dd8fn/1V4yivtqnqdPzGXmHlZSDQ4IHXHfqmt
         iZXeG+O8ZJxuz/wc7IcutikgUz1LRaG5DxMorepoOhbw3SGbAZ4nG6MgWI0z2WEF/nD5
         HlPXXnmdy4W6AzgdAv/b4ET0utamlGtWFal9iv3XR32mO0U6ljUKQgEcBDrr+luCjAC3
         dzvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453514; x=1797058314;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qcHJEdoc2C43qp8WCaCBietmPeBuejiliXsZNDirGGA=;
        b=thpby355hnynK5wxrt7FYhsXFtCQzzAP3tOPnOhc8wRGaz95z17mG7F+LXf6YG2XTu
         guOLohvm92cxoX7YWdYX3zc/MJlPbv6TsnBYX6k5s/vIqJo5l9zkjiCjkwiKwRH2gcId
         EW5192OjTNkJqKRsI1yB3xpUWE5eCOnhRlzeQzpOqg1nInnVd/taQzWc6x9Lw6aagEqr
         2hC3O3ClBJPT6l8E+BTq8Ru3J0krLf5gpOAk+7znmTA3/NY93K5kVs6sU3T3snGD0bSq
         QNijWs7IeZBpvGkasslgCEQhSaU0YFXO5cZjWjQQR5RLbgK5ydAFL2/ttsXl1LZUs8c5
         zEtg==
X-Forwarded-Encrypted: i=1; AL+hErH7aS3T0MgCX1qH6DjAsVqNDdx0vX2aPRSEHLvOSruSdSXe2TlGrbxTg46BZc7EdB00NEKnqpZ87yDss+cd@vger.kernel.org
X-Gm-Message-State: AB4q+uEhUYq/J/Ydb5RK11osD5xNA9qzfVPNn7VslK0DFJhhGiu1AqyG
	99cnYjjmdcDDVG+RpfEjEYo3WwPckgzf+8GJq2x8QhFKuGzjipoFuNebmQ4sVuvBgVyQrKyrocO
	j7YnGvinuGfuFH0jH+jDVJmjY26d7ufmfF8ENmxmJ1yYn0KLFwJrB1O72m1UIkDhKKjOT
X-Gm-Gg: AZFdTZcyuVLvqozZ9kMLRGA03vJ904h+kJIUEybKGvfhsw6HqNxVlhtMxjmA/DGzkyT
	BuSvLEVMeilPlHMwSkuIO2Y1CYJ2v+TgcjVj77ePhhob1sKnwE3SLsMMdE68P/9vTD8TrIasV7B
	iXSTg4LGc1QETMhsjX1zeiDoCxNARmRJORR4M+TW40uUXRCOT0D9u0eTs6IAOb1zM6ul84eY7nF
	7hIBKQe6wx5m8hrLy5IoMJkPbU39jAwfcrGQgEqxeV04Z0DsDLQVolSpAQF04dsQsAmsZhRVk0i
	fUUcSG6bH4p9B8aghza4f0qjZAAanFbrCP6rhTJYmVU+WQIgOh6q/z9wh1gpo+u1uzHX4qIUkXe
	gBUIiMymmJxCr13+xnVY/Xd4amj1mJbozn1KaPgHuadrP4o28Vqz1l0gd25NxuSUUAOL7nUCuY7
	heCw==
X-Received: by 2002:a17:90b:5690:b0:3ad:7f4d:2839 with SMTP id 98e67ed59e1d1-3b5e061a0dfmr2366059a91.14.1796453514263;
        Fri, 04 Dec 2026 22:51:54 -0800 (PST)
X-Received: by 2002:a17:90b:5690:b0:3ad:7f4d:2839 with SMTP id 98e67ed59e1d1-3b5e061a0dfmr2366048a91.14.1796453513766;
        Fri, 04 Dec 2026 22:51:53 -0800 (PST)
Received: from [192.168.1.7] ([106.222.235.116])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc37998sm7600319a91.10.2026.12.04.22.51.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 22:51:53 -0800 (PST)
Message-ID: <174ab819-eb86-436b-b74e-61b59b0f0168@oss.qualcomm.com>
Date: Sat, 5 Dec 2026 12:21:48 +0530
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
Subject: Re: [PATCH v2] arm64: dts: qcom: shikra: Raise CPU critical trips
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261025-shikra_crit_trip-v2-1-79e429cb9350@oss.qualcomm.com>
 <axMOU6o6cRmIISqZ@zenbook>
Content-Language: en-US
From: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
In-Reply-To: <axMOU6o6cRmIISqZ@zenbook>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: v8kE_bySTYw9rjQaD2wBvU1hXNVAZJWH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAyNyBTYWx0ZWRfX1oHL3smxbBiV
 7JZGzDCBccbgG8EGvjqXjen2925WArz9niIrv5eL4YZOqZeMzS9619G3Sqxr7oniPz1+OTy6Fw0
 6qB9VjFBAVIyJHEi+m5ojbifuKkZlZEpuG9hJR7I7kWlKa9tLsULSMFBrmZUul92Ih3WrXKeF+p
 MapDFmojVv5t1KY8PxxxOuc2jSccLWS3lWDfvhHJfEfEb4JsvrnmdDjeN5dsWdqoHKORS0ET4n8
 Iac0PsINspaVGwNpvIuFolsB+NscUP8I3bjU3risnWuxGj367tqKI2qZIp7hNB0xKPhA28aIfzo
 IpJrZTk65SJCTDvInGD61TWlJwRqcTvbbI990qYPZ0+csksfJKbmMAEt5/P5eLHlBNU++imTH6e
 1m6MrFiuIskebZtQ+eKRuNnYpHFL96GCoA23KUKPIVfsbENPpR5r2/+eB0paF5AEMkTE/cQ9Q/H
 eraBN7xoH6nGrslOhMA==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b13b48b cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=SYo2sVvyZeVuW0nyWEYhkA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=4pki3Mp8tUzMaSNneRYA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: v8kE_bySTYw9rjQaD2wBvU1hXNVAZJWH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAyNyBTYWx0ZWRfXxWeKhrIjRJvQ
 n5sAu1UiinoGdMJ44/LBs64Gbe8YtUXfTcxfBmmNLkUAdTsBM1WsTQJxs2VSnIZDYTegE7tiIwq
 VD6ejkqr95fWkzWPPwYlncbGbSYPkFM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612050027



On 12/5/2026 12:38 AM, Bjorn Andersson wrote:
> On Sun, Oct 25, 2026 at 01:33:05PM +0530, Gaurav Kohli wrote:
>> Shikra firmware starts CPU thermal mitigation at 115 C and also
>> handles the 117 C threshold, while hardware shutdown is at 120 C. A
>> Linux critical trip at 115 C overlaps the beginning of firmware
>> mitigation and can shut the system down before firmware has had a
>> chance to complete its thermal sequence.
>>
> 
> "One of the 67 different firmware images in Shikra performs thermal
> mitigation at 115C, if we configure the kernel to shut down at the same
> temperature, the firmware will be sad. Change it a bit so that we can
> all be happy."
> 
>> Raise the CPU and CPUSS critical trips to 118 C instead. This keeps a
>> Linux graceful shutdown path before the hardware cutoff while allowing
>> the firmware mitigation range to run first.
> 
> I would expect that we put this at 118C because the design says so, not
> because it's a random value between "the one that makes firmware happy"
> and the hardware cutoff.
> 
>> Leave the hot trips, non-CPU critical trips and GPUSS passive cooling
>> map unchanged.
>>
> 
> Why? How the hot trips relate to the problem that you're describing
> above?

will drop this.

> 
> 
> Please describe the problem in terms of how thermal mitigation is
> expected to work across firmware, Linux, and hardware - not in terms of
> "let's move numbers around so they don't overlap".

thanks Bjorn for review, will send the new version.

> 
> Thanks,
> Bjorn
> 
>> Signed-off-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
>> ---
>> Changes in v2:
>> - Move critical support at 118. (Abel)
>> - Link to v1: https://lore.kernel.org/r/20260924-shikra_crit_trip-v1-1-730c48fa998e@oss.qualcomm.com
>> ---
>>   arch/arm64/boot/dts/qcom/shikra.dtsi | 14 +++++++-------
>>   1 file changed, 7 insertions(+), 7 deletions(-)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/shikra.dtsi b/arch/arm64/boot/dts/qcom/shikra.dtsi
>> index c1f06f692f66..c4e1b78e2673 100644
>> --- a/arch/arm64/boot/dts/qcom/shikra.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/shikra.dtsi
>> @@ -3756,7 +3756,7 @@ trip-point0 {
>>   				};
>>   
>>   				cpu00-critical {
>> -					temperature = <115000>;
>> +					temperature = <118000>;
>>   					hysteresis = <0>;
>>   					type = "critical";
>>   				};
>> @@ -3774,7 +3774,7 @@ trip-point0 {
>>   				};
>>   
>>   				cpu01-critical {
>> -					temperature = <115000>;
>> +					temperature = <118000>;
>>   					hysteresis = <0>;
>>   					type = "critical";
>>   				};
>> @@ -3792,7 +3792,7 @@ trip-point0 {
>>   				};
>>   
>>   				cpu10-critical {
>> -					temperature = <115000>;
>> +					temperature = <118000>;
>>   					hysteresis = <0>;
>>   					type = "critical";
>>   				};
>> @@ -3810,7 +3810,7 @@ trip-point0 {
>>   				};
>>   
>>   				cpu11-critical {
>> -					temperature = <115000>;
>> +					temperature = <118000>;
>>   					hysteresis = <0>;
>>   					type = "critical";
>>   				};
>> @@ -3828,7 +3828,7 @@ trip-point0 {
>>   				};
>>   
>>   				cpuss0-critical {
>> -					temperature = <115000>;
>> +					temperature = <118000>;
>>   					hysteresis = <0>;
>>   					type = "critical";
>>   				};
>> @@ -3968,7 +3968,7 @@ trip-point0 {
>>   				};
>>   
>>   				cpu02-critical {
>> -					temperature = <115000>;
>> +					temperature = <118000>;
>>   					hysteresis = <0>;
>>   					type = "critical";
>>   				};
>> @@ -3986,7 +3986,7 @@ trip-point0 {
>>   				};
>>   
>>   				cpuss1-critical {
>> -					temperature = <115000>;
>> +					temperature = <118000>;
>>   					hysteresis = <0>;
>>   					type = "critical";
>>   				};
>>
>> ---
>> base-commit: 3d7783543c2646af69ad65825e810060494bea21
>> change-id: 20260924-shikra_crit_trip-7a11bbb66b71
>>
>> Best regards,
>> -- 
>> Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
>>

