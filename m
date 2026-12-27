Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798337147;
	b=yS6/RFLy4XRxG4Fteyl/8PE9lznKQo2BfFGn3gRSgOgulu05rits2CPv3kA68fXrPHEu
	 53xkol4WeDDzh146nSEU8Tp9RYfvBkDfSYh/d1rdqHD8MQSiIJEezOOXBH+U3scnG0hxI
	 om8mjFUH+Ux9SoD9I2T01rCOzFQMnyIRvq0LW9qCNM6T8v92UvvnUrkDrDyXH2rDLgg7f
	 dSXKtjmqoHGgpa+ITJWXLkz+Ks258QerOl2PgYfToYHRJepZVc8UgJHmVCqTuu+P0o455
	 muCbeIdBzJ46FYX4P5xrNiM/+APpPOs/YUg3D8yhXP41VHSvcAFg4QP1USBFkZQOHdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798337147;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ktNcohSi3ZA5SW+lpH+mMTA7HGWVEjv301lskZv+YKQ=;
	b=leV7Fw716JE4KDYXv+lpFCmxNEPy0jfXal1k6jXr+ITYFF4vw/W2v9BvZ0ha2Wbtirvy
	 vXxVYeVta5VRgT7cVPZ11sf9ZUYjaQl1bRAMTfvGGnlj+xe7kwjoBLuCkOf2sN+5qGBha
	 STOVWmrVXC8+lsKAz0AQwopEJ8O3H5U3ahSZIKh9DtVTcevaS9LFoHwESWrt/hZp2UBIi
	 Ml9GGZwpyOElgMkGwl74W/JMKkJHvsCP8tcroZo/AkGWngycMPt6IVh2NshlJhGR+NLbj
	 2KnOCTTAOaZBjDG5tK7+ErENilRbNIy1w1dxO9iBPhrhh26SSK4nV/npi8nnrYFIoww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="PGZ/fDBj";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=elhDtz+0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D78606A31F
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 02:05:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84D78606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PGZ/fDBj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=elhDtz+0
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR1RKlp1905453
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 02:05:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=ktNcohSi3ZA5SW+lpH+mMTA7
	HGWVEjv301lskZv+YKQ=; b=PGZ/fDBjdwZ5slsejf7JvEgsC8KN+g6nfYncJy0H
	qwNPgl9tdSlDdpUe48tFN+B1qxM9zY00ZB4LRSt6ej1LtuVCwdo2taDQnyiwSIy9
	YlcQiehLz1cXcq1fRhun14RmytANwPrysNsPBwDR67zo5Yf2TOku7RpLh+2Q3GAt
	2vOUhwBIgr/ZSHQqUh0qXVCewL/9a2FPU5/G0vAB9GMjoZyL9FecrYZt9R6syNSW
	rCiV7TsHJsEL+j7lbvJ2DvlH9TO8hqWdXq7YK//azWu9fecTktn8Ex4C9UL1lEci
	5/2QRPawavko7jUIYD/maoomXFwSLEZ3/PBKGQ4+zCSYeg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6v9sj6f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 02:05:45 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-30bcb065bfdso6049677eec.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 18:05:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798337145; x=1798941945; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ktNcohSi3ZA5SW+lpH+mMTA7HGWVEjv301lskZv+YKQ=;
        b=elhDtz+0QFBqZ3PDXT8lKGKIBn0efbb4+T2lMrqqR9RSFavRXTB1aq3UY0+AmZ+41B
         wthHEWsADu4jjA8O/IunZhcuDCuUEJMPhJZRuLiAkU7VCsNTM6wFr06HQw/Ne7EeyNAC
         YpsK6d/ZYUU9u4Cz4upxkTZ3z7uQzzFU9/goKgexWynEKMOAOthe/ZMLy6M+oD5mzVDv
         lRhKORyo3ou+JNJwnl7+RLTr4WbzMbov/y2dJsDshYNR6uzfqfwR96HmscFX8Mcdanob
         APWL3G5gwC97GLaFxqf7XrgZO+bgUqN0wpoHg85FM7n528jjRxHDeJWaBnRWMzVoNmur
         OHsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798337145; x=1798941945;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ktNcohSi3ZA5SW+lpH+mMTA7HGWVEjv301lskZv+YKQ=;
        b=sHd3dpe4E05V8dS7KW1RrF2X758I5cDxa3bLtPWFK10aUH84VZEq2/EPMRwxsxGqdW
         3mN52C+Gh0Y0JMehzQXlNLS69CMwdPHrXi/+Id9ROda6sBNeTKUK8uG1G0GYvZYJiC4x
         /NtVq7k0k89y2pAX48GegKbBwOYe1XFk0Z6tg/O2Il8zuK6Jmg0eXA/efC6tv9BQhCwB
         yEMI3hp9nx8GNLzo4oHZgTdv2RDCa3CoxdCh0CtFoUZ2Bb90zFThcpojFVTA+4Q+yTlW
         Pl7qKl6SDCbeSa5rO97LXWgMhTcyADbh2/HmjTmoTOrwqVuXcgmgCXZQNNFsIUAB+7lD
         EXxw==
