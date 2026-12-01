Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128930;
	b=VBsGnwNlM1S5tjlJ3HXVNq6TRSjvpBheja3LBsxr7mfrdiOTX5DSe+0x5GwBO+OtlRCU
	 3ohdN7/RJ6TlLjmyeaHcPeaynGhLTedBdJqc4PTykssZAOdTBY8PBvsMRnA1qSm4Zp0zx
	 X4hGbU8hUK6eFCZ7IH9Qe/yYzrx7i0j+d8ntKV3hrOJTp0NN1eiQeAnKe5wesjtpxaysF
	 0pp4ct9Vco2WL6THBrXjANPqZHiDIthIlVD5QRDMCLFY3i4Eff1u8n6Q3Pu2JCRWqukwb
	 JVAaOYpol/2MVBHvGyjlRoHhHO7MPvYiGvrAME4+ozSXMLh7fBj9iLfBJm9TFv0uzTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128930;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vjCDzW4BNYkrn295pRvy/QT2NykCj2j8IsBqOTCEkLg=;
	b=FnoQPvZLRlLZ+h2AyiN+axpzILZRzKLRzN0NVQKUhoD8Zb1opGZ8gXUgJZ7srmz1Cxxp
	 qp6othtKgNH32w4O9yahdk+NHP8n+csNoT2zgdsIrifkz00x2MEzcoDKixUNL2bQ+5iq6
	 BBTVOUjOdAcDvYU7qiaTuFs86qwRTSVvpHU8vN7beHeH5v0kdW3Cwvc1tP4pKJkDUS31X
	 uDOqSl9E+1VCn21AbBNYtL88SR3nHZHE9RJj2Xcg6VPNfN++f2flHsIWw3MTrpX4RX94E
	 thmWRQzX9K2l+6GtBmEUD4pfKKYP9yIUNdgnU9RiwXnDQ80osbuY5HmBt4QqZ97HxbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KSKqkStv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eV7GVSAg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC0CC606A325
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 12:42:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC0CC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KSKqkStv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eV7GVSAg
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQAAw455633
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 12:42:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vjCDzW4BNYkrn295pRvy/QT2NykCj2j8IsBqOTCEkLg=; b=KSKqkStvMBY+Z5xd
	fsp+yinA/0X2r9cOJS9g02FJ+S+g25R2bgJ2GjnzN7WauTbIN5zRQxj2vRStrIb4
	AbWLG9OWuoNbGB56XVFLjlz15jGVFE+oVxQ+oWFyNkUazIXq+o4Nf9oLcogd5ZPF
	5h8OihLiP+8tsVW4y7scc+76k5EIvuoUjKqUD5CrxPQGp7FbYuUbAQ4iM8omLFLd
	snu8mqW72C/+E/0WuOVPMBljmc1kZGif8OnveBWS7jjEUiaRAX7BT55Yt5b8jc6f
	Xne7gfQg4lvYmzZfjXkToQDGp9rIKz63FBC787ejPowAQdJqbFzTQmhLHgCYUiJH
	20kaBg==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth1u1a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 12:42:08 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5eab0ea26afso467976e0c.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 04:42:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796128928; x=1796733728; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vjCDzW4BNYkrn295pRvy/QT2NykCj2j8IsBqOTCEkLg=;
        b=eV7GVSAgkdN8u2gCE9aCryUkv6WnQwNmp/OLtsQ8v1Cb3Nr34nUmpv5CoMNIjMMMUf
         ENVXQbGxkBfcQodLQ/YKRw1xGcLZNe/gk2/FTwLJRUb126J1ZKR4JRkWTuHxW+Axn6CL
         QBf/8UJot1QKQURez4LlcZNDWJuumRFHp1lGpib3/rfymo2lWQEtlKsXkJ9gygaQc2qz
         DzQcK75l6Se2K997RkHu8zgsdM42wUEVFdHD7y/Na7LzIhE6aOdeMUuwnX81d+gDFdEm
         LQTcdID6myfPONnL9y08sCjvgEXvgtwG8QY5Tx4RJb6FGhwSzliAgubufqJDKZ+T239x
         +Vdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796128928; x=1796733728;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vjCDzW4BNYkrn295pRvy/QT2NykCj2j8IsBqOTCEkLg=;
        b=Z+Nm2zTH0G1iAqVLasmD4h2GawgekiMBm7/BfhmbLtBkJkVXubGAksv1hsj/O1CnvS
         Z2JUMzzbZ/jTN8SaHUOerIZfDwPTusq88KpDrw4xr7c1N4M46Rar26U0gctGJOHGQs3c
         7BhO/a6nWCo2pOKcDZQEQlSzc6jBHpeN/tXALIrjeVqLRONrFouDFyhUYi3KSOgpf/Hi
         nNcRHn6L2Rxl/FPTTYOWKmrYD/qnDjwiDtct9DW+FI5OsjTutZMCigO6wYCOY/wpWxUt
         iW8+7TZFv4msoPyLgVmx1O9qBXu1t0/xR5CuuU6WYK9bTyTBQARm0TYCCC2oUkh3T46o
         yBdw==
