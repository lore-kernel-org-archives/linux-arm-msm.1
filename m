Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827553;
	b=eR6Qcb4XLHYh6jFt07RH2jP5CQJyNCGeLmHhIyvlnFDDd4hRryp1ASjpwObznKEDOfh/
	 BtIh3YROHEh1fQSy5aZs93w4YRdZIePl1yjkJNGc8UWM0bEgu9g9KtjtKqRmylFCcEg78
	 +Yc4akZA2HRNnCFqYqSYby6Bit7bc3j8ytXMKD5GA19ckS5AolNfZNjBG1eJ9pFXdsh/4
	 mrEiSuNqHrMZpy9zZZBmYtU6mXYim2ka6keQPvGlz4avyDXgiORZqqqQlvO1lccxUe0WN
	 NJABdXdcevfYX5qTRsF+nbVDLGs2lPbec5MuWMX1//yYLGZ2qiPpgwmp3WHAdVeeyOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827553;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=n0oS0eGv/FI6BPFZIWzobJMj/cs78UfiudP+Ib2YAq4=;
	b=O3qNKTI3KfPCiPNf3zqI5mn+Ve1I0alpUr02+gEWDYda2h6SO22eKaGq2MoCTCDWc3G1
	 fFo4klaqDVqg+f77EFP0w3CTnBKza9IEP1hOVQ9k0KQYvUuBBCRnOeywIdlGd94466hy7
	 p+txAVPbJfHE6tjpZl2P+w27P0iSEjyLwZ9gtBjLpfJzoJEBTYI+SH8qj4MVV+d1Izqmh
	 cz/tFCze7R9Lebsj7m+XfgHfAr1H+4Immb+YdVDZasruAWmGLCSN1mqN80AKGSiInaP0D
	 mesL/IegutSsvyiwj3OtwxWAWXswIPQ8Xn6SftwDDvcp/NYhYNsRcpGZxS+MekpWWRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cFquppAW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F9S7Vcfl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB61F606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 14:45:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB61F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cFquppAW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F9S7Vcfl
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASHII1863768
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 14:45:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	n0oS0eGv/FI6BPFZIWzobJMj/cs78UfiudP+Ib2YAq4=; b=cFquppAWZlIKThbz
	C2rGiOOJ90YnCyJkBH1V5d8t+YdyV6lubrz9w0S7UQd1z40SFumu3rDfWBSD97HY
	nYIpnZN2XVtY52aSkb5hkMET5lqdNFvlkl+xeqt4X1cyz2O/yFA2L700093Gt8cy
	Ln560Q7X2sTLk9iGzCPAGIdNNMiTdh/Bta/Iqtvo9rKy/fm5cdtELtZbwOBZp6vl
	6cGFuN9tlttbOIGW4uKQvc3cYgpRRP17jfB18HucsLn7OKBDufbaM3vDq5eppXa2
	lFXpsUSFOgNYYR5jwqydMnIG3hjZ//9L8tdRltYV/lzvg52g1llJIdEbGKd8Vaf9
	L/06CA==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jererc23d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 14:45:51 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99f22dec700so12793241.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 06:45:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796827551; x=1797432351; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n0oS0eGv/FI6BPFZIWzobJMj/cs78UfiudP+Ib2YAq4=;
        b=F9S7VcflL8hW4uhCkqqb1DoBWICoiEaa7JD8D5oRD2VO380e81qhWRpNYl9Crv8hJy
         WGF29zHqCTnY83G9KCaz7jj9QKIzAOqET/nsoLtzS3O3muLy2MPvS2553PlFUfdBZukP
         hWSWa07e7liCT9yPQld55eSlT2RnoWM6RWb51/aEMPOYU+HIrH92hVCw0AqRg1L0rDPu
         n0N+bX9urV8YqKD2gQO3NOIBdU8cec/JSN6nLmwA/8OyGIo3QEpbcKcwcal5dLLD6ou4
         QSoSTA6qJnWvWcHmAn4VQ0XqW1z5JkiOCmKNFsf70Bejncc11JfbmVLHL1eNFNmgImA2
         psUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827551; x=1797432351;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n0oS0eGv/FI6BPFZIWzobJMj/cs78UfiudP+Ib2YAq4=;
        b=Ux2AixVVfn3FX3SQrfoL0nqhtFc2qxhIC4ZOA5j3Jwmw4rC6Mb8h9ADXp3u+MINB0w
         7vZumsEM3vLEJfIOX7T7fvOaTrvhCDttklpSxbUMuScHdPFjxUQTD911WEmAzs7BM6Nq
         H425D61a6GhJs6IAecI0aT5q82shWf06Q1/hzdXhHD0BKmrof+0fI/HfzDDetwu7PiPG
         +zsEtpIhyI/lU40AXx7IRev2HKyLU6mdCpyOUU5nFVR3NnwXtDrUGYHfSD9Q8MKHsYDu
         hEqSueatP4e94t0h8cCyz8QeSNbwyrH3yyuAOJFEnGqxYi9OdTtg5ha7woBMc8WKIZ2f
         3wMg==
