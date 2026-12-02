Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222568;
	b=bwbDVUwV6qaglrRY7/jYXUCRai1t2RuoSPGdaEmkwHUvNyCmOI7Rwcw2tXijY0xVwSEh
	 GkgitzHbwf9USWKTqdqaFV3tMw8jz1J6GgyhZUAY/dD68nvAtRaIC8k426u6b/P+iw/kI
	 c+bfW5nmRX1XSblb25EqjPzL2ZGVA5NEEs9OLRb+NK06De7tobvdCF2jz+1Vkl6wWE5Tl
	 EIGqVVND0X65APHNk8C2KWd9JFLSmxqE6PU5294xAF5ZbSZw6+vDBLNwGqbjUrD02oBw6
	 1UlAmdwOBDXNnnLbIkYYO0KyTRaQSxT4ZnUJuEy/WtTMxs5O5kzOoNy6dh9IMzjC/Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222568;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yrhTuSN9L0ikJneYCmvFXKHaqgEdal4U/VlX61pTLDE=;
	b=dxDIC6VmsFqUVPzZZHAWYLN1Bwt7fN6EQsNqQP7DDz62t9GIk0rJdBAspFvr7POhM7zo
	 mjAN/48w/srlbT1kjr8IULW6iayhghBd6PpwShZ3DlbjbaoNeVBSrKZAI3NlAecNmnhQQ
	 M6Xdr1Ewzd+nkLEuzEapLLQ61rr/5ggO6XLYor2D7scS0YA4Wh3QEJVVLgnZs7NMaXSkM
	 7h/rqNL5R+Wz3XSTR6QCM0RB76vNUPO1OmtuwB80RFYCtlO/6/mmEXJEPc/+iDecuZffh
	 qzbTP8yrFon3wYxOrKhsV4SNiDIFNB+junFUUTtg9fq9YYUfBGRz5IVApnQjuBQtc+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TZFtzOeM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WWqzrWGw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80E98606A327
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 14:42:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80E98606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TZFtzOeM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WWqzrWGw
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQBFA948777
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 14:42:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yrhTuSN9L0ikJneYCmvFXKHaqgEdal4U/VlX61pTLDE=; b=TZFtzOeMlTcTrySt
	bvnfZlUxQR9Nyo9MFND45ipx7hz0IEz8lJcC8pUkapQlXgXMIaSQpvPU4LnvNdoR
	Wn1prDCWiVNP6+GVftJd4uO5Lwbqo8EEBwm27FchTBKNCt5qA+p6/EO4WPVygrAZ
	oGFJn5cQwc09mwIu03tMjZ8VH36qP/vIN2gP+FguUYjCmRuuOC0kh3YCC0nk4tLX
	oN9hrhuFNuSPz67JYPFjE48sXJvgL2kXMBJKyvJW9EO7VhmQMbxrUPXWCo2JXgMh
	mAUenLU6t+MPAJI/BTsuMvGFmb67hYWU4ujZbRINPKNd4PzymeWM1wC7p2QSACeC
	NWaoRw==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahwjrwka-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 14:42:47 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5edfa7703ffso726419e0c.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 06:42:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796222567; x=1796827367; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yrhTuSN9L0ikJneYCmvFXKHaqgEdal4U/VlX61pTLDE=;
        b=WWqzrWGwc8EYcS9frgdM4N6ujurNpSzZLspmVRdvNyASrbFvIZNlwzmko1aa7wwTVK
         lgtjRcVea2dHeVrmy2ks6L5qiV+yrRttL0W1VD1SnUsSUUunxrb9KtDXrAh+FkdrdFYj
         rszEaRDOq3fhrfJTRFaHnNIKxSqDwqB3k9q95fNd/yAg+3Plqwfz5ifru9XSQZi0OoJG
         zfdb3CWwBnPdX9eN1IsDauRqScCQuVJjKtncmiwCTr+s58Y5CP7CV0MaE72baX4TW9rE
         DM5EEjOUaZrSxA9862F/uYV4y/2L4JYIV5QZeTplT1+93dzKKx3qq+CoMY4s/lmTkUH5
         Hkrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222567; x=1796827367;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yrhTuSN9L0ikJneYCmvFXKHaqgEdal4U/VlX61pTLDE=;
        b=LLbwC4lm30gGF8Zy8+NFrpAyAWPRSTe80qlhpvIzRQEQFxu5J/E2/L/Geszl6YQ8LD
         ld5qZM8rf2aiL1s1xFeM1620KSfbX6+s1uglIco3cq61iSU2JS8N4YfmfeUKUFFXjT8k
         APyQQlEPl/ms3jJ5nQGeqPsCZdrJ65svcwIzgWh6Pg7DoGFM5H6Uu+jliNc/zQ6VMmNG
         1wksjd+7L6QYE3VYH+ZVulPGvCsQaHiJhpQKgg1APaGN+5bmvp6ESAWzmqXeCeGyy4ko
         +7M96v7ERPnyPL59rPXI3Injpg++NGHQlYuFbxHm1Xzzt9mRWAXMIHeUxZ/Fl/xBs2G8
         TMng==
X-Gm-Message-State: APuU4Z/UozUvcb1Nr9H/btNpo4H3SWD9xrf2uZn2YdHzxrf3H2Bucwru
	dDfu1A6zMVIrYFkVbv2co9EcCCGqLicDBbCCtrDit6ZFsKSaxHQ/qKE6/dTWay4JVkEOVMb7D0t
	ARrpru6lUvGNJ702DCyIzZ/etlaH7PquGwdoZnqOsQPeToi347Xps9J0nfShWwD12W6OL
