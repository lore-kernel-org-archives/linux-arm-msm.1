Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796301348;
	b=tOsDSrDJRr8KopnGFX32rLBt1Jq7a/Zm9ewngxDE3Psm1C81xwfIPd6g3VS5VFLOdEVz
	 9sje7xi0MOtVh2Mwa6eeafcX+SWSYVCA8gJAiXvdRwn+eqbXGYf/LcrlF8CqR2xxjfjwH
	 9+ZnB18U4OOuqpFduiNP47zzPb2xnbqhbeDjZ/EG+smXn/1uYbPoPujzjqA2E4rHNt6lv
	 Htke+pbKn3ydcPi8ffUiU8/XatbkwVRRcDW699/mvzjJxzUurD1dOq/+9E4oNIqS7+O8R
	 kMI5tsuTFve2JpAU3qu1+TmyJl5dQtUECONvygrD1X220f7AajWKF/uTrqchVx2x4Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301348;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=uGTwJCBNimK+2iN1hCO/no1imIFwwtkHIpnXSf0M7Qc=;
	b=kOaT+dJQn91ebExkWlPLWS3MVvHfqVv6uK6e9wTbUxHkKjHG3IT/w/SgX2JMF1QzSMr0
	 deismpjzK3GnSZM4PGhkU1biB5z7FbF3zJ4KPPktYQiTjp6kokSkAFMN2655nfQJu2u3q
	 vLKp63YXxCp26nxuS3ilBAwMaae8jgp5HnwMJ5QAfc75YuEOB5SRtuzAlgexgPpk3FE6O
	 +4HbfRz0NCywefw3XBIjryhDYbAj0Fmy9YBmPei6NNTVQnfWRMqCKiJQZSYJy0dQQLTCs
	 YLtZ5RQaN70RjzI9ZfKApui2mF1kuRWLJOA2/wblcPP3/dtQhlObiSR0ZqtiiXXRWnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lIgvyMYE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fwIAHH+r;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 590D1606A32C
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 12:35:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 590D1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lIgvyMYE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fwIAHH+r
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGVcd192081
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 12:35:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uGTwJCBNimK+2iN1hCO/no1imIFwwtkHIpnXSf0M7Qc=; b=lIgvyMYEZGYEVJGe
	LMx2bTDT6Yl2IVDc8GmOP+CPqD/Vxvh8oRFd+vxCCf2+p/54joiByPx3ZtuWt0YF
	oKhmXiGkhKdAjR0JSFOnwbESpjV/k5Ij7/Llc7i041aBFqTuokdyzTmBIlz8JrBK
	kBjLYO0xW9Dj47ZCUQ1wgF0q/TQswJJDXp5EISPA72mOkNkf2NlgiDLlVbYVpV9C
	kwAPpu5kB0fpYDFI6BhMbLl9wKrQc7tnikJrLzys2uCkTtDGjQA0jnk0TcEoYKV8
	BUX+b3YkcPif7MU/udMkZLaJkNUhtJJ5KmV6T0WAatIeMPtowCgzRiRZ9XRXsV87
	kOatjA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6cnrku5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 12:35:47 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0329e57eeso134494735ad.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 04:35:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796301346; x=1796906146; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uGTwJCBNimK+2iN1hCO/no1imIFwwtkHIpnXSf0M7Qc=;
        b=fwIAHH+rz1vtBuFLmvLlKfJVKarYPD8IrEOVrqgb/Sr2hnnPSiFAd7u2mXN/4Y+/ur
         e+z3VXBQhOtXDddaVfVD1SQLmnoJfj4RkeWx+NwhAzS436OrEN4MzUnwWkYFkec8k2Av
         WecspPUmxQSUX05b4/cLSBP1JxkJGft3X4c+Lb14wH4PCHCq8ZXEut65O+uxhccjuSv/
         TfC3rTUcn/sr3AovrQJ4pk/pjRN0I9Np4C1MOjYEiz1KBSvtgfHUj3DFjgxaIybHrVVS
         HDy3sIjDCnBEmsCzOVqRPCNnHK89ltygSfg/rzeJRH26dKofhuAuck3YgDM9V9VY0Pm+
         qONw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796301346; x=1796906146;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uGTwJCBNimK+2iN1hCO/no1imIFwwtkHIpnXSf0M7Qc=;
        b=EEHGxmAD3Cag1EJUkO2Xjhp3XBCahamO92gi9ZENc2C9CR05wFv3q7MlP7W9LisK8l
         qL8vx3zalqYL5aXg8roM1rgSXvSSfIAGFlZt+YvzZM0CSXKD0zvWmqxQzgGTmmaFJLi3
         8ZPHVplP8jsRvUebds1kXtO+5/867q3cKLYvQR4M35WGblTWFtKzvrunv8yCpxu0sBgk
         HLJK6KMwnZ9+1TghAdPz+cv/grgHQqxBvuAiJRM2PYoECWSobPLp9KbJKsnPzdaXt2GD
         Gd4zBgQgFJfIkzi2xaKF5ID3u+z0EsDM+bx+Ml1BEkCmzyEuT0YYZaeWAycBM68RLV54
         yviA==
