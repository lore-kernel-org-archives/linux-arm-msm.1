Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414050;
	b=wVx6eun7+LrOwm8Ntt+rEWma67I4oVtTDF7B0vIxPorxfZ6mMK3WqcPfTbDO1+jtkr/5
	 HzCG1KswvblnM07YXSqkygMF4yDI2Qpe6C1py5+lu8KvFEYmikzDcNd+o3xMVHRO6MiPv
	 0LJEyM/XPnd34H2QtbgmtaKtBMoCtYEOovEPF1vf0Ah5AUuiogmTLK7y4BZf5vESsuW06
	 7THDYNrJOBleySRRakxhsnGzYiR0lfXL32THJxW19FxZHFnNU2GFHGCoT14yGANjp41Tv
	 H4ZLQabW5AEyBOlqFpg7KpgxYx93qW9biKTxLpK6IxJofe0izCnsaGw5mrSkga0McPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414050;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ci7+M5aTpROlFwGQESKZa+Ktun4XFmJEwQaWBH1bYuQ=;
	b=FABJcq2xvFgbCMkhLrvhJdem5Xda9xmcleW97fvJ8x8NUJi9D1B9nrQRHs6g03CiTZyK
	 bu+Frbjw/8geCTNKx6gBVF243DmfvxRR5hTJ7rM2cihNldd8M5oZeGdBSW5glPvJA6PWm
	 dLJrldZ5GqHBlXFWIgmUrwEUnSEohDh+AGzS5S7hG6pC+6/TBsEj4CB6zoQ/7qVMUsDOI
	 UiHKzW0O87PxKf8swqd42qyDV8nn/C7cJAzrwhPX0cVgiGVbzT/XL09JEHvYVH+6A1AK+
	 W9fWyD4ZV/X68iLh/9YMCCOphtDaLDiOFrw6/FZP2BhOKLXR+DKArDK6lYsQFwGiEPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nawngHvC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g2ljT1Mj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 528F6606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:40:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 528F6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nawngHvC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g2ljT1Mj
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BD3t3806033
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:40:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ci7+M5aTpROlFwGQESKZa+Ktun4XFmJEwQaWBH1bYuQ=; b=nawngHvC/4aKxAe7
	gW7ZGwVrBLwLJwz1QzgNwyQK9iu+VbjCIYG91IF5yscqlWiyMiPp6GDp9alkLPDT
	H4tnwrv6b0WNJgE4SdHS0GIHM+7si5M6d4vbeNTDCJrrS0LRAWHFkuwWRRBizzdp
	jZe/WmBG/ptHLMICKxOWE/3m5qB5yKYMCx8UdplKT23uWzlvhd2JQXM8CPkq3qkv
	VV7ya/tCNTAtddxODl6tY1KWtFxHSWOi1wsRdqLdVc7pxs1sm5DarCMdDq3osoVj
	sULded6Ht5kjByPYPN0C859i8VSmRqMu3QO5n8SYaAZp5JKHuqo6RGTsojskiVrl
	Ch6O0g==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs1v86-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:40:49 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-530cd3dff25so2626751cf.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 01:40:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797414049; x=1798018849; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ci7+M5aTpROlFwGQESKZa+Ktun4XFmJEwQaWBH1bYuQ=;
        b=g2ljT1MjaUSeVwdHPrfBVfEPsSc0DtvbAzA3qcmUl8ePox+yvC2jp6QNOaizdAu9il
         3NOXp2kZmt4M9h8vRmIHL9St550KK0+lgGf4mEWQiwaqlx3djTXDlfRxpY085mw6oOzB
         66VWACLpa47b31MbsgTuCTzNquMAb4Pxgl5ByX5iyyoqibhaQLhpRhffbxnI0+5xziwj
         5cFarBiGsY5YHEciHKp/T/bS0+yjRXgWGBz5qVkJCYFZIPnux3txAqjskyTjCwLa61yb
         ua07nL/Tdu/QbLSGPFazlaD0WB4uFsjuVB/hym5KFF3xuX7zCrZEzhUxFXx+acyzeiKg
         vh7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414049; x=1798018849;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ci7+M5aTpROlFwGQESKZa+Ktun4XFmJEwQaWBH1bYuQ=;
        b=UIuTmuNd1gvCoA1Awd9OeveIC2EGq0k91+xvxddUyf1StNBZ1mmi6hIdJG1gDFtsZa
         EDIt0cVu31JX22RxnD6mi/7Gj9Fqsnqnyq2OqqyTi8o03ZS+72EIVOqz3yg7uAq00ty9
         heSJGocn/o6UC/hatAizY62TAiT9a+o86ksRYN2+j0HPhYYonYRh990FAk8kOaWkTAY+
         GvFEy1TocooamhZiIAlElbiq7VeWiZ+7YR0qDLSn5ArFEy4j36u/C7Yigc4ZJh9tooBZ
         PMS+xj1G2HaEXY55+B8f7qx04exDuXq7+SsYBO2SDvhSRKpza1l5BsvfmObZyBYxNal9
         ydgA==
