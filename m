Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349512;
	b=Gr8Z17kQpeCVnKLZPqSC/t5DoSCaplFbPoLSTqTi9Cain0JM3KF5+pfrMiVUHYy1oehh
	 yfwWqrqin5aaf94bNDkISemvNQmkltOp8JpOOjHAbhvV5JJoKJYkzRy0AnEUUpaBmmWiD
	 2WOr6NRGY3wcxWQ/OK2Qmp6oewvQ6pOrTCmMcCOqtuNA9C81YnZ1fkA9AkPLYhHpsnx/m
	 mhvQe+vTE46Q51WykcU8gD7f5ICEeGXQBWMDfeRMeRsfA5TpEC4omQQu627CizN59ko8w
	 BCv9lveoW3pDoXFYvyFjW9Y5GV5SWaYEviDD1m1X/1r1w9GF6YhYYBhz88A8ykPoq7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349512;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0E9Ib2ntFm3sZLtKMU9FHFU7e+I2Ws1QGCNqvIgMC2w=;
	b=tOpOiMIcrRwl6Jua7ekarzoWmxIfqUk8j6XOnv344YrUfBf+ujV7F6RD2U+HX9fIcn3N
	 4/tUP20d3q4YVVqQ7sZ503hGX2DLSnWrvZSRojWx4cyeVcXKochtsEu0rOPhfxyI+cS+U
	 7x1XSFm617JDnkrHG7swCcxtijT2KBBnbSqt8TGZmdf2l+/YSD9gPZAM/C0s4efUFFAge
	 au8pttl3CnakX79eBOM5M5y632Fmkv96KKYYSnqf4NjLJbAO+GzWh2QZn1PkSXC9f5psk
	 hIeSK6Cz8bV5E94y6/Mddte4ESVn2TvIizaCwQlfNCycBz7ptEbpb5ASJyxuA4Exxeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n90N0CVe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g5o4j1aV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8241606A326
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:45:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8241606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n90N0CVe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g5o4j1aV
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1UCb065276
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:45:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0E9Ib2ntFm3sZLtKMU9FHFU7e+I2Ws1QGCNqvIgMC2w=; b=n90N0CVeQ0A/SgFl
	Q/G2CWUSuoFyFQsx3SJJooORgB2k4yLyN6ZE3ZAff1aUqhx1hb67KPUaaZM/6zdo
	MaMxn3H8LmdctaCdOIveF/rmzR7H47tU3ue+FG5QXtJHauw0Nrr+r5ZakAxHGJGK
	JmnXkvZBG8KRk0aQewbBrrCuwzIdYQCbl+MJz5ad4o1oeB7QeFp9QZZ3LTclhQiK
	U67SAtgfYx6YXyiwQWHtFHa7AL1qcgJktA38taJ5azJLvMDcbek4jzR5IKZe1rwa
	Ww40/2XYrW+zuUyImur4ayvKtqE8zAoNg7iSmCBRkZCM7g7+rXxkjB6BIWU7m21u
	YvwBDw==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd533gn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:45:10 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f1210f6638so64794e0c.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:45:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797349510; x=1797954310; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0E9Ib2ntFm3sZLtKMU9FHFU7e+I2Ws1QGCNqvIgMC2w=;
        b=g5o4j1aVXRKAxaYd+FhB9fCUZ8gk3jEVh3LsUdQBtb2d1doBbeBfdoZ+6ahWiTEaPv
         6rp+2hbxObVEl4LiV3qjxmQ4xM/xiaTXL1fZR+loU21MRnkZTkMyEPQ7YMIHyDdu5/ho
         plhoXybVXAwUXDl3mrG70dtn1ANwgrVWGleuBKL0bCTW252+V7FAHWwNszGBX3StgrAo
         lSWapB1zJ9sujTzOf98M2XUOyW89o7MgdXiLX9a4RknTIHiPKt60x5GQ9g/xzcT+7cxy
         O2wI1fF1tEmUUZl2JWdVzBStxfDax6sXi/smEwsdgff9V7W2gQciuM4L2dY2yp44nfZU
         p3eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349510; x=1797954310;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0E9Ib2ntFm3sZLtKMU9FHFU7e+I2Ws1QGCNqvIgMC2w=;
        b=o47ac9PxpxWHpJYRm6eomc8xAiZD1h0a6kX04ICUtX0UM9O/w3XRVPuVsjCnLwl4z6
         UjUS9fNpMA1yaOUFOt8buxCjHJQZ6IDUgOxUhTaCILCNUP6H6TqaWM1Ezo44z2O3un8Q
         hTun+QG42JnAG3AgZzclO8LHiQUBZqphSNU7FUATAgSMS6LGribs0R9nF4DsMjPwkDg4
         DYOT6bZRt3WW4TDCOD7Hf83mib+x2iZB/isVfMZ/kbnPqYJQNJjifcbtqsoVIxfqKgo6
         1nJjGkhDOZGJ4nHMWWMBBk4bgEiuNSm3gyIxAFj3gl77AHxtt0Hb+kaOTjfer52Ub2Ye
         2n0g==
X-Forwarded-Encrypted: i=1; AL+hErEt8U7tLZsH4T6j7NiXmqsjfw4pxEbk85r77E4Sk3dldiP67uaF9npwOFcqFSbxnnT7mqEXPkF5CN+/9wWw@vger.kernel.org
X-Gm-Message-State: AB4q+uFSZ/D6ckHa4FgmieptIqRLeIfGx6ZCxqpGgTNSqrFFFyMMjUsA
	c3PT8NK1D/KPG19VZkdm2YTUpYqE5g/g57SPbKCz1ndMBVA5Qu0WGN9ZadVc2mNJNlqZI5NSCH7
	XYCOC3QJB/CNcx09q1Zdg8jHLVGi2NtUjwaYonsutRRKoR0un5rRgSFjkENhczFuPhKJm
