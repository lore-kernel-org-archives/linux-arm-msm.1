Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563586;
	b=hdN3rkguMGtfSanj36aDeJ4whYwdAkaz9wwJI6Z0v6OaedJF2S9SAU3v35kcsQwdRkqg
	 E+BpbKn/8Hc2o2+rAHDafPwjw3B6ycmmT4iv9rT0RhOew9jYe/Awu7+ewniau5KxYpRcr
	 kKydeyvPNENWD0xRq3uTQAptxTCz3friyHid7YG+2/y6uEw44YYsABA0Xq7fMQmyHBN/z
	 e+eZ1Wz8M8KKGGlJpSJ7FQuFqlbjFijSVdbUWnlP7fjmWcYvhLogREykxM71gYiHehgBA
	 miO+ZaIk7pXsdJ2x6ffftmpT4JWOQmwEIiVFvkNHjFQALi6T2qNaXpnoBW2CDsMa3+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563586;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0dRs0di3tCfETKBIb2J6cFUoaWB3QRhcYHtdL7z+sGs=;
	b=BZH9V4U8dl2NNT+I5/VfQL54W4RLOppcydm2x8Vg2J6fmO57cz2KIRBY2UIROLsWZtDx
	 zKkYf16MTx81gM8h8Wj/OtBjP7MegCxSOfPPACog80uHUTShWmcCUFGNGpKAD0EEIGDAh
	 /ENF/Bncft1ZMKEZYOmNkUieeSOLd0c9AWnlZ8d6Z/vwU+iFh31+5j8cjsbFGbbqCVl4X
	 2a9EMSaG0aoB8rZzmyoIyDT0lxUwvA57nnEzWjFV1NSzm/l9LU8Ojqheh+LGEI0Kpd9Xx
	 /p/GYI9lj550KIrrnC1KCPhKXlYqoAR6OsvgsnmXpHma53bv89GI++L6zYfcihw9fkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hZlzRiGt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S3muagly;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF729606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:13:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF729606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hZlzRiGt;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S3muagly
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHNtvRr3642991
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:13:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=0dRs0di3tCfETKBIb2J6cFUo
	aWB3QRhcYHtdL7z+sGs=; b=hZlzRiGtKb0RermkZu50v6kmXXFCkkEA1ZCzxyAl
	phEKXXkCAerBrZxI49bxi6DbZh+yg568O9f3AgmifA7IJgA7SUI4mX+hVYKR8m3A
	BNrfEea1eOWxsMbfwRXrhipxjoZieaf2DFZGhfIUHpa+Vxa7LMjk1AsGbmV5IF4a
	L5S3Cj84h7xT/SBOPackDcWYA2esqpj8rYwH6OPYLlG+zt3sSNB0CLWnVJ3YtwHu
	FuRfhMgUUqXvZvDSmaczlGUljAZ9wfd7WJflGsV3A2b1nqexLVBVFQAjg7uIsD3A
	jkb242unP+GU2i27NmjB3xPZRxEPadM/RLE/cmGrTJNk1Q==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7h9hpw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:13:04 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921161ab1a2so5772906d6.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 19:13:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797563584; x=1798168384; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0dRs0di3tCfETKBIb2J6cFUoaWB3QRhcYHtdL7z+sGs=;
        b=S3muaglyLOjezTuDYMDQeL2hxbBFPr+b2qpKtkvT2YuZyYCwrYRCJ92grOzV/pFbIE
         XzjKhVaiCgIibAUlu7LiYMqrqS2XRxiewvgpKEZ50oXcFpaPIeeWbXNZ3/JL0PkPuO0Y
         luqFbwHO62EOPuli6cK7AZQYLdfQoPC36jBbABeSiTEfcx1Al7+6BH1CWvsmc3p/Adqc
         uevnVOnzatU56Wn+/Le3fbJlXuhqARdQZUNWJEvv7XDP04JjPKS/RR9ce1Jg3bK8LhIF
         e73HbkOVuZWs4z1wzoBoLW/ate141OrMCii9HkZGea2Qaw5vdc1fclK3Y6zcPCQiNEto
         lV8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797563584; x=1798168384;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0dRs0di3tCfETKBIb2J6cFUoaWB3QRhcYHtdL7z+sGs=;
        b=v2TREcwRF+zEgdiZ/Hg9aX+Z3pCjWxkBNBLlSYUFtTRSKhcCO7kU/RQqwauh4d8hyV
         jp7CfNWKTHuWDeyMO5dS20Mm98Kt+canHAo39rCFvsOGpU8AYtMNSqMd0Kj2hUwlqudk
         zKi/j9jrx3f59o2NMX9dsYftmiiiLVJUwVMUpJyjJCsCKc3VU+gNGISehTkj3k1igxYa
         +tvyoFDr+tp8s6tQarxk5hlbu3fpga6KkUooreKXsTv2/C8vNmIroL9M1Q++V7tTRTiN
         cH3t2Ygm04gdUaop9a3tgoB1Hu9wLWVNJYahweTLj29AnDP6DuU6y95tcvyLw3ZgHzQZ
         PGRw==
