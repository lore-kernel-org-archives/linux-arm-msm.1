Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640162;
	b=09IghpYXpdMwcPEbTybqW5qMnxw/lH8TW4Vj4TAiPf/eAKhQcWv5ZpjvUxdOjBEdhef6
	 Tx84sSVfe63sttbFivbtoSFuVID1EqBvTm6QArz3O17JXgkEjMVQvgnIxu4kM+XZZnyfK
	 7Twkjw6uGJGGlAeyDq/16Hy9GnMjTJUOb7tw8Vr1rnY6OmikXHiQLmzqmPHin6DuZFgOP
	 /2tfOkGA1HfXKZjgRp7QEsQ8IZRbRR8MN14E5MV9wzXgd+sIFtQ+4z1hWBcAXGllWmNyF
	 hYI0c/G5a0LCKO3A2rH1CdL9A/vCswFrtTQdpdBukoocG47nK/ZyrIgxM+6k5khazAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640162;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9ZfWM7eQd41eIExeTwjU9bVfL2uhU5451pP+GWDEySI=;
	b=0Dn60Q4JKxsRw9QKXDioQg9x5ir2sVOm7T+DJ5XHOOqeEUMcgpcc1XNWlND7TYu+jpDy
	 d9l24KBG4zoFzs6bPv+vBgT2JSCGtXGVnWFyOOLCPJpJb6cJAE8Mdp+PKV1hl66trRYCK
	 95c5kc41+80PLpNz+kYdoaJ5SLJ/2Cq/tjssRofwSaLvZ6Wv6sduai0Zv9glxZLD36HB4
	 g3H2zwjeHh9oyPzksTNny0aq9F2mKdBluQwSSHJtgSUXz1cwYnBDptcSvniGVupSZw0ul
	 33gllvL7kXNlZe7B9vLMOvQpnC4zjY5qjOXvq33EzXRbK7JmcH1EXsRKM0brsvAxk1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J5ezGntg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BghokcL8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF801606A330
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 10:42:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF801606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J5ezGntg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BghokcL8
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQDHL1408902
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 10:42:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9ZfWM7eQd41eIExeTwjU9bVfL2uhU5451pP+GWDEySI=; b=J5ezGntgiimO3Ty0
	amLRa0DPxhrzNJC0VjloDh85Bd2cCISmpBIVJXpQtt+QPlLPIspWsn9mYr6CkZIi
	Hbt8vd4g9N2+wLHc8yni6K9ZgO/zu6P+5ghMh3dgSbDivaJIpBGQrCxVAcAgGpMy
	e70yRch79h/zMfjQOcvC2PJsaPiAILayDJtJF2c+sLy13jjcjx2yKyQDrMRd/gEM
	zLW7IEMlDgFjl+o7OxdLdPPAHpIyLAzfYIfwkZTODFyqugE853SGAnW7oNCoBklt
	2JB4D4f4Rc0S8idEYEOPWFtriCC3ckGJ6l5F79hePNvGHWGfVQcnXWLASGpVNzbD
	8RDV0A==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvy2ha-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 10:42:40 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-550b1b21674so5162881cf.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 02:42:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796640160; x=1797244960; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9ZfWM7eQd41eIExeTwjU9bVfL2uhU5451pP+GWDEySI=;
        b=BghokcL8O6hhx0ua6DlJpa9l5ojJxoEPmFpTQLfof83rdjFadOojZmhKAW9QK2GUfC
         bgCL+w4tHrese3QRH99We74VWwip6krQbwgmLLfIiiDVK5x6e6mLwULWNfGupVaOM+We
         8FGKLD1ecqZQG2AkLumedIDYaLZDcEecvWM8WVqpvndP5Du3Rt+wFVX/tCNgqcGm+Ao4
         FDxB62GsHQm4DVzMueLXDSKKG+cMUDRROxdqWu1cBMK6Eb8BRL6Zhh5VjU0ErIt9GZLV
         1KedJDE9f3ir0yi8hj90yOe2ehAhfSKg5XrwMt8gtPeZqhVrdcU8+IZWuQ9yqecsxshU
         JNYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796640160; x=1797244960;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9ZfWM7eQd41eIExeTwjU9bVfL2uhU5451pP+GWDEySI=;
        b=GKD8+kVMRXprcwumhZfEeBdpLOZ5sPJ7voATtCOD1eM4CvGKxox4GMsYDKhtS5DYf6
         9ZewSAhGLym5EtiCyONdDxYLgmaDh+lPTY6rAclcTsfRAYJt46N/EcQxdL6Eq4oMcL4n
         vczZcGrqknHMt5ActJ/4efepXC6N2ujtuDYyxPPOuRb8aiUnipuOtJjHOw47SYaxCsi4
         GsIiB5HBoZTa0qgmvTyr39aASFPRGLM7olkIcpNuluDBuCILVQndV4V2kr7RcqiXdXXQ
         UrbjTUi5owsSllW65auXz5qEfnOHBCVW/3B8DgKJTLKN0tcVARijLwFThFcLVhqtQv1t
         9nRQ==
