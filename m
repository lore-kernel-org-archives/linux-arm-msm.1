Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028245;
	b=poAkw40mCBGoio2QoLRm4of15pO+663Chsi9O+dvfl2a8GgHOsTdP4/eIcBpEgfCngLv
	 G8Ah+PB7GaVWAfiffjG6aYme6sFauC/Cg9ficMxf6ntolvWgXKzhUUwHqbCTbeXIN6bRS
	 u2pN8zo/+n4AMd0gN5V1dlFe3AOPh/KrMsC88qk3OrepO7t5ObwDkFRY9txo3pAXaQ2xe
	 R8/xzK/1B97PsqnoYJNJhYJmubpSNm0GsP+yKDgXo+qZpZ9ZVT7bNVMKQSTfz0kJd17Cl
	 K+cS2pelb/SChjAGubDnikzimpXHS5SYgbpSeIHJOBYVcht1jzs5QqALN+SdNiR1Nig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028245;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FARC3ItaaBTrFgnSgCcNdQ8d9CEDAoyI0GS3PPjbLGo=;
	b=5Ko2U/mQpKxefScY52KS5GKtS79/BflWVG+jAZKuIllGtl0wKY14yiazpBHFlDYS8EvO
	 sQvXEOmfTimAG3Ykq/YpDItto3Nind3hqj25oZRHA19PEswbRabJ8TVsk3siUMJmplK/L
	 3o6Jj/46LXgY+TFPjaFSDa/R1xRQqzpJAH/oRpJoTGrvU5YGyqdhSliP/84uIqcLOUZja
	 co6mNMWM5jIxdi3AKqTt0wOYldl9rCvBg9hss7v/qwu3SgTjjp2Mt0EN1JntaBx4pd5wQ
	 /hlInU2f5x5TX0Qg7XGlD83lBTP3hdp2wUmQl2aFQH2u1Ri/CBBnUdMSa5aE7Bvlzag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YfBN9Orp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=brrfVzUs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BAA3606A698
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:43:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BAA3606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YfBN9Orp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=brrfVzUs
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GhDR787212
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:43:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=FARC3ItaaBTrFgnSgCcNdQ8d
	9CEDAoyI0GS3PPjbLGo=; b=YfBN9OrpAGh0hglBQ8C4+xsTkYRN3sS3tQfl8+oX
	MBPi81+aBlzQfp+fAwiwVVnj2ltMf9RHwwTZxVpucHwAOQSxBH3dFW8kC/PfV6eX
	evBpQW2A/cJHSVTgopzDJk7RkVtMPxEhDgqgvvR8Ek/YsSlh7KSrK4ECZg/ws219
	M3lvRxU2LAqzIg3bYUwnMsx6m3CMOciz0+j04qEU0LyQGdnZxbw7g81jjKiN3Oyj
	BwoSDvaDCi3aD+fHUZExBCMjj62dQpBBt2VPjowMinQgmN3Gp6ajKgTufvEB8HBz
	eAgg2sav7p6SvL8CjsEu/WsjvZk4xxa1BVv7k54b3CryPg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r89da2e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:43:58 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386ad819860so3629848eec.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 00:43:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796028238; x=1796633038; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FARC3ItaaBTrFgnSgCcNdQ8d9CEDAoyI0GS3PPjbLGo=;
        b=brrfVzUstGNey4J7jQNRxx0IwR/XyurEJCloO+O/edAzotAHkGfxrKNc5WA2DGA7Sl
         5Wc9JJQ0fKSgceF46mL5vKL45NHkppp02bhIeWNrCnzFbQMZsCHedanMNDbKGfuegVst
         OdmpaMfALE5RvkB8CftR9NGyXWXx2/sDPj4ylxUiGuCtHy4ZQ+NR+KYWxFwZ2f9/viiD
         lrdCVTXSaYE5QCJrAR60rbRZ33Wsy8QzbJXITuW6s81gH5iZV2bgdJN7XpRYhRP1l2mL
         J+C6ZjAoiFUMv7z8NJGZ950LcoZRFawcIQlZ2Yv4tGZGF0ncImgVY142zJDG8pa87vHu
         P3DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028238; x=1796633038;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FARC3ItaaBTrFgnSgCcNdQ8d9CEDAoyI0GS3PPjbLGo=;
        b=x3Fd958K0fqDZi9k5CL+hbVSTJV9Pc6Uccn2sgAzyuu/JLZC1uFcQqTuQDboN9xWQZ
         Z5KPk4ImRF3/4aXdKhZtD/GtSZGVlTOhh6eAHMobAvShMWRt8poQQiNXzAnfBDdv217S
         o60IiFeFv/kKO1p5is+C09vkV/PhN72pZptR99nCAxm9YZovIBRMw5sJtlWPM0/LDUYI
         blG+uvTcemerq31/xPveKMDx58p1ofeBa+G4ZDxrQ8DjHMsStoxafoIjuXjCKubAd5EM
         2e/LsE5YycXYdKpmCE5Eg68WbIUz+f7VMu1MVGJQLjeG+5Ua5ONiGdgEJ90zBsxY5v0Q
         KtZg==
X-Forwarded-Encrypted: i=1; AL+hErHSZu5e/vmqsIGUm7XReUhF+fDo/Wkq+2Ajp+MrMtOaQ8ieSSn/ukH7WRVFj6sP3W//d7ch912S8rRRnUkM@vger.kernel.org
X-Gm-Message-State: APuU4Z9/PepwEZy427MvZnCLBK8gQNZ1cAoFRMs6a5Dxx9nZjRt84viX
	QKLvLLYTwK7AKzWsgsiNaUYuW2hHPY0jJvzva20q7t20U40cJjtAGgIq50fBmn9k/7HAYfL8+xK
	qKGv5U7pZRlXfJ02tb3uvV04n1GaXkCq2HnLnEotHO8DwArmMVo9FvXNGTKBhhasLJli4