X-Forwarded-Encrypted: i=1; AL+hErGir95ZAZlJVsX8IWDOfJtpyhg3RKDUYwFTgsz5lDUFTg3K1KUd6kCxG6lPhq3abmPZS4Wpkpe8oUDPvr4b@vger.kernel.org
X-Gm-Message-State: AB4q+uGXJuFDDP4QA10VGVsoDsHAkDZmvckkiRwLvR8YZCN6TnjrJXBV
	dzYFCei9bvbXFXv7FGFREGhQ34kEvnWcwnn6UOfKfOiWAbKDTPeVVGa/hCfac20zE62VCvpRNdi
	bOe6YDP/LjYHmdJ1m2KRH47n1mGCXEojIo+RfJy5QejyU+6bQSEpjQVAYnESJWRGZ3Q4a
X-Gm-Gg: AZFdTZcpWq2F6S6Es8sTchUqC6jsc20LHeaphCm9RiL9Owfid51ag1mRWfn7Xu8xW5s
	2pshbvbSDzBNpVO4wcXHIAEq/XdDIdnuezJWLNvQ6ty9zcZJM1KmAVx7xNXYCH3h13jDtfS/6Dp
	wMDpAdbe80p345kp9MWYxeUfAvKRK5CW858KxxwNLIxH4fVY3jkg6iJHXDgK3ltacbw/3OREIJU
	LuKiFJS/JGIj9Bv1OZqQfg3dTrWryg94CVeD16/2+gG7Iie8Xye14iFSfiqznWR6W7tyBrrCvtP
	uqDNsSItkWRegDQvZfWd4pVcxetBsJZ1jfsrra88/4otfXM/VxXcbrE6eO9tTn3jnlQw5wcBId+
	1bK5tLoUZgfmaqzZtw9fRlkS9xZtHK9Yr60cSe5wjLvgsrcPUQ2ahJrsyv5JeNE0MyX4D0uCo6V
	Stg1HU2rabWNJdjaKr2AJGMBm5MMHdO0/4I1/UiJqMCMPpe137cwcbnTqLz32I64m7qknjS6ms
X-Received: by 2002:a05:6214:76a:b0:923:d391:e113 with SMTP id 6a1803df08f44-924535db3bdmr74106666d6.26.1797563584039;
        Thu, 17 Dec 2026 19:13:04 -0800 (PST)
X-Received: by 2002:a05:6214:76a:b0:923:d391:e113 with SMTP id 6a1803df08f44-924535db3bdmr74106276d6.26.1797563583495;
        Thu, 17 Dec 2026 19:13:03 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54d8b541dsm1418643e87.71.2026.12.17.19.13.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:13:01 -0800 (PST)
Date: Fri, 18 Dec 2026 05:12:59 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev
Subject: Re: [PATCH v3 2/7] regulator: qcom-lcdb: limit short-circuit
 restarts to ten per second
