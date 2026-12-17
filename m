Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535275;
	b=bQr3PoBCzWEDxvUgIigdOVHlr/A7jM0gsJ5LPjynP/vuE0DzOEBzVRDiqnuX2JAIi+Wo
	 Cwm2c22GChMdZlJU2CHUJpyW4uinT8IJQVZKSErLz+KODABswLtgtK/eGQE8avF/6/O8w
	 Hjb2rJWsn9cc+5ZIPEtfq0NOSmO0K9OZWtC64GF4bzb8TjWWl5ZFzmVX38mV9j4axGlJT
	 vRARJmngmpszoHKY9Qc/UOYftNUiwv0cb4gm40ZZoBIUoBMabvgmNI9aq9fiH0mO0HuiU
	 7RsEZk5f+RTnxQU4tUtyZxV2GaXFQVLvG+I1/gWPHeS+X7Xle3ZRHMcZ2BMfvaukn1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535275;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qmU0v4F+motVK3EzA+XCKnCyyP5bbzxx2B4R6aPa1MM=;
	b=VdaCX0y/B0A5UOOwfi333tTSB5ztWv3cGgFe518KdimfnQ23IjqzDx6dVGItiqMpiPAk
	 RkMYRp3DvBvTbRwW7LKbcbDxsE8aQo5q4h/WEdpJW5wrATEH4miDgN7W3a9ci1Jt1YjsB
	 7BWuUOKkAs4cQBz7N4IPfiSCyi5XiQ4385u6kQnXE+FBtkDfbmK0QK+1WCu0ZT1WJwwZV
	 HRp6t+FiK1JVKmuWQdxDezrYrH2e+ywthvnQi5JONUE8SduYf77redut1NMqI9eUDNeRg
	 L3Y0kk9nzh4aF/PRUAbEHlH4UMbWC3mK1frZwhXjJTKROAhwt2x+c02GWsjkeH2j7Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=itJNFXCS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ACtGl/sp";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 137FA606A339
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 19:21:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 137FA606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=itJNFXCS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ACtGl/sp
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8P3K3696416
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 19:21:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=qmU0v4F+motVK3EzA+XCKnCy
	yP5bbzxx2B4R6aPa1MM=; b=itJNFXCSnMBJ03NRaUNq/3k//b3604y8YnuX5C7P
	p+cLNgZne54fe3vOr22Th1INKP+tMqXdj6aR9FnZRqmBJ8DCsnCFQuVy2jpJRfqU
	HEXwQ977ad0YSgQnskQp1LKpU0oIdsE12B1M+0RgSyZ2FXyFrVloCPgdrUZtFZHy
	fe4ErlgzqYToyN1eaLWwZTGZ8oWIJxAaH2hjVckrtOLGbjuLuXPsjnn2Dq1dEaMJ
	bScJSYUDTIAiMT7ygAUezKaPI9KzW3DteZTz1xu1CTMw00mc0Iqb86B5sFRsAGMc
	Z6Dd6Y/zYqVrJZI0MThkIfQsEr1cUaHk6dlMtgbOe1///Q==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhjwsa53-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 19:21:11 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f26dd2165so324416185a.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 11:21:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797535270; x=1798140070; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qmU0v4F+motVK3EzA+XCKnCyyP5bbzxx2B4R6aPa1MM=;
        b=ACtGl/sp3KyLcPlasH1eGTAJ1zj84Q4Gb0nWF8NMaddLB6TMYvR4/VI0qwNwQKuUiC
         BYSvOIHGxRSaEz84a/LhzsQq7O0HUuDbt3sPNimQdWdkrZvHvkLZQWr/FdrtLVU2NYnp
         aLHj1d1XJ8JUpP5oVD3spd3c17n1VVSLFlmHD5KrmZi3Y+2JVYpoFt7BQiZaOIc86DPq
         x2ug7fcL31YjYBlTCpdRZgyqfK8FDI728RROuezdvu51YAik0H168yOgjg55KA88vRRi
         iNl/NUAJrYozfy177ZiuaKu75yHA/ZB/3wmkH0UWVW0RpDeP+XiwabVDboGBwHY/npB0
         STpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535270; x=1798140070;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qmU0v4F+motVK3EzA+XCKnCyyP5bbzxx2B4R6aPa1MM=;
        b=nI/xUB3fspk4JepAWUl7J6kQGTQoqVSQSMgjj+v4EgQ892t+sTIug6is6Svim4YgXU
         Cwfry5UloEfcqhNzAIUHHr8Um4PYEL2zvx2wLPRVis5FCOA/SoHbdAguYdBdpIavZkN7
         mLWMIZO1wdbe2mI026xVdwaj7Dhw6qu5Mh8unkpeGLYwmr4GNbnBaptenF/g++0GVU+m
         l+PD8bqvYe5EXoVkJHosKO+X96wzKVbQ0AehIo1zjMds5t1dONQKKkKhHLrg7evH5KHN
         +tTWxEQpdOsqT7+ivLO0TsSxF9hOeInP9jcKAzlP4GCTdmhON7pg5Erv5DglR1XYnAHd
         AWZg==
