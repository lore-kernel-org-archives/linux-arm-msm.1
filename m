Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263104;
	b=ACpqSPVXep/vu32sdcY/EUhjLS5qi0y+TtG7zJS9Vxqt3aw0xIgq4DKVwLMPeXj3vQUZ
	 B/jzxvzqGcjaKN/08W+dlhLdNz990no/FCHTrn+FQdnSouNbunsedLQR7JHNXtrOC9HHR
	 uCjBXG/991nYdzm4pSRNiceX81w6zM23+D0gw7Sl4+fX7OP/9nxJLgJhiShNCYyp7xwzs
	 0hBWytTHmCILlnXsBRO1DD+wPZN2nabh8+FeP3cxRV0esapKYJ2tX495GOPOnGqBqZJWS
	 5P/Lp7TUve8qXi4przPhOpFA7lnZkk7E7MQEds152WYiqQ3Q5ikjs56GMIUPjAW3ZIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263104;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=QFO4lHNxMKavBZ3tAYftYV4sRTIdCuXykAYMfBcTqNA=;
	b=aRLUa9ref+AQtVjQu8MeVsy5RqaZCDSYqKodpzDhbL7+vtpf4urAQHLrFFFkSPEToquI
	 sd82TSt2j0GKgmLcIMfgcRDcYO2SDkPx/zKMLwnie/zx/F8oCCFdXrcvy9BiGSVfuWduA
	 U1bfatMS+es33xPxpJhZNo009gd9TMMatrBZrn2nY6OPFLl4snRrpC7ppEKeiyyZtBUMn
	 1QH2ZHlCRTVNPH5PITwIjdOK38LBhsUWUy4F9TO34SHu5FlEY0vC9pw0mPpyY8NrxPmjb
	 BQAJv1XynEr041wz2zvfdx04CV9ShYK6/IzT88uwMYhoM0Aq4J/PhLIonXqBKEOqRvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dmKjiF38;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=grSXsfp7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 545C9606A329
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:45:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 545C9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dmKjiF38;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=grSXsfp7
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDkHxf063454
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:45:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QFO4lHNxMKavBZ3tAYftYV4sRTIdCuXykAYMfBcTqNA=; b=dmKjiF38XWoP+jzC
	r6Ekl9j1zhKw88nX8qLRrPjuNe+XQ/1ifPQLpBvmMGTJA1omQYZ/AHnHQPDNuaZJ
	NewqQk8aTn/e1HPPyyf4CSj9MaX8BIbbNbDXY6FvCYizoN4XcT9R4t033hAUD2w+
	OPJv18s/jib4dzp5LiWg28k+W6+IjDFRi69w8qp37D5Q1lIGvlqYZtPklubZ0W1P
	55NAEUPpYfQ0Ke3G4ucDU5lsB3tdGS/1AFeTdTJftMIkzz39XWvUnRwcpgkdewRy
	y3L1q+e6J8y+2ODBWyRBiz9iYGU+ExhwgCu1OzzkrBQfBzrD5jEVHwI/m+dk0kvx
	oxZWww==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegch82x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:45:03 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7cc0ae52207so112315137.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 07:45:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797263102; x=1797867902; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QFO4lHNxMKavBZ3tAYftYV4sRTIdCuXykAYMfBcTqNA=;
        b=grSXsfp7HRLezvkPLqnc780I//+JY9EZbAw77SFh6QAqD6jfrK78zbK4ieMFT9LSfu
         YUC1u2C3gVnxMbDrKGBF6QHR/poYxanQP1iQp4O7R8v4sBh2Vd/7veg4WgxLSW9Ly3U+
         FQ6/1XVNYVrFNmC9kehdkWcCsfT1ixmwoNhJrqRtm5gww+6y+FC9mNhkfNnW/L37pvA4
         3UeQbY0jqpoGitvPi0KOD8ljYUxGI7VOB+Y6MMGO+Unex6SJtM2HSgvpVWeOC7yvpKhD
         2vcgpZ7m/9Bd9BZ3rumEmGSdSNIwoY1KIk9IREZXDczu64TJVaoAzuiq7w8NTfAe6kVS
         iFvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263102; x=1797867902;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QFO4lHNxMKavBZ3tAYftYV4sRTIdCuXykAYMfBcTqNA=;
        b=CCNJJ2uJ4eEkufEPqBMsAfYcioQaLBvg67znJM5/DIhc1RWUJThhouo1TFnuTtmcAk
         PHbjnAnoMd/9kktCkQodlnVeL6k1zh+ZbMeFEyyp2Bg77ApqScMHCoTaTZSXqEiC6RLc
         7kSoLFp5RqmTTMOJ5meVm0eHczTgSbn6ynorJP997UPzfX2pWAeMcT37+a1BN8+9Td7B
         GdxB+g3aQRt34SYXWMhrnZSomFg3jW2CWfsHm+4XtM/O5XVBLG1yk4CM/vIiYQ3oLEaV
         OWM7pxaTu7PO6ARxNqR3BwOUV4eSiTg/uFiI6iXxEL+0y0hRJK+NrlWZzWoe04wOZISa
         uZ1Q==
