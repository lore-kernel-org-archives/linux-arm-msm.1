Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728636;
	b=2d6D5tpmz/vqd3dVLB+3cQ26TONO4sMq8ml0blaxwfHTbJyD0/Y663NjMVeNMVeH+TEe
	 dcCiAaF/YaQk6cCd3Umc4JXfUkkQrlExrXJXUfXUxiow8s5e44LIiEUIBiQC2S/fupIdE
	 ma8BwIA1Vs9pblu/nEiRZVNIM0SYHd/w7Aj8tSV6z8qLg0wXUXn5/kqMAdiidBxFYzk0+
	 wYNubqk8W2gxFufq/XnwK2C72AGaKLRfdMFJuW/wLbf+YuPhRCT4ps8IKud8arwEyxVWi
	 5ivhQJRDQNe0EzcEzXW2cS9oROnKwr0FcL3yA7iuOtjIeNHWrl4DT1XRiQcnefyeQZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728636;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/6i9y0pmaziy3VrGalSd86XPY9OFFrambqbxh20HErY=;
	b=CRgmcAAAkUS+LyZqZEJXVnMe1SNHTEVibTqqlarlqh4MZ/YrEiIPZOXMVv3XjdsqF0ih
	 8V5oyFOqunKTouum1QeQZZJINgmoyjQ24ugZokLWOCQAA4AaMSw5Xhpym4KuJViw743mf
	 rrifmpsdyxmRGwfObhm7lJdkt4QyECZID1Zs79sSgKjSgYUNGLlwlm/cTH64rq1BrgrTT
	 8EA+Y3hjFHIESk4X6ytBc13srsA6l8xB1U5KalOZH1tonbg+N5Fpg1jPqTq/Q8ax4t7kG
	 bM2a+Ea9LfjtKDdqxSId6E8DFyDjfi10QsasEbUC2ipw+vQgEZcLaNqNjR9+rJFdfkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V8faS077;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ArKqeAlW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE4D606A32F
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 11:17:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AE4D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V8faS077;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ArKqeAlW
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88GhXR135951
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 11:17:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=/6i9y0pmaziy3VrGalSd86XP
	Y9OFFrambqbxh20HErY=; b=V8faS077Cl0ZDuUcqZ2ECe5sJQ0P2i1IYqkyZw1p
	IuyQjhKBUAccJqy4gR9Y2ZCqkqeGctvIBqrkG1Bfupaeaf0m+dzHGS7QssDagg10
	2V9A1YyTWNBnpDz22GwtWWUGHVnjDLfPnwck+06b7Mr3BgtCVbooE6spGaMgZG7W
	Au/pn1JituBoQe0AgaHWlk+lUgaOOsAQR2sU7wAqlz+1a8UrN+CWe5a9j2u2bGUx
	CLPwTgOboaAS0/XNpi31Dwf+Wloc2Ox0HrZgIyaGOZetSieh/puZYGaQFHgVKTRk
	zvIpjbL0e1JzmIJ86pn6pP2AA7f6jTJH24IN6qGT4m1qiQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee890mc3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:17:13 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94960131b4eso132883285a.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:17:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728633; x=1797333433; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/6i9y0pmaziy3VrGalSd86XPY9OFFrambqbxh20HErY=;
        b=ArKqeAlWNM20iiFnp0/NMMSIT7ruFE2YES7/WNAhRXOB+OYHTzK4BRZF675xmPXBCF
         06oDqfj9BNF/ysup+sLQrhB9SkWUDqjrWDZakv9JPki9NLsFdoVErw2CPiMd3m58RiV5
         olfbL9EyidN7944WtDYUzl6eahCBf21scWXqFWQzCH/SJ20ihRHZimnFFAAzgdqWcDFy
         SMH0OrgSkLQpWpD32+SLEVUAbBqOl+QquyqVZc5+Pc/dwuDuNFA0uyYGmEIdTT5VZBPx
         MWJolVOLHO6LRaamVD2JgSk0PFqrh/BS9c7po7WkjGCwlkOUIeNnAd8WGuSUNYSQc4KT
         74xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728633; x=1797333433;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/6i9y0pmaziy3VrGalSd86XPY9OFFrambqbxh20HErY=;
        b=puWGXwqqxrSz5y/zBwa3t57zYPuYeuHMzHdq+i3h989YD702eyWouq3dYATeMQqRV/
         eZr5jl0Wb2KVDLYyB/8S5gGzNBWw+sGFW69wuQS+xks1ydnREgMgg4an/tWM2nc/t9Cy
         h4JlbOl1D9LO5i87oTKA461lfgfaz1q2Le6W5FqyIegOWlPsZaY5Mm8d6fKezX3C4hwe
         wqCBIpKLfBXRC4N1Glm7zkzhUnYQ1rXPmLEcMRSubckj3jUN47YJ41MWIzlLKnb/E1Ta
         dg7KoV5sGMd8qDzqvp3JcEbNxyg9i4f6zIHbri8rxBe2NZyv8KI0DA3E8g0fVwHQVRsC
         saQw==
X-Forwarded-Encrypted: i=1; AL+hErECd9+H1h2sBMpXBD5G4m9An4R6s07FVkXhCzuss67EYAI4g5K2lH95Svx63Ux9fPBxN1dGbqYc8dkWrRvh@vger.kernel.org
X-Gm-Message-State: APuU4Z8LmJIWf8UdL1eFmaZNn9k+2Plltoi4wtDnY41Jr0867ZtcmroW
	govI5Sgl39AWtwjjH888d/L4/rgltWgwOMvvvAmhPKapJXIaOA9gdIBWeiD0GRBd8Us1OlCCOZg
	9L65eh+dMj78mkteGJ1XQSzXqPWq3xLtSYGwc6vxJ3ylTzO3sRv9rswAk/Q5710/3B4gTHhHP3B
	6B
