Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796605858;
	b=klqHDWEOJc1lyett5Nv2+9ppX1LA1i/dX6TB6AKiAWi281uPVnO9kbXVtXKe3L7LTah4
	 tzb7y94kSLRue0UiVA7gC/KSoEwpSLVD4BREb11x1hZDXenqKSKzVswH0UX3gUzilRsCi
	 t1saZP5zWiLFAp53oii+HmBr3gAYwQUO+QZ4yCfdXvyHQB9VX7Em9ijX22Ivs+bExehF6
	 oTxyLnOsPO/4AEi/lvVz8JJAaBI8tSb58JAoUFNjnELfvyuoOxxQU4+u5+g3gM+AmRL3y
	 GlHcfnrMYExnablCZ+X4YrVLPYbsDw6892q2X4zvy4YWECd5SAWgxXhEPi5fKiEG+OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796605858;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hOWaaekZrgFvYlykBe8VXo+mJPJLc7PJ4ZEIzpUUbnE=;
	b=36iNdq0F4I0cFRwYAKrzht/zf4yzVVhU0XUnEFRy/p1HR40aAqTqoiHxg3SjRSAzAxTL
	 EXD+khl1qtanDb8gH4tOiFEO3QYKgzLqrCAUbpOFSsDB/MfId43d7tPAC6NsAoBtmjwxa
	 0VFue1OaoIJcXaWa5xX0FaIIKz7QZ50ptGVEyRdqhi1h4XJyTJKq7Rc9yVioJ6wUt6eah
	 gFyk9yEKl7scRTuNpbOYvvtMysVgMmL/GASERA3bQPCx+lzx7dQTuQ7aggERV7e5pnF06
	 PsGVZ1MIaCxuG7FGjiyD1VvGWTCvLwrnxYkinwAOexSzIhblB6IViuWekZaNpRYRlww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kahFpdjz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UNLSPxDz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94682606A32F
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 01:10:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94682606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kahFpdjz;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UNLSPxDz
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7071Ov1499845
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 01:10:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hOWaaekZrgFvYlykBe8VXo+mJPJLc7PJ4ZEIzpUUbnE=; b=kahFpdjzr7YwlYJd
	tv96nGV2pvUCcUMIIQpH5hjTivWT/uqIwgxc+gllSa5CELKMlO1M1w8bl+j97c63
	RZ237ii8WyCQgzwGBu0EXKw8bdbUoOs0crBbTrhNPjcT9Q+kIAvMw123KgnjXoVS
	IyyULJVMuOYtKhxf+GE4XqcLBIioNa4ZOjVFkJjB9qrLCG/r6nNTJ/XWa9H/ku+i
	4+4w2pi2L69koCPmAfDQkjVANSOkXi6zmv4+TwUxIyOKz7ANZOxaDZ3+3xcY8kRs
	FTeA0ZAHBEokxdAhvA0jKWG3YCLmHAfU6J02JXHyeP6HSPyr3nsFb6o4vzCi6tcQ
	8cjZlg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnj4vdd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 01:10:56 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b539019e1aso2581434a91.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 17:10:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796605855; x=1797210655; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hOWaaekZrgFvYlykBe8VXo+mJPJLc7PJ4ZEIzpUUbnE=;
        b=UNLSPxDzPoDqr/CiK8HwVsa6WRw0TOsfrJ6ZEtvsyA5LOuyaRMRAnZOdY/iKQdIdFz
         Ej9WidewuxV9fUZUuS2B05zQh1ltZUWO75QoWa1ofxR9e0O1InlDI3bi61z9rNyLKyPY
         QHd3GwfjzWkfqlComAwsZiAuM2Z37Qhpwvmm2o7g5Vw5kT69eSmTftqTadu8aVokvvhb
         U42oo8CWvRJNwP5MRPVDAc+oLoQWaip0Q8gzqz40nVt36mg32fRcz3Ai0z+ki525/KDQ
         RCuN5hv7SCguudurtpJUILN0/seDihQqts2t5z55uwZxjmXaDYDwPMg9mw5wWt8GclF5
         pInQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796605855; x=1797210655;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hOWaaekZrgFvYlykBe8VXo+mJPJLc7PJ4ZEIzpUUbnE=;
        b=UvDwix20QBfmXZ60YtQoVNJd5F455M2BDiJ6wF5LP0J30MVHBH8m1pEvWtK8D0ezOv
         UPhyGyzhPufX9NiP/+sUVahkk9Cxgw25ZONq9MxMpExK85rsOhSbOYDV4ZkZfffkJhwO
         HMjHmk6XKhpq0DLAMai1n3W081HBwwH12dyv457lA3yFThx9cAx+0vIYfpsOLiEiB2+c
         MI8LDlBP897CiDQb3F7BcWlz0n9Vm+81eIIgZbKHKwmyS1DXoCyrcMhe49uGcnnlkQw3
         /nSBZk8pt3XZmU19A4r/9NcR76iaMYhAcL57u2KjIT+ajsbR4zvrnZRqkrmu8SaoxZUn
         8EPQ==
