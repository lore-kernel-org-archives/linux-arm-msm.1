Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997981;
	b=R98ImyaXA5tu8O/7+yF5sab026HfGlp+wT+CRdc7NHwQYYNdhJxJiPnVbuvbvFHwBnCa
	 wdusqVr9siz+BLWOIswZ7SpukjSds1n1YpM+q2XbQ4Gy+zffP5rOfnJQ8ks6wPeX7/ZFz
	 dDu/e1IKpep/PU2Oa0giv23bdSt0H4rcksgzPsmiIRMBcgg9M40cfR+IsTnOHLEuXnMtE
	 K9s99CoS4pp3l7a6i57L1ggDmMOpyFbsUjF6ok7hIn/YnF8LWkXtiBQ2Uu8cFPA25aGLV
	 zUuLpW4tRKSX78ob1xz5lVSmg0zGx4wiM2lNdM7i8i/YPGDJRfIUnTbq94nrWzxZniA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997981;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NydUmxBClrjesmvY1fZt3nk6hzQflPvA8XCdGfVVBTA=;
	b=qbXNAc5ywYPRpCu8P+kl04nHRGLwrjlSn+tPrQKbgLBU6oxOVA1/rxb+XX9B00ALWjTl
	 TzAWXbxj8I1aKi4IRw7q5m2JVV2ilmQiYaRDtMEvv/OW2QV/+l84AGa+cjsjqra+qLnJC
	 76JVjID8Ofqw2Q2PCxClgTQqJfR8MRJTf3j0sbgaz/+Es5nV5GjTbAdMO8oZM2AsVXm5u
	 NBXekOo/l+q3NeS7m7OppAVmbeZYQ9Ne+ASA4lZhp3vThuY+d1mIUpVL1lpQEQfBCLEJ6
	 wnyNLIPtmYpxkSSJtvXNKDF2TwsDbqHi+aLCyKYRP3Mjpu3LE+Cqy7Wx6g9VkqWZdag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XOE43qOW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gTGFuWUM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7499A606A330
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:06:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7499A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XOE43qOW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gTGFuWUM
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p61t1483871
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:06:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NydUmxBClrjesmvY1fZt3nk6hzQflPvA8XCdGfVVBTA=; b=XOE43qOWSY2260nH
	nvF+P8U0oSDIzlNeJ8DKHb2OyeOHzA56AqnU68r3GToYriw4EXs4cKHNb20Z5KqY
	JFrrfOaG8OH5qXwMcZDl4WBbsHHN0dj2xe8/fSfFyZ//Lq967yu+n02hQUaH9LDp
	ANTcnlNCiZ4kouF1uIRxpUo43pUxZZ11j+DHSTpCaJDkIe8PfJ7WMXT15O9P0hPh
	nVKlLsmVbPwFe8shBG5rmMLq0/D5UiirqKz5yITmvZfrPL0iFwV+j0syqluc1VKV
	AGjQj6Zj/JccJAkC6StAZQV6kqq1OHk1JEN+EwYiaYuFc4e1KQk2Au0rFSB6LXyM
	0R/GJQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukhj7s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:06:19 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b427e5a37dso936017a91.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:06:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796997978; x=1797602778; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NydUmxBClrjesmvY1fZt3nk6hzQflPvA8XCdGfVVBTA=;
        b=gTGFuWUMNoGzFVXP2m9/3573BhoKzVMx7Gc95YSRCY+ipYvSpXBcs8R0FlhVDxgQlV
         Y2PILhiKLQT8JHKN/QjCSc+9eDliHFdh07g+I6tOW/Tx7g6kLl5pq8etQ6H3BtxqWXPx
         aKEgfUS+wB/kY3cRQuvfkPg4l0amIlg28JhV+FD/Rkhw8uQEVJrixhaOQTWBtLJM0w8a
         kUGjp5T4lgwYrm7eA1TAu+G5T5llfEipPPFplKkM/hWCG0n2bmz2ztPmyGaLt5E4sVDh
         0U7Iw/U9AgreEaBKpTROvQeB86qXBU3LWPWClKAyyns7CYF8f5Tt+4q1B1GK/qy/t8Uo
         5dHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997978; x=1797602778;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NydUmxBClrjesmvY1fZt3nk6hzQflPvA8XCdGfVVBTA=;
        b=gVVAi0XkRomou4cpJxQbR15YKJbx3cVxNes7lMz47+v4jq+cbUIVa6hCH8RAyQSwVk
         Car0C1WPzznn1NW2R0HBk77g0pA4FsA1XIieyCsW2gCtctBg9gzZ4Cj/N3fJJb0JtmsB
         HE7p3k+/dbPYLp7c+h+eGqY16pKbYlRlnW3pYgthdt5sHPmpWmouRp4H+bAYsRwU46ed
         Q2vGlllKx7CqqgJ9Vq514jcqjS952auPWCh5feIbFUNl1Jj9VIec7VN42C7LEzM+0iiu
         E003zw/FNiQRSE/kDh8314rg+9Gy5hyE0Abysw7QKfWKBC61DRQUSqePqmkHmY3xefH5
         Dtyw==
