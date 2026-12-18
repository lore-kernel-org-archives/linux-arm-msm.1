Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588560;
	b=Ah/HVk9/xrEKpqFM8OxzI82s812qSSRRLd0Hy7cclQwz7mmCrMCPMiuaF6bYyD08LYPs
	 6b+K1Zq31CGQRayPuq9oJdNLj4bk3fh30dopbTqYJmibJ25mVLjmKQdkPQBtDkDun9+M2
	 HmchhTqU+9seCHFtcI/egMZuQIkNbzlYcTUd90DBZQZL7vFLDHMVCsmK7wph+sPTCloaK
	 1mBvlVxbAZfWWOtpDZ6IlewlV7imJUY9Opfmd1UafpmoE1cE167k4ur0UProXq4YW/Vjf
	 lI85O0su0v+dgLMe7CA5be/G45benxE9cXjCCzImWC2t4GVabC4S15jimGpR7lbCgNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588560;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=B9fylXgBOvzQ3auvFexX/3LRAk1s/3gbajfF2Uzk+zk=;
	b=IJ/Vxp2EyoxDjSY+oVMUpfc4zXQq62Xi8dibbNIj9fmgdTpcn3GfmxiDm3Dqc0alqRBJ
	 ZDDFSWyFBvcDMA6ur6n/kFNu6ssbLzdGOM6onnmxco2kZfWfmLYJiCRz+1gmLdixqcVfj
	 uvlV+A51FCyMeF9vKTitpZLlprEd1NjyYkeHz2liWqPJ3YQOeKXoOIjRY2gDMrmqmgWWx
	 4k09Wxg4yi71FvsrijyTcuc1CbjMPaZIFcq517deESQKRSeGaTy6Qs6oRXLP00/Kcefih
	 mmiFj99YO8xf2W//oG5hkT2gfoTGPCMKN1D0kO0XIJmUaDdbAYKdCUqbJlLg3zBGFew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="F7MVPs/y";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i7JfNXA2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7B35606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:09:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7B35606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F7MVPs/y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i7JfNXA2
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QFnW2853766
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:09:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	B9fylXgBOvzQ3auvFexX/3LRAk1s/3gbajfF2Uzk+zk=; b=F7MVPs/yJ0P72E1p
	R+IAp4+hvL4wnM6W147wbOza59iTw9ajAU1eCAZ377A/dJwGdrjtZa5N9X0VFyt6
	jM4i5xSeXaC31BdB1+tuZhNaJpL0P3IuToYYJk1hBEylafPmngrIfjyW1U46bh9n
	RKUoNclMox6hUyoQnbNSHaPLsYLcmD6FGIlefKlGQq+D8syyriyPfnXRPZZm5fsc
	aN4zwAgjFSJd3g2N8jToEZNMVwUN7nOAsTO9OEgd+VvgIuT6gcIaCXbzYnh2L5Jd
	4XAXb+gbDhxV0wlaEgtTDsIdpRtbma2mCVExjVX0sqx9bsuoePZPqPtTQJSCxV4G
	XPOq9g==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb8vys-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:09:18 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso1602915a91.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:09:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588558; x=1798193358; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B9fylXgBOvzQ3auvFexX/3LRAk1s/3gbajfF2Uzk+zk=;
        b=i7JfNXA2hU2RhxBaIg3mt9hRDk63twAn8+Z6E2sLAQf00RfMs+iylfAbOU+99hFZoq
         dzP33AoE+fuHTAgbzKwau/Nlac5mSdNQG59BuWTa3eplCK2/LfCXQKxJ6M/pdJrE1zZN
         FxIOfCg46UDlmnw3wiKIXM074j2GiMldPOQ82ramHc8JIMP8FDZEtG+QROuE3yEKTyi9
         UhQR/AklV1W2mlmtFNehp7yq+GLUCl4HvB1lebYqv04a9/VnCFBywbEPwOqtSgDq2NWR
         uQcKH+6LJ0cIxcSEoPuMBIzguEbeNOW66xb9qfNuphppojz/PCEPmZ0nWp7ODaxDM+lT
         wN1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588558; x=1798193358;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B9fylXgBOvzQ3auvFexX/3LRAk1s/3gbajfF2Uzk+zk=;
        b=qD3/SYkbOedsD2kEWdLVLJIR9Po8PCk4dfElZcODCc1ebDjLp+yuXNfCz6AUhSMiqN
         MUy6NmkRl0z58X+GMQs7iDRti96MghOUZywP2enMM4L2bvL6KbiTkp+FwSzg4NvduSwU
         TTRHBQdFeZlIyfFHHTBoMkDZQ5zl7+amZJvfTnGUJ3UviNFDdJ5ym5T7CnQgEqyNjuqr
         ilEflIlGxF2ekR/XDuNB+59KYHTf8z4bc0gnoLEk+mVboJ46wBHum9FY7FrvYwgUWdW5
         RhQA0U3fmqBuqqSdffcWtEYllMu9gLtuByG9hEIxbXYql0e17tAOldRUpb9H8Z/KXhNt
         AbSQ==
X-Forwarded-Encrypted: i=1; AL+hErFsiysT8+hMEBh4EibHNCLPPqP0I1eHHMm7MeQyeCzNvDrxrvCmTRVpaYU2qaaICApWZ5UNklUzjj5OSK4G@vger.kernel.org
X-Gm-Message-State: AB4q+uFz3EmdMDcCPig93oJ4sVCRRrlscG7aB0M/poDReWESC2I0/57/
	PFuc5twYtHkI4UbjzPmj5S6bJeFiAa9LxmfkM9rugsybHzwDFJ2CRUogSq5GxKzGPT09dUrFMTn
	G/Flzoa5TzlKOII1Y8J8PplW6d0FLVlW3nQORFz1B/TGno/i+jQxmcra0iu4CVWaWJGM6
