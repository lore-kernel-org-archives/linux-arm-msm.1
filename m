Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798716558;
	b=ngbgAFK5O7IircKHxDDluTEzj+kIi6lVcOzOeb1pWd6QnRbLGT5HlQMYrIX59LzxYW50
	 z2fL0G0NuKyMDklsPrTsQPb/NTiRc1Ug71ICsfuwAuNk+XxG0gBiW/ATKeqBO7YJBj4H9
	 5LCogz4TrP17da5a1s9TJa1aTJRvzJpBUgQYx6m/pNTPRQrnlpUpknCbL3BRoOkxQ3VxO
	 MbuvplWSeJYAr4dCerTJlSXXq1wygr67J5k9DAX5ro5jIMWkQgA1zm8HHsROBOU9SwUEq
	 pKRVewcKCbHLP10MghDuTvmyxmGZpIU4plyuXhFy/1IyIb6kF6VQPgOdiRTDM9I4cVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798716558;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BuhXZlQfZNgB5utWxMXqe/UFcM5Mm94goP+tjBzoKPU=;
	b=hAu7Y2OogmLHDd407DbOpm2Shb9KlJWtlkLr4qIx7EknlF77CXK60WRAfnQu8eSVmLkm
	 E1KGSocRVerGkjCN4DAKjUM7OrNuzSnZveZg2VqUmePRNA/tzftcm8Kr7UKATQAxPnGZW
	 kHb07hDjRI8ZLSN+orbBhQOe+9loHT5/MMmvgRvijdWEAVuM7dSBx8o/yGZs182hHxkrF
	 4KNJWLJYzLlcwEhtvp8JKSJh/vZYt9ATrtBqgwxp+mKZB/DcxEZae5ak4MRqcmHOJfa15
	 NO0CPrR4xiPEQvAYpDyvQkoBX6j4uaCUXi7FcHj/2mC4WWi/5+fscvksC1zsEOh1Xjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Uh28Ti7s;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eqluu0Fj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D0F6606A686
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 11:29:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D0F6606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Uh28Ti7s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eqluu0Fj
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVAtUDF3481498
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 11:29:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BuhXZlQfZNgB5utWxMXqe/UFcM5Mm94goP+tjBzoKPU=; b=Uh28Ti7sL7nggKjy
	qT+uUEnMjr3SFISdPIvcnkwHPEs+jKROloTOrtvrwJn8VJRJ8PVZNH0w7DKF806t
	z1i/EpADwV7iBQDkIAHOvlTEMXPoWvdAGlvQ5Symdv7cR4EO7x7VcSFVIbxDIXRo
	ZctLgeNjdYdZ2VPMz/A4gOamKdPmKEYj9fK/JyWgnkCkiwaKeHBQ3F7J7xrT7D+U
	Z1yzuBq/RHddGcQreg6aNLqpcGeBBWSEBvkrDpsICJRoNY+uxpYBuvnIZjvBhDhI
	XvZvwtXqqW/jACbAx0HZNWcrEHxYheec7aQZpUa1wir5kLmXC8HLbZGZ8OcHuluP
	hNYsRQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvmawn9gk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 11:29:16 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bbb34bd09aso8615299a91.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 03:29:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798716555; x=1799321355; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BuhXZlQfZNgB5utWxMXqe/UFcM5Mm94goP+tjBzoKPU=;
        b=eqluu0FjMX/syfn1YaZYYvajN0sdhQXlbQZ9GzlWK3qTAM0wtaw0yoJepRH+a6vP9X
         RW+209UOoto0oQQcfMe9FQRjpt7DBZ+PWjmmMUdnvzF4zFPvEreQ/5X5q7iID8pNcuKb
         wHw93qCS2Hk3hmZ+UvUoqnlYKyS1gQwZeF2Tj9JDxAr7l9J8ronsokCzRsbUaw6oTi65
         xU5f0zJjsLzimmPKwKJDfOq+6N2COWULi/NsEcNifTEAXKozISMa/DV0gj42HKnoSUYw
         Ts1c+rY/S5bcGJ5c7cMpCMl4yddq6M4dUoUbxNUyN0fiB1Y/iNh58y4lVnItv361CsmN
         TNzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798716555; x=1799321355;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BuhXZlQfZNgB5utWxMXqe/UFcM5Mm94goP+tjBzoKPU=;
        b=Xzkw2ZexL/pOoWE7JGxY2yn6WRhdgJuXT3LoDFRuUjeW1ywgIj+hs9hKWomB1nYoF6
         LQvn6YtC7KvM7CqLUToEG9hVcD8C3bLE1jD+tjoPLVwAmrsuG5Wje7sJFAmtRVvjZJXL
         8Y1mfZJQr55wHZHA43YWMTgTGKvwpxZX+IDM105V3Xq4C/Y/PTx+wq+eozWK5kLW6dvk
         CK4abZDCuG0jdxGBxelQs5Um+zYodhXEfdeEhVvxDyYhpPwnaFCAqwLiGeNURl5urFDy
         5M5izRF24TvD1we+Ynzx9Fvb6iirx+ZVI3ZueufXnVk2Z8NS3N6mdwkAwwDXsQBMnt3x
         Dwug==
