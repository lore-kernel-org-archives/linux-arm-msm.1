Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854945;
	b=O0jTI3eoCMmWzU/q0wPxltJjCVjH5YlfmiU/aR4DE1Pi9IxYEZK59m2wnTjtyV7XYTa9
	 Cjqkvi6frgpfqI8KAx24TyW/7mJGkMyeDPtFRfo4WQg7lNFkCZ4nwRwYdG6hw3y66Fzvq
	 s+xTEPqZdIjjnHE7GiLe9y+eerdvs97wBWLjRfyWKvRV78VTeZOGc6xUDemetQJ8mMjxu
	 2ZcuX8LagoXPwn+Ksh77BqwvNcw/yAA2+Up0zbrpW0dOgAqspF3VyCcL4VonJg1SmszNe
	 JYsnVNaQNlJTnC9EkimJeIzYtHKZtTc4J8ozwKRJEk0qJuJxbWJ6mvZtFfaXGPWBVbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854945;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PRndWwgIwrwaAvU8xMcWW8FeommqVUuYpWpAG8JUnTQ=;
	b=xANUI5nRmESI0YYj19MJaK1PP97RAao+bSmPFB8E3yaKF3zFLzSud4yhSf6evaYpH4LG
	 OyKoryzbpsFapNbr10WrihHzXBniikiuRU8zRH/j/5BYuZaWXWrW2zEk2eaMFtHL275P6
	 iDbmrcACmhyL2D90bUQa7H/G36la4VXWuXSizAfuVk5dLFTeZAL96Ew46twZPbSJRVSIQ
	 nGPrf3RqMExcblV5+nqxsvimqS6JknxNstDnBrkOcN4nkzuE7MoPRQtdvxIiUxdzwrHYX
	 7/ttc5XtOVU6q2NH9/mn8SKt2eqnqBGf3ztuwEqWoBxtepcW9ysVqaGHMIcGe/KI3Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gUnfIa71;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c1pVrt4S;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16822606A334
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 12:09:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16822606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gUnfIa71;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c1pVrt4S
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVAKo3464478
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 12:09:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PRndWwgIwrwaAvU8xMcWW8FeommqVUuYpWpAG8JUnTQ=; b=gUnfIa71tYpl5N5T
	9S6GPApFCbeyv7ZdkF+sZvp7qd7Q/Ba6ENyp7dInLfLrQv+wg9ZMvxgQJ88Y6ctZ
	saBDvzQ85YQ95/Rl8Kvlee8pe8JZcSMzDFFf9uKKS6SB74D2ATNcn2MQL0vZTpQ6
	rvqrF8PISNsVU/fA7wf3SvJY9Yp56CIDGT2lhuGPyuhWoXIXLFzwA4UQaHAKkTdp
	+8e4H5rux9jwzp4aitC7aUez0zHpXHVQnaybDKq5R2GGx79GTYXr8lbToUkX/Khz
	zuxh+nPdQTmAO/HSO3Am2DRK8FItgRIweVPFxU1KvLOobvLgY5xY030i4pQbcJij
	t/5uzw==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2wyg673-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 12:09:03 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7dd82fa3a57so82288137.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 04:09:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797854943; x=1798459743; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PRndWwgIwrwaAvU8xMcWW8FeommqVUuYpWpAG8JUnTQ=;
        b=c1pVrt4Sx3gH3b8PNEFNx8oLXGNGcaX00bToCClgtc0vLV57pB+S1ScS9Ql+tYqD7V
         PcX/X6k9rcUPSWHfRuNIelqkJC0UUKbRdSkMXntS53RVS2BFqAZLP6KFWGp+mH1C/ON5
         p8tVumNWNRa5pEC6p5V3hCbakQ5U5Ho7m4l5wyDLxadTn+Cidz4Ri/MSwFNiwiEr47tJ
         iUVv6jV3xOUC0GXS+lWr618XknrqhwqjxCIiUwEPpyqqNM5JWve72VvL/OC4fLJ8y6Tp
         ODbVVm11IkFU2TK3sAeHDsYiCwhEHkt1MDMe++B1hDc0mc4GAIsaJKj/xINZUZomKVug
         kJdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854943; x=1798459743;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PRndWwgIwrwaAvU8xMcWW8FeommqVUuYpWpAG8JUnTQ=;
        b=x+rLSEp0f+2IePZS+OWsOcGCiWrYKO9xy51zTX9yQt8mtG6Rj9mQnSfrS1/Tp1HoC5
         jDeLBBGcRGDoKSOzGkQhX3hdzDskj7F7ZfIbqeT5R0TNWyixcC4uEqptArE5MyG75PJg
         YtKr3mdR09TC++PMh1J85Oa90eRhrF8HzpnNp/pi/dHF4M+kSCjdARhoaVw23UomzciN
         4FzEXgf15dAwYoyzC5FR1rBuBjNXtG1/q4301Xw21RGex342QLSOQGw/uC2L5x72hqbX
         9V2IoiOm9mQvaeC7DjmK3iwQJQTDBZfBh/K4uQBqc+jUfLlG1sjm/v2SpBxVoxVQOLeR
         NJFg==