X-Gm-Gg: AZFdTZdU4AaVqafxXKNv5cm0iCAVb1CKpzOCrWxwCBXG/lK/IKhVz8mzd6mwdttl1td
	YqB3G6BjrIt5ihrL2T5Huzx8QYjh5kHF7iKE3VU1+R9KXC+9XCfHkGW/ONT5g3F2nZGnneE7Zr1
	dHxxyEmCUE19PL2EaXKRIn2kyvhKdZKnnegMvDjvPDPveLCiimur1Zc2YggdQAHOHBgcb7s2aIG
	4+0jAEM0BydFxKN0h2tymAKxlfR37dcs6EzZ0FIG5rp/vjRHeMb9Ndb+W9g2g2irDyb154E2xRJ
	BwmcQz2uRtMTvbi7b2aYOXKng9+SqozkWzced7sAF8lIhCyLw0SPAEmCYlyxabqjez0jd6Mt7OI
	SBT7eAe/ayxfmTeR7DzPwDKjA5gHh3HpmUC6vt4NdX4IpCVt88N4SobIW1ANUbmByDi6uP55esC
	17Yog5X2qx4uU=
X-Received: by 2002:a17:90b:1b0f:b0:3b4:a923:a4e1 with SMTP id 98e67ed59e1d1-3b98f6dba37mr1205085a91.54.1797588557719;
        Fri, 18 Dec 2026 02:09:17 -0800 (PST)
X-Received: by 2002:a17:90b:1b0f:b0:3b4:a923:a4e1 with SMTP id 98e67ed59e1d1-3b98f6dba37mr1205062a91.54.1797588557190;
        Fri, 18 Dec 2026 02:09:17 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351edd5csm21353378a91.8.2026.12.18.02.09.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:09:16 -0800 (PST)
Message-ID: <0ca1466b-825f-4895-9303-8ee28796e2a6@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:39:06 +0530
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
Subject: Re: [PATCH v2 02/17] clk: qcom: Add Hawi GXCLKCTL support
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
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
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-2-25da554ab8bb@oss.qualcomm.com>
 <20261216-glistening-degu-of-agility-bddaab@quoll>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <20261216-glistening-degu-of-agility-bddaab@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: aWu1UMQus5l2kqpQy91_TJPXYkkq7wW0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfXw4iKKkA/JCPM
 g5xtbrYsrfaBGENcZSZieGB/6o482+BD2kSNuRpTOQ4Dm5YNaOranPh9vWUoEUVgmVX+dXw8Vcr
 d2kG2Cj8WxG/Wgtj1KApY18bFtHiQ/c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX8+wNDo1XHBiw
 ivN0bg/322TMy2R7HyReVToKjB8njIHUcoF0+iqCjJ/kTrYT8AeLXF30S3gX4p8b0A7W6kjpu6H
 ZltlvY9GIE48+U2nOnVeoQKiWKTT0TNrmDp2Z1OZzjJVYco7Z7+i29yq2aZL8kWWmbzHnebsiPI
 IT1N0BnuUfXE3liMoSKJ7D19G9sn5eqLpg9ESh0DS5GVsbwidh582eg8kw2uFp9g8TldJODpNK8
 HDkJln+BnMr/6CJfSBkh8s7alnk257Ut47zOJUKfhuO/LKmzC6mfY3ZXIKDcxtRJFEUHcoybDCA
 WDEpBQ71f2j8VS8MQ/mlsbdgpwbi4tKO4TmS58MqRiKAh6CT/9/aQHwW1QQtCxcMzipgeWX35VU
 tnoCGNhs1ebTYpzXzctgJmwp6OG+lum+Ijz/ztAwVuJuGn9fAp9Img8+Iol1SbLf7H5JL08AjHF
 JeVWXANuMqj2GIhRyVQ==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25064e cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=DwYImlasanY5Y06nIlsA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: aWu1UMQus5l2kqpQy91_TJPXYkkq7wW0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180040



On 12/16/2026 2:34 PM, Krzysztof Kozlowski wrote:
> On Tue, Dec 15, 2026 at 07:00:27PM +0530, Akhil P Oommen wrote:
>> From: Taniya Das <taniya.das@oss.qualcomm.com>
>>
>> Hawi GXCLKCTL has an additional GX Malu power domain at a different
>> register offset from the Kaanapali controller. Select the Hawi-specific
>> descriptor for its compatible and register both of its power domains so
>> consumers can control GX and GX Malu independently.
>>
>> Fixes: 96352d319e81 ("clk: qcom: Add support for Hawi GPUCC")
> 
> Missing feature is not a fix, since this did not have to be complete
> since beginning.
> 
> Drop or explain what is the bug being fixed.
> 
> Also, I see no reasons based on this patch why compatibility with
> Kaanapali is being dropped.
> 
> Combined with previous commit which also is marked as fixes and other
> patches recently, I have impression you push things to stable which are
> not fixes. Don't.
> 
> Or please explain EXACTLY user visible impact of this bug.
> 
My bad, I will remove the fixes and keep it as a feature.

-- 
Thanks,
Taniya Das