X-Forwarded-Encrypted: i=1; AL+hErEmQ/hg9u+LWXsWNbWg1V3Lbnk3i6YCjjABbFYUR3F8A44uTtCWsWCggcUzN7vsVdC0/nBc6uzWMZ3n2n8S@vger.kernel.org
X-Gm-Message-State: APuU4Z8makvcHDNsa2TRukcITi5vWyFcdzuGLOTBJ8vH+7f5kn4IDezn
	6staMX/ecTo6ifchdDiukUnAEZDTZa0Tyj/0H0QT+Zoya6l5bWLgkwluabacoMbsgU9Ck0qOHUS
	OuscgHIHQcT/8105NvSutv/K9CDZnoBmYsy92SM2ewmM1Rqrs6ugQRRGDHQV/5yQGXdFU
X-Gm-Gg: AZFdTZeI/EKZ0K/kYbukXDPmf0ZToyun9BL0+W19rDRbnZHcOAJs8KN7jO2NAwkuWca
	I8FrxQLHWTqCHpZnguowxvN6g7SYlgiZbp69AXDCb0JaRUAGMmiY/AV2Xbkx/af3pq7mvyId6pk
	M8jaDd4pCiRzdvt5ZCMw4frldki+3jmrpZ8ZwjSvVwT/L254gDhuN4NFvUcXccmo84KseBXdVa4
	ZlnlwWvKecD01niYW2Ftr226qV783Nu8++k6sqmDbgbUvbu011b9+pomfbvAw+Mh7Eo3kbIylWb
	vE4p1JVqv9Pz5Nl4cWtYXwAQW/pR9/PJCckpksT3XhV3tlRruDJDGJWNcdyh91Bf5ZyHrLzCT6c
	s5QyRZkM+Bh2KAxiK1hlxg0gd9kmOK6UZC/qVT+JP6uP8nUB5trxjE1BPJXRH/72nzjnQ6cqDQm
	M=
X-Received: by 2002:a17:902:dac1:b0:2ef:f819:3aa1 with SMTP id d9443c01a7336-2f03f1f0a26mr488296655ad.56.1796301345995;
        Thu, 03 Dec 2026 04:35:45 -0800 (PST)
X-Received: by 2002:a17:902:dac1:b0:2ef:f819:3aa1 with SMTP id d9443c01a7336-2f03f1f0a26mr488296405ad.56.1796301345513;
        Thu, 03 Dec 2026 04:35:45 -0800 (PST)
Received: from [10.206.111.19] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f04a49cfffsm210992395ad.46.2026.12.03.04.35.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:35:44 -0800 (PST)
Message-ID: <21a0c63f-991a-4fa7-9ca6-ac078b7efd95@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 18:05:38 +0530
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
Subject: Re: [PATCH 0/2] arm64: dts: qcom: Reserve hypervisor-owned memory on
 Qualcomm Hawi and Maili
