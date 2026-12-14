Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241737;
	b=nfddkaI3oqhRG510TqYH/tNmq4GNHjEDCraWj1czQgwcQ03hZi8ew6SCf5AbIaK1EXPy
	 aSH1MNAH5nZnLIqR3LLhRxGQF2xoYZxOEUvXpn2axrDQunoQMnas4i+iakOU3Uyrs+DwU
	 uEEhw1rv31SU+teYQ5Kr/sG6hF37iWvo15QIIlEarD3+7O2lfBWlloCb6DXIPHlAGr70z
	 /mDlg09J4FPkflo7nv841AVlq6+VvM1ElZWsB8jKiAKTo4TJ3agAVsqcDKSbYac/9CX10
	 55nZ1GiG4QVfji8yqN7jcP9sf4iEACam7lp3qMKzdYGYRd7gO6aGrF15p73pS9nTOAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241737;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TyFH5zo2AdROaYM6D1STIydcLtD3TW12l7JpkMWX8ug=;
	b=tsYTt+Gh2rmz2UMBh9DGjc8zmHggEQFfwqVtIe+kz9PUZi9lvE5eGaogpcXN0IUyolVC
	 9PuFU2TmtyBQZC2pGTACX9MwjrvnEIk/7KcAicsTdcvhdjB9CMio1xnpo7ZD1AD6zugkL
	 +b0wRO3EW1W+OrRxDVP5HD9b4bz99cmtkakHjRBm90U4UmYoUT7Q/CuDElKls/lRpAlHU
	 TSPGgq435NT/FsS+G8j1pjyG6pl3Mv4W98BiI2tl/OuPeuR2Dhk2cnm1HwznnYb4pv+pe
	 OJVtbUQVOgUaID4GplSi+ZmDK+OYMM/h3MGj1nmVqhDX+Zx1P39BIJ88jrZjxcgvdJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T4Q9AEFt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iKt3OgQL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AFE6606A33A
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:48:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AFE6606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T4Q9AEFt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iKt3OgQL
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7V9p73408981
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:48:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TyFH5zo2AdROaYM6D1STIydcLtD3TW12l7JpkMWX8ug=; b=T4Q9AEFtbyJlAzgq
	s4JuRqZedzH8ZIXcoDT3oCkJYsZ99HmNZX1xJaOP9eSq8vXe89wP/Dyp6tY1rY+x
	mcqrc7CN99o6Z2rSu5ma4ca9z2yGHCQ9kw84bdidn9/TxJgBERRt39LIdIVI9I2S
	1IKYxYjUI3AZhXE4KhadN0Z+87kntBPDVDr/c4fLD7o6uBymrJYdJhI4sHzzkLrl
	qR1jTt0hSHRtM88+kNGBIwqtpFPk0ZoZZjRbxh8/1dQEb1jKWezriwgIXV7GAX6F
	6npF0k0b0md9TF6dvcpmOPf1e94VA7p78pom5dq54f/nh2HEBy6EvKuhwRgKaxN/
	jyKq+Q==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfqwcap-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:48:55 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e7c8ba388so10965481cf.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 01:48:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797241734; x=1797846534; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TyFH5zo2AdROaYM6D1STIydcLtD3TW12l7JpkMWX8ug=;
        b=iKt3OgQLl5dJiV/i0uDtGl1m9utM8WQaz4ECWlUHDOphN0mxCgomBNFFDKtrifuCSK
         WLY+mQlBYzqBt7yM492PJpGSEnxzY1/J6nvzKzqMromqBYfNC9/hwNTg4Ac6wAYee0qT
         gzuLEJcck0wdLfd5ola7NVTEkXMMIKBxW+EdClik1iNFj+VpFuHxSaXGjnDoc/oxgmHD
         2G/RMUILWcRYFcrthdkK6el1KPT4Z5OUX+sRY3zfNtXqm28D48ih3i4g7EXBCYsMFUkb
         ssIimz5+FphjV3y6vsI+1CpYIEeku1kIo9nvl7WEFDx4DlimJIryIcHNygx3zu/TDUGi
         IHjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797241734; x=1797846534;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TyFH5zo2AdROaYM6D1STIydcLtD3TW12l7JpkMWX8ug=;
        b=lVC0zMqHnmS/dsb2ZuW0TtNShN3BviLWWihHgLwDd7Ma5BvFv6uzbeeQnxFw3qjGM8
         Z35v48jrB+YZMLKGPdyXuq83IfAP2EuK3a+863TwanEZ9Oa/EPlvTFQZ/ziJHFi3AW2c
         2UpZRqCQYx3TDwuEfmMfeLipxTK6klq89sgIiT0qe7pOi/ywdN4SyrxN7+RP3kWpPooF
         k00MhDufNGxi2mIf6FmEtwAkfwk6U0bGJFRDqJIYmcNIQQcaaRC3fUxUq/lvujwZk5Xi
         ZwRTWn8bx49HYzZgO/KFpi38kpwTvQDFYVaNiOZGUXpThNjcIvYq7iYPpDjc+47JY2+1
         qgoA==
