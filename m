Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602077;
	b=MtZ7kVPyLFw7KLrD31dTdYJsriuhlydBGzzp8EqKfH7kRW0DNuFTsndPTjOU261GFGVS
	 /UnKDmwgQj3eO4Rif8kqj7PzrGyIs8PwmWqveAOHofTaK+yAUHsNqwxioJGaH6hx0+HQ6
	 Io5me/KK7aotgF9TokyKVHGHIlYL3p9pUaK2VuyTON0PNwYeWO8j8emyZO8z7f7YJPgiy
	 2+tjDtbuTYI7s+dNBd7HQ2bduW3z6RmpPWZuNkhsbwHo+VgV2X1NVLbQX0+kEm5S+WPj1
	 rJ7Ld7G52yWr5HxfdQjBaKFUQ8rtkTTPd3qWq3Sq8nvM3akEB3JppYKF6WcJPEhdz5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602077;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=tKg8sEEFXbDL9XYr6HwQStke/eKb7ieQsWQecW4yCEE=;
	b=zkoHGlPl/P5qb9iERn/4sTbYAuKnZxJtBmDjMuNekv31CQI/OjXr9iV7PFRthPOGXLOQ
	 xuSXJCOHUC7dKBrEOkahOKVdq/p0SHAPPpZXw0j/6LLOCtpNMFCgya1mBDgSv32K8sNux
	 Br1Z9UR7nVyGzdsJ/avaGmzzEC7rAFc3/9ilIx0HOXDeBWQ2IW6CcbU974/CgFjrZnCOo
	 6O4fJUfJpwgogygQ5EkK6fOPWAdJ9RCnyaWSlWV+qWkc40J/hal1WgEL9y9lEkjbtt85J
	 TezBfTCfSl96PsxaWsz86qu0KKXnBJj5rw/qmpys+qs+tGezefEvvv5FdfGpMjaVA3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lyNdZVGV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="UMwM6/iZ";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BCE8606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:54:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BCE8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lyNdZVGV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UMwM6/iZ
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BICbGTV303321
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:54:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tKg8sEEFXbDL9XYr6HwQStke/eKb7ieQsWQecW4yCEE=; b=lyNdZVGVHENftpvo
	pSmO9m7q2qG/pDVF09Fol9ukgEHEvoji8+ANTYEP0Bf0dorrcO0FPLg1bNXp7A0Q
	z9eLzHNTJqVyPMkYEc48upP3Ab23tHhlAAI8M5eTOyeJhj7x15Rn1ZcjeNfomuKN
	2eGyvBJ/GIhzsJ4Ch4lpW31lXcK65bQLrJPtvgck12ei5lmDLvNqk1sVnkgM2nNR
	mard+z05HAWTE327qFymQsqPrvNc1XY478rc/CkXp6KDccRJwigjU37A+3n2i3Pz
	T56w33T4g/ZON3FR+VDgodU1C2h9M4fquE5sCP43sZ1SJ4aDjAdBBQnGuNoK4fg4
	HapztA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn50e0926-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:54:35 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55ece5baa1eso4808601cf.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 05:54:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797602075; x=1798206875; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tKg8sEEFXbDL9XYr6HwQStke/eKb7ieQsWQecW4yCEE=;
        b=UMwM6/iZg10BEuvFgozMflzeziRq+vY9mjYsMefIF7qicwcdjdhh8oVbvwehoB8wM5
         lYm63kO/6Qgi0699tmM6V8mUrU9Ux8HSu9XQfdSrfdURRZiRnswLObIuVHgGG1f9IRFt
         ex7GoawkJxWGqD3P8ALcejRco3+p4w5ma0IQhFyw2p8swKN8zr0iVt8/PtcsEW3/D9IR
         RV89itRL+h4HMjPw8+P71RKQdZ7Ig2ZDDs2oTHI1HENUkRPYZGTWU4IRQeykk9e7dYfw
         jzzAcyX7w4nrI5QjlIiwQFMCjKzePtsqTmSmL/9t3CIArR+bQ0b8KzfKOeDD9ZJcYDTX
         D2dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602075; x=1798206875;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tKg8sEEFXbDL9XYr6HwQStke/eKb7ieQsWQecW4yCEE=;
        b=UyiWbXjiBTqfk9PIGEreQyjwpSnNVXGIxWKTViteIy58ZSSGU0yHfEH6rEIcX179mm
         hVLWe1gLwyJjoZyPD/DJ57V1kAs19RdP/OIFaSfZueq4FcZ7Io2YhBKshoOAZidbOY41
         9wS6pAsOVsx6VVJeoTy5GumQAAIsRNIFOJNwRe4IZpN98w3NapMoqONspo4C5n3jgHzq
         cuaYLi+bw2wbPR5PeH+2sRCsIirQVdr7oirA9BWYA9/tTQy3FaNgwwz4vRhcuM5eciIn
         /B0TiRVCWiFl1mnBnVV4widmdSxWJUob5ACvc9gVEK0z7KfH5P1/MBTiTcOayE/HHQNA
         YjCQ==
