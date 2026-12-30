Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798606669;
	b=KvmN8dCQGnMxhReRLx4gYDIJrFp4aOpF4ZXw68pTKZLdDpQzNhn4yePTy1xpKirfkvzR
	 l7IacXkvF0Te+wxU4rVcgJu17oY6GS8GF5awKRHYVZHg7cKzfxia+9CwnSPzg9MTvxFLT
	 Lu20/8u/Isn9AZ/l2oSLJkIb7z9eoU6mTjQ9vSCFbauVvJPI7jj81xI2IvcuEHIkBTdEm
	 vFik50XFNGcsTyxUYsBaJU/IJH5f+26NcubkXc7DWm/Qcpt6c0otuRzT2bJFWkI1W0ZSh
	 XNg/aGuSpOmkhmjeIuBV56M/9SKFfnPyVEsaw6nqYCJ6WvAsb8qg+8T3P5yvUouohWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798606669;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LInYKQHsRwry4lu6YlZfFbK66VzafyEEFuXxxi0EgN4=;
	b=P83p3XNGfIDEyGZbRjaiQooAr6aKre9JPpp4NA/vraaN/Rzj0Xb86t5Pe95Bfncz8kC1
	 TZ0nRszSx54/jmTuFS1BBTP3DRFdpYvtjnwb3K5aYWi1r4+jdlYxUm6/n3efTaQRgUXzC
	 yb+SItWzDBmXvWO+hjOuYHCPnb3t7I8P+kuIkW7op6E2vr4NeHg+WtxjVs/GMBnSM6xVW
	 2EB6nlreuKyvU1bTLmB6wm5xFC8YZmGuoEUHycy9oxKOyj0VGyqpFPzPf90OWnqbdkEUY
	 o8x9mUsNrEEiH5s8tbKbYQilc1ieQLYB7f03ucufA54XoNB1NuFKqPmsjl8jVgiu7NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b2GnUXfX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LeGoyBK+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64007606A683
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 04:57:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64007606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b2GnUXfX;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LeGoyBK+
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbG033092436
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 04:57:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=LInYKQHsRwry4lu6YlZfFbK6
	6VzafyEEFuXxxi0EgN4=; b=b2GnUXfXeecu5QId8Es6MILMgjvF1HMQ+JZQ1Ll9
	Fdf7uOkRN1KuTPoSues4YoybqeRsPHLbIJVv4Ou6GSOBA/7rQlUaTokkRDnsVLmt
	bb4CrZO4AhruZg7dDsFJUOMBqRxNO+meWa8p1frf/OapT9O+6RWg8Xi/44DM1Mjk
	jyruxjoCPOUr5TUN1ckhnjhviPFWbMbCih5vQyBexDDwb54kqEbqVA2gJBQ6Xf8p
	0es3N1jYXRqyg2xYVra7AuQEfdU0VNlPuep5B++qsLz3IArn22twZS7mTLcdgMLA
	vPHM4as25+0KXoeL9WF32nLnhlDHCFEroKW1unuB8iBX7w==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvmawh29j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 04:57:47 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bcb14c6035so1289503a91.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 20:57:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798606666; x=1799211466; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LInYKQHsRwry4lu6YlZfFbK66VzafyEEFuXxxi0EgN4=;
        b=LeGoyBK+wwiROX+gVj7IK92PSPB1GuUoe6m+rrTEaBPwvSWHdY8HVzAV8/So+aePws
         aHscKm2rDFR2ZEssQH6WfzrXGl1iA69+1FFJoZeOleZms2k7bIdZB2Zwr5jMnt0wTSR6
         jm91xCpcq/sIEG3zenKdO1jnfeIok3OIVMcGMzYJoQntg5DiyHiSU/ZlATltWhKR6vj0
         fiNtoXnCFehFAD/M8Jq/WsH7mlm/b4eVCHzi5OxZzsCsdZX1WiocTeq6VAjokFms1dlm
         XofNwl0HgetV/1O2NbOIpBlspQL/3Bv/+lzURrhaJ7LetrrkOJGgEDukMbWjP7QDB3yJ
         RsTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798606666; x=1799211466;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LInYKQHsRwry4lu6YlZfFbK66VzafyEEFuXxxi0EgN4=;
        b=DjK4CzhR4omOLsjmDoP+QoloYt3t2xSM3VrzfSKdy8Xm0xVP3PiiRUMv5HWhRa1yx7
         wIbH6yQi055YAujgyePwdYxUavHYsyjVg1wB+/0NMPC9sit+F5DK5SRlS/G30YNhrttj
         KIQiCYyZIOKhQxcioz3y6TBDsYjhkPJcY8A0acsJColuKskjHekZkwUTS0A1xD8VknWP
         +dHmWxbw5MVGx5GRInHfdTxIJH3ScInShliExYS8juvWlrUuNxgaFfU2rHbuTwc+R4AK
         1oVAzj4JWjNc9OLTR6F+Poy2X54FmF/UVY7iLs9Mbrh6xHndpWJldEWWT2nGtnvm0Iiq
         gRSQ==