X-Gm-Message-State: APuU4Z9hhosoIv/flwr+zsU2dIfPEC+DbtLOhwlPR7Q+DUEaA1igeVlE
	dGm+AjcQxFHfQNpjMKPf8KPHOBJxY7tskTPUYkKa+yGffp57XSVsJnJdlXDnHpOiJJcgdcxst43
	kb7wqK6XiAwwXeopT4crMkmJN8qvzwOnhe5/K/AaidpNAr3bJtkV65VdkFbGNs6Oq27czDsVERH
	Th
X-Gm-Gg: AZFdTZfvkJnet3knfmMULO9WsTmLWu1lMzDxqpcYBCC/DxLa1izkbmRKzV6oPUiAqvn
	Dd14FQsX3zqCprVbVtABGkSrbKvqoTm50fc0RDpaG4DV1DNOuTUkSuTyhLti4UHm18swd8ivgg8
	62/+oRbieBfid4Ups9flC5zAfhIjwEqBKbtbAPELJh0inUNsD52+4DxXxFr9S5IF0FAUJ0rpqO1
	jlpJoOyJAwTCfJY0dZYCxI6BFdWtPp6JCuXyAjl48czGXB7QcAuuUqxQz/gxq67qHw3LDfkAfzE
	0LWhxo2Qeh9BtxRFi3nWnmYq++Nf89duVoTeg9xXoBlt/+Mt7afD6/4C7MUT6oySV2o3M+jh6Az
	D107sN29OOW9dSM4ntUMj/fy9heaJUUC9xdy5Ovp17+KklLzuUkV8eO5fdSB0c1XsxTEQJA==
X-Received: by 2002:a05:622b:25c:b0:55d:3b63:28b6 with SMTP id d75a77b69052e-55e46005685mr109876851cf.2.1796640159892;
        Mon, 07 Dec 2026 02:42:39 -0800 (PST)
X-Received: by 2002:a05:622b:25c:b0:55d:3b63:28b6 with SMTP id d75a77b69052e-55e46005685mr109876701cf.2.1796640159473;
        Mon, 07 Dec 2026 02:42:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c556503e637sm57587166b.14.2026.12.07.02.42.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:42:38 -0800 (PST)
Message-ID: <f19246d7-da9a-46bd-b7c8-fa24082b7f16@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:42:36 +0100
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
Subject: Re: [PATCH v2 1/4] clk: qcom: camcc-sm8750: Declare icc path
 dependency for TITAN_TOP_GDSC
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261203-camcc-fix-v2-0-9c7616480ce9@oss.qualcomm.com>
 <20261203-camcc-fix-v2-1-9c7616480ce9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261203-camcc-fix-v2-1-9c7616480ce9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 5UG8XoGUSRZzehL1e6zsrCscyKnkDiFT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfXwjR/snA6ndMP
 RTW1QdflvvquGsiYNMuZXO7NhxxqPusSfe9um2xJSQ93/aOnSSN5yzmWVD/1M7y30nu61QUsgOV
 TvS7aPVrGfuWD/7DPzp0wkI3t5omlyyZ2NwPMAWcsFXSTHFNWgpYSBWO8KlBEA/TRb2USUcXDxc
 GUUJIqT8nGqYlfjhP5jzAyUwA4+r1zn0A/hUEnuizEwYwNjuut/Gy6SYr8hdegG19pA9x+fBrgp
 sqzLe4uq2nvbFgq/DTkDjwnP5u+egS8btCYiClVFdeA8h6x0cqtCeZ8Sbgc8rgqNSA0qhIRVSUa
 e/rPl4LNrzKP7SkhoANZxaXISa3s2LrLSlsWvJwe7z8o5pea2drAagjpvL1Fc0i1Ak8yCVjMzWz
 3P8uMj6hp6rbViFysGEDGB7c4b/tyTUHfmFhRGI7IApYePwBkP+x7Nlm8kMLHS8/jEpmdGI05/Q
 BMbKyMzq0M3PBiPBfpA==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b168da0 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=eIcfODX2x5EmyAWHZnAA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: 5UG8XoGUSRZzehL1e6zsrCscyKnkDiFT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfX2Q3OkCp1gL5B
 /PSRZPodSp8i7TRO4M96VmprYXSrnzagS5BU+ceEL4DKoTuUqyHpmOPDt1lfBndQz6yPMQ0otTr
 CT18vA3T0/+4l+9KLxjz1KKym+mpeQc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070032

On 12/3/26 10:03 AM, Wenmeng Liu wrote:
> The TITAN_TOP GDSC hosts the camera NoC (camnoc). If MMNOC is left
> without any client vote while TITAN_TOP is still on, MMNOC attempts a
> power collapse while camnoc may still be active (QACTIVE high). The
> power collapse then gets stuck, and so does the MMNOC BCM, so any later
> bandwidth request through it times out in RPMh:
> 
>   Error sending AMC RPMH requests (-110)
> 
> Declare the interconnect path for TITAN_TOP_GDSC, so that MMNOC is kept
> voted for as long as the GDSC is on.
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---

I have the bad feeling that this will concern even more SoCs..

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