X-Forwarded-Encrypted: i=1; AL+hErE3oVX9ITt8TMfs6pTQU4jbDaqLkQ/BGSiO6t1cBlGBh0Q162yDdHuQgO39pri22avYFid2j6bTbVWYPu7e@vger.kernel.org
X-Gm-Message-State: AB4q+uGQrwkn6h/RfrRzI5vKS951R8ynduJrOwGrUfDhn2e4A3CNA9+z
	BqL1rgAKDW4FimhIqs6y4Z6W+MPzWxSvTk32IaciT2nSWzoiO+jwBL/dgItBb8j2l6K2VPUbtsJ
	E2pGu1Bn1cVDJf3K8KDYhvD6SELidiEJew+5qqKHJUxLorkKa5TLrMQcsO/jmO7xkkgrP
X-Gm-Gg: AZFdTZdwL3GUVI4G+WHSAeWG7peEdpROjI3qM11PnEwSJ3xGdZW243PzruIeVf2zyHU
	Mi4L4/45w7DU7NFN+FOUUYx7EjlfbFHeUJvH3SmImuvs2Skf2rO3cYBBZolD+eZPkzGaitUMV3D
	oZvPYNxziXsduzqqyitD5HGmOYR8+lU+2MV+ZvOijnZqUmU0G2mXUcV/g++e/kVEJbOfnXRv93M
	QCkVyNm6n5g5rl61cEzTkDWbYzsIzFNjdQxd+UG3Zhm8PCEYY58vac0PcX4qZov5MX81dVYWCW9
	nv6o7aof2lekv4s9h6B7YGgzwZOg+EFgWaP/Iv9OwG149fJSZkz5+49qcw0xcFYntKlijLOyyPM
	6jv1sCMhogCYOpjPTH38shA8DtB2RZPQAdmtGdq0XoILRI9OqSeuIzOhSBTpTfIqzTMTDCovJwj
	9nQopgd/v4ldiOoQ==
X-Received: by 2002:a17:90b:2887:b0:3b3:fc1f:a5ba with SMTP id 98e67ed59e1d1-3bbbb6bd52cmr20997035a91.44.1798716555132;
        Thu, 31 Dec 2026 03:29:15 -0800 (PST)
X-Received: by 2002:a17:90b:2887:b0:3b3:fc1f:a5ba with SMTP id 98e67ed59e1d1-3bbbb6bd52cmr20997002a91.44.1798716554558;
        Thu, 31 Dec 2026 03:29:14 -0800 (PST)
Received: from [192.168.1.7] ([106.222.235.116])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4bff4bc34sm2108782a12.3.2026.12.31.03.29.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 03:29:14 -0800 (PST)
Message-ID: <71857dbb-46b7-4259-a376-f3ea5ae5fa20@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 16:59:11 +0530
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
Subject: Re: [PATCH v5 2/6] thermal: add hardware-binning trip-point filtering
 support
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org,
        conor+dt@kernel.org
