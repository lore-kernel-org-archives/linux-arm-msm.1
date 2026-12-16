Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415906;
	b=o7Fjnfl3znc2CbzwHoKrqVcYCtvg1DGeJSceOmK1xAIa/+Ogz6cOMqqUoRaNygte/84n
	 deX987D9EiXDyPI/iEGf6+ayMuClJ0Cswlf+nWJkZ/xnuVe5N08O0fMgqnaogb98bpCEk
	 8G6bEYNOgXF3bJh6KkVX7pNjskh9UYhXVqVv+L/zvuVrlqj3ZCXob1W4iilR8BiCy7e6s
	 0N7SCF6NQ9+6UfgjMffYwjmGeYINnkN0NfQYb/Ie3tsWvAlZT6Q9QY+anla0fFEjoFkPz
	 84EWv0Kju/lA1H32Pe7URcpEV2uF1Up7YgosIcEyt41JliPnfT2tox7WhPTTlwEsvqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415906;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yxTofipjck0BgkvEq4MWRl3ANKYaa4/3w5TZlmlhErk=;
	b=Bn1O+7+qGLC0FA2akcggvNajKNXyyItGxi+oI6QCjF9zP2s5B9oRxQLMPKnRiFjI+28A
	 5CJlbZoJPN5K9BaqZAobM+rmuvhv+KhdRPEBZGzoDorLwW9BLikQBNMnSQ3tK64XKiQp+
	 hVETzg8IH+oeVPyXycxzpnv/OLNoPTKkLGoJvGnBugESnPP5pDgwrnm7Ar4/g09Nmfdd6
	 a9HoHT1rYcohD+qRy0NW85BiysC2cbOfTKS8PsbqgxnW2Fv1j+oJ8itJ/Epd0PXeC/mv2
	 hyA5VI7ZnQ3nmn2wOcOyBdpRssBVqfseJvB7+NGa/YsBPYZ4uC0/Osk+5rg7od+sA5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I00X38bw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kk8R6Xkn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B51C606A321
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 10:11:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B51C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I00X38bw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kk8R6Xkn
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BHKR3827993
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 10:11:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=yxTofipjck0BgkvEq4MWRl3A
	NKYaa4/3w5TZlmlhErk=; b=I00X38bwIM5z3COphDq+9Z4eIqE/wZOxjyapYSOd
	mcWwAn3MRBvwpUkJR1Z97z2VerqjFA27ep2zo3+U/P07SoSp255bwfAjmCYMC8/D
	+cfMCb/GXz24mjF76jx5PT8zO2uvz0opjQ0QTtwSnnEWGpXkAYf890oz5aL/+7zZ
	lYCrDeT+BP/lQyDEMJr9ZwQUbr0/oW5fHwLOViG71DYuK49ernPfq1x23nccw7Gv
	tA+MK3N3aCPLrGeyBfZ+V4aA0nGBt+22ggjl8qs7JEVfEbSQg6Ty7hjHhcwLE7M7
	VhTO46CcAcOl3uLvqm7fd91iTzlqw/0YcXVzaKJB3oQbDQ==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f3bqn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 10:11:45 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b56c696405so4721825c88.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 02:11:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797415905; x=1798020705; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yxTofipjck0BgkvEq4MWRl3ANKYaa4/3w5TZlmlhErk=;
        b=Kk8R6XknRLznOJ0sHO4GtCTY9NqYW+Sk2RomMJxHMB+pn0hYK1B4hmQBG0mk8zJS6p
         YFYBJeLYCvcBRdH654iBbDoBmLaH2os2+skBPI8qYPQuQ+ZDC3CwP8qU4/xkwlXDPNJD
         eidGfwb+6thgK7oqG97rIVrniunSkdehvDO/WUitT7Ewc+RXUpcDvZuyLqZh8j6TtYt5
         HNsozpjTcHQ3Z/bul+2jtkt8W4cGp7/oSnG2MWtqOwL+og0p7b4dkJJbvSAScvQTV+HT
         3jhx3vk8H6B3yZ4ReBRmE0Da1wenA7Ae6wpR/xBUjCannFg3kDqC5RhP9VKTj9EVf/Hd
         dKEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415905; x=1798020705;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yxTofipjck0BgkvEq4MWRl3ANKYaa4/3w5TZlmlhErk=;
        b=QrD6VQanqsXXlx0vPq94If7CRwBYrpLg4SXHyAo/fufk+ElT7hRLwi/50S7UCH9izZ
         i4vb0MsTILr6gZlqgf8qK5XEs7CLGv1MQVDieO8IvaHLyaRHR0ApTtLXjaZkI94ki2ze
         zpU4uLipZmLJYAWU833qelj3+G4BtHI/+AUVBY3gDJTDMwv9pqa3azLLywgGzSWfOkKW
         4pDBYdsyxCLDEyxIrqahFlVSbIldBhnrQmsI1/FORogSn3BfN/ek9P/sykyJOkPWT1Te
         PNxPBMF7+LNldRrS9WqHDG70mbncP/NrMj7iaC4qX0CvkuDO8Y9SXQnhE8im3q9+E7xK
         4u8A==
