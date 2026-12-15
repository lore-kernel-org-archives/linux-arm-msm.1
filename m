Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346983;
	b=kTjAT9u2Ip+Kpth3wxv8j+DpFA7pGu3fQ39kHM9IUcf5ZGzh35G7T6aeET4aWY4oe6Zg
	 wvRyFOwip+At6XoHFtZw5RqRcnCiJhuyF3+fxDFNCoYwVr8QSfjs/GSiixrnWJRdtJTd5
	 KP5z3+rXmShS9ATKmG4jEL3E90Gee80XRNU1SYdmIzmbguVimYjEZhl3PmovokGZoSwiV
	 aGjgwaEEXO6rZVklgHLqfJY8m4ovRqlDXRrG4tUAG7jlbVEB7jAvanIYFB8GBFU4ybErd
	 y8znuXpXWa4On1t89aCoUkaIN0Nbvnnd6VTIJiGpch14X6dtpECQYqvdLZBQFvkfwWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346983;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nc6dfUphQWtHoj8hBTP9wJ9FOaz8CDhYonZmhnZ2EnA=;
	b=TkYTaN45nl2wArXmSXBdtUcz3gMOyUbC5NMWzgWYHIO3DJ/4Mj2DVvq8JX05V++WIIfb
	 OW+kPRi5b8PoOlzskTabualYUwG/O9IYryok0pexJ1cc7deWY+iuucxAnB2X5o1SLe3T3
	 eO9+OWwTMFcWqfAnff3k6FNRd9M4Larwn150VfcWuyrr3Clvypw4+31inxJ7miSdLYpWj
	 1oyLIMMJVtOFcXi3msTuXit79ZMHt78js4MUidTUZt02Dna2zfBuyDXMRZRBbptc6yb0D
	 Cr66tIfWLPJwskUAkkGGtuTj+CUJUKNw9Ont80FqqBsx1M9UbtD0KBQpERdsm83jlFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j8q5++13;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LO1inTZp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC3B2606A324
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:03:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC3B2606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j8q5++13;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LO1inTZp
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1WlU351423
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:03:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nc6dfUphQWtHoj8hBTP9wJ9FOaz8CDhYonZmhnZ2EnA=; b=j8q5++1379I6sIpi
	rbBm646YYAsIoT4lCZtFtKxK76Fgjj/YN90DYbe14VbuRVBVpXdkeLmZUsQJ9V5Z
	acU1bDaRj8X/5Q+hB7A0H73TKGT2ZnW5DLguwQHa1DXApgR+XbKDkTmDnWVb6klI
	2f3/+maqZ+/ta4NSb0OTrm1Ed204B8PF6nE7FCToOmXubsnj2GXlAwVY95KcAD/f
	L+LCRFCCNDUmbG5sLkt6IkwvIsjJTn7QPhrdQ8V5y75RpoRAbu6HdLXCoxMjVvxq
	0x6sFXy83ihhERq6hVXUK0h0I6FHFzMdzdtbWsTWMTqDaPUREAiGwRFvTXPz53Tf
	WQYhGQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gv04m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:03:02 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e0f756c8d0so744542b3a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:03:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797346982; x=1797951782; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nc6dfUphQWtHoj8hBTP9wJ9FOaz8CDhYonZmhnZ2EnA=;
        b=LO1inTZpBqelyP95lgJJK1F+V6AKdho/pSljc6TlISYUE86ffovWpDcmeBUnOBnvsB
         2YQsaoRsy0LeQbR20ySanAFSumCb1trixN7OULbfhoPQeU0K2RmfAtM4Y4o5M2c+KPGd
         bZZSwcCcQM76sT97PagcYS4jQk0Ke/UzV07TcXWB7uL9Pbg4DHxYmRmNeM1c3c2ERJQ1
         W65jx9kB+zeSU2qpky4k0pZRTThkU2thn1M/b3w1O75HlCEtTzXWRenppiw4BeumC2DG
         g4+NLn0HfGylc9Un0UM4521fTFCsKUUgMcVXIpbNKZxP6HMpENWzB2AsNVB85N3brjCW
         3p9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797346982; x=1797951782;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nc6dfUphQWtHoj8hBTP9wJ9FOaz8CDhYonZmhnZ2EnA=;
        b=lYQYs95BB50aVogJGXi7jb+JRy712amHVz9TwlYeLHrXGS4tN5jotw2xzUFhYOOjv+
         lhqkod2aYQby+hUJBuQNe6mAoytmT+CCQZ5l+zDcDoTQv46m2Eoav0SVxON/BT8vpkhR
         Yzx2HBh6+FHJfXjaZKPDxusgfl+VpCnxNZFJhvMEJQdnqymQ6qjbaf+A6GMoVFJT+KbT
         76Q0+CRGtEYkKHuRaUfFUmmZCttaD0YWqRD03xJBtkMS6znZzxgXrd+PJnhluWfbkoVE
         Eo+9AYHi2gx4CNo5BOT3QwsdCyG5Is1XhRgDqu8g9XsJ7UKDmCggbqnZTiN1j/A6xola
         TWJg==
