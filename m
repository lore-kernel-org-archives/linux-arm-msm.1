Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515596;
	b=IFlT6Br/8fyOe9B8yiyFp8nKFWqZ0z+F3j278J2Gjz+BW9qskpvUHDdJ+S9+Phi02smp
	 +XDJAPMVTqQQhNryLFNcWcC7k9zXARj8o7m/mK2wGrMzHGbbVo9UjxIKci7mjYtxKM6iE
	 T2PLtMGdmTzVZqIBZxDVgKHYs71FRFAX6JqPN/zTFqlYM7UqViwWHUgrfMm+pJwAU/S8X
	 07D34GgVT/nNQjcQQGb5oYvDNEZVzqHizfdZ5XDq1df+H8Q+wCl6VgeLWz8OwKjSf21Up
	 dFE/rNORwEW2Elv+e7xFXyOfs6vy2K/lgSlAWPIR5SMAKSz4gp+cWrOrcK4LVtFrHXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515596;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LKoroXd9Dpbmv2RZPde3TfFMBc+eWR8un4Cxl5IwmxE=;
	b=1WgNvseC5fN1O3GFDu22ROevqCGPwWeV57CAoob0H5i/SxkkOG/wos6rnrY37smwmImS
	 GLbh9c4tSnnuS+YozNdA+k1vZ56XADPGjcPkSUZ/qAFVT+xiPlimH/Dne/VyaVEUO4De3
	 KFl6i/2vKyuVSRcjL5x38IeMFRbuqZcorSn1byL7yClaIEH7fI0hEUWURmgws6wluNeqX
	 F1YK2SXSloqjwO0w3TRqp+wYZJqWfE4MKtI3iecyi/H4UMdWNsTNVrj8cYAdTZwiK4lZK
	 AyZS7cwIZsix+IJKRA7mqgRR2GPAWRxETf8j14GKwB3NwYKZh5gHptfWdQEdowyw0Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fTVG3+S5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CBlfWpdc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4222F606A329
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:53:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4222F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fTVG3+S5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CBlfWpdc
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQLuV1322263
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:53:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LKoroXd9Dpbmv2RZPde3TfFMBc+eWR8un4Cxl5IwmxE=; b=fTVG3+S5/lNnfakA
	b2iqJe4bhTlcxnpGVn5hcA2JlEJGBaLq2c/2i+FQs7EWQghcOni18WlFx6yMMg+I
	b+/VevQkFsPk9Zsz8t2N7BdqQmHovlsmubbRdK/R1EZzB3lkPHGNTAjFFA8BUABO
	T6PVBVnrbG2aRATTa4GrWme2hYkqdP0OdnBfhPlB70KxhtjeZaEcxhmTXVQFJtYQ
	u0fYmfJS1UTU5xzIbUKEUjcCasM0ktGBwGdiREMmklpxMQ60BjXNiCR64ioh+Emi
	hPRTMCnFuuXoyTbGh4iNX3mQCCNykMXSvfsHEaaglsK96/4kEh7wSCPP7aHe5WbK
	vH1aQg==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcveh05g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:53:15 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9a17ec1fadeso23048241.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 05:53:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797515594; x=1798120394; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LKoroXd9Dpbmv2RZPde3TfFMBc+eWR8un4Cxl5IwmxE=;
        b=CBlfWpdcghfzBkm+liCYHajDJRwjlEM9TUd5oO2RJRt1EgONo9Coo+sPbKtCK8sc4W
         cuR43dNLAF/UnIrd7yvwHCZaNNdMd6+MAr4VF1/OvKGlJLza+Tl7DqW6LokLI4u908MG
         nRlHnOK/PUiCC7GAG9GOPMWR5CGCEfkfaFmd3xLqCHzkzdc+CZp8oGqyo3/z4vZceswC
         sjT67u3KK7GwZJqJSc+ZISb4voWnDVooRrU2MwXN7Y8r57oVarH4XG8GHlIxVBT+5Pw5
         8TCDKrSO4p0otpLFZizrVe8Ia11abb+d9Uo6/qjSfnjsiO3ne6A7FATtW9r79N+Z3LdE
         CpyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515594; x=1798120394;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LKoroXd9Dpbmv2RZPde3TfFMBc+eWR8un4Cxl5IwmxE=;
        b=PE2BKdZfGtjsQE7Ju4fHG9hsVazVaPMPh1TPA/CHbiJpszeRK9u48hwIyAbN/zjl3g
         JcGqMGLK1Xa+g8edmnB9US0rmPuGj3Dtq1cpL3CfEx0eoU/UnTKxGK+5DjY4BomTgLR4
         XNmNaHYNXkQu0MTEeUlG5LfzPg11fNP/crfeS386g21tDMGGOAC2B+xd5mFQtAdHF5Al
         Rv0BZiU3MxPXSa+vFTj2xs42h+Ay/becZWqTBjepEK7GY8fxI2xOdvs7UGnE0sO9rc5H
         Ta4UuSOf3wuSrWa3PpW4X2AQkpUISrT9Saa6weDMYJWnF7e+HTc3cKGrql2ZgCZaxaMo
         Ge8Q==