X-Gm-Message-State: AB4q+uGDKptOwOTwAFGAaPdZZI0HoyUHQT75P97mWhw7VMzW1ZOkZvHQ
	GBAUCiSp5oxsZDujq3/OhduQ0kykuYvYb5/a0PAGivrL+UmZPUhNm9uSi1kjkDtjBposcg4KXk5
	r/1C4TQQ9m4Y+zYk3wOLJlUp1S2ECvBY49MgtvPU55sTVmVxiq9Aydta5/+TWJmLxySVXShrc5c
	En
X-Gm-Gg: AZFdTZcJzOaCLGBSNb110yNV7sTM+iNojKgjuP37DIej4FgadPT8ralTy4lq1wxonPW
	Met7Y8PPB1YEaYp/ghXhatsEU38IetxGvMNJKQ6YtfRuNtDNq1Sn9eKhIj53e6EP1HTNc8ThJjp
	QnAHPfKgdd7H3LKINf4dXgIeWN1loAeQX+6Up8NN0NHaX5xhEeEZXnMegyJ+1g90MM2WG+GSgJj
	gPZ7dh8weIiTmXo0yZsbcVH4j9YUl17qCDX6rrMD8kglgk8gcjYyegDmwVWxAGwGidFFcQ4SUzl
	4rJ8OLmSZNGDSGA9HxF6JZy16pmr/hTux9q2lahIJyvPFHsz5u7lXi20dAzpnIFPEA6nqmzWtyY
	oUA3P2MkgLLpUZ7y+blFMqASrXSI37L/CUa4fRo8PCU210AJFWYPYDYp9yyXsT+1D6Yng625tP6
	6fADxky+E=
X-Received: by 2002:a17:90b:1dc6:b0:3ac:9d26:5532 with SMTP id 98e67ed59e1d1-3b8ba1c35dbmr2268346a91.3.1796997978272;
        Fri, 11 Dec 2026 06:06:18 -0800 (PST)
X-Received: by 2002:a17:90b:1dc6:b0:3ac:9d26:5532 with SMTP id 98e67ed59e1d1-3b8ba1c35dbmr2268301a91.3.1796997977590;
        Fri, 11 Dec 2026 06:06:17 -0800 (PST)
Received: from [10.92.195.53] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf339f31sm3974413a91.1.2026.12.11.06.06.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:06:17 -0800 (PST)
Message-ID: <b8e7b590-1a9e-4f50-84f3-62565b7d3af0@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 19:36:12 +0530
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
Subject: Re: [PATCH v4 2/3] powercap: qcom: Add SPEL powercap driver
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
References: <20261206-qcom_spel_driver_upstream-v4-0-168697736e95@oss.qualcomm.com>
 <20261206-qcom_spel_driver_upstream-v4-2-168697736e95@oss.qualcomm.com>
 <affd5f0a-bac8-43dc-b2cf-a645aa606552@oss.qualcomm.com>
