Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585341;
	b=CP6x/LAAFQA/o3Me/wfUfZbdVIa957lCBo5KaSHB+TJYWBL2TWmfAhpFG9XtLRmQstsC
	 aZCF0RmyrHnN+063uZk84hUgYoI0JYbXrtp4MJUqS8k7evGqZsIlomg2wIxSCO2sco3aW
	 IO0nwcCVLrvMd0htTrXhECv9ePQwEliDSKKPQKyMZkKvANh+pyDvHsu576BUmB6gB3MeJ
	 mIv9Vte8onlA+ktj92AspR7nzcauemx4rHfJDOLZfPsDt12rRHaXYPNr6+sox+Y4W1uHr
	 x8xRDpNYOTaPY1DZ3TMRg0zfQD2t6+XDArEBCNyNvJmS+DAyvaNcczt4MBoVPUX3AMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585341;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LO9ffif3MXImxFQiWpYn6xab67+jlRLKxnqSOx6V6bM=;
	b=QF81iwa06Rh3AHyiHiBb+x74h8jcblU2cueA+Rny4v2B1gT0zu1ikWW3dt2GLlG3fLOr
	 2vzdDMM5EbkKPSjpitqhaBgii0BFyfIXgjlnh+d408zFM1qdUFwalned3YBgKdz66VMrn
	 PbY3pDBKdj1e4OL+w0tz5Sz2sNVj2uxT9LgeIVDIMcFg1hbW1USiiPiRsqcA3zrRfu/k8
	 RCFfaWK/JYv2m6/LjP5zp72UdD1Ekpj4zgg2W10btZhXWUEriWJcDaabV2IvqPKOOIgrR
	 r30RFaCkxpazKrynNvCyky0r9pTkXHy37bBBBzEPUPc6eFyH22tus2aE7olpfs/6wNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=akxO118T;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mvccn5cV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6379A606A32E
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:15:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6379A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=akxO118T;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mvccn5cV
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QDcf1837517
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:15:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LO9ffif3MXImxFQiWpYn6xab67+jlRLKxnqSOx6V6bM=; b=akxO118T/TEKasLM
	tScq3L9+xw+jqwHx64EnTgSti4RrlZLLJlgSzJzP/v9YpzPMkgjP7wOQOkqimmX8
	YY4ThjP2HEI43cDeB4diUnTjkpzwo1MEWajnJfJgrINpPhdVCWDXCpDl05pZ+P/w
	SKMW+tYP9TlVgC84Ms3XHqMOxQyAEV5YpjoGteafXfxJzajq4pFfEjhH5m9tLKKf
	eYd1Xl/3H/LsHPlXwyjDKxTpOS20zVAkNEG+XtW5jrftXBk9HVFbjKJ8GB7Sg3Gc
	Sb0wQLg6C8J+m2ZJcK1BNkJ7Cf1Edopr5mqrapBV5bKTtIcu2kMuKcoQBEOLOwK8
	jtVJsA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a1ucx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:15:40 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9493e89d4f9so296826885a.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 01:15:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797585340; x=1798190140; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LO9ffif3MXImxFQiWpYn6xab67+jlRLKxnqSOx6V6bM=;
        b=Mvccn5cV5L+hPgoULh49u9mpLDYRrMAldt+5QAQVLZa24sQzPRsArO4RazpnrMxKNO
         NxcY3O3ngBKK00w7xElZl197a3icUk7ce45JWSxZIW8ZUOaJcQh76M1OdAhr5rNwJXD5
         EBQMdmr06jEVuEtZugagiai5Myu/BywI3ljxh7rTRjBhgYc93XkBHuMhmNQjaL/+Vpbj
         NV3I9ajszSGIODHomGmqI2KdcByBX1NnwSMDUuC7367XCYTsqJCy6aaaIMwFINwkPHF+
         nb7Ws3s7cM0KtlC7WFcwOPL0qZF7IyhWM5OWB7uuRpyOugMX/epFMSatJ0jVxbLgit9M
         FH/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585340; x=1798190140;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LO9ffif3MXImxFQiWpYn6xab67+jlRLKxnqSOx6V6bM=;
        b=1RfJfspEN4zIAapHk24j7ma5CHekIZFijSloWkazbSWvYJ5XUIVywVXK/Sei0SfHrN
         CIPtc7SWT8qVjvkbrxJsX95nOuZzwpBG+9EtIJnn2J4c4UGKsK0UZDpJpHAuM1qTMtVo
         DrYgHZJAr1eyTHSbvwNCHJPoUsqcY9OzZqnkFQR0RrNbF6+OMHyFjvSFpriSjimkjZX2
         dKCWWILBdMLB04VP9jpRvVSdhHeqmKUKwHD/KJIlR4esanH44ZvcswnXWEIOLmph10y8
         VajBdkpGE6JtxKUQMucRn1uSPWiAo52if8/CVH1HRqRvTMLhISQozJ/9WULN0RtAFjUu
         ZdwQ==
X-Gm-Message-State: AB4q+uHzYlKjoumowjqbDnmG56ZyrsESqzxfRt9bVHruLDpKbx9SKk90
	2SA/v6JfJNW5FZ3ayyLeQEdhodESSu5H3XDhGGM+Rk9IF45sbJ+h/HKOhMbrADQRy8B55l4EWrk
	1zliK+QFijD3MMTYJNRBOHuldzKMwwIR5CLJr/fXdDkmiBgjAAvcdiF31hrJRKI9eUmhqyJKnjH
	JN
