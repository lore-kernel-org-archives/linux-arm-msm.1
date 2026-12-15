Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341865;
	b=FHw6I+7PJQ4lKvK1sVXHp4FUflN7JwO8Z+wi8qFCTsIbaQkecnGQWzlPl0j1fNx5dsAV
	 nxIJqZeyBMhsxG2e+R/ygDjAdDEZ/ovWXcKMZZFtX2qF3sALsHULQRRnTYED3yPoRplE6
	 kOCsj65Tc0BtSWTdO3XWr52gRv4f5XUO5Lb5VRwLOLzxpzoHsVC1UVSNdjeXulyBiLOM/
	 nPpwvi5TqjvLbyP3Yz9xqopoAR7UMODzw01Vqyo/oFnjKw+fqTIHktCN95s1OczIRdzDB
	 reGJvD5MEHcj/TTYa6IELEKtJLCOTEeTvCOdpUrBi2/9a+aa1l1/QLGMFIp/qaGfQ9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341865;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HUrIrS02tOScvxE5hfe4cwfo0xl4WD2Zojkl2JRC7es=;
	b=rSu6n44NHh6tYRqshUz9EdJxuu2HzvFRGnK6VPSXSuWkhTHB+g6QzEkICSKTf8GOnr0J
	 vVuEEqQQMARV8+BojqOvx5Owl+z4WReef4acfZNnatDd8PLAQUd4Ft5VoRGY6ZBWgdvLz
	 tWFEqiZDJVzgkkqjD7SNQQgzazZUWXY8yM7waX+TdVfwzz2CoNpzOWuMfxw1/S+tX/rEX
	 5+5TqHxnhHt5y4X7fJPj8CZAxIuPS03HIMh/MpzVOrySWspz3GwLnEZk1JG2/JE8tJ4kr
	 dS9l5P0n5b72yNwuTjK2oNtgCNxyvlfyd1gWqRPoaB0ZiVGkk1+MZnJUn5gpmt6mSig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HNQkoi+n;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rw19pGc7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33BAB606A32F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:37:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33BAB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HNQkoi+n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rw19pGc7
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1So4351306
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:37:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=HUrIrS02tOScvxE5hfe4cwfo
	0xl4WD2Zojkl2JRC7es=; b=HNQkoi+nNOA/XQwsqNxRMEREM+zyonJwmDXiUu6b
	dWJ0g7jhj8BbXNmjj7b4j/5IwRPlnZ89MVXzE3SL70KPsB0mRZEejFaRVglbuqYu
	WUdq2SDj62WqqZqG1IKZ6VhQ+EPdD+9eb1f3DG62Dv+dQEQ41KfxQmRoGu1O1tLO
	rBnIkqM/iw1PIKRJJjk1p8rrKbyQEK+QMtDhvGL2ZcqApUAXG3o5gskkebwfeAHA
	eO+56Sybq3nFMQefe3gRlE2YSOpTGLKqwd4nalcFZGUpvViJQNuJMW/U+ZdKKDKs
	a4ByoSGXoqPK3HipBY29CVH0ZHpP26CDIGIhLVq7xJ8qmA==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gum5x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:37:43 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99e0e774882so478782241.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 05:37:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341862; x=1797946662; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HUrIrS02tOScvxE5hfe4cwfo0xl4WD2Zojkl2JRC7es=;
        b=Rw19pGc7SbtGEtyd4N8SXUyxzwlEMoF9XepEv+Q8LYYRxI1sKhngwVsqbjHW+MfZFw
         tNiNRqtXbLu9b2d8ky92daXQNRO+HsaVm22JgqV1n1mI4E5vYgNyFhPn9Xy+5irtUNVm
         sNYjGDKVjUSDWW6YRzjTZHc8rBQwkHCDmjwtnIARjGoPLMMP0PLY3uSi1+EmefVucuOB
         6QzXD2qnULhna3OIRYIa28swEGF+zW8S9OWas0NM3S79+8FywpVy6oc9UYU16I/dLNbQ
         lxW6rKWG4sktGwj+8JwZpTbKpRD3bl0D2BTq3+7axdCZIwqvzU/oEjcNdx0u1Ju2mhRH
         3RPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341862; x=1797946662;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HUrIrS02tOScvxE5hfe4cwfo0xl4WD2Zojkl2JRC7es=;
        b=xJELdsGcz8n1LCo7WwDP9icYWg/Rv3R7T1nXrNuvoIA2xFE7ZA6zL8GzYgPVlVoyCl
         qlacUjk+fzXe7rxugJNLa1MpK53ZoNH3DaOgJ83n4X9DpXqDBTIcy/erciHyWQTigiQp
         1t55CUs4DOR26NKd+PgbrZE0BeK37TLmoMRdt9USLuYEcMcbssd7A3Sdq8lEMWPaBgoR
         eVZXZobpQ5ZdLy3ddtadiFZY0v1UcpwnAT6QDYp9QUpNlibfzbJcLUGrrI900wEvxPLw
         c/M7xFnUpg83wvDBAS1yKR1BeaUaMMb1Tg+ObDFltOziVlxdFzGSfaK0XJpPfiv2eq65
         3O/A==
