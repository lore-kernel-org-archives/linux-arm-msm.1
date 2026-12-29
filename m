Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570773;
	b=xZAIL55regiBIgNMEj9iGQyctTSrDyp1wkaU+T14BEAXmmNwh1rBjlYTEKcKn4HOKFLU
	 wVdylFD9ctdlk4MFos4Rg/aqIqaecyGk31HshUWq5EydiuEJ82kYNFJ/6pSjPX24CkQIt
	 lOW5qzIq2gFHaymRhH33uQ0jFYd5JjVdJ556yYzjbu2fADC3IzZeO1FsPzEAMvV5MV68W
	 iWWYy+Y+6kEJvvz2EIKitWGx/gw1cKG0tyyHWCLTbXmlS5Aft8GVMki/8RP7nKE7uP4hC
	 Y226euHCpbegcVG4CgwvM3FkuANBKp/vHxV5lDBFED1IKDwk1y1bE0bV6T6ljVhcKgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570773;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vDh0ffLD9U1J09wcvjNVXEPULhL7QWI7Ak8J/xxip04=;
	b=V84GCaDjXs3QRYtiTSzyCiHdSKBfhmWXAgjeZTsQx0/2+jFADKlNIXlHRj4cZRxiGhey
	 9LRjkSnn4FcHM3LOPTBTGEh2Km+PsS2bc8CrKjGwhvNM90OTLtldZaWW0cWv/SOmzZn8f
	 Dlv8Z8AYaUPlsb+CZnQOlqOButaJ86eaW+5DFtztMHr4n9pvwTPzXFl4CtextpI2rmIMD
	 SwG0kxOrDFM2Fgny98gt2GoT0PGOnZ5rbPbDjuRa2mLFDr+ABKtcz8O8olzruh4bKbQQ2
	 UxvUY7Y0do8gsshT4plQ4t1JmNNQBvcc+ReG5atQE/DCP8W0khDz/Zjcd5CeyrKFMqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YSAMHeDY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MwTbs3pT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3379F606A682
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 18:59:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3379F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YSAMHeDY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MwTbs3pT
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTGBeOl185980
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 18:59:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vDh0ffLD9U1J09wcvjNVXEPULhL7QWI7Ak8J/xxip04=; b=YSAMHeDYyN1F/dnK
	NJIxAa2pY2WqnIAUSsZoKg5wS+YPzAnRCUUL1xeFllbJkFk9kh2qgyEFJ1omF3y8
	VSicHODU+3zO+8LxgLlHEc8CHckKW5bRReyF/cN+p7YfhsF9HLwvvVs5TEAABkhI
	7bE0ygmtty7yAzV8YCRYmmcwhFBZa1X0ZIylowN9w6XauSmIq+gLZXNSE+PW6F4p
	lYw9BxnoxwpaekABSxU3xJm5FDKl5joB5pXIDan/uGeqwT7Wjb5QXjGzYOBRa850
	R+b3gh9UUPbaub89uhoo/2iOByPZmJwfGljKR75cBIycdUh5BYklgkq8BhoebCZM
	UHz+KQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jv8kpa0gq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 18:59:31 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9538d0fc59aso1308926885a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 10:59:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798570771; x=1799175571; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vDh0ffLD9U1J09wcvjNVXEPULhL7QWI7Ak8J/xxip04=;
        b=MwTbs3pTLg/KOclpkiktpHhmzKMhoPcM8sTndtfjPdO2cffHOCaLr9PSMh79M11pIW
         W0tXBfpZ74YIHhnJVmZg19MdPkZF/86R3txgB5j/S542Kt0A93//5sEjQuJKFUatsvJR
         iDlGu+5PtgPieOfvLRmTRmxjJihxq1zh73MM6vtEWdaqSS6o2p/bQJnvv/XUFlJ6anbp
         ekx2G/OO1n1EyBJYYw81yWOxzTvDggGMQdPhQuzkyhzK549JMPp9Zh+gFlTRceU5lWHc
         7VDf8mkl1eR7yEJLcG9xEskl9GXzlrzvBwNAKztw3OAqigpVVQOXGp4PkvAG3OBv5MHe
         SIgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570771; x=1799175571;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vDh0ffLD9U1J09wcvjNVXEPULhL7QWI7Ak8J/xxip04=;
        b=fHRrIkEmft6Lx1pyJgR/0t+23TKdLKZCX49vcJ9JrdcxfDE2oc5GyBGSazcNyscLVP
         yqYQoJOxTZCEfRtgkBw0npEaVgi2CQyAsF5WpJXhJgn6p8crFol8EmQoccgn1annaf3d
         6hj5TlxSJA3+3njAeKs4XUmP3RBPf0RRSz7rCEwI0ZUPsICGGyYYveGQHhH6PuDRnthE
         hMY4eeGqNlOXuRJoo4nP1OKP78V5HI3LOl9/DDrlwah6GTIrK7bdJBigl/cvhr2YE9B5
         cUGc1d1VdxGbm8WKKM0/7MA9p9/+37G16wOM/AGSrD4zysmjidcCdsNkAu+5fm0amLve
         QCtA==
