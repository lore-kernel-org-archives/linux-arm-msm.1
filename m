Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413658;
	b=qUbTH5rKdH3FxqGqqwJG1oyB9eKrFPtVlK9TFeTxMdLKgpngBB4D3qWixziGl4gYwAYy
	 2RBAT4sXYEz77osBI+icVGFtxnrLCNOWeoOvzmfeeNXgdEMdfg8ojrWnuBktxanHOGPdv
	 6A0+g4KIyM06/q31poH7xX3smNjjgtzzGTSO8+zvzvgg2T39AuDYCf+V+iKtnIyZGALxP
	 kA1hnVaFtlSsjAyvSRaRNkggYYRyV6e+JWDJzxG9shiiBwwkLi2m0B588xlZtOLbXRZm9
	 pUIJd314yQ5db4zWHMn0aLhK/vX5aid7zTXsRwX5T+luOaSjxcAEa3BefLkuG0TduLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413658;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=O/f31BjjB/Gy5FhE2beaww5SI6GX2+XXhYLSaRCHxHA=;
	b=frKiGDdgYq/t1QKO8yv9+OoK7D/oQ9/zdng0ErCsY4xExLkf3rs1uU8X6rzOssyNFVV0
	 PZbF+0B9tz8LCmUyxDAq4FHgoT/m0ddipXPIpVVfKiLKwf+VVrCoMZ12BZYcsoOEL/yJ2
	 TPOM+GWe4QvYtLOGwIIBSM45cqRpOUNhVaCGK4ktRTSipiyWXPfQ6DBqzpVJwN+1/t0Rs
	 G2HmRtmaPXc0V2E/PnC4rUMNhfFUPQVGY9yd44oF4qJXFAzQM7p5NUWmYetZMm6dYQ6cc
	 wLL0pXW6dzxrulrkrdAFAnlVWITQIkLZghVeQZEZcEh1rogIXSw7Db+Z5X3QdoXg8pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WC3l1SEK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AqP2EJeA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A45A2606A33A
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:34:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A45A2606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WC3l1SEK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AqP2EJeA
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BCbV1558833
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:34:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O/f31BjjB/Gy5FhE2beaww5SI6GX2+XXhYLSaRCHxHA=; b=WC3l1SEK1LanTKRK
	iHkqVk+f29EGEhIPgm2bl9HYU7XOvcNiSFswfAyoxB3BQz8ZHB7cTmyCXdCNYcZ9
	c+ujOH0djViWUs3UOndyzp30Su5XWOYxlSgXDY1baBNI6VlAT+3atcdvIk9W6Y9m
	qnPlmAJfMbUd5pocDwJWBSnpKo9jI+lRMgc5GOIqsZMx/Z2GlUFqGMFb9GmL1Ddb
	d1fKtootj28gUN9pPKt0bzJXP5aAztFeXdO2PTzgBNaMpCO2l6UDWB6NdTySK1+o
	YHxU9nk5gmYTEouD9GQwV4Q8YJUrImg6MmwCSNZ4HDR3QqJ28UuDOMai2kiD+cmG
	tL7Azg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjhnwx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:34:16 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5602cdecf95so2679611cf.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 01:34:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797413656; x=1798018456; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O/f31BjjB/Gy5FhE2beaww5SI6GX2+XXhYLSaRCHxHA=;
        b=AqP2EJeAJHBXXNNKYuoLYtVneKWSkdjbDDFdjo2Tn6jRmiwU80GwYQZAHFvBjukrpa
         M9RHyW96AsAMu+tU6oHjbR/uJ3aSYY+hpS2RXPCvM2hrEdzLWVgnpuAyvFFQOJU+hxbe
         8wc1T4SBbplHRaxhoe2Mc3bRohr/sNCYziYAp2OzMNOGwio3J3vaD/T4YqeGEa+RAqtc
         mrUShgYA6uYIE5CwV46u9oVbR+o8Ny+8CpqLkkPGISyHpiMnx3fB7+6Ebyk+YRqba5xG
         ipyWL5QFd9/JKsu5GyVJGiTnbw3HBMqF0IEG3yZ45+/iuWrwSGjetwW0OkH+a4F9Lq49
         TaAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413656; x=1798018456;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O/f31BjjB/Gy5FhE2beaww5SI6GX2+XXhYLSaRCHxHA=;
        b=2BWnk4BqSFXdbv6eBqHNbbUTpqdmLjFKshTiAuFX8meYc2lGII0zJWelrjdNPbul3a
         xTw2Ja2U8gykEXp5DQh4C6cZix+ATB2cLe9obz5KX9aQYRsJ0sz3KegsOxkXsLEWFqg6
         R/SZQa+4ONhmaWXepydR2Mt18BZIm/LsBQCzLPqG+Jcnt4JjBb0OJ0K5jGHE62JOVb0f
         C22FIe2QMr0EqT9QT1394ofShSVi1D7fRbm6IoOTJcmNgY7Uz0n7J9K5UV/kwe3F2B7S
         s76uR+h/ZL3VE4QzPG6lnjWlwMbnr+u/ZO6UbcZi3yzXPwpCv2xHwpwzOQEa14sHiLHL
         IDww==