X-Gm-Message-State: APuU4Z/Se/2qQOwtxohP9T4xGGRxInXEDA4tparNPLMk0z+ZhA3UPJ8v
	oWaOf+dMndhc/aDtJbFYOYEwr3mct6tt9zLBJIHv9r+0AwsU8sjvGwS9JuDelL88FuNa2JmdeVd
	QVA/cm/m1xMLbcq/Sr1eGdeE2CdDQuIcfUCOuz+BYeEBorM2t4CRmqvAmEVzaNLw2xWY4D5y7z6
	67
X-Gm-Gg: AZFdTZcANIfg9xAgQtUJ1lhbaKvtnAEUtmFtQ214mKa2twdGcVgLPXLNPLtMb2sLeNd
	erWQsexFdVa0eIwTQ7v4UnCKS7JsXpeiVdLfEl2JUf79Hr1xzJlHQQURIcUv8g3HOrftJdBwZWI
	b/WQqgMB+b1Fh/3GpTJNXb29AFlZqit6+4waIfwexBPFEFRtFNtLrrqVYgOFmg9TlD23nBu9a+n
	pbb8dDbdkmdsUNFcLPB5NMpted98Cui95+YIzuQqXJ/ohWCUXNdgK+PTFRU+t5/YukU+B/8xxgT
	iVHadeH/ZAmtPLi74tO/phYptgoA6SZzcwtqhBb9q+un8dr6y5HAgv8iJZk64nYq6T7GseQBJ/Z
	CL9z8FHAJ1vPJ7ZnTAH4yiho5LRHyD/MKB6DOKR4Oyl1ERjc9Ehudb92rwFVKE+H2TcJpOw==
X-Received: by 2002:a05:6122:6107:b0:5ec:e6be:d626 with SMTP id 71dfb90a1353d-5ee8ae0f76bmr27190530e0c.2.1796128927931;
        Tue, 01 Dec 2026 04:42:07 -0800 (PST)
X-Received: by 2002:a05:6122:6107:b0:5ec:e6be:d626 with SMTP id 71dfb90a1353d-5ee8ae0f76bmr27190509e0c.2.1796128927404;
        Tue, 01 Dec 2026 04:42:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51a161e387sm745302566b.47.2026.12.01.04.42.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 04:42:06 -0800 (PST)
Message-ID: <8a09362a-9af9-4bbf-9f79-0d9e0b97e9a6@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 13:42:03 +0100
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
Subject: Re: [PATCH 1/7] arm64: dts: qcom: eliza-evk: Enable HDMI output
To: Vishnu Saini <vishnu.saini@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Florian Fainelli <florian.fainelli@broadcom.com>,
        Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-leds@vger.kernel.org,
        linux-rpi-kernel@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, venkata.valluru@oss.qualcomm.com,
        Jessica Zhang <jesszhan0024@gmail.com>
References: <20261127-eliza_disp_all-v1-0-a18be7f65fd4@oss.qualcomm.com>
 <20261127-eliza_disp_all-v1-1-a18be7f65fd4@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-eliza_disp_all-v1-1-a18be7f65fd4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: mHj7mbmsPZA06WDZ5ydJgep5fhWTy7It
X-Proofpoint-GUID: mHj7mbmsPZA06WDZ5ydJgep5fhWTy7It
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXytxMqAR0Nec8
 nGh0LzIu+cOopJl1YyGIXtbgGkA3z6g0bf8yN2sMVxLrcpjJOaRoNkiemihYXj46UrTBG+IIP6H
 A9fSNO8c5qKHvnip80LpGT3gT5hKRak=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX1m9RMB5IqNf3
 TWCUJ3jS0nMwteKAAKezhsIKOop2gfv7wFBVxeX7+ssbN1MjudYFXtUdqPvEY00M354T5YRdVa1
 0dsFr5+lSDOG/uGQdmZ9JFfH2IzE8Oy8BhDllEaQyg4i6Kdoo10Zc7tD7kkALWrfY1njIiEJjgR
 AIoc+IwYMhKy5dck45HbNSngP4+c+ZLY3HJ4sGCeHHsQqIejw//H1Q1mJEDRKVkJu19U4Ontp+k
 RxspCurE1j5DKgwSV6eL46sE952xWRolGX6dQsS3nrd9oXgSjm4J6PYx/QFtFzQewRrsr8fuBie
 WQKjhHO1TnwryixsR1t6ksn2J5KVGPkgEI6Zg8J3z2wmLMrdQhaFU36pJqmpyovmh5CrflU8Tnq
 Cm9B9wGQAFgLrnytRYsNemQHAXiuulEV7qkYQvSJ745dydVAU1YugjIRuKigSO8uAjaNi+uNR6T
 adBl/nqxBEVDY0EkFqA==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0ec0a0 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=XAHeFqa5xZcXBYcoSkkA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010050

On 11/27/26 9:49 AM, Vishnu Saini wrote:
> Enable HDMI output on Qualcomm Eliza EVK through the LT9611UXD
> DSI-to-HDMI bridge connected to the DSI0 B2B connector. The bridge is on
> I2C8, with reset and interrupt lines wired to TLMM GPIO16 and GPIO13.
> 
> Add the HDMI connector, fixed 3.3 V display regulator, bridge node and
> DSI0 endpoint wiring needed for the HDMI DSI0 B2B connector path.
> 
> The HDMI DSI0 B2B connector path expects SW3.5 to be off.
> 
> Signed-off-by: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