X-Forwarded-Encrypted: i=1; AL+hErGCUHRk+Biru/lWmfo7YXvPynMWEFNlQbkuf7843+4LNW4gpwIq2YPeSxJgghRZ2xSX92JkYxuaiQz1bd95@vger.kernel.org
X-Gm-Message-State: AB4q+uGks1b1kPYg+HLkkEhKHMiNarGq4RJo+f0e/rhFWh9y8XINHy8z
	D745ryn+r6hc5eVqLsA7PkRIsy6IXRubYcauP5JBufg3pyyxuEVqCf6crLOHc/52hsROf7OFbq9
	GEBQ46e8KAEUxdmjehAxg7nBEeWRZwxUDT2TWJJ17D2IP0lYDehkdwd7jlw5gAfZqzDrA
X-Gm-Gg: AZFdTZd0yLMNn9tDvxHibnXWlTGqGQR44TuK2PUV2Xy5Z30CMiTBehBzty0qd9YZE4F
	AyjH0r+bcATsjH4TI2ReMlZqtO7K31K6ZZEkAsPgWD2wIYiFx7FkxKG2Y7P1s7fMzn3KGHc+UG2
	nQMFoPBNzAMeV6v2F1pChnyuZmLyad6ZH5BjISxgotacQYb9VuBlC18wQyDWCUhfcpwQAFc4Jbb
	AbQyTZBKA0dJQnxrid5PYmHjtskOIslKaVRyYt1ciM8JdYDKp4/V0bJ9jxxcxgDu26b0a7BXMhj
	oSjU2+RFXxDrGROpQPS/DNpJCLnUOz5bk6JHXY4hANjDnUHybJ/YqQEQuKAKSP9MfHozNDAe8UT
	p3fohzE8arJAIYK0AOvNmtCy7YqABDwA/F7TOxtIuEpicVyCc6ENoO7nqqVzRo5r3xUcArT/skJ
	G+RjINSqgmV+LHJPHFQHjQAWMltqmB+0+w3TlYPjgU53B5qVp9bj/RbrlopZ1uLCsxMw1clVQK
X-Received: by 2002:a05:620a:4150:b0:95c:5f1f:88b7 with SMTP id af79cd13be357-95c5f1f8a41mr2649073685a.20.1798570771161;
        Tue, 29 Dec 2026 10:59:31 -0800 (PST)
X-Received: by 2002:a05:620a:4150:b0:95c:5f1f:88b7 with SMTP id af79cd13be357-95c5f1f8a41mr2649070085a.20.1798570770611;
        Tue, 29 Dec 2026 10:59:30 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5f8815ae7sm1709533e87.15.2026.12.29.10.59.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:59:28 -0800 (PST)
Date: Tue, 29 Dec 2026 20:59:26 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Yijie Yang <yijie.yang@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>,
        iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?utf-8?Q?Micha=C5=82?= Szczepaniak <m.szczepaniak.000@gmail.com>
Subject: Re: [PATCH v3 19/19] ARM: dts: qcom: msm8974: add the IOMMUs
Message-ID: <gyrskvh5zu45h3w7qdmdlkm5qjyv3osmgmrdknmbq6lwljhdt3@z37bk52my4b4>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
 <20261223-msm8974-iommu-upstream-v3-19-4a3c5e71e61f@oss.qualcomm.com>
 <7dc137cb-7c17-4e6f-93b8-612a7343d9e1@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <7dc137cb-7c17-4e6f-93b8-612a7343d9e1@oss.qualcomm.com>
