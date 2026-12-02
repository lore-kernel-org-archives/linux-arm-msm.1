Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222785;
	b=G3XlCCxbBqOaD4s/b9C0Mg9V7tBf2kpR3dn46D3QBptwQM9YpSMl0Sx6l8Kq+XfM5Edu
	 n5/7VcK/8NOcC7WGmDnWB8a75N25oqqH8Pus+RKoWklEI6KVVoo0v4PW834q5pu7Q1BDw
	 yvS/GNtmlo7iH1Mh7emIAac1z+E6N+yebau8jWvozIl6RuL1nuAckN6rGeSuQAODooW0w
	 eMKonQLJQGmmMiCRwS9s8yHL+PrA6aOjD2RANLvfDfNtRBmruNw34InQL4dF3wRtdAoBJ
	 aXRFqaJv0NFGukYEtGHsFKaa2so3Kzz3F0FvGfwp5azBvZEDPOCq7vOYGOk2u21rdDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222785;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=rNOuIZpoKKfnkTbrWhtrZiMJC34bJUkd9ZEfR058Bug=;
	b=0Gp4yxH0sFVUsYUHFy01br/PHPx3BoeGx5ydHp8zQD5YKsU0bYKQQ6wvsDkwO3tepqb8
	 tskh+N/DycEYGepPINgtZ1btb60EqWH419NFF7FtlYAlQOigzy+jgKsv2QH2Vp43RKEw6
	 XhEmKWgXFsI2eAKiEdoiXTgKEA17xmU6LTma+Nfuw2C0Z0gEWyQKtr73Fkysa8iynFUeU
	 ywEOqRhjppksMq3E9tOjDM2eCOy5KyURgHyHG6SMMgmDR5RUVRhjmFou0HdHbs4e9Rt9b
	 9KmVYbmOGhUUv5aFy+lHsWG47zCwYYGBIGASOwTiLDbsXHCjxZfQWZpkF1oPVYqgCyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IynC3hlx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iw3dS7Sr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E026606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 14:46:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E026606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IynC3hlx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iw3dS7Sr
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQEWn1708434
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 14:46:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rNOuIZpoKKfnkTbrWhtrZiMJC34bJUkd9ZEfR058Bug=; b=IynC3hlxJS4773Td
	rF7V/wEzPnntBxRcoF1R550QPNoO0kPmcxpIVwxOgfk3oj5AoNb5471UsUk8kLtr
	hgbpTsKqJjfzzKYv/L1PAUIfbMfSmBKU/der1SxdoWbJG7gEvO4XOKWXRwyw+ISz
	VJcPpQh4QUwNPVuGyRp8+ZYZRCGgu8gvDRRJa57iIo/hiIABsqQES2pP9ObgpANv
	pPpYjBTYulKxoQDs+D8olSIx6JReeeiyEZmhQln7waibb4vY7qnlWv5nvh/hYFyI
	5Izws6Ynf7sQQHv3srlIjUZIxHSiLGBBP38H/0myq4IMHk8r3Fu3/aQC4B18aiDv
	KHS8Gw==
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamykg5wq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 14:46:23 +0000 (GMT)
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-4adee0794b2so823146fac.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 06:46:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796222782; x=1796827582; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rNOuIZpoKKfnkTbrWhtrZiMJC34bJUkd9ZEfR058Bug=;
        b=iw3dS7Sr+z5TE4krViXMryzcUCDLUiJ/M2BjABFeuur6V+trbpPboDDi3uV49y+4Hp
         H5lWxrCq6bvZs8Xt6mR5sNyqypTLZeKpJJNbURqA0Kwf61nKx+PWaBi+UrkRSafXxh0R
         yJMFmx9HcOPSxPNhknCLVAip184Nkq5cKFmOAwuj8B4b2EymSBJlThz4FiQX1dCY2xIT
         sTz0MpDnew465F8tYpQLJBHzekGJfgtHSlWgIMF3LPeu1Qh9hCY/ce3UP5VtuKN6d2al
         4PKJbOHLdihDaMVGTKMAxNk1gnrh37rlg27GiR3GZd0rTG8gzmT8eP6LCiq3iMe5D3yV
         uSXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222782; x=1796827582;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rNOuIZpoKKfnkTbrWhtrZiMJC34bJUkd9ZEfR058Bug=;
        b=ms4NbrYQqNWatS1/stoqQwHYzncDS4zTtKmX3VSWkTAs+DDu+JviBTAKeCpZvJPDS1
         rOQQgxAb928FqTYzs4PDQKsatB3wy/iyBdN/gBXuaRwKBE9GeHk6zBdJQ8suPkk1lwZ6
         cEgTOU0FWb5i9p3b23mtqC/GTU1o9sz4li1Y/V4fkBOyt+XMC/WNroNW6zt8sHGaZCI0
         v5WC7hX625DMa0sFsR9Hilh7qkZb1UshK3PfEU0BlAQF688eOwgg4NoBCXBBiBVUE8LG
         lubNRdJ2xIInjvuXYQKAHyKts/iOIB+bMDEkq4pzAW1wD41vmXe9a8IBbCDps6BRFCFV
         UsDw==
