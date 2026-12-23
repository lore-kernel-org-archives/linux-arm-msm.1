Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015817;
	b=HrCTqDbmvAj8+cuk2qm6wURhr0pS89JvGNbaSRIP/842xz8kestOCnT2Xm49UgLL2hNB
	 8aD/SuzyDDga3Q9xbWueMRHMygizwGVD8uCL0a/shxebI9NRWdtg78hzfvtaLf5/aaf+5
	 4y5U50SZhH68Xuggtwda4YuaRnvnklW2gESH6l4y0EQQqBJu/i1TN63gYCcPaY81sTEs1
	 9tB3crZMxqBaBNWV/07IeQExjnx7UiKXGeKLd0Rb6ARAgRiWts+3DKNs9bsHB1mwQxTSP
	 JQcovCwY9X3s3nDsdtZGItG9nFmJAcdAgiIv+nAKie/DDDHX4r9clck+tfXh/+He9yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015817;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TWkqfby7U4qSjCleiG97qll3a4LsESLoTWBvJJhGtIo=;
	b=dHZJBBepKPTlqrAboEuEQpH6lF8E6szGsrUfjNDN0tyjRIOoIJWqmZFA7OmpAmayFbwq
	 FuU9badihbIsrSSoR3NSXxTu7MV+u+NHZcvWxDHoqk2u3PqLdL8eDrpyaKD3E8szsAWJO
	 vMUL5WwZmpqUsSxk7QvN48ZSExUi2D3cw0FZeAvC78kbRWPl4XtyxjNZxQ2OoLsZZ5f+u
	 IQmrKtibwN87vHZ5idlOYPM80cRRN5fCngW0Y0Xdto9shgmjru3qULfnBgNp0k117hUcC
	 NN2pbwPEOGrwvbkEPzNkrA2VFUL5oMXNW8F87KPLgXUNkQyLoL+3OMUckjvnzIB2+Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GVKqwGIe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IGXjwh9Y;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B2D606A334
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 08:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4B2D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GVKqwGIe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IGXjwh9Y
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pLek3637623
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 08:50:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TWkqfby7U4qSjCleiG97qll3a4LsESLoTWBvJJhGtIo=; b=GVKqwGIeZIOrUg91
	GBooDWkRFZcVl0Qyp4SV0J2Lsork+i46iKw4gXTrkCTYjkVF//Rr8NH3O3SPMgei
	shrAyimu3FEPQ0iMsT1O/NrwU6IS/ntBPOX/asHN5yZjJ5Ss0f5wlK0inpMVxG1i
	V7ZWs/xbJ01kyQj2+0WlbFoPGAmek5082wsBF0Xvr2MF6npkRJtgAc6uZGiawsTA
	SSBiQAGmXJ3/OosDSoMEe+Q+mX9joHlFd74Wf49bQIE1QRrCamp/OkT4+SDuVTX3
	k3m/IXEuxU1W5ZnOxg2hlGZTcTvPQk+pOTOmiO4vIt9jniZcZ9LNdYe6YK+mSf0E
	5qfUJA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr3jp1kg2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 08:50:15 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b9b67a813aso1915367a91.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:50:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798015815; x=1798620615; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TWkqfby7U4qSjCleiG97qll3a4LsESLoTWBvJJhGtIo=;
        b=IGXjwh9YgFTdiGLkidyNb/7A8iLNm2nTSeJZ7c8yLR+M0u/SRxkedv00wocLD+tegL
         Gqy1Q0aTgArmnfrPYYK3PIQ4LAcVe4QVcPdvrTki8529k38lFuPAbKM0Z7KkXnhXst+c
         rCar5Evj+Ei6vsixhwLu7AsXn5zWh5ImiQ8TESxIWoQ/f+fSYqsG45pJQlblIo8AxSfi
         HsiEpaUySYrxKALrmVTeTTswA3BHT9meAM+olHMLJKkU+jKC1Lv/XMn/NoPXInIOFQn2
         G7+deQ7E0y4PSDvdb0W3WXGr3rOlJ8qK5jpnNXYxjbw2BieEgPOt6EgGg3eGeJAteq+P
         MUAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798015815; x=1798620615;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TWkqfby7U4qSjCleiG97qll3a4LsESLoTWBvJJhGtIo=;
        b=h68hfCxopny89fQwGqwchwsKNcFhPqL4i3WvgdtNJzFW+9mK4zeMa8rZoU3gHvUn96
         Q4jGe6oHOLJYrnLVfbRQHWl0/kF+CJhAh59U5mpBGS4npJole9/7Be3kCD1C/PNDI/W7
         E71R30WbTbJJtSJ5lUZwr4JEes2L2vyF/ACxX1F1hb4dR2M2FKoDmzQT4CDSzl+luIi7
         Jy1rSouZkfC+00u20ysWA5lwJ1DMmA/Zkx0zbl9pAL9pV+XTt4p94ehN3cKtPKUUFgWO
         H9dKwQVx1Y50aHgFGQhLg3qlkAgJlnFdB3BqiVI9G9MdD6Ie/tY2zUMkk6u/gvMLCDGn
         6sGg==
