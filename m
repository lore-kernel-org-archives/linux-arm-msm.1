Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796274005;
	b=WWG2XVa818SjYmgfLAdk9S/Gu1TEquD91FQM7N/tLmJXNAzIdg15SVnDCWprCpKpuuqM
	 c/Cxblj9SR7azaBe9JHy5sRsgu/ddkRkFkULZm/htFblF/cJA7IpidyDwKnz6IUCdPmdw
	 ++wE2KSG/d1fL9Idi2gplnXqdKpW5etxXqdMJDBGfGEEl94b4/sHyk81vLo89KJIsM9t4
	 sN/w3HeeVikosi16g8Ue8aV6Gx0d2wQAZDF28MUAmgmr9Dgu/PJR/4CMzKqL0PnZNlCfb
	 2XEKNgg2cQKQgmkgwqgdhmcixZWy5r3w2ZyvxIB9ExYgBrWWztSph1X8QdYJVG0dwcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796274005;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vD8378luLoTjgMm1+AIhrtzv3em1wf6ekjsQzYgCHl0=;
	b=4uz7tVVvEgxNKpgb6au2a102iVIsc/3xXKNXAuPNapcUti/6zpcR8rzY9bTQ08i5P8x4
	 iJJIMoc91/6jmUNYvWKN8Rg3DCI3z6yx7ry53PBtAx2+EyFof5w2W7pF/xxWlaAoO/pXV
	 x3UeLt5RLdgH2QuihecYqXEzZeTke8tgbpNG4Dmo1qMFGNn9DYJTcXQ0TJvMHslaN+fZ4
	 +ASv+EMw6YGFX2ygokfxB0iXJCuHJKC3nhnDOF7XL1gYzm3nfwykRRvTd6M+Z2WKNmnn2
	 ovz01QPO5t6NS9c3Krj87LBTDDL5A4AzasAVR7Msx0iFbUqayAcZRt0jcQquwWAdV/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kErHzekf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="UFQqhzb/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B091C606A334
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 05:00:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B091C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kErHzekf;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UFQqhzb/
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3367pE707827
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 05:00:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vD8378luLoTjgMm1+AIhrtzv3em1wf6ekjsQzYgCHl0=; b=kErHzekfnRYkPElE
	NM/3IlTR2EwsvV4J7HJG9rTxcL/s2x/2iwhUcdMsO+0HVJf5z7nXj1RCxiL9cZRd
	fp2rzMBbIy+OIBBDS5Bd2aNe4UQxrZmFwF/DH1WhVF9Lka7vc5fk0v639qMQgIEc
	u/40qNEPpnBpiyliwQ2E2NppIZ/+a1SAktfDhRmGDVP027oGAqxBWzezHiCfTjrT
	kvWKBXAdXy9g/HDxCEswhtgaKreqsNIXbh/mDHsWWPzPURuSH7GCnimKlxroc60u
	UL9M1P8CEPwnYJtp/wvqRKtBfpWZsquxbl7tJALnO/gKuiY8fNumX0UKavGqzQbZ
	cS7YPw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaqrtadxc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 05:00:03 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f1426c0ee8so59087995ad.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 21:00:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796274002; x=1796878802; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vD8378luLoTjgMm1+AIhrtzv3em1wf6ekjsQzYgCHl0=;
        b=UFQqhzb/EuFg0geVz10zqEExgdsFxCd8rH9PfxDKrBes/akwuE92osOFf6ZOiTN77G
         dvFuuL+A9MWx47tyMWp5Ts85O9aePld7iCFuYMK96tnDFeNAr+EFPchBZ5tCtCzUEebL
         1QwZHEX346/5E8eudrF1LN81XYu6eP13o4F/wh5QGkC4//FMAHkW6r/aGFuwqCBT8lgU
         UQrmP1W7FrDcBz3nSS7h1+pPS6mt5TiKnmYhRgDmq0K4IHplCtxyPaZIE/7n60FRuxCH
         UeEVs8VT3w0VbJxRPFBvR9f4wpdq1r6hYo5lb2ybOAFHvBoocizG27B+z3WqEU0KnL0/
         JNqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796274002; x=1796878802;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vD8378luLoTjgMm1+AIhrtzv3em1wf6ekjsQzYgCHl0=;
        b=mzCg+0SayfCNY6IFI1QxiFgStcVVTykX1fyN8eqeNtEbUh+W/fcjLKtmwJzHc7hQ5z
         ioxV9abH8RE8im+7cNQDzmUtbQNslz04V8cstGq9SsGl/8K4GYn8V4Tn1p0ChYypZ8rE
         chkGYHImn420QDggzzN9uMUDbLnvDMPp9d1GbthlwgENHw7+UYA6S/o9DnBFv/t2Rr7N
         GQCh+3YlDPHIFOUBgjlJ5WG3Q9+zQlGjftghHd9CWNjB/nIMC4dnvVkKX7WJA7sd1AnO
         duLsV1zWq7VzNiJ0d+2T47NIxHVCZ3NDD4vjxs88cLNWq4gdkgVCZCRE/FSvK4slpHOO
         mceQ==
