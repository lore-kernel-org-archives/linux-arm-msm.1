Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261399;
	b=K9/C2ri1FKMpHHg/aPLVSEkIY0RH9uZ85QiYB9oFDMtuyUGDKLqdzQJirTJxoD1PZKhM
	 jPoqRVlX5516nl9mbSSJH0s/X6729d9O/LQBL5fxQBffzpDe0QFaIuxV7Y/IwccCU8Xnq
	 n+UVZJmHEcLV42RCTfye0uxxQCHpbZZKZ8x87QRHw5h9xgG3ewHRT0fJxn8gCA6PnYii+
	 0wEqeGmORauzvBaDtLjFdCoIK+bbqGO7ynzCBLnJOUYpBtaThzpp11T5C5e4VN84vTzDS
	 muZobWrZpePxX7JTE3nl2Ji3wDn9yDSx2QjUtnSJm7j8relWEMq9Bwj8+CzX5aAfwkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261399;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=29C7OyclqRGULtxEXhk1JsryWY/05pIoeeD+6inqHNw=;
	b=HYPY58+PRr17em4mqEKayjBxWTxRSvwc3G8Bd93/+a7jr6CzUya2ExcmnqfZCT/AG1MI
	 T2z945zj4iHYpT2rDeS4C2s2rKnO3/DnE73X90bVQsRWILRY/VFU+lsFVQKdWXhQkNi2S
	 dVovFal5tJNcwINuSXWwOk0NMVpV7UTjzUxkF/V0986uivQOjjIRMfh/+B0TJxK0nh/Z+
	 3/PRtyNrgGI2N8GppMa90gN7XT8QPtakt/4tkdZoluwtgmJ97Zy7jaoJxUDwIk/u4vceG
	 0tojuwznGuiWAvh9Dfw7tCbY5Z6dLsUb/a7ADOb7p6i7A+xmkG+T6uYfPD70NIlXgKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H0J8wn3L;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cVtUYuL2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12922606A32E
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12922606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H0J8wn3L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cVtUYuL2
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDkHvk063449
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:16:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	29C7OyclqRGULtxEXhk1JsryWY/05pIoeeD+6inqHNw=; b=H0J8wn3LMu+sMUJw
	VYi5z4/NFb9RZPCXOpG7AXB+HZRm8juasGD71o7R2qTa3NBSWD3qw9F+1JyGzLc3
	o85mXlTTlXwfYh3row0+HOCgJsybSEHzZCfvl7o9s7deetT8WKLxmUfkCII/yPFw
	zg76WugUQGydz95kj6Y1TKMSGI8KYpF86m0t+EexTc+1OWxSdMiDoy9lE2pszeRE
	pKv5NLWmnA+OhAIbW49QNC1GCaaJZiU5Scopb+GLR6frCQsVskDnExKB1g/bJXbE
	D+QthhF99uvV8VtwkxfZ6jCtMWxlJNxc9hhRV3Mh7s2CO5dehx9m6bj8sTY5zuSJ
	veS4WQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegch314-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:16:38 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b17eb5792so14731685a.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 07:16:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797261396; x=1797866196; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=29C7OyclqRGULtxEXhk1JsryWY/05pIoeeD+6inqHNw=;
        b=cVtUYuL2+W6gqLY5tQkAJDyf22rtJXqn4Q7IjstOwQNn2OwD1Ajv2e0eFycoJql8N6
         auZZcSq65menP7RAj5PAcTwusBkCSAuj4d6u3nZAK4RP8nXvQGVyYudznIkHBzy56f/+
         tRl6sVVxWjWRCOIjFndf+gESMcuUgWOZR/ik17sMhWDJd/oFO0bNeJKl+xR6uNRTrLN1
         RDXmzN0iTxfzdb3s+8rLDO9eSvXZjGYwdbYjKSq8H+qk1TY1bSItE8jp417ITpKNwObT
         7mOXCsp3BzNfA0+goG1K2xQGjv5IFdfJ0+AqEEs1J5lW5vItO1vyE2IjIHtCWJEfMV0F
         OGCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261396; x=1797866196;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=29C7OyclqRGULtxEXhk1JsryWY/05pIoeeD+6inqHNw=;
        b=M/gvSJqvUcgC5nfvjVW4yzLe+LqWAmgXjfAanpG/jxEfz95aZYb/xhbaI+kcIlhSS6
         9w91i1UdQsCbk4z+rKgXW/HH5G5Yq7JtssLQu6wm2KXKoI2hEF6Ji2pwByvb6RNxn19I
         +jN19dGBI13mHFdVxXoQWZBsL8c/8MdAp88NsO6+8fNhhZDxG44adgNo3QSIlXmoPCXC
         Yl9AlukG1faiO/4X2lPLT6u+9xSS27qBZ+E27XGYVNpyMq7iN3xMa9TUzkyUDrOLnSOd
         KV0t1RtFe2f4I/OeroSShUpEUeChlCf95rQwj+aBPgsP3FftPv6NEm9OcVUs+bP9gpW1
         k/yQ==
