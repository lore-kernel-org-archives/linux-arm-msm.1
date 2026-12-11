Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974163;
	b=tHZ0HlXojNw3pfavFlzlCNDNALCcw/HNwq5dqQ80eupIZ3NuWI0/vPpyCZHzJg4RjICF
	 sGjQeOglQoemcgUvujkRoqIzatZo2iR49rVWtricvXu9rT488I2Cb35S5JkzF5d5z/1UP
	 pLir9hlrrm8beGV17Gt4B35tM796IzrImJPyr6kVAVD5zAj04eAxOJu1oiiNQp55y/1kW
	 boAdBtN5YTALgr1pTE3/HKHN6xJ8Ge8K9Wi0LqMiQRy2AdB8kY8FNte4ONJAxEhoGRwoa
	 mnfimlH7KvUVz+gEf2WFB3rxTBkpsBe5yGq1LLFqWqQ1hb7+v7lI+LaLyBKaInGphZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974163;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IAyFuUiGFeCL/sj1LrZ1V6xdrofmgYNF/avVUXb2E9Q=;
	b=rsajcXEPP78+0coHBEa7qhenlS3s04iNZbWUbgAl5YNrlvn/WK8DUycjTGh1qlnZ+nG6
	 PSgVIQT+yOvO8IV9eUNq7xpnQ0WVkMf6gcY9QcACZO1sAx97g26nIJ6H9skerY711PpZN
	 VK8tX/uaK/Oz+XpRN7RXdpS9WVbh5DknafVpfb0BnQqsCcpYEabkDHZZMOezlRpxFsPr+
	 761JqjgaB70b5F4TnpvEW6Kqu4FtjrfHZOpT/YNcef48UChUniKAOyDZYcTOkNmjYBZMj
	 OY2/R0LFgYZuWK3YCsbW2nk+VzjKFIxHwlfrzSOmU+/3gqEYXsVxEgrEw7J8iNO6txA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MCXLHPwp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hh7NnVUF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E0D606A325
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 07:29:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44E0D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MCXLHPwp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hh7NnVUF
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB6IRu23532821
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 07:29:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=IAyFuUiGFeCL/sj1LrZ1V6xd
	rofmgYNF/avVUXb2E9Q=; b=MCXLHPwpD+C7DJCW5lRiXa823iR4b5Xj7ru8gZ6c
	J4rLTlTOOlJp+lX+wRHdOXmhG8wR/2QNw3dJoaSaPoRwBdXwRp0IFTQcitaiou5V
	tc46ilEd6wAV4d1u07m4X5XBcRnYsO40xYYAGy7bvfaoiw3lRYLumhDrIGwWsPeM
	7tM1L3fd1RqDnZgnVnjQDd8iQv/uI33WX23KkxWTXsB/1c0hH8+wQA0V3WHf7oKW
	yiVOxSc/9RKDHs+7n06ldIqh84A+tAkf5yKzH5kpVjbsHXmU4x8PsrYb1Xm6Ccb1
	QZECrzoT7Dy6EgIbJ+M+ceOhDxxoE5/UWx7VgCouYfeXZw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv085w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 07:29:21 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f17334f36fso5657545ad.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 23:29:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796974160; x=1797578960; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IAyFuUiGFeCL/sj1LrZ1V6xdrofmgYNF/avVUXb2E9Q=;
        b=Hh7NnVUFM+G5u6iq18jc0UT0WP5r8qQvI6kT0WhXfCNhRjRVB63b5oL9EPvYW4q0Xl
         0dnnZCvNXtRZxuEKIiewXZVPLqLJ2L4JhXeCQTXdT/kVpYxT5RikJPMduhq2CP00s2TZ
         wwxu4AEuQDO90UcoDRPZvP61xzif1AYteStSNW3thjlo6pQ6kVGjfi/gXHu3/56U4hdU
         GchvWMlgLdLd92I1WKLxcTsW2QbkwN3jbyca/G9RG1Aaj0lfCKYHt3lGqrvltTGLKlpg
         lz3fpolJjAf2HLNawHxuqXPW69cQmLzDPc89QhsJPc14gv/1PorVrOcsD7DP8pprr9+a
         S/WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974160; x=1797578960;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IAyFuUiGFeCL/sj1LrZ1V6xdrofmgYNF/avVUXb2E9Q=;
        b=v1a4wZ5GzzxAAMCSg+s0IWFvULvhciSYRc4Z2KaruBNW9H4am+LbJxdVkGTSlfSvzN
         agHXfH+lnHRMgFQJxhOzBtrwZpiI7bByxZj73+a60gidc1bPdAndUSthRjPeJAlQWE0e
         Yt1Qxl2WJ70C+GPcDb92CDIRF/oatiwrEroNbxZSRLB96cLcks1luscavxfM/DbhlIcu
         hJc0f8M/qcSWS32qB1sU6Oen9tzV0nwAuY/1Bo3Idd4FPR9RsTD2ZZK209sNyxtNcbSw
         9PI6dtTYrwuZlJuM5rdVArV85JnjoMbY1961yod7MFjz52BlGv2R9q6S7R2ehJ9QDKa9
         diZg==
