Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795289;
	b=FP4OhOhh4XxvbmQD2sTMyY5YinVEiXfcbWIamnlCSlYWFeNx4VGV0lxsx9EmXTcn4fg5
	 ZQ4vQkjh+ixb2GSBnCCPJtKwMN/7MU2z7gYUiAUwRCOBHT3PJJs6OhvRJPeO2tERX7bTN
	 1Y/lzw6TCTciA2CWx7sPjVQ8F3ylEBCLy/SC5iVyDWXyCjFTOqeyF0y08cwYNXQCjuwJD
	 ZaqrzE1xHIn6VZWfpjJ7obdHdqM83Ql2uzr117M/XvGSOWTzAUJjfuzTibhI4wAN26Noe
	 BSB6Etj4BBWx5QYT9BZBnmHQr45A/3PJG3pFk0zk/npL6V1+0otu1InDOrpytpKXvcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795289;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1ctaUL/3UpYSlITWw+OAeYAGOdQA6Ot8PV49kFcTSwU=;
	b=sR11mW7i2v+ITZc8fZpNYTJpv+nL/nttkmSIMR/kLzB0/8PmjF3Y/2Tvyjfxbb/Mb4fq
	 Zs1beth7KWdnJBwHI1x49P5yD1ldRV1B1uw+phW8C0grXAOe0RALcyOYiqSPVq9X930vY
	 3NfzfX9vi6tPszo4Z9G9TtyD90zOhQW/SMdVahnIl6+Xb7B6UbLYi0h6hYSclVt+E5o+v
	 x7SF/etfKoATsh7Q+n3V6xUaqajAbAPnl2vNp6k+DFzdC5dARZfWhGkzcYjEKqUbFadf3
	 gp1GRHWGkewuZ29KOL/wT+VU/TUdr7mG+Jr7OEnQmj6/jGB7SGfxwdaFEsiE/XSkgcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b1a0He1M;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jz1qU2TW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30C65606A320
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 05:48:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30C65606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b1a0He1M;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jz1qU2TW
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94IAar3324650
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 05:48:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=1ctaUL/3UpYSlITWw+OAeYAG
	OdQA6Ot8PV49kFcTSwU=; b=b1a0He1MafIYgFjlC75wnZ18zCHnT+kIYrUfAtm0
	uVm7/oKUtjR9QXKa3DK8SkCzGlJdcVblE+0EE1fPmch9SS044cg1TUFUeTD7b5wx
	1PIXnjnICbNq1e6ieASrZ6BND2syZgOQDUZ4xSIPEN3egAKaI99FXfu8G7udfHa8
	UDbSYWYz9leIV1aP2iYrW21H3MDn+nlQfdrVV+ounUA7tSF1LRnL1wpyj82EhpUo
	zATWEz+6SNleJRZD46D+Si+Fbx3hOio24C17y7vxT9o/FibjvWKUcekiYyNFN06a
	Uliu8fo9Xw7eagpZwh5vhwFwVfryc8n6swmRvsM+jLi5Rw==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerfh1vc7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 05:48:07 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd69a50ef37so8903a12.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 21:48:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796795287; x=1797400087; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1ctaUL/3UpYSlITWw+OAeYAGOdQA6Ot8PV49kFcTSwU=;
        b=jz1qU2TWcCnNQa3E9O4xkibJOB+jYsGm39PeizbVSBLXqoRthDQWCUoS3Dwq6UGbXe
         a7n2X3jvvKTffa0zGYD19mFvdDVvfd/Zy2PVbVx98w84enpVNUVvj1GciSQGgt+82fTU
         rz7Aj8ghJaedW3r7XLv698k57pCM6JI2F0dfo9+5PZa+xWSW1UiEqtXx36vmbEFZWprs
         y6Cw0k8x74ySutuVHVBt4+GeroKoMRZouJ2HTRBw/U7mYtuAntqksFbWQMV2IBz+Cz7d
         Yxn15Rk9kKknDX16lCDjzs3uCXMV99rKC4c2HIfxpdUNlUJNHoFXNWBg8vKuPqdYVNBx
         Dt2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796795287; x=1797400087;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1ctaUL/3UpYSlITWw+OAeYAGOdQA6Ot8PV49kFcTSwU=;
        b=skd8P5VhYuabEMrrpwM9dfLjewtBDfM836i4iY+/vEvkG2+z89HcSmBWgRcLyle97m
         43NDs7UMkjt7G2/5bUOx789BlPvhYYo2salg8vZS8/haG7f3UbXnUX0Y/yMgfq3SdESL
         oF7bpMoHm//GsuOXf4Tdk6TUPI6rsbPWE422SiGBsqfjSMH7GZU4zew4l2v3ZZKcOYVo
         6Ggqv+RydE/VBYYB7m/6UaCGJ/1rRqg8+b7sQ+3AldGXEoLowc+I1qAp842frijTBOsB
         OAkdBC1KVm2aY5tOYSdyvk8VKGzdeTBpulsmd3XDNycWqMZzYIjGFdE8jy1nryJPFZJt
         C1/g==