X-Gm-Message-State: AB4q+uFsdpTx2YzZRIAewZzJmFAbPQENCwpEd6IMM6SKrcnOu2Ql9e3z
	yzKLWw5Pf/xPFBJ3dMEmtOAwNH8ibq86lC4OdHsTwP9pKF6jABUvtJ0FcVNL6jes+DVvgeBsb4i
	ymzOYchflEdr6Yb+2/2J/1tSWkG212prqByb2h622FS9Ix9AzjCXbZatq7Vu4ACGa8aX6
X-Gm-Gg: AZFdTZd7DPTh3/ramG0bl1WT29G6DrXZqK4dvgVK7W5X6TmCmn1k9l5qhodX5YwNgNr
	eqhIADuFAaH+0AnJkJh2a+Br0gJ3zC2/m/FTIRc6ssAP7NAeh4LXvstAt3NLlfw1rDqRXMUtRhY
	yjaLlLpeDBCchtn2VbnZ1VzcMjf+idc2jJ/CxeUVPmcJ71VGToiudrUJh7Sv517z8frf3f1V/z6
	Rdn0BTxpzNhI2LVHM346hiKzJDqnYLAwoIgUJAF6nhcNfp7IwSTwXevFx9axeN6vU9Hwcfpdbj4
	vVlDHFuWVqVmiqHSoQhvZ13r/jv7g56j6jaTtITYuav+F8AEYIHn+6rs7tEF2//+MLJIe438ZXC
	TOtxytGFdjTsS7sCd9vLAwFoziFTkwS62zguhLPWeV0mF1VFoQ/y5JbAwF/TAowaQcpT2KUGrNq
	RIU8VcRw==
X-Received: by 2002:a05:622a:1f86:b0:55d:36b1:9291 with SMTP id d75a77b69052e-5603dabc126mr48045681cf.0.1797413655888;
        Wed, 16 Dec 2026 01:34:15 -0800 (PST)
X-Received: by 2002:a05:622a:1f86:b0:55d:36b1:9291 with SMTP id d75a77b69052e-5603dabc126mr48045121cf.0.1797413655346;
        Wed, 16 Dec 2026 01:34:15 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae302sm62511166b.6.2026.12.16.01.34.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:34:14 -0800 (PST)
Message-ID: <15609a59-984a-4557-b512-97bd5463808c@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:34:12 +0100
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
Subject: Re: [PATCH v3 09/18] phy: qcom-ipq806x-usb: power the SS PHY down if
 init fails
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
 <20261216-msm8974-usb3-v3-9-22f424155c58@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-9-22f424155c58@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 7TRGIVH9c0Btw39RObYMkWIPw-0ZxcU5
X-Proofpoint-ORIG-GUID: 7TRGIVH9c0Btw39RObYMkWIPw-0ZxcU5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfXx3dmLloOFtyx
 Eo3yzJiIja7NuRZcbAWYIVCnS6nMw47xx9TZ8mV/uehXqWiYDKXJ0itCKtUpcrYlu/yf4Jb+J+/
 1BA9uWEkDZuZiiXdFIGyiXP3TOaIr0A=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfX7y3X/5W7uaW0
 iw60ftaIW+Zl8OngJcTzDxCwmgpyNCqOZWDHDRhUGfPor68GXjKzStw05YK1N4PK4Q8E5KXtg2B
 o3+5NGx1ToXvPR3Txf5bfXuDdUGirlqvy8BaH5mKdQXXMkLy07Qc4Reiygn3puVpeDSDP2qZGKf
 3mRZAM85W5gYY0t/W0Bqol5Mu2GGdjG0A84S2gQ7gHQP1pMhUQkFtPABhhiF/asEpAjCdHDXI3X
 +fmACOuEe3TSrTJmcmVdXw9WZ48LI565dSpbjG52wZ6Uj6ws9rjw0bvwlI9qLCxC6L8ayCp2aGd
 kyeIDCK94XRGgJ15D7p9ryQ4kzvRGNFSyohWXT/5cKwpRf8ZcdxnGrdTH0mMAufnP7KfnHRY5Ce
 jiiIxZjHjzMVZfXkLgU4BggbFPkTwU53rZb/1fmf1d9yHRbHYmMmxpW+8xvnGbjBF76BXQQ6DkS
 p/0+5vv0OoHqUVDrCNg==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b225b18 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=vKZWMlTZ1RLB5D25sX4A:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160037

On 12/16/26 1:26 AM, Dmitry Baryshkov wrote:
> When accessing the SS PHY control registers times out, the SS PHY init
> returns the error with the PHY enabled and the reference and XO clocks
> still running. The PHY core does not call phy_exit() after a failed
> phy_init(), so the PHY is never put back into the low power state and
> the clocks are never disabled again.
> 
> Run the exit sequence on the error path, powering the PHY down before
> disabling the clocks. Move the exit function before the init one to
> avoid a forward declaration.
> 
> Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