X-Forwarded-Encrypted: i=1; AL+hErHC1Wq2BLC6vehZQCiALN8qrogiO/JRZlTVAS8m8/LYYX6Ms38d//1wCsbA9RQq9Vrv2bBKS6BHzhnVlyKl@vger.kernel.org
X-Gm-Message-State: AB4q+uGZZPO5TBvrV+DhF1eRdr+QBDUVcqqsxA1ycNu1CV4leL8g14gD
	Yuq6QaswSF9eScjh+URTsF9LuvK4YlVI5kMZsxXt7zZwTxQ1bVwfKwANR+mcrb8wFm7ta7p2U/u
	TTXizErZGIfAIW4KiMlNJt21EwlwgwX+25DabJ1xPbylGFGhDdCndr1MLqDiZ6swZkW33
X-Gm-Gg: AZFdTZfwcXCBBCAUwgm4GplsSWhn9GIUk0B6ccXj1s0LmSAZ2c2e5xXPKHLHWggYGxq
	iXWnWKG02nF5C5KAhNsyV2lrhibWFDxMTbKnnnHdcfvDPEWRS+H4ZLzh7FybKGdnyTgrYQPI6fO
	EjQwIgDC1+PxVQZb8NN+fsBmAPVPPiEzCMtz/KhKUaGJSDilLPQby4+6ubbEPLlxWzttc2nUyR8
	pYQSuwob1FvanPuBRAbDm1XqhfgnMf7DZR7k/HwGAzgNX/dLYcpNd1xsD1H5TgSAQeLgpA5BNVu
	tn12XiYYKvrsrF7vdjSh/+BiVOLi0hJQ7cPfZ9LfAErJ/ZuSDLPXsi84XGg5pBvQtJFbEeeGuYy
	diCnInaGu00yLx3WK4xhr5piN9cspL6nT3sXLjs6kHBVxB0ehMUGS4eTLmhWEpUt4Sk23d8LQ9i
	nDD5lB26cStQ==
X-Received: by 2002:a17:90b:2ecd:b0:3bc:6eb0:b97d with SMTP id 98e67ed59e1d1-3bc6eb0ba7emr8069627a91.59.1798606666201;
        Tue, 29 Dec 2026 20:57:46 -0800 (PST)
X-Received: by 2002:a17:90b:2ecd:b0:3bc:6eb0:b97d with SMTP id 98e67ed59e1d1-3bc6eb0ba7emr8069615a91.59.1798606665726;
        Tue, 29 Dec 2026 20:57:45 -0800 (PST)
Received: from hu-raryan-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcdd41d7d7sm3543032a91.16.2026.12.29.20.57.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 20:57:45 -0800 (PST)
Date: Wed, 30 Dec 2026 10:27:38 +0530
From: Raj Aryan <raj.aryan@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Lee Jones <lee@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        mfd@lists.linux.dev, Rakesh Kota <rakesh.kota@oss.qualcomm.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: power: supply: Add
 qcom,pm4125-charger