X-Forwarded-Encrypted: i=1; AL+hErH2QKSdugyaFpDNe6bbYsuwQkx0SHUG0wWM/O6eBdYVBBzJccxxogkjkDoGJcIE22MB9XCd4Wx/z9BpMx/e@vger.kernel.org
X-Gm-Message-State: AB4q+uGPevgIdW4SiLdnk5WGmwwwVAlaQMXoBpkSMRkrk+4cIYjp/JVG
	SnvSZKhXsetXxjMhIXrFNNdBw9oATRL5hr+hM32/+GXY4mH9GF0v47Vzoo1KR+VPh0cPqsHGbMw
	zOUvr2cQh9+uPn8q9s8lxAivMnj29q8OqYx6IzoDFA4KSB/BFmc6nzue5m+nbZuu5IlgG836fyO
	Nh
X-Gm-Gg: AZFdTZerci35buIW/ni2RxrGd7xBz/BczAz2yEjN0m2f5J9Vjsu/dSXZ74URdfJ2KRi
	JXu0Zs0/a36OUTIAfLT1hU4qFbnlpqg70Y1xYvt1UNIrK7KouMIOAPl05vkvLN9YmcgwQBKyxSP
	MoVpO5lClcCgac49FmumiL4FzveFKu0EjVrZ9PRnS+aBVloZYsI2Rs7AS6eTD9DmBB/ZC+5I/uX
	ikRoq+4z04fJ3bVY6Nq2wLW7iEVzvznpAhY/isg1HTjQc1zIkMujCgHxOTUPhi3GXgSGtDShL4i
	tFvOkhkirKE3EFI3yHWa1KwV1r3KcxuMl2/uuGbgFPtpeE5SRVOkNWd6civhDgorDUvv073cWdf
	5+X0RMaysFCllrm8fADKEpMAopUNymSYjMu+2SkSBQbLEueEMKjp2yYv0yVS28ut6chnaK0qVF5
	HEqlTTYz79tjV/2SpPc2tVLcd1Sw==
X-Received: by 2002:a17:902:e541:b0:2ef:fb5c:36d8 with SMTP id d9443c01a7336-2f47b8fb994mr17170635ad.29.1796974159741;
        Thu, 10 Dec 2026 23:29:19 -0800 (PST)
X-Received: by 2002:a17:902:e541:b0:2ef:fb5c:36d8 with SMTP id d9443c01a7336-2f47b8fb994mr17170465ad.29.1796974159250;
        Thu, 10 Dec 2026 23:29:19 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990e57sm10223305ad.33.2026.12.10.23.29.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:29:18 -0800 (PST)
Date: Fri, 11 Dec 2026 15:29:12 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-remoteproc@vger.kernel.org,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Subject: Re: [PATCH v3] arm64: dts: qcom: nord: Add EL2 overlay for
 remoteproc SMMU mappings
