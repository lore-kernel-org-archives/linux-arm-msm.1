Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027602;
	b=1EbU9WrMpM+wWfANZ8Y32Bmt8Jww91u64Ivek6iDXODxrZalUILmP74qy1yRm/lMfyPo
	 3w/sRiFtLqstgabjldxCJEffmKixHYUV75WUzFwKOtnFUnZuCNQ6WRPoOB6JyKCxhIE8l
	 aHFqlmlOQFf54CwX2dD5PBeSE8Qre63/GNTz7hqb4AkAtw1tNFJGf2Hs+9JBWwQAvh6pz
	 EltkCOA2wAEdkdmSivCX/kGlErFNSp5VX6BhhuQNw1C257kmJ4AxIgIHa3UVpY9BMI6KF
	 1w5zJmIx8xn87ChseyxwZCikVdcpBc89AIUD+7lXHFqi6WzMN7YRTbWPMUtF+lgZgrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027602;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UQRmY+bqHYx5k8wj/XJgE6PbRRor6UQT8vTzHmPNNTY=;
	b=5UsHHpMl7+cCcpiDAoo7Ktik9fxVxC/8BbvRGTaqi3GSwpWLvEDYJwTZaYnzC/XLUKLz
	 JKiKyikHZEeOqdwFvd8cq4123S4Wi4XMz2DO9p2r6Vt/d3AJ1l7x46j/ZCT6U+biLMGqU
	 JDgpcnvVR43e4eFR7eMjh4DUCDvbcfN60svXvnObDgvDRHdzA4U2yMP4Sb5Lj2PujLkpN
	 rqyO/e1QgRmfqTvmp5JPVzMQ5JWqZubG8wyeCZ4JiRTGQxVPKW4JRxB69wu2IiKFFF5xc
	 qgWF5Z9Gump0SOkBy1j/1V1vEmc9zq8ybQ6Ho8ZcwBXVct3nHABTySiMssdQPsqzWdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FqLAgdbn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="X/CNnpEg";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73759606A69F
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73759606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FqLAgdbn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X/CNnpEg
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU7Dnul265354
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:33:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UQRmY+bqHYx5k8wj/XJgE6PbRRor6UQT8vTzHmPNNTY=; b=FqLAgdbna0QOnsbk
	ZJpw2L3K53AsMQCH9OttZvTF4kKL2fG+vKRQf6txqWbmfzdTnYaWlQYnpocdHj9L
	/b1TQAujwQcEkysBm8TrkMeBEz1/cKXDDKJJvlP6GfgnfpgtNrvMhrvjPfU6NCxt
	gDc9vwTKd5RArtM2RjsPHatfdmidMELVQ3gdC13A6I2HBTkok75obpNU5mxNkyzp
	bHJKVi1q/PGKiaVWzHO7SAw3G93NwGUv+C47CMAiKd6MttJEX4+xKrMPUYiY928t
	fQ29zzX78vR08zDpVia+KHo9tcUpo98IEpWHEIwEgC26od6RVaGpAySU3Uy0bNIM
	sZqvoQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrg975-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:33:15 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-91f2e2c3482so10965906d6.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 00:33:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796027595; x=1796632395; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UQRmY+bqHYx5k8wj/XJgE6PbRRor6UQT8vTzHmPNNTY=;
        b=X/CNnpEghhbEOziBRebSTnuzI70YBz1Pp2t8bVhvQdtyKs1SHOFL47MTaqLrXzyTeO
         Hkh1ogfeUiPI2JBKTrPLMW6TwLMeJk295n4BKekCqEaqrLckjMY1cSjeoAb0zxV4pylh
         HnZ4W0kzzKENG8E7bQ/uvnpG8sqXn+qUo1v5YL4vU9r4vzm2fSD0yf6dH61m95H5voil
         xmhoZQLuEfEAvxGr0Rah7EgBdwI5pGBfFqaGeh9FXWr3m+JG9ZLytIZS5zDotvP0qNZ4
         2YOTyVDSuL/IYEHVZi6LOAD3k40C/GpsB1xILe/uaidyzWfPh+WpKTTPZV6nW2/4orUT
         xOdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027595; x=1796632395;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UQRmY+bqHYx5k8wj/XJgE6PbRRor6UQT8vTzHmPNNTY=;
        b=EhHINHtYSMXzuTu3W+efdFyCj2nulowzRE9OKHgo/QXByAizbug3rX113X1099O6qr
         BZIBxgnCCJ4c3IEjGexDOHPVCMOTQdIvZmSvsvGyg9Ie8u1uJCJvGKNQFCjQKLHLQLS5
         XhqvyIYIaL2LYPHTl6SNBudRMt189QjrpITcKi7Mh1TDrsjn57zWx5DvFTCgIGOYV7ic
         InEv8TSR+MuBLTuveA9z7GZvIp3IYdrcMzwQG5qGs48tbLGcgmCZunmd9A5TyKdW/FWM
         NuL7xTNXmcqrlKVMCZfJ+xsTsHsgELPpFmmYQ5MvHwBtkE+WgCWw2MczMO2jO9cYzWV2
         QVdQ==
