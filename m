Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328023;
	b=uQqVg9OBvjk2kgDA3crJWimVHTotRBuR04lf58QlVCuCCg1bFL5q+SZKY99NlC+DV/VK
	 ctKsV1Z81xXYMPkwfkRRYBC9zpvGRJdfv297urbQMuKWMH57wxCI7hJ1ygr0zcb8SEPVp
	 eQ73XRTs8KeqNINdWW3icZdv++sjtdBpYcWisvqQsp9KwMKCt4L/xiGx3Rc9md92CoJF8
	 k72TuKcp2h8jRUZkNk+2nUSLCk8DoaEI/jdhJwe3iCMFYMyrm6XLZILtWD6fRqxtx7hhK
	 jMI17CDQaIBhYf7znVBU0WOromXkzBL4ZNlcpFt3pOZ7qznmV5waRk5a2pywaLA4etw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328023;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Yj9gxiEfzx9KsL4L3cAAnzP5RHYIqh4ldYfBsDbq9kA=;
	b=f959SUe5NvLoeUOGx2ANtJrkU/NO3orw/GNDfaYJYRamjmDxMMIIKz+7j94AWk7BNyhT
	 VD+cAVL1LQMLXOTm8W0IsCE9c5Dmk80yiFjiMpSEtFktFcDBUdB+ZP0hMBh5GCVBGwb25
	 nXy4m+ko1VicA5nxms39xOzv81wg7SzPQofIO5CDz5IshPmgdwxNOvYGmfGGjNwRCNBsw
	 D2gzop9tJNu/VKqUHjwEEEL4IsAcTSgIwvcz3YNg+NXRuJQ1VrP+cgfqC0gDIbvbgoJFK
	 ZBzkac6HzGHn97UFTCjZWo7H/Jk7SZxJL12giBa9Nv4/PKa4CET+2fA4qoZXjznpX+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MSRCJ0qy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="S/q59zJY";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D935C606A68C
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:47:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D935C606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MSRCJ0qy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S/q59zJY
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8xS1g3215731
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:47:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Yj9gxiEfzx9KsL4L3cAAnzP5RHYIqh4ldYfBsDbq9kA=; b=MSRCJ0qyZmPy+DSu
	oj5kpeENZGagHjPhDJAPPavRkU9TuMMz0KhaGRHHKgMjS01im7ZkzAxR2sE5K3rI
	n3HcPhpHMLqc2rTePGWmbT8IBSN88o2mvyolUp09mryfsa1jRw0GTEgWF0qnI+y6
	OloLpQVav6FMhFGwbGkNMbtZAIHV6EwbG8VBf4B5SV42xA8PZWj9vMeV8xVaeTcH
	ac+pg3Bywyup7soR4414IvWs47vbP13GXkFVF7C2v+qpc4XbPUvnqyUWB0DkaDto
	ywWaaMVSwSfldhG81dE1R9l9wTyrrRHB960yizDpWcIMpc/uvAVgvD6YBUwxXaTd
	MCyOPw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gtjct-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:47:01 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55dc507006bso1506281cf.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 01:47:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797328020; x=1797932820; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yj9gxiEfzx9KsL4L3cAAnzP5RHYIqh4ldYfBsDbq9kA=;
        b=S/q59zJYeT6lO5rEoN/B7yFg2Hti7V71+Jo55DGkwuUZroJsxZ2NEWNX+FIum3xyUq
         tDj5f0e6q0K+4/p+P/ORZxGVrHg/o9TWbsS71gR74CLIPtZgVO6TnOGMoVk0smTtPh6W
         ES3U353xS8DukuKhsnib8gfQxnb9W4Xg7kBrp11P7nzo4p1ZkwYNwMO4XJT7rIBxXzf7
         5a4ZJBBpu5SqJYHSCP85RIY9+RaQjsXx4ZDSSEnIDaPCd6KqBLGoVmC7DThLgLdu2/YY
         DZ2yhBdtKztPZ6toeZMBog3EzpUSh7ZFJkj0pCfCXfs1BCGF8e8ASNINeAffbl2XafEW
         XpeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797328020; x=1797932820;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yj9gxiEfzx9KsL4L3cAAnzP5RHYIqh4ldYfBsDbq9kA=;
        b=1ZPL/zonfMWUvcw3pJJUvsAfW4LEE5VQivvAQI2x8lFvWhQ4kRiceolJwP2Dc9dO4v
         TTMModVqj/GtqXBfSWBK6bXm4rInfKq53k2rq00cJRgwvIPvqn3wLb13OxPflQY6WXze
         5l16AB/XJUwy91n3QgKzVm7Xs5YivGn86Mdk/EGxrFOyc7cyfYgGIedxrcwrChrrTx8y
         Z9s5q9+Z2Ux3pvc7C3OKfgK2IJEAgUAZ3GiJYTTmuy3ruMf919g56Z8t5sj6Hw+uH9s0
         uJ5UFVwv9+PbeOdgVahDu96wFDejCGJXHkylYJTkGZYZVsz36ysY2Pk6TWOLHT8B7f7I
         ot/w==