X-Forwarded-Encrypted: i=1; AL+hErHpQLF/r4B4zZQ2zIyHpXyREmeqnRX1sRm44Sih23RwaGtMesVtjjrdwxAiC4+sTvzDCA4Qc1SATRN+KNxR@vger.kernel.org
X-Gm-Message-State: AB4q+uFDEDXKPb8z6ZFuQXck14urHW6VmDdhLR9C7NlOKQ5c5rf/Q5g+
	p0UN1vf+aGlS0bRuQ2wBY0L8y88K4H1p4ZY034YoeE+Yf828jTirTp4IxV04E+tIjNN9C6jMGa/
	Xpz1msGGF8MurXQJdWJJCJDpZVZGMAuSJpeCniEXlzfPv/v2k2rPHb6uoSMXadZPpqRtC
X-Gm-Gg: AZFdTZexqVASoVy+whVg4htnYRMk7mZziDBxkfWgK3yMD7IpY/N+f3JF6kwsEGL8RVN
	bttIMW90Da9Dkiw352bva9AGP/9w8+VTPQFJ7vsD9Sf+VWDa7kr3yOIi/8dKDv4c9HZ3ikdmkCX
	hhMF80kfZxgBpBNNgsdGQp2dDBzGogWhL2Y/m3KxcU0mXJgJ0KOb4tC7Gqec4WRReRMfpL8KJkj
	XD3ukt6tEdo9ePw1GEfrGs1r2sESzqifJ2a39Ak2Z2MDUBZ2uA5KMvaYnU3CHspF0ze4Y8JQio4
	Nf1QDpAKPWrnHM4gpDV7bR7BCK65/uQOVwjbqNeK0q6qpEIupLD8sMidV4Ccwij9fm3CrrVXk3T
	ySIavZ1ZTFLlFE8HjNVdB4DWhWAHgtIpGbuOQGmFiXV2UyYm1oe/dsJaQ2NCUqvf8vHaiFpIHqd
	9LnsNJlDwk7N/l6iJjwZ7c7Lxl7W8=
X-Received: by 2002:a05:7300:30c7:b0:387:2fe5:907b with SMTP id 5a478bee46e88-38b2783196amr23271803eec.21.1798337144992;
        Sat, 26 Dec 2026 18:05:44 -0800 (PST)
X-Received: by 2002:a05:7300:30c7:b0:387:2fe5:907b with SMTP id 5a478bee46e88-38b2783196amr23271762eec.21.1798337144460;
        Sat, 26 Dec 2026 18:05:44 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm13763834eec.18.2026.12.26.18.05.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 18:05:44 -0800 (PST)
