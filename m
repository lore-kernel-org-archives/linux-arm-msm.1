Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347329;
	b=pM9WE4JkSnncL1alZ+MGZAwkifBEVee5d8GXWpRSPpAZYv+Ir5kpmlx2+ndikm2UF6CV
	 8rs1KKwipeACetFfhlr6vb9DOLkqpReBEnTfGDfPQPQoNzejc7JdC4obnLk7b3VLVw1gF
	 8SwYtHkAYtdqmgSg090JL3+qTwPQ+UaB2hI3a5btUNfx+scxoysdNQrzd3bXGeEJk/HNn
	 FTImPzgMcVvRbFxdviG09BG0gfUT6lyyn8koEd0nUwPaSWx0MA/MpfCMO1h5ct73rIJdz
	 bHgfDBvYEwPepuOyhJz+7El1FJKLs0jBa1Lnabx4YP8BU6IlD7MnIba1oEr/+LWMZ9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347329;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Y3YZTGwDgF7nUxjBF7QQZo24XwHx9V7e3fqsIxIWiT4=;
	b=01bacjxOrwhZcxpNuuqYbU2JIJWs6jWqGKa5jqWJQYl5BPLBONYa+iG3f2SMufun48R/
	 pDu4haRmi+IpAw2T8LV7ee0L1IGkAiVmvFaBST2IrY1q5FgZ1OMOmRipxPEFE5QQOm2ml
	 veGZxhH4M4WIvMiaB7Rb+erujwXMuftPoOxd3n9QqbEg0B+ZnguBvpUoWrdwdKXdZipJE
	 nvz79cqiCgNT1Pe3jTNBloqkxcGPWJfTa5wzrcYrlS7tdAr5+QyTe3grxhmP7IDrisIFh
	 POpychi4jNxt1gZbz1mVq7YiTYMkyIzJM0BmuubfPsuKsG3uixhkkKpLDJkemsfLvUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j0ueNoXB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KO5g2u0S;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02C95606A321
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:08:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02C95606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j0ueNoXB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KO5g2u0S
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD24Gw2573056
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:08:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Y3YZTGwDgF7nUxjBF7QQZo24XwHx9V7e3fqsIxIWiT4=; b=j0ueNoXBJhOeC0FG
	bESI//uw07de2n/tLCgOWCdCytbtHj1ViqkuWhb9/bMKXtiPrw8LfUBrcMdjBNIc
	O0yN4mGWmbsH62CnFl4ZdsgpoRYrruC+C3ddxsdzc2r/bl/txgYWupR/I5szQJy/
	rUYczggZtzrV/O3HJ4kEJFD6Qe23SdnVWehBlMa9j7mE5X9CJiabl64M6t5ac3Cn
	vqcXpT/j4LaxONnh1aY7bALRn+JzkJGhN1M27/S42d94w3VF42Cuput6/EHWf9tU
	2QVhIy0tUxNdUSAfdGTvMw1w6ysIL/U+cPOklktyJ4CGAjouM4mb02oKuHCAjs2V
	qSGfQQ==
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy42jfr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:08:48 +0000 (GMT)
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-862bfe16ce1so45444a34.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:08:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347327; x=1797952127; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y3YZTGwDgF7nUxjBF7QQZo24XwHx9V7e3fqsIxIWiT4=;
        b=KO5g2u0SC8GB99ILdEc2cl4C8nBX15livFBcxmWcS1Zn2EDF5K7WClac/v0d6lqAY4
         md5VJcjYiPTN9pDt7Ay1SNZ8eGKp5CrWeD0beQFPCkrXhcNH6r8U8WLPyxpoNST3fTxn
         EkiUtZPDUUqb/wQPvNM2bh019YGElTqnZI64R/5jvWT4wrNeZw4uAXB5edXZ5eEA9Skr
         DMvOrK9HogZLAnn5D4A+HyAIvSAmDs6cgdw2tro8xOUck3lcOf4959ClK+nYCLKFREQm
         P6yYzKz1znSUGJ9ArEWR4msjjH5zFE8ObcpzhNg0glDNJePHGEWJ51k9GcgAkpTIsxJr
         rn7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347327; x=1797952127;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y3YZTGwDgF7nUxjBF7QQZo24XwHx9V7e3fqsIxIWiT4=;
        b=C2y9K3mygPTQsiRPFi3OrapxTDPpvgwdgotFC0JXZRF5zqgK5zQrI9xv1XFigjpkkJ
         CumqzNGy2e5XuLX90wyfAGZCm97N5h6HzStWR8rRkcvh7+3dvHO3Pb4+iW5fCNAVzIhU
         X4xD6vXi+EP9WqCgx6y06c6VUMiVQHSk+QxOSUIKVNBjEfyS20QlY4S3hOl2vxkt7tme
         PatIT8ytuN7w5q32g6i1cBwhJroCNEj8BpyiWZZncBPdub5dpJt1Acj1WJ6pGfyGzcAj
         ulaadla29jbuig+wK2jwVpaAQbvjVpEzmJn8bIXahi0oDnp8FbPS+H6doNduWkmUtXVj
         1BfQ==
