Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915490;
	b=lfcp4DiOvPgTKd2ZFgpLzpTjpbQGH3+WbRn1Ovtd7Wj+PvpPcQisd1Q6Lz3LaXVPBbJp
	 9G2g/0LuGolNsYdBMriYDGZ3b5++FyaxXWpNBfoj6rbzyGbgeVm18samVIVGO76r3Seuk
	 FDkKRBZwm7m7HfRB4qVeawHKGV1aUE/fonUGdZXTMh2XHkkXydJzJb2kkLBz+2pxpT/EL
	 ibImrtbXywpg4uc6OiOpqc2NFmQ1j/i21jifntN9gYhkHf1SwHtxmiIsTrppgEGdvQ6i4
	 mGMpgIFCQDFnU1qxf00YBnhLBbk0Z5DYn7itUduH5C6QmIoLHwkfMSBAgswmlIamZpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915490;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XYCjjpnzWjUBcr07DqqhqHsYMkH4xdj0Gt5yu14l9ac=;
	b=aGwv0jQp5RyI5iP57Xx1W354l4k5EYxnQKHE8oPodlGvvStKEKFCFwAgTCTN5+PJx01S
	 knSviY08EI+EEAS6xK3HGTLVUGXqNFhEz+8jYYzlFh2VDTgXcFn+agdsnGDsVcjMmAWht
	 CdLNB2NA6tXDivif0+h7eP1KDJhp+FcNyIv5g7AAb34eaa2hCTfwEIAO8+vNsNVla1xnP
	 TNdOjK6AUKLrqoSKsA6toNbXscybhfYWHAqPFejkt+uDDd/tb9apzZiuBgcpIz/XfWAux
	 xQSVZf0r3uwh1AJS50T1AGgTJW4DCVCvdEgvfHm5aD9L2/3rlmpSYAZr+MrV2hH2oIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=chiN1i46;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xzgoy2dx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DB4B606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:11:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DB4B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=chiN1i46;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xzgoy2dx
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BACagrl097756
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:11:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XYCjjpnzWjUBcr07DqqhqHsYMkH4xdj0Gt5yu14l9ac=; b=chiN1i46ppdQmjDB
	JGEuA6JGMHbAb+nunbFmu0XO/m2FbWNvis6txwbRvh4Aqe0/qWijEIniK6aOJPr/
	ATfFCpxJWi2xnQ+w8SPKsW38OnjSilXAu+yQNO1EGLJ4TaAa1bO7nR6oveUnE3fb
	PGci2NWFPdhSJ+fc3zc62hV9tWo1zI6nrgnhNUQe72H70/8pvvaEK1qVM07Rl2IC
	Xq7cJH/bHJHq6gMCe5UKbGKcUv4VJssXmmqWyAWbV2Jm5Kjfb+zyaZzSa40vUE2f
	k8iBK51QCzK9FCAmKeLx0rSwuhxT8+3bdct04b1r1ndN+KOivM+sc9cSDb1hnNcR
	KwBjQw==
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnght82-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:11:28 +0000 (GMT)
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-483ee5899ffso61841fac.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 07:11:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796915488; x=1797520288; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XYCjjpnzWjUBcr07DqqhqHsYMkH4xdj0Gt5yu14l9ac=;
        b=Xzgoy2dxRgNQuAdpL6p7dwKJj210TxSof5c4ZJPM5Q9cUDXHvckvFdOLIcQO/Zlx3+
         aBPqfuFd8NZnSa6SvTZGnpDpNWYheJLqUt6B0vj78iItaeibMQfhScpR/tQziFU0Ykrb
         mUm0XV2gBAh6nNvYrLNKqIVwn12LZ0JmamNRTqJuyYSIhDG8nHdvuLaY6Ubz5pUbhZPm
         u+PV4pU+QCS4c1No3vQRtEU4K3h5Ni+8zYmPn7vl8e3+WIatoPn5G8PHbCKg8wDMY6Lz
         NrO45zwgjRGYvXcaIoAno1MJLhPeA25WcEqs3GVXNMONtS8Oxyd9bmPO8r6WmhW4rjXv
         CvWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796915488; x=1797520288;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XYCjjpnzWjUBcr07DqqhqHsYMkH4xdj0Gt5yu14l9ac=;
        b=VffH87eL9RzGEvXPAXPh91EBtGdd6TcFlpEn9VgnwRhKiyS61xUeLhVErvgYca3chN
         DzY+cTlUF4N+FFPohq1+GMMpJosNDWU0FS/e1CQ0Fp+ARzBr72SYeEl+yQhAPaG5d3Sl
         fX//naqfWtwTqXuah0v1gfRQSsr0jkHqAd3xE/6r+ZVcncuSeg5a3Q7fqPKs0A8q2e5w
         NTZ80HboR4LFKHk+smrzf+UCHWp9rOrwYu9DlOp1HH8ISbDX1X2ZvHvJu/ViMHDuyDEN
         S6oCyo0uUDi6fU0OcWK9QtVz3/0v/9Imdsaxz4/xcKCuhjBbg8ZrDbI9JfQTRN3j2w4F
         Nb9w==
