Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424736;
	b=iwkr/dTwkIXvf1+eNUVdC1u+IjfMbQ6r3p535LyllBAGaUaD38gKo+tYVDl7LWdubWVi
	 +sK5WwinSH3ZBVwl41CbODSHGcguEJUtiIkcZ4qlb/nd9j7ziEk9jOnvlTfKvupj+fqMq
	 tmb+lFJQabLZFjX/t365OoAYwCeU+nUWTkaljf2EntrghskWv1lAecjv9jXGzVzk/ipDr
	 G1ypo+/VugymjkIg+ijajti7EsAt5mbBZWcw7snW5VEMBlsGI1DifrcRAq16OY672UsRM
	 ZFwfQnZmpPmag9rKg/dyZzBnoZ5u1DRBbe55xguGXl7LuDyQqSvuTHTl6h6ku/L8TrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424736;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7wb+Ho5G7DksE4+EEiKBTETSLEgrTr+Y3uaktlfbYsM=;
	b=0mRoKGYsFRdE8MZKw6X8edekHZ6kLfMqARMvgl9zbCAJImJzIWuZbqmn+hKo6RgkiiX6
	 QCaKHI867VL4ZmxuZ5pMS+8IquhWiD1PHjZ3JGRijNeFMBRrn6p1z0nvBvn+YBgnw6gir
	 gium6ZJocgeskVUgDhbt4OZqmZxG+B3SbFGBllEnATorEA0n2E9Y5+W81he8Ppr9ejaTG
	 fiR9K2jwsx/BWjuEwoMT7RgH+kyN8t0BpwTRsIL525cAnEeV1m56YBcQTnbPzE3VDO1vr
	 Q89+mdfCVOJD76x3u+86Bxg4IzB/S3nhF/XOcueTEssEjpyBfgeKe15/6aTE1jOmiUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ktsHLO6E;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h9ngSAn9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE9A7606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:38:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE9A7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ktsHLO6E;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h9ngSAn9
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb1PH1449314
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:38:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7wb+Ho5G7DksE4+EEiKBTETSLEgrTr+Y3uaktlfbYsM=; b=ktsHLO6EM6wqP2te
	q6vwGEtMtiIZjb6mjwsn0UZG9V4TZP4EAV0418tsjSRYRcW2j3BZbO1gluThEjvJ
	eLx818OdBf4JQnlbVc5l9i5MTyn8najf+18q7sVSpSNPRFqgwfrn5lsyNUkNzsgy
	xRGc6NeDYLqCyBaTm+7z/HPtAB12j/AnA/9h7kj5fR0id6VWrEhftvk1iwO5SIBj
	NU1YGX5Hg1id38yv2W8mcJsoqnPV70s9/PdvMszWyiBEseH8jp/0ELNbbPNmOTkt
	xkvFrDxdNY2rD7tehQHpKviSkgOevdIvkZpK+yC9nFRFU4uwMZyyLMvLCuRJRZVh
	UGvIaQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse70cmb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:38:51 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55ea8072fc6so1458121cf.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 04:38:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797424731; x=1798029531; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7wb+Ho5G7DksE4+EEiKBTETSLEgrTr+Y3uaktlfbYsM=;
        b=h9ngSAn9w8W7sJDrjzDXIzjlO769YzhYQuUDbxKtM3Zmwt1utgG4K2VfdkOCQhmXSx
         ZuD1HFwArifeM1wCZH8PdZoo1BUbRrvTm+71b8Ge6h0/Vk+0xyRMlGJ6q8vMr/Uaig7+
         WrhYUCkeVCFufpHR6ZWHUZBU8KJZmhkkpxUssGjWBzcF9OshY6klF7VigwHhUqeAfNoh
         BxWD2p7AScAjjg2J0ARhYbr+5zRxpJWPLxupNdaF+t5UkSrDJWuv3VbFR2vHfvQktwrF
         CS9OPqqq9Q6a/mEB4Dnn+xaI3BtW+YPtkmkIKwABaUyfT6i0eKCjKS+TZ6Z7rVkkfJgU
         vmVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424731; x=1798029531;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7wb+Ho5G7DksE4+EEiKBTETSLEgrTr+Y3uaktlfbYsM=;
        b=bY1FBzoYtmNgZP3cgu8Ju/OLTwa6pt3AiL9Dr2WF0/6loE4SBl3ztmu6T/SNQl+oBK
         7M33TmU398nbQbs9pldmXRQ3VkQltNPrORxyeqdqCVKj37L7sjzeN9Z1MZmTSLfJajAQ
         dRFunRDw19wO3+91w4wn93FiDYdIjkFkT5t1dMiUTYK+wdjcsA2LjnVqBKesN3BM2EB9
         7f8lAuSXtr4SLtvVD3NKtWeo4qAnmpDZ1nv8GfxCYaIvaIMMQGEHWNx8Ys9hs2wIDlOH
         /3LbPnqhPWhtu9rX0X6PWT+fbog/1V45RqchzQJ9ElGKyr6TTn2MIUY2w04SEsKdPMLy
         W4zw==
