Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027076;
	b=VLHBIyY611A10x6W07MejoB3t2USVSQJXd8gXWJlO+vQZP9Auv7nuOXhjNgB7IYpUABK
	 f8Noljs5m9dBJdpd/WI4sRllAhJPiTOSDjg1hcplVUj1sUEH7/VHvMyo73R4ib24HNJNq
	 2O1q0tnnXaNFabbQSo4fO/LhJmmfllxVLCU2W3ce6iDCn6uBst1btX//DFzQyGMBcaIiB
	 UUz+H5YfWn7J3KsrFaMA9Scw+FdYpmFiY9B4yHnbG1iB5MB5seuQI6y4iBC+a3LL3qELm
	 6RoQMHcQ+RQGi8arylLnrj62f61SqdoHOTsxAXUIIusWCL0RGtirj1khrcqDeLPZJQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027076;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4Kpflamj2ZrXz/V8M9hVLWAZR2cXIEj39g6CUutUwws=;
	b=MSW6rmavPamGmQ574q8g53bRZShZ8nRkloE9RtMjAk68aoGfSWsl8z7iCHfo1AeMA2oj
	 5INNqdK22r4gqCSWIdwtojnjcegUS7mUptMcuk0OkplZdw6iIRvRjEDZCVHicrG5aiqcV
	 kp6umYy/D38zW+XNWLm9NgtG/fSuTcCqGjmTMzGB3eVa1pUFnti4v/tLXBIq4ZlBKYzy9
	 zbgBNJ1Twkn7LbK/nH0pk1g/VsFrsexyC4TbBLHrBIopd/AL0vrLvBYNPS/c7a8kwyS0T
	 Z1IWKeLUXi8spWy0A3GJrojFRsv0y8ylzLysQZgfWv0JphWGRNdBTRehWEV5k1C3qQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="TKq/kLh5";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L+PEHMVe;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C04A0606A320
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:24:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C04A0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TKq/kLh5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L+PEHMVe
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5HJop3367576
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:24:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4Kpflamj2ZrXz/V8M9hVLWAZR2cXIEj39g6CUutUwws=; b=TKq/kLh5eVfJMz91
	watY8bnq4zTm1DBFU3gvD5jkYvPK9kXtxgB62fWQOkzFvo99kQCTK2LGHK7cZD6B
	HUOFlGWz1jh/G5fSpGt0YDhbCLdC3FU6t2TXPp1xAA4Xhf/NS1Ja6sNo0RgsAbRh
	xk+k3T54vYbkEWJLgczYiG5sdvGuF0sRYuh/cPDxv8t1nmYJbXcWVEWsPHT7t678
	6ymn9um3VLAV8kaUAW9kZKeSQUf9yBdDLmsR7zAHaP+ZrfuGkKvCbGZnmlR+Wcmg
	pYoSct0rp7xCLpJQasYmx1ttyedJrDP6fDc5U0p8jfWZxmgiD1Ng8kGqq1PHL7iq
	MEp4hA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyht3r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:24:34 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-943fffbc5dbso76394385a.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 00:24:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796027074; x=1796631874; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4Kpflamj2ZrXz/V8M9hVLWAZR2cXIEj39g6CUutUwws=;
        b=L+PEHMVeolntFhvhuPPqMiwbH3HXvlZcIYTMdNhFuNEO89e4+Wbhqo4gxW1m1mELAA
         +RYgKldisM2Hax1o9OcVh0/KuzGzkq8DTVSaMlA514tbvkuw58Z/LDjtoPZLJuxwsJ2x
         k6vA+GCEBHSOBQY6mlAgX08Agb+iAiTfvazhjxQDd7FYgpEq3W54B3EilDnTqTDYVjiG
         9lRhT7b5KMqN0RzmodTvvcJXl4AIrg352GJ5hluIGqX8i8vfEfTzf+j1D13f2vJmfwlc
         8rwjdk86GTX7uwjh5xhwZrvilexu69s4VmWBnIZQlv+L9PGuqYvC7B8LBMZ9H6Z88b+r
         /C+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027074; x=1796631874;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Kpflamj2ZrXz/V8M9hVLWAZR2cXIEj39g6CUutUwws=;
        b=Rie6tbDBnLjy4L4P07AJcM6UOl8woXb78YyIuFVeaw4/AqjxV0gqXEUnUdLT/7VPjU
         ELEUhI5qDI4RStl8y+wMnf41P93Ipl3/+falJF3f/QZ3TVOn2xvFRB58Q3K08elAwSvS
         CX/clRRGLFEuEYYhJKcBr6wMntCk+gkUilpfQp8RZSy+34O9dTSh9zE358XlhxFWe68+
         +15BSVGL7nYj+c4fGxn9cCUPPuzgC3Glce3NZJfLVKp6FN0J8drNnRll+6q6M9NLIttl
         LR/M+KCbpDTrgnerL4ja+cOtCetawEyqDaMEP4JtggGCBW5t+KaCFym0EWnEPUHUeF1l
         Tiqw==