X-Gm-Message-State: AB4q+uGeBfq6Vn/qqqRFSAeutqbMqgKA7gPyfSZIIjmvAW7MstaQe4+f
	6maNqwmD8pZacmJK4lz4QgozHKhUrKACWxKjv3sXomghl9sjcS1KE0u2pFHj0T3uuqnjpI8cc6z
	1nKptL52TCz1iqcyXSQQWpAwf68tfMMCDWyU3RooJzXcnK7L65fGQXZAZeW448MLtAR3S
X-Gm-Gg: AZFdTZfPTw+vznkZlzUwJSf4vb/q0oN0FCTE9rXiFi7aM/texOk4uJEiUaQ0NbLMnND
	LyUMXnPbQZiBG8pf3T/pt7e47ideWeIaEn6sdy2UVSNfmzDQFBVHENpBzXXl6GQ6BnhdQsro/LP
	1wmDmcVi4DAPHofA0WnggH+mW/Vu9vmP27NCmfCVvi4Tt/i7u/kTRlNEYXKArPOmYKE4VCERRCa
	QGCZY+j49twnfgkVf6ovOW0JL+rWXgWopDvB94DLdyUOup8Y8M3xs0B9bszc62XHI7hyORW5sjX
	fL7OFG1iKeks4Edqw7UvegNzxLmSHCx6fANYwXUDJshNpZbCCWGsvAhcJ4gZAbz+WxJDZLjQuLD
	iMKK+FUrSBescUi0QJgJ2xTk8n94jmFOZf7+qz1RrhEdlqzmgWP1nookL/QhoFNydE2Ls3iKJRw
	c0mef8IA==
X-Received: by 2002:a05:622a:5c1a:b0:560:370d:1426 with SMTP id d75a77b69052e-5603dd99193mr53206101cf.3.1797414048750;
        Wed, 16 Dec 2026 01:40:48 -0800 (PST)
X-Received: by 2002:a05:622a:5c1a:b0:560:370d:1426 with SMTP id d75a77b69052e-5603dd99193mr53205711cf.3.1797414048297;
        Wed, 16 Dec 2026 01:40:48 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf3ccsm61949066b.56.2026.12.16.01.40.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:40:47 -0800 (PST)
Message-ID: <6a18012b-2c5e-40cc-925e-8c1a4033f0b2@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:40:45 +0100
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
Subject: Re: [PATCH v3 14/18] phy: qcom-ipq806x-usb: support the MSM8974 SS
 PHY parameters
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
 <20261216-msm8974-usb3-v3-14-22f424155c58@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-14-22f424155c58@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b225ca1 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=WzxZcAFpmhQLZZog9dIA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: wf0S6TesDEoJyrHHrN1DGkCbK_lWe4TW
X-Proofpoint-GUID: wf0S6TesDEoJyrHHrN1DGkCbK_lWe4TW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfXytXIdLQhJX84
 RghwXvHjJsL8hcE6Ul6cbJGRuSkwHiwOPaSXNlZNPH8khW1Kd42Dpk778t+AR4VRt7U+ge+UHa/
 HNn2c64ObMVIJP+6fyxL93jsrHTPHEU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfXzS0/eN56RVwA
 6DsUkca0MbSszgr+7zAKjZhfloF+f9Jb+CjoL4qnDFaq4Ztd6gpVa+8uuXOS7sa3yR5PSylfX2y
 TxBWP4Ur06X9RNJQIPnmLhLS2/1ZN5I+43gf21eM/jcrRQqKv6T2smuY8aQ1urBr7+YvZhtnm1z
 0yBaENMkHwrlGfe/ByGrrLymA2MX9YhuS6XCsw9q6xFKe1efwYcLakzcIZHFffhKfj2rWJbeB/x
 viv0//uf5gBubhKttlYM2OrhGNQUzPfmfdgbkEI4Fi6nF5e4Im6Aj8gPGzINxsl6pGts4EePJS2
 qgj0JdbLLUWNKECCjnB4RlbxjFlTX0UN46Pgpj4J0W3JYe4KhdoY+KxGIwdqMqy3BDZa3J85FRB
 BaqdSG8ojumI4VaB8nOOa6Bv7AqtyGtkemvXtgJoqySP/kFF20Lx4zlM/TnKEpgHD4Xc/wPayJh
 gvgNQ5gBnpkcQNpJPWg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160038

On 12/16/26 1:26 AM, Dmitry Baryshkov wrote:
> For the MSM8974 SS PHY the vendor kernel programs analog parameters
> different from those used for IPQ806x: a TX amplitude and full swing of
> 127 instead of 110, LOS_BIAS set to 5, while TX_DEEMPH_6DB and
> LOS_LEVEL are kept at their power-on values.
> 
> Move the SoC-specific values to the platform data and add the MSM8974
> compatible.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
