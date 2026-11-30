Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045532;
	b=2ci0GGSMyCterAuQGWMCuXHVsNDEWi+0qNKoI84mTCPbAoTdG8GaoVFZHu3fuUv4q0mH
	 RCTV0YC0Vg+94yvyRQ8yhxBYSDUIK1wz5TGDPz7Ce6TCu5ngM09+rNj7YMwRCar5uBlxV
	 XOSsUP8OHc8BPT+MqA7cz/3UAU44lWTTfgyrhQKKjxU6koD2CjCcX818/8kfQFTAu7nYf
	 kD2IUBOBZwY+w2ykpbeaTg0XxKpleZ76lzOmGbPlUyMPZjbKO61AC7xWpsJ9KlgXs5KQY
	 iu6+kgvdWxuFgm4fU484usyLDwiM2rbKWmROBHueHP9lAAG/PvriH9HbHlymQ6qz/eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045532;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FJYlyfuuhxPWF1mH1t5mKMF43zeCv9J0uqAr2jPX0Bw=;
	b=xv9x1hclbH3CHU6D9Mpj/PFmbDEq+Gu5gHBDdb2bu/9hDE2v/prVrsZpqNUfmGSAiaS8
	 LRA/VW00egCd6IvYU55fi2uAef6NIa/M04OBcnXZY13gqC1tcnzUiZrSBcxLkDJcdnvRi
	 0tLeejyHMiaJRYLU04CJGxEn5cHObyWkW6GdBIuWEB/3AufpcTUF00h8XRCFWhToLA3eH
	 ttjsi2ZvLsvPy0GwH1T5PdJYwvcdEdhjIxTrd2uSrdMrmh+hxMWnnDHf4D+ng1q19xXi8
	 Tx/MKr8v3LnrfBQQLmim7228obZLOyT7epr1Pu6n6zw8qNqBxJkZZTlSB7s4PLi7DRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="KrE2OdG/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=enNOvrbE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 401D5606A327
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:32:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 401D5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KrE2OdG/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=enNOvrbE
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD89hq3097362
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:31:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FJYlyfuuhxPWF1mH1t5mKMF43zeCv9J0uqAr2jPX0Bw=; b=KrE2OdG/A2uEFSTT
	4UX8yFzvJXDL+nlPG8NUEUc+/A6m86NoSz+vRmnzFnrfF7Bh9XviIVxfTwe72FYA
	TuuVSmRvYf53hi57iIhOB/IX912Gjclzmr279N3P4ySlDFzBMR0I951C4xJ6PYK3
	q1MZuR2cUZxvOtVastRn6e5kO33KNDSooUpFAapKJ+tmdza1I3SMLlAacUZBfX43
	/R6OFow3HKRJEYIM9Z6O3JzWKvCeUbjGl/dYUJoLLpY515X2+Dp2RGY9jvx4BCeT
	lKcSgnLIXid0fQmIs+1dKPhg1nk28WEVRlExlg5YESVKo0STMvapho3dfh51a/D1
	Pcafpw==
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j98ud8a80-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:31:52 +0000 (GMT)
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71acb14d90aso278028eaf.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 05:31:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796045512; x=1796650312; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FJYlyfuuhxPWF1mH1t5mKMF43zeCv9J0uqAr2jPX0Bw=;
        b=enNOvrbESYoN1kaP/DE9pUreWEMMwbb3AyAYHtldPbvK99E4NfInG7q6foJTipvp/x
         IHWS1CSy9vKBVfrs2jg2xCR6a7Qu4SjtWgHGPXOe9YQARxFYG4DFDr/iCZwmbobzw3kP
         pzrSA5VTSqjPjJnnRrFJsKbtI9vC+qf47JbotUHWKAnama8JSAD0zP9tJsP/oi7ZV/9/
         zY+q7ckQTuzxA2QNP8DgJaqBKHdBvfDtGYvOoqYq1KblST41KV/9WSa2eyFQ6AIqbRjl
         pPgGQurs2JVx9R3UsavCAvaOZ86IGr3l7LromVSmy3yNhc+Au+sUMCTST/XbPjRthZcE
         qxQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045512; x=1796650312;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FJYlyfuuhxPWF1mH1t5mKMF43zeCv9J0uqAr2jPX0Bw=;
        b=o/LS4F/HblWAusLxjW2dB7+Z9Bapoyk3wiO7e2Mbhnlx2VGSmAANFVZoZ1zD/v4qd+
         mTLFQAWAuOHKhPshy+rQ5lHzQe5AakespozLBCYGOJuumlLxmNK0hEG/kD4HEmazIh8t
         cnlKL1HsLYYGpOS1hSXj4G81tzLceip6OlHi3Zu1BlAUHglv7FIZQFLqQWJXhc3DJQeg
         nVW1OdLzpfzjhi2a7yCfINsf4+6qlZaTTyQKKNNWEkcQ/I7KP9tR6ioblb67iCpuMxTG
         z7nwp2K9Akj56s6eq/LXn1P9bYJJH4xgtwy6cRwEzTen3iQgr/bt7wajR6pVaISHPkxa
         g0gA==
