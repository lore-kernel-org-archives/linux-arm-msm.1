Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596618;
	b=UCAfkLcyXia6QkO68D7beIw/WA3IqeTcEdWHYda24YyN3Q9ty75PtlDk71FEqZI9D5/c
	 SZ83wGwf/h+cE0V52RFDbTRao/MFnpbCEo3AHHFXzw5BNy7XL5inqg+JMUE8lXOvg36Tw
	 ndLXrmBw4NDw3Dt+xw7APSvnRLSn60xjKR+eZoFCto0mn9SCGmcWFjUS78xYl6oCLdOVa
	 B/WyKP2kyfH2G/NqcByr6htLqyvHpobaeIYZqcRLHi7TceaTPaCsvxRVh/gCaJ2VZFJgH
	 RTn0tlhbgp8YZmLGTqgkKIAbrBUiVb567RkBgvjUuIAowbSOYmJcLCB1uAMrF8HJZkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596618;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zq3cpvCPkrORmsWtu9RqELVynCjn2gPV1LeYQBAa0xI=;
	b=e/uWBo6cf1Li7gsnj5w9JfEqty6q2/6IHxdz0hB24lKhONcLMxzL0mm4T7MfHP629Brp
	 bmGXF1vI3S7w0CnRttSie7u3xuG1imGXquJoeimHnPxQIqtnxP6WX30KfmYTWV5plxUao
	 HAWw9A1DT1ySp7tBWse+SECZqvsq3trc8egoneoLrEqe6MRWwHS2NJiAoMtgZY3mYRBLE
	 LHvGcvmcVWzj/7UNZS8sQQ7AIngFRb7Auq2WeQ8ctgr6pU8iXp4rVQHglAOFbPQwGoIsh
	 NwNg1owJAMsryd303SmMFjLwIS8XX/piDA9QPCxUk5Dn55JmjIaWvJdwrXhtgf9x2CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CS6tn1nu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zy3313sN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BC07606A331
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:23:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BC07606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CS6tn1nu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zy3313sN
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg9cx3236475
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:23:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zq3cpvCPkrORmsWtu9RqELVynCjn2gPV1LeYQBAa0xI=; b=CS6tn1nuLrYoeyyk
	oVpnduEHt9PLLimlBYmOgo39MxY8OJ0Z1YyjqzYbS16cAwK2UuwIWhkAUjX6ysmQ
	U6YbzPFz+jxyoxkSqS2BaAROtgZH5zMa8FPcWC8IYg9njYM50M/a+hEeVSJLXNep
	uXtzQakhaWLDKuaiA2GIVcqvfdgNATPlzlRfn4LjmbM4dmeeviDIiYQNYSB48CIr
	CA+Ez8GswQQEgVqck6DjNmcWWF01NrKIeLqbHYZNzEWcOd8AH7dmFdCyomB9zbXH
	VfcZ1wcJzS4a65pebxj4vTiozvgbQhSkKj2euoamY0NDtLUKLyx2AWmIJYQgJffr
	kVE2Eg==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2ryggvn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:23:37 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9243e09e167so5339176d6.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 04:23:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797596617; x=1798201417; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zq3cpvCPkrORmsWtu9RqELVynCjn2gPV1LeYQBAa0xI=;
        b=Zy3313sN9mDW//VFmO5rPfn4SbVv9eGa742XKN/Kw8f03J7ESGbRvcmBFW1ifdsJty
         JzGKhjz0nai4D3QkgSCvc4XjJNq5S5lRmcDyzgbuXWa2d1EftW1dPjm+/4ES0Ick01Jh
         RQCpzlC9LOSJanxAPrxqC872tdj8p5hFh54RtKL618pmx8xcYQOeWi+4SlFJFblK253L
         ceH43OE6E1TYIqFtpllQOeZ70fDmPVngs5nciJR+jH6XHpdO0C0NR4CyMXHjnQa2HZWg
         MxoOtgqxkUSz2kFFR3ie6WNpRyEAHW7OBpiX3hZHjsu7oA+HJMofZHzHSZxmt3+OYDlE
         eWqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596617; x=1798201417;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zq3cpvCPkrORmsWtu9RqELVynCjn2gPV1LeYQBAa0xI=;
        b=zCDP+HdRPyf/e5MzSePS3yCmSFseWAyc4bcQ2K13RCVWrw1GGUoEAmxCMnzzSVxC9P
         hy0BBPDxgsPktRnkIsLXzhWHn4NUi95a2kU8xnF7ip+GgChKmiBLqrD5YVeyIKE66+G2
         du0U3HZEBALkW7A69KckfvjyvLusD+GoR298vlayiw8Nps9zaPKfLHrdYF9CnuI+QOAy
         /eePKSc+ONgYhQ5VhaSq/Y6RE7ZfX8G4aqdBvPLHnJwqx04wDEwZPfedAckjO1g7aI+d
         zjgvBnLoHzdTNG7RJTLZem+nhXT37GFuZ8cKLy+qzxXD+BFpg9OvCNkzDjsZj1H8Bl1P
         PoOw==