X-Forwarded-Encrypted: i=1; AL+hErEs4eZ15MDGhLDrn/0R3mA2EK1Ww2RPDkCnFXS0yaB80Wawh3K0Sr8YbuTLP4Bhg5FU6gX4181WPoeiCvNE@vger.kernel.org
X-Gm-Message-State: AB4q+uEfGwfJrGrR4HedQ96PNMFytHgMlSLraT8cgckGYjL/p9W6k0nQ
	+b1P3h4QX1JVQyZdYu7bH8aKyuYTU7QtWtf0pp3vTe6rH9qsehFuAvMpKMIHSteBKpemftKKG8A
	sL92O8t9tqPPbDd8+zmQVwNNIo2xHUaOeXkXfdoT8skIgddkBrR/aYaTkuZSqOZUnJcVo
X-Gm-Gg: AZFdTZen+MCGJ0aCU2ZN9fr5GHRfp4SeyfZ1trCJUYuB22DoU87VM6Uykp9Rzl5OPFL
	PSDpPVVb/wKaWXVWfohMzRkqAckydHbBtE1oxRKDWtYHx5nCtlkJtuPcfdssgG45nM++4pLvxSq
	7FrcgM2p0U6c7Yk+oBiFioCQP9pZQjGeeuaMICTmpnwTMn4HVDCgilTgTRKsyE7GfF4C4Sk5pKd
	oGxtLRop/bOeK2B4oLJAnsskoy0+hzgjpKw4nn0CJ7K9IPyxe0Gfz5m6vHcZGzdUZlvRxfKeRJb
	DoBHprAk/UbHUwnO2w7Zuwiki3SVM8yT4CO0tVPMBIHzie6TWBobvopdWOJe1lNUt4IE6lSpW+J
	/GLLrV7YYsp7B0XMBZl4Q/9j7kX/HWhJqflaWwhvZuO2/dimDeYaJ61L067kJkYAswPqg
X-Received: by 2002:a17:90b:2e48:b0:3b7:e57f:ba82 with SMTP id 98e67ed59e1d1-3b7e57fbabamr3245929a91.29.1796605855263;
        Sun, 06 Dec 2026 17:10:55 -0800 (PST)
X-Received: by 2002:a17:90b:2e48:b0:3b7:e57f:ba82 with SMTP id 98e67ed59e1d1-3b7e57fbabamr3245886a91.29.1796605854814;
        Sun, 06 Dec 2026 17:10:54 -0800 (PST)
Received: from [10.64.68.243] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddb881b3sm14155578a91.2.2026.12.06.17.10.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 17:10:54 -0800 (PST)
Message-ID: <cb8ceb75-821b-48b1-9b14-7a4c1b41f8af@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 09:10:47 +0800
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
Subject: Re: [PATCH 1/2] dt-bindings: arm: qcom,coresight-tpdm: Allow
 arm,primecell-periphid