X-Gm-Message-State: APuU4Z8+0oFuP9sXk3nEaTYGCftcD9KIdke55wlLrSc0ZsKqTSWOLIaT
	53Au0dy57MLd9zkWhoFpLOoz1M78xwUpWeq7IMNKcG8NlEBDUUuzJfTxvsN5bYMqYXMe92fOpsD
	PHZOeV1Ft3f0upSFNDBqHLcvwzu+nhpUyJ0GhZAqgCpuaiwPLXz8Ty8z8pcmAIOqdfwav
X-Gm-Gg: AZFdTZe8wpe09Xd9rUmag2YAAHH90vjYbGZ5HsHNFQjpcBK7WF42OUOFypySLoFb14u
	iZMCs8s8YclkdIjGiQwbtry3N7ILWKvDG1lF4W3PMA9t8z87M9v5Uyr0uRGVdGi9s7p+MVxGw0e
	oSmfs6HSkNBHyZL5ZTH0MU0kjCgFYEJ1xu9pM3s5hQpq4uvjhhscthhdcRZPsHceXqblHJm6czQ
	1S6P3GE3iGEHmrDZGd7C8sNHDaZ7o5mjrIM9pAzVxOxBwG53ujM9VwRCTrluSfkBU0ZxA9+Rp3N
	Ku5xEIx6KpJCfJosomwSyDUUOA1Ya9rCAnVg0a/y+W2/xnZ5bXdIE1tvHcUwpzCZOSXFiw33qXe
	n+N0+hT5V1QuS0K1B4MNIlg9+vfGW0Id+tkFEO3ZT9GAJAp6f7/tkj0CwmpbqLp5X3xx5eLk=
X-Received: by 2002:a05:6808:2217:b0:4b5:7880:14ef with SMTP id 5614622812f47-57f9e52a1e9mr6549506b6e.6.1796915487660;
        Thu, 10 Dec 2026 07:11:27 -0800 (PST)
X-Received: by 2002:a05:6808:2217:b0:4b5:7880:14ef with SMTP id 5614622812f47-57f9e52a1e9mr6549423b6e.6.1796915486990;
        Thu, 10 Dec 2026 07:11:26 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6a66ebc0sm1871718a12.37.2026.12.10.07.11.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:11:26 -0800 (PST)
Message-ID: <706085f9-ca8d-4466-945a-9d51aa7d9b19@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:11:23 +0100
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
Subject: Re: [PATCH 2/2] arm64: defconfig: enable the MAX34417 Power
 Accumulator driver
To: Neil Armstrong <neil.armstrong@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261210-topic-sm8650-deckard-iio-max34417-v1-0-602e53b62f57@linaro.org>
 <20261210-topic-sm8650-deckard-iio-max34417-v1-2-602e53b62f57@linaro.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-topic-sm8650-deckard-iio-max34417-v1-2-602e53b62f57@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: JrJd9EBwOcsRB3HgKv6w3GPW6RZBH-0_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfX6mkbQeUZvJv9
 LNK6AL95/jHjQck/+9VKNtsFOH6/O4nb43Gzlw6tn++js+zxEDUvr1ww2fw3ZqkNchTkkviOa7z
 w5jla+6vY1I1wuDoCQ544y+IOcAoaIXqIzI/b6YBkEOkdGXRJfFB7YKRjRx4iN2/MMjNNz/2Fgq
 8tBcAZjn0vTOwZ5WnXspBcaBkn2WFOBT97tG5IG1sSRF5eqUUsUf+mANQOHpzzQmsckRjP3lWwZ
 ZAImEkhJMNofBU4wtibrDMr3A2TmtIoTMQNnOXMNG/mxUzuw7qmJOwaNsbJeNtVtvptNp4roTMh
 drV7jmYH7VlrxWlzX1J5858oxevQ3gNpnaix46n48SYxfmu82X9jL0efn5Y/nWFHmQeI6mFQv7/
 IaTmxl97ZBU7aYDUl7d8BsZwxb2gqa8YjKtzI9QjIfrUMxHEn4uRFGc8OvGLW0qlHZhCGVvs3nV
 hCklzqZvLdxADeQTRIg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfX5pk8fpeldVCz
 j0PfvzT+v17p4Ar0NRhcTARlf9HJKv38H3jFHmrGUqx+PfikA/zJSp30/fU0iqrOw3wqckXd7Ob
 SmSmOCeSnkknbMXBctDlbQ3meTLsZdc=
X-Proofpoint-GUID: JrJd9EBwOcsRB3HgKv6w3GPW6RZBH-0_
X-Authority-Analysis: v=2.4 cv=S4ZMU4sP c=1 sm=1 tr=0 ts=6b1ac120 cx=c_pps
 a=CWtnpBpaoqyeOyNyJ5EW7Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=Ro11qPXT_ILWySxYfy8A:9 a=QEXdDO2ut3YA:10
 a=vh23qwtRXIYOdz9xvnmn:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100060

On 12/10/26 3:56 PM, Neil Armstrong wrote:
> Enable the MAX34417 Power Accumulator as module being used on
> the Valve Deckard headset to monitor the system power rails.
> 
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