X-Forwarded-Encrypted: i=1; AL+hErGhKTq5mXhg6aKSI/hPvp3UHk5vQWa8QzgGx32sIzgA0me/tTFkfW+8L+YZ9XDcnNhcufHBbnCl4cK5kNXd@vger.kernel.org
X-Gm-Message-State: AB4q+uHKdZ+fcaz7RSsqhYAyIjgNCRhKPfV8Vj/3oJXVGjseHNSWDbyP
	UZtIlmN+kUzYIcnQay/ott/MJmUxdlhTX2Ivy17onrJqEuNTZ2qaCI5yh8nsxoEtOtqjiuFvt8S
	A33LjPeFc/zQEZ4mBA1vhNSa9a+PKI+JPdQ3aDCoBJCGzIRTH4zMS0nV1x8bYvITVTPrC
X-Gm-Gg: AZFdTZfiX2n8yLJ8pXm7g1n5IaXsuc8YUj5EvL/aTKZIe8RDnsM7JWzhhAfj76Fuw8m
	QgPy0Dm4dwgH1o2vr9re6ZKMcqrxPKXCeh0QUMr1yGo0qu15J1tps4eFnr6cq27Dlb7NXYdy8mV
	a2Q1On19a352eK/ldiGXaRhLmbLwtP8vhejMRZwboJGsoFpqtL3xUK54mTn4D4Zn59CAAV+Q79W
	c0xqv9AWbZPPA+Zhutt241levSkRA+qfZn4auObr6wW5cC9NakU8cZ1J/Vwn7a/W/op0F5R3QLp
	MZr1ic90ON3tNNOlSdUTlx2MhdwdlrsZbjHQPi8W0wI79jrW719GJkEmi4Ww+mmyzhcxKYToREh
	PM1ZrfiIElOLMYbIhw6q7UpUICVHrV7Xf3pQ2QQHSAJt+xd2UtBC49LHO3MLBFX1jM/dqpxiInK
	MyFM4L5g==
X-Received: by 2002:a05:6102:8350:10b0:7dd:7e22:924f with SMTP id ada2fe7eead31-7dd9087b2e7mr1791572137.3.1797854942922;
        Mon, 21 Dec 2026 04:09:02 -0800 (PST)
X-Received: by 2002:a05:6102:8350:10b0:7dd:7e22:924f with SMTP id ada2fe7eead31-7dd9087b2e7mr1791561137.3.1797854942540;
        Mon, 21 Dec 2026 04:09:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d01122a70dsm1025495a12.5.2026.12.21.04.09.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:09:01 -0800 (PST)