X-Forwarded-Encrypted: i=1; AL+hErF7DCA43XL4BzvJ2Z+4CHAh+pauegwUWIkADTEV/+I8c5x2muGZKMvnw9FQftUj7wPm6/1qKkMeV6Mzps5A@vger.kernel.org
X-Gm-Message-State: APuU4Z+EbPVcvDJgqpPdaMpNrHsCHRPV5AIZ208UtQJORKbm9UYS+kgz
	p9G3BJB+7gruXalthVJ16UTzH+Kw1myY+QkwUQdN8oSRrG7Ve1o9tLCdhGbWvucWjEerPoLbtZd
	HQpHVq/ZvkuvZC7W+l9q5iIKAkKAxbEdJh0SRba22FV+gELdhCNXOFzVuuvYu6Ro+cujJ
X-Gm-Gg: AZFdTZcElnoeMDux7JdPUe7JAOnhW8pNN5yDulBlI9pDx5eP/naIr/i9Qa6DXdXyHZm
	ZusAH+Dm390tDgaV4NO6aOQMbx3BezA0gi2FpeAjhRJ4BNw7vo01qQ4ZXbRDgZoWDDvJcxkqR2u
	cy0DVMZp905RXC3LI3dyzOIVKogT23je9Wdm0N4LFDPFdoU2HyBaQwSK7VHIeH+sOmjPHlic8/N
	Wde5Sa0sjxFMmkWrQUGGxXD1JeP865exNQqxSpgysqs0FstvqZafm97iN8OM+225TsV3i3jKNFu
	WzFxdQed+xE48GCfqu0yXOeoKCM+CiYIWPIEZwUGHRidI5hGPfyOttaYvg/L2+xxER9t3C1dBqI
	Nym67fCCY5s0ZMxV+TgEzwx8RbS0r5qQEIZRoHQD6GVQt4P1vRIiZN2/BSj/l9gaRJpDIqgM=
X-Received: by 2002:a05:622a:4d87:b0:54f:7ca7:1292 with SMTP id d75a77b69052e-5602ff82c0amr35945901cf.5.1797328020068;
        Tue, 15 Dec 2026 01:47:00 -0800 (PST)
X-Received: by 2002:a05:622a:4d87:b0:54f:7ca7:1292 with SMTP id d75a77b69052e-5602ff82c0amr35945071cf.5.1797328019478;
        Tue, 15 Dec 2026 01:46:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657363e80sm39882566b.7.2026.12.15.01.46.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:46:58 -0800 (PST)
Message-ID: <b4d5a964-2f0a-4091-89bf-28b1b2287257@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:46:53 +0100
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
Subject: Re: [PATCH v9 7/8] arm64: dts: qcom: Add initial support for MSM8952
To: muzafferkadir@mainlining.org, "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Jassi Brar
 <jassisinghbrar@gmail.com>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        Krishna Manikandan <quic_mkrishn@quicinc.com>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: David Heidelberg <david@ixit.cz>, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-remoteproc@vger.kernel.org
References: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
 <20261201-msm8952-initial-support-v9-7-06eea7c97f69@mainlining.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-msm8952-initial-support-v9-7-06eea7c97f69@mainlining.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX+VZ+IQoKR4jM
 X7ulLDu7QJEm8ZsgwhdtPlwzidmXmnf2t7+9dHi+b726lg1DDSmyiPwviz/lrz/ehXTpRQrFN2g
 XLrxzGX3P4M3JvqSM/ouyKdy27A2/Sw=
X-Proofpoint-ORIG-GUID: cZzzpxffe2U-Y42T9TZwyZcK7VpwjpCC
X-Proofpoint-GUID: cZzzpxffe2U-Y42T9TZwyZcK7VpwjpCC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfXyyKcjaksR9eO
 DwROnTvxdBwGb0HkQVBn9Kx71S48NrUn/NyLMniNsgF9YJvR6KN0n8wYjSracgzPAE9LnybK8e6
 s6CcvcY0ceahk6eoqfY9/GE4lLNjI2LUsyScVQFo/LeIig9lABrZ+xBvbcNme9wU9bKHPdujywW
 ufgO+Xopc7JEk5V52h/CVVeVqgeTtuKsFWmzG3ZG+82Sc3azCQNpUZwALiSfTT4YaNLFWCz9OZ/
 X/mQtn0ONrhCf+iRL8LsSTczSeqH8YvvLTqZQGoppUE7RX83lMAfwgSzYsqhsrBapjr9Z17wgP0
 U4x9lbvPSvIIgrHA8UgGibQdZORuatgYdhV0IskNc9SWN70TtkoEt/yRzUStU1X6cyHO4V5HeSX
 +5Cirsc5MT/uU//aCYmnofb3Vnkksdn3I9/8XDj6M69MPY9eN14xUsRunkZbOuzvC4OsogOnQdW
 /DHjIW5431JS3j4W+0g==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b210c95 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=OuZLqq7tAAAA:8 a=EUspDBNiAAAA:8 a=WdQf8cBVrmNyLlXc6-YA:9 a=QEXdDO2ut3YA:10
 a=TpgoBOgV9RAA:10 a=kacYvNCVWA4VmyqE58fU:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150038

On 12/1/26 8:43 PM, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
> 
> Add initial support for MSM8952 SoC.

With the other comments taken care of:

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
