Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322998;
	b=pamcqM6gyRdNif4DbcCDZ5WqE7CUdFaq3Mb6ufyBEoStc+QIrK3dkmq86ObNxaLttqlo
	 KYvnBwLXPmnxuXcwyCiHXVFV4DqkE52Bg/+J9uA5CRgKlZ1htSf9doG0x/R12AfynWrdk
	 +JClOq+DjB6ITQ5WecoV7yAOOc9fH1IGUct3cGKP7wfqy6zG1HmtzADcGVEy3A/95CqvQ
	 LDZ9dFuPLkSIQog4cUSbHV1ti8CN1iG+plVQwyZo08xcPXdaeP0gvQ4N4UTzaqQQO65x7
	 6HrUhjTk5Cffr4WSlI28xasLjxRZDXdkaDRqhX3Ag3uaARSmKGTpsXvIOWxVBqini1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322998;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=61b4YZPh8WShRr6eXi2Pmmdzv1D+m8NcCTu9lD3QWXM=;
	b=B01btedFy8fMEV6HA2MjiiYNVJioo4bhS5JNJTAdkUetUDWHUFUtPFOrhSxofxJDInYR
	 7AjPwvIshiqD6JRZ5Ciw1J6EB3uB4KJe0llIrrqNBHPJuaH2xMM5LIyO0per8DopHJHcO
	 xQAxzT4/4pZGIzNfiukR7CDtE4p1ux885E8SZj7v5++nFadxYjgvCmU9CPkm5hh2lPCPc
	 ScVD/NLYccF2GoA+KjMc+yvHxV+ub6esBId/fX6dEL++x7cRDs2SwOY4JUqua+utqYb2o
	 P9McUkE8Tx1AWJA2npnix4cLfVJKEne6Njt0upqtBteS2t8jLiBW+l4qPDkeuxae7xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="M/dctEeY";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BRqYLxb4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E214606A32F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:23:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E214606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M/dctEeY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BRqYLxb4
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GJ5p2763117
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:23:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	61b4YZPh8WShRr6eXi2Pmmdzv1D+m8NcCTu9lD3QWXM=; b=M/dctEeYRbOXJCz0
	d52J/3uc5sKNzt5OGa+TofUHV8UhfKh3INxZXya2Mi2qqH+s3Togx5KniD8eurjL
	4xzF/altf3/3GHN2ynlZsp1spiTYaZfg8T0+7JNS/KpseRq6/fcF6d7NbeEnPpmG
	+plynlr8hsbtvvhHs8DjdO8xjIZCgwEZ7xVYnF7vLSHBsE+0cJoFAnbrYQ/JP2d2
	7c2n9Ir09EfyoalUDddwBdbKS4w7lafOcDz6ZQPoGbIgMwVzdMexBPsmDRjly5Vq
	23mbtVtOcAtzFHLjLCH6oLrPTi9LI0EOXKMlHrl3QmXMtKgTf6xb0LGFQP10dlSy
	EYnupQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sa5mk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:23:16 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53657d237ddso1171411cf.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 00:23:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797322996; x=1797927796; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=61b4YZPh8WShRr6eXi2Pmmdzv1D+m8NcCTu9lD3QWXM=;
        b=BRqYLxb4B58eqpoeFODQmZdxb3azSqLBG0V6qMMx3Us4QIyTDFTJlDxccFpzgQau+S
         LuewaPvRGdR3A3S+FU/Zywpy33DK42dmuo6KDH/Tnj9Agk6l/QI71Ik051aQ8v8Y86CY
         9XFVOS7UDhrKHZ6Oaf5hSqNh91d9rObqVz7Y91DHntLQDmjpShgTGWyquLnTvJr1fCA2
         B232NK50S2bFinX5sdutFidCIPzb2EIszBdoH01yp3vyYQsU1ZWBoryYonp7BP46njIG
         CNYmt1q1hGIV3di2aZzUy++Wj7em104wlHaGS/dRh4VV/IiYqrSeSaOQQ8tjfTANTY9H
         oSVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322996; x=1797927796;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=61b4YZPh8WShRr6eXi2Pmmdzv1D+m8NcCTu9lD3QWXM=;
        b=EuzOAMrSwcTHVbJLeWP956BLFaV9f5KGvX5+xeQZBLfqC85KOs/ZyHME/5Hj+1OhCP
         TKZ2R3FrlKdwWFy+c/MFzgK3SiP1XC4bm4snY8FNyjyD8+4ERNRY5C9fNtAIx6JNh8vo
         Qjv+xs8sXvBBMA8L/H/4onpUNw5aNO5KbJ6GGL2CNMp9Q3y1jASbwYzeXo8GKEdrDKAm
         +jeFDeYjCV8rF00gsae+TSmTBZuQJlX8TvutVrslh5IwT2ajFgwNAFMfUtcG8uHHoGHb
         aqKecGbX88v3kyLcO16kfxkA6UL1FYezFGEBZyPLxCIhF4zdEuNWDTvwaC7CbN0EG73w
         milw==