X-Gm-Message-State: APuU4Z/F7amYExTT5ygWt5D7LcbQoDQhcYRkqR/jIOy/clG0TgFoOQG1
	P1Bo6Qpesg3BAoVkjToJIFK02kXOhwNPxNOzE9PQKZWaDPcbdZXVkiaQzGGtHzYvbVisgxr590v
	rpBd75+N5rvEUOwagcjR/pK8FuQGBQpOIMXXavswBRU++aUlR2sQCo8L4S62Yts9zUnQJ
X-Gm-Gg: AZFdTZfaA6HzQU1MzPyaA0nDNugAZEsbSHKvy0pdWDPcdZqEvxJ1YBNjdjBBGUgixuk
	z1JXMhug40VulgHgjT/YvOW76HrYSo8r3yXVKSMQsTgPDyCh5YsaaoSjcQzBwb/tFSyVVDtU31U
	FcdTJ7wWQuWwq+5f9cNtUpsGIBm8+xhqb9/eazQS2CvUwEfiPE3oUg+FDRjmbK3dDcfIjk2krr7
	U3T5FQMhVCuX0ETG3j442DVAmql2UBaulHC/cxL7wKRywk1wnsd1wbTv7wgbmp2ThetmxDvsXE+
	hVz/uwMWukk4BPtv3QIHVPfZbLs0VQBWVUyzM/RLDfnES2vO2+QTYW21ATnXsAKEMIw133Qnld0
	jKBZ/AeD5f8xcL9vqeUoTGhuuyCaOTzpsMTWPMoauABGt8RnIIDd9GE/EfgIcoAtwJrTDORU=
X-Received: by 2002:a05:620a:44cd:b0:949:a1be:c22a with SMTP id af79cd13be357-94aef31e3b8mr2492019785a.3.1797261396264;
        Mon, 14 Dec 2026 07:16:36 -0800 (PST)
X-Received: by 2002:a05:620a:44cd:b0:949:a1be:c22a with SMTP id af79cd13be357-94aef31e3b8mr2492014085a.3.1797261395725;
        Mon, 14 Dec 2026 07:16:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40acba17dsm2188493a12.3.2026.12.14.07.16.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:16:34 -0800 (PST)
Message-ID: <d1c91a14-8894-4059-acd5-388387b934a8@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:16:32 +0100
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
Subject: Re: [PATCH 2/3] arm64: dts: qcom: mahua: Fix GPU OPP table
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jie Zhang <jie.zhang@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
References: <20261214-kalambo-gpu-v1-0-9a526e4d34fc@oss.qualcomm.com>
 <20261214-kalambo-gpu-v1-2-9a526e4d34fc@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-kalambo-gpu-v1-2-9a526e4d34fc@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Z7OTFIPbkyr6T71XAbV4rWvbpQkT9ppA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX/N0Gqn8kc72q
 PaLTRkUdv2CRG4iKQCKHZM2aHyEQ97l9QVh7J5RHCfm33TaCoh/025F2955fx1b1VHZyNtUIccn
 UElSx2M+Na3tDjwvYfN/EG8duIw7UADllsDckiG9KDJYevJAAK6t0jab/6N75LefnqgCekyzksp
 X5Te0O+3skzPJwLirNY/QZODZhh4Wj42cOzIJyRQBTdK8OrIrWJsL+Cg+1eDkAuqeam0ghy5qdq
 AC5QDY77xtpd8n+ZyHo0yt3aSahnO2pUXppGOPTalmcyFWIXiwkcuMeXtohdZ7yLzAYrT/8uJUi
 a5q8BR/7r06SkvIaEBMP1R6yKQJ4bu5mkuBPzz0RmSaOlWxb2jVUBsKRTqWuGou7xGOeVpJTIOv
 8cghcPLC0zMWuT/JEfL1DEytDGnvDuOWSPskTko+hA64r4mYvPPTfSHISH8gyE2gyrijj/P21pG
 sTq5jgkWJGGK1WoOJSA==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b200856 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=RZV5228b_HvHySDvC2kA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: Z7OTFIPbkyr6T71XAbV4rWvbpQkT9ppA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX0f+sqciRIigT
 X9qTi4GtdknqNStN8CCeY0C/OE8RgFtRKzwmUCPok3EKU2wu38K4qJr+UZfDyuSl1HAVF2zsH4O
 SpubGaXscCbLBJ5CTRgM/2dFm2ZTxfc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140060

On 12/14/26 3:37 PM, Akhil P Oommen wrote:
> Mahua inherits the Glymur GPU OPP table, but its bandwidth and ACD
> settings differ. Replace the inherited table with a Mahua GPU OPP
> table to fix both.
> 
> Fixes: dbd5d59091f2 ("arm64: dts: qcom: mahua: Support GPU and GMU")
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