X-Forwarded-Encrypted: i=1; AL+hErGlS+Vl4Hfc6/0LMsgKOahlUrjxQkBH1baQ43lWldXAJiCXq4qN02PHM73UKPceem4mnJKlR1hsNT33x8zX@vger.kernel.org
X-Gm-Message-State: AB4q+uFLTHLbV3bYYssyccc0AJMLfslOLnQ3vJLcKlaUYOgBpKbu276L
	6kFkJBcSjAYbroTzxgevO/t7p9MiD6UIbI8PNdhUfc7yayjqkb+maOwAlWSKxlQLxjHcuyb8WkA
	EY9Umg4OvhTchzxMaQJkSpsszz98m50nKIVQWoAsll4Bdkf5tz5+sgCLY2b88OHljvXnx
X-Gm-Gg: AZFdTZfyVivyUBUumm7O3qm20nQlPnYVojOm+3Si2jxCfQSE4wnRvCWGGJq1cPpua0k
	Phfx3pNp15Gm7ZXa1ZfChD7ufEWE4VCGxbJNBFQzGyG3ywN3vvvXGPox8vMVK6+gLwzdrgXq4In
	8wMmb0aznLoRHG/2VLfZUpOT1c/L7yyb6XogqWmlRCX3qMmgQEkc/URipmPsM59inbmtWJc8fgm
	aOQtq7Zqbnyq4eO1Iz8WCVYLBsXont9mGF7lmgOTxcO2F1ufJxcjPIH0G1xV/9bu7XgvhcobCEI
	vIB2ZivLdNRqzDdUUZ8w3xFjFszeJ1amlmYxzYtaYNUgiAUrWJGD2qgwZDP2GU5jM51WN83SpTV
	N+8ViryuP5dmzaLfBHxca310OmIjU5ChAlHdp6xyejxoGIReoZGLkeGYMJZs3778yNeOyCi4g7T
	4ntu7stQ==
X-Received: by 2002:a05:622a:8c6:b0:55c:2657:9cb8 with SMTP id d75a77b69052e-5603de02fa0mr57802391cf.5.1797424730923;
        Wed, 16 Dec 2026 04:38:50 -0800 (PST)
X-Received: by 2002:a05:622a:8c6:b0:55c:2657:9cb8 with SMTP id d75a77b69052e-5603de02fa0mr57801811cf.5.1797424730226;
        Wed, 16 Dec 2026 04:38:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8036260f5sm1835443a12.2.2026.12.16.04.38.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:38:49 -0800 (PST)
Message-ID: <65efeea7-be7d-40a7-aa85-cb7293aad1f5@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:38:45 +0100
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
Subject: Re: [PATCH 2/3] platform: arm64: Add a driver for the EC of the ASUS
 Zenbook A14 UX3407QA
To: Alexandru Serdeliuc <serdeliuk@yahoo.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Hans de Goede <hansg@kernel.org>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: platform-driver-x86@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261216-b4-asus-hamoa-ec-v1-0-54a0ac6944de@yahoo.com>
 <20261216-b4-asus-hamoa-ec-v1-2-54a0ac6944de@yahoo.com>
 <f13ada18-ddbb-4135-8dab-b1653004a7ba@oss.qualcomm.com>
 <e6e83126-47cd-4884-ab88-e5ded4c72d1d@yahoo.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <e6e83126-47cd-4884-ab88-e5ded4c72d1d@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MCBTYWx0ZWRfXxtl9+sI6tWw1
 TSQ/it/XIzW5QdPvVYcJ+6vD1JPYpvI5GbRaEIvSjE1+K3NYzIjkA3TOa26jGtvV+m/xk5q/NqH
 ed4qp4Y20fDNmWSQv5gm3BTDpbvnHs0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MCBTYWx0ZWRfXwsDEdhKtUmkY
 juk3o7sN/ku5muaGl8fwAL8aI/bHvmRhqmtQciGWZo8PPfNu9HW+bRHSIHKdSHR4/1OFH4bgERG
 bx6n53+tJNdBf4luksIBjNPk206nRNdAuvX5G91EmB8xf/kVs6Q4Q7zFnFSEOHDESXTILWJnDXl
 3oFN0nY4tsdIdxfeWkoh756AGtaY0aXXe1hEaACvTAhdWJDJT+9cEK68m6jX/o//BWzArukbItd
 WDUepKpMMc74FJ96VhZXJma5PKVkrDv455i0ml8bxFAqnM0afRxUaa/wJ6meNv1Gy6h1cObpXaU
 C1rq3qJoaOH+z5nImV7R8hlv69Cw2H7ohahKjNQVNPLuDMDutKrcxKL1cSIwqQMeh+p/4o7rGZs
 39ytce9F2ID/XRcKxNEyRMmVdS+dejyyTXeKwgdUv/DxJkU3xPLAQx6RNKdscGQoBnPSKf2a3yX
 gEq2vcl+3kazzZNaUZg==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b22865b cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=PwCngG6mf6fvt25k:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=k95cKpEHDzzcfcEyQQgA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: sHm7fY9oj9Z_9BGguMeJDLKPtRVwjknH
X-Proofpoint-GUID: sHm7fY9oj9Z_9BGguMeJDLKPtRVwjknH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160050

On 12/16/26 1:33 PM, Alexandru Serdeliuc wrote:
> Hi Konrad,
> 
> Thanks, that part of the commit message is wrong, the temperature page
> is there with a different layout. This series only does the backlight
> as the temperature part is not ready for submission, so in v2 I will
> just say that 0x76 is missing.

Please try to do it all at once. Modifying bindings in the future
to accomodate that will be difficult.

Konrad