X-Gm-Message-State: APuU4Z9H0Xo6lrbav4+qlg5iyBvNl949N8IyzL97wZgH597DdbJ6+BEP
	qG2ajJGrE91V7Q93/NlKIkCtAuKI5fU6agXWVkS46SLtkutmEQeKcs6nPsHYCZHx/U0qghgS3ru
	ID8DHCXjEP0rxHajDxdc8e+YKgJ3Q583TVmAXowFtj0ClBWLRutj87ChnHDvuJ0bnjOiP
X-Gm-Gg: AZFdTZeyXIj68rzJvBnu1Y9WiJ9Lg5nhCQWfATeVDoL+EX0HrUwnq5dbVWuIgB7Rav8
	uwxImew71nE0WnM5dXfJkSyiBNeiTMmqyKZ6ilLIsq8Yd7gCEce4CQprpPSiYrssu6mLQi5NFtB
	BuY4UUdlVJro6pLyn0qtueFBxByE61owoZiP/CTXSLxcPXF2eA8c2sGSFSiQCveIjshJ6Gozvv7
	+3w9sUFq6EThqVt5yEcg0oyTAwcrCYI9wnLFcz3bjDQkIW7N1kT/ODxYgoO+xA/8u+AHwjmIKGi
	AgVs4obhJ7FvQ4cxhy1kMKLQrOVDg/X7HaAHtVoYF1xL+ft0tP3ZO41iqRhRP2QffERw2tcBaO2
	4KVscIyfcYdaPqwDa19ExybvlI/8CEsTgp2rssRkHqULDjFymFXJwurqspRg1ymPRnNf7/g==
X-Received: by 2002:a05:6808:1910:b0:53a:5618:af49 with SMTP id 5614622812f47-57a068166bcmr60639178b6e.1.1796222782559;
        Wed, 02 Dec 2026 06:46:22 -0800 (PST)
X-Received: by 2002:a05:6808:1910:b0:53a:5618:af49 with SMTP id 5614622812f47-57a068166bcmr60639144b6e.1.1796222782121;
        Wed, 02 Dec 2026 06:46:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370fc020sm16155880a12.25.2026.12.02.06.46.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 06:46:21 -0800 (PST)
Message-ID: <f7f9ac19-8142-4a8f-8eac-5616eb27295d@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 15:46:19 +0100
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
Subject: Re: [PATCH 3/3] arm64: dts: qcom: seca: Enable Seca Ride board
 support
