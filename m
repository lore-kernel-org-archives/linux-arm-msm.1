Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428583;
	b=wdJI+NU7fmTP0cMzTjeYEZHQHVYBn1U2/t6e9A+EzvgkirQIj6TIh4iTNMhl7egXN9xP
	 mDenj7mJNgvwblQ9KFMoaEFgi0+XjSF+xRruO0+AfPhozbWLfkptbDhyUuwj5bUwLkPUU
	 Oxc5YlbJL6KBEQRA6Feg8bkygC26Wcd0Em+xZ+uiOI6P3HlmTBF6MF2ZaNOtyao8vEAi2
	 O4y3dUwvvcoULVwvJ6eqSi9ZbRl2noMKpP3xlsFuZz4/8dzZcT3TtTMuXMy4gKVAzq9tD
	 bfE9+5ov/ykFLQ1Oab3zYWJYFOQjRwqCjmIaKZrbAC94GkuVJppfh3kUla5tHbFLylA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428583;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DqqClMsPKgVNz2ull0JqOnMffPiwBwVUK5jG2z7/9Ws=;
	b=gvgIxp2jGp0rYGe64A9kjllkoFdZGLyzzrUn7LM5BamNt6suw5afPWUWvO6dKBDiPlur
	 c83JEviIiWB5rCSb5/JZaIIsqHpsly4cXDmRNjRB/f0ssZPmUPOSbRIeUna6RxMGth+wi
	 UNugblyR6SZAFZBmcqM+fn3POX375lizDX7qZQjrHi16+eV1xvljanR+YNdxI2gU92kXC
	 y7LD6+3YaDhDLsB6ILmDgXQhBD0brjhkTlHBTpGmv9Pl38BMBxKETl4LafMk87Hf3MIJx
	 /qAUKnWbC1keFgSViAnTygSiqaXqVJ5wFQMqaF8c04EjV2EY12vNZNMu8ZWwMBjLAYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QKfdg7HM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ifj6F5KJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12060606A321
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:43:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12060606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QKfdg7HM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ifj6F5KJ
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb7iI2935552
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:43:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DqqClMsPKgVNz2ull0JqOnMffPiwBwVUK5jG2z7/9Ws=; b=QKfdg7HM/cez4IFD
	6svLIS8VVOXor1bPij1cBrwYZdNsFh82/tXaoWwbVdeOdbFa0VQwUzDX7LEZm3oR
	itImNaj51qHMrSB+Rt5tGz9ghwP6ThgJHoeoiQjj7tIV3vcaUX7tsM3hfdLW9QIb
	z+zo2FV+s3KUKOHsCwk0o6AFUWWiggDRk3DPHrA6+SQROX3grEecYIINXoYMt4vq
	p8oAK/8FQGVzFls/xqB+J0ieh7syQ32KuSbJEuksp4geIls5E0WGQpymItNnjmfY
	wetGxUWGGr69ckEYyFd9+c7BhLsnBwMQ9K6LbBI/4L2vv/X5fc2xoKRxbxij5LLm
	yHDVGA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46h4nv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:43:01 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f069d0d27aso4053035ad.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 05:43:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797428581; x=1798033381; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DqqClMsPKgVNz2ull0JqOnMffPiwBwVUK5jG2z7/9Ws=;
        b=Ifj6F5KJOGynUqkr5lVPMLPnnV4iUTmKaRhXbpU6+yZMK1TnRGcO6ruXve3rV2invm
         hSw3t8x/gPx6ubElrQ+I19LEazP1odIbbtZqc/+pHOtamSYf7JBtocO9GNmoruPND9Pg
         rJNg+SNAQi/VONbR51GRevETdIWhDctX7DnSvusIyCL8I+fBOVqICzAZTBJjx17qbfJb
         qKL+zrjAAfESrXFoef/2g+kJfcGvRDxyEwKStUz7yWUZexGAuU4kidOHfgiqujx4awXy
         sTU7YqYIT3ZAkySmmyrkFzIYOUpbv+qQp4i2pGbNw5z8c0uVZiAEe88dzQCZxL4+OqBs
         sOQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428581; x=1798033381;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DqqClMsPKgVNz2ull0JqOnMffPiwBwVUK5jG2z7/9Ws=;
        b=FXLvoui0eO3DHU9VlE94+JtUR1rQuJux4KfCxvDRwDeHW2ClZE5/ZZaS2IDBt74Kyz
         UIU/uCMVOalab3M4frHKAzvm2R+gFRqzOX70G0p2osqsalrZi5WgJv02kE8nOyTHJ6MG
         EEx7aVrVSjUwcuM+6stBGMk94or/+lTWE7K2KjqNgVWj0K4Pqf34q+9KUm6NnLgK/+L5
         pCei0Jv8l4QvOcvubHd5Tfkp6wgUEYgR2TpBsi9YnRAPyoOocLOgYy4hlJ+RxHaYT/db
         4uhQebVlRFHwUVoP9r/Hnfsf3VwDUArFgCVqitJdh3DsHEDs7mJsKEfjpIITO2XNmsft
         qcOw==
X-Gm-Message-State: AB4q+uFoeAsn+TQzmhmgIkRnf/Jwz3S8VaF114g6iRIDGzyEj92QRvEi
	I9Jps9bi77xPhbFudF8v5v9xzNrqrKdY3Ur9r+0BwnLW7XbSA6xF/GMGPHOFUueL9kzjhnLVg9t
	LsgP0TXYur3xg0eAHgEb2PGWgXAHBMJ2vbYel0wt5qHGqXcGjPdAp8Yq9WVzUZI1a1/8n