X-Gm-Message-State: AB4q+uFgg94yx2J0eg0kjCi0zMn+iNxL/5llUM00At3jYyy4Z2cifMeG
	8pvtE/Dfy9aay6DNxlbt0X2fmyt8uruyCaLb2LzJDlJb6bE1vxGY+U79qJQEVY7hXB+95wC5UAm
	ZqkHkfD9/MvebIgvs2b0rbF2qwYHu3mrmGWUvnzEdZcZrjUyD7kdOFcSRaKWem8cg8F9j
X-Gm-Gg: AZFdTZdwSgUf/k6OJ6GN/sreF+sz680OPWx2mqF/Jsj8rShbLlw7cRvBAES0ULbCOsv
	UEm3Ez9lLg78W7OzcFe23v2T64PV86UNnM95SjSEctwQ9KNUxVBrA/23hqs9fjjVgJDc8Zm6X6E
	MBm0HY3QWPE/OFz6q+C1ZogoympS+uqJpNqXIlFSqeOrfZdG0PM3htY2mGeYaUoAWJRLQdKonP9
	NRohcAtZxv5w0TWmGr0fvA5af5bYsl5M+/hH+JI2SNgYDoJhBgOuE3im+dmMVHd38Sg50yLVRY5
	IjHqvG2T79Bdzpler1yA07qGvlE9Ascwt7FLrgyG0jO6BTk/HCbMsiRrXhFiffzYX/uehpdS8Kp
	sFlj7KYL5ODQ02I1RgM99pBYAU5tN0DY33m/PTBitB9CtKCrK+yv99V5cDc5C4T0i69FMXw==
X-Received: by 2002:a05:6122:290e:b0:5f0:4bdf:8088 with SMTP id 71dfb90a1353d-5f0566112bbmr679961e0c.2.1796827550872;
        Wed, 09 Dec 2026 06:45:50 -0800 (PST)
X-Received: by 2002:a05:6122:290e:b0:5f0:4bdf:8088 with SMTP id 71dfb90a1353d-5f0566112bbmr679909e0c.2.1796827550268;
        Wed, 09 Dec 2026 06:45:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c47a2bsm85992466b.56.2026.12.09.06.45.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:45:49 -0800 (PST)
Message-ID: <138400cf-54f4-42f7-a661-9c16fc888007@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:45:47 +0100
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: sc8180x: add ADSP APR audio
 services
To: robertijtsma@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-sound@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>
References: <20261207-sc8180x-audio-dts-v2-0-76fa3de4de5c@gmail.com>
 <20261207-sc8180x-audio-dts-v2-2-76fa3de4de5c@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-sc8180x-audio-dts-v2-2-76fa3de4de5c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NSBTYWx0ZWRfX01TgYzmSi1D8
 8vEektee4LJsQi+lShbh9O5tM2t9GoPVVDlgIAFurXdl8r5cEUz7sHCGms+dOqy4ggqDsrA2gXh
 G927EvKBQd0y62B0RJwRy6meryGXTV6+CATpfF0SYWPAYkaTAmLJ4Hkmc5k96iOyS2oblx7lii5
 2wiul6x6vOds1G9Xg6Hh2u3Lxv/rh023P6xw10VwUwvGmbGdllWcCiJ5iQeiP1h73GNaw4u7gUZ
 nvV55h1Z+En6sEDcMwI2YJhc8oVzlZsetIiadYstGRhLJfzC7EhvXLexD7p77inivKAwPfoRcdn
 K6RrkpwPT68W8rS9teNqgIcbEtMn3xE4yyDarDhBgsn2NFy5tNASf4DGa3UjtV48UzfsqPGbrWe
 jAgpoe8bnhT8u9aR2FidDEqKjHrr9R/6FpFBTOzznXRHT3UMFrB103I73iKHbiHo71mU1OC6s0z
 LdnT/BohP4PhO/4XgMQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NSBTYWx0ZWRfX8L38+DQlvJO9
 ad92LQZISZWuKYhoIR/7GaBHvNfX8t92oxNG6VibWcXO6PFT/kX+eo9Mq8xFfv+2Pbe0BNgQWRf
 ELbEjehZLPu/NATpTLA+Dgk2gkw3MWg=
X-Proofpoint-ORIG-GUID: TCsF2CUebATR1wqYNMf6RFKUCp6kK3bz
X-Authority-Analysis: v=2.4 cv=Nt1E4MdJ c=1 sm=1 tr=0 ts=6b19699f cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=FfVB4uYWELPgMJDw9qgA:9 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-GUID: TCsF2CUebATR1wqYNMf6RFKUCp6kK3bz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0 adultscore=0
 spamscore=0 clxscore=1015 bulkscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090055

On 12/7/26 2:18 PM, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Populate the APR v2 node and its static Q6DSP audio services (q6core,
> q6afe, q6asm, and q6adm) under the ADSP GLINK edge in sc8180x.dtsi.
> 
> The protection-domain path ("avs/audio", "msm/adsp/audio_pd") and Q6ASM
> SMMU stream ID (0x1b21) match the SC8180X ADSP firmware (adspua.jsn) and
> have been verified with WCD934x/WSA881x audio playback and capture on a
> Microsoft Surface Pro X SQ2.
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
