Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844879;
	b=GWiE01PA9ZLhOu8SukBQ4Mloh/iRuBNTelcVvw8OciOFmP5oMJyrKgptPV2v/cD1pjTi
	 7JZuAeyPET0yusHFsEuVq7lw+uD00aU0t5461gvFiYYHV7KUAUeOsqmoMH1/3iR6hsQjh
	 ovAKNNU8/Dc1b1ZFSotYRHbrDiw/6l8tfulwxuyUc94gctO2KSytnfy12k6d3g8+N0Yrw
	 Y9vYfGjZ8gJGXFkTxtBEdlvL1NXB1H51KAZ5+bVHsluXnJv7aRus8jLOrPFOPoZbxhKNb
	 liqw19hC+fiHwmMuFUh2Sf3GxI1vcPcRWO//crj2MKfyNIh7eL34qoUh8Rxa0wUKB/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844879;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8U4WgWp2SXGJY0FNPpwUBPyOF1Yf6wrmB5ikiQskReE=;
	b=YAm6r+LF5Yzi9gg1kOy5x6othGoMla9pMuG5KUo6BqVBvhVC9AyHwZX70MxyjGhOeB48
	 UuofQ8TOgCI2pN8MgwEwPEeD6QOISDOHoEEwT01wSdeAP1xqN8v5bjxxKyTBWhQjhj+OK
	 2L2SwvB+GRkK3j0p+jihAMfjVh+gBQbNx8leuYhmco9hLtKJIRsx/nSrH37k/e6nDaXRx
	 u56GY+1IZS3qC3O6ifhpgNleZfwQRgaVpu/7gzMbzjuPc7jFOywkzYEczGT4g2gTFrXKM
	 O5GEYulu1TKEJU+dlOVEMUQxIE65Y0EnbA2lfpFyThuzOjp+mazykhhi8sDv9dDGbHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IC3qfmLs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JjkKR1hj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC1F9606A334
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:21:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC1F9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IC3qfmLs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JjkKR1hj
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pbUf2421537
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:21:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8U4WgWp2SXGJY0FNPpwUBPyOF1Yf6wrmB5ikiQskReE=; b=IC3qfmLsEzJ9thK2
	4Zg6m4AmAYihYx/ddHc9NJW1yVKx41Wi9vjWZ8uCY4jzJrZ8ItX04F5CdOwNnPMi
	d1zx8Hx/ctKszBvvCwwcNVgLjPbNOS2qQdi6ncCqt/eldngY6K/n424UCHSvzRih
	xoIwoevTurb1N32s3Dk64VJtYwHxvqWuoXqG7FbBo25f8z+3QYqB52DVinQuzIoN
	uCDfby3uZUgM3oIrOkLCaZrRuCz+ZkxV6KdoiRvOC7zIhBh8qFI4OAf46vM9+YgR
	TrdrhSo2+I7zCcjADQrDgw7Ypg4E2cjgR/cOrB7BW1xIbl2NCXFtUl7ACmHWW8Ku
	nObXYg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jrjd6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:21:18 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-56075ab7cdbso4130471cf.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 01:21:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797844877; x=1798449677; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8U4WgWp2SXGJY0FNPpwUBPyOF1Yf6wrmB5ikiQskReE=;
        b=JjkKR1hjVARlPOmGiYxCJsmMEmD93cXaggmjX0S7wHfycS9qCgFoa7g9KBfXKlCgHO
         c6e+wFHVQ0FiNH2PAYbpGlAEN5wftuiNxh7vJCLisEbQ4OncC9VKYwVqcGMO9GF7Pkyc
         XGH/vEYRPkB2qp5bfx9BE1VHtxUeHeuS0gOnBhCQmXP8SDAIbVkX9HiRmJf4Ps83rTif
         vDWLHHKooWPabABtrb6aJNc32QJK7JXXYQXGqA/EAwo1IpFKiTcUS99h3VkfTJIC3W1M
         gQjv8kRlAtoCLZ2L8mJhh8S1cx6+3IMXFMWIB5DJfQFh3sWc/G6oXS/vT2+oh0UxUwai
         SPsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844877; x=1798449677;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8U4WgWp2SXGJY0FNPpwUBPyOF1Yf6wrmB5ikiQskReE=;
        b=KFJpkuZVHk4JYoUAQ8yQ3+b3pmXE9zkqNswfzZvM7w+I9k6HZStkTcgVL/akhyjBUn
         P81hjfcj5Jy4qhF27RlJt3SN7JO/jbWoimeqekWsQYQb6JkDSV/IoOmgip4XJoe6uV9t
         kQaxQ+CValUfCFbESXZBJZF3mz9grrPgVuV18sRfvc+3tPWMqfOALra8wtQCyx+IRxJO
         LsDtsA0uxzr7s5hRm9BK3gnwxVLl/jo81KtDRAGtSN2mKcvNEgUy32UTnNd4JMrrPQH1
         WYCDkEUH6TcQ51TZ27IPs7yRzqJxV2Ts77Y97oApPPZOhbgc+QZjEBbEEVMDXpctHJJ2
         frAA==
