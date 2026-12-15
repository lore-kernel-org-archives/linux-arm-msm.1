Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349334;
	b=xJMi1vTyXmiCxwfzkmT18OkaMqGG/XMLrFpf9nzDaOxWu8DO2X5LaBPgHM5e1SJNnpKc
	 UGhv/TTTPAc8y6cj4nzoIv35/WLiHD5DHthxvmCBFqPBa9/yhDlGEeuDcXcsOzRbSjrLI
	 y7BPlN3UqiqHlWhoXl673/I/L5UbgRN1M3If8zO5h/AMlozJtM/89+d1Rzh3TAqF2iGoB
	 pKVDpWudXS75t9kRWR6mJCYwzlWoWv8jJ01t7xku0iEgT04sPAohTnwFL+pJFRov5wpZk
	 w0805mdNty0qmQeVYR/BX2CVL9vPwPb0GaeeX5GP+2bnh5DfuJhs8ajPvvDB/uNDWdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349334;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Xwq4e6zGK5jWFr/XVbcrdkXsT1dvicNWCw9RZ8AYZcM=;
	b=MS6qLM47V0nE4GHksk1FYKBgJeAG1R/oVLwCPvOeGRXsiqdmbZaz1VDF6CcufJvNaFgg
	 wM0EIuCFRpzeRtJyOiGm0JRgKEaSYphWn/hhMTZ25E+UfG4KuRpeoEemo2ue0GoDV/1Yj
	 kflq7hrSYtqGaCASCnNJcdiKiYPlq8E41p4joccMY30hpv8R20CEi3DyYy7fyBMuPUVUr
	 1pRih8KKLTz8RYepvOna8NuVSHMhUHsBWIybte2ads7dd3+XWX9YJkZOco62CN/R/tAb5
	 DqCUYJwaEpyQuzzIO5fCjGqaz5ySjC4JLOfmhuccj3OwP4168NPBgKvahnMD97TXf9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OeKeR+Nb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KHzCPtLs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3C6B606A329
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:42:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3C6B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OeKeR+Nb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KHzCPtLs
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1Aw23191751
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:42:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Xwq4e6zGK5jWFr/XVbcrdkXsT1dvicNWCw9RZ8AYZcM=; b=OeKeR+Nb6TVEJI0c
	O4ZIA/4TyKc0I6zc3mn6NwZp2zei6XII7J/pJ522F573oJO3BtTq9KCWKlZ3t7Bc
	Kqh6hzJ9uTlgiwE0jVvTJd9VB11vxsrzAz9hTHFX4RuFVFuNeWvOPRPOxoVJhbGx
	XkQ4EqnhkPOOl+5n6J/Gal7TOU2VvJIRtAnfXmQ8Stitod+X9PNpIfdP0mkKjfrM
	9qcGBGRztzIonyhPbMrTs39PXVXQQ0qzlr1oQbQaomKczKCiy7hGf6bpPXRpgmcv
	p2JAW1VvGxUzWhICyzyGiVmbFQr8KCrB5Yfk+hi6f3TFeeLjnlH95hzNNXDd5hgq
	ARILmg==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e25dk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:42:13 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99f16253540so5860241.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:42:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797349332; x=1797954132; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xwq4e6zGK5jWFr/XVbcrdkXsT1dvicNWCw9RZ8AYZcM=;
        b=KHzCPtLsDnw5DR8SSoyo1F3s7PvskYqBb2drjJT7VVfOjOOUcVHnQAua19nWvkXnjO
         lF/dGym980oNNXRhP1kYWtAoDaN51xI41r6dfni8hWrNZSZ19gCz2OOoN7fElpHC8azq
         /7E5XDpPlx9M1cj6XN1IhkS+uJo1a1F3LNXoj3BfcIKBIkGt7jgBzuUvFEm3YIAq5qEM
         lXgtLezl0XKgW52rqxNrozh93p9BsHgwWZY3pwEIoHHo5BQlOz3kkHSxK5tgGlMBdgMQ
         225phS0Y/7OUci3zyfsBxucTh6TGo0Os+NJtFbhqn2zXKiXTxESEz8GFghf7ZhPhirmq
         OGfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349332; x=1797954132;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xwq4e6zGK5jWFr/XVbcrdkXsT1dvicNWCw9RZ8AYZcM=;
        b=BFs2l/OW0TGX8rriHANaRRP5XZ68bsbjv7B+RP5rzSIGBi189CNT1HEBfzOyImtI0H
         0mjJn76hDTZBo9FSXfHGwLzmmousOcgeXF64YsvXRtrrJb1fuJH9lV94UMarIPbtj+hq
         Ruv0wOAR5HAPuDCYpz/ZuQewcoVJtZ38d7BLwU1nl09MeAI1+tMT0sxgTZDQXSkvWUdE
         PWDTSXfDVDQTa6pp3KAF+BdKL6z8Eql5s+hdic/jQoS+66xvqlS2icK+5TtO8s3Zc3rT
         atJHM1AkuImAEpa3xcPNP3CFLd9jBJOzoq3WB3Eqqh1p6nrKsvIsFg7QqNlnSzMJDBDv
         nYHQ==