X-Gm-Gg: AZFdTZdj9cUIql6mOwKxzkyhOoJF1+2LBYlXF2g4dFPioiwBgV2ScxT+YUuk3QXCFjI
	TqdN0xeVPa+jpDfYRXJCVzjb5WgI3Fj7GK4RBjmoprDGmPcfFyl5Y51wzjnf/Uc91zWeEfBWdJ6
	MOsd5PYyDq90RZ0e0hDX+ZpRjhQdxskOyE3xgnQDOAJTAMCuUFgx/n5s3A04YqMaTu3rslwXOsh
	lQmRvtTpbyH9TZKc4tVsfgzUCu1H/1qGmZvECnVPD6CUJMD2oDvi04kn9Y2KqO4o7KxJE5vwwgL
	zc3AfDL7P/GGr2/F8vmrk3SFKjGRLzA3EQQlU22SEsfYdD1riSc3+46sVd8AVNg7NVwBA05x6X9
	GD4LZQaF4+UcOD4rT9EHXkSVqUEToZ027CoMbWxCwNXLrh8vKDnN3ka0Um6KsSgiL9fFEUKziYW
	R47iZBU3LYKHx4HTVSwimdbzoLR4esCMUx2VxbLDxaW0H7NxgiPO2I98usR0xEPT+F24ak0EvIO
	gc=
X-Received: by 2002:a17:902:d2ce:b0:2ed:4b23:c41b with SMTP id d9443c01a7336-2f51f437bbemr43753135ad.3.1797428580739;
        Wed, 16 Dec 2026 05:43:00 -0800 (PST)
X-Received: by 2002:a17:902:d2ce:b0:2ed:4b23:c41b with SMTP id d9443c01a7336-2f51f437bbemr43752705ad.3.1797428580210;
        Wed, 16 Dec 2026 05:43:00 -0800 (PST)
Received: from [10.149.117.242] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9adbdsm47158555ad.49.2026.12.16.05.42.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:42:59 -0800 (PST)
Message-ID: <5f05e8c0-b78c-4bd2-9a72-0c2669ad6106@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 19:12:55 +0530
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
Subject: Re: [PATCH 2/7] dt-bindings: arm: qcom: Add SA7255P Ride board
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Yadu M G <yadu.mg@oss.qualcomm.com>
References: <20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com>
 <20261216-monaco-gearvm-dts-v1-2-39a5230075c0@oss.qualcomm.com>
 <67f13006-ab1c-4ae7-8be9-2c17236970be@kernel.org>
Content-Language: en-US
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
In-Reply-To: <67f13006-ab1c-4ae7-8be9-2c17236970be@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b229565 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=uVNn14UB8zRmxHCGjBQA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: 7W_fHWJtsT3pwERG3jG0VLvXXuaIINTn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfXxV0CaF/kNV2z
 4xL5v/6p8e8TkAwWLIreDRJFQdyVM7vmNbUSiKR8P7z1nke27NInK4BZIrJhxB+/ZBA07MhIVw0
 JCfwhZueryFOLpQ2RtBvzqxFE1s0tuk=
X-Proofpoint-ORIG-GUID: 7W_fHWJtsT3pwERG3jG0VLvXXuaIINTn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfX/0YmAR2nWOE3
 oz5mP5sCFRRoe2HGW7YZT0ZF/ShN4K6btAWjJsa/2zrQB0UHz2N2A/LJAaIyv/UQk4dYCECQDgm
 2cYfZMB+5UzEtv5I+XXUBRbkITug37vCSVB5IYcuKXzDiDQk+7hJfB8kn3VmFZIh3Y7rQsVndF5
 uTiSfanOsjZFu5obP6rP2G9dTt/zc2GeKGY38vt1t7wHTn/ObApz7wReGhDPeot70e78IoBvvhP
 Lh8hYiCAEP2mMCkwqqH5uquv09wTRaGp6WoYCr80Q2ZhepN2YFmOPqQ3dH2KE5/UakBjX2U1y0d
 kOritNqk4axto6PrY3L2QescOb6nOR+LrRKooJtxgO8ukGGKjPvKnHiAeKitAYLS6soNerQ+k9L
 Ebpkp+IHjBo1UfZc3dJjdEEgo0GEZ0nKjquwXpUlJ+GWXNJXQIQZ9s39IzgUiyUERPS9ynixfYp
 RRA9y8wPHuC9VsLG2ig==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160054



On 12/16/2026 1:29 PM, Krzysztof Kozlowski wrote:
> On 16/12/2026 08:49, Ninad Naik wrote:
>> From: Yadu M G <yadu.mg@oss.qualcomm.com>
>>
>> Document the SA7255P Ride board. Like the other Monaco boards, it uses
> 
> You need to slow down. Send one patch, to get the naming right and
> proper acks. Only then send the rest (20 more patches).
> 
> 
> Again, we do not use the name monaco at all. It does not exist as a
> compatible. There is such file but as you can easily check it was
> renamed. Keep original naming, so describe all your patches respective
> to current naming of the product.
> 
Understood. monaco.dtsi is only the renamed qcs8300.dtsi
(e50e601ef5b9), and the SoC is still named QCS8300 in the compatibles
and bindings. In v2 the commit messages will describe the hardware as
QCS8300 and SA7255P, and use monaco only to refer to the monaco* DT
files.

I will try to first send v2 with only of the binding, like UFS alone,
and the rest once you are fine with the naming there.

Thanks,
Ninad
> git grep -i Monaco -- Documentation/
> Zero
> 
> git grep -i QCS8300 -- Documentation/
> A lot
> 
> 
> Best regards,
> Krzysztof