References: <20261231-thermal_bin-v5-0-215c58f5d3ec@oss.qualcomm.com>
 <20261231-thermal_bin-v5-2-215c58f5d3ec@oss.qualcomm.com>
 <sashiko-outbox-293868@kernel.org>
Content-Language: en-US
From: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-293868@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: oZaCD00v97U-tF8IzhyV16HpwABaiv5r
X-Proofpoint-ORIG-GUID: oZaCD00v97U-tF8IzhyV16HpwABaiv5r
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0NSBTYWx0ZWRfX4IazF6NLFwb8
 aGsLJ1CofihQBO+3J3G9CUzdFQ10aq8iJmI2UtZCYP9+OO49qrbzYiccTJrpbU/8RhXdg7nm9/K
 DnKbkKKpdXzr3JZJnl4cWHd+ksBKe9E=
X-Authority-Analysis: v=2.4 cv=I+/w19gg c=1 sm=1 tr=0 ts=6b363c8c cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=SYo2sVvyZeVuW0nyWEYhkA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=4dmTveXXTCzemcvp1O8A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0NSBTYWx0ZWRfX9QxZqKLYtLQL
 6ogPwZ3MVwSE7xBIEh6v2ZX6oSGCIZlC5AFgsq0t1tmQcuEPNE/70DZnmNJnO8SD7FJ9bk+eLJU
 oWjhPjwk3ycBmK52nVWg+EM6hJ2HmuOvbQ8q5ShfNukPOtd5YSoDjWX2+FCK2QJfVtFQ0CD8HPw
 juH/GUDRFGtsImKjhn1y4Sy2WGpqLxclbjYmFTtr3Us5N4LHDBb4i1cH8Uzmlu8nNspgajuASRh
 x6+pK13loacpcUmcu8eTEuxi5DcD48EAJr2BSJycEIRgCKLt+3F6VQFBf2UCfDAg0cQfoW+YM5C
 pN3OqA+7pkWcCvH9VY6OzGJOmzEDzJStKEDjhye33V4M7p7SM2+7Mmva6Ai53Vo4YuIwEHDFBV8
 Aaozi6g7JRFmGCYEpm9tZfvQScGRLR9XbKRe+myn8dY4whYswrsQCgNvWnI++Ck2GdVdN1p9Z3N
 dwENXVbqufCxIsYjvcw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 phishscore=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310045

On 12/31/2026 4:22 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] thermal: silent fallback and unenforced hw-bin pairing in
>    thermal_of.c
> - [Low] MAINTAINERS: redundant hardware-binning.rst entry under THERMAL

All these are by design.

The silent fallback is by design, an exact bin match takes precedence, 
and temperature is only used as the fallback to preserve backward 
compatibility with older kernels.

The MAINTAINERS F: entry is also intentional. The existing directory 
entry already covers the file, but checkpatch warns “does MAINTAINERS 
need updating?” when a patch adds a file without touching MAINTAINERS, 
so this entry was added to satisfy that warning.