X-Forwarded-Encrypted: i=1; AL+hErH040870pD0uCvAcno2SvoQJnVnmf0VoWytXJN8S7QcLGPmVNf2tm2cJs9qFXf1xvtnlSLCQLn9xBui0OJ5@vger.kernel.org
X-Gm-Message-State: AB4q+uFNmM17Mi2rPRvIoacSdDrxcxVXwt9oWSPdM2hYkqy+qccJ0Km5
	WtFz6N2GyE5Jd6WrLSIKuemCKRBeP8TNTTaFP28hj82FJCLGuPw+hsFYkH+dKv5ZMLQe/fnweni
	jMrPt+4A2TSKmgcPpxUr5NWZHd/rvXiJqXCUSggHdEhFlAqAaH+Z9TGaV+9M0sWc3jZiM
X-Gm-Gg: AZFdTZf17vHTBh+MfUxt5HU1SrOvQEOG3PtYDZmyYa4CKdL/VSmVILgTUNz/d9UPE/8
	IdB37ZoAKr3bEn4pVPvV7URN050kS1iEcNEi7ms0ZopfxqWjucQb2+HkGwdiPX8+ELPlT4VUDo2
	hkl1sG8kHNfJf/v5P5x3dRotpzNxEO1ih/qivHQjETCoXUW1z80qbu1UYP6Pov248ZxBE7TrWoO
	tCFUSBwbgOl6DmEQnGRw66/79ahK6O0WF2thfe7L6uFQTmJysirxbz6fTFqZ4ISOv6Pju039srr
	xH4gE27n8U0kNbZFbg7V05F2W3nYSy0I2KJpMSxkR/WZDNduhU+E40iYEVYWSJM6z+ylFt4Pq2F
	JqjDGWig9WzxAmHvZwJDlAhPCTQPnvxxrl4QiSJKTKte035ribROdRkRHISV5I5Nej5N1W5FV21
	giiRLKOGczjk/zdFyrBKgjkO251UA6Lozi8TKvIOp1Tq2slCf/OiPhLzY/kCDLsd5IfpL4Tikw
X-Received: by 2002:a05:620a:2808:b0:94c:9233:ed53 with SMTP id af79cd13be357-94f0f7fbadcmr558695685a.3.1797535270026;
        Thu, 17 Dec 2026 11:21:10 -0800 (PST)
X-Received: by 2002:a05:620a:2808:b0:94c:9233:ed53 with SMTP id af79cd13be357-94f0f7fbadcmr558689885a.3.1797535269465;
        Thu, 17 Dec 2026 11:21:09 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043e108sm1934599e87.77.2026.12.17.11.21.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:21:08 -0800 (PST)
