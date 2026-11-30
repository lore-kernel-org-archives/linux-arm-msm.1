Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041791;
	b=F7mzXoHloECjxayglijoTQ4akc450s/dnkC7QpVpf3J/Av9O/oDIM7e6GSoyv/D9zJQC
	 LfBYq0DMi9CElLM4V0R9Pq1dPSq1bkZAU93kfXxjfudIzgHYwqoW+QY62czG6RIYK/x5c
	 pPZicGjfEf1utb/xsDLPRO8h5x/9d9CStfcz20ypwtz4zoGUpTiENI9ke6fxlKzQxxdCC
	 WMRdub5e7ZA7bqu/cbRd/8Ypv522PulFtF0ckSXKBBY9tBJCHESPxqQt3BoQfYy7gsqYc
	 h5nqs8tkzGktVtP7+2bvKi9n7KAqZzPU2lnMJTNlNYhqR4XUxNpvZcWOzERppTt9SMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041791;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=a104owN33FSJigvdIY9sL5NCO7pvpOJzg+0k4OzKY04=;
	b=j6ktUz9kel7I/KODFdtZoSJdgOx6R9xvF3wTbOr1mAaviWTMT+C22HKGEtwchGLnHz1U
	 +Nj0Ganzuo7zT2KYMVRTEQRhRgO/0qfgpeMs4X5630f/awCbKXwAYW2drheKKB5JsTKHz
	 aLJHVDj3hPl8IpWiIv9T5E38uGpRP0mAaVOF9wFe+99yLlOeMm2a5eUC7jMJ4leDuJsNm
	 Vs1Eb2mrHw8fCaWLZ0bhiR/6WnY2bg37l+e4KoSoN2/z6fDSGrG9be397LEghHiYxgYS1
	 kgM2jYgOeVykE+3hR4y+8G+aXQpfAfAU1E6WmK6m+PoGWksqQGNOtBhNr8LhPR4L7LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iEVIc+N6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OTcirGW6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E382606A685
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:29:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E382606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iEVIc+N6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OTcirGW6
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUA3bEe1431330
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:29:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	a104owN33FSJigvdIY9sL5NCO7pvpOJzg+0k4OzKY04=; b=iEVIc+N6hPG4GjvB
	CR7grvdtSHje1JzptDFNPdPCOipo9oD5MXf5u5xFXyxzS8rBayAUFOwE4RT8t50F
	Y3quGShRODPPn6GebIpIovoSAxz6v4mEEvyGKZr8yQYlmAl9TarXl4U5t/MHD3VZ
	i3OW1d424f41dFzmhFDvJ4uzupOavt2jUd6vYoG0h4Dy81m3esaX1RqERLoOriNg
	J6QMzU/oFLA+xGUROTHxF1mKBWlJa+ulwh+qn6rg/L/5jv0Yd0py100kzr8X0ihP
	pRRPxb2RqnT2Zc0u4ABu7EtQXWGfwV54GUiMwgkPc+zTb/bkxdZp/QMPJQnFH6E8
	++TGtQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972drhkv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:29:50 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b410059690so2070171a91.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 04:29:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796041790; x=1796646590; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a104owN33FSJigvdIY9sL5NCO7pvpOJzg+0k4OzKY04=;
        b=OTcirGW6ilfs37aJGrhluvB6fGShlZJIB1lXhOwG2gWpPBsUcOIAQqvOAbRZli7RZx
         qSPQKxRGtctwgXth3XpQrAgkxFj/BVHXMoxUaenGA1hsp2aM5BZ/Y+apJxVaKn/KMyxQ
         n4dbTGBTIYjv/yX8hIC7k1pUWh0mwZYqAmrjPdBWa75C0G60BCytDHao3FPpT6arxwC+
         UTQ9phIZwiP5lnfCKj8J8PvodiZqVf/4+kT848DvYSmjFRNCZod7ffb1Q9ECsCwbA3ZO
         OpJA1yyYBAYIqDe/X3tVyDwOojUkryzYtw6mQN5dpzKji+6UDkFX4E7wB+c9Sw1Tk7Iv
         ZQiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796041790; x=1796646590;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a104owN33FSJigvdIY9sL5NCO7pvpOJzg+0k4OzKY04=;
        b=JPHRUI1ky0g+Rj7wL/HJ5jT75EikdmoErvWVtuNaEb5DBhY01cWdvfBrHrI6LKnPEv
         8dTj+R7UjCtrgn++UnkpFJ0bmPCMYcsK7aMRKOCCU0GyfuPqEbyqYH517pKri0+QitwQ
         9oZNl/GIzETnI+n8G1siiJT/b36klEAddJmPZ3rsaQMlwuCeOL4XVzBJfN14YhAHmEue
         tIdqvbVmbeBYuLvZcL/FharCCRYqc5VR0E9FcAhEtYkSP43HGDfqfsqYeaE5V1v1MsMF
         PBLynzS5uC1H1GLiLbVJDSBNKvqIEu+cOMr5WNKV+egY1SAaeiRYpFPB5XSWgW8bgSHj
         EVvw==