To: Yadu M G <yadu.mg@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <cover.1795517711.git.yadu.mg@oss.qualcomm.com>
 <73f8ad18d65b6a6c5ad22d8a9730d7213f03627d.1795517711.git.yadu.mg@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <73f8ad18d65b6a6c5ad22d8a9730d7213f03627d.1795517711.git.yadu.mg@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfXzkzQJ0oDVCAg
 7FsUiIWrqWHWakiEC5nB4R8y7tFzmZWaSTvBHa38zOTSIz7Mid6dnT4BgEYevskCSMxxGxqheMc
 nsHjC/6grZtiDMVvg0A/635aptcTIrc=
X-Proofpoint-ORIG-GUID: YXLZau0zqrGgnNzrDII2eRUjDnz2qgHP
X-Authority-Analysis: v=2.4 cv=R7WWitRX c=1 sm=1 tr=0 ts=6b102f3f cx=c_pps
 a=nSjmGuzVYOmhOUYzIAhsAg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=X2OQS4sHIiFKpONtPjwA:9 a=QEXdDO2ut3YA:10
 a=1zu1i0D7hVQfj8NKfPKu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfXwNUq9iWn/6/w
 Ux4btfqIW1JglwUN/EUoe015wGxZfZ0qe+OZ5S0ZUjUrVKvQi0e+PIWIjcUsB6R8HmgKeQ+Q4n0
 //krEhAP4VQdaJz8FIelNZA2O+KwY4cSdB720CuVByXAua8OZRCaJmSXbtTHjawlf5ZOFlAyp8A
 dBDinV/nAXkEit9kPw04YZej17IwnvGvEuC02CeV0/HFaUfXvvmNapHENcHcMgSN6sqJUl0ZWVG
 TduYmwck/v3AVg+wEy3K6nBzEM0SUlSGJjY6gUyTybQBrzr+kkD8sNesREnT0iVF+jGCnEFnCpD
 pmMk2+0UEzIfDlxiWCkYImC4Ww26LJ46PyZGzUfF6Hio0MQ4FHtXesLdatUc6xUW46UAVhb+LNf
 frkcXGg8bxINu08KrBDOq62WK+UKDBIesJ25LUF34Fyzij22di3yp5nHjr5Il5RoHJtcOjY+qar
 cLC9q6YrT1BUNxvY3Sg==
X-Proofpoint-GUID: YXLZau0zqrGgnNzrDII2eRUjDnz2qgHP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 lowpriorityscore=0 phishscore=0 spamscore=0 impostorscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020058

On 11/24/26 11:55 AM, Yadu M G wrote:
> Add SoC-level device tree include (seca-gearvm.dtsi) for the Seca
> GearVM variant, where a VM controls platform resources (clocks,
> regulators, power domains, etc.) as SCMI server. Each client gets a
> dedicated SCMI channel and Tx/Rx doorbell, so resource requests can be
> issued in parallel and aggregated by the SCMI server. Communication
> uses the Qualcomm SMC/HVC SCMI transport. It currently covers:
> 
>  - 64 SCMI channels using power domain, performance and reset
>    protocols, backed by 64 shared memory regions reserved at
>    0xd7600000-0xd763f000
>  - Four QUPv3 GENI SE QUP blocks (qupv3_0/1/2/3) with I2C, SPI and
>    UART controllers using SCMI power and performance domains via
>    scmi9 (I2C), scmi10 (SPI) and scmi11 (UART)
>  - UFS host controller with SCMI power domain via scmi3
> 
> Add initial device tree for the Seca Ride board, built on the Seca
> GearVM variant, to boot to shell:
> 
>  - Configure UART15 as the primary console
>  - Enable I2C18, SPI16 and UFS storage
> 
> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
> ---

[...]

> @@ -0,0 +1,81 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +/dts-v1/;
> +
> +#include "seca-gearvm.dtsi"
> +
> +/ {
> +	model = "Qualcomm Technologies, Inc. SECA RIDE";

"Seca Ride"

[...]

> +&pdp_scmi {
> +	status = "okay";
> +};

This is already enabled


> +&qupv3_2 {
> +	status = "okay";
> +};

And so it this

Konrad
