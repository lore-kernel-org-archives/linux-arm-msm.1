Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989596;
	b=knJ9Dfx6NBzDouQ0HPrC4NIlb168WVn1HMQEMksmU3oqtJ5xL+x2tqGnIFqDQUfMc57c
	 OjS2vTliVqhsSyirWbJOD8hM3Ltwc9oXdN9Wbs7MiSZeaGSwro3wvwyi7ppi2qiTuyd3c
	 YGswJQCSbMB5JRu3UTA25SgX+rmoktQbL0+mXDKvKIT3MmazX8iXIh2/JvOZqVu8AKX28
	 DSlvwlVpwv1hCzk1RCudS/aAaFN2l8zD7m73b1paG0U6erpfWFRziwIPOFPOy2Ne+bSKI
	 SaYosfwUFT39L09swWQXTa3kZa1uF2W7uhB6FXvz/VXWJicvcLMInk/niqD1eAL3MdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989596;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0aK6SP7OE/iibJrQeDd0JuHl4S4MDr8pkNVx8FVVygs=;
	b=Qo/tqyVTtnuIL5AVF0saN1iP9wcwo08De21Z4VX1t90JcwrBtlBKZc/22kTxqRm0hFd1
	 3TL8T3QrrDlCFCh8EYSu3dvauqaV6rWtzurlKLPeEEvTL8M0wYCcaf2ExhjqtZsELHHsH
	 6VUA1/WWUqlBMMWq1IGwTctgUriz6m89KBkL8p6VvFPXMKV+2Nxfsn3ORQUXJgU60zUzu
	 hWjYGXJD55eY2MLr899X2E5V19VFQet54/14tkOY+gjOBizuDph5SYa9e8jyVNstXBwn/
	 JwTS3+KxEAPhrUeHSHPSm6oSqgbBseXrOpqE8OW+8kAzFT0kvfaKERp1FSDLbXnTGpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A2rM+Gka;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g7mLOVVt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85D75606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 11:46:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85D75606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A2rM+Gka;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g7mLOVVt
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pAQC074114
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 11:46:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0aK6SP7OE/iibJrQeDd0JuHl4S4MDr8pkNVx8FVVygs=; b=A2rM+GkaI+kQnqOV
	PgXsJ9Gdw+NRbRZUwzJrHrkKtKRhghOoKrMDObs6CwCSjMQ6p0gnLdJGkMDqFRuD
	M8fGP8dBbenD3tIXIy5MWvMCqkcEBwBSotZkL9AzxwHrTrGXocE1O0dY4mGXMfR2
	MnAjHlACv0yGHRoops1/2jHdp1dPtxykStGT5RT3EMIDlkmINdn1pPcQZVm5JuSx
	hszIDk325O1fYar7BsDUOooXOZ0umEgSu2hxMCkMyV8N2tlDBjJy76PKEGEvsDb0
	xsJPIV65tBOikhLA55UTTGJvZGLhQdXit5O8rF7ibk2kmbf/wJidyMmuS4gI2gr7
	6SQ1fw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt915ew-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 11:46:34 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55cbd8c22b1so2114191cf.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 03:46:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796989594; x=1797594394; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0aK6SP7OE/iibJrQeDd0JuHl4S4MDr8pkNVx8FVVygs=;
        b=g7mLOVVt3aHHspNewBMxf4Bv/wdD5msUKsGFCYHC9CCQdbD2ILI5vqYXVIVWemfsxm
         lm64NBv5AREXuQObIb+o15I70ftX/K55hBBKMXtx+bs2S0TfHFke2hKUjx+qOgxl3m2Q
         sA/4FnIKzG5F+PI2uqrZrP5ASgY+NY02qTV6G5JE//BRDDGu8MwBY3rRFBs4HvO2D/AW
         3Gr11oijn6eLhu2CCHr8PGb9w3v7o2KzPjBtkQVAvqNAE0Hpe33vUdsH8Y/QIIBM/MuZ
         xLBwA81DLQ1RlopCbtTovofO8r5ET0bQA3SHPv/WyWE/6ybhcLntviqEa64QwvM50Gsx
         XudQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989594; x=1797594394;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0aK6SP7OE/iibJrQeDd0JuHl4S4MDr8pkNVx8FVVygs=;
        b=kaMW65RCPGOIuwHqPVQqXplNiR3euN8yyNo/vjUQKGNYOB/w5cgoGZzlzCCk6WlnfA
         6zUjR74ENEQdUCJKuxf03o5W3xGEpqlDMYZYcxPscbJ8tGWKxQXpJ9vmJAvM7nvmCWgd
         5L8sE6lturj7U5gTG/4qHwwahbpaVXSNx2tXwLfWbGwZc6owzpdsS+aG1bvDygfTw3z8
         nCvxGWAhuFaR6/zNQuDbLn6pu+fND6wtRPi4qIjAYdnMhxvZz9vcTEJ8NFBb/aYttZhV
         ugBxwwhmrA9oD8bvrmjPIJZIOCTl/VsEsSoztPYH0OfbAOYeNTFVsK3DCnOd7browLj9
         Wcag==