X-Forwarded-Encrypted: i=1; AL+hErGe9HZGrqa9DVjqhvqntJJmJb+lvTQasSajmg8bBpnjrurZXRe0oeBZ6+32ztspX9rpeQWrF2QVnv2gZ1LV@vger.kernel.org
X-Gm-Message-State: APuU4Z/CWAMR6JpoLSSISvO4dwKB+d47ju4SDxRMQlDYfqXv3zx+oBJa
	j9aL3gRHq8vwXSIGOwmuJM+NqvxmppiLm80QdNBJNPIh+6WOtfh+dADdqFrW88I3wR/vyO0vZbL
	BSbHbHpNpI5aEtf1rY/YCyet8fbjjSrZmjn0tYkZ5krwTD2iaHLwaOLoA4kdNHYHjvZlk
X-Gm-Gg: AZFdTZe65si+afsIPT+hy39njkN6DPlOXeAeSjPnx/4hhx/AUGLxtch2uYB5+QegA2n
	yRyH9biafFrH/LpqVZcr8F2q/nMbGIS13BxB7NIIkW+NUihVE/Oawg0qWHAmzr0m5SI++tTi4/r
	kMcyEqySO4jbP0L4uIDU2uaGV0vl6Kdpu8KYes+mP5mYtubU1lJsPqz//D077xyaY1uI2YOG1nt
	NkOWUggT1WoMTE851VGybuQ/QhawlH8Sz3cXV/rzc6Mqo3WCMLsLEhFg6ow20AfQkCewb514i2R
	yjvM5P6jzrUZ2OCAgQkC8T/vPKktzkaal3bMF9p0YE/33pc9zg4QowYrD9/a1q5AFLYnL55Tfgv
	dB1koLZM5hDtOfGaMICMrdsZ63luqAfgdc98tTmtqBUgDKa1Lu5r7NJCFFpVSucxAQCQ1JeH6j/
	qpnCNCDu8uKJ7Y+wnwMrlBur+3ch5p2IW6iBdTum7YdvZNHyJtl17ANjhc+WboU4u0TGK/H07U9
	fMwP3fc+KF7IL2t/PfBhuUVb9b3
X-Received: by 2002:a05:6a21:e598:b0:3df:15f4:756e with SMTP id adf61e73a8af0-41cd6b95271mr814524637.1.1796795286910;
        Tue, 08 Dec 2026 21:48:06 -0800 (PST)
X-Received: by 2002:a05:6a21:e598:b0:3df:15f4:756e with SMTP id adf61e73a8af0-41cd6b95271mr814503637.1.1796795286497;
        Tue, 08 Dec 2026 21:48:06 -0800 (PST)
Received: from hu-vishsain-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1747951fasm752882a12.7.2026.12.08.21.48.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 21:48:05 -0800 (PST)
Date: Wed, 9 Dec 2026 11:17:58 +0530
From: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Florian Fainelli <florian.fainelli@broadcom.com>,
        Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-leds@vger.kernel.org,
        linux-rpi-kernel@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, venkata.valluru@oss.qualcomm.com,
        Jessica Zhang <jesszhan0024@gmail.com>