X-Forwarded-Encrypted: i=1; AL+hErExrwmf46q59zfcc38RtPGhulrEMHvAseJVUG34AlPwJLwV7nxOad90RN7jsSQy/eTHn/CgC+SjsFBe3yJp@vger.kernel.org
X-Gm-Message-State: AB4q+uGcC+OA+w2WcaynaDXhbI0+h42Nn9tIntHeQSL5Gft1U4xXoH6L
	j3ibOop0sQa23YYQc6Y03nLvNtOZvGkgHFdTywEn1wbxBjB93SOR9NOyFz1Khm7H/1G4XcfrN1S
	p4knc+kmzRznglF1V6crDqZpFWzUWHQ2spGZ9YomGiLMiD5k+POCifnYonyHgAVSQa4Yc
X-Gm-Gg: AZFdTZcv7z+WzQBEf9BZH0U9Y1+rb20aaalRgLOa6Yh3FuMHbFwcB5VYdiNPGPw4Hr3
	6HM0b4Q0oSWBNJ+371iFM03oD0ux03+pGfEIH0jQgIkhPvgCMldgtuumWDZo98ErEHlr2IhG46w
	oS12RXzynrqFR2ZseV4WC2lSvDLAun7F8kQSi9xMDasrj9VNP1SiZX9ygum7UaghmjZlXoLP+9C
	sLFNVR+ly4f4Y5A/TW1WGPYz07fYBY0+lKsO3wafkNfVjcR04A8J6hnLdV2JBZxaA7lGQiPdDef
	pLr8QL0+FXZL9W9B88c9W2MVm2qpHk4g62dgBIw4pU5ysbYZxG75SI6a0rin8rGUVZD1J9Y7EZi
	rlbXar1lsh3ElDAXCIc6hZJny6UdbjCTY+v1jyras3ox6wHa+iSGiBrw+4mrBrI2qSWQDfwRgW7
	/wnb5vZQ==
X-Received: by 2002:a05:6a00:1d8e:b0:8b7:a925:6f with SMTP id d2e1a72fcca58-8ef3c886104mr1743280b3a.15.1797346979563;
        Tue, 15 Dec 2026 07:02:59 -0800 (PST)
X-Received: by 2002:a05:6a00:1d8e:b0:8b7:a925:6f with SMTP id d2e1a72fcca58-8ef3c886104mr1743163b3a.15.1797346977111;
        Tue, 15 Dec 2026 07:02:57 -0800 (PST)
Received: from [10.218.37.21] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f03e7d273esm221175b3a.52.2026.12.15.07.02.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:02:56 -0800 (PST)
Message-ID: <029226b5-2df3-4b77-81da-0ee5aefdab3d@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:32:51 +0530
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
To: Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
 <ob3igj6zwau4ktbae5sdmxb5b4rx73bdhbafevaeovfd5vs6tc@e7npn6muwroh>
Content-Language: en-US
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
In-Reply-To: <ob3igj6zwau4ktbae5sdmxb5b4rx73bdhbafevaeovfd5vs6tc@e7npn6muwroh>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfXwLdnwVEYR7OP
 5T1EafYScpK9KrsZae28Nfehh6kM0XQFbFDKe7nCvtDC3yHXEuPAGTl8TVyY9K6ukHTFbtSl7Or
 miYV4gTtSLVSoCwEnCxa+pCmlS1RUL4=