X-Forwarded-Encrypted: i=1; AL+hErH1/3ukfHm/vsFkhlhB7cc8PQKj2AsxqotHtq2DQ1mT4c0cZrepiAZ2rNwQ+Z9wHVfxOYCPi5+9s2GPhy/p@vger.kernel.org
X-Gm-Message-State: APuU4Z9jTjKtQsf5PbFne7ErgfO7cu8PgAi4nschpbSOuj14rCJFj+mh
	GjNaUET8gRD/a2OIXJrW0mM/t66jV9QTABIjWaJDL1+/s88G6YIk5+SWQQY3eXtSjiqAiuvU7Ze
	QrRUrYN06+NsnmaLugSfMMGH6/UggW+jAYApGao0pwQYLYWLWOaT95WiyVfdj7uLQQ6MU
X-Gm-Gg: AZFdTZdaODoch99GULYaXoo1jwP7IWGxj3V3Ph8eNTugNloTyMtZGUf9zgpsweoHvKg
	9jf5HBDYoLqOeZmpJ5JiWlDPtpVMCNVrP0oXNsm4im9EctWbajalDNBF3KWnxnI/N9u4W52SlKC
	8GdTz4BjGIGcT2+2IkCGWhmmnpjX8Hpkj39dfyZogitu9erp7yMTl116E4CbfeACeLrkdR++VWG
	R5UKYnSjMVgbUCY3eDyBgbqQHpoPfP9uKazm2SVy2toD/LO7rAN1H/prUn/klj2UNefvAbWiXxi
	ztsD+Q8VzV8aRa8sPwzq16bz5JYbB/Gh0qUI4iOxGpG5nd2N0o/UHu/bhnFTM35/F7sg5VkB/Iy
	VIjVMtEPh5mioq4oTUPsN+iJx+s6t7FGYkq73EovQfSdO3nBykosiiRVOS04nK21fvM3G/Ug=
X-Received: by 2002:a05:6830:60dc:10b0:862:b556:3713 with SMTP id 46e09a7af769-863152dbf82mr36242854a34.1.1796045511817;
        Mon, 30 Nov 2026 05:31:51 -0800 (PST)
X-Received: by 2002:a05:6830:60dc:10b0:862:b556:3713 with SMTP id 46e09a7af769-863152dbf82mr36242813a34.1.1796045511343;
        Mon, 30 Nov 2026 05:31:51 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370fc020sm14039488a12.25.2026.11.30.05.31.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 05:31:50 -0800 (PST)
Message-ID: <a7b465e7-33a2-4fa2-9c0a-7d1449730136@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:31:48 +0100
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
Subject: Re: [PATCH] mailbox: qcom-apcs-ipc: select REGMAP_MMIO
To: Pengpeng Hou <hppiscas@163.com>, jassisinghbrar@gmail.com
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261130131510.81257-1-hppiscas@163.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130131510.81257-1-hppiscas@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX4cAIpbU/tme6
 BTvvSrOArnrPpS9vOmgHa52u6bkkgAG9sWh9QMfnPPW+bevdt6W9F0dfs+PX1ajYbK4jbKbgv6f
 dy913lSRTPtQ7ujCGKztwNHfIjSM8xs=
X-Authority-Analysis: v=2.4 cv=edqo7LEH c=1 sm=1 tr=0 ts=6b0d7ac8 cx=c_pps
 a=lkkFf9KBb43tY3aOjL++dA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=Byx-y9mGAAAA:8 a=EUspDBNiAAAA:8 a=Yhi1oHZ5zbdxLsb3pL0A:9 a=QEXdDO2ut3YA:10
 a=k4UEASGLJojhI9HsvVT1:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfXwNUCqV5+iucQ
 tidByKYZncMlLFJMkhO0vNsilmaAx7o5M22QyyQWMCg/CssNGDXgG96Jc0JoFTiO/Ay0mpX4A+b
 uNCllUMrEqeg+jYApNSycVYrmoL9108Pce7KIH0PRrR9blv1IN+Lthu66h2ecVl+ItRQ2G+f9mc
 +yYhgI+oCliYhYV+iNZgDcqqI+GURsoaFLghOO10yfUIBmS7kC3qTbrfxRf9n+hukXoz2P70Qoe
 Yv0I28j2b8FieJfHtq9Q3d/3Sw0AOO16NlA+JXXC/KyTIUqTo1A7llJHqx8BzR5RXRdUEHI8Syi
 oWNcu2RFhytVa+oh4iqHYKkjoyI7LGgUveCN/SS2/lYfaRuPBXt5YrEKEBotE3+CJhsy9XyvN3x
 aB71u+v1Lemyd6LdLDqsqY4im+kNtQ0bO9KEyqAQMlQE/WEZvye6SgNZb5c3t5OUiRzQ/iU3BL6
 s9bYrx2qCY7FcMWL5iA==
X-Proofpoint-GUID: bqaBPL9lGIW3xyZQievb19U6c1a7ZcQC
X-Proofpoint-ORIG-GUID: bqaBPL9lGIW3xyZQievb19U6c1a7ZcQC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 phishscore=0 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300053

On 11/30/26 2:15 PM, Pengpeng Hou wrote:
> qcom-apcs-ipc-mailbox.c initializes an MMIO regmap using
> devm_regmap_init_mmio(), but QCOM_APCS_IPC does not select
> REGMAP_MMIO. The driver can therefore be enabled without the
> required register-transport implementation and fail to build.
> 
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: c6a8b171ca8e ("mailbox: qcom: Convert APCS IPC driver to use regmap")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
