Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593999;
	b=sAl8nfr3nAehgDXSjRbqMih9GOathPD0g0TeItWtXFQa9WdASgSqZf88/bp2Oilg6jl3
	 jDVLbCOgM4nCBuHNJ9OneyLe8LAbMAEU8mTZMxT9Q66cilbrvAsGlL8pimbAxP6NzSApc
	 K3sf84v6u4A8VtCTpe+PS8/w1iCCKfMG7Tg+zsp+OXwVseAS3T1kn5zQD2eCNq6q7fV4n
	 qT3menT13xlalUIMXCnsECX+0p/XR9183EjpKXBiugeg1ysa02DdQvVtMsLxnZ6tOM2k+
	 FjgGo4gG6fUbNcsICF+eOC4Ou3GwoeZn5b6eEKZ6yOOZFayWl21MzggUhFz65iQ/bAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593999;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ImzNw6AhLu9Nhp1FqLZ14UQztEmiwebAxCtxYms3EB8=;
	b=A7HYg+pnofZPmhXmfgW+J4odbQ/cp56NeWkRDQdaPwdyIAWUPIKssgguHxxqXJEigZuh
	 0ncKux86UL5pV7OBAinCgogIBQWZqKixVYabzx0ziHHI2joVSyrPhxv8UZj9FqONG7xn0
	 mjIRLudL3RqMrWUPJW8i7Qt5AmThuzk1B6gIh6r2jVqRxOZE396q7bgyrh2ebVWWrWCOP
	 Kbw2oLTaTBqQ26U7YvZcofyDePxE7NQHIQAsFZbsjh3mInrjCBtUSs5ZJG/n+1RVCfDRv
	 JzT0L3mKzgaYaQY3CEjE+kr0MO41+943rsLRxJgYOWrfjylvKUEgtGgyy2fYVQwTMYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mbd9XQEP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UnQ6puvj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F8E7606A33E
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:39:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F8E7606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mbd9XQEP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UnQ6puvj
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Pr9i3124948
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:39:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ImzNw6AhLu9Nhp1FqLZ14UQztEmiwebAxCtxYms3EB8=; b=Mbd9XQEPDPjX4Xax
	bqcyx59I5RcITOrn+kBTA/Qa2yHrSmRztzPXDAjudb9IfGTu5U8kzNTl2roCIj+9
	FalS8yUyV/jGJIqkyoZ8WUibM7QrqMjCqdMYFJaBW15PhYDRP4r/w/EMGe5p+IEL
	9E7hlWrY60Kz+YEgZDuGfP1x4kiz086v7PrYFHyAsc7Ga06k7xaDV70i0vQGoIzx
	/MPHd75zfplFbd6imv7C+G8/0Xa+QSA1xRC1/AVVaDYz6q2NMw/6o/AQFAyICtDm
	c1MfN/qOQ9ffyEaHeBa/vE2u5FsIbPQdlWweu+/9kXzXDiyAyLtA+rLskR7dEhRr
	CucWfQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea974r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:39:58 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-943fffbc5dbso41807485a.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:39:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593998; x=1798198798; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ImzNw6AhLu9Nhp1FqLZ14UQztEmiwebAxCtxYms3EB8=;
        b=UnQ6puvjS6FQE2G1gAFTLP6FdsvuJ/RXY7C0Oq/TzynXVd4oOK29yhgw9cCZDSmFC/
         JS6xApgq38LoRnBI8AK9K9jrefHbhJQYqwupudAM8EHT9Pb4nU0Sc2bcZsqQ9p7Y1Pt1
         XsyCqjOG/AbUzcW3NP1pMM1ovfDPOAZnGhF5HeUDvdJcN/8qTIx9Tj/C0rsxU76gNgcn
         vWw4/Rbp6+1h1dWxaFCezINfPbcBHXXlrTg3+OlwCCMoi80agu+k8RHlSzCeC+NjGPbm
         XlOsVc5k6crrDeLyK0EakJKF2WYEiAz4CbrSsyHysplXuk8lwBajq1ewC4R4o7/FJNFF
         NDuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593998; x=1798198798;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ImzNw6AhLu9Nhp1FqLZ14UQztEmiwebAxCtxYms3EB8=;
        b=IMjLFSk+R1rFhwUG745drOwl/SmMpKbWv7WOo28Pv7anE/exNXpYQnG5D98WHmOuPK
         V+mtMaWMooYvZ8vbHN4NpJJBdPy6XF/txGXlBFH6LfgLhPwnmYho4W23Nha3KpT1GU/X
         fQNGl1uIv83SEpaFbbmRmcFULVtkA26gH7j4dNI/bJZRUvz+zGd1NqmwsprBldDFpfFD
         U8IJev2UytmUr53VoCbMj2YOp86tqXNxx3/M1A3ZV89ubStDXo9WdrlbP2NEjoCH32r5
         MVowr4cEcNxDTBhmqCQF1Re0q6ToK5HgNCa4wIECqeYMjhY+nL4yvzWa2OZOpdixoSxV
         BdpQ==