X-Proofpoint-GUID: Qv3mvKkbNe_eNH07V3o_27JN52Y5Be0_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA3NSBTYWx0ZWRfXwggVAxv2RWkb
 iBL0+4sbjzE9TpbiJgS3d3++ELRvY8aiTOFEpovQ63YdpjmmbUTOwGKceprA6vlpjB65LktHNR9
 ErYu/XQJHSmaU8nqA+5QdTuNBiz0isk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA3NSBTYWx0ZWRfX76+m6tvdvokZ
 g5hQXb0GUbCshqikEf0kEPiX21fvdanox/V6jPaaOIGGj2VjAp89Y+KBNzW6AO3yDJEWhR9keeM
 UqEnTNK/f8zp/CF3e/4xND3Lxvxkx+REdbSX1KT/QAFInU0q3hpB+lhxLzqjX7FKzb3cffjOijN
 xwOTcJsTqeNx0CpCdXIU7vjQEC4vI4OAWx+5/hl+r6DiP6kjllmkQGytqt+0aRfCkKiRIsXh3TT
 heSQAhwOc86K0AFG5HUSWOnCMmUvvjHYGKR2SRmkAT/1WC2gtRG5FDUmvPKeq5r49Xyy6lO1vuh
 2wTLkxJ4bUHg89Fbo+ADD/37PAarHjW0ogomx8uyWzL+BAfrmOFNPy+UNfXUfoGZXVMKPYk/9h0
 VZxdWJkDDk99jUpDuUFcDs+gcXT51pMmdlz0OZjWUj9gFlvo20ppmnMkHnyHPhElPYVgNnyS9ej
 1UR+FI2yXYO4iOO7FoQ==
X-Authority-Analysis: v=2.4 cv=bZr+w+PB c=1 sm=1 tr=0 ts=6b340313 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=YoQQDMMg8GFRObDApBQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: Qv3mvKkbNe_eNH07V3o_27JN52Y5Be0_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 impostorscore=0 phishscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290075

On Wed, Dec 23, 2026 at 04:50:06PM +0800, Yijie Yang wrote:
> 
> 
> On 12/23/2026 8:17 AM, Dmitry Baryshkov wrote:
> > Since the switch to DRM_GPUVM the drm/msm driver can't work without the
> > IOMMU, breaking display and GPU support on MSM8974 (and MSM8226).
> > 
> > Describe the IOMMU instances and point the GPU and the MDP at theirs.
> > The display and Venus IOMMUs are TZ-secured and follow the MSM8916
> > qcom_iommu convention: ranges points at the context bank array
> > (base + 0x8000) so that context node offsets equal the context bank
> > indices. The GPU SMMU is OS-managed and is described as an arm-smmu
> > instance.
> > 
> > Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> >   arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 74 +++++++++++++++++++++++++++++++-
> >   1 file changed, 73 insertions(+), 1 deletion(-)
> > 
> > diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> > index e405cf754c57..6b50782b22d6 100644
> > --- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> > +++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> 
> [...]
> 
> > +		gpu_iommu: iommu@fdb10000 {
> > +			compatible = "qcom,msm8974-gpu-smmu", "arm,smmu-v1";
> > +			reg = <0xfdb10000 0x10000>;
> > +			#iommu-cells = <1>;
> > +			#global-interrupts = <2>;
> > +			/* context faults are signalled on context interrupt 1 only */
> > +			interrupts = <GIC_SPI 229 IRQ_TYPE_LEVEL_HIGH>,
> > +				     <GIC_SPI 231 IRQ_TYPE_LEVEL_HIGH>,
> > +				     <GIC_SPI 241 IRQ_TYPE_LEVEL_HIGH>,
> > +				     <GIC_SPI 241 IRQ_TYPE_LEVEL_HIGH>;
> 
> Context interrupt index 0 and 1 are both <GIC_SPI 241> here; shouldn't index
> 0 be SPI 240?

Yes! Thanks for catching. I'll correct it for the enxt revision.

-- 
With best wishes
Dmitry