X-Forwarded-Encrypted: i=1; AL+hErGyAUT9TqTt7OnU/ibhV9/zai0+Pr5gqDj9D1YTjNrhZTNtUKk9JFzrrxWkefdjHHgxGtJd+CBtkLcL5+7Y@vger.kernel.org
X-Gm-Message-State: APuU4Z9Xu/ygbjtuEFfMcRAIdnMKxHqgGZhLcK+B4szJ/L3pigE+6Dvr
	aYhNSb89tCr973lgSnxgmsurwmDKtoqHNtW0Uadjhwekcpv3auFegcnhQWSvtr02EsL0edPt1jc
	fHpEADE7xzdb6CYmgto9x+ctW7SCUnVE+cfUOIXeBNuA5TtBlYQ33O7lUfotPxmxYYYKwBVbzed
	4b
X-Gm-Gg: AZFdTZdGdci77b7+la9iW4hJWg5nKRCnjXxzhp/SXwX9qhQg+LfnMGWKoHTYOAP6znU
	3/lYAh0oAoG7CAmj+RpjFVVDjv+lKrl3m/PTRYzXpaWlG8Ve3nYYROB3ySuNfGL5DoBOsuiKjmZ
	VHfSS7gC7m+tRBtnJQBk+4jb2+9SIGtZL92P549lGtQM1vFhf1ONk97tgzqlHwI1xceSc3hFXGd
	WmGLRDeN0TUHk9DeOWks1pOBKXVo8yjdjmmsWvPuCNnPBHtMwsVUuHllkmO13nwDStnGGW1rDhx
	WQ+i2om6n2Vsa4gjhLhW3m+rhy2oUwAzFUSCekKlj4fAsncDFbSSycMY39IJLSRmb+WAQYPmd02
	NlluH81zQLOBI5ypgXTbvXcnkSVogqohoC22G+Dd0uePj1AhMFjLwQWm9XMkPF1iVKwaAWOQ=
X-Received: by 2002:a05:6214:459d:b0:921:342f:a951 with SMTP id 6a1803df08f44-921347740d7mr716116236d6.0.1796027594778;
        Mon, 30 Nov 2026 00:33:14 -0800 (PST)
X-Received: by 2002:a05:6214:459d:b0:921:342f:a951 with SMTP id 6a1803df08f44-921347740d7mr716115596d6.0.1796027594258;
        Mon, 30 Nov 2026 00:33:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba854bed08sm12120015a12.30.2026.11.30.00.33.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:33:12 -0800 (PST)
Message-ID: <d9f1e9e5-b486-4649-95ac-0da198668690@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:33:10 +0100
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
Subject: Re: [PATCH v2 1/2] soundwire: qcom: use the current PM macros
To: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261130-qcom-swr-system-sleep-v2-0-4f65a868813d@oss.qualcomm.com>
 <20261130-qcom-swr-system-sleep-v2-1-4f65a868813d@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-qcom-swr-system-sleep-v2-1-4f65a868813d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMyBTYWx0ZWRfX5T5G+Y/LTbTY
 BqKpS16jRUX9uok0D+hue05EpP2in4EvSOKtJ2yJReSQran9a/1WFgvi8ihpKkcqLUyFSGShNIT
 hmEUpyyk3WE2/XXUenskqyAN7xSiw+YO066jxcEi6vVd77gqDV78VUnWnasbMErSJKE99VQZk2L
 rv6Ic204iuxBJwo3Q41lEdlmivyoLFGt/QpsKTtPWiYe4ux6llMvmNpZe61MbESZ80KZRTbJq31
 nQw6TaLp+mRgp1LnaZDHtKSCrKR1PGs6udU9PZjhSz6Rvc4Z+OQAeXFI/59DzRbUAZrD6k4hFtV
 2iHMHhEVTRF9Ef+27dzbo6Gz/BArE6IsOqio/XhO+s2BUd5KL/HtfDveLmno8/W2w/p5INcfsAi
 yujyHrKxddugG9sv18nbL2LpSgMvbCJ7o7Tf0oTi03IVWm/LpCeGRABtu+Mz3cEFm7YKSOBj8iT
 TaCLWt94/8F7qU8qUbw==
X-Proofpoint-ORIG-GUID: 51jUmjkA7jv_xJXAEWs5UGt5n5iexD2x
X-Proofpoint-GUID: 51jUmjkA7jv_xJXAEWs5UGt5n5iexD2x
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d34cb cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=FggZkaV7ZeVa9cP3ey0A:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMyBTYWx0ZWRfX0Qul8p0VbIi3
 VFY4YA7b0U/5sV09ypZHtianTzxXG+v1+cgf+o6QSrovd6rnxSj+gwr3ILh2oWdzAY3gJn5A+5j
 t4SUtIVecXIvoSKwjGoYLKxxpIVANNI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300033

On 11/30/26 8:10 AM, Gopi Chandra Sekhar Reddy Kanala wrote:
> Switch from SET_RUNTIME_PM_OPS() to RUNTIME_PM_OPS() and pm_ptr(). The
> runtime PM callbacks are then always referenced, so they no longer need
> __maybe_unused, and the compiler still drops them when CONFIG_PM is
> disabled.
> 
> No functional change.
> 
> Signed-off-by: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