X-Gm-Message-State: APuU4Z9LEXhEvUxhwZJNBcww+7af8AD0TQ8SobS6E6qFtLT5SMbWXxLY
	jp5D+CKW3rWpwuU0sS7q5pV7GkfoU3ZK51hdCYTeWOfKlopNJMgPfymdTgrwErsa36iBJOj1qFE
	zzsTXB9M8wdedWtqGGpfTTgYZdE3ghELnZve3fePA2NP1b02qOruUySho1xeqWI6GrTlH
X-Gm-Gg: AZFdTZfpodk6jzYhr8cyle/MYvJQfRzIqopLbOimGpf5Z4dwE3HEginrW2926XFsDNw
	XqCtnd+viaBaFXZ0OdctsDnWpRRiAI1MlUys3t3mMxF2moysLAM0WYhbCJhztWQ5OLZ4sQr2ioP
	TWBbM0ylF9r6x+02KEM80ZpLZqjqnJqi5fZVNl80CY+9BBoYf5N4v50oGZIvg9kkrWPGaXirnpx
	wDBs5v4k2Uus1LFzOin9ATcgI2k0BkuuOQabngBEwi5XwZdov+Xv1f6y00b5k4tB6FJGg1Wg38i
	B8yOF7ntlNUnccaeqTAPsQHr0tJDfntrXiyV4oO+BeCtmRA+kDRuD9+1WJdnaAYucyZl6b/jHX2
	Nwy4tEUAjFO+8RdVq1pxrWHOp7vjvNaC+NSNo92bflM25Z3EITmniTif3WdqeMrg7APR0lRQ=
X-Received: by 2002:a05:622a:e702:b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55e98fcaa3dmr45008051cf.1.1796989593667;
        Fri, 11 Dec 2026 03:46:33 -0800 (PST)
X-Received: by 2002:a05:622a:e702:b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55e98fcaa3dmr45007801cf.1.1796989593253;
        Fri, 11 Dec 2026 03:46:33 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0950064sm74412866b.27.2026.12.11.03.46.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:46:32 -0800 (PST)
Message-ID: <70b74dd7-5d12-492f-b741-007082a1e83a@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:46:31 +0100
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
Subject: Re: [PATCH] interconnect: qcom: sm8550: enable QoS configuration
To: Neil Armstrong <neil.armstrong@linaro.org>,
        Georgi Djakov <djakov@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org
References: <20261210-topic-sm8550-upstream-icc-qos-v1-1-36eb72498dc6@linaro.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-topic-sm8550-upstream-icc-qos-v1-1-36eb72498dc6@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NiBTYWx0ZWRfX01xdkoRQj0/x
 YrDEAzQBvPdBdB9OaQzi/Qc/+NqUHQHADHxOLUxwOvp50Unb2JpGXo9bjBLkM74U4+LMD7pgxjX
 a6L+oa8jt0IxtLMgJksIX4/S+/aZVlQ=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1be29a cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=KKsbK0jdUwZpUdX-QKwA:9 a=QEXdDO2ut3YA:10
 a=3Q3lADbaBCgA:10 a=uxP6HrT_eTzRwkO_Te1X:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: oo30Pps5xq8GC_uc3R2lhVqOwoh21GNB
X-Proofpoint-ORIG-GUID: oo30Pps5xq8GC_uc3R2lhVqOwoh21GNB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NiBTYWx0ZWRfX7qr+aXw1jBYT
 B1yj9AcO+OmAwyyGya2mSaDycbmWZM4WEnNb49R2junm51FEI65+Am8Ty5Vff94Pci/SZLzZ/po
 YYp7STLvSpiGdkv4hwrGC1vR2h7/8LsG8JdgLXv1OIzJFKaEPhnA1xnEcGgi/WAK5olmQqljQJO
 NZF1JYzR4Nxn/660GVOZqaQYUmVpALsHnRcJZHU2SwfaooeDkeNzApezvYT0POGLW1tmNSN86Ag
 ttlzXDvduRxfbKtC4f3X9cZuqENAdbEpk3zP3lQz9KC3ODPlLBJJXJbnFE4ks2mPiqHWUFCzO5G
 M9xEZuD41FuMZmANc9rQmnndvCXjKjE55ry0fTcCzWR7NIFBu/Q3K7eIDtdQkd1FkYttJT2F6NN
 mSSqRjGrlSbHCge44nttxc4/7YG4hO3oPYQ3TJmBVkmMiuGHLVriOo3PlB9BTzK1pRgkeC00aQv
 fxDfFsyuNv/UBUQ9ykA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110046

On 12/10/26 6:05 PM, Neil Armstrong wrote:
> Enable QoS configuration for master ports based on the
> downstream interconnect driver.
> 
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