X-Gm-Gg: AZFdTZfEo7Mux9G/FymlaDntfe7QZXds8UFE81GeZgD3yHiFXAm8/TyPaCf3F2GWV71
	zBtJOhRMzYGWu8pRujzP0O17RmMxvJcQ/oqwPgLhYhcg+DRP4R5hrcf6uAV9vUX37r72nOzyl9d
	sMQf+uu0HvrwOxJvt8wEMS9xHfcbvRljsobeH2LeONBucUPdf5Kyq1tX5Peqtx/12+ee5JLy92M
	0dtORTXveSnbfk2C39QgeVRPc1ALPqWU7EHP08DBv23IzquwTbnHGxAb9Ic05KcFR9Hbd5KNgKG
	CMuUiUAtyg+rjDJioqeS9A7wM5B93YKG2xfiRdbMln1rSDIapK4ngUyOCSaFh4aSDjJbc0bnoz6
	l/2gyw7wwefKiGJwVoWvSwCUNq849aQn9wTZpbw9BRvS7sCLegrMBn/hit4Bt6b+1Jxg70HPmKw
	Xi8ojcHzn4rJvmbhKRTqaZFw9e
X-Received: by 2002:a05:620a:28ce:b0:94d:817a:353d with SMTP id af79cd13be357-94f0f233d2emr908606085a.5.1797585339559;
        Fri, 18 Dec 2026 01:15:39 -0800 (PST)
X-Received: by 2002:a05:620a:28ce:b0:94d:817a:353d with SMTP id af79cd13be357-94f0f233d2emr908602185a.5.1797585338932;
        Fri, 18 Dec 2026 01:15:38 -0800 (PST)
Received: from [192.168.25.64] ([94.155.124.210])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56c6e710desm29581466b.81.2026.12.18.01.15.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:15:37 -0800 (PST)
Message-ID: <099d01c5-23f6-498a-84b2-4e2992935c27@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:15:34 +0200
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
Subject: Re: [PATCH 0/2] interconnect: core: Add an optional commit callback
To: Atanas Filipov <atanas.filipov@oss.qualcomm.com>, djakov@kernel.org,
        linux-pm@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261215093620.3244788-1-atanas.filipov@oss.qualcomm.com>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <20261215093620.3244788-1-atanas.filipov@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b24f9bc cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=eGCDHFSXubCXFTSSGhjuOA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=rrvpFksajBFMGxuNnpIA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX/1tPOOsy5J/R
 MCI0xV3gXwL/7iK6pSo+zDKLuViitojjyG0QmgFYv6Ith80D1DFO8W0f4zSIvNZJ+HG3ydg1Hie
 jWWgSR7fMF/I2X2Zhxc0BWAFyPMm6tZDz6PUYHb7vbZQtqtRXC1fggkqZTxOFqrFb9rrUOR2nvY
 3pEpNXTZ87HUVzc2Y/x4OyQRq13GSg0WF5pVntPrg0VUQXuHXWnzYVmgWIU0FmG3biW3OroKJ5R
 FttKvGVK3CoSM14F/sg8E1Zm3lx/zM+VVEBvqgqueBvyqI4VAFa4HHojCURU/b7/uiyfkOtIn2A
 uSJTmYV80nxOq3N86OCE4IoJFcogI4uOH5+SEzoORuy04yPbwnmyIxL54P2//02AtkADz+iN/ac
 xIPkW/U1oDRDgEDijnytdulxlAD8YSVoMs9ldl3+YBttFEO6UhVd8fJZXRkcabVHRq0fMx29lgU
 MDNonUE/aDaqDm+h1rg==
X-Proofpoint-ORIG-GUID: BbFTEtbViGvTLId7-TBP_N4v3zsFm3pt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfXxsUYImlBsPN2
 +73jgeE0eH3F85UJvWkfruvEi5FTb0pyTJD14cdoZiMyghLL8YK6+ssRYdeWyW8ui+lP0efIOf4
 9KwH9X7yHzBKb0+M3giZ/Wae2reMRMY=
X-Proofpoint-GUID: BbFTEtbViGvTLId7-TBP_N4v3zsFm3pt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180036

Hi Atanas, Thanks for the series,

On 12/15/2026 11:36 AM, Atanas Filipov wrote:
> Some interconnect providers scale clocks or power rails to follow the
> bandwidth votes. Today they can do this only from set(), which is
> called with icc_bw_lock held. This lock may be taken during memory
> reclaim, so a call into the clk or OPP framework from set() is not
> safe.
> 
> This series lets a provider split the work in two steps. set() still
> records the new state under icc_bw_lock. A new optional commit()
> callback applies it later, without icc_bw_lock held. Providers without
> commit() work as before.

I want to add as of today there are providers calling clock API's
from set_bw which means that they also need to switch to this model.

Apart from that i think that the documentation and guidelines in
icc framework documentation shall be updated to say what can be
called in set_bw call.

One example is icc_rpm when qc->bus_clk is used. Other are all
icc-clk providers. 
So it will be good to have follow up fixes for those providers once
this functionality land.

~Gjorgji

> 
> Patch 1 adds commit() and the locking around it.
> Patch 2 lets a provider with commit() leave set() unset.
> 
> Validation:
> - Built for arm64 with W=1 and sparse, each patch on its own.
> - Tested on RB5 (SM8250) and RB3 Gen2 (QCS6490) with lockdep enabled.
>   The test used a provider with commit() and no set(), together with
>   the other interconnect providers of these boards. Camera and JPEG
>   tests and an interconnect stress test passed. Lockdep did not report
>   any problem.
> 
> Atanas Filipov (2):
>   interconnect: core: Add an optional commit callback
>   interconnect: core: Make set() optional for providers with commit()
> 
>  drivers/interconnect/core.c           | 98 +++++++++++++++++++++++++--
>  include/linux/interconnect-provider.h | 11 ++-
>  2 files changed, 103 insertions(+), 6 deletions(-)
> 
> 
> base-commit: 0caf783ff13f7742f816097f9beab830026a5983

