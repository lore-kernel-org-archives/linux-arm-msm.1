Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347386;
	b=D/1N8FGSr1boPRsU2kQAsezviA1hU1czvyKZE+1FGya/4LSa8f/lpI6oneN8mDvUC24P
	 Yx6voiSnLmW9qW4f+mGKeYtk4Dcd7yeRlGYdKsZK/LNyJqkiIfPvdOKgbmOx70wcrZUcP
	 lhM1yrhk9cVV/b+EL8cQFThs7UnVigM3+lse5rRnACx6FJxT8APKOQhfB9ppbRND3BpTU
	 yPgfUictlNadxHaiNBJzO8uun09IF+sIvbhFX+905eQCe+vhgJMZR0hekbVKbD3re8JUp
	 YDd+JFhXzXgleRgdJiRa4tpA6+rjpxB0NEfRcbwspfwDPOMbvImbk6snPBOinX0kHGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347386;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lapq2Y7XwpB1mVjYSDRMePs/fjRH1necAe1tv1Lk9kU=;
	b=SfNO9cl5C+ecERLFxXkrb9lJ1khdG8m5g2inizTM6a3uLlhw7JYnPYL8EXlQ2kvUG42g
	 0bVGl6TffC3xSRcrxq3fweD8lGG3QWHDvzBKmpJCLfE00CJNFsGb05exGt3kou66QjBLX
	 B75j+DaCHlJPpmN3h/Vso5fqhSF5ej70cm9FwNNhtyLL2aa8HsxSi4+SzH6m/NtkZPZcf
	 o22p29SxeO0TvJYJihNLvT8/7vqdyKH1dueq+19oj72jGEaeKd1rDRwyU3mENIIc28UDf
	 fZn90k0JoiOqhBIgj+JEwe8b55MSFUhZh12X5mtXcphUZSvk7r6IkUn5mLpDNPrxs/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nRArzLP8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SlcIN9mk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB818606A324
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:09:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB818606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nRArzLP8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SlcIN9mk
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1ujj3493873
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:09:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lapq2Y7XwpB1mVjYSDRMePs/fjRH1necAe1tv1Lk9kU=; b=nRArzLP8m2kms6WM
	Ej3vfZKwwKxqOursklTz8K3wOaIOnvvHG6o9G0sloxjsOOiyzbonisxdP6CEEqn4
	kfu+5DjxT9Pe7BrqC/wKoKX0iNEyoaUQiTEYwLWgZmgALF40WGizcDv7gnaIj0du
	E83R01X3aXBzlaKrom2eGT+OU6uqn5X85nyXNAyZHmYK24ryypK2qsy690S4LyDe
	KO74UkDT+5OZZ1De6aeRJdGtCMCIbPwxmH0Kk19Yloyh6U09GXfNBSI05u1U0icp
	y5RnhoS4bdBlbyxSEb+Eac0Coha4sOuWnpxKP3EgZA9iS3zFChptQNtwuouKMC6t
	hRPGaw==
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjab2h9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:09:45 +0000 (GMT)
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-716bc0e0e40so53066eaf.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:09:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347384; x=1797952184; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lapq2Y7XwpB1mVjYSDRMePs/fjRH1necAe1tv1Lk9kU=;
        b=SlcIN9mkFV0OiDLIS7wGZekVC8dbPmZ9Bu7XV6h8KmzMWC1NxK2MFobVCDCcKQl+eJ
         Tr/y3nk6KmWoC8dZtZVAQxfHlh/kniEzMtZW2SO1rBTkQCSbsB2/qKv6Pc8+8sFL+mqO
         2C4Q6KM7JPGM247ajd3BW4PeSUUPZycI9i9JTnrx1C4BQbd+TkFxaXPjv1brpHylHj/U
         qwP+83FYyezTYivW4x8CymJy+JZyfmWYXKWuKTwbCf6WwUWRZ+0OuYzKsdyWWQwsOeg3
         9A/n9lE11SbVr8489Lntt7/E+Mi8Qbo7MRr7W9xsxX9gOtX9hPGSJFBza14Ar3dCmRLw
         MtKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347384; x=1797952184;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lapq2Y7XwpB1mVjYSDRMePs/fjRH1necAe1tv1Lk9kU=;
        b=RnvYE2UY6zAHHc0ZFt6szJI0RKhnpFn78G0KfYHEebI0YZtXNuweZnkdJNOBhOJbG8
         tZbQxYadynOWyu70p9YX1PJnoCN6TWMQ+wArS/CWJUyWEtVEKae+YmY5E3bBdZ6YWr5L
         D7zbAEvCeunKK/Znw9bQd/sUg7ym+KHImaV64jF/M344ioTO39ykbwDzcNygXziCfTEV
         /pQfwKPRh0Z2p/OBNlnynGbdO3O5Brnb1KfBq8ulpsUlYXbr2rARdoN1UyA3odiv8x0y
         cpxFX3CbbYWs1eUkpoA9HKPqFZhWRwqrYRyh7dJ87lgDZ1hW+/wW62lR9SdadzrH0QSA
         nYOA==