X-Gm-Message-State: AB4q+uHM7NRbBzBfMucx6N0+xosDC6f0Xyz4/I4+C4SKEBz0wsMCibFd
	kkaFaSexADa+hg3tr6Od6QyrMuPF6+c0gd4SQopbksHPGZA2x7Eprjq1pRhE/497A9Xczany7OF
	VpveM1XJJ2xwFACxcYBgX8HHWCs4a1yaYGFRXY8p52iWLmTecHYHUSuJaf8b3yL6mTJlJ
X-Gm-Gg: AZFdTZckcUpOSwe2m0REOpwrALmFXhM4RMZHNFIOn7F6vUoWqjP209agHyKXjfQAH5z
	wLM4IliwCd2wjNwqGQK5AcojW8h8q9JOI0Uwu2SENTo+LUPbaFrej7Qt88dRmm3+UQPUYiQ8SsW
	TomcJYeD/zUPVWRH26K0S3XVXdoCpJNRARwCFDbDvWDvSRvc82A+K+mf4S3qS5+xrcOo1KygKaU
	m/waZc4eD6UKqo+uEPaMwgHGrJdEBZ8XDAm7r+dTL4zy6HiwpRRB5E9DASNK1La8Wiu7wDGn8j+
	RG1K9PTCr1nr1z3zJ/8jIaopDJ1ESKfCVdnNlffYtaw71lCXw9n3L8+RvnvAaiQaDgkN/VZIHd/
	ASKE6vJ5XQwZpT5Qb0SCbqhhb6vG+ZbkDSQXJioJv1qTn98INhU92fOxjZCRRb6zCu76xaWEmFe
	A+dlwiXw==
X-Received: by 2002:a05:622a:a38b:b0:55f:142a:f097 with SMTP id d75a77b69052e-560508bc349mr95643061cf.2.1797602074613;
        Fri, 18 Dec 2026 05:54:34 -0800 (PST)
X-Received: by 2002:a05:622a:a38b:b0:55f:142a:f097 with SMTP id d75a77b69052e-560508bc349mr95642481cf.2.1797602073966;
        Fri, 18 Dec 2026 05:54:33 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c583b22cc3asm35995766b.64.2026.12.18.05.54.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:54:33 -0800 (PST)
Message-ID: <4e6e0ff6-796e-4c02-8f34-2bbcb2950780@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:54:30 +0100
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
Subject: Re: [PATCH 1/2] arm64: dts: qcom: x1e78100-lenovo-thinkpad-t14s:
 Describe the PCIe M.2 Key M connector