X-Forwarded-Encrypted: i=1; AL+hErEKu2yA6gPYrtk5g4KdCvhyq7AyfN55unA/ePJ4SmenawI3eux0c+TY00PklTxDmazjaaIBRjIDnFtr0sD5@vger.kernel.org
X-Gm-Message-State: AB4q+uFcjWYCwLdI66n5wZmEuFKNW+bSAsaqP0t3xWdIWuwLuUr+nuDy
	n+EqJm//Z/SgtQFhaLatLEjvfpG/rscfKR25N3tHGQIMubOciuZmlSRJiPmBxYY5e79e44qfIPl
	hKvj2emNPez/4vqqe5lRm5ur9sqOB11kM31Bi4rXbPyw71N/UwlStEWbLsGvs39Srz9DD
X-Gm-Gg: AZFdTZcTJpyeWuXZrAde5lcz8uF1EJue9sOjY4G4WtaKJD5BFV3ZnlwV+uWJlvGe+O+
	uhhH48W9viIj4ksGoNvLxCg1cqzNFIHK2RjrwF7sWPZcHa5JPDtNyrtQMS7MKqyBHHc7ZBr7Qc0
	7RNHDC8cFau7Qo5pIlF8KLNkNu097nYPQsCUXb4iM39NBQsnRlZEKNrJZcHtWbkiQEw73bgADWt
	ErcuDea4t+m+t4g4eSGql6lIBiHc3n3BhbMAP38RRi/THymmkz4DCPcQkbvykb74x8BSFvdp0f4
	nXh0ouKpsf72LFhV0pilDR+oeUtc252QzXHDr6hrNWq3PJ8kOr+3phQan49dEhKeJIHjeOjhqOC
	nkwL47enN65d5VY/jHkpN/I6PhBIO84+ZEB40r4WwU0pvvwXkDSU+BIADaIoTAice1K84eZ3ruX
	hThNZFW+bnkTNmCTC+hoTZPNkPvNBqBjRevR+mWVt5
X-Received: by 2002:a17:90b:1c86:b0:3ac:ffb8:183b with SMTP id 98e67ed59e1d1-3bbbb7e08cdmr4265925a91.51.1798015814577;
        Wed, 23 Dec 2026 00:50:14 -0800 (PST)
X-Received: by 2002:a17:90b:1c86:b0:3ac:ffb8:183b with SMTP id 98e67ed59e1d1-3bbbb7e08cdmr4265892a91.51.1798015814067;
        Wed, 23 Dec 2026 00:50:14 -0800 (PST)
Received: from [10.133.33.204] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd376a0c2sm5172258a91.13.2026.12.23.00.50.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 00:50:13 -0800 (PST)
Message-ID: <7dc137cb-7c17-4e6f-93b8-612a7343d9e1@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:50:06 +0800
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 19/19] ARM: dts: qcom: msm8974: add the IOMMUs
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?UTF-8?Q?Micha=C5=82_Szczepaniak?=
 <m.szczepaniak.000@gmail.com>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
 <20261223-msm8974-iommu-upstream-v3-19-4a3c5e71e61f@oss.qualcomm.com>
Content-Language: en-US
From: Yijie Yang <yijie.yang@oss.qualcomm.com>
In-Reply-To: <20261223-msm8974-iommu-upstream-v3-19-4a3c5e71e61f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=X5bHu2Te c=1 sm=1 tr=0 ts=6b2b8b47 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=lmcUDJz8gdgzC2CIjksA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: ow-Ly2Y8Ptsnc2D8hEYVCZIq1YqSwK23
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfX1l1A0EKPdVil
 LE0YPrGRAmeDmMPCH8TxjxHqaGhoWylzbAA7HEcTVtzWkoIE2gIrj5AdCGykH+g1+QsZQVtiyj9
 9j++3MFZrtotY9qWOPYDNP+9pbx6aDU=
