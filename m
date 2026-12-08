Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727626;
	b=zkTQ9Wy+y5fMQpqyA+8OAg0UdjFRzJBriaTgalAJM83PHwLBJR6EkwP0TE6VHFsibMn1
	 27OmXEybAWLK78WI/OqWhLPs5FxPYta4fZHg+L6rUQt0IFEwcAkckadWsNX0bpsZedrQM
	 Sgk3PXGIkksT1T6nSmKP/2p0N+t1+Zq0LOfmS9mFkJ4ENZtulqoI2znG0ZCEBFJjRoTo1
	 UmegFJjU+FWxPWlq+3BldLr46R+bDlmoidSRM5kg6tgoXsVPBerRo7iwYAwPnC4t3XExn
	 VKeCdOPV2s1TdoUZbqcd8aOsegM3/6oHcG8TbZGdFbX40LUEdQs9PL9A5Nhbem9Sdtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727626;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dI9LpM6rqkCkUnzOqXqubDEfu5squNeoCWjeGK/yu88=;
	b=0sAWraLP+1YR6GJcQqD+JcJGMtxRtHs/ebDSSRaDV2GdIEfBFxoUEJiUc7TAgBQ9EF3F
	 sFT8g434LotDQjKK+OUmqMMV3AOOQWiNfPM6oOSMCtiriXyYeeq2jjJZkRcAm9vyk3809
	 o16nEgYqJ2K3xxgaZ8hVhpRICuWW8rLw0xtBDIP6ecFic7A1aiRg/YnSGyl9CAwbCXt/Z
	 bozDuX+qpORtiyonWrdA1bmE2erRo1sb/Nj+eex3NvjOvH7JNCgB8J8+PvBO5GrTHW2bE
	 nw+MRuaKUTSXepH8+bnDzsc1NvO5Z57KTZltm+zD+kyv5swkEE8IPj6VoRPodfCY12g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YlcfYxR1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IQxyOGgk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 044EE606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 11:00:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 044EE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YlcfYxR1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IQxyOGgk
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B886rSs1745627
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 11:00:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=dI9LpM6rqkCkUnzOqXqubDEf
	u5squNeoCWjeGK/yu88=; b=YlcfYxR1p5qglkzWP0bXuhJes2G68+GPObdHZxLJ
	LFakkUPbyH70WJ9v5uKab1CCETU36tCTlmoZU1kcz/Hz3V5Z4oSXbv/x7FFR8BiF
	ICRpCa/q5hd+nwN4yA8MWmb1gVsayoOjQ0Cl/KEVGd/k/KH2cdcmCjrAf2gG3ftb
	OMvb8dsI+/gm6JVx5N6aRR7eU65RCbGQOSVQtlLHDT8VM82ke/D+P3Vm1sbcFtKC
	XhZtbgoKiQ3OC+s5gSX0UmcMUA1JzEamNl8eqdc3nusbbLzWCzLnHX/ioV1xv3hL
	dRwaAGwWBOra7oY85QQlWldnpQbxVL95UMW/vSVF+nOaJw==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3erk95-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:00:05 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99077a0be0bso895635241.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:00:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796727604; x=1797332404; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dI9LpM6rqkCkUnzOqXqubDEfu5squNeoCWjeGK/yu88=;
        b=IQxyOGgkFdUC/vsXKh2Z6Ppxv8nRJ0rI6PwFsWcGda8D8KB9XdqZLyd/Ds1QHLWeiW
         UEOagD6NzQ6eQGXm8l9xqcYt9NeOinrpOkVkH1BrroSGuGpPgxwwZEO1ZXaiQRTLU/UR
         EI/jmnDEcLscoMhBsffWY4/IMDZ4HfvHyvi4MEZBdJ9F9L296OmoGjPbFca5C9YA0PGY
         d3Gt5041IPYfr4ZesMWQuIqU20oJ73LcwqTe0w0BNYOID8ZGcj/X136bduwy5F07XmaH
         TYPg5Hh5YfBm7QlyeHX2M9X4ZwkE8D7AtvH6UGRDlfrdZQENFVszTAofKSTbTvK6C0MS
         Br/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727604; x=1797332404;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dI9LpM6rqkCkUnzOqXqubDEfu5squNeoCWjeGK/yu88=;
        b=XDKdH3ZmMxfa+VyMZSQCfexRZWOjWwVi0SZRBj7UV1i5T6s7XIiTAcOnRh7yIIvaca
         la2VaaytKO0m7pw7r7zI32mnPioRPDuj/TvwqaWAQ9LQMm4wzp+nlfgLgdklIkO0sNJq
         oxl8fYWp+foFpFkPuKRhock+iAPuRQKRZyMGHrp9YtkXABFmfy5o46ifjCT1EqZqgdyp
         Jlc4C2M+4+lQx6ioF/5j0MIjUYTSZ0kxDSli3V0wBNwKgbjdJnRiUNTrZa9PDdcFq9Hp
         RoluvPdPOq5X64+eREP6zvBHwFwMGgfb1bIg292QMmuN87XR9mIGIpjkME3lPbdszB0E
         TU8Q==
X-Forwarded-Encrypted: i=1; AL+hErH7KIIHfSSi1njZybd2aUftZNfzwVB5kwU+J8zsMgsjeyaimhLvGiRyAeo0uZ+HdO8hV2mqYWfeHoH0Ktgf@vger.kernel.org
X-Gm-Message-State: AB4q+uGwJx0BI0Ci7Rea2cljBP+bKRNnlZwoUNvb8vI/s+ajltTZeDUM
	Fz9zJRrxC5yyingUwI+212RguE6J7bDicGe5/IyzwllOzkfV+tiK/5PjeNfSlkuS2JdLQmHfdGq
	+hL5vJEc7RnlTojY3cvEuXiBmW7k6gfAs6Ij8U/Z/OENlFoHbgKuSMBpSaf6LCmBnu6UQ
