Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249417;
	b=y9NPlgWCc7sVwlnFWzywApQUQxiPQNSUk1kMmTJ5b3VtwYMKlrlVmZ61BINEfaD24KEo
	 45o7dSfiQakYs0XIlQVnA1RO7EtA7bb4TXLcdZgB1X7JLs9Y9J+mMl6TP5YGMjN29d7Kn
	 HO7n/DdpCftjyQNCjdWsC9c/N9CJsDqcfHyvXGYsZVgJtqiFYySJfjWJ4kj8nV02v6CBp
	 4K36etYzLTBFOMz40X20HmT0R7HseGyhA+zcNQJB7XD1tdUEhg1thHR0Ms+eQrSAH/BI0
	 PtRSzT6MtCoJtcm6ID7u82Lg//SiAPRzjvbsMY3MxD7aEfgmHCV14CHgYkB+02UQPZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249417;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tK+mqWFeFoCDm1QAjv0Q4DOO+OUbAM1D7an4wx4+M9E=;
	b=lXwU6IkI9siY15+WJNxXdcZCGd/cumbNlRjB1V6Cyg7pgp5Wt1DrPh3YSZ1DD4LM+YTh
	 fyt6oWgATFeUT6NcRQi3z2JnU7xussC/8bPonGihMVkT1McxV2ex4xI45WAcl53P3R3ur
	 kSyJOUJ831xF3XiGGTnYRVplqVf6RR6IPL3dbh0Q170eBSEdyqC/STgG38DUDBuBrc0af
	 T+cpwFlhp/O1Yua6rDPLn5NxhEWT5AGz6w26Vhx6vy+h8WlFswb7Jt0tL3ObMPrsZtg/j
	 fWv9lHSsxGhUm/zera8TqtGJ2hXDOOusk4NlP/Oca2MPUmYvQkd0qylC8kinPUT1yAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WB4bR7eB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B+wjm2RN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E543606A329
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E543606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WB4bR7eB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B+wjm2RN
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHlvc3345591
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:56:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tK+mqWFeFoCDm1QAjv0Q4DOO+OUbAM1D7an4wx4+M9E=; b=WB4bR7eBlBJtbV3I
	j+/hVxkheY6xozWDlVrKL6Zik7oiVAXpSVm46IiDDRucCMb6XUQWbxXI1skHUBz+
	YLhCamGjcSPXUHq/PomfJr0EqDsHMfJQcZyi1lElDE4f/o0/wAeZk87sakGgAKOD
	eHHHgE6F+s38089yumBxRoaA8Q8J3HGvA82HimiFQ4OS6CMY4eCBCuGQR8sjpKWP
	uuppxFVd3+HGxcWJZOrt9PNmOaztfwX4k085JSdOwJy0JF3bInBSnfL+NPtCIhdY
	3ZqhGMzCdibXP7TbyA/UuFL5vcvPH2hgNBo8/52SbnbBhBIORWvdvkh0n0ailfmU
	EeaMFw==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1kr6wd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:56:54 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921e974be24so6337426d6.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 03:56:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797249414; x=1797854214; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tK+mqWFeFoCDm1QAjv0Q4DOO+OUbAM1D7an4wx4+M9E=;
        b=B+wjm2RNE9g1+/bdiIrsOM61NVPjaXvrQP0cf2HN9QJxDxFERX0NXuU2vYoH0pUpfZ
         1cd2HJtVPpFUwhYOk6gXf6KYn9CcBvQrM0zBhgbS6wrubvlUc/YvsbZF8lfTkneHUDL9
         lxcAjQ95EYv+YUh0NB8AiuwMC+H+hr9yzVHhisW/+O/LeQKIHLZvyiDhyzWYKkEVmTu9
         5FaC/yQG/Cqyi2mK9y/xoUrF3t8UugdobTxO4zWlVbEPPH32MGb9lsZnRQIDAWNQaS+q
         pSQPiOPamhnBpm+RUCYC/6Ysy5MJsfdDeKD9EbsgUAm7ZmgwjsMKzDU2KmIXSi6iSy1m
         yokQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797249414; x=1797854214;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tK+mqWFeFoCDm1QAjv0Q4DOO+OUbAM1D7an4wx4+M9E=;
        b=yyDUBQxymBjqmy4Q7KsLG6Wi3Y/vzFl41dJCvjkd9yxdmo6SLCdaBHX6Nddi4zN4g9
         wXGfBDDQwnRMocyoqHcTdzt3K6+IKVpp7SL/yOmWbMWSpgzLu6/4EjpXlXsGcr4rjKa0
         uQWzi/954Vs/B1jnhUH+F+SSnF3dG9SLeamujNuLhuCIpr5kwcLh3u0T16BeHlW8Hzcn
         7J+xZnfPsn+jLcM/K2Cwg3fAcThHKkCBhnSaGwvVQ2wn+ORoJ51jC44qRTm0qoYyEN+q
         ZusWf0QochRL5PiAqI8//d9uyGAJMTf3wTIsp1yiUWCwF7+FZydVz+QxR7KwhJMgZMO1
         /DuA==
X-Forwarded-Encrypted: i=1; AL+hErFc5NrOtZgo9gYubCGf94z4Ovrpu1WHcsknEp60tKt9tqUaW/aDvZI5EYxooJsGzAwCEKod0ZaFKJyAZ+nC@vger.kernel.org
X-Gm-Message-State: AB4q+uGmxTITMT8XUWjlSAJixQmpuelFB00npZHuA66yc8rjly3nDfRo
	g3q7/s0C5qTt9af79PLwAnpJV+ineGxzpCBRdTCYy3NB+om6ssLQRyObIuXyi7E5LdHOw9OviwO
	bBck/Y2JoCuHpBcp2l7MqsTLjXyQXOyoWueswiJGyHLA2fD85/OeMD8dpJ1ODpatX0Cex