Message-ID: <azSPQhl1lX2tBQSo@hu-raryan-hyd.qualcomm.com>
References: <20261126-smblite-charger-for-pm4125-v2-0-20656509518b@oss.qualcomm.com>
 <20261126-smblite-charger-for-pm4125-v2-1-20656509518b@oss.qualcomm.com>
 <82fd01b4-af5f-4ef4-9448-ece058522bf4@oss.qualcomm.com>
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
In-Reply-To: <82fd01b4-af5f-4ef4-9448-ece058522bf4@oss.qualcomm.com>
X-Proofpoint-GUID: FXrTtQoB6Vw488QdD27JpJPMd7cYEat6
X-Proofpoint-ORIG-GUID: FXrTtQoB6Vw488QdD27JpJPMd7cYEat6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAxOSBTYWx0ZWRfX6Uq8uelRvMn+
 GKn74FG0SADfvEp9HVcl8h2/BminFZsyCjpeXA7/26JFqPt448Xw2H09eh7qdoz5xZD4/+6LrTn
 4QdMqfAwcjVOVwg0BDH9Cz96UPfzwLQ=
X-Authority-Analysis: v=2.4 cv=I+/w19gg c=1 sm=1 tr=0 ts=6b348f4b cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=9oSqxT1CEJnnbRxnmFsA:9 a=CjuIK1q_8ugA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAxOSBTYWx0ZWRfX28Z8g7+CO2r2
 61rbLvDJrvPu0UTfAd37RHH+b7kGkvsBTZguENniV8Uz6mbFdeuXYxbjn5cLEtMMgAReePPiisl
 Ix3QF6OZAlJlOqFZYHAppuTlFUisG3QZYWuBihwqDKj3nDAtTZ1dmzqa+/rtV7lGSLxOvcCKhoE
 OvHbbpkBixzIOGASiGBteiFnRfR0INJo4xMDjuNbuViL0ZDkutNU/WPCgWPgoWe07IETNgxsIdz
 TOE680d+6h+xRoUaYgQ+KgAb+M48EPzVP7DcKuyUnMIWYrqCTp1fm/+U5oyDrgOGnQkjquhV11I
 V3K+CGHe4pJdAKKqe9ceRdPmX7SmY84sGuPjVCjEeuTfkkPdP2uR6j1RPNGc1KidOQUFtk/EY4V
 uxiQoi8x3zKHwHXBCpshhaZAlxbl3XGfGWE0aTgANye8jk2QS5HPnqmBO6/plfLFPALUXH0FdAW
 DM87URdp+Rnsy6buJ6Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 phishscore=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300019

On Wed, Dec 09, 2026 at 05:23:33PM +0100, Konrad Dybcio wrote:
> On 11/26/26 12:00 PM, Raj Aryan wrote:
> > PM4125 integrates the SMBLite switch-mode battery charger IP, which
> > differs enough from the SMB2 IP already supported on PMI8998/PM660
> > (separate SPMI peripheral bases per block, a different interrupt
> > set, raw ADC-based JEITA thresholds) that it has no existing binding
> > to reuse. Add one to describe it.
> > 
> > Signed-off-by: Raj Aryan <raj.aryan@oss.qualcomm.com>
> > Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
> > ---
> 
> [...]
> 
> > +  interrupt-names:
> > +    items:
> > +      - const: usb-plugin
> > +      - const: bat-ov
> > +      - const: wdog-bark
> > +      - const: usbin-icl-change
> 
> Downstream lists a whole bunch more interrupts, plus the USB ones
> belong to a subdevice @1300, please describe the hardware
> completely
>

ACK. I will correct this in v3.

> [...]
> 
> > +            interrupts = <0x0 0x13 0x0 IRQ_TYPE_EDGE_BOTH>,
> > +                         <0x0 0x12 0x3 IRQ_TYPE_EDGE_BOTH>,
> > +                         <0x0 0x16 0x1 IRQ_TYPE_EDGE_RISING>,
> > +                         <0x0 0x13 0x6 IRQ_TYPE_EDGE_RISING>;
> 
> The second cell spanning multiple IDs is a red flag
> 
> Konrad

ACK. I will correct this in v3.

Thanks & Regards
Raj Aryan