To: Yijie Yang <yijie.yang@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Jingyi Wang <jingyi.wang@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Tony Jose <tjose@qti.qualcomm.com>
References: <20261202-b4-qcom-gunyah-hyp-reserved-memory-v1-0-c8c894a2ef68@oss.qualcomm.com>
 <3eba4e2d-a005-45e4-b85e-3efc5da19efd@oss.qualcomm.com>
Content-Language: en-US
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
In-Reply-To: <3eba4e2d-a005-45e4-b85e-3efc5da19efd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: TN2RfhsXJklCrqfQwelyhC4oY_wzmIuH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MCBTYWx0ZWRfX3VcT/CD1x/GO
 2LjOItzIzjJgdnWvSoHg16Dp3xEiAvkuure6GM4Z0501Jij+Rz+2TO/E2enTqJBlOh1vR8x9USQ
 R9J0MXQspNNFbMBAQR1wnWqAbH7Pirs=
X-Authority-Analysis: v=2.4 cv=drBOmFg4 c=1 sm=1 tr=0 ts=6b116223 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=hD80L64hAAAA:8 a=TB2GziMnbc-peSqWYvIA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MCBTYWx0ZWRfX6r0f/m26oDfa
 BB1F8G1ePgnrgJhPLvnOzJUUICJTuTA7aos9YT1vY5N/0z7j0PkV9zd0jP2VYRmdQYDTmo+OUEQ
 v9m4kmr+z5b+CSEyZYRkx4z+ligC/z139x8aTzhDT4kDQn2o4zBg7XmNMLsdeypvkoEQO5M6wSw
 +6Hkjgs3cyHPHKbrJkY98NcIRiT+H3GW4GjQY4ELqQCXjv/I/I3mEXONc9bWCp0ZDuyZJblN+WH
 OUIG1onBaXEFUkjegxlKFLMFX5mD4hlULe968TvSf76RZQvrtJPjP0x4+J0p6gzPJzUJfldhhOC
 g5i2OOFbxbikd0NAMOucat6cso8MkCz9MBaeu7VoCBD4UFKvGVrCSHOcmqOCflGdgmG6bvliFeY
 wtGaBP32mtX9m0V1n8XWmWIvRkUyji9dOul0ICvvAAVF0c/BSdhLIgV0Rn/NnGRm5e2t+2Ir9yz
 UMel66fvm/wC2x+nGWw==
X-Proofpoint-GUID: TN2RfhsXJklCrqfQwelyhC4oY_wzmIuH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030050



On 03-12-2026 07:53, Yijie Yang wrote:
>> These faults are caused by the kernel inadvertently accessing
>> hypervisor-owned memory that is not properly marked as reserved.
>>
>> Add the missing carveouts on both platforms.
> 
> I'd rather not add the hypervisor region (0x80000000–0x80dfffff) to the kernel DT. The firmware owns that region and already describes it. UEFI leaves it out of its memory map, so a kernel booted through UEFI (EFI stub / UKI) never uses it.
> 
> The crash only happens on the legacy ABL boot path, because ABL builds /memory from the RAM partition table and ignores UEFI's memory map. A copy in the DT would also need updating whenever the firmware layout changes.
> 
> The same crash pattern is discussed upstream here:
> https://lore.kernel.org/linux-devicetree/29cfb3a7-81c2-4c52-913b-cf72e19ff0d8@samsung.com/
> 
> I suggest we boot the kernel through UEFI instead.

Thanks for the explanation.

I agree that we should not duplicate the hypervisor-owned region in the
kernel DT if firmware already owns and describes it. I was hitting this
only with the legacy ABL boot path, where /memory is built from the RAM
partition table and the region still appears usable to Linux.

I will use the UEFI boot path.
-- 
Regards,
Nihal Kumar Gupta