X-Forwarded-Encrypted: i=1; AL+hErG+n3U1YfWrEylRDjXZ8uAK2oKV0RPZCyCKgaVGcliLp+xHPMBAc+e0NPYRmZA6oZH64dgicqYrIdHS6C1f@vger.kernel.org
X-Gm-Message-State: AB4q+uG4OFJDQYCufEASGD12rc0ngTUlW7HKnmfI5P5+6H+yquA+7+wj
	pxdLvYZBj5jUYF3siJ58jZP3aXTaaRu8REY7mc3W2o2r7VdU3sBOMOpE63876IW2FD4bbdzupcv
	aGRa5+1ozMLpCOONIsiXKszIw0p2i81/WoQ82wIZY151/7PNB3EC4Xyj37MrnmAYvh/24
X-Gm-Gg: AZFdTZcLqz2qTCxbA3VVRBsquuFSRHhzYG5eZmvmVjtc1FE+Jyul5UuUMO/UVS58rz3
	Ax6uKQDyhwqD5MA1xccLJBbiRgOkDyb7oeXIxiEVv7kcjQVf1NCmCawz6/2eXeCZfWcv//VXDIG
	tnmmre9JFLTfRYyEypTGKMUeJtwqF1CAaCVGYXkSgn6and7tCnv9Dd8vGxC4EXBJZLibsVYtfB0
	/v4+O8iaAtMJzgYP17p1naMNnrKByUYSCsffl+b53DMGkwH7xRphYBMSI32Lg2E3I4txIzZA0jl
	LOaZHiwXyxQO8oGksCa+fFsCFCDAqC6vb4qa9nP5UAOLQdhwJWmCFejhysKjdW327+nRePUeCts
	JwJsK1kFAHP5I5IAgBk8vAOHYxZI7kMdP5OF71XmccIzD93OB6p6wdgwJmAw52xL0izfubTyO2V
	FSQY8vxIKdpIgZJ8JBqxFjuHHHCA==
X-Received: by 2002:a05:701a:cc1b:10b0:1b6:2eff:95c with SMTP id a92af1059eb24-1b85a0a6961mr2363499c88.29.1797415905116;
        Wed, 16 Dec 2026 02:11:45 -0800 (PST)
X-Received: by 2002:a05:701a:cc1b:10b0:1b6:2eff:95c with SMTP id a92af1059eb24-1b85a0a6961mr2363472c88.29.1797415904555;
        Wed, 16 Dec 2026 02:11:44 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a59c5sm10158191c88.7.2026.12.16.02.11.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:11:44 -0800 (PST)
Date: Wed, 16 Dec 2026 18:11:38 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC] arm64: dts: qcom: nord-rrd: Add lite variant for
 "AD" SKUs