X-Gm-Message-State: AB4q+uGCAsDN/kIN7NpD7EdVZCO5/cEbkV6g0NmOIhmhBY6hRgzAOL+c
	iMjDILg9dlM574S58kr/GKfRGp2XKf9E6sifhzZWa80Hv5l4HF1KFkacaYNkwkAHyGrw5Q3wyVz
	8R/dq30Bp5zOW8OULHkYnkiwR2ZQQTlG2jlhnr1m247vYtUSbkSD5mW3gbVHOmXO9YUSw
X-Gm-Gg: AZFdTZe8unj2fwe6RyuUT/lO14DSjeuSjSuGM/K2i//rFXOLuLBhmlnJK1i/ReByuSc
	NdBO0WLMdMgiG2pM49Pc17axdAqYTYwRxsvbC8Gdgq4KFrYPVzhAtk704I2FT7pVn4VVivOhiFK
	4IjcGz7rJYV56NN7QJn0XDq+K/e1/3nZeU2jpkDnmg4Wi9TQB06slruOkdpAe2YCwxVGlXS1SWo
	ftgCAW5lvKyvK9Njrdg62Fr5a/Zr2s+WQml3ZZaVE94guu57b/YG90QP7dLlMa5y3xpaetOocbJ
	XdNquJM9a1u1Xscvt5+m3QlyLdHuBXg1ASqWnDhMGrYMX3xABZ/ucA1OGUcSjUQTYK55fmx8jgH
	JKh2n5IiR2KYU+gwW6NAks8ht0gHD523LXPlKgXedkmkGlBG3iDJ7oSej06rIc7mOp8fes8Y=
X-Received: by 2002:a05:6102:6219:20b0:7db:f8e:69ee with SMTP id ada2fe7eead31-7db7c0ce964mr6837845137.0.1797349331977;
        Tue, 15 Dec 2026 07:42:11 -0800 (PST)
X-Received: by 2002:a05:6102:6219:20b0:7db:f8e:69ee with SMTP id ada2fe7eead31-7db7c0ce964mr6837797137.0.1797349331216;
        Tue, 15 Dec 2026 07:42:11 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8060f8c32sm838625a12.28.2026.12.15.07.42.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:42:10 -0800 (PST)
Message-ID: <78d5ee66-9747-4138-8f7f-28091310d19d@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:42:06 +0100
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
Subject: Re: [PATCH v2 15/17] arm64: dts: qcom: maili: Add GPU support
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-15-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-15-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfX8Z3TCu9Y85q2
 8h6GnKsV4g3ly7vxfPMRgcv1+uuZyJfkD0ryhBQ1XIg8QVzfIDaDsJQ8AV74jEGyPV8GepZih+G
 vHwsgTrnzhAEdCmTJ2VYJQf7GnMQVWo=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b215fd5 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=vvAB8UJDfwUDwcetaRYA:9 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-ORIG-GUID: j6FDIEvi7n5prwp0aAnbhYWAmRMrW3Tp
X-Proofpoint-GUID: j6FDIEvi7n5prwp0aAnbhYWAmRMrW3Tp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfX0aj+/0VVqfKH
 AwaZNk9njEIeyv3cNLLfBhbIjZYn/d1EIY7wKgzIfDCuCqmy+Z1Q8RI6YrNz64mfE+RK5xVWkxb
 OVTVJQ2RU0vE3V8NBsro3UwcsoyGaR1XTI9B3sK2/QdCexQppZwKf9TGh2Y91BoIdXgIOJ0KYsQ
 ReZTg+1d207pyGX6g7bCgnLda84Gf+6CONzXRZVPwRddJ9ejJLqCVToxffJvs4JFxhJ63f00Kjx
 cw1wEfqCfx5/KEZkyoBYt7CZzJAp8ViEIyWhsctWD5ybeDXitj4OiaABn8eRn1bzz1lSPrgCaev
 B+tpvhf8IeifD2nUwW1zkRHP+PmpLaXPQF+UeKo5vd3MPaO0heLidlABhoK9e08S2M6yCdbOqZV
 Hh2IBcJt5/XhiSTkKrM/exZ0WAWlPjfkkICMPQBD8TxoS3p8e1oZIAipgZedAXPivL8v9zqT378
 BKO58ncMRJxjFqNF71Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150062

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> From: Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>
> 
> Add the GPU and GMU nodes describing the register maps, interrupts,
> clocks, power domains, IOMMU, interconnect paths and the OPP tables.
> The GPU node is left disabled here and is enabled by the board
> devicetrees.

[...]

> +				opp-1450000000 {
> +					opp-hz = /bits/ 64 <1450000000>;
> +					opp-level = <RPMH_REGULATOR_LEVEL_TURBO_L3_1>;
> +					opp-peak-kBps = <20832031>;
> +					opp-supported-hw = <0x0f>;
> +					qcom,opp-acd-level = <0x88295ffd>;
> +				};

Sashiko is concerned about all bins having all frequencies
available on all speedbins

Konrad