X-Gm-Gg: AZFdTZefum6SOVd6EiN5cG+BeIfjGn1ZWQ/hFBWzkVvNaS9TFwrjrNsD6R0mOUpY8qO
	CN2fCCEPcsG2xVLxLbVa2QBq65XirNrUMnaqcsiVnstgoTfUYUJtG5EI/BP6y76ztnP4V8QPMT3
	+zx3ByiE7yDyxsBh/b8eEZkOHPVUnk+zsAOHeMWq9vqB6nP0d1ph0rA4HpcFiRw9E4DHtRUoTzR
	epyqv6N25H0n3A6rlhc+efhQKN0GiBD1MSOCA85C08upb1Rhg5nLWWFAL8FUQpuCX/caMJZFcM5
	DpkH1lp6VWbbRTSuIeLBOb+7/w91B/p+OtY+IWsp/gjFgZqYWvDIXJlsW/L5w/0CPQ+8nUAV80K
	iO8sCTf9529tnB3wYZfAqXp41y/834ph1hDreC+vELRI1FiLuXsrfydzzlILoxyux98f2yA==
X-Received: by 2002:a05:6122:501b:20b0:5f0:98f:b8d3 with SMTP id 71dfb90a1353d-5f0098fbad8mr505768e0c.1.1796222566725;
        Wed, 02 Dec 2026 06:42:46 -0800 (PST)
X-Received: by 2002:a05:6122:501b:20b0:5f0:98f:b8d3 with SMTP id 71dfb90a1353d-5f0098fbad8mr505751e0c.1.1796222566208;
        Wed, 02 Dec 2026 06:42:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad010bcsm1406617366b.1.2026.12.02.06.42.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 06:42:45 -0800 (PST)
Message-ID: <70090f74-bf3e-472d-9dfc-031d0feabe99@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 15:42:43 +0100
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
Subject: Re: [PATCH 2/3] arm64: dts: qcom: Introduce Seca SoC
To: Yadu M G <yadu.mg@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <cover.1795517711.git.yadu.mg@oss.qualcomm.com>
 <d92391a0b2ec19bd4d8ec0c4eb988cb0c8176b28.1795517711.git.yadu.mg@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <d92391a0b2ec19bd4d8ec0c4eb988cb0c8176b28.1795517711.git.yadu.mg@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: ccpii6rUUG2wyzI3qZPPFuNO5TsQx5aB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfX6i3ktAocB5OC
 nyhoeGubkXmVEKgtQnPrYRmN+/fgnZkTMk6HMV9NlOPNbSes5SBz0sEgX6yS+wwS+MDahQdUK8M
 P9zzLdyrhQuWU7wbOIXZHZowG89K7wA=
X-Proofpoint-GUID: ccpii6rUUG2wyzI3qZPPFuNO5TsQx5aB
X-Authority-Analysis: v=2.4 cv=JLuuIMKb c=1 sm=1 tr=0 ts=6b102e67 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=y6ohNTB4ITQ3M9P_CM0A:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfX1rzjuQuF1R/7
 ONaPnio4NVklDCcGC+v0V6Iaeq6bBdCKGhNicOgtFNoT0SCliPB5mcrtiaya+WtX+QxIlGkoaon
 RyY+dSVEFc55bDd2yc6UuW5rPbh8VksgZUzR98prUhfvnjHdYGyTkxeBhtkNqSwzyA/rGhMACd3
 1uetG9TpArSDd66WB3kIoqbb5fF8y7HS8x3VHpw2kfcKb1/efD90ZtLec4KPiztuk4kGuYnpj/9
 RVdJEqgjJ7vIJ57MOCWgSyPLSJ7+5nzLxQ73LMe3wFRDn3MEWQzCkBRCNr1m/Vbv/mSyvldjX0C
 wzSftwoOS3KEizBlNnSOOF4Ljpd2EnfoqK0OR4T3tfjS4PPoFxvC0mkb4eKa6NqvZP/5G4naXtx
 6gd75Uh0QHLrw80I2VzCXZ2tEdXZNHRfFSj9m6VTMEIQNFdo3f8dXMUE/Xplj6I7o36A0DylQBG
 6Nd70wXmekN3mVfF+1A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020058

On 11/24/26 11:55 AM, Yadu M G wrote:
> Add base device tree include (seca.dtsi) for the Qualcomm Seca
> automotive SoC describing the core hardware components:
> 
>  - 12 Oryon (qcom,oryon-1-5) cores in two clusters, with PSCI-based
>    power management and CPU/cluster idle states
>  - ARM GICv3 interrupt controller with ITS, and PDC
>  - TLMM GPIO/pinctrl controller
>  - 6 TSENS thermal sensors with thermal zones
>  - 3 APPS SMMU-500 instances and a PCIe SMMUv3
>  - 4 QUPv3 GENI SE QUP blocks
>  - IPCC and CPUCP mailboxes
>  - PDP SCMI channel and mailbox for CPU performance scaling
>  - UFS host controller
>  - Watchdog, TRNG and TCSR mutex
>  - Reserved memory, SMEM, CMD-DB and firmware SCM
>  - PSCI, PMU and architected timers
> 
> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
> ---


> +	memory@80000000 {
> +		device_type = "memory";
> +		reg = <0x0 0x80000000 0x0 0x80000000>;

We shouldn't be hardcoding a size here

Konrad