X-Gm-Message-State: APuU4Z+sqJH1lNQ+24Ssx74h3VAgJIBFTkf0oBH1FGGHQDlKC/sNLJU1
	QPmZr6ALm0/SKOhIwp3j++OPuabNFjQ2j0Zfu2OVJEfUuoZCagy6aIqab9vPaS0Vk1eVF8G9Fkp
	KwpDgvyBeU1BlKqeYzcGGMUVCuZxX2V2Fz86hbIX0GMVpLIY5aZQ2ksiG94Qg21Mij78C
X-Gm-Gg: AZFdTZcDqrAYwxroq2jBS4Xz9qm4uNAsMLPMnMEMquCrYB08OHrpOB3tPjjMgVtw1Yd
	TXMejAlo4bCCzVEJv8g5J/nyyC0XkUKwfj5FygAEPnbo1rmhJKz+OjX0eGQ7vnbwCN8MSxrKoMo
	qHqir3EuU9o+Lu92fLll2fFGcYNncG/tn+M0CLzYibg8b86io0s7TqtIru7o6NdH/lBgu5wCWhS
	7voJsDSridJAXQNGd4AVrf2mgazrMDgGUZfpqQ1Xgnv6Ly1QnBkLhP0atrLj2VKrbBp24VMGGS9
	nbN8vLZt1T4W/dFaW8jsiu1iZyB6fnWdEyPf+3nRNIPhaSYiOjUlxBKgtVq8VswLXM3lC0QWcmI
	xW3jKbxCx/I0YFB/f8Zp3BjWUAO6Yj1mmxFvK4M5EYta7E78n7GqAz2pDZXjRgY7BzN/P8qQ=
X-Received: by 2002:a05:620a:a017:b0:949:7642:6de7 with SMTP id af79cd13be357-949ba85c0b3mr6346997785a.2.1796027073977;
        Mon, 30 Nov 2026 00:24:33 -0800 (PST)
X-Received: by 2002:a05:620a:a017:b0:949:7642:6de7 with SMTP id af79cd13be357-949ba85c0b3mr6346995885a.2.1796027073569;
        Mon, 30 Nov 2026 00:24:33 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afdf022sm1120823766b.67.2026.11.30.00.24.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:24:32 -0800 (PST)
Message-ID: <a003aa69-e8a1-4587-9858-648c1e232b6a@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:24:31 +0100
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
Subject: Re: [PATCH] regulator: qcom-labibb: print the real error when
 registration fails
To: Cong Nguyen <congnt264@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>,
        Mark Brown <broonie@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261128164047.1831945-1-congnt264@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261128164047.1831945-1-congnt264@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMyBTYWx0ZWRfX5FL4gBFm9RGR
 vEJajY6rFIHakZZwHWTTclgf+ZpwvEVsZbYvhhIgcassGXPeBCJ0A6hD5oggk6WK02ReAIoO4WV
 dChUh6s0Or4KTGn1b7gjxHAKW7Sb6KWvUuQc5Z1uZI6lcUzP0no2lZG9XeG9xB4abfbupAJ1uXQ
 Ou4eR27XimTc7S7xiYRTzr9j9duAthJPUr2QeC1QaN4kASjLpIXXcheuZUq+WRCdLzbjo43kmxo
 nRqx2qQqLSN9rJWmxyuql4gA9+RKLN6CDRjlyplQnYbzEKepyFFsgkVjRHNZCBsdWm3b2Q1SAlQ
 ut+HY0y5ThUMNARjjhMOFvEX5S2NPE4LxsxdQtP3iFCdlXPSOF2pGTtQKL+m/9tO6JfBzYkxmm2
 YrgN1aI070TH+zO8445lQ/dHgRPsBqV6HjToi83A9j3stbRGqpSpLSa0OP9JBovva4NKosJZFNJ
 Lk93SaAFcqSJqGwMbVg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMyBTYWx0ZWRfX+5elUbRQTdYH
 kV/KdcYun1i24uJCIsXTjniabYdMdCceOZwpuPuyCL99yjBmoseOOyPuRPfqvVa4iRN7puqGKQw
 /mhTmFmFU6JrMMBN45/wj+GtZngGGHQ=
X-Proofpoint-ORIG-GUID: 2GOmeKHJvtLbYgK2tzO_sCCGZKeVrZXj
X-Proofpoint-GUID: 2GOmeKHJvtLbYgK2tzO_sCCGZKeVrZXj
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d32c2 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=7CvmDvwtegL9in1D358A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300033

On 11/28/26 5:40 PM, Cong Nguyen wrote:
> When devm_regulator_register() fails, the error message prints ret, but
> ret is not set from the registration result. It still holds 0 from the
> earlier regmap_read() or devm_request_threaded_irq() call, so the log
> says "error registering lab : 0" while probe returns the real error.
> 
> Set ret from PTR_ERR() before the message and return it.
> 
> Fixes: 498ab2fdf855 ("regulator: qcom: Add labibb driver")
> Signed-off-by: Cong Nguyen <congnt264@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