X-Gm-Gg: AZFdTZeyalpFT6RtrwPKDqeZGl1QdJnyBV3lwoxhU+CVGAYzAanPtTvkgvsirdLd4XF
	fJWuYUdRGi8LdN+GS7fldKYyVbTjg8CaPgOOa548K5kPYKQevXsoIfgrmAylzoOXjz2Gp08qDgs
	69O2RQ9CXTcLQD0oTvN5BLK6J8nx5f2UwYTO00bEPaz+rwK7xVLS+JHu947J5HcpnVScvGdJjB1
	zXSuXNVjc2JeRJii08P5/xZSFuvcHhJl+Oqf4uMrjz1C/P9y0yQUty9/TrpN/jejXXaRmvJNMTM
	NSHqJFCAddjoSt+2m2OZaLv5Rzo+5O4Rah6hVXXm1AiiaGrrHD0Xxh6zCQegQ/qUTzmPWuHSK73
	58Nhlgpx4KLhewq3Sa1KSZ0NLMtcJRAb7TSTTtHlwffCasMQEuKsWXyZrBdGE4MqpVmEmPwY=
X-Received: by 2002:a05:6214:21c1:b0:923:c21e:5b1c with SMTP id 6a1803df08f44-923f3e3cb5cmr195454576d6.5.1797249414038;
        Mon, 14 Dec 2026 03:56:54 -0800 (PST)
X-Received: by 2002:a05:6214:21c1:b0:923:c21e:5b1c with SMTP id 6a1803df08f44-923f3e3cb5cmr195453816d6.5.1797249413481;
        Mon, 14 Dec 2026 03:56:53 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40d04b1f4sm1897253a12.9.2026.12.14.03.56.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:56:52 -0800 (PST)
Message-ID: <2604a490-fe43-40c3-b446-9b13c2acbb76@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:56:50 +0100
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
Subject: Re: [PATCH 4/5] drm/msm/adreno: Add speedbins for A660 GPU
To: Demeter Barna <me@fromdisposition.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org
References: <20261105-b4-sm8350-gpu-v1-0-a7175cdd6512@fromdisposition.org>
 <20261105-b4-sm8350-gpu-v1-4-a7175cdd6512@fromdisposition.org>
 <56ac1346-3164-4418-a00a-168323787535@oss.qualcomm.com>
 <9bb065d6e969a550eec543cc888d1bfb@fromdisposition.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <9bb065d6e969a550eec543cc888d1bfb@fromdisposition.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NyBTYWx0ZWRfXxdqzU7y4eYnt
 hxkLIG8JAH7nFQMyMkDdJ5MGuMOa9CB+K5qh64nxkmq3wyEXitF8MpGn76YGvs7U7gMHGQLkKOe
 d12ivuhSyBUDS9NEY5qU7seIpdD8/Tj8G0SsS9T8UbwYC9qh84Fq/hYCTU8hO7JBcwTLnBNPnTk
 XUIp4UuMRyiWnk3dCNON5umjl+dQmVIyqg3Jr2QbmOGVdWV6s6AEWtF23Pd9xV2try0uMEbPHj+
 KxI2qaMOP/2spXbkJnG/6W71X9AsL+QO4lkWyPSIg5VCFjifprSWvIytXMNccxKAPWcMXPW2WGS
 gYCSKDUuulLJAQVyG4aWjH+L3T9aXbf5ocwdlTBUHIWM7hDj2a8qdeQb123fjzHOT7NmyBSoaPv
 Xf7kzmJiDnb8ZZGr2K/1oBSu63PsnfkEx8RmDJ+v6ZghN3NiJOP9Y+eEdkLaTS5EYPA6afqH98M
 Wj16L2kqHVQfGrfFjKQ==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b1fd986 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=NEAV23lmAAAA:8 a=cOfL_LdV7U9gyIxE0UgA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-GUID: oUzmIwMC8S4xDCIQwAoxGFLUZA7mgXOT
X-Proofpoint-ORIG-GUID: oUzmIwMC8S4xDCIQwAoxGFLUZA7mgXOT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NyBTYWx0ZWRfX2Lco06yyALzN
 4NJAi2AxhbNdX8bNpy8er+gs6QU9yjByKWxE+TJhply5UPuGJwo4JqwoBjCya4OrzsvSH+ud4Pn
 QWKVVsD65/8BNnIpi1Sxh3Gr1oWGkBs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140047

On 11/27/26 1:23 AM, Demeter Barna wrote:
> On 2026-11-26 14:29, Konrad Dybcio wrote:
>> I only see at most 2 bins, what's your source?
> 
> The downstream devicetree. The one on my device (from
> lahaina-v2-gpu.dtsi) has two as well, 900 and 840 MHz, and my unit
> reads fuse 1.
> 
> The 738 MHz one I took from a newer copy of the same file, where there
> is a third table for speed-bin 4, for example in what OnePlus publishes
> for the OnePlus 9 on Android 14:
> 
> https://github.com/OnePlusOSS/android_kernel_modules_and_devicetree_oneplus_sm8350/blob/oneplus/sm8350_u_14.0.0_oneplus9/vendor/qcom/proprietary/devicetree/qcom/lahaina-v2-gpu.dtsi#L903

Got it, thanks

Konrad