X-Gm-Message-State: AB4q+uG0RzUFHbhq8lQ51KCOp9ZB0MArqnJVSePxkoStzoYaidFKnrhA
	hSNwZwjFIIfjmSsYlTIOjWjpqaHT977jZ9jlUb51xIPGOwFVuOgckGVuiUaOMdSuWw6TgtTUFPz
	mJ1zidrN3VuCI+vpfgSqh5/+sywMtioXqVh2LtVSLC7qY4KgA6Z6cCNss0whgeHl6WG7f
X-Gm-Gg: AZFdTZd3pFcnOQybsBb32mZ8jDYbp6xlRVhKBvIaFNnSuqIzoK/FPzruJb8Vi29Lxm8
	hj429tTN/vcvxKTCReIOHju+uKKEpZj12mcFANHI+srlik0zAkWi9q88Vmj1AnC07rtbOK6dW5L
	3muyPyP96RGTcYQRG//fOpCxIFqweKvCSpFhcbArBiauZiM41bNZWkE4QSa2WOF6Udg1RAf3Ymt
	T3SpINvtl34+CpOWFWWcgIKr/2k282sNZGgwwByq/V2rtrjXvQHSOy7kFTDlGzgGpwhvkHXFRPN
	zAl8itOxJfSYnypdHV9wDTEkY8h0PVgIXzRI/yDLOMlN6+jLbG1mGdb929qlKiOur6lLN4HfW4W
	vAfyb3DN6JkssbYN08apOWb4UzSrqyBP1I57OONvm4eDKQtSIGpjs0l7hEx7Qj+qoP7Ujd+w=
X-Received: by 2002:a05:6820:4584:b0:70d:73e2:ff02 with SMTP id 006d021491bc7-71dfa0f39f4mr2352456eaf.1.1797347327252;
        Tue, 15 Dec 2026 07:08:47 -0800 (PST)
X-Received: by 2002:a05:6820:4584:b0:70d:73e2:ff02 with SMTP id 006d021491bc7-71dfa0f39f4mr2352399eaf.1.1797347326782;
        Tue, 15 Dec 2026 07:08:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657893123sm70835666b.61.2026.12.15.07.08.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:08:45 -0800 (PST)
Message-ID: <45912bfa-feb5-45bd-a5ab-3797c777da7c@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:08:41 +0100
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
Subject: Re: [PATCH v2 07/17] drm/msm/a8xx: Enable CLX feature on A850
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-7-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-7-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b215800 cx=c_pps
 a=7uPEO8VhqeOX8vTJ3z8K6Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=RGxDf7idCGiR7t-Ynk8A:9 a=QEXdDO2ut3YA:10
 a=EXS-LbY8YePsIyqnH6vw:22
X-Proofpoint-ORIG-GUID: aBuWEJR1KzyIEblBUvV6OxCtapoqUAyW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfXwDsglZOInxJn
 i/IEdM/+UEaE8E2YVYHU+5aEUQAr9QQitcALbA8EORCRN4D1QWGxr3hVRzdAm0Ma4PtNZeYtDsP
 7n4ORyDgr19O5buG0Si/nlzVrOdGdEcOcnqK9Y9VGSdHR2H49I8O9RTxV5fYdARx7N8odYG/PQ4
 nOazEO/JKBp0EXKBGZCp7OsaCdozjLmvLsKQ3bRUuhr3mGHcFYdMWf+w8/IJzRkbB03vx4jXajI
 /tvkkU7T7jw70jSlpO9y7NmVpZgFW+KkJGhzKXwqS+UbQwN48DiDi8SA2C4hy+xYe4EYR4TeD+9
 gHKltRScYX0c3PnUJ86az7EqGEER838RE8vQ6sxr1DBJgmh1YaYCbQWo86pYItOLQbmXikeL7K1
 ZmiCgijXmOMf0b2S2GDy/Xj21bWZxiWqiXbVJ7KOMZHrXr+1TBpR3CTdSa+QdjWCnqn6Gno6x5g
 ED3BWL7P6QPmCqM5oQw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX8q8rJomNpXPZ
 ZudMyymnnbGZV9OqVQvakJDaM20JK8MwPzQqbtDZDOJ/avRPecXiNiGEdkkKYMn5BCOz1ymQdBn
 MnC3YnymMbiWtbOybqVm5a2NYCbXLUU=
X-Proofpoint-GUID: aBuWEJR1KzyIEblBUvV6OxCtapoqUAyW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150060

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> Add the A850 CLX domain table and the IFF/PCLX limits table to the
> catalog. With the HFI plumbing in place, this enables the Current Limit
> Extension (CLX) feature on Adreno 850.
> 
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

[...]

> +			.sid = 0xC,

nit: please use lowercase hex

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