X-Forwarded-Encrypted: i=1; AL+hErGe7qw7AZx6i1uhXUAMlRJUdhyf6p3jDZ+m6Ay2VNGI36/LpfGSodlFzcAMwSLl43E8VkYJcuMUFTtaLLHk@vger.kernel.org
X-Gm-Message-State: AB4q+uGLqxmcKnetRgLe5excOvfGZ86RyroBwAOQKIvHZfpkahOOtAVT
	nMHx4nBYi4jhqBMZGv2yecKCJtO8+wk4VtV1IW27GgfmGpTAwREXmG+an9GlBctkpAc+NRXQFrX
	OF0BaS3pn4rcLRw4zsCkXunYEOKKzW7DIjvk7Ey8P0G7OAwvT4+TBi5xDWv+8rNGc1K6u
X-Gm-Gg: AZFdTZeYPesbXkaabQQsJ2c5sLrJunpBixakzL5iLSI2hGyZ7NAHlc4nRivAmVcekIb
	YPQ4PjTCWmI0zLTTMsXv/H1ESgiFDTEVOsGGaHuBKDWwlibkE0w3Y8uvxBOFIkbZCwOJo//Is4d
	pEWmrBlF/iD3ut+pJ8Tj6Or2Mmo0Ebh4VNjJ+megmzA17uVDBPpgIMfj/a3ejjC+nao6tVHMPpA
	VNRQ3lINsJjl85h+qNYrLfU6DWtEtrWxcqaZV/Os3abvGf6cuO6Hi5U4FJ/+/Xc5JadsYKyQ7lM
	vkIfKKOIm0ATKfiOKqXhQlWgF43nFXhtT+OUrJWDf5ixNa4KczqcRALb8zqTWKaPhUzQnWnMUnu
	UJyFsFRAk7D4+yLSDoUVjXSbe4wb9Q/o3sYxd82vQOLzketXGyW6W78eZ8N1os9EUXWJqIocS
X-Received: by 2002:a05:6102:f82:b0:7db:d7c:d5ec with SMTP id ada2fe7eead31-7dbbf32dcfdmr740744137.19.1797341862073;
        Tue, 15 Dec 2026 05:37:42 -0800 (PST)
X-Received: by 2002:a05:6102:f82:b0:7db:d7c:d5ec with SMTP id ada2fe7eead31-7dbbf32dcfdmr740722137.19.1797341861411;
        Tue, 15 Dec 2026 05:37:41 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f295914sm3465323f8f.53.2026.12.15.05.37.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:37:40 -0800 (PST)
Date: Tue, 15 Dec 2026 15:37:38 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Jonathan Marek <jonathan@marek.ca>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Satya Priya Kakitapalli <quic_skakitap@quicinc.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH RFT v2] clk: qcom: clk-alpha-pll: Fix the rate of Zonda
 PLLs with a negative alpha
Message-ID: <reml5cnvvv7c7hqmrogsz3g7nwkskchy6lmawrsjgyfv3oor4f@oetxgyoj4a3o>
References: <20261207-clk-qcom-zonda-signed-alpha-v2-1-79b8bc894007@oss.qualcomm.com>
 <621aac6f-eb74-461b-afe3-092950b4617d@oss.qualcomm.com>
 <wznsbx5rpqyidsnfespfkhrbmwcgu2jdrfqskathrlx66dkunl@m5kducjqfpg6>
 <54166774-d513-4bc3-8984-725ef02986fe@oss.qualcomm.com>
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
In-Reply-To: <54166774-d513-4bc3-8984-725ef02986fe@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NCBTYWx0ZWRfX6u6lAUzTGOLZ
 BHc3NFiyBi3OJC3Sdk2l3JGJ9qQY+ieN2gf+TXlUZ1lSOt6n4D403tvy8GX/lGCSh7TwvhoqY7i
 vDPDD5mvywM8fbmzDOiSPpZ2FHAow6Q=