X-Gm-Message-State: APuU4Z8yLs5Cuh1em2XVGyzVX/zTtPhySHiQckwX82Kin1rTtxMHLab0
	R0Ly5nHxUvIxlVPHOUPz3O3R9/k/rifWFOwmXW2fQfNkaTtNP5wawcOCaDyu5/e+u+mducrKUgW
	A+HplYx7NHAV9zK57wgHO7EaMNUVB7ROthfK1JD6lYw4a3/r9XMkIlwVuEMuBVeB6wgVU
X-Gm-Gg: AZFdTZdkp68prsrcFmCPNYmh+kCkRhC1mk4zSkMz4SxjOhTgxaOmwvmaiv7VoFbj41W
	ThbSv50aXGKFWZQiCcgJ5Us8IpsQtJQWM6Rma3IaMi3IkyeJ5F0nl9vApgOZ1VqXbn6kd3LCImC
	F1k5PL9FBWfzZuBnryE9khDZpPkcvD3Hz/6tNtMChC47I+z7fjA4SxmABgF5MShHz3OC8GBGldF
	2hy5bAzlAH8BhEv2i7HfR7M0i/tQfstIQWJQtR8NmqScMV671mAy0UXdlKKtw2pkaVEp7xvE/Om
	pR0X6yOtypiKPVg8pdfEMgDMLjCWzBq09I8Eb/fT2gCMAFStZFVV5cTWs0vypD8/lE18CRM9NnC
	Oya3jo/kfhTTvJGVClmmMfw8ogP3X1FvrWcjakEjZ9sWEI0KbP8nk1bN2tky/4aVRZ3z75biXHc
	W/t4MHgPE=
X-Received: by 2002:ac8:6056:0:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-55ffe2c9579mr61210481cf.1.1797241734191;
        Mon, 14 Dec 2026 01:48:54 -0800 (PST)
X-Received: by 2002:ac8:6056:0:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-55ffe2c9579mr61210281cf.1.1797241733757;
        Mon, 14 Dec 2026 01:48:53 -0800 (PST)
Received: from [192.168.0.242] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b681esm153475066b.53.2026.12.14.01.48.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:48:53 -0800 (PST)
Message-ID: <57f4ac2b-fbf3-4288-adb1-4950470956f0@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:48:51 +0100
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
Subject: Re: [PATCH 2/2] pinctrl: qcom: Add Camano pinctrl driver
To: Aditya Choudhury <mail@inferno0230.in>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261214-camano-pinctrl-v1-0-f73c206b7553@inferno0230.in>
 <20261214-camano-pinctrl-v1-2-f73c206b7553@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-camano-pinctrl-v1-2-f73c206b7553@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: KCFasmCHbkYySTlLINIdq08aYJwNqj7h
X-Proofpoint-ORIG-GUID: KCFasmCHbkYySTlLINIdq08aYJwNqj7h
X-Authority-Analysis: v=2.4 cv=Yuya1IYX c=1 sm=1 tr=0 ts=6b1fbb87 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=YIRO4eJe_6PGzu_dSmoA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfX400VpF7ctE+j
 tIvjwxOvQJIWw2PvyRXw9HODMsmkd8VoVBGAyaM05zpFA+onbHjuust6wIu/iQvml76Y2DtVlH7
 OXxg56nk5xQbcH9GM1f6Xnlc+0lQC1s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfXz22pLE+ZGzod
 aATddL02GmlNrmaluDsm1hm24s9OZPwVBqi3ONxdoPyfYfv3qaR+CBlELwVbvFPLYet5NVlWlM+
 /inhnT3AZynubfrq5k/ZzLo44sI0qvT1ne6Q/LHG4Aj/4QOJ3iA3IySDEsSd1d+o3o3SOktO9SO
 Sqgu1UTIyVqWbWr4WNXYZLAGUJmzTqaFbZw4HJeTGe5Ry6QmB1ixM0s9TLfGYoa6TW09znI62Ta
 ewWuw3tJDDqSfeLw8cPXvI/ZVIDC3eZDVVjOwoGQgHbHyP+yM4m3U+l/HA0f4//mhaXpIeLh796
 bTGemUmRcxo6NZa92n5mWRWz2FCt8qptrBZWJe6jk+gcxx16iUV55CyC43mR33f7mi/rv5a17u/
 AJXSGP3BPtZm/s5kxsjp+tpimPzeHafeAotbVZ9xWYHF41NGyoQ+o8IoYH7k1hJdm5WFHzrHAI9
 NbE8XBuRiy5vZwwBHyg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140038



On 14-Dec-26 08:06, Aditya Choudhury wrote:
> Add pinctrl driver for TLMM block found in the Camano SoC.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Feedback from my doc-reading LLM regarding missing funcs:

+-------------+--------------------------+---------------+
| Function    | GPIO route               | Mux slot      |
+-------------+--------------------------+---------------+
| rffe        | 101-110 (rffe0-4 pairs)  | 1             |
| grfc        | 100:grfc12; 101-112:     | 2 for 100-112 |
|             | grfc0-11; 113:grfc0_mira | 1 for 113     |
| gp_pdm_mira | 19, 20, 21               | 5, 3, 3       |
| gp_pdm_mirb | 43, 44, 45               | 3, 2, 2       |
| gp_mn       | 22                       | 3             |
+-------------+--------------------------+---------------+

Konrad