Date: Sun, 27 Dec 2026 10:05:38 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC v2] arm64: dts: qcom: nord: Add DTs for "AD" SKUs
Message-ID: <azBych4FOoFuohuH@QCOM-aGQu4IUr3Y>
References: <20261221025509.555162-1-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261221025509.555162-1-shengchao.guo@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=BKgmP1QG c=1 sm=1 tr=0 ts=6b307279 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=XRi0YwBIyqE_1uh2Q7cA:9 a=CjuIK1q_8ugA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: fmLcroUjic3CttJzU0SkUwHKEqkXqbOQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAwOCBTYWx0ZWRfX0rJ5e/HriRTV
 Z1l1qyiSkVHpoWuFV7ne/FMpChCUBjn0R2ure7B4rUsa/F9imS2xlMLh27s2w/d63LIOzp+4IBw
 z0rKgvcG3WHHeMmSkPfSRzQPS05aUX00vnBBWYoioHFZdwmz6rRMVciVBGKFJj/1EWJchPbkjoz
 38j8cHsFyHEh12AyMjTLQiFUhpN6U8QwbEwSdsTmdJ5iWrfxjxAb1YSqd8brFyGORthsb4hfGRU
 yqvD7tWq5i1pCniPEy/iG2iUZaw4ZZ63rC/5rUD0T+2ICyGAup4i7WMsR1KlHdu1KeFetmDa4sd
 imMIJtiuOdmIDeHXr1wu0ycq5hgtkoIE+KNe9iE9HoycPNEQ7bRL4xl/kU1VPJXMep7xuB62O9S
 bKn03o4kvMeAGmyOdqrKp475eTu65rr+3ZpDbjLfu5bVzPcoCed5xq1odJxbwKGSCNpqjoSjVKu
 G07LJDuZZkl04cJ71mg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAwOCBTYWx0ZWRfX5LOb5YuybLBu
 BmmWJdanKzDvibWseOFJ4ECc55Ss7n7RbpZ/BUt4+Me/1Eul87zh2lcWXZvThqPusTCV5rMdHnq
 U7+8lZlWx6thwFrqnF4rGtkFwuTiTw0=
X-Proofpoint-GUID: fmLcroUjic3CttJzU0SkUwHKEqkXqbOQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270008

On Mon, Dec 21, 2026 at 10:55:09AM +0800, Shawn Guo wrote:

[...]

> diff --git a/arch/arm64/boot/dts/qcom/nord-sku-ad-rrd.dts b/arch/arm64/boot/dts/qcom/nord-sku-ad-rrd.dts
> new file mode 100644
> index 000000000000..ca2accfec016
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/nord-sku-ad-rrd.dts
> @@ -0,0 +1,7 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +#include "nord-rrd.dts"
> +#include "nord-sku-ad.dtsi"

The full-feature and SKU-AD DTBs of a board are identical at the root,
e.g. both nord-rrd.dtb and nord-sku-ad-rrd.dtb claim:

  model = "Qualcomm Technologies, Inc. IQ10 RRD";
  compatible = "qcom,iq10-rrd", "qcom,nord";

This breaks loaders that pick a DTB by compatible. For example,
systemd-stub and stubble wrap the kernel with a set of DTBs (.dtbauto
sections) and replace the firmware-installed device tree with the
embedded DTB whose first compatible matches. Since U-Boot selects the
DTB for the board and SKU, the matching itself works, but with
identical compatibles the stub can't tell the two DTBs apart. It
takes whichever comes first, so an AD board may boot the full-feature
DTB and crash on the fused-off NSP2/3, or a full-feature board may
lose NSP2/3. The shared model also means "Machine model:" in the boot
log doesn't show which of the two DTBs was booted.

For v3, I would like to document new board compatibles for the AD
variants, and override the root compatible and model in the AD board DTS
files, e.g. for nord-sku-ad-rrd.dts:

  model = "Qualcomm Technologies, Inc. IQ10 SKU-AD RRD";
  compatible = "qcom,iq10-sku-ad-rrd", "qcom,nord";

Shawn