X-Gm-Message-State: AB4q+uHCq3ZJWWgTR5OAnC5/FSKZB0psjlj4NgpEQ2dbDwtBIZ88dfqx
	l7RAXQpcRFGKLlLc/k9xcn/FFnyLerbHJldnhACWoHBZMJ/gYXu0EE1NgWC3j37WnofW+6j4fc/
	FJU/wNUeFi2vGSBjf+g7XFTJPGZktN3n7UNv8g68vhfVSMBFMEvYSWAVptqxbp7xmHWZR
X-Gm-Gg: AZFdTZfxN3swJ9RSTPXXEtv3+CokNbLbbdKux4PpXa3QwFUrl2kYQnTXsYhttq67w+H
	2ZdI5qz044Gfm1IZ6spGvQTE+IPIphy011MJ0+CFXi69uN8geb8KMoPLRPwzKXXbzksJVJ4t6zI
	eKJH1R3KX9FlDFPQwNdGOFC7C0faqeLkdio2RCnqhy4h7aSNvYTAeq/5Jp2vMIc/4xeRPh5ZxUa
	QzftwqsahBjLs9S7j0JU71unbwButUAnLua99gYSRuuY6ms/wUSzIMFBiqVRX89w03BRxQcSH4I
	t2oTxF5pWwE+OKI/BXOXtf8rnwkqLGirP8maFSDnXAkbJKHDFA5KVICCYjWGbTzLdFT5XaSaYUB
	4alzcCyO3VPgbkyn8OmEeAj88jnaXqweWuN0AcnkTKOs9N4VStddIyrbGSZhaxekoa+YNxJE=
X-Received: by 2002:a05:6820:c2cd:20b0:71a:ed80:f0 with SMTP id 006d021491bc7-71dfa12f405mr1954005eaf.2.1797347384312;
        Tue, 15 Dec 2026 07:09:44 -0800 (PST)
X-Received: by 2002:a05:6820:c2cd:20b0:71a:ed80:f0 with SMTP id 006d021491bc7-71dfa12f405mr1953963eaf.2.1797347383850;
        Tue, 15 Dec 2026 07:09:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578943f5sm68264666b.63.2026.12.15.07.09.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:09:43 -0800 (PST)
Message-ID: <17f843ab-3a85-4cd0-80e4-fc117c676014@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:09:38 +0100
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
Subject: Re: [PATCH v2 08/17] drm/msm/a8xx: Enable CLX feature on A845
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
 <20261215-hawi-gpu-v2-8-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-8-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX3olof2KfDvCO
 8HPU8Y/IZN2MWqaSbcra2Gec2sE90y5YgC3eSFuScYrFOCPpqLoZ1zpjPQLaUl/VyFHZGY6PYkT
 js2TJypLo/BnbD9EUD15is3B05OWV10=
X-Proofpoint-GUID: cpk36H-lrYpLIilXkMPhcw6M_EUds8gZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX8K+JGPmI4Hsq
 C4NuD5xPEK8YXhNW5OQdwnvs02CTkpXCOXLnswkYhK2itYJJb3WtTtayyw+fsJ9BwFuYaRNjc77
 +fRkt0sklQA6lwQfl9cebffdnrxXF1+YvKMXrJ/G8hzdojwklm19xt1qpXq31N3XJ6C7HeM7BER
 f6PVzZCzH+62CQcKefEhXGMuvG8K0oH2OchHg6Gx58coBqZElJO151oSsOFMmIUkOkkx8CoQaD7
 mY4fueAxDN8y4Ri2d+K2lhGaSfI1muZkaGNdKfbJhkoc1Bt3Mlx7t1FgQURMRTFi+Z4kGBwVuGP
 0stJgIfkETweyrtJDWawxQ56sw1hVdMlGF7JZPCWAAbVSlbY6PIbfcC0aLjEUGIW6W6UVZ3EYAP
 aQN2CVzl5AZbSt5xwwQBpC/fJa0Jog==
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b215839 cx=c_pps
 a=V4L7fE8DliODT/OoDI2WOg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=Eal5563yRDCgSl6DJigA:9 a=QEXdDO2ut3YA:10
 a=WZGXeFmKUf7gPmL3hEjn:22
X-Proofpoint-ORIG-GUID: cpk36H-lrYpLIilXkMPhcw6M_EUds8gZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0 suspectscore=0
 bulkscore=0 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150060

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> Add the A845 CLX domain table and the IFF/PCLX limits table to the
> catalog. With the HFI plumbing in place, this enables the Current Limit
> Extension (CLX) feature on Adreno 845.
> 
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

same as p7

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