X-Gm-Message-State: AB4q+uFMibZR1suj5Dxbu0znAZ+/8RfoAZcqP6e1S3BSXx+O8BqHAQfm
	Kjb7L3wCRm0yjeVCox6dFH0t8zSO+wLUJg96M7SbuaC+BjP3HptbKXsaJOLlmhvfphrbfJCJ2SO
	gRCmvqXDG1aIu86ZNJZdGxqpxBvEmfHEKhyepWSV916TDCOCFwdTLKUzVVyUe8DtdwGJ/
X-Gm-Gg: AZFdTZcI4rVOmZ9pKAEMKBGfE4gruYSmdeSlVxvBtmBqE3o6V3UbStzOvtOM51ynk4O
	6HUVCHe76/NENx3hpskyrYlBtCla/gi/DvAGTtQx3E+kLMzNt8p2WZ0Mk9y7wX6dNXNHSfxv/Z3
	LBKmrkWh0ivQmSMu07BOHlA1+ojhjKsP6DYYLmZmAZVaODGPLjBaOpLYDNGnu9pUHprph/IsK82
	MjRaJaBTuSdU88WYNbQV6tlSIiyGLyuNh2/P1ny4Jk2vGZY1Hageuxp1sFmaH7fW46A9667Zo9T
	NR3xdzIO9neepwuYsiihLqUjhZLwL7ymPKPm/3pIVAMfvX+9TH8GSFTmtaqjUOibcLwyLT7WSCb
	Z3537I6ZF7u9soVS2jhyPA85BBLE2TnAXKcVG9ErRC9Pf9rZjcmIqDh5LF3lZGbes+ReD5pADm5
	5C2MI/wQ==
X-Received: by 2002:a05:6122:4659:20b0:5f0:2fda:7eaa with SMTP id 71dfb90a1353d-5f1bfb53ad9mr529137e0c.4.1797515594261;
        Thu, 17 Dec 2026 05:53:14 -0800 (PST)
X-Received: by 2002:a05:6122:4659:20b0:5f0:2fda:7eaa with SMTP id 71dfb90a1353d-5f1bfb53ad9mr529114e0c.4.1797515593850;
        Thu, 17 Dec 2026 05:53:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef3dbesm177202766b.70.2026.12.17.05.53.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:53:13 -0800 (PST)
Message-ID: <064d7918-7cfc-4d28-a371-8981b47a4abf@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:53:09 +0100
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
Subject: Re: [PATCH 6/7] arm64: dts: qcom: msm8996: add CX voting for the
 video codec
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab
 <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
References: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
 <20261217-fix-8996-venus-v1-6-f84dc98cad59@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-fix-8996-venus-v1-6-f84dc98cad59@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NSBTYWx0ZWRfXzYeO+w3vpFD5
 ASVUwaHGCk1hkf9BH6fF1NlL/rZIobjL2J6xRJdKZrrlDN1cxOaH9XMUnXxc41GXk75H0/ROFLl
 e7Uw78mrdgHIGCXvfMkcFXXFpsFxXv8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NSBTYWx0ZWRfX4AXQmwYKSJvB
 TnPKw1kYa/lZlwWwWAqgj70w0PRQRNiv2SHF3m4zl92DPJ/TkbGKAJodvBXPN2l+qLC0iEECneH
 Myp2sUti6SHwZ4QbrUNghXtUSDPDiBwWw2uzL9YqPMXzYIXYuFPAtpuprs/76y6FS41Z9eYhyhB
 HxsI/fax+0s506DRD+uUJjE7OZYm7mwSa2aFHpexWfGlzqcY2A6ftTzRlKfv/cc4YxsrBXoU1pK
 qWvdJ3xsvZHGWtgSTZpNstM0i71q6o8u69Fq2qW09eNcOJ7l8EOyRA7GPSQx1KPa4yVVhsn9sAR
 emjaGV81WjKoRS8n6pREEcPQMu8UYOSB7xGLs3qYm4kM43YzKsnoE4874d4tgwD8n/1OHux6vt/
 dPP7FnDfcGcM1E9Twef++pAPksJ2YoBVfc9F5uVW3rmnlSW8zwMJ+N9DTIZ5kkt3juuIAJjm/M8
 JGiZw5Wx3rq+5S44ExA==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b23e94b cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=vn6dB1LK_0rwgivJaFIA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-GUID: y4ZIepKP2TkJPVYVJcNwzbp2CO1rwMW6
X-Proofpoint-ORIG-GUID: y4ZIepKP2TkJPVYVJcNwzbp2CO1rwMW6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170055

On 12/17/26 2:35 PM, Dmitry Baryshkov wrote:
> The MMSS clock controller drives clocks whose rate requires a matching
> voltage corner on CX, but nothing on MSM8996 votes that corner: the venus
> core clock reaches 520 MHz for 4K decoding while CX is left wherever it
> happens to be.
> 
> Make the MMSS clock controller a consumer of the CX rail, which also
> makes its top-level GDSCs subdomains of CX so that performance states
> requested by the multimedia devices reach the rail, and give the video
> codec an operating-points-v2 table mapping its core clock rates to RPM
> corners.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