Message-ID: <axumSG_gloR8IES-@QCOM-aGQu4IUr3Y>
References: <20261210-nord_soccp_el2_dt_change-v3-1-bb20e0b5dc62@oss.qualcomm.com>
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
In-Reply-To: <20261210-nord_soccp_el2_dt_change-v3-1-bb20e0b5dc62@oss.qualcomm.com>
X-Proofpoint-GUID: EH9VEK_JiJhwTW88wU_HVupJKThOcQA3
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1ba651 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=EbmjFad9-Y56oQMUvNUA:9 a=CjuIK1q_8ugA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyOSBTYWx0ZWRfXwt+XSCG9yk70
 nMeHAg/NNTAUGP5MuFnFUarydG+Nz4ZHdUuljCUhbYu9v1YJ7onTGHPmtYFvtgzFtL4IYSNomF5
 7q3pyAe2oGVmosB6z8+u3861L33ztSiSVJVbfQBFd8+P904zdabPljutB7Kh4/5satQ/JBkZ7A6
 j9mHPuEAcjFrOVhDvSjhqB7gGF8ZPTkNnpTebOrfVKObRAFECFT4EmZ5c74XqITsm4pLuiwTPkh
 lU1T2qEzcB4VcIy0J3XiccVimzRNnO0txlrJrfkNLqGnis+tU3HGOBmz2eVCVx4jp5kMojOUNUQ
 Cg6fji56JV/yn57g7oykggxFNwwK1ixe8ZFLI6u5fFrUey3EH/3Lso/OGVDJC7b+aai7pBvrx2U
 Zg1kLkasI4h9RHLAApBRi+GUp50D3N+engiZamJLrKDKVoWozHlV9xuoMr/tsfvAQqcDh88AWeL
 PdKOPMbb3mkeRTkH6ow==
X-Proofpoint-ORIG-GUID: EH9VEK_JiJhwTW88wU_HVupJKThOcQA3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyOSBTYWx0ZWRfXz9bHfNkFi5fu
 Y+E0qHaILUgrTOyHyaYVo1PMjdrYCzE/7gBSp0wZs+qiOXpFByDuVxnZbohCRRQ+kNVMKmy3ZU6
 76dBDrkTS5lHzCGHwiALCA5SvFhrxcY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110029

On Thu, Dec 10, 2026 at 05:49:13PM +0530, Anurag Pateriya wrote:
> Nord boards currently boot Linux under a hypervisor that manages the
> IOMMU streams of the remote processor firmware. When Linux boots
> directly at EL2 without the hypervisor, it owns the SMMU and must
> describe the remoteproc firmware streams itself.
> 
> Add nord-el2.dtso carrying the iommus of the ADSP, and CDSPs
> and apply it to nord-ride-embedded and nord-rrd to build
> the -el2.dtb variants.
> 
> The base DTBs are unchanged, so the existing hypervisor boot flow
> is unaffected.
> 
> Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>

[...]

> diff --git a/arch/arm64/boot/dts/qcom/nord-el2.dtso b/arch/arm64/boot/dts/qcom/nord-el2.dtso
> new file mode 100644
> index 000000000000..2bd816ef8703
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/nord-el2.dtso
> @@ -0,0 +1,28 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +/dts-v1/;
> +/plugin/;
> +
> +&remoteproc_adsp {
> +	iommus = <&apps_smmu_0 0x09e0 0x0>;
> +};
> +
> +&remoteproc_cdsp0 {
> +	iommus = <&apps_smmu_2 0x0360 0x0>;
> +};
> +
> +&remoteproc_cdsp1 {
> +	iommus = <&apps_smmu_2 0x0760 0x0>;
> +};
> +
> +&remoteproc_cdsp2 {
> +	iommus = <&apps_smmu_2 0x0b60 0x0>;
> +};
> +
> +&remoteproc_cdsp3 {
> +	iommus = <&apps_smmu_2 0x0f60 0x0>;
> +};
> +

.git/rebase-apply/patch:94: new blank line at EOF.
+
warning: 1 line adds whitespace errors.

Otherwise,

Reviewed-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