X-Gm-Message-State: APuU4Z9an8222aM6fVT7HR+zh8y1ki8DUzqETPsxVEptlzxYaOHvy2nq
	Uj6vg+C40ORgrqHEczWI1/J9U6Ki2WZG9aY6Yf0sqYTVV7T2OO3zyyBHGRmrlcD+3w0m7/IG1rJ
	+x55CWVYLxLHeumi5aavgDL51JglVN8XsH4VX9nH/M8dBDzfRk4B5kKhh4p/UV7NDvvGA
X-Gm-Gg: AZFdTZdu4ypnFzjQb1CHtH8n3hM/mP05VX8XxcpjklUPBTjws/4/qpZPub42q0Iu1Ia
	5k4uiD0sxkuslvasniRghHPEZ8g6+sBPlCwY2w6/AP9ALPguWhsCG7j0Ksz1C89+WnhBD/wiSuP
	64aPlbvGZ42YrTsl2v9FchEczHM2jk5PlhKw6oP3Twbe+0kfm5mO53wT3iEFxOhJHkdxp3cWsLd
	iw5Sc8FCWJgMbvhNVApkEvR39HjQmfL7BRgjOUKv+iYnaTqC7pfLKJGFZ/RPrxJSzaSpNMOmCPT
	E+X9+CMg5b3VfPEJf0tN8aRMifx9RX3Szsjr52v/XlxlleFd/Hrg/T+X1XwibfB6MM33m9Hpj/e
	kez9wTXn5M2dh5vrsyGmG7c2Xf6OmPIc4rYTeRv6kJtd+/GjpdJMY/wuH37CIoyj8U+J3aDk=
X-Received: by 2002:a05:622a:4d46:b0:55e:ac9b:1686 with SMTP id d75a77b69052e-5602ffd0189mr37677231cf.0.1797322996176;
        Tue, 15 Dec 2026 00:23:16 -0800 (PST)
X-Received: by 2002:a05:622a:4d46:b0:55e:ac9b:1686 with SMTP id d75a77b69052e-5602ffd0189mr37676601cf.0.1797322995523;
        Tue, 15 Dec 2026 00:23:15 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657892532sm31127066b.49.2026.12.15.00.23.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 00:23:14 -0800 (PST)
Message-ID: <77553c45-25fa-466a-8e06-ac8c8c2955d1@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:23:12 +0100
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
Subject: Re: [PATCH v2 2/2] pinctrl: qcom: Add Camano pinctrl driver
To: Aditya Choudhury <mail@inferno0230.in>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261214-camano-pinctrl-v2-0-bbc722e61a6b@inferno0230.in>
 <20261214-camano-pinctrl-v2-2-bbc722e61a6b@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-camano-pinctrl-v2-2-bbc722e61a6b@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfXwx6GZhtifVQ9
 ryJsgsOXIRSNF2pTrQlBFMvF2L3XDcjHK900JyIQvt6RKdl25okpTB86oohsPQmUZBPjZdFIuOo
 Q/np/TkARdmk4J0iGzzfaNHdwsX5HJs=
X-Proofpoint-GUID: e05zVTJO-Md9V3sITvaoq78HNv0aQiBb
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b20f8f4 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=xnrgZaW6P_KsM2KU5EUA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: e05zVTJO-Md9V3sITvaoq78HNv0aQiBb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX1Ppt0GrXW6/s
 hkap0/xATaMvSmu/VB5Te1RrfCCenpXmUIO6fWLMO5oweKF5U8e5z/nEgi6Or0JYpu3HftlJ6jn
 YfNMxwM3ceQzrjovsmazxSFEfZOhdizxkyaUF6LmrmETwtvrUSCkzX1IPn9pkN0euz5f/48b5RC
 +4IkmwxHTHgS408w9lndbC2lD3ljpQdQHvcydoKPy3fhxlBZgon+28EQqFTj4JernfsrIoxuS9j
 jNdd0Nwgjw7R5JChHHTEGxjbaiYo2enWC+3FeJZhoIphijKuXyLt8YLaEsX46CMdxIkkT7eOSGG
 oKMF8zkGN39BobPYTNBl3AKSVizlwpJRSR00TtmRCcrvmJsV4Gjuj98Hq3vqF99VoECls0tIaL6
 uQwp7uz69QPCKmpfhVYBJgJTjVn36TUp7jTopOxhlJyW14PdUdH4rPmzJiLBHmqLRqkCaORMt96
 5RjcWO5swfuZ+k7oeyQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150033

On 12/14/26 5:08 PM, Aditya Choudhury wrote:
> Add pinctrl driver for TLMM block found in the Camano SoC.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