X-Proofpoint-ORIG-GUID: dMmIXB5p66IvrBFIfgs5vUOt1XEqbZwp
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b2142a7 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=KEG34obdrwROiC0j59cA:9
 a=CjuIK1q_8ugA:10 a=TD8TdBvy0hsOASGTdmB-:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: dMmIXB5p66IvrBFIfgs5vUOt1XEqbZwp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NCBTYWx0ZWRfX2ShEFtSmUdV9
 f4zaFjlZsVzhTj06nGsWXANG/r9D7U2smxiuQEHiODcbG9njPuZ8OfuufYsWzRlZmM0gRKFjv7F
 Iaxm6qATP0WD+1vIShspk6Jl86yJou9ftu8VVBVsefo1RnFhbF1n+iJlxYCZstQUPZxDVCGg7Ah
 AjmVU+XiMp1kOid0cwBQWgDujpAlOVDQbknoMHDd13htk+Lk6uP9Dumcdx97MsGMx+mTKEDZ+Hg
 BeNkaqOnNs4whJzvfQMG7JWXW1vkUbb2TunrKTjbJpGBXcqs71ZevtF9/1WmEcRHnKGo64dIUdb
 c5TLZ8XYLbfwHVy2EtfOPXlvj75hllnbZmwRXGfBHxMX4MpZ5QlVTP/ud1NPaHf4ncntXwtfbmP
 j2rqvkKfix0A9HNXShRWiioavLSqYw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 spamscore=0
 adultscore=0 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150054

On 26-12-15 13:27:26, Konrad Dybcio wrote:
> On 12/14/26 10:47 PM, Abel Vesa wrote:
> > On 26-12-14 15:33:11, Konrad Dybcio wrote:
> >> On 12/7/26 1:12 PM, Abel Vesa wrote:
> >>> The alpha value of the Zonda and Regera PLLs is a signed fraction.
> >>> clk_zonda_pll_set_rate() accounts for that by programming L one higher
> >>> whenever the alpha value has its MSB set, but both PLL types use
> >>> clk_trion_pll_recalc_rate(), which takes the alpha value as unsigned.
> >>> For such a configuration, the rate reported to the clock framework, and
> >>> so to all the children of the PLL, is higher than the actual one by the
> >>> parent rate.
> >>>
> >>> Add a recalc_rate operation for these PLLs that takes the sign of the
> >>> alpha value into account. Use the alpha width of the PLL to find the
> >>> sign bit, so that this also covers the Zonda OLE PLLs with a 28-bit
> >>> alpha value, which share the Zonda ops.
> >>>
> >>> Fixes: f21b6bfecc27 ("clk: qcom: clk-alpha-pll: add support for zonda pll")
> >>> Fixes: 0c31f6a3ab7f ("clk: qcom: clk-alpha-pll: Add support for Regera PLL ops")
> >>> Cc: stable@vger.kernel.org
> >>> Reported-by: Sashiko <sashiko-bot@kernel.org>
> >>> Closes: https://sashiko.dev/#/bug/linux-17339f1f-7afb-40a5-96cd-70361917e0f2
> >>> Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> >>> ---
> >>> Tested on the X1E80100 CRD, which boots without new warnings, but does
> >>> not exercise this change: the registers of gpu_cc_pll0 read as zero
> >>> while the GX domain is off, so its rate is reported as 0 either way.
> >>
> >> You should be able to test that on an x13s if you have one
> >> (camcc pll2)
> > 
> > Already tried.
> > 
> > The OV5675 uses mclk at 19.2 MHz, which comes straight from TCXO.
> > 
> > For camcc pll2 to be used, it would need a different sensor.
> 
> Get crafty ;)
> 
> - F(19200000, P_BI_TCXO, 1, 0, 0),
> + F(19200000, P_CAMCC_PLL2_OUT_EARLY, 10, 1, 5),

Good point.

But that alone keeps pll2 at L = 0x32 and alpha = 0, i.e. 960 MHz, so the
negative alpha path is still not taken. So I moved pll2 to a negative
alpha as well:

-   .l = 0x32,
-   .alpha = 0x0,
+   .l = 0x33,
+   .alpha = 0xc000,   /* -0.25 -> 19.2 MHz * 50.75 = 974.4 MHz */
...
-   F(19200000, P_BI_TCXO, 1, 0, 0),
+   F(19200000, P_CAMCC_PLL2_OUT_EARLY, 7, 4, 29),

On the X13s, next-20261214 plus the above, with qcam running, the
registers read back L = 0x33, ALPHA = 0xc000, and camcc_pll2 is
reported as:

  without this patch: 993600000
  with this patch:    974400000

So without it, the rate is off by exactly the parent rate, as described
in the commit message.

The mclk3 RCG still stays on TCXO though, since the sensor driver never
calls set_rate (19.2 MHz is already the rate it reads back), so pll2
itself never gets enabled. But the recalc is what this patch changes,
and that is exercised either way, since the PLL is configured at probe.

So I'll respin and drop the RFT.

Thanks.