X-Gm-Gg: AZFdTZej7K+I8fkLbSRUXOETmlRqif3iVcJpRrZzdLaChTxnPOhVHnfWKvOWEqcwDMS
	pHOlsl8BI3rEqNuXka4hpNR2I7nuzp/C8zffINZaVxOboQqKTd5SFGOFuliW9RQW29VBrYikzv9
	whtZpkbBQmhhCCc0+C9ReKI+pgkGgVCeQ7KI08Uya5aCMAMcSz3AkZj/Us2Gv0q7wUZ5anIhXMY
	mIa++TKz3C/KVy4A/j/YH1/s10db7XddY8y2DH0z8Y6DvHBlbMPIJLt1UYzcTx1joa3CI39Zyge
	2v+1WMA7QRvUhqGM9B7k/l7Ir78ZlxdtBQfGESCGAqjGw1e0qArqwhrZhlTEk1bAl3lKlGd6Mqs
	1Q2ql76IjVlhhfmBNpdKuoMmUa+zrBaKj+sXGHsIDGVPRUTXyLdcqs8AwYMyT
X-Received: by 2002:a05:6102:914:b0:7db:305c:90d8 with SMTP id ada2fe7eead31-7db305c931cmr2372421137.12.1796727604257;
        Tue, 08 Dec 2026 03:00:04 -0800 (PST)
X-Received: by 2002:a05:6102:914:b0:7db:305c:90d8 with SMTP id ada2fe7eead31-7db305c931cmr2372355137.12.1796727603331;
        Tue, 08 Dec 2026 03:00:03 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e021sm30014915f8f.50.2026.12.08.03.00.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:00:02 -0800 (PST)
Date: Tue, 8 Dec 2026 13:00:00 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Yijie Yang <yijie.yang@oss.qualcomm.com>,
        Jingyi Wang <jingyi.wang@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Tony Jose <tjose@qti.qualcomm.com>
Subject: Re: [PATCH 2/2] arm64: dts: qcom: maili: Reserve hypervisor-owned
 memory
Message-ID: <fxzi2fsmj5p4ummsjfvogpklyjawtazgyvz2diu5qinptz52xo@gw7oapshd67u>
References: <20261202-b4-qcom-gunyah-hyp-reserved-memory-v1-0-c8c894a2ef68@oss.qualcomm.com>
 <20261202-b4-qcom-gunyah-hyp-reserved-memory-v1-2-c8c894a2ef68@oss.qualcomm.com>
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
In-Reply-To: <20261202-b4-qcom-gunyah-hyp-reserved-memory-v1-2-c8c894a2ef68@oss.qualcomm.com>
X-Proofpoint-GUID: 0HMc-rEgdZDog3P3eSJiZnNf23NaX46n
X-Authority-Analysis: v=2.4 cv=QaTzLcbv c=1 sm=1 tr=0 ts=6b17e335 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=vp2ninHUcunBqbk6lwEA:9 a=CjuIK1q_8ugA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNiBTYWx0ZWRfX9OLpj+VoIAUx
 pPw0jJRytGeDgYIMGi/BOAR0kx1SUP/coic7X5EizI7XVRiuNHDi6axTnSxbnZlVj7RfJedkuvB
 3KSZIk1j4U4yraj4nLL4kVyl/Vn32lg=
X-Proofpoint-ORIG-GUID: 0HMc-rEgdZDog3P3eSJiZnNf23NaX46n
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNiBTYWx0ZWRfX9vt63Wa3z7iH
 eFBbzcY9kLnd2SR+J3ITNa1UtK6KVvT5NgrOQtQeBhz5Bw+SExRXJFcR5WQxSuUNB+jbXPw1dB+
 1/BtH864MjxA5ZCZYQmSTYXsCGSAaWiGSjKEVuPPNxIcZJyH/Ugo/qUSRgvuyPRbGkVpkEEQ5JJ
 VGWzkIaSK5SS2Z5SIAUolT08vyeTKTMj9+qc9kVD/ihdPJT914cNfKvEGRv4KzNoy2KMWl59IiU
 NTuRGF6szy7fxGiRl5CxDWRGmewG+gi1LTWWaHSScmNYducz+L5QNFjZk/gEH7yarr6bT6He8P9
 lq6rjJy3JPvVDtAhDmzhTBSXzbIQlgx3ZKK9k/tzyK3/1JSyGRcn/aiX3p452OFcyaC0HLr3D+T
 sRPA+1E4gWaEY74ruUSf+79H/9jQABveqkrnkznE7tBcUc+vrTKbeVrNa1vrMdnf6hi21/uyCw1
 k4fPCA4ritwK2Yqtg9g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 bulkscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080036

On 26-12-02 21:25:40, Nihal Kumar Gupta wrote:
> Qualcomm Maili MTP is susceptible to a synchronous external abort
> (ESR=0x96000010) during early boot while fdt_scan_reserved_mem() is
> zeroing its reserved memory metadata. This fault is caused by the kernel
> inadvertently accessing hypervisor-owned memory that is not properly
> marked as reserved.
> 
> Add the missing no-map reserved-memory regions.
> 
> Fixes: ba8ab2e12f9d ("arm64: dts: qcom: Introduce Maili SoC")
> Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