X-Gm-Gg: AZFdTZdyTYfBQlXg6gCKflReWBCu+miSGhaTvwyS0BFJCjP+QpvYxZnIPpejitmnB90
	69l8oRsX2eeLlqPSVHJwO5+EJ03+f11gVQ318ochODpOWocr2PmCIFEPPTZeL6W1h7VIbe0KQAA
	+mdBI/OxqTAFfuof58m1o4XP5dd6iYcXv1/fbthlbzgoWCb/nWeF1WN3IsYzCtBVCR5MP2LI4nW
	IYk3UPUyNMtM0uOmgp8m0PZgjyWTfdaHSFGvnU1WuAzT+eebtF6rD5eZfLJjkaZ6btVaYnl2km3
	Dd4Q1YCV1sHKtkgDyuBy4radmxshCaanXDgs/I6UxvU/t3SxJXNZq0sBITzI5rEcHDhz4gtQ9fp
	s0CaHEc1UkmLejsUwG7lm7atF9wVkcz+JKzpHpVJZYMd7eo/Dllwa9UHt5VWR
X-Received: by 2002:a05:620a:4044:b0:93b:db80:e0cf with SMTP id af79cd13be357-94a82de5339mr2079692185a.60.1796728633235;
        Tue, 08 Dec 2026 03:17:13 -0800 (PST)
X-Received: by 2002:a05:620a:4044:b0:93b:db80:e0cf with SMTP id af79cd13be357-94a82de5339mr2079689085a.60.1796728632730;
        Tue, 08 Dec 2026 03:17:12 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06ba1898sm98846535e9.2.2026.12.08.03.17.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:17:12 -0800 (PST)
Date: Tue, 8 Dec 2026 13:17:10 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Lloyd Hazlett <lloyd.hazlett@gmail.com>,
        Liviu Nicoara <lnicoara@thinkoid.org>
Subject: Re: [PATCH v4 02/10] arm64: dts: qcom: x1e80100: Add CAMSS block
 definition
Message-ID: <q6pycr6czmw6evk2z5l7dpez2dvy4sub22eicn7pyn62wharje@3iy66t5blblo>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-2-dd77cb623734@oss.qualcomm.com>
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
In-Reply-To: <20261208-hamoa_evk-v4-2-dd77cb623734@oss.qualcomm.com>
X-Proofpoint-GUID: 3tT8eR5nT0C1wpcgiqIY0k-mzoQ6fmw9
X-Proofpoint-ORIG-GUID: 3tT8eR5nT0C1wpcgiqIY0k-mzoQ6fmw9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX8oGXtzuT4qJD
 qBUvwRFUA1hRu2A/sdze5bAl/YFXvpOkZNB9O1EIvU0FjM5q9P96wNihBvDlrNP4pwpuXiBcQkK
 mk2BqEr3t1vuW9lR4aePd5C18tu0nNmLhZaLe1DYRsAb5osSieLJT1Nhr1SVMZizQkvX2CGYBAV
 Grl4tAOb/pgoDuy0Ui4YeFoMMHmU0B46FAPf33sFa8wB0C4s1k0OT5eYcxZOOvvUWryLGUx04eh
 OoSXKloOOXzHToPtuC577r3IRGP3Lusc1uNQDNV6E9b/EpLiHAi38Ozm4HwfhKVU5fo9voOY6nz
 YVgT8n5sSFlD3lTuzfJ23KhNg4++/hT9mLDjdRiOR18LoITFcgCkUX7ciB4wtYTLUYkhqDW6yUh
 KFoUZOfHduWEk7wIUCCd1K4UWNQIhehZa7rAV1CYQVQL+yBS3++74UuOedcd8UCqj1gBikDj/kR
 RgirDln+f4L4vAU9Alg==
X-Authority-Analysis: v=2.4 cv=KIvPn1Fo c=1 sm=1 tr=0 ts=6b17e739 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=KKAkSRfTAAAA:8 a=pGLkceISAAAA:8 a=KOsBq0R2AAAA:8 a=EUspDBNiAAAA:8
 a=JrPdWQzYIH35A3UKWxsA:9 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
 a=cvBusfyB2V15izCimMoJ:22 a=p7IlednmDx7li90OXeev:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX0GWDPE6VN/rU
 24sCaxQNIHYkwTQ6I98Vrv0OtN/orK2XGgK3Ki3hta7eMngPqD4iYFxVLAnBB4NwR8tCB/hjsPi
 RQaVShBYUmBfMv0DAEJdsv3Dr/POc6o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080037

On 26-12-08 18:23:52, Wenmeng Liu wrote:
> From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> 
> Add dtsi to describe the x1e80100 CAMSS block
> 
> 4 x CSIPHY
> 3 x TPG
> 2 x CSID
> 2 x CSID Lite
> 2 x IFE
> 2 x IFE Lite
> 
> Tested-by: Lloyd Hazlett <lloyd.hazlett@gmail.com>
> Tested-by: Liviu Nicoara <lnicoara@thinkoid.org> # Dell XPS 13 9345
> Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> [wenmeng: use RPMHPD_MX for csiphy4, which is in the MXA domain]
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