X-Forwarded-Encrypted: i=1; AL+hErHo6MyLUPwPzFpzgAa7sPgy+E2rfMjS2mWhCdODIc//u1RRuonxNOhUhEtMU11stEjfuCPxjM8Ljx5gnH1v@vger.kernel.org
X-Gm-Message-State: APuU4Z/hn1qXTE7v/2/iELw1ncoyt0uOCqxfngyUsZibhcD00k3bJlgm
	gQ8Z/3JNUlPKDTy/iajYzvGS5AAoUmWYi0gHWfpl6LvGW6MWWjeEhRFTwOb3ZtaLBN1qCoGOHkx
	NCdundyxCPSQQtvi3FXKZp836fpl9PRofYYif41YUdOwTpLVKdLVIJkGc9V/FPWIpADhI
X-Gm-Gg: AZFdTZdAcDWGyKlOeK2VIKp5nz2JwdRElIhIXuLACT5wCturSFOAzBJyZTLDCpx6TbQ
	bXcUmTrkLEZPUU8VSTGU0ojghNycSp/VCEeNnC9sNgaKEtQRMbp6UthLXa/XFUP/COi4waXDyZ+
	4ManAGhowhgBpd7jnra9YcTH+UgeSQPlOWOEXYKtCWKeZTJ3Vtz+HlVH4GfUCmel3eWVuTi9TyU
	mVGeO2FcwNJ3xQ+Y92RkxWawLMXtJGj39B6yHJdiTe0bIEU3uL+NvKDTu5mp4T3xRxWazrvry3i
	Q+80EVIphM8AOr02DWz0kYEbzoDnL7hzyKTKm0ZKEIl0a8+v1+53QaZgMmurEWE1zAeI46KNGOm
	Iwkkm+CzZoE2gad9LKg7BCvNcQDycLAZ2EMDSFR0j0PoksXcot8CL/H4TpBmnCTdjDaeLbi+Hut
	Zlc15F
X-Received: by 2002:a17:902:c942:b0:2f0:2547:a302 with SMTP id d9443c01a7336-2f03f1200eamr471324935ad.28.1796274002229;
        Wed, 02 Dec 2026 21:00:02 -0800 (PST)
X-Received: by 2002:a17:902:c942:b0:2f0:2547:a302 with SMTP id d9443c01a7336-2f03f1200eamr471324755ad.28.1796274001759;
        Wed, 02 Dec 2026 21:00:01 -0800 (PST)
Received: from [10.217.216.47] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f04a49cfffsm204182295ad.46.2026.12.02.20.59.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 21:00:01 -0800 (PST)
Message-ID: <25b27896-de15-4214-8be9-d84368cd9991@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 10:29:55 +0530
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
Subject: Re: [PATCH 00/13] Add support to control clocks using CESTA Resource
 manager
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Michael Turquette <mturquette@baylibre.com>,
        Stephen Boyd <sboyd@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>, Lee Jones <lee@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
        Maulik Shah <maulik.shah@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>
References: <20260420-cesta-sm870-dispcc-v1-0-eb27d845df9c@oss.qualcomm.com>
Content-Language: en-US
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
In-Reply-To: <20260420-cesta-sm870-dispcc-v1-0-eb27d845df9c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: n3TgzwtxotWhyCpMWr9bkPAayq7uNYrU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAxOSBTYWx0ZWRfXywjXbL10teOW
 PbqWQFwSwxyHkg0CKRCv8g5JFagNo7vNyYei4bBpE8gdvoB9UV768SRxRcl8WhYhScxPIK2r7hL
 zUTsJVAOuJ/ZNqrRFpIzhApDl5/BLOE=
X-Proofpoint-ORIG-GUID: n3TgzwtxotWhyCpMWr9bkPAayq7uNYrU
X-Authority-Analysis: v=2.4 cv=B54sQ+tM c=1 sm=1 tr=0 ts=6b10f753 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=YRf7fWBPp0RL-j9SrxAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAxOSBTYWx0ZWRfX/85ty4t96ujZ
 ezv9KEtyue3nOg98JLMEwGhPugefzATt29Gtywfb5zFxseQu9CKcrlgaHDVpr5pB8uY54tzczPN
 Q+dzR6Mm6bqXDmV9OyK9UqoGN1+7cX9v8CZqOqlSjQ2wIe2EiXV+c52XepcKZxv5Qfix3XSu8Eg
 57sd02nGu+e7Cz20BzNtfMyLIniiRs6SSx6XrS/o6uDh0pMJ2WGP6FcrH1Hu3xWymeDIXS4Na6g
 Koke2CgdUmR7zQYeOp2hQ2IxDdtbYTkAd3LO7PMuz292PVraCa/85iyANdGef3UDKocd1HLd97k
 KeC8jqe/wdsXZQM9yKThPxPDl/lNRkBNMhlRbVMQNEPWb3GayE2UXKiqXFevZApNutKJ1jARZ6g
 Da0F+h16mbHMYRBiD8MP0WqrhCd+sQ19jOKCWkeZ2yHfywNWXDIkoKCL1nooikIzKxuCZzJn39y
 L2yJ6ejyN0G78Kawc1w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 spamscore=0 bulkscore=0 clxscore=1015 malwarescore=0 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030019