X-Gm-Gg: AZFdTZdCeIiqnNJ3lAlPklGpwDddhnTLBsqe6An5KelJKzy/ojwy+9/nrmqvxUJcQOV
	nG+ox7lAY4aN8IoYtt6TiOjGnmJZJYCw7cvLMCqF2vD4tIjoH+XfhluwDgBAmEhBPxSsC/WoE7F
	z8g4OtGxk0OCkE86wTYHxnFhfTOJ8WJ5re3l4XbU0RMmP9JfFfZdeeLs115Fcm/3KOlvSPPd/8S
	i83FZ+I1w2XuOjTVO93AZXBIBYfywEJU8GI2+uONGogCDYxi/qI3UVdqj11Ym8rkg0dMqmPP8Kx
	IKeVYnQ1mg7rnEL4y2RJZ5h7QkJ38Lh2g2nJvBGZOzFa+qH4bxrYl9u0uzssXEF0tG6pmuZpAnJ
	lPtSxFoD73lbNC7xSkkOYb50Qa2HkHOXKhwtMn5etfmTLQzRwTW8MuA5Kp4/Lm/WPNzBfwbM=
X-Received: by 2002:ac5:cd33:0:b0:5f0:3528:df2 with SMTP id 71dfb90a1353d-5f180daa2damr4545013e0c.5.1797349510028;
        Tue, 15 Dec 2026 07:45:10 -0800 (PST)
X-Received: by 2002:ac5:cd33:0:b0:5f0:3528:df2 with SMTP id 71dfb90a1353d-5f180daa2damr4544982e0c.5.1797349509262;
        Tue, 15 Dec 2026 07:45:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783edc5sm72723466b.31.2026.12.15.07.45.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:45:08 -0800 (PST)
Message-ID: <c6a32499-a82b-499f-92fe-93f55b40dc48@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:45:05 +0100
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
Subject: Re: [PATCH 1/3] media: i2c: ov7251: fix the 240 MHz link frequency
 with a 24 MHz clock
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Todor Tomov
 <todor.too@gmail.com>, Jacopo Mondi <jacopo@jmondi.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Mauro Carvalho Chehab <mchehab+samsung@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261215-ov7251-fixes-v1-0-b7811cf701f2@oss.qualcomm.com>
 <20261215-ov7251-fixes-v1-1-b7811cf701f2@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-ov7251-fixes-v1-1-b7811cf701f2@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b216086 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=-mmMC37nTCahjtEXmJgA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfX7R/kwV9TT//Z
 tAPm1jaDAW3xzdbQRTCCHlpup63IcQO+vt8yXxhm/T0Y0kBKEmb6K2g5zUfLVvCHh2+iDs1OSFc
 6DGNGmtKLir/c9gGkWWx1DIG5WltVtdZVCcmFRJjD+sokhqiCFY+FZdunqBzOFdx31vvGJLvShO
 8lCTmiYTQk+RcpkCG1xLil/uAPfzLA9JkAQ599/WTqVRbf20jD8lC1Zc7bu/MreV2bVRcLRLCR/
 deGd11WMNQvvob9yZ/EYu+Au3nSnx1HHJGoiuzfD0JXHBc6S/osDQj4b9hVg7OvjAnJOG9TIfcW
 iIxo7ucdr2YJN8zb+9NRJv/pirZlYETY0xPzhsx1KJuFeX7dKOXLDFl7Is1yaijnPiatRu1/kLN
 kYwLMoLx0kUfWl5UyHjEVi5fStxsJ14sVESNCuJWjo63in78vWQwY2mqmBwSXXqTq7E+js5kza/
 1jT71w/4l0uXHBrB+fQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfXxGuigbZ2rSxk
 G/X/2nru6pRiV2tKAJ23Su0cJLkSX2VOiJHIfDfybcc/B/DdqeG7+77pPne5V3az+HtLs5bQ4yi
 lp8+nCl+8jsBpGu0M1EKhMiyOtgU3tY=
X-Proofpoint-ORIG-GUID: Iqp6CnmNhe5V9B4WBEukhn1J5NY9-Z_P
X-Proofpoint-GUID: Iqp6CnmNhe5V9B4WBEukhn1J5NY9-Z_P
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150062

On 12/15/26 3:01 PM, Dmitry Baryshkov wrote:
> On Qualcomm RB3 the OV7251 with its 24 MHz clock and the 240 MHz link
> frequency sends no frames that the CSI-2 receiver can get, as the data
> lane runs faster than advertised. Sampling the CSIPHY data lane status
> showed that the high speed bursts of a 640x480 line took 12% of the line
> time, about 800 Mbps rather than 480 Mbps.
> 
> The PLL1 multiplier of the 24 MHz settings doesn't match the 19.2 MHz
> ones for the same link frequency: with the same pre-divider and divider,
> 75 at 19.2 MHz corresponds to 60 at 24 MHz, not to 100.
> 
> Use a multiplier of 60. The bursts then take 20% of the line time, which
> matches 480 Mbps, and frames arrive. PLL2 drives the pixel clock, so the
> frame rate is unchanged.
> 
> Fixes: d30bb512da3d ("media: Add a driver for the ov7251 camera sensor")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