Subject: Re: [PATCH 1/7] arm64: dts: qcom: eliza-evk: Enable HDMI output
Message-ID: <axjrjnbzIpYrt4Hf@hu-vishsain-blr.qualcomm.com>
References: <20261127-eliza_disp_all-v1-0-a18be7f65fd4@oss.qualcomm.com>
 <20261127-eliza_disp_all-v1-1-a18be7f65fd4@oss.qualcomm.com>
 <9489621d-0435-426e-89b3-329b2293d565@kernel.org>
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
In-Reply-To: <9489621d-0435-426e-89b3-329b2293d565@kernel.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAxOSBTYWx0ZWRfX0WVspVtbRKYW
 OlA9FkHZICkWHM3TEDVpiusSYproOtWSyYbF4Yc/kcCwlB1A0OMawdIqz+5jmuFgE6MeFepkgLg
 HvYfAM1gSeJ5++B2aGfioIOx57LSXvhRh99uE4tY8EgIoLwx5VaR24ayjZmcFqfFRymg3BSjJpw
 UYLU0XvbRyvMTzqTqkyixfqIoexOafmhXgR62rQSDGZx4iFpScWi2LviVFkMvLVxBN57pTDfEaz
 vvtVyGibVmCU9Z+k+oWDUKwBJILttXTF6WFuKt2gTbs42wcsZfy9vP9+1Un5UD1esSgABwrZLxp
 Ai8ESPMywRoptdZzp77/PCvEM8jdK3u270B9IonGxpncADnG+6zwqywm3P5ubz5liNgCWD2cJJm
 qvDUy4paw6N3BqWxiM/h+VIeqH6dN3C5R2jNrEPK15nlJmXJcEAfF8bbkJlauDKc8Pm6HoBdkZc
 jXPEkTREBdGzrUpqoqA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAxOSBTYWx0ZWRfX9M5mGNiqE2pk
 /cZYu5X1cW0yzpu7eXVsGSimItfxK9N3umAKfydOf/xxl4aDS+nspU9RQoaUI7TglxlpaeWmafX
 ySUreq3J9nIFJX2PzJHX7XDaetZAtWE=
X-Proofpoint-GUID: K0VxeZgEavDq1z1C6lPLbOdPYlphqKgy
X-Proofpoint-ORIG-GUID: K0VxeZgEavDq1z1C6lPLbOdPYlphqKgy
X-Authority-Analysis: v=2.4 cv=Wv++otfv c=1 sm=1 tr=0 ts=6b18eb97 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=cSziVDP4AAAA:20 a=EUspDBNiAAAA:8 a=kdOmtSX-DK5Crf9sfIUA:9 a=CjuIK1q_8ugA:10
 a=x9snwWr2DeNwDh03kgHS:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015 impostorscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090019

On Sat, Dec 05, 2026 at 04:08:20PM +0100, Krzysztof Kozlowski wrote:
> On 27/11/2026 09:49, Vishnu Saini wrote:
> > Enable HDMI output on Qualcomm Eliza EVK through the LT9611UXD
> > DSI-to-HDMI bridge connected to the DSI0 B2B connector. The bridge is on
> > I2C8, with reset and interrupt lines wired to TLMM GPIO16 and GPIO13.
> > 
> > Add the HDMI connector, fixed 3.3 V display regulator, bridge node and
> > DSI0 endpoint wiring needed for the HDMI DSI0 B2B connector path.
> > 
> > The HDMI DSI0 B2B connector path expects SW3.5 to be off.
> > 
> > Signed-off-by: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
> > ---
> >  arch/arm64/boot/dts/qcom/eliza-evk.dtsi | 90 +++++++++++++++++++++++++++++++++
> >  1 file changed, 90 insertions(+)
> 
> Why are you sending work which was already done by me in HWE branch for
> long time?
I was not aware of HWE branch, but now i checked it is not same, some peacies like mdss nodes are matching.
I received this request from PEs to enable for the ES release, they should have mentioned if some work is already done.
https://github.com/qualcomm-linux/kernel-topics/blob/early/hwe/eliza/arch/arm64/boot/dts/qcom/eliza-evk.dtsi
 
> Best regards,
> Krzysztof
