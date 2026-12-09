Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827310;
	b=e/opGOIojGtMf83JYWdhI9FH+F6BLuMQuk5TFXLXTMADTU3drVq/vlIjii/yPG43Pi37
	 ++DW9McEOh/QSKFdX3DAcbokjSfQb0/oJj6KjqbiCgQe/xWphIAxnZ7rieAYjHDP5IXKj
	 HncSB54NNDXgRnGxY7Ee/rOEIIjS9V+OmuR6PUK8SNmnfxzImjgF/eVPqXBPc3Y9pFZNV
	 7t6mPnwFsBz6QloRfmX+a3WR41WJV1jxhEqSoqt99gkVkiGrIM7BO+OPsXFVoqiv7skm3
	 XwH9UcU06HlRHynJ3vg4FMKnQTvVzsDqHKzDqf9S4AdJH/6Czdzo9ez2/XUTqgWnrqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827310;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dx/gmBqEWKGJVoyp940UEiEDFDSf4Rd9PmaCU3X2SzY=;
	b=XhHBQ8Gsdeib2NZ6IeKXaOKZlezYCrGqdrkS0I+hGtY3cEQJvolT6l58TPqSehoR3g3W
	 y7k5lfIOiQZ/d466TZyKr5ObbZZZW7wG5FsOfJvE+mqF3GXxerY6CADb8Iv0fW3fu5jHj
	 xRWyJwG5YbiiQ/+dODNNTS+732sALPzLeWvuuFIzOAinKQm+niliFNXkKHd2MB48uYmCH
	 LFJCsQHvNZAMAYSQIeaPDbFZe1n1t9cDiMpgBBjovCDGnI4P4Js+zIB7p08ta0pwS0Mex
	 yLR8cXDxkupiPP3ENHcEVsxI/CYMNjXKcfr/MvFlurJ2cc3AgKY3rKLG7aT1P+fSiYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="KmBi0X/Q";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VbrFGaU4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9784C606A334
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 14:41:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9784C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KmBi0X/Q;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VbrFGaU4
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EIC7d931603
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 14:41:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dx/gmBqEWKGJVoyp940UEiEDFDSf4Rd9PmaCU3X2SzY=; b=KmBi0X/QAr0ZbUNZ
	E8/DBy3+oa1S+br/pZPVRRzaKd+JCvGKkyWXo67GlDaxzEAOHTkBWEmEshJQkIuK
	kOc3hXWM+AtxbYUwiSvcokyji+FGI6Cw3uV58hs8zYnJhNQ19avWQZ6YqF6tHpLi
	Pgrx5p5+VDUSvw7nV3GGovkzLak5fFCZ6XlVsdfFFwskstGj/jDVSEklxoiW4CIS
	gKbwDsbgvq+6RtD99ogeQDrG29beqyO279TV+vLJfHELNk7aOb6+6uByNg/Y1ev0
	WfdRq50ZVuGywjnwmHwdyV56r6ueofEf9yx0ryBpXpVtbjTfV2+Lu2oN0ovospZJ
	4mw9eg==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8mr83pu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 14:41:48 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99f15942731so10223241.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 06:41:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796827308; x=1797432108; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dx/gmBqEWKGJVoyp940UEiEDFDSf4Rd9PmaCU3X2SzY=;
        b=VbrFGaU4RSvr6b7ZBmRl1n9GX+QfsLpgFXV+9kaCSaUJPyqdhP7FwDsE/6xDhGfVcx
         l9XEDYvRMIhVPeodMM7IpGcFH1tTNEyUp2fWC3WstB58Zx4aBnsKTcPfo/OXZMerWLjr
         dlb05sX7ke2q5gdNmQmZ+mN+EwhdO4Rl9iSHpKIXQYLnj8Kj/N2ScKFUym7NJmjr/r9i
         QVb75iermKbPW54bD6e6IcbibYxkRI5YsRLfnymMSgM1ee/wgGs0y0Qhr88fcTbtu5ey
         dvdsy9FPumEWyA9tYdtNtSiiPoPkV5a8y9/DoaUFnLCqkiE5JPF28PTsO2t7zwqvtkR7
         smgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827308; x=1797432108;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dx/gmBqEWKGJVoyp940UEiEDFDSf4Rd9PmaCU3X2SzY=;
        b=2X3U7PUQ41rSE2vaHNVb40zV42u6FRL4Wlj03mNgoe1sXGMfVSp7wZkw/GOIM0Dw/z
         6xgommhT+YJ0NHhx9GLlku7kKRxrdXqHu1hyAk+HoWmNHEOENDkyk6hRZOueR8ndgBxH
         VDWuwhYidAlN36SmEcay6D8MjixCKkeMo2rfqxTdOTOhhRaBN1e0z8YwOg4Midv3qXcv
         wubBR5/x2EXdNVbT7fmhTV3sHN7nrTcYfTCWwxVztuJl8k/O7Ri3na5IW4S4OSi1OF8f
         ofbSCHd07dbJvVg16AS/3CMgk71O23/IyFbm/lpHOQjsWD+nq0xGj9COmEWBoFdQXbjz
         R63Q==
