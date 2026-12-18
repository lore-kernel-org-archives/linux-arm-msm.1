Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593976;
	b=bx822M2gHB71YPAhDPx62KyOxqozv2wn0kQlaW4KhgD2UIimXHSAfiBU1xBmVG/jGrfF
	 6USQmFitGb2QZXVvIr6oIyVAeoy4qNwgdaos+stFqVLyv7/RkrlPD2IkZONAfDIOa2xoF
	 M6zMJoU/yG55zLDm6tDlC5zkc1Q8BtzBhuxFDbiagld/3IT/qGq/yQqhpUIFywKfhv/eA
	 IJW5UCL4Wa2EILmnpNvtBxL+iAy1QuVFvDX/ACjYkyJEUiF14n9yQUHFTrrnZwE/AdZhw
	 NCvxwIy8XsJ2cPsDgxn6Z44+glwuO3JkRvl8fZrnKBun7X/UhDZicP2Gi1mcCbVzSgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593976;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xCUvuehUkdkwmdi5qQHvCG4doa/KClQWgNgKWRqNTjI=;
	b=3P8LvErR5++lTY48fRYo+Wu8va9KyJlPRAcxov8t21iySZtES8qy+vfLJbTlWAeAP8Fu
	 07tkmt5F4RTanW22cfOuJ3j44TySkHEqw2PT+2g2vPrdM+fZ2xmFuvjtZdTqftoNAS/fA
	 q2ztqie4fh6IBVsmr/ecYAbxyyf2zg/pGG48624ZIeoytmGvuoaVSqAwICKauHwK3VZvI
	 DzrnaATcJSiUh0jT0WUK0sCOYaTgN43FrKJmIaHsRj2i6W3oZWnZSghlIzzR9d0lJKM9g
	 AiKuAA1FUu0HWIqM92+nrzsRcC93W0Lt33K4wXPOUPZ6QRiCiYHT+Q/H+2m/7nnR5EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bs6xSsA0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FyIPt3ka;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F403D606A688
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:39:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F403D606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bs6xSsA0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FyIPt3ka
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QJLn4067163
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:39:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xCUvuehUkdkwmdi5qQHvCG4doa/KClQWgNgKWRqNTjI=; b=bs6xSsA0j+g54hqS
	hTMk9cOd8wSzBp9mQ4iLK3x2Ure2pJJ9+PMf2nqYjybUmvyX4zG7Wg7vGkSSm2Gm
	H6iUL+jXfxSfdbmsHIB1x06Oy++a1Wn8I5r7z9ngE1yytL5lLQ2YLnILeek24ecn
	G88d1NsJgVuWWPA3jQGHX6CW2dWc4P4tdQRO60uDkdNXrtyERnssZun3leMwao6l
	axAfuetkrbTKiBHtTGpAjm33GCbHif0CTWwYUZzhHOCOdnGLOlVErZnANBW87HL8
	UxkFSxbFIwAdljg+tHzxUXhwAraobPXbrl7me7AcCBlLj7y15WMLP2Anlq3iG/73
	Ka0knw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp9qb8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:39:35 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94fb7740639so24347085a.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:39:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593974; x=1798198774; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xCUvuehUkdkwmdi5qQHvCG4doa/KClQWgNgKWRqNTjI=;
        b=FyIPt3kaFg0QtJ1F37tUWizYAg5Owst0g1d1I7aXkhozujXQJIarsC8x0zKS4xBzR2
         zddrc43601tE8Hxc2MhCWN9bp77m9KsRYo63NiHslGwwhxi8FKtTZItupK6YtWa9kgnC
         qgWa3QQfsGphWZw1lczN10rQ6lvJB5YHZCUxvnsWhqGh4FGZ/8lrSvq/WG44WeY7K5hj
         1VSnHGH2HpUnoD29mKPw7pMlyJ/McvTyH+3QK3u9LkQKs7A5fnR3oaiVgo5kmC8kKez2
         P8OyHCZ1NTFNyCFJc3+19hGrdvd5n4TIVKXUioT4Eh1ugJgFvcpr8QYkNfAVBLrIOFDm
         ZqNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593974; x=1798198774;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xCUvuehUkdkwmdi5qQHvCG4doa/KClQWgNgKWRqNTjI=;
        b=O/oRX2Iwro9z/GJGbsNMwrShAGt0SkeaRzOcRvPAuIdiXxYg6AohSYXCv57ZXPHzrg
         h6IrAdrB871WrcC88D8YQJiQYVVP/yqDsHs66Wnivtu20OFNTIsKv0X2wf6IFrvdp1HN
         LIMhvhBbIXl+rxRAC5Sj86mp8oF7HemSRxf+HQmqVyzm/ascg+4uZ5loA9WEr7xdCJAm
         cFUpzwY8ca5PP36aI6Y9+pRqbKcbwG134PINlVWD+yjI4nRHawH/zEenEtW2sbjKctR5
         nWj32iutWm9by6FvXRzVBVjBIjReApg861SK8E2qIDWeuy/UbPtgn/7Hd8o2dYvbFgs/
         KO5w==