To: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        manivannan.sadhasivam@oss.qualcomm.com,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261207-pci-m2-glymur-dts-v1-0-adf125da736d@oss.qualcomm.com>
 <20261207-pci-m2-glymur-dts-v1-1-adf125da736d@oss.qualcomm.com>
 <23bf8937-cf75-4ec4-b832-c9a0b9c9e2a2@oss.qualcomm.com>
 <56199c49-136a-4f8b-b65a-f087507bab5d@oss.qualcomm.com>
 <2a5603dc-ca17-434c-a5ac-cfe1c9af5b80@oss.qualcomm.com>
 <c11bed76-1a80-4028-a93b-5a0f892c9028@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <c11bed76-1a80-4028-a93b-5a0f892c9028@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DbaCOftW c=1 sm=1 tr=0 ts=6b253b1b cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=EPYa0j5_KWolbYQkFjYA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: N2Iee9mV_w5R6W-Q4PVArH4J-ZxrmP8v
X-Proofpoint-ORIG-GUID: N2Iee9mV_w5R6W-Q4PVArH4J-ZxrmP8v
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfXysiuehpm6ndf
 lcAel79MQnriaIpyrq2vnQq9yX1Iw1MeZO266iF4iEl7KE7KwmETv+RbungoGeE/0jL6XgYdNfM
 afgrdm1pEZGggffQ+CvFDLRb/m5k9+S+0T5QCHi5eZ5XNJbX5B1mmAtQcayOveNyz9xfyHji91p
 BIsN0mRT7gptGLr8mxGwjvc5LBOk1gV8J47Rfofgbc17OlEXVBagYQ3+HllMqIU0+Tp+ErHxRel
 26hcmyNecZjLEwk8J9+DODPdxD/Usw0YMCxTmq8Y7fFsIV70FueliJYFOQbZ2rL1a6OzOOtkJ7M
 ztJ+akDaQs6kZZRi/Mnlf4TTA3vp/HtrQhi6ePXA6LCa5+zTPHQj3dwDzkLa3eeWBHm77ueOddW
 3lPPRdKNyYqhwKXuoJjh48HjlT/dUZoXGHYzadEFOZdiSAYwldtFYpkHEgOZnC/QaCQO04Cy4pH
 4E/fCneXBmKPA57gfAQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfXzzk31lPMCTJQ
 RtkpygsXGGb2Z3XYF9n5CWyeKHGBZmIiieHe+wt+0NoDDtXS/dJRjXiYul4FMBK80adB/2e8AMJ
 SgE47Vg+yhv0dkmiLCesjKNgvZyB+w4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 phishscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180055

On 12/7/26 7:10 PM, Hans de Goede wrote:
> Hi,
> 
> On 7-Dec-26 16:15, Konrad Dybcio wrote:
>> On 12/7/26 4:15 PM, Hans de Goede wrote:
>>> Hi,
>>>
>>> On 7-Dec-26 16:12, Konrad Dybcio wrote:
>>>> On 12/7/26 3:38 PM, Manivannan Sadhasivam via B4 Relay wrote:
>>>>> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
>>>>>
>>>>> This platform has the PCIe M.2 Mechanical Key M connector to connect the
>>>>> SSDs over the PCIe interface. Hence, describe the connector node and link
>>>>> it with the PCIe 6 Root Port node.
>>>>>
>>>>> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
>>>>> ---
>>>>
>>>> [...]
>>>>
>>>>>  &pcie6a_port0 {
>>>>> +	compatible = "pciclass,0604";
>>>>
>>>> This belongs in the SoC DTSI, PCIe3/4 set it already, but for some
>>>> unknown reason, 5 and 6A don't
>>>
>>> IIRC doing this in the dtsi causes a wifi regression on Abel's
>>> Dell XPS13  ?
>>
>> Huh????
> 
> Setting this compatible changes the pwr-sequencing and without a matching
> M2 DT node this may cause issues.
> 
> IIRC having the compatible inside the dtsi has been confirmed to break
> things by Abel and that is why it is not there.

Sounds like that's only because we only converted some DTs over?

Abel, do you recall more details?

Konrad