> --
> 
> commit ed48b921ca6237d34d535b7265e2b05246e1e067
> Author: Amit Kucheria <amit.kucheria@oss.qualcomm.com>
> 
> thermal: add hardware-binning trip-point filtering support
> 
> This commit adds thermal OF support for parsing the thermal-hw-bin and
> temperature-bin-millicelsius device tree properties to select per-SKU trip
> temperatures or filter trips during thermal zone registration.
> 
>> diff --git a/MAINTAINERS b/MAINTAINERS
>> index 89e33ec33fda7..05082e2512bee 100644
>> --- a/MAINTAINERS
>> +++ b/MAINTAINERS
>> @@ -28486,6 +28486,7 @@ F:	Documentation/ABI/testing/sysfs-class-thermal
>>   F:	Documentation/admin-guide/thermal/
>>   F:	Documentation/devicetree/bindings/thermal/
>>   F:	Documentation/driver-api/thermal/
>> +F:	Documentation/driver-api/thermal/hardware-binning.rst
> 
> [Severity: Low]
> F: Documentation/driver-api/thermal/ above already covers every file in
> that directory, so this new entry is redundant.
> 
>> diff --git a/drivers/thermal/thermal_of.c b/drivers/thermal/thermal_of.c
>> index 9e96fb1b033e9..8ed0d5654559d 100644
>> --- a/drivers/thermal/thermal_of.c
>> +++ b/drivers/thermal/thermal_of.c
> 
> [ ... ]
> 
>> +static int thermal_of_trip_read_temperature(struct device_node *np,
>> +					    const struct thermal_hw_bin_info *hw,
>> +					    int hw_index, unsigned int ngroups,
>> +					    s32 *temp)
>> +{
>> +	int count_temp;
>> +	u32 utmp;
>> +	s32 t;
>> +
>> +	count_temp = of_property_count_elems_of_size(np,
>> +						     "temperature-bin-millicelsius",
>> +						     sizeof(u32));
>> +
>> +	/* A matched hardware bin takes precedence over the plain property. */
>> +	if (hw && hw_index >= 0 && count_temp >= 0) {
>> +		if (count_temp != (int)ngroups) {
>> +			pr_err("%pOF: temperature-bin-millicelsius count %d does not match thermal-hw-bin group count %u\n",
>> +			       np, count_temp, ngroups);
>> +			return -EINVAL;
>> +		}
>> +
>> +		if (of_property_read_u32_index(np, "temperature-bin-millicelsius",
>> +					       hw_index, &utmp))
>> +			return -EINVAL;
>> +		*temp = (s32)utmp;
>> +
>> +		return 0;
>> +	}
>> +
>> +	/* No bin selected: use the plain property, which is the fallback. */
>> +	if (!of_property_read_s32(np, "temperature", &t)) {
>> +		*temp = t;
>> +		return 0;
>> +	}
> 
> [ ... ]
> 
>>   static int thermal_of_populate_trip(struct device_node *np,
>> -				    struct thermal_trip *trip)
>> +				    struct thermal_trip *trip,
>> +				    const struct thermal_hw_bin_info *hw)
>>   {
>> +	unsigned int ngroups;
>> +	int hw_index;
>>   	u32 hysteresis;
>>   	s32 temperature;
>>   	int ret;
>>   
>> -	ret = of_property_read_s32(np, "temperature", &temperature);
>> -	if (ret < 0) {
>> -		pr_err("missing temperature property\n");
>> +	ret = thermal_of_get_hw_bin_index(np, hw, &hw_index, &ngroups);
>> +	if (ret < 0)
>>   		return ret;
>> +	if (ret > 0 && of_property_present(np, "temperature") &&
>> +	    of_property_present(np, "temperature-bin-millicelsius")) {
>> +		/* No group matched: keep the trip at its fallback temperature. */
>> +		hw_index = -1;
>> +		ret = 0;
>>   	}
>> +	if (ret > 0) {
>> +		pr_debug("%pOF: trip skipped: no thermal-hw-bin match\n", np);
>> +		return ret;
>> +	}
> 
> [Severity: Medium]
> Can a malformed or unpaired temperature-bin-millicelsius property silently
> fall back to temperature here instead of failing with -EINVAL?
> 
> of_property_count_elems_of_size() returns -EINVAL for an absent or
> unaligned property and -ENODATA for an empty one.  Gating the matched-bin
> branch on count_temp >= 0 lets a malformed property fall through to the
> plain temperature fallback and return 0 without an error.
> 
> thermal-zones.yaml and hardware-binning.rst require thermal-hw-bin and
> temperature-bin-millicelsius to be paired, but unpaired properties are
> not rejected: thermal-hw-bin alone skips the trip on mismatch, and
> temperature-bin-millicelsius alone is ignored if temperature is present.
> 
> Resetting hw_index = -1 on a non-matching fallback in
> thermal_of_populate_trip() also bypasses the count_temp != ngroups and
> format checks.
> 
> Documentation/driver-api/thermal/hardware-binning.rst also contradicts
> its own pairing rule in the Platform driver API section by phrasing
> temperature-bin-millicelsius as optional alongside thermal-hw-bin.
> 

