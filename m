Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811658;
	b=vjVCwbIPiYjn2zBo9yRqAnsSEkqOeC1jrIYipN+NDjodwnTRhj7ynvsqzDR/ptbuz3dF
	 5g8/yJuVNkff3poEt4DZgdEdQViQfddrYs0QnV1Gh0ig+06Nb88Y34XuZjQH0Tcuvr8kC
	 KFcmmwIZvuy6Rp+HWR/JUk3w4BFs7qzGe9cEeucBEP9B7YSPCjL+LtkMvYC2z7KfEx3ks
	 za6pU+ovN5vJZyETBF+2hDqUB9fp2jAqM0y042LItzY+CEnHJQIyVeJgYFqvviy/ry2t7
	 6/ItJVNS/K+f5RBw0IG3aaALWQ84D1HgrMzkIrq8YlS4gOeWLwa3n2EZyUcyRfZQiSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811658;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7olu65qBLkQLXkL1tSV8OcVx8k31zgu6+H60auAsOTA=;
	b=Vsgpjf4lP9SGRNfp7AdkX3C306CVZK0Pn1sdaSOk6duts8N5EAyxWWGvzia19dq5Gnyq
	 JsfqiMBOTigcAZD0JVKkGy/vsZ8x5TtVXf/I9XeoQxp8LtkCd1vb4jmRuchPfrjFIipCs
	 e3GFnviurhzx1mFvBy444vK9eUnNaMEBLytfYRf1dhpphqOifvkpm7yMFoOF2Lv0DvsRz
	 ktqKlxRULSYiV/cdiCWg79raIshf2UVRe2JNv+ALrYdeN/lq0cBwjP/V2ErYjDuWZKTMp
	 w8Ry9VmpX1lK2ID2uDqXeu6KHQvNTIloAo6uciiKJKNiKrI9rTFfrLmKWwqNjl3BJUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D3PFeK8e;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IB8Ja+9G;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAC22606A32F
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 10:20:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAC22606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D3PFeK8e;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IB8Ja+9G
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aTbA1111182
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 10:20:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7olu65qBLkQLXkL1tSV8OcVx8k31zgu6+H60auAsOTA=; b=D3PFeK8eLHm0d8T4
	6OpQ2cZ/zigaM/OOboyrXvMD4q/IMRFi61rmRoYL8s1/7/FmYQZyhXux+rly1gJe
	YKvwsAQa+kl5myhqu/Bzu3UOx8pofkPRDYB9iJL1L2vaw4BqCyRR9ojJGiGiPg7J
	cIHBMZNvXLwZi+YVmUBMGoKwyUyLrtpHWY4Y5DwrLDLQOK5UHmuN4bqnR4umTsZt
	ihFPg0VRy4OwSCS7Q7H4uy0zRv3bLQgERM4wIlw2nObcgftoeA8jBQtT/pxukl/N
	EXYoSrUXbn1/m3cCxglMx4YuwAFgxVOpqOL46MokBaBqeRuGlO64+qYIYA0GTIf5
	Nux+cA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1b2qb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 10:20:56 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-536540909e5so1791911cf.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 02:20:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796811656; x=1797416456; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7olu65qBLkQLXkL1tSV8OcVx8k31zgu6+H60auAsOTA=;
        b=IB8Ja+9GZvA1J/50xouqTin1/djaP6/vgdQzxYBDvRUhY9ogBaeItuZoq86N+yLaKk
         95+KbqSUG8RCtN2MnhaLPSRU/JpS88E5B6Nssv0spya29oYRDUH3HquNt6/45giBjVHe
         Zle/HXyjbiP+cNY5IJlBZ3sCtJ9gnNOXP9MFsZhl5KmbUNgkRnppv6yanMDB1oa2ovkr
         3NY+5C9casbx/6KSlRb7osYbCXbzbahuSSK2jWnwWAB5a9pb+Ex2eO7vlgAhE2Zu7KXd
         6feItoh/6NufhejGxb5K0U9kTFN7wdClCD4TTFh/Rnt0RfBm5y5ubMjdI3+bIkfqpymU
         Ro9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811656; x=1797416456;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7olu65qBLkQLXkL1tSV8OcVx8k31zgu6+H60auAsOTA=;
        b=eYe7KF97LHqaBoctjp1V/djW+WboLkhb6hZOEwhNfL7y4TarzVHyju4DEThuo9YQ4O
         ClRf5x7+fM/R2i8sOGn63C2RSH3appjRxNVzIScl8dTLzldeZLQwpRmGc5koClHQv/lm
         obzhjOp1R6oYiHjjGj66/uJrIkBg0U3yBg2yLtP+rNfXbTirMlBqbI6ooWlrKmPvmF5+
         0xD7LkgrsCYQLZ48M5UXR7AQJt8Xm8+r/uhF7YnKxjrrYHF83PrWvseuqvrb8eX9pscC
         eSRCidqeflOQ8E0HV24pC34RP4sSTgn94bVdiok95ifZoPQ1eF+6cZYm0dAaBk3u66fr
         utAQ==