X-Gm-Message-State: AB4q+uG4Z2E6P0NQsDabxU7BnbhLVcKg98oC6+SMooa1zahZARwwwMFY
	8K+UpZou4HqcHRUGUWJoET7sLUb1HevmMeWY8BJcXDYGs4Bmel2hjzhuZYR846hE7XF/Ub2WikN
	ocxeeg4NBRkbYA2ntP532hYqLI6r0tVBJnRKXIvlByucsOkodK90W5KSiNpbRfBTwh9Jo
X-Gm-Gg: AZFdTZdyv892gyGTvkix4ahPzzEKPevw0ChiGfP3XOJbejrSjwVJaLsaQWBePmmEfdL
	pJjETCraMT/N5xvf/EbTDzVgOc0GF4Yug4sgXtkobRn2oIo38vXY8ldVGmZ8OWrTI9oiOfvzv1f
	wSbLLGmIX+7ukvU9HIALrZRcf6rgYVrkI10mXYoIGByX3vyyV+IO7NkAZzsoHNCJQCJin7uu/U4
	tAxFQHSQ5182Rw2+TQZnoo+cRu1tMfcPANgfELolyGxIOplTh/3waO7RC9C7N/b1FyZBNthFFyP
	70merAJu6jS0JJMnH6lptn3NB6QSHB2LBO6oP8B8qI1qwsD0qH3EugvrgC/x9pF/BSGh7lGezLy
	SS/PUz1OMO4NjRNxCQW07UQV2eB53YHuAe2+iG19LlYBUc6lhJJ+TdZiz1NZ41Kkl0lvgkvUbvK
	xhvTijYg==
X-Received: by 2002:a05:622a:7549:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5606a42b106mr123768941cf.0.1797844877160;
        Mon, 21 Dec 2026 01:21:17 -0800 (PST)
X-Received: by 2002:a05:622a:7549:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5606a42b106mr123768581cf.0.1797844876679;
        Mon, 21 Dec 2026 01:21:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d02e5279d1sm820365a12.25.2026.12.21.01.21.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:21:14 -0800 (PST)
Message-ID: <fdd3ef68-18ec-474c-a907-0040c42f054a@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:21:07 +0100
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
Subject: Re: [PATCH v16 58/70] arm64: dts: qcom: apq8096sg-db820c: raise the
 GPU rail limit
To: dmitry.baryshkov@oss.qualcomm.com,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-58-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-58-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 0WrjAZuDbKWDcGvT_hVCsyJwVz6LubYA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX1aER9xFmmVCv
 +eJWYeFKKrt4EP2tDIpLKo1xF8VSYkhky6MBOdgnX4qTVM3NAm7/lSBS2TTgC54t+hqpCsn96xc
 rMU13GYCx/Yl9jfPDAFYUvg2ZtmQF5o=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b28ef8e cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=WDuCb9DdE7Rc0gkkoWoA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: 0WrjAZuDbKWDcGvT_hVCsyJwVz6LubYA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX8HL5C+rgeK3s
 o9Y8Cj9wYrZFxjpH7YCqEkii36E65mBWyAZJy0S01lfsAVmvqkwpwnCH7Wfa+QhAL7ThNwzCUxx
 i+yT8zgCsSBZlc9CuJGsV7/ytDFhNX0LRe1q9WbcPsJLmMwcj7G2gTR10uNR6bkjVzJaUOkPFyV
 RojBNBXD/3Txjz3hNMOVLbJUW7Br4p8cBC5a8hN8271sr6PBDqI/in8vvLGks2iauThKvc2ldsX
 abxxhwtKQpSTVeWBt3KOAkK6TL447b/4Rl3ve7aiKtt9luPe+MK4nTNH3XrLuWZtSKuEiMW/NXz
 Wk7G1iuzIBMAKba4ZmEqAMZ9Ynp9KtVmYZVMWVMXiWT7Qp4cu7JwpxYNxV2S5+Dq48QrLTfwVBD
 nQwcImTKiOD1wBAEav/yCexRuFJ+iDuJ4mPfqTLIYzPEYCbDxRFGQ0tmNhskNr5q6VIVMbe8Jo1
 FdgDdfIU5RC8oQnPUNQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210026

On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The SG variant inherits the 1015 mV VDD_GFX limit of the APQ8096 board,
> but the MSM8996 Pro GPU is characterized up to 1065 mV for its 652.8 MHz
> corner, the limit the vendor DT uses for that SoC. Once the GFX CPR
> scales the rail, the top corner can ask for more than the regulator
> allows.
> 
> Raise the limit to 1065 mV, as the Xiaomi MSM8996 Pro boards already do.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

This belongs in pro.dtsi instead

Konrad