To: Joonhoe Kim <26rote@gmail.com>, Suzuki K Poulose <suzuki.poulose@arm.com>
Cc: mike.leach@arm.com, james.clark@linaro.org, andersson@kernel.org,
        konradybcio@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, leo.yan@arm.com, jinlong.mao@oss.qualcomm.com,
        tao.zhang@oss.qualcomm.com, jingyi.wang@oss.qualcomm.com,
        abelvesa@kernel.org, linux-arm-msm@vger.kernel.org,
        coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261203145953.1889-1-26rote@gmail.com>
 <20261203145953.1889-2-26rote@gmail.com>
 <d6e12a58-ddc4-40db-9037-6993bec6bd5a@arm.com>
 <20261204203455.16-1-26rote@gmail.com>
Content-Language: en-US
From: Jie Gan <jie.gan@oss.qualcomm.com>
In-Reply-To: <20261204203455.16-1-26rote@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAwMSBTYWx0ZWRfX361Pa+yFkF6r
 6ZNS6AB3g7ScYwW2rsK05VUbqWbnG0h/s5xTiKFodWeI7qXJl1qxnxhtnKdVG9cEEZkNjD9yToz
 rjwbbRybIcIcnfgYzfgb3rdlXBQQSiQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAwMSBTYWx0ZWRfX2iDBOx+vn3zq
 8/07Qy4cphbykPDanQvdKGY5tzIIUvOVTL+HzYBV6j/l0HwoQbXF91fX3IbUdwkQKE5jCGbkAtt
 UQlp+wm+Jgkm9qzCyZqxWAto1W53G7/6QUMCYx5HMBKZij8JJpx9Yij8y5V56F7XuOh26t8Wtpn
 wnrTEnTPUVOjQzdJZMftZIjSeM9ZzKbYnUWKVYHhShFs1xkJhM9CQROSuQ7etY22JObVdTrFOlg
 8Rl9KnLEHKi7ZeG7l87bwXBY5UTfxx4OB9swkAH4fuHR+RGw+CAJvPucGrclYhzWwUaIbZwU32V
 xOKbxhvA6pCFP5fdAq9N3/OI7HK24vwVX8UWNDcxaxHiz6x355srzDXEdAHk+81kXE8EV05nnGc
 lmg9z9cX8WNjttphyTx7yMKThKPelOTJGdMCNbK2d4miiXK/hOlIyyVP9ZZWW2yu6fr/9UpfBfO
 WYs5pV1mbHf80SOEflA==
X-Proofpoint-ORIG-GUID: lFiF6BWeujvYmf-j05OzpcGPh66SmaV0
X-Authority-Analysis: v=2.4 cv=LJbz05W9 c=1 sm=1 tr=0 ts=6b1607a0 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=Yi0U0nCl-qdG9Gu2zWIA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: lFiF6BWeujvYmf-j05OzpcGPh66SmaV0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_07,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 phishscore=0 spamscore=0 suspectscore=0
 impostorscore=0 bulkscore=0 clxscore=1015 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070001



On 12/5/2026 4:34 AM, Joonhoe Kim wrote:
> On Thu, Dec 03, 2026 at 05:12:50PM +0000, Suzuki K Poulose wrote:
>> Do we need such DT bindings changes ? This is indeed a documented
>> property for AMBA (arm,primecell) and is used by the AMBA bus driver
>> alone. What is the recommendation ?
> 
> Hi Suzuki,
> 
> Not anymore. v2 marks the node status = "fail" instead, as shikra.dtsi
> does for its DCC TPDM, so this patch is dropped:
> https://lore.kernel.org/all/20261204202341.1456-1-26rote@gmail.com/
> 

Please mark the device as fail. The root cause of the issue is about the 
power domain management of the device on the secure device(commercial 
device).

Thanks,
Jie

> Thanks,
> Joonhoe Kim
> 
> (Resent with the original Cc list; my first copy went to Suzuki only by
> mistake. Sorry for the duplicate.)

