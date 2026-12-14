Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261419;
	b=TM+r9UJU6CKb9zozb3HajJMBo07pjhoLpY1TfOMUWJoVtMjtGcIvW+8Poj5axRk8magY
	 qvtVYulsxGfeZMlqHsMcRNiv21VR7e3OR1nDqioe3ZUUXBRZc4SRSxnygDTd1/t6DD4He
	 pSm9Wemc+mIovMJZlxyCmZ9xQqLEEiBBE7KSkyqUuShWel7/uHlvzN8oM+bkgHA9pI85Q
	 oBbuPFpasnRSBVzlrJJZjqhaUD5je5p1QxpeIHw7tTtw1osoy5tWYUuFBRT5/2P6IKMpK
	 ACDjkHd6VIeSzb3qcEq7wVmFDqKkAYzQd7B2qfcgYeo0t5Z01bK+03Nl3Xh0rPYXDtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261419;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=uIsw/Pr/NsvIhQ2/ZQO3VYDShx67ElPS95oOjISi1Kc=;
	b=j6arYFN2u8MRwDaZACbeBAqwT88lvBK0rQIbZQcrQf45/Mo12AuMrJDAuc+pe/dGiHp3
	 UNn5HBlWPU8lHuK4xUArAKkg+djbWqRELMCIc30CWaazAhGTpJmLWMEYzMFMu8PrnuCcc
	 3Z0vbH6wHnYj2Lg0iH7d/XDjTWDhn2llplYewiTZwmW54Sb1d62ci5H7X27tl2gxwlKtz
	 o4HDIDZPKM3yMkKrqKNpLJ4Xh/Zk/wQPZVzH3rVBb9bDUbujRcekz1FwZcmBKbTyT7OGa
	 gP9lk/nqJog6AoL51ZHQRId3SgEWqoLm4JOMw2oxrSRZ6jnwpQ93D5RAdZf1Xi/6jeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AQCGUKIV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jRkk3d7O;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29FBE606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:16:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29FBE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AQCGUKIV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jRkk3d7O
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDkmEG064592
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:16:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uIsw/Pr/NsvIhQ2/ZQO3VYDShx67ElPS95oOjISi1Kc=; b=AQCGUKIVDV7ab8ON
	ZA47O3Y3ejaAT4zv810IR1uEaZHpy9ZcK9kSLhBgqZtxulXM9rk4H4eAm7M6ND2o
	MlEaz6nyKVR3muafEuLPt2E9vp2aaMLrL3xi8LF+RP4vkNeX+QIeJshHLykG7moQ
	gwNW5xTPTF/cz1oe3TpZvDY5f++UYAQh1YFh2v6B86QifzzWlFkGGyN3v+EqDK1z
	d/XjWq6YgAsw/RsTRas1g9kuxnNo562kLRSk5+Y3J+p/6cmXNqTQaoLL6BXMDdIe
	9frMHtpxFpjA38h700iIbK+1D2YvD1sDw2sQ2HxY0p3HkhVeOaWIMnfVYRzgI42O
	piCFAA==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegch333-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:16:58 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-77f133855b9so131539137.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 07:16:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797261417; x=1797866217; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uIsw/Pr/NsvIhQ2/ZQO3VYDShx67ElPS95oOjISi1Kc=;
        b=jRkk3d7OQjGpEsf+1Pvkbk3dJIFtkPVk0EZBTgvY6C3+oFWoC7bv8ZnuYBOaxpLr2u
         0PjGc0GoMNV3iIqCeqw//GCqqEHTwEgpq7TgnpL2gAOMpMWqU1QMImKuH8IVT5BUCalN
         /5b5Bm44KtLdjlj3uzwoOwfjofv5czdgBUivf6oIk7K6KpLpTJ+xbu+Q1IBI3F8b/X2G
         tagOuWvoJLoYVejY9jJ+cK9U4IGJgxN6nWjV68xJpAvP2suVuSpDMnU3MwiOiqlh66eg
         4A0TdzmMWDTyrLVj+PfsdFHcVriMdBvcPY0Yk+tHhpcH60YIoghz/xRRM3fEEKPJYKZr
         MS7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261417; x=1797866217;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uIsw/Pr/NsvIhQ2/ZQO3VYDShx67ElPS95oOjISi1Kc=;
        b=t+Nt5UWbeOG13hDauUF+++1mB5Mvzx0hxPyGBaGc0aUlt13mAMo7xhCZ3lnGI/go7T
         Y60gaoRQTwmwmrkhMkHe9RrAosUZNLyp+53ku+UrmGGTJItYNpnMuOKgRKpJmehZGbXQ
         U7O4oIKeSvoh2qkKK01YypXumWHfyo0CFRddN0Iis6VVnDYalTn2jwFTK4aIstcrlVDk
         epsQWf+V1y998JWHNmcJGVP0OqXlznmDCLHpkjJ183JnJ+/hpJjpr7xGipcy+Fg05Yx5
         obUn4tGGBsOz1Xdsh/QPmfEd53MD3kUfriD/IjXExSkMHs4mSaYKXupfdYQ3JKI9KxXb
         OG4g==