X-Gm-Message-State: AB4q+uEejDPNCp6OH1JMIKneYvtuLMhPU8Tt0LarzGI3dVhYHeRkLLJW
	bJDfULlNByR1Z/C2aF8/ipbFzocxilyG/ientVy5nb1cnJrp3aV9BJkBXhAY8233TLmvZJHuc4g
	IGVgabwfl1+sC+lbUlmb+qpuGdbOVJoNyL+IMr69rSDICIypV0TTYxaIqrmc8kV9SzTuAIOVR36
	Kw
X-Gm-Gg: AZFdTZcuqwdVGtqhOhUkAzDfitispSIz6k6Hu4CBVrjOMviKJItK93NWbooo99Dvy3O
	uvuiqrTFxkJw4pbuUUS3QIPa3t1h76lxQcMmKqZjCp5zAogMKNVZzGjvY33BhCqtNiMvWu2aqsa
	gGMimvPRmgaHVxShuTzbDygycdayAonUt67+vu5tNVZJ0Bn6UATpJUGNt2ZBh0WdlwWFSXJfCnX
	zVpCHd4Z0Exb5983p0IInWUsl3kNtz4juCJ3m1tdLuFfFXPjL/yuvJ3wNCXEz5Ov4AYUKI+ORDI
	IXUODb3HwTj8zC8ioS4U1mRsW7rBxyq8Hgrm2jVWtlDA1L6J63HR+UIkAa2S01abYA8gEpvJ4Uo
	DQ0W+JaKcPBn+vt3twGulKHW/cQNw84DfBKnXZq6sJY3K3p6JyEaE73/sVLNk6JJUfPOPaHrdNe
	y5sTlO9w==
X-Received: by 2002:a05:622a:4606:b0:55e:af8b:e726 with SMTP id d75a77b69052e-56050a55edfmr85379591cf.5.1797593974397;
        Fri, 18 Dec 2026 03:39:34 -0800 (PST)
X-Received: by 2002:a05:622a:4606:b0:55e:af8b:e726 with SMTP id d75a77b69052e-56050a55edfmr85379231cf.5.1797593973831;
        Fri, 18 Dec 2026 03:39:33 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e904acsm256667966b.22.2026.12.18.03.39.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:39:33 -0800 (PST)
Message-ID: <140006fc-1b3c-45e7-8d39-48f9978def2e@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:39:31 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: qcs8550-ayaneo-pocket-ds: add
 DisplayPort audio
To: azkali.limited@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261217-pocketds-additions-v1-0-f7bb09360b0a@gmail.com>
 <20261217-pocketds-additions-v1-2-f7bb09360b0a@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-pocketds-additions-v1-2-f7bb09360b0a@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX2PUcjPmzBJvP
 +lAajUee4iHWQCtwGtqDkRueMa2grwd5k84RGHMWFQUh0wYqvjVpU7/Ri90vgmD7ayVWiMic0W1
 Z959KVa1M9d8nJ1BD4E8P77vDUJqWbk=
X-Proofpoint-GUID: B4yustYNfIRKb-PAnJeQtOI0BgTp5lE1
X-Proofpoint-ORIG-GUID: B4yustYNfIRKb-PAnJeQtOI0BgTp5lE1
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b251b77 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=pGLkceISAAAA:8 a=jloyXPPdimJxAP_sZ2YA:9 a=0bXxn9q0MV6snEgNplNhOjQmxlI=:19
 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX6uOqA8DwbY08
 zlyDuyq12r2Y9J0SOYrs8hzVY9WKcCRxBUbqivWRF6/BmyeT0JlG24sU3F+92QSI1VRx4XUW0zK
 RJvEQMjb/TOHGXYD7P1ezSzh6nDZRyBFpii+iUNvy0PYSd+zSj5zqc6x646gLtATpuj47bzFyVf
 dva4ex3eWcHVrh0gM/n7+70e+BVJeLaGv3YpCbsOR1jQRfe6VZnlXDrAkN7f5HF17eMKhBuMG+s
 mt2uFZrIXpVTViFz+QNW1vupLGKRXcqOUaYf0y4IpxuJ4S71872mIFppfucFWQPnxE/dYhh4qeZ
 YuMAN9K4O0vraN2BXx6xTwt0YeuTIXvJGqu5eWGbFv9uIMcAKKQb/Z1ezEyBYjU9xAiI9s1gObp
 7MTEv+miD2KS6hen9gjWeF5Si3q/5VMQnv4d+N7nc5lLlqGJjUGGAq3N6P0BK9swgiVfCqNFlUj
 4O40JU/HP8moEvdFQwg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180046

On 12/17/26 5:13 PM, Alexandre Hamamdjian via B4 Relay wrote:
> From: Alexandre Hamamdjian <azkali.limited@gmail.com>
> 
> Add the DP0 Playback link so audio follows the picture over the USB-C
> DisplayPort output.
> 
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
> ---
>  arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts | 16 ++++++++++++++++
>  1 file changed, 16 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts b/arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts
> index 044c25ef2753..e95d6dbe399f 100644
> --- a/arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts
> +++ b/arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts
> @@ -234,6 +234,22 @@ platform {
>  			};
>  		};
>  
> +		dp0-dai-link {

Please keep the subnodes ordered by address

Konrad