Message-ID: <w6aipi2y6uyyzkzv6dpzcqxkzypzren6kjn6vnsrfwiniah6pj@zmleuauhcgjx>
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
 <20261217-sm8150-display-card-v3-2-19c16f1f2afe@oss.qualcomm.com>
 <e20b1fcc-5ad3-488e-a1d0-0db0a8034130@sirena.org.uk>
 <4hfjpprl4k632op5y3lr2qoykkqdyialfcg5qq4dqh26xdz4is@u5wllvvcqw2v>
 <aySi-B5VE4TuSU1M@umbar.lan>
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
In-Reply-To: <aySi-B5VE4TuSU1M@umbar.lan>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxMiBTYWx0ZWRfX0npCqOifYvek
 8nLOVXkPcqAxW71eHRNJ+5LJCjraUhTNFjAfr5Ir9nC3H9v+KR0rW0DvzfACnm5vx4wLqyToHTF
 lrP9uqE7TMHrdEGB7s+oUQWEEF8PqBGTJldxMNyzB8d0oXAeAF+CxGAapnBwtnPy8t7t/Ku+JFG
 S6m4zSI0vJ+tyOWNca/bUhAfJWzu5AHvXxICuIWDz2E82VXBFz/FuNPWHwL5rpjCjtrmAnG7sR0
 gcrnQ6GqMqn7/MdQRnuknAnrwWpCfspTS+7BvPDpX3dMQGFrQ8l0+iC3DKTuzjkaDL9p7/VCdyD
 R7/cb/mf6R0DklqLMmbPCGXW8ANCBsFk7BMtMl+wjOhsFX80qMZxNNERkhmHhShUuu3fZ/hQyA3
 U4RxbT96TtrN2Y6wzepX231G0iVnHuSlf/lwZCCPwgaSwJbf1uPtP/61cFNwpSvP4Vap4M9Zawb
 GdreF2Ff6+/TrUhXETg==
X-Proofpoint-ORIG-GUID: b7TAe-eMU-89MjStk_F4THCo34l46eZD
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b24a4c0 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=WaJMy8BZJBJIDuFmuO0A:9
 a=CjuIK1q_8ugA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxMiBTYWx0ZWRfX2TaZUXR1WRvR
 UsuNRIUeVVkx8MVSXPKytUeF9X3dO12a3/bQVmK8y+ApMwZgaAmwRdw1LyVkYDZWTLAkm2oeXvH
 1P2YghCmhcQcpFQlnyMuKau1E2y3v1Q=
X-Proofpoint-GUID: b7TAe-eMU-89MjStk_F4THCo34l46eZD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180012

On Fri, Dec 18, 2026 at 05:05:33AM +0200, Dmitry Baryshkov wrote:
> On Fri, Dec 18, 2026 at 05:03:53AM +0200, Dmitry Baryshkov wrote:
> > On Thu, Dec 17, 2026 at 12:51:39PM +0000, Mark Brown wrote:
> > > On Thu, Dec 17, 2026 at 12:08:58PM +0200, Dmitry Baryshkov wrote:
> > > > The short-circuit handler is meant to restart the module up to ten
> > > > times within a second and keep the outputs off after that. However the
> > > > window start is moved to the time of every fault, so the handler only
> > > > looks at the gap since the previous fault: occasional faults coming
> > > > less than a second apart, e.g. one every 0.8s, never reset the counter
> > > > and eventually turn the outputs off for good. On top of that the limit
> > > > is checked with a '>' before the counter is incremented, allowing
> > > > eleven restarts.
> > > > 
> > > > Start the window at the first fault only and stop at ten restarts.
> > > 
> > > This looks like a random fix that's mixed in with this series for some
> > > reason, is there a dependency I'm missing?
> > 
> > Sorry for the confusion. The LCDB is used by this panel and it was a
> > part of the series. You merged the version from v2, but later I checked
> > the Sashiko comment and implemented the fix. I have been testing it with
> > this panel, so for me it was easier to post it as a part of the series.
> > If you prefer, I can send it separately.
> 
> And FWIW note that Sashiko has flagged an issue in the fixup, so I'd
> need to send another iteration.

... Or not

-- 
With best wishes
Dmitry