On 4/20/2026 9:58 PM, Jagadeesh Kona wrote:
> This series adds support for managing SM8750 DISPCC MDP clocks through
> CESTA (Client-side State Aggregation). CESTA provides resource management
> (e.g clocks) for local subsystem resources.
> 
> Without CESTA, the clock driver directly programs the clock tree (PLLs,
> RCGs, CBCs). With CESTA, the clock driver instead sends a performance
> level request to the CESTA Resource Manager (CRM) driver. The CESTA
> hardware then aggregates requests and scales clocks to the required
> frequencies.
> 
> Without CESTA (direct clock programming)
> ----------------------------------------
> 
> +------------------+
> |   Clock driver   |
> +------------------+
>           |
>           |  programs PLLs / RCGs / CBCs directly
>           v
> +------------------+      +------------------+      +------------------+
> |       PLLs       | ---> |       RCGs       | ---> |       CBCs       |
> +------------------+      +------------------+      +------------------+
> 
> With CESTA (clock driver invokes CRM API's)
> ------------------------------------
> 
> +------------------+
> |   Clock driver   |
> +------------------+
>           |
>           |   sends perf_level request
>           v
> +------------------+
> |    CRM driver    |
> +------------------+
>           |
>           |   sends received request to CESTA HW 
>           |  (CESTA HW programs PLLs / RCGs / CBCs)
>           v
> +------------------+      +------------------+      +------------------+
> |       PLLs       | ---> |       RCGs       | ---> |       CBCs       |
> +------------------+      +------------------+      +------------------+
> 
> This series includes:
> 1) Base support for the CRM drivers
> 2) Clock drivers support to communicate with CRM and control clocks via
> CESTA
> 3) SM8750 DISPCC changes to control the DISPCC MDP clock and display PLL0
> using CESTA
> 
> Signed-off-by: Maulik Shah <maulik.shah@oss.qualcomm.com>
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---
> Jagadeesh Kona (9):
>       dt-bindings: clock: qcom,sm8550-dispcc: Add display CESTA support on SM8750
>       dt-bindings: mfd: syscon: Add qcom,crmc-syscon compatible
>       clk: qcom: common: Add helpers to control clocks using CRM
>       clk: qcom: clk-alpha-pll: Add support for CRM based PLL ops
>       clk: qcom: clk-alpha-pll: Add support to skip PLL configuration
>       clk: qcom: clk-rcg2: Add support for CRM based RCG ops
>       clk: qcom: common: Add support to register and control clocks using CRM
>       clk: qcom: dispcc-sm8750: Add support to control MDP clocks using CESTA
>       arm64: dts: qcom: sm8750: Add disp_crmc node and CRM properties to dispcc
> 
> Maulik Shah (4):
>       dt-bindings: soc: Introduce device bindings for CESTA Resource Manager
>       soc: qcom: Introduce CESTA resource manager driver
>       arm64: dts: qcom: sm8750: Add Display CRM device
>       arm64: defconfig: Enable Qualcomm CESTA Resource Manager
> 
>  .../bindings/clock/qcom,sm8550-dispcc.yaml         |  48 +
>  Documentation/devicetree/bindings/mfd/syscon.yaml  |   2 +
>  .../devicetree/bindings/soc/qcom/qcom,crm.yaml     |  83 ++
>  arch/arm64/boot/dts/qcom/sm8750.dtsi               |  23 +
>  arch/arm64/configs/defconfig                       |   1 +
>  drivers/clk/qcom/clk-alpha-pll.c                   |  15 +-
>  drivers/clk/qcom/clk-alpha-pll.h                   |   3 +
>  drivers/clk/qcom/clk-rcg.h                         |  23 +-
>  drivers/clk/qcom/clk-rcg2.c                        | 242 +++++
>  drivers/clk/qcom/common.c                          |  93 ++
>  drivers/clk/qcom/common.h                          |  57 +-
>  drivers/clk/qcom/dispcc-sm8750.c                   |  89 +-
>  drivers/soc/qcom/Kconfig                           |  10 +
>  drivers/soc/qcom/Makefile                          |   2 +
>  drivers/soc/qcom/crm.c                             | 996 +++++++++++++++++++++
>  drivers/soc/qcom/trace-crm.h                       | 111 +++
>  include/soc/qcom/crm.h                             |  72 ++
>  17 files changed, 1834 insertions(+), 36 deletions(-)
> ---
> base-commit: c7275b05bc428c7373d97aa2da02d3a7fa6b9f66
> change-id: 20260419-cesta-sm870-dispcc-5e4fab72b53e
> 
> Best regards,


Thanks Krzysztof, Dmitry and Konrad for your reviews of this series.

ACK to all the comments. We’ll address them in v2.

Thanks,
Jagadeesh 