Message-ID: <0c3fef2d-8875-496c-9876-1643f1698b3e@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:08:59 +0100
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
Subject: Re: [PATCH 2/7] pmdomain: qcom: add CPRv4 power domain driver
To: Robert Marko <robimarko@gmail.com>, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, ilia.lin@kernel.org, rafael@kernel.org,
        viresh.kumar@linaro.org, ulfh@kernel.org, lgirdwood@gmail.com,
        broonie@kernel.org, angelogioacchino.delregno@somainline.org,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
Cc: Konrad Dybcio <konrad.dybcio@linaro.org>
References: <20261201213534.343361-1-robimarko@gmail.com>
 <20261201213534.343361-3-robimarko@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201213534.343361-3-robimarko@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfX+xxu+o7c+qBW
 dIjTUbdBFOvZs9hhR/z2p7+Y0NgyDvNeDaQZttM1MkwOJX4/eYkuuhqqwCHRm92Iy2yBNXbMh/Z
 z0onKVfDROsNDX7JVBUn7S2GwnsxWtU=
X-Proofpoint-GUID: HaFawn1TloM0uVXu6O_Js_4zgKHZZidb
X-Authority-Analysis: v=2.4 cv=Wre+otfv c=1 sm=1 tr=0 ts=6b2916df cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=tVI0ZWmoAAAA:8
 a=pGLkceISAAAA:8 a=C5EPxrfxtHPOhalRblkA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22 a=cvBusfyB2V15izCimMoJ:22 a=-BPWgnxRz2uhmvdm1NTO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfX54dvXenx4DQx
 AIyciJM+iLqQgC1HrvS2TzliDKIHrnEW3vjJwQM6K0xbV49OUZ9sOQ9yM8dVg8DFpeTtAMctbjH
 wtLjdTFHI1q8HXJPU9DqI6XXNSi9JYNxuxGfH0LF5LGu66DE6lN7hkksBKra5FtCJsFw0Ve27iJ
 07/vKxD2x313D0M7LdF5MPpsyOwGtuPzFip6xktCrJBxIaWtxHKO+82FqD2Y2fE4P6Ag8iyr4Ec
 fTmfuCzFhTmYTJ60m/6qMt6PwxQ5X7jBW6GWZTkf99+ekjyzx1zoid2Ro2mHrIy4wTEqwSOmjVh
 H0ePSlB6k4eu2s509WqDz4S0ZTJxXoMSd0BEjWZlzxYeUaduwijLYQwqXnraUxLx/oLGmSiPAXT
 AO6WfsnEmViDyrqmaYf91KHbogc8CSCf1gt3vT8kACg7nMhITpmsJTAxZoVX6LIonbnX86eWFzn
 yXX2cWUIREvZcMRdW0A==
X-Proofpoint-ORIG-GUID: HaFawn1TloM0uVXu6O_Js_4zgKHZZidb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 spamscore=0
 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210030

On 12/1/26 10:34 PM, Robert Marko wrote:
> From: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> 
> Add a power domain driver for Qualcomm CPRv4 controllers. Read
> calibration fuses, map OPPs to voltage corners, and handle CPR
> interrupts to adjust the supply voltage. Expose the corners as power
> domain performance states for CPU frequency scaling.
> 
> Keep controller and SoC parameters in descriptors, including callbacks
> for SoC-specific OPP selection and array power mux control.
> 
> Based on the CPR3+ driver by AngeloGioacchino Del Regno and Konrad
> Dybcio.
> 
> [Konrad: rebase, a whole lot of cleanup/fixes]
> [Robert: retain CPRv4, remove CPRh support, and adapt for IPQ APSS.]
> 
> Link: https://lore.kernel.org/r/20240708-topic-cpr3h-v15-9-5bc8b8936489@linaro.org
> Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
> Signed-off-by: Robert Marko <robimarko@gmail.com>
> ---

Dmitry picked this up in parallel - can you rebase IPQ support atop
that?

https://lore.kernel.org/linux-arm-msm/20261219-cpr3-gfx-v16-70-34de6f321794@oss.qualcomm.com/

Konrad