X-Gm-Message-State: AB4q+uFhysLAb5kjXR3SYA348/pGcdtuqtMBkvlQIJCv78hSFvjbvd5/
	7Bnx1aruhwoaYjC8qTPK7ybYdgk53RRfaqdbB86GPVOVr+6POl/YeZgR0vElox7t6/IeVkkqmoN
	SvEuvzEfkan+kAgylirW+oHDFhq7H5LlsyEKxQbWTsZ9K7POGSuYZwlIAc6L/Tn6H6Q0GAz2xJn
	nm
X-Gm-Gg: AZFdTZce7/SAqcgkdHTHHCtEmTSZH5ddyJFb24j9qFufqQ9BdYObMFoC1YN5IKupVTV
	+fCZ9HHgqwn+rAVIEVI66P/Zy4cWUtpVVM5qqEwcdjli5R0VkB5KseAraUf3OWgm54p6klKUP3b
	peZ8zDOCkYSQDDkU+Xic5mcJBMA8O0qXOMkaJdH5YtfCMwETyh+soCp8vU5Wh3wUOjdWhZxWROH
	6AxZJfVWHX6oEOcFhKaUdJttwvskCogUNm1aAf0hzsa4f4fcwra7ql/Slue3WSMqeDrn9vSMw4b
	xuCDDFxN2VLEPnsGNCTlFgOaOfFZp18mq0SNvPPpOK9kJyDUXX8Vg5mgUmXhHFn6prl4MioMT6U
	1KnlD6kkeecCKUmupHNbuIaYuWxS4NqGQoFWJKoB4PklnSsokjn8cvwNTwjt60UYTefpMRw==
X-Received: by 2002:a05:6122:362a:b0:5f0:2e48:e418 with SMTP id 71dfb90a1353d-5f056532cefmr588125e0c.0.1796827307564;
        Wed, 09 Dec 2026 06:41:47 -0800 (PST)
X-Received: by 2002:a05:6122:362a:b0:5f0:2e48:e418 with SMTP id 71dfb90a1353d-5f056532cefmr588089e0c.0.1796827307055;
        Wed, 09 Dec 2026 06:41:47 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597984ab9sm88091766b.5.2026.12.09.06.41.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:41:46 -0800 (PST)
Message-ID: <ee2097be-65b0-4602-aaee-eb1ed2f3124b@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:41:43 +0100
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
Subject: Re: [PATCH v2] arm64: dts: qcom: sm7125-samsung: enable remoteprocs
To: Erikas Bitovtas <erikas99876@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org
References: <20261207-sm7125-samsung-remoteprocs-v2-1-ee67548c1880@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-sm7125-samsung-remoteprocs-v2-1-ee67548c1880@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: LGI4zoBPC7X0R6CnlJWoLBJvtdxVLO9U
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NSBTYWx0ZWRfX39ANAmAsbuuO
 0+6yxCUImsi8m+a9JVJSVVrKg1KT/ioti7iHWplSQrChyBRMWERcT577LwFlwIRuhGnOdSufb8N
 y6uGjhfuwtX3/aYut2Gd6gS3cuYgjUg=
X-Authority-Analysis: v=2.4 cv=Z6V5j3RA c=1 sm=1 tr=0 ts=6b1968ac cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=pGLkceISAAAA:8 a=yWYG18yNwIF3Ul7jcgQA:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-GUID: LGI4zoBPC7X0R6CnlJWoLBJvtdxVLO9U
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NSBTYWx0ZWRfX6EJ+G35s+tCM
 Kqrvygr8SjYAgl+OXB+nE/TWYLA6fv3BCxT1x4XWvfBwWIr36ywKKBdk20vM0zSJYGweyGiKUEd
 u5aQ3Gq6vyk7gllVEZ/XBuQnJj9XAQ7ttjl7gjiPloeY64/jtaKbDifNqL9iY6L3aOdVSqlklOX
 VbwkeRXhJ0szOjbmkiOL4hZIrlH5mBgeUVyVlpfiTKGr7GdxR0J8OuBHVgfHg5FAzls0qtn633R
 aU5p0kASSJMHyMuIn86U75QrcPof4WvdeXxTFexFNVyS38Fr6UhNjfFP3vhGUOSVozH3L75Fc++
 nVOFArVdQPMhlH3hrLwat6m/t4VmQNAjsQhrhXzdibtcY+1lu7OEDQdPZWM5/M29vr3WLD4R7tT
 Y8BEaTZXUTMZJjmPtiBqJLEFdhGYdu694wsTDDRk1hVd47ESNhGiXqBlfETZ+a4HdvIoaTFn22X
 h46xWclHo+DuuUy96yw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 lowpriorityscore=0 priorityscore=1501
 impostorscore=0 malwarescore=0 phishscore=0 clxscore=1015 bulkscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090055

On 12/7/26 5:24 PM, Erikas Bitovtas wrote:
> Enable ADSP, IPA, MPSS remoteproc and Venus video codec nodes for
> Samsung Galaxy A52 and A72, and list firmwares needed for them.
> 
> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
> ---

[...]

> +&ipa {
> +	memory-region = <&ipa_fw_mem>;
> +
> +	qcom,gsi-loader = "self";
> +};

Please see:

2279111cca4b ("arm64: dts: qcom: kodiak: consolidate IPA properties")

Konrad