X-Gm-Message-State: AB4q+uHGYliQdZolecEpKY612w5M2i3Al04igcbs0lndjiUk+qt8ZifM
	tE19SoA9RU4rvIHZO84MQ7+P7054lhUWVUVJCbDWwdW0meCD8+63G1O9FVxPrD3B11KfsUCUje2
	NR+nkmw3D5Zjj2TkE1jUw0lSu/r9A/8VJltqbj6tLoW+CmRVq0cMvAX1q3GIp70uleRby
X-Gm-Gg: AZFdTZdr0Dx9jwqvKslXM7yQxF0v2P51srlZBOz5lRgZw+i0ZaxO46bp6ER5q6pHL7R
	TT70bzb2IMr160ApnHxQs6m23DJHqK/hPLOSSLgxFEMmLW5zb/GmFPgvRWt6TSNo/b/otLiGnvu
	G+3k8Hsn3eqqTAEiHOgy9qQK4VDDeq8dxiUfNkVxsDGgmZwyF/6zv6RHhFu1aYUWXmucgSTHeic
	HUzuVna/GPlSgbsnHRCecZsKU7WU2Vgg6j++CWSy1nd0EPps73dr3naK/dbi2aqKbUMJVGYGEVp
	DMP+BY45u+ZGFoGRiNRrTJIQYpD7wVVx9OcVXUhJjHS3atM1E4o8Ujz3DhosUUty/SmJUE1r7lz
	4Chr+dTqyqsDBjJgZMW7/Qt4xFZBTnryiunPalyvXMRcr3qRoIhiC1X1m/zfvSfrG6zGMRBGWtn
	xFX9bLNg==
X-Received: by 2002:a05:620a:230f:10b0:94c:6d67:ecb3 with SMTP id af79cd13be357-94f0ed5dd18mr783864385a.1.1797593997694;
        Fri, 18 Dec 2026 03:39:57 -0800 (PST)
X-Received: by 2002:a05:620a:230f:10b0:94c:6d67:ecb3 with SMTP id af79cd13be357-94f0ed5dd18mr783861185a.1.1797593997106;
        Fri, 18 Dec 2026 03:39:57 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56c88b3bd4sm35682466b.39.2026.12.18.03.39.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:39:56 -0800 (PST)
Message-ID: <35b953f5-18b2-4119-9da2-28120455a2b5@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:39:54 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: qcs8550-ayaneo-pocket-ds: move PCIe
 GPIOs to root ports
To: azkali.limited@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Teguh Sobirin <teguh@sobir.in>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261217-pocketds-fixes-v1-0-3768eb15af77@gmail.com>
 <20261217-pocketds-fixes-v1-2-3768eb15af77@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-pocketds-fixes-v1-2-3768eb15af77@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX1XKKU3CgyWDo
 8YqSvS2jzTghBMuwRluYJzHBpN2vRpBlMmFB7sM5abWWbpztdSE8B2Pb4Tys2NKnjKmWEUgZvGs
 /sbBkZzvKldgRNgvBLmS1wcAISDhdgl7abqij09o+ymCNZlCpKmiOqjAfaQFsJbzHDHLp5lA4bK
 CuBN+AdYFXUfEfameAFtyCfjwrSY9quhAJTnmRSi0p0P+pKd4rduK1msiZrfamsy/QfT1bqpU7M
 V79BMMOxstsm0TPUVe1ovht8N74KS5P5XtEeKLcLrJEmBORGSUaoS/BSHabXaCpYVfcNOpJtY1g
 LqgSIb1Mkz8Kl+M9YLXgzTrQwfjqmILuCs8vhsJcCaygUlIlMNrZZZIsKZPJSpfbheNDvty+ZPi
 qO5BsC+Qll3xDBGsmyLZEjxGycaKmQmynb0r6iuUpK2tBkmyEdhruh2twQdS0K6kfjgCzjkgWT+
 WvErH3IDX+S1P6nb+jw==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b251b8e cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=ZCXqsfDxwJt8iCuV04cA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: 4nsRI1EbTmT0gFtoa18tnW1g7s_Dxx9S
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX2s0ynOHV2wre
 HznnprzIktBQx55Os2gkR1a0/P9pCo/k30jDZuuSioQrTssup2CRhRHiWHzHc0TuQeuWtfJR/p0
 TG3ymRCtFcnePxbjtg4DpjKPQxIEgNI=
X-Proofpoint-GUID: 4nsRI1EbTmT0gFtoa18tnW1g7s_Dxx9S
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180046

On 12/17/26 5:13 PM, Alexandre Hamamdjian via B4 Relay wrote:
> From: Alexandre Hamamdjian <azkali.limited@gmail.com>
> 
> PERST# and WAKE# are still on the RC nodes, which pcie-qcom only
> tolerates:
> 
>   qcom-pcie 1c00000.pcie: Reusing PERST# from Root Complex node. DT needs to be fixed!
> 
> Move them to the root ports like the other SM8550 boards, with WAKE#
> active-low.
> 
> Fixes: b1d387319cdf ("arm64: dts: qcom: qcs8550: add basic devicetree for Ayaneo Pocket DS gaming console")
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