X-Forwarded-Encrypted: i=1; AL+hErFrGYQUThOzQewmt3TtBM4bUjW0MLgVzhC/6ZuIAq3HXFb7YoyLHP1N/0VzewEGzLIgS7ihg8CQ32/jKJVJ@vger.kernel.org
X-Gm-Message-State: AB4q+uH5aVfbVrp7CHPGo8QVYS6WkUYKhGgBV7HEdElMA46uBQLKDQUi
	pSl1KKSBpxjSZxo5AXoBkUobmdaq6zrq9grYQIDEgcPXngSXRGIwyOvUzOGAieVyOl0m45Lg4/g
	lUWbmjaYctcNrYmfFNPsn+MZD8NMNEpVUymS38lA9aUrgKCGHOrOImu5RPA4CJuOMMLE3
X-Gm-Gg: AZFdTZddHO2TikHo8d+7sy6gVPFXMxtUk2CR/Rj1HO9QtCkhenqux7JJSnYRxPLxNdk
	gaH0EkkLSUQE4zfoiffFltjXo/MXzTSGfhXwCZyVvtGtpKQNbpPyA2Si1iGybtdbuZ/JUENJ6MV
	7Cn482A8Mri9HTlhTyYrugQDIT4S/qZ+kVmVnOHj9fP8bb98fKr3G0/F/arN8ZIQ3aXx9Zw8k2u
	531tSl157SMV6/tZ/aDcTFyJM0KXPNtEbR74Rg7zQ12Ez5IgbLzEns42TN5lKc6JzVtI1u9Cbn6
	H1/lZeiYzRy7Up/l46ngXOkA8EoWJVB1USpmgqayZ+PRcORunb+GeD+zQtedtUpbV3BZJP1dVjB
	u6TnS5o0ZTI10/rn+9jsYR3nWBO5QoY9hjp/t4JDIU9k9EmE0ldRml0WWgwy3XF9iED2YgLYb5y
	ewBIz4GQ==
X-Received: by 2002:a05:620a:2409:20b0:94b:d007:1d15 with SMTP id af79cd13be357-94f0f040c9emr858637185a.2.1797596616481;
        Fri, 18 Dec 2026 04:23:36 -0800 (PST)
X-Received: by 2002:a05:620a:2409:20b0:94b:d007:1d15 with SMTP id af79cd13be357-94f0f040c9emr858633585a.2.1797596616044;
        Fri, 18 Dec 2026 04:23:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e93546sm257995866b.26.2026.12.18.04.23.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 04:23:35 -0800 (PST)
Message-ID: <e90a7ff2-ca28-473d-b31d-b29a217b1b28@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:23:32 +0100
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
Subject: Re: [PATCH v14 8/9] arm64: dts: qcom: shikra: Add OPE node
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>,
        "Gustavo A. R. Silva" <gustavoars@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bryan O'Donoghue <bod@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-hardening@vger.kernel.org,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261106-camss-isp-ope-v14-0-49c426cd2715@oss.qualcomm.com>
 <20261106-camss-isp-ope-v14-8-49c426cd2715@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261106-camss-isp-ope-v14-8-49c426cd2715@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: OnYenTVTCgwShULfLjetNW8rRSPl-6QC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfX59rMU2gbM+xH
 RrQjF0uyl5pJ5+dOEe9o9p1qJGoIkfYc3ejXIxlC/MvGXjvP7HdQOKnCjomY8gJkmSNyeWhF7HN
 PX7csi9/cuIW8FgbtgfPFBIzoi388C0LcocMSFj+F8ViDl8JUPaKMtd5DxaS8jRtaTL/zZn1oom
 /PjJWIID9/qa0szmlwoO5ZzIe4R2C7SuIpgk2NkPFvXTrXSwLt89VtYpUisLIjgx8sHSMCoz0ks
 TEKT2orcgZlR6z9hqJ2UyAgrhM/9fJMEylPNDx6a5CIz+Pp1yVWj9MHJDhte2cNA0fyz4xmLOaR
 i4H+io/VwHiGgso/YBlK452I/O3Mt8ub90aCJKScVe9HapI5ut0c/tBT5an8OdLKoJCHZYsGWqm
 kLvpCX6zTUj8foJxMcVNmspBM7cXQ8Vlu4yk4rnFVOxGdQHVy8yR6pE0NFa+gA9u/cwqWjXyZCQ
 iJmkMuekyAsmC9in7gQ==
X-Proofpoint-ORIG-GUID: OnYenTVTCgwShULfLjetNW8rRSPl-6QC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfX/RYEEBXIG7Rs
 aBOsC0cmlz+GUiJODqCV9nawmo2nf3lXo51sKJP/6AHE52a6GYr772uMQqu1CNGPsOuhAng2kh7
 Eu+j9OrYLSLUXmCE9t/KX7TQr7zBKn0=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b2525c9 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=S8kDzppMmWJMqCPq1XIA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180049

On 11/6/26 2:55 PM, Loic Poulain wrote:
> From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
> 
> Add the Offline Processing Engine (OPE) device tree node for Shikra.
> The node describes the six register regions (cdm, top, qos, pipeline,
> bus_read, bus_write), clocks, interrupt, interconnects, IOMMU mappings,
> and OPP table.

[...]


> +			iommus = <&apps_smmu 0x600 0x0>,

This is the CDM stream

> +				 <&apps_smmu 0x620 0x0>,

This one is for OPE reads

> +				 <&apps_smmu 0x640 0x0>;

And this one is for OPE writes

And downstream limits the IOVA for OPE, TFE and CDM to

base=0x7400000 sz=0xd8c00000

do we need some sort of a limitation mechanism like iris is
now fighting for?

Konrad