Content-Language: en-US
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
In-Reply-To: <affd5f0a-bac8-43dc-b2cf-a645aa606552@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: PasE4_-p7xutchsQsTSilh2AobC979Hb
X-Proofpoint-ORIG-GUID: PasE4_-p7xutchsQsTSilh2AobC979Hb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX+8Zv7y5dL83e
 uX6YRw/cWPEY/nzwMDdHEX/iLX0JWJEIu/QHOh+xd3s0hSDbwVUkv4S+p++pONOWF2O/HhRIUL4
 yIHIZsWuviTMIS6hIyh0ARZaVkuJd9cVVyIwEo42IbbrBu83za4KmHhlGtfePfMe2QKEqugLWyx
 ZKWO/yBB5iQjbbhJ7OlE8XTapPqGvFhNWrUojb1fkcZhxOZADkppVxv0QyX9SokozeyG0V5wgCD
 xB2/RQfhhc3ecOHCW9NLgEJqfGyzY7tPU0BY1OultL7o0QPwHpXh2i7k3QrsEnp+dW45muJD7hf
 dmM2ilThDAQn6KFu+TjpXF3Fxm/PjLEba7iI8yvHqsitkgnn3ljjC4POe2riVApBI1dTbP0PcWX
 66lPcAbOB2lfycYchlAMOuCIZ0FRVxm/CfQqF4HOzFfzARQocG1G+fodsaEoG6zdnaO54UvxvWR
 LGId4Ytn8ce3Bb0W/tw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX2ij/og8voLf6
 4uxrmMgAnnWAMu6wJsXVhhnWnwN9WcUVZX4LoX6KnQ4soXIGo2c3PgI0dLe4WCJ4Wcw1odDQJYU
 umgHCZjz8Sw3607yNArMmfvikwMlkfg=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1c035b cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=4ySCbDD2GaTZIS15sFEA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

Hi Konrad,

On 12/9/2026 3:55 PM, Konrad Dybcio wrote:
> On 12/6/26 12:56 PM, Manaf Meethalavalappu Pallikunhi wrote:
>> The Qualcomm SoC Power and Electrical Limits (SPEL) provides hardware
>> based power monitoring and limiting capabilities for various power
>> domains including System, SoC, CPU clusters, GPU, and various other
>> subsystems.
>>
>> The driver integrates with the Linux powercap framework, exposing SPEL
>> capabilities through powercap sysfs interfaces.
>>
>> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
>> ---
> 
> Sashiko has a number of comments
> 
> https://sashiko.dev/#/patchset/20261206-qcom_spel_driver_upstream-v4-2-168697736e95@oss.qualcomm.com
> 
> [...]
>> +static void spel_system_pm_freeze(struct spel_system *sp)
>> +{
>> +	for (size_t i = 0; i < sp->hierarchy->nr_nodes; i++) {
>> +		struct powercap_zone *zone = sp->hierarchy->nodes[i].zone;
>> +
>> +		if (zone)
>> +			spel_domain_pm_freeze(power_zone_to_spel_domain(zone));
>> +	}
>> +}
>> +
>> +static void spel_system_pm_restore(struct spel_system *sp)
>> +{
>> +	for (size_t i = 0; i < sp->hierarchy->nr_nodes; i++) {
>> +		struct powercap_zone *zone = sp->hierarchy->nodes[i].zone;
>> +
>> +		if (zone)
>> +			spel_domain_pm_restore(power_zone_to_spel_domain(zone));
>> +	}
>> +}
>> +
>> +static int spel_pm_freeze(struct device *dev)
>> +{
>> +	spel_system_pm_freeze(dev_get_drvdata(dev));
> 
> ??? please don't create single-use functions
> 

ACK

Thanks,
Manaf

> But more importantly, you had a driver that was stuck in review
> for a year, and you decided to increase the scope of it for no good
> reason, only delaying it further.. I don't think we want hibernation
> support until we get our feet under us
> 
> Konrad

