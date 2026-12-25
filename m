Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798222677;
	b=jTJr3Apxfdtpkac8Y8dki8Bz/7GzL01yYOHN4KFgAR5PPuQB5xtSlPQpfcmPNufI0ud9
	 Q1VD/Jmt8yNQvOAA8ZD3uuODAXmj0qxvsIqMBAa7eEyNO5LMw0pHJJBHGXdkuoLrEX7FU
	 DK5rHdsiYRtqkATeXm3gm99Dds/Q4e6+ypjJTbH2myuqblRe1dDZTNCNwYK8DldI36zVu
	 EoqEoi1v/9VeeOFsB81Hy7Zh/sHU2Dl94uNR6H7ueICuntdx0bKB/tZuyywoAY1kmyANH
	 2ZA7riuShUNzg688ywXBNRGQKkOlfv/Xmcw9pyxAZN4v/bciLAZDcAYOICRjf3q78jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798222677;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ibGUq7MGpMtF7CYpm+tlt7FgvrizsWQrS+6b8Mti7Ps=;
	b=3dabGmMaqSYTP9sCmyOD+Yw89IeCY139rKF3pVWn49YzuxPu0cZ+VjPXFp6TeTNByBVy
	 4W99/+C1mCm2Vi1LlHqQmW60ZJ8Ia72agBl79o30TerhXoxDmxVgDq7EQTkY8pSEvcw/5
	 7aSwNZHQS30WQEIAkCyrv+JhIJnmgGZGD/OW6ynBfF3deXPEjJJITWkKlR8D+ifaV3bPl
	 hbXsaIEb5hwNN75uC/4TvM5UlLRHMPFiUEGjJnhMN3GO4GOEErL/2elZ48Rp/WKTBmyYN
	 GL0AHWILfwpTtV9Vi1+aa2dxHzldugONJLSFZ24ILLgdbwsbTX63gpa8Re9Tjn4wDhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Swxv6dkA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CJ6f3ZLU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEA2C606A322
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 18:17:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEA2C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Swxv6dkA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CJ6f3ZLU
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPG119b1939515
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 18:17:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=ibGUq7MGpMtF7CYpm+tlt7Fg
	vrizsWQrS+6b8Mti7Ps=; b=Swxv6dkAF3nwDd2MMIahxYpm57JLa2Ziz+cnsxhu
	b6yIY6Q0BqOYw/LHh17vydhYzung3PUvv3gqKdsUdbZmXKfDD395C5pUb7Gjg72c
	2QVg+mBY0mMSL2VXOXYWcyBqdUvI+IM7p3VF18z4pIRtu3JPtNemcYhDDp08+hal
	vv8+Dtif2R6ZHLhVWP5KoWuLBrJgMTrIomzIp7iYB/y41g4YL8pf2ha6/yW3LsCl
	arcMyfP4pu8h3Aq9vv1gbg+aA3SXXLl0cDIM62S7HAJpagmOM8XDlJkwEHeEZm5g
	aV95mGrUWjPodYT71l06I2QZIbWGlGI87GbhanzpDnyX2A==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js1ndkwj1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 18:17:56 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b075c37beso878183185a.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 10:17:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798222675; x=1798827475; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ibGUq7MGpMtF7CYpm+tlt7FgvrizsWQrS+6b8Mti7Ps=;
        b=CJ6f3ZLUdl/Zsf1aqYx+9C2suwFCHR6AegYzw+NH5aTvtTZhEb+SOdtzzLEUG6UFVm
         0RJeDIfEbNOKgON+XVaP88XzGp6NCmOtGibDtrFxXVl1s/clcc9XbwisFMt1vRAAvw58
         bFfkO3eP1k367/zBAmkOP9EyfrgVcwdrNquP0CbzEw1TlrHv91RRW1lI1HYRcb1ehXBc
         +gzIWgExz/2BZX1CCZGLPc1NRNJwqUxOInXQAt2KRAuZtoi8WifWF/QfKx2eg+r9MEab
         t3RDjinT+5SCMbHIe3CPCXWs6U105K8Ao8/Hl6rpi80p8J/Q7jtQHKETSQpzRZMF+DtD
         4YjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798222675; x=1798827475;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ibGUq7MGpMtF7CYpm+tlt7FgvrizsWQrS+6b8Mti7Ps=;
        b=V0HOjnsZm0GKfqSdLHvAFN579PJw1TZnEI60aqyrnPK5bPgipFfWvdZ5NHzfmmVJk1
         RTuxW44XC9C9b5T/PHO0/CAytTDGhJkcjNaB4pxq4rznr63F0hQ4Qba3T4V5QxkoEt7P
         SGA+WXHuozPad5eWnd0Rqzd3TjC8hjdj32Tlag9iWp5HoTWeHi+mMevFvmeSzhJC3z/6
         lv+12O6+n/2eSSdCXv7SCPcdmv2zeRUJCMw0IfHl46inR/eDBslC6LCrolGy3lnLeY+U
         4HVAiCMcpijJ5j9G7qTSZ7wL5t4jMqMlDl+J7APbn+VRPNwRkJkErLWmnrmfHEbri610
         FD4g==
X-Forwarded-Encrypted: i=1; AL+hErG/LZ9oOuH642ZLbOgc4Jrwi+N9lcNDSF3uW2amToD3aBp+7sAVdd58/P+NGyhPxiYTW6X74fyuW4Sjo+kL@vger.kernel.org
X-Gm-Message-State: AB4q+uGC7DNEQx2Th6fr6MPThp5mzlfdOIT2UYlfQl+rzg6f1whqW6Vl
	KRyPMFJ9RmuWxBkLCQjm6RZOymi94xGZmgXyKmuLc5JhzV/znPNdGf7+ytE6YXvcetRK2lK1zhL
	iyUYZAxrk065/9eOrYsp4z+7fzs7v6eyJ4CUTS/4vHVGIwiWLexZmYDFMXgcOEEUIYa0E