X-Gm-Message-State: AB4q+uFdPlrNHQRSrqy2a4C2nwZkQ8cyYOwRow62BUX+4waTnjIZgb3U
	si3lLvXcnMAK6k2CB7N5wn/m4zRPk9glTFgGIxYy7JiC1XC1UDGelUyBYW0v0uMP4M+8ndEc6t4
	wmWhLh702SSvydKoOSLblQdi7JLA672umNUOu/4AXrlk6k8zNAdDGxoek+/babKBRvix8
X-Gm-Gg: AZFdTZe+36vjSzFjUw61gYZXrzE5nGcDeQwAC/9Zn2pp3u7GUCiH4I0eqfTQI1pqt7S
	zbhejTzb57ZMXY1rnBW+lsxa+drxMnraqPTJJVMTsvZ9FUNoW9OSEiQrvLtQgDMdIb9AkbhvHAD
	lAMmDCTO/g0gF6wA/6mHfQlvA0DAFAlFlk3HcjBLKlHYB33mhyilSuQ0uKsfjPnO6fs9W4Wy3pC
	OsJ6NQMKYczdEfxTxRHrzUPGp9S/CrUTCAz9x0dBm99adaDza5tbiQ+KZUAcWwAkw9xdUSsuXvJ
	rShlJQqQ6I4rpnWJIY7XlP9zYfoyRmvqKg9jyNLDXCqEbp78u0N8CvabyAd+wV1hhbjiXudblpy
	qi27SvnzbU5BQ55dKF7IMIEZCwUNOJxiu+vLdElFlOgPcmPHHMVofTGR1bKVUw9nh4cdPv+w=
X-Received: by 2002:a05:6102:8659:10b0:7db:3a85:7ce0 with SMTP id ada2fe7eead31-7db8728481dmr2932593137.3.1797261417107;
        Mon, 14 Dec 2026 07:16:57 -0800 (PST)
X-Received: by 2002:a05:6102:8659:10b0:7db:3a85:7ce0 with SMTP id ada2fe7eead31-7db8728481dmr2932535137.3.1797261416535;
        Mon, 14 Dec 2026 07:16:56 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40e0fa309sm2308782a12.31.2026.12.14.07.16.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:16:55 -0800 (PST)
Message-ID: <9db844fe-d5e5-4536-8414-2a3026008a8c@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:16:51 +0100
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
Subject: Re: [PATCH 3/3] arm64: dts: qcom: mahua: Extend GPU SKUs
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jie Zhang <jie.zhang@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
References: <20261214-kalambo-gpu-v1-0-9a526e4d34fc@oss.qualcomm.com>
 <20261214-kalambo-gpu-v1-3-9a526e4d34fc@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-kalambo-gpu-v1-3-9a526e4d34fc@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 24gybmv_SRW_N9GXk45PU3XBSEn5uZl2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX5e4gpv1fIjUa
 DmBjDinjgdsQuhfGJdnpCjDGxHH+pYlzXUKs8LIyaCq3FaZwRlwZj8Or7CwNRIP5vd6O1hIFdfp
 TKrGKf2V6UIC1DgZ5TtlF8m9/gLjqFMoaNFLKZWvZkhYxP/PneG4nDuwxBZ3FtanEPPRV6IngpS
 XzQbC6OIDQvB08UE90du6H6JnY2nnyjB6J67tzKap3YOaNuQR6Rcg4ZaMRamGGwJkCWNb1ZzX8E
 8C2S/0jetFGKYrFTXXDO2NSzQO5PyZ1U0goebwppJn39n3ZiWhycLFixruUnxTy40tSo1iop8z6
 Hcz/8WBHJUUBa2j62tEXcH1LIUc3mKvve0bX/3nFifOZHsOI/mcUXE9aWVPjRVdxiul5A3zNC47
 OMFyMOVklBeO5KCLMHSs4gUYjRimkYwdPP3hN+DEaR9YGF1JV0/+sitDk+3YUpKUamEtX7PQHgk
 oABxmXWJq5zXfVAnKPg==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b20086a cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=urIq071cp555GTyFKW0A:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-ORIG-GUID: 24gybmv_SRW_N9GXk45PU3XBSEn5uZl2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX7ewFwBoYQkXW
 RSc3bZVLP58nKaCf04vzdwFv362FUm4e72ALlnL0pqSSD8/DR5t4H4WjuLFDTvZMKSNjI+RXteh
 AqhhmC6kl4B4Wk6yzk6JgPsRTft27gs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140060

On 12/14/26 3:37 PM, Akhil P Oommen wrote:
> From: Jie Zhang <jie.zhang@oss.qualcomm.com>
> 
> Extend GPU OPP table of Mahua with additional SKUs to support Kalambo
> variants.
> 
> Signed-off-by: Jie Zhang <jie.zhang@oss.qualcomm.com>
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