X-Forwarded-Encrypted: i=1; AL+hErEkjiFnzcP9F5uMQEf0XDpOy+BOFvarCr4S2EC6UTNaTUSbSfy+ISkRn1RUej3lexvia4YvaTgiSn3WTno3@vger.kernel.org
X-Gm-Message-State: APuU4Z8ILC4qKrOzQ92qzkVKe/hcybuHONTXl2ZpUVK03YJlaWx4GEQ2
	q2doRLfYy+QMqDBkmGDNgoz10e/1wqBIFjARVO2G9IedqEHfa4QOFvKsUnQoQ8gO1gvIrvkwQLi
	Vp+l4Lk4P8G2KY+KHKSEsmhUyCPsvVd3IL3zMDHFrT4fsSg6LYlX6AvjYH8oF6xEaen+E
X-Gm-Gg: AZFdTZfv7dFe7TTZmzvif223cRs9coCggYFXiu4WC+bO65e9MwbzdiCF2+vNPB6jJkM
	WyKkwryCaeux3RdcgLnB/uoNuzg1M22A4ruRcTATH5rKlZ0Tu7cwqYdXPb7MSSJaaQ/39yQKBg4
	3bQJxLQOldsReOrQHxAen0XNZFM+4qLH3GBbE41HVpCLLHqC0ZmCa+eOWHeuVBXlTMYRDLfQZ/T
	+mIF3jRYMX+ynwghG86wtXW+m0U4ROPfgI8dgTstbEvyNkXEotyMEmH7p0Es4i0y5Pvx0WZJyTq
	s8BMlk3zxFaqUXhrRq6L1iEW6yw/6+rl4h9nKxxi9vKMac29TiOvLUHTYwYniKz+2n0DFWrrDoG
	o7S7mMFCINPP/dEru5ig3qj3lJ58FH9IzHlmzTG0lk1OMEEVuccf7oOdhD3+6AMihzCpvlk0Qsm
	344F8R
X-Received: by 2002:a17:90b:48c9:b0:3b5:4208:81f5 with SMTP id 98e67ed59e1d1-3b542088567mr15390718a91.3.1796041789807;
        Mon, 30 Nov 2026 04:29:49 -0800 (PST)
X-Received: by 2002:a17:90b:48c9:b0:3b5:4208:81f5 with SMTP id 98e67ed59e1d1-3b542088567mr15390688a91.3.1796041789350;
        Mon, 30 Nov 2026 04:29:49 -0800 (PST)
Received: from [10.217.216.194] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad92c07sm53237682a91.13.2026.11.30.04.29.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:29:48 -0800 (PST)
Message-ID: <1fd73960-577d-4a79-9666-05175997237e@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:59:40 +0530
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
Subject: Re: [PATCH v4 2/5] arm64: ras: Add Device Tree frontend
To: Rob Herring <robh@kernel.org>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ruidong Tian <tianruidong@linux.alibaba.com>,
        Tony Luck
 <tony.luck@intel.com>, Borislav Petkov <bp@alien8.de>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Will Deacon <will@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        Peter Zijlstra <peterz@infradead.org>,
        James Morse <james.morse@arm.com>,
        Sudeep Holla <sudeep.holla@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-acpi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-edac@vger.kernel.org,
        Avaneesh Dwivedi <avaneesh.dwivedi@oss.qualcomm.com>
References: <20261118-aest-devicetree-support-v4-0-936587251e8f@oss.qualcomm.com>
 <20261118-aest-devicetree-support-v4-2-936587251e8f@oss.qualcomm.com>
 <20261118192543.GA261024-robh@kernel.org>