Message-ID: <ayJj2uBsgEmGMKYB@QCOM-aGQu4IUr3Y>
References: <20261211074334.988348-1-shengchao.guo@oss.qualcomm.com>
 <94a186ba-748e-4956-b60d-fc0c552148f5@kernel.org>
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
In-Reply-To: <94a186ba-748e-4956-b60d-fc0c552148f5@kernel.org>
X-Proofpoint-ORIG-GUID: Um7BziJk2Np0un0s2VGdR2tJ0ZUW0AsR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX72/a1lQPqEaS
 UwIbTy0jrMrLEi3M6Uz3nfGCPJpPUDQY/crNptp3cyimvQKxMlcVMXnOlSpJSuE2MsJH69QSC+q
 nyS4J1ZEtjFtAPzXrR85PFFbirDQIm1O2M/Nng15yHAupkeLO1dY3H7DgevA9y9ZkExUkINtyNk
 r8EcZd/op30mYqHzOVCLCyrcHXm/uB3ELa7rAjPBDb7JU8lsqXxYm3w1Lb8/bj+88VB1t3TSfo2
 0eHVxygHJN7M2ZXNdsJpqQXWS616mnPYkJnw6rJFJG4n4M5r4NmdTUTG0KT20LBYZnRNmxR6+Tf
 5SWf80K6+yexAf0X9H71niFKifUHGa2Ehu7Dm03KwioaIg1CDPotjZkp7q3dLNrdPMvU+7rAa9+
 iXiZSMGSIWRx4u8RlWs3fl7sVrYaiMhqPG9WAbQASkSU8sVnJJ+RWk5KS3E+ERcXP4ELOPo8SEF
 DaWLM6M/Rpz6nsiBJbQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX+6oufcEHyyP6
 oG7gvNyPyEZXxTKCLEvDXZC+ns+jyZixDKkTFMQzWIFij6Zm+8ZGhAxEPisSuQbFHA/1++sdFuQ
 881mUvgVujp0IV94b3q7n2zmWDxHddo=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b2263e1 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=-yMIN_lSK6ypswCGlfsA:9 a=CjuIK1q_8ugA:10 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-GUID: Um7BziJk2Np0un0s2VGdR2tJ0ZUW0AsR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160040

On Wed, Dec 16, 2026 at 09:34:28AM +0100, Krzysztof Kozlowski wrote:
> On 11/12/2026 08:43, Shawn Guo wrote:
> > +/dts-v1/;
> > +/plugin/;
> > +
> > +&remoteproc_adsp {
> > +	iommus = <&apps_smmu_0 0x09e0 0x0>;
> > +};
> > +
> > +&remoteproc_cdsp0 {
> > +	iommus = <&apps_smmu_2 0x0360 0x0>;
> > +};
> > +
> > +&remoteproc_cdsp1 {
> > +	iommus = <&apps_smmu_2 0x0760 0x0>;
> > +};
> 
> I don't understand what does this overlay represent.

To boot Linux at EL2 on SKU-AA (full version), we apply nord-el2.dtso
to add SMMU mapping for those remoteprocs. To do the same boot on SKU-AD,
we cannot apply this full version overlay but a reduced one with SMMU
mapping for remoteprocs present on SKU-AD only.

> > diff --git a/arch/arm64/boot/dts/qcom/nord-lite-rrd.dts b/arch/arm64/boot/dts/qcom/nord-lite-rrd.dts
> > new file mode 100644
> > index 000000000000..be1048f90379
> > --- /dev/null
> > +++ b/arch/arm64/boot/dts/qcom/nord-lite-rrd.dts
> > @@ -0,0 +1,7 @@
> > +// SPDX-License-Identifier: BSD-3-Clause
> > +/*
> > + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> > + */
> > +
> > +#include "nord-rrd.dts"
> > +#include "nord-lite.dtsi"
> > diff --git a/arch/arm64/boot/dts/qcom/nord-lite.dtsi b/arch/arm64/boot/dts/qcom/nord-lite.dtsi
> > new file mode 100644
> > index 000000000000..72988aad5fb9
> > --- /dev/null
> > +++ b/arch/arm64/boot/dts/qcom/nord-lite.dtsi
> 
> So this is rather nord-sku-ad.dtsi, not nord-lite. IIUC, there is no
> such thing as nord lite, thus if this is accepted, next commit will be
> "nord-lighter" or "nord-lite-but-differently".

Fair point! I will rename, and we will have these dts/dtb names:

  nord-sku-ad.dtsi
  nord-sku-ad-el2.dtso
  nord-sku-ad-rrd.dts
  nord-sku-ad-rrd-el2.dtb

Shawn