X-Proofpoint-ORIG-GUID: 9N-mJQSJjAzPMQXgEeZlvNDvdLFI7tjv
X-Proofpoint-GUID: 9N-mJQSJjAzPMQXgEeZlvNDvdLFI7tjv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfX7EeSEOcLLFFT
 vbBAy0VfbXpCkGGv25Np4QZeqALMLG9cg0+iBRCSDCFjFXxeod0tOzclNT2MSqUfyReCRClNpW1
 ECDFO04KSA5LCxToBpMmRZCD2VyO2LVNCilZ306uieACVDN4b0tK8X445dk9e7UVYDGDqvaEWwu
 auG0LlQ9EsK9UZC5zv8NEh4EY2p3nUyQU8T4YcStgUx2f5mwWiy9evc3hUabWhRMdMHEHN5vHlE
 Wv9dbJRTeq0M5l8gDMWxa5Q64/dEYWKysEWZCcm4vAsKlZeBdiBLXwETVzURFmPtM/polZya7AU
 WgONINss9qCM7DyOgALNDz39Qj6CwdQYf7LybNvQayCFKkx4BLkGsz/8T3Q94SdD49T48mlqe+W
 l0l4cgpaVGXZ5zx74QiCYPC2kdjB0RKDC1/0rE86OYz6aE2mMVfIKKHmVmDfMwhVRaWROmex7Ek
 taPqtO6XrpARCd8jKMg==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b2156a6 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=KEZy3PHDGEmtLbLSZy4A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150059

Hi Abel,


On 12/14/2026 6:20 PM, Abel Vesa wrote:
> On 26-12-11 19:48:46, Manaf Meethalavalappu Pallikunhi wrote:
>> This patch series introduces support for Qualcomm's SPEL (SoC Power
>> and Electrical Limits) hardware, which provides power monitoring and
>> limiting capabilities for various power domains in Qualcomm SoCs.
>>
>> The SPEL hardware enables:
>> - Real-time energy consumption monitoring across multiple power domains
>> - Hardware-enforced power limits with configurable time windows
>> - Support for up to 4 power limits (PL1-PL4) per domain
>> - Hierarchical power domain organization (SYS -> SOC -> subsystems)
>>
>> The driver integrates with the Linux powercap framework, exposing SPEL
>> capabilities through standard sysfs interfaces. This allows userspace
>> applications and thermal management daemons to monitor energy consumption
>> and configure power limits for optimal power/performance balance.
>>
>> This series is based on top of the powercap hierarchy patchset [1], which
>> is already part of linux-next.
>>
>> [1] https://lore.kernel.org/all/cover.1793666444.git.daniel.lezcano@oss.qualcomm.com
>>
>> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
> 
> Tested on Lenovo ThinkPad T14s Gen 7 (X2 Elite, Mahua, 22A8S0070W), v7.4-rc6 based, SPEL as
> module. All 13 zones register and read fine; cl2/nsp/mdm/dgpu read 0 as expected on Mahua.
> 
> Same wlan observation as Troels/Daniel, idle, Wi-Fi associated @5.5 GHz (10x 1 s averages):
> 
> ┌──────┬───────┬─────────┐
> │      │ AC    │ battery │
> ├──────┼───────┼─────────┤
> │ sys  │ 9.7 W │ 6.7 W   │
> ├──────┼───────┼─────────┤
> │ soc  │ 2.2 W │ 1.4 W   │
> ├──────┼───────┼─────────┤
> │ wlan │ 5.0 W │ 3.4 W   │
> └──────┴───────┴─────────┘
> 
> On battery, qcom-battmgr power_now reports 5.8–6.1 W for the whole laptop (display included),
> which is less than SPEL's sys alone, so the wlan (and sys) energy looks overestimated rather
> than real WCN785x consumption.
> 
> Also: max_energy_range_uj reads -1 on all zones, and reading wlan's constraint_0_power_limit_uw
> returns -ENODATA.

Thanks for testing it, looks like these issues are in older version of 
series. It is already fixed in V5.

Thanks,
Manaf

> 
> Tested-by: Abel Vesa abel.vesa@oss.qualcomm.com # ThinkPad T14s Gen 7