X-Gm-Message-State: APuU4Z+oYxBn20odQhXgk+Wt4P/qyLvtVfXtIkHEdWz05TTrtBwxUDB0
	4dJWb/YM4yQO3uC4yQWQltMjLHT9sVF9VU+VIrmbuhC5edWysrVB/iZz2oxYd5T7TfvvJhua1Xk
	yRIxtzGuRklYFXQg4ynpoLQoPMdhvYA6s7qu6KRXTvgtvLIEPOmoAq1951IMHPInKs+1t
X-Gm-Gg: AZFdTZedukZdRRxGL8iR1IvtE0PyoCi9MEFSHbSUTTs2H1ObyZhF7DEDJIMTAA66jwW
	7a3IiIGeSy4uwetDmPejw+hOB8kuCpc/C8dx9IUAz1okjGo/Q7u5qwH7xiIW6RlO4H5BfuhOuRG
	0xNDK6o95IJi1oNW0u/Fj9e0WfW6hyJR2toVzU/4F4XTYGg3p6wPvDaM97B5dQhK/MNKzWTCXZl
	nBn1h/nnfolFWfFE1XMvdxhLnBuXWl6jbxuteLcfi0DrLrl8mTJetYfCmOSzNRmazHLN3zOKgjH
	yTBHUWzR/mXIejf2X5PUgyJFym9E05RzdF5sN3LKh9N+CFpFBDha+v7fRWvUwSKOIGIhF90tUk3
	K2mVFLaJTl4uPSxuRoYm3ynQEg/TOPKNqJT8WXWNYoMJ/gKfP13HdMz/x9VHPqvc+HNpPYw==
X-Received: by 2002:a05:622a:e3da:10b0:54f:7ca7:1292 with SMTP id d75a77b69052e-55e850a4296mr8708661cf.5.1796811655979;
        Wed, 09 Dec 2026 02:20:55 -0800 (PST)
X-Received: by 2002:a05:622a:e3da:10b0:54f:7ca7:1292 with SMTP id d75a77b69052e-55e850a4296mr8708471cf.5.1796811655636;
        Wed, 09 Dec 2026 02:20:55 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c559798321bsm67901166b.2.2026.12.09.02.20.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:20:54 -0800 (PST)
Message-ID: <d05c2aa8-4a3a-4b3a-a50b-ecb6c807fedf@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:20:52 +0100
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
Subject: Re: [PATCH v11 2/5] usb: misc: qcom_eud: add per-path role switch
 support
To: Elson Serrao <elson.serrao@oss.qualcomm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Rob Herring <robh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        Peter Chen <peter.chen@kernel.org>,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
References: <20261207044129.1730979-1-elson.serrao@oss.qualcomm.com>
 <20261207044129.1730979-3-elson.serrao@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207044129.1730979-3-elson.serrao@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: tV6V5Qql1iNUPYX18u_wTanDevuURT26
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b192b88 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=MMmcJe5R2ypCNwiyceQA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzOCBTYWx0ZWRfX2oZXkkZK7+9i
 2vwX6ylDCYhaX8CUf14f2KIgBSNnKHoaWV8rgdOURmB2r+ZhAwMn0wj3w6U2NO1HeTWADCoL8m9
 TTGZKtoxTIKvGUJiNDJBRr4FsNO+7oF01+/Ds7KDtR5ESUWoTd6CPoBaXPH1ck526/x1kxqDsdB
 IGlRwQBHvl3ZiLMjrSn79V8eAu+OWJkHwBV8fnyP9idNSbIsc87nVf6RWjcxxHnyXmioizpm1VX
 z/NmkRKdLBa4eR8NGr7AGJAdkeR+fYy+M05Dxap4PGMx0+hgHcBWvGxXJgN2jqmd3HBt3a84N5n
 wLg1FkxXJTWdJRY8hHDKh3QTd5RlBQwyIM6PhPAvamWDi5GHb6q9GwNvXzOwDmvfog79cq8Ve4P
 jyOsc4lXBC9AXxzUTTom8MomJurpraPggnkbhUCr8MWsFncd4hVtYhazGha4Ft9FTsO8ShaZoLO
 KRGivDLyg1rInxBs9zA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzOCBTYWx0ZWRfX6LUtSKwNBTuK
 kZwG5/lyZn5qGW440QxAIXZnN0RvOOpLb4O2OxIBWHOsX/i9QmtNUWvy3kk4jNNn98a0QTunRV/
 tknS5XTiRJAf8j46xIwYtTQaP0ndZA4=
X-Proofpoint-GUID: tV6V5Qql1iNUPYX18u_wTanDevuURT26
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090038

On 12/7/26 5:41 AM, Elson Serrao wrote:
> The EUD hardware can support multiple High-Speed USB paths, each connected
> to different USB controllers. The current implementation uses a single
> chip-level role switch, which cannot properly handle multi-path
> configurations where each path needs independent role management. Since
> EUD is physically present between the USB connector and the controller,
> it should also relay the role change requests from the connector.
> 
> Restructure the driver to support per-path role switches and remove the
> chip-level role switch. Additionally, as EUD need not modify the USB
> role upon enabling, remove the unnecessary role switch call from
> enable_eud().
> 
> Reviewed-by: Peter Chen <peter.chen@kernel.org>
> Tested-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
> Signed-off-by: Elson Serrao <elson.serrao@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