X-Proofpoint-ORIG-GUID: ow-Ly2Y8Ptsnc2D8hEYVCZIq1YqSwK23
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfXyy/jECovnMmk
 Mzlkw53++NDSCZZM6RdYp+pkoobJl9PlPvguGJtxRqGmsuq8H4Y/DT4JzZgQybznyHEBTVMl8ue
 ei+tT+HthS2jESyz7zxtmJ723dTY+3My7CJTwnX39H9YDuwHAvHhUY5AXm9h0ai1HrMj1B1pCys
 JAqzn0E+DGTPf8J+SkIIP+tzreV45Ieu3r9J3l78/462E0V2uzm4sepopLOSxo0y5iiFiHzfcTW
 pjyO4RLCuuhYimmJ1q+lab1p4PdWLOrllpqBTBDdT0YJuGx2TEDNmtsd7B4pUjMxrXuMO5amYeS
 CVwXEGM+px/4XjvFKikV5NBTlRe78AJMyc1SC6oCbzJtJb50CZ6D1XI2Hvb0/MjSXcBPoMulknx
 tKxZOkoGGDsnSsvoTGiXLKwN+RsOCSaXCHJERKsUhUbBBMKsTytP+nN5SR/uJUgwZIPByztgAhD
 YDMz4VcOJULYCIdXxPg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 malwarescore=0 bulkscore=0 spamscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230032



On 12/23/2026 8:17 AM, Dmitry Baryshkov wrote:
> Since the switch to DRM_GPUVM the drm/msm driver can't work without the
> IOMMU, breaking display and GPU support on MSM8974 (and MSM8226).
> 
> Describe the IOMMU instances and point the GPU and the MDP at theirs.
> The display and Venus IOMMUs are TZ-secured and follow the MSM8916
> qcom_iommu convention: ranges points at the context bank array
> (base + 0x8000) so that context node offsets equal the context bank
> indices. The GPU SMMU is OS-managed and is described as an arm-smmu
> instance.
> 
> Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>   arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 74 +++++++++++++++++++++++++++++++-
>   1 file changed, 73 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> index e405cf754c57..6b50782b22d6 100644
> --- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> +++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi

[...]

>   
> +		gpu_iommu: iommu@fdb10000 {
> +			compatible = "qcom,msm8974-gpu-smmu", "arm,smmu-v1";
> +			reg = <0xfdb10000 0x10000>;
> +			#iommu-cells = <1>;
> +			#global-interrupts = <2>;
> +			/* context faults are signalled on context interrupt 1 only */
> +			interrupts = <GIC_SPI 229 IRQ_TYPE_LEVEL_HIGH>,
> +				     <GIC_SPI 231 IRQ_TYPE_LEVEL_HIGH>,
> +				     <GIC_SPI 241 IRQ_TYPE_LEVEL_HIGH>,
> +				     <GIC_SPI 241 IRQ_TYPE_LEVEL_HIGH>;

Context interrupt index 0 and 1 are both <GIC_SPI 241> here; shouldn't 
index 0 be SPI 240?

> +
> +			clocks = <&mmcc OXILICX_AHB_CLK>,
> +				 <&mmcc OXILICX_AXI_CLK>,
> +				 <&mmcc OXILI_GFX3D_CLK>;
> +			clock-names = "iface", "bus", "tbu";
> +			power-domains = <&mmcc OXILICX_GDSC>;
> +		};
> +
> +		venus_iommu: iommu@fdc84000 {
> +			compatible = "qcom,msm8974-venus-iommu";
> +			reg = <0xfdc84000 0x2600>;
> +			#address-cells = <1>;
> +			#size-cells = <1>;
> +			#iommu-cells = <1>;
> +			ranges = <0 0xfdc8c000 0x3000>;
> +
> +			clocks = <&mmcc VENUS0_AHB_CLK>,
> +				 <&mmcc VENUS0_AXI_CLK>,
> +				 <&mmcc VENUS0_VCODEC0_CLK>;
> +			clock-names = "iface", "bus", "tbu";
> +			power-domains = <&mmcc VENUS0_GDSC>;
> +			qcom,iommu-secure-id = <0>;
> +
> +			/* VENUS_NS */
> +			iommu-ctx@0 {
> +				compatible = "qcom,msm-iommu-v1-ns";
> +				reg = <0x0 0x1000>;
> +				interrupts = <GIC_SPI 42 IRQ_TYPE_LEVEL_HIGH>;
> +			};
> +
> +			/* VENUS_FW */
> +			iommu-ctx@2000 {
> +				compatible = "qcom,msm-iommu-v1-sec";
> +				reg = <0x2000 0x1000>;
> +				interrupts = <GIC_SPI 42 IRQ_TYPE_LEVEL_HIGH>;
> +			};
> +		};
> +
>   		sram@fdd00000 {
>   			compatible = "qcom,msm8974-ocmem";
>   			reg = <0xfdd00000 0x2000>,
> 

-- 
Best Regards,
Yijie