X-Forwarded-Encrypted: i=1; AL+hErEAgDOf494A9/MKuM8kKTxLNdjwGfBZkGtA16snDr4A9aDKx6YrcQ3EOi5lIkbbBcgKkMor/s7lFAqXSzOb@vger.kernel.org
X-Gm-Message-State: AB4q+uFCxhXkcUfVCjxG2xeTRK4GJVMxuGBBop5N4K+3QUcl2jVIFssq
	U9Gm60DxV/511d/xWCGT5utExyaijGxfU01G6IvNY2MXvw+uDe/DjGVpr6a2bzZn2b9V8q5i4eq
	WPrDNGvO+KagGwLqvsxIOp9x0/pY/T8sBg18GPXKgTgaax56a7d+YDKF1JThcgHyDxF+EvKf7pd
	mD
X-Gm-Gg: AZFdTZcKRUnO2wYdIe5eQZWS7SUgXFL6FvdesJL6njx5tgzewqa4IWXEmfZenxTAY+G
	9Za1wBMHP1X/4YNc8Y2RDi2von1fAiPb2qoUvhTumllIaYN7A2wc3mgunUTfJMTyokZNCramfSt
	rCgYeMRnPBpfoocr02NIM7cmGkuvWWDQyZQpqEf57XNcyUaRVw3ivra5yPrLhkdjBzvsxjxpirx
	LQTcv8u5YRkiZ8FU/pdX22AOQF0MVdNIp5yA/VWD75lm2/CShYrjOoaaNoQbB5Uv7blGFbczJ21
	fMpdwK298yPeYH7eCN9nGtoaZoHhIiZC9hb5c+3CPISQaNQsr3mofYaybN8jt7aZBMDhuLXzmR/
	zgVeVWJ7yYBjgGAgl0BIs+YDISaawvI8N+sPqYOcBaZRkq2jkQisMtCOnseTkcVzurLDrtlU=
X-Received: by 2002:a05:6122:c8a:b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5f17c848823mr4434377e0c.1.1797263102440;
        Mon, 14 Dec 2026 07:45:02 -0800 (PST)
X-Received: by 2002:a05:6122:c8a:b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5f17c848823mr4434354e0c.1.1797263101965;
        Mon, 14 Dec 2026 07:45:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017a3ccbsm192473866b.32.2026.12.14.07.45.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:45:01 -0800 (PST)
Message-ID: <ca3d4478-184b-4b79-90b6-1fcbf3573505@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:44:59 +0100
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
Subject: Re: [PATCH] regulator: qcom-rpmh: support XOB-configured LDO and SMPS
 rails via cmd-db
To: robertijtsma@gmail.com, Liam Girdwood <lgirdwood@gmail.com>,
        Mark Brown <broonie@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261207-qcom-rpmh-regulator-xob-v1-1-be75eba9b1ba@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-qcom-rpmh-regulator-xob-v1-1-be75eba9b1ba@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: lbgLiQoQ-5zDvdgXQQ17tGAnFrafCjOj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX1+XVZzl+vN0l
 VU1FEM0X0vb0hK8fZaogrU6WOggFiI7BadXSiDTOO+VSebtuSsBM1XdmU7SH+6qWP7oZpxXcPXy
 ccHsK8DuE5RPH/+7x6yuN8MK44s4UogGGcoiWPcwHJc71oyd/H1w6c/R2bo5RwP7h9NgrLm56xi
 akeAS8D4ld1IvZF4W95R/MOn1tC9mJFtjGvriRqXdJoeDUb7tvV1BNAbNGlv6wYul00UKOtCFvU
 b91gG4sSRcc2Eo+S3tJuyVLr4kF6Pse4mLQHfZoq3uR9ntMNbpkZ9JOntaN5yaJSrOgDimOPnMS
 9oTwaVaPZYZmqa+XjjLiXh3W44UAIKi92zrAjAgCYGC4XRwULZL5M9xB6z0Z+f63AixrGsjGWCD
 oZ/3bJapq0ks3po8xysc5yDYFf6eRKP00STD8rL8PYxlC+izEtTESNkIauE7RSIgaRBGN7kF3OL
 lilWVTcYpJX+ygMcMxQ==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b200eff cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=qGlwdcRZ7fAEJojS8RYA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-ORIG-GUID: lbgLiQoQ-5zDvdgXQQ17tGAnFrafCjOj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX2pKMWutwi8q8
 hE9BcofBDyCm5P+wOmH2XrDz+rFOrbkaG3vyD6syQ2av8SVAgT8znSxdegtjKVyxbUfmkFdi6dm
 Pd4y/0HK3XzyQDt3daCO9Q9qqooIEEY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140062

On 12/7/26 2:50 PM, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> As documented in qcom,rpmh-regulator.yaml, the RPMh Oscillator Buffer
> (XOB) accelerator can manage the enable state of fixed-voltage and
> fixed-mode LDO and SMPS rails in addition to clock buffers and
> low-voltage switches. Because a multi-PMIC platform has more physical
> PMIC rails than hardware VRM slots, board AOP Command DB firmware
> assigns fixed-voltage rails to XOB slots on a per-board basis and
> identifies the accelerator type in the Command DB VRM v1.0+ auxiliary
> data word (1 for VRM, 2 for XOB).

[...]

> +	/*
> +	 * In Command DB VRM v1.0+, auxiliary data indicates whether a PMIC

I don't think there's any lower versions

otherwise this looks good

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