X-Gm-Gg: AZFdTZdiD80llQBc4z0UPe+DI268QIwHDylYoYSqDTO8PjK01NIFa4cRa/qk1DgSz6V
	rCh/+bPmxiAZ2cynO8GSrDm5m1KHj7I/sl8+tG3SklGp0nt8t0zm1NQjt94o28K7wjinQueZJ8y
	SUwcNUUJgeSlUMCANUhQwfpY1tG+mPd0+h4tnmL3Pb1Iy+AKEcXBOLLoMzohwP1drhABvVLlYiN
	fGXr1mvJnBLh+epFrAKF5HhfBkPrESPsH6lw18iseOZP54jUq5AbqvBNp4A8vzDc8Uzq+/7cOOH
	mFKlndIHBdBBeExF32Q19HIQrJbeL92uZWT3ER7HqFVOrDrVYq/1dH3LL/06qOWmR1pEZlPu6Ac
	+CYGV94NP4oDMr3PcXnyGQTiVYFaj/kuGjjO9frCBLvOda3Db+pfjxo5bwCKmv5/wbyLrdDisQ7
	Hwh+QCUsdO0RcSyL9Q16V3IIN0QiyVnlNQgiVGL8PtcS4SvYe+YNukyyxEX3M7GOtdYReFTiRY
X-Received: by 2002:a05:620a:430b:b0:94e:54ca:2d4d with SMTP id af79cd13be357-9562d36e0b7mr1790302385a.76.1798222675122;
        Fri, 25 Dec 2026 10:17:55 -0800 (PST)
X-Received: by 2002:a05:620a:430b:b0:94e:54ca:2d4d with SMTP id af79cd13be357-9562d36e0b7mr1790299385a.76.1798222674680;
        Fri, 25 Dec 2026 10:17:54 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27baf0sm46779461fa.16.2026.12.25.10.17.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:17:52 -0800 (PST)
Date: Fri, 25 Dec 2026 20:17:50 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
Subject: Re: [PATCH v16 58/70] arm64: dts: qcom: apq8096sg-db820c: raise the
 GPU rail limit
Message-ID: <4lut2jhxecojshrkaxqzwpgzvwsdvapz5k2hetikxl5l3rn5ly@uhnwpw7iqsla>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-58-34de6f321794@oss.qualcomm.com>
 <fdd3ef68-18ec-474c-a907-0040c42f054a@oss.qualcomm.com>
 <09265fe8-21ff-42b5-94c6-bf0e001d1a5a@oss.qualcomm.com>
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
In-Reply-To: <09265fe8-21ff-42b5-94c6-bf0e001d1a5a@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA3MiBTYWx0ZWRfX8v6bcoBqS2eK
 VpaSC0sF0Z0+8bTi0uko2dAHO1/ArmvrNdDT9j5M6mxuuEITybhLuYAcdPMgEmF7qiSGhoOtvta
 QpGcUzHplUmzqgCSyltqye2EykhGgy8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA3MiBTYWx0ZWRfXwoDNgHyaVlQO
 NQ9MaTux00vcmMcjLN9+N19fdOgmDmqjFz23snOrHtSApNKgsRMLtTMgLRkYb3XBPje6P8V58qL
 uafnSEjUboukk+mkZUiEKjArNjcKEjeO7K+j7+v7QuyQKXKDXfTmHeUdC6rFLAtGSTPR/JVB1zF
 v5x53GBEicg1t6kuz3WzAy4VZ0vE7zV7myr6/+DZRokMfGDNierZ0o9WKwE7Jdo6exXp6JxyXNd
 mMXdHh4PRcwXoqVYxCx3Wwemap4QpP1LFqNkPvH42wh7bE8UKKnyF2vxC9rPYVNBE3PaEdAWNpn
 2ZI8RGxRx36TqrvnWDQScHF+4pahchAtVqEDrCjbm4hB8gp2c0g+XKJT18m0KTuB7CQ6ChXaeYl
 4YH+JYFyGLa5V9ferH4EqLWSgo0VD5f9VqAbdtcNZai3iNZ2nx1H5d1PW3xJAtUyXySGBNYjbHg
 ytlyxGUh8l1O/jIRNDQ==
X-Proofpoint-GUID: _qMUNPWYfFrHyihUM3nKlOI_8iTVnWsg
X-Authority-Analysis: v=2.4 cv=ePqGH3p1 c=1 sm=1 tr=0 ts=6b2eb354 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=JtnVyXTW4uUqAZC1aK8A:9 a=CjuIK1q_8ugA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: _qMUNPWYfFrHyihUM3nKlOI_8iTVnWsg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250072

On Mon, Dec 21, 2026 at 10:21:54AM +0100, Konrad Dybcio wrote:
> On 12/21/26 10:21 AM, Konrad Dybcio wrote:
> > On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> >> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> >>
> >> The SG variant inherits the 1015 mV VDD_GFX limit of the APQ8096 board,
> >> but the MSM8996 Pro GPU is characterized up to 1065 mV for its 652.8 MHz
> >> corner, the limit the vendor DT uses for that SoC. Once the GFX CPR
> >> scales the rail, the top corner can ask for more than the regulator
> >> allows.
> >>
> >> Raise the limit to 1065 mV, as the Xiaomi MSM8996 Pro boards already do.
> >>
> >> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> >> ---
> > 
> > This belongs in pro.dtsi instead
> 
> Oh hmm this is a spmi regulator.. perhaps we should just create
> msm8996-pm8996.dtsi like with glymur..

Or like msm8916-pm8916.

-- 
With best wishes
Dmitry