Date: Thu, 17 Dec 2026 21:21:05 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Robert Ijtsma <robertijtsma@gmail.com>
Cc: Bryan O'Donoghue <bod@kernel.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/3] arm64: dts: qcom: sc8180x: add Iris video codec node
Message-ID: <w7sl75ydo6clel76mijfj2dgraru5eldx5cukilpi67p3edc4j@yhp7dshvzuab>
References: <20261207-qcom-iris-sc8180x-v1-0-cea59ec42c95@gmail.com>
 <20261207-qcom-iris-sc8180x-v1-3-cea59ec42c95@gmail.com>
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
In-Reply-To: <20261207-qcom-iris-sc8180x-v1-3-cea59ec42c95@gmail.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NyBTYWx0ZWRfX6OTF92mtM2fO
 hQrGUEcy2MNDXB1bbfC9QQ9FYKfZk6T3jbPXZlqjLRv79jPBWSVzuggsB1QSL+jB75PEG+GFerA
 SVcWe1kxDPz49uWjrpSLeWygsvpba7w=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NyBTYWx0ZWRfX0M+3XWzGhOVG
 H+0qK8kgA5E2p5dXJxOH7wsjyBgWx4juHrkl9A5PpvmlkyOoQ5gWufLcvgFUxLdwA9APFdYPDyo
 E4SeV5QxD+wljIleHUanhfgJhGwsXG/ywPbcik0jVUFQIyqtTf3dqJh6EojnjuttSjacqUoIfEo
 /zmVmHIX2dUhlXSpaGYYkNnbFuxdPrR5k/EFrXFQGK3D64Lel8BeKLAD7fSIXBV2xSWk4TcMjzt
 Fj2apFdZotfc5ElswBVpqq4nkKJQF59Ap0+vP5txREk8Sui84V26e6qLSsRXHVwWyB2dHCMcEdn
 PtzTTr6QMDtfrLMqiekFcFinH8dx9iQ3EQFJn9HgO8rQiZpGX2Y6oNiaM6KU6OAoxIv+yNfCCpA
 fJidh1Y7U4htchGg8ZN+5Mf34eXN6DabkM1ssQV0vjAIwKPAQqEWqp4H5uukzMnHBR+1QYgLh/V
 cSbaGedJDRzG5PCCUoA==
X-Authority-Analysis: v=2.4 cv=JeQpPkKV c=1 sm=1 tr=0 ts=6b243627 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=pGLkceISAAAA:8
 a=5LAVbCyrXFFUw5ozb9MA:9 a=CjuIK1q_8ugA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: Fx9M9l2lXd1wunZET1PWLA_ToM_Zp4M9
X-Proofpoint-ORIG-GUID: Fx9M9l2lXd1wunZET1PWLA_ToM_Zp4M9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 clxscore=1015 spamscore=0 phishscore=0 malwarescore=0 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170077

On Mon, Dec 07, 2026 at 07:58:49PM +0100, Robert Ijtsma wrote:
> Add the Iris 1 (VPU 1.0) video encode/decode accelerator node at
> 0x0aa00000 on SC8180X, wired to videocc, gcc, rpmhpd (MX and MMCX OPP
> table spanning 200..533 MHz), interconnects, and apps_smmu (SIDs 0x2300
> and 0x2340).
> 
> Leave the node disabled by default so board device trees can supply
> their board-specific PIL memory-region and signed firmware-name.
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---
>  arch/arm64/boot/dts/qcom/sc8180x.dtsi | 86 +++++++++++++++++++++++++++++++++++
>  1 file changed, 86 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> index a85e3211958d..7d18b430fb5f 100644
> --- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> @@ -2943,6 +2943,92 @@ usb_sec_dwc3_ss: endpoint {
>  			};
>  		};
>  
> +		iris: video-codec@aa00000 {
> +			compatible = "qcom,sc8180x-iris", "qcom,sm8150-iris";
> +			reg = <0 0x0aa00000 0 0x100000>;

0x0 instead of just 0. The rest LGTM (modulo what Konrad wrote).

> +			interrupts = <GIC_SPI 174 IRQ_TYPE_LEVEL_HIGH>;
> +

-- 
With best wishes
Dmitry