X-Gm-Gg: AZFdTZdXGSlwNeyjWPUQGdwYg3/tvp5yHTYdNVOGwSfVHSFyZnUbzWM85WGvabEQhvp
	BTSuWEKiHZUQxLH4Z6ugdyq8pCijaQW/NSzWpsDjW5uOxmoEPfEMvV27ufSNRtH8yXUplpTs+Rz
	M1tm/jwXxNXwjNzAoEk5gP2HOvUVmhLvkVi5mKmHSPReETkvhDjElJUrl8ekWH2+hyaswq75SfI
	EXQmifTsqnx8Rcd1LwbUf76ysQDDdL2lG1nV4Q39KQJiiGkBHoEwTTW43aC+V0F3o7QeIr/fsNK
	+iu3+9G/pOO0tKPJiD57KWTxw12zdGsPeSHk/gJDgIPZ++HjONv6jFfMSD3DIRDU1JIvIn5/kt7
	GMkfVr7SRnHvAYs1WXIl7uURAZRbAicvKE4a/J1XF++5ZkTmGJZJVHgnN2g9z7KrSYzHTqb7x3b
	viU3V0P5Ztsjt0rHtC
X-Received: by 2002:a05:7300:2290:b0:379:24d9:cb98 with SMTP id 5a478bee46e88-3856925c033mr35980791eec.0.1796028237770;
        Mon, 30 Nov 2026 00:43:57 -0800 (PST)
X-Received: by 2002:a05:7300:2290:b0:379:24d9:cb98 with SMTP id 5a478bee46e88-3856925c033mr35980763eec.0.1796028237272;
        Mon, 30 Nov 2026 00:43:57 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm122322024eec.11.2026.11.30.00.43.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:43:56 -0800 (PST)
Date: Mon, 30 Nov 2026 16:43:51 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>
Cc: Mark Brown <broonie@kernel.org>, Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        mohammad.rafi.shaik@oss.qualcomm.com,
        bartosz.golaszewski@oss.qualcomm.com,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5] ASoC: qcom: audioreach: support multichannel PCM
 formats
Message-ID: <aw03Rzw8n36kNFtQ@QCOM-aGQu4IUr3Y>
References: <20261118151847.2702711-1-zhangfei.gao@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261118151847.2702711-1-zhangfei.gao@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: SN5IB237UPanLMd8KrQN1FIOhnJJEJx5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNCBTYWx0ZWRfX1qK4tW/9BscP
 ZMo79O8bynirerqJB3NvzscHYVpDBWWOF2K8Q2aVgauQf1sIHT9QelYK5EWmirEKr9NK1kOf6QR
 t31smXQh/Vv0NumvCSpF8MxRMdKIhBI=
X-Authority-Analysis: v=2.4 cv=Eedd0/mC c=1 sm=1 tr=0 ts=6b0d374e cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=Wirq7ww_2wIBFH4XvEAA:9 a=CjuIK1q_8ugA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNCBTYWx0ZWRfX4iMoviePklMl
 k89iwOqE2FjRS9QRVeDotFOND8nA6A5VWCwAnP8NBbiLlkPjq8eplU+9gT1yfDC+DXbvgvot7km
 tAouhXq5HY9ri/Y527iEgDW2oexIqbZikb2EB+jKeDTDPF1zSa6hx1vbwnY5EaXOR8mf6BBvbSg
 jDsL2sKWIGPsD2UhoQMB5RTOBJwulBqtPlHhp1FkuZ+02sFYxG6mOgIq11me6Y8sN/xZQFmccDA
 0nna2oHYR6+4dw71NjHfudchf4VgXj+LtPj6sT1Wg1L6YvV/lAt9rUtQj0bcdZgjggIBLu3JswT
 LVM0GQ/Elb2Vkp9r+4JlcEynWAtlYDR2LwFM0bNcxOemwR3NMDc/hDa2wu2M5ZCECLl59ewpGJu
 dEJFNgbQVnILqHotuiO3AlFvheL4W7erdpi5TVtRX/Ov7Bfr7N683Au/RJ0x7berpo4t2XUfP7R
 9iV5Gp4ENflw3xjBeFQ==
X-Proofpoint-GUID: SN5IB237UPanLMd8KrQN1FIOhnJJEJx5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 spamscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300034

On Wed, Nov 18, 2026 at 11:18:47PM +0800, Zhangfei Gao wrote:
> AudioReach currently rejects PCM streams with more than four channels in
> the PCM and shared-memory media format paths.
> 
> This prevents TDM links that expose more channels, such as the 6-channel
> playback path used on SA8797P Ride, from being configured.
> 
> Reuse q6dsp_map_channels() to support multichannel PCM formats and use
> the common PCM channel limit definition.
> 
> Reviewed-by: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
> Reviewed-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> Tested-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> Signed-off-by: Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>
> ---
> 
> v5: Rebased onto sound.git/for-next at fcfcd6db32adbd and resolved the
>     conflict with commit 347e02073b08 ("ASoC: qcom: q6apm-lpass-dais:
>     Reset the codec DMA channel map in hw_params").

It doesn't apply to next-20261127. You might need another rebasing.

Shawn