Content-Language: en-US
From: Umang Chheda <umang.chheda@oss.qualcomm.com>
In-Reply-To: <20261118192543.GA261024-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: JFQOORh1uo2v4DDZvEx6a-PS_9J4tm5w
X-Proofpoint-GUID: JFQOORh1uo2v4DDZvEx6a-PS_9J4tm5w
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OSBTYWx0ZWRfX4ItD/NfYxuws
 A0SxMDiOMt/FlTo/ZvVNV58Osk18kjzvX0nAwofz6TuSbBRg+Q73whWNYgLhPAqvD6LivzZsqxm
 +Ft9mg+f4p+rpXKyPAJuK4Ht1IVU+z35KJuuag/cbsJY8IzJXb9ztHzLd5OSF4n3HfkygQg4h9q
 3VAr6pIQAhgvplwNsyxEm/Tr0aTa0eJdxDP8wUDVaVdb3GXzmEbNXQnv9VXA/BSh9LHmuOJ7Q29
 KvUuTMLDnTBXZJFrLjsTr1fcOPo+oYBI+kmerv7Lt14RxeUW/Z06XCo5QpGAhaFdw2D3gr4nemQ
 HegOt+bODHwqE5yV+NRtw5bROYwGW1506dgU/9Uu9o1yzdY6zPA8WnY5g08iygYqS8nM+mEP0Zp
 GpjMyS6u5VTsqBPSRWDR4OV+QAzgHGosEf7x79SOl64DWIIkW8aDlC/unzsErcEnRps/pFgSybM
 RD+S2xn6APsz2QTltkw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OSBTYWx0ZWRfXzGTCqUbjtz6/
 yeiT9nLkxkNimENoU4iKvZpWlujJmi4uQTrMqs8epIKnMSYKkNAWlJfiXBiMI9W+eaZJvdf2gWU
 RZVgVqUltBco52VrQgxwxzrwhJkzS28=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0d6c3e cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=-iMsp4SClMSE_NrrK3kA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300049

Hello Rob,

On 11/19/2026 12:55 AM, Rob Herring wrote:
> On Wed, Nov 18, 2026 at 12:48:21AM +0530, Umang Chheda wrote:
>> Add a Device Tree frontend for the ARM64 RAS driver, allowing it
>> to be used on platforms without ACPI firmware.
>>
>> The error sources defined in DT are registered as arm64_ras platform
>> devices at boot. The frontend produces the same software fwnode properties
>> as the ACPI path, so the core driver probes DT and ACPI nodes identically
>> without any firmware-specific knowledge.
>>
>> Signed-off-by: Umang Chheda <umang.chheda@oss.qualcomm.com>
> 
> [...]
> 
>> +	ret = platform_device_add(pdev);
>> +	if (ret)
>> +		goto err_put;
>> +
>> +	pr_debug("registered RAS node %pOF as arm64_ras.%d\n", np, pdev->id);
>> +	return 0;
>> +
>> +err_put:
>> +	platform_device_put(pdev);
>> +	return ret;
>> +}
>> +
>> +static int __init ras_of_init(void)
>> +{
>> +	const struct of_device_id *match;
>> +	struct device_node *np;
>> +	int index = 0, ret;
>> +
>> +	if (!acpi_disabled)
>> +		return 0;
>> +
>> +	for_each_matching_node_and_match(np, ras_of_match, &match) {
>> +		u8 node_type = *(const unsigned long *)match->data;
>> +
>> +		ret = ras_of_init_one_node(np, node_type, index++);
> 
> Why are you rolling your own platform device creation? The DT 
> infrastructure will create devices for you. And likely you are getting 2 
> devices for every node because you are not setting flags on the nodes to 
> prevent that. But setting the flag is not the right thing. Moving all 
> this code to driver probe is the right thing. That probably means some 
> refactoring have a common probe function that the DT and ACPI probe 
> functions can call (assuming there can't just be one common probe).

Thanks for the review. The intent was to reuse the existing ACPI flow,
but I agree this is not the right DT approach.

I'll rework this to use normal DT device population and refactor the
common initialization logic so it can be shared between the ACPI and DT
paths.
 

> 
> Rob

Thanks,
Umang

