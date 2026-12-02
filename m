Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214883;
	b=nb++BGFopMF5SIIsVogwcx/z4xPeFKVsUX0gmGO5usbbIM2PHwRZhCgw5O7bXXSeKxqJ
	 FbdCfzsxRqroK5wDFvfQbt//lmU8Z6bkm7um6kJrYysAjudXEiZlcluf1e67Ap3nqeaW9
	 66iQIOmYBOUGlyZUsKXi0HMvze8lWe3lUUu8k+bu1AVa/a8Ma1Yi5tv3VItmxYbpLp+Mp
	 75pPtzRKMxpL96vc6DtKeNax7KTkZd4GSyxM5y/PltCxRSDzQD+/RkGHfBmHe2zWscrHE
	 zsxTnfF1RJIj0e/vTZRSZXb8qb5iZmEW0PyNyUdVU50N6uM2NOey2Fc7Fm8Jj8n6yog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214883;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8IhsLZ/90kK/d205TPnSxCdo0EUTcAR/Laa4zQIt4P0=;
	b=TwnssN8Qh8EJCCEhSMeSGONe/8puB8TAKp+pBsCDovJN0hfG4ZFzj6lbwEaHm7Ba3Jrv
	 e+oK6WwNcU5LrEZ6POCmv+IDP+jGg+LnHoLUR8oqXZocBoxrn39RMCAgseOyZSMaCSD7T
	 s1L/S1Gz4F1Yp8ym1rwTfJkV5a2RcEx24xo12NetVd31rkz5At3XEHjbcvaM7oLMwdpU8
	 dRG0khFFs7uZNS46rA0rtDVqqZPZOzgEZSeLeUOZrmxatP0HAVkLdeAZdQ7lwh07gdPU6
	 eg+c3xRa4vZ9TvS/UaTVjmIbf1pngNA1vuZG16gnFm7muak7QEF8gyAHYrlUquGN0Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OwkOypY6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RBzzgss5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BE3C606A322
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 12:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BE3C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OwkOypY6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RBzzgss5
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2BPGfI018889
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 12:34:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8IhsLZ/90kK/d205TPnSxCdo0EUTcAR/Laa4zQIt4P0=; b=OwkOypY6jCLinKBh
	WnBrveaCbB6gCW8x7GDQ77aN28in/5hI6s0HiPPWsqgOZyavKoSgF5H/l7zk+NHq
	eF7zMSph0nYG1U9PfgnAB7mFXaXlbRoJukFMtxHJjaRezbxvraxH9CGnCnL9+5++
	CspimWvwBGQYWq7BHHjzXuhQay3E3EoT9ipV6mGRNMABRTGn9k8Sd1enhyjVBqoO
	oHFZRRqDmjJ2XAzFKWIW6nbbXvT7mZpz0Ki5VDIDVotVEuk7FC80iAxYxoeqx8v6
	Lgb2Hpu7R+uEk8AKPLTQsbqZpnSPOtGDXpVUNhQ0l182WNo6SrXSGN+7jJdQOyk4
	pDnrTg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k0bhd2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 12:34:42 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8bfe396acb4so8511228b3a.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 04:34:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796214881; x=1796819681; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8IhsLZ/90kK/d205TPnSxCdo0EUTcAR/Laa4zQIt4P0=;
        b=RBzzgss5fA/8znQUGTJ3xCjbDYGXdIEOUXq3dMdbAdwzZ8v/PeEmRilna8zYVaVzQl
         9Ql+iF34O7ZR1zyKVrBQxlNdopIDnEYon9oUd6T82n8BG0lM0NQLqPr2r8W5Uc5wYw2J
         y/8F1mSGqhstCc72b9iRbE4EW9R6qEoEP2nZXv2UztT1lA0oaGX3qe1vUrWhxTE1zpvQ
         txUH8VBJbVMyKFRT80m8kvykhjgEo9Yxd5roVkB5Ff715o3uaQqY9ipQboL/uOYWPo37
         LIr/R/hpLO9bNzVoW289sHHNtfmO3qyTsty3DNeQFqqekiUVJXE9tjtY+2/LnsMRwSTU
         iCkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796214881; x=1796819681;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8IhsLZ/90kK/d205TPnSxCdo0EUTcAR/Laa4zQIt4P0=;
        b=cAxG7f3Yb6rRBUYdhfe7+vgGGhibMK/uHFotDYjuNb5eq/cXE89To5nO1Tp/SIYhZp
         tet7kk7XoZqftJXtbsovEW8VcEjPKi2ymh80JiTWiiMbSvQAmERpEWxZnJhy+onRshZl
         Iqu1gunu3pkQE5lKXRi0JMJKzUd/Zf5NsXQne4cM03kJdFRwrV+Tz/8+BJre4+cv97M9
         meKfC5NptphjfXtAss/ff4OMGArk4dPbcFLjy991MPsNy+DmF03r8tQ0ocE/GFUj8CoW
         9QePEs9SfrBOJVrduNLYAjIuy7/gaJVFKLDP7LyGPPCazHz9VRIq5dYzEMK7wDAw8dzO
         vbwg==
X-Gm-Message-State: APuU4Z/NdTAh2e2SWOwY62m/sJXdVT4PgEyFReWoMiAxNFWkQ9rkQi5u
	ocuinbMFxam6hnc9eT3RNKyFpu8olZ/Y7Dg0XYfH/NWgfGVM7+5zTOSLz7YCgHKSJTuIDG0Yehb
	xU5yd/LsmFSq/tVP9YOQ9JngAsQ3FJsbFralv+qzdo149WpZGOEfRGVkcHAn52D6Gdgi+R91hQl
	QHBHc=
X-Gm-Gg: AZFdTZfkVHmDBBXrLCdVhxbtS/1E2hQbMff0P90TUqXU4gA1UOGUnT4fMJ/rmFW0P+2
	+XuU7ZtqJWhjfhVCnV9Qn3N976oPDWMva4TdES5c0WgghywUsH5pRRCl6ZkOVVB5LcVLqJhew+w
	B3UDttiU+Dehaw2Lp+2f8tIUnhpKHLC5QBzv24MMfoDEzYsBZ9bftl2O4TdP5McUjjtmbN4CZ6n
	BQ3lftiJvumgmdbhXQIIP7kDqaa22xvzAf4feB/ys9j0dnEPEbhYlOED+Fhunx9WWjYkyd1xOlk
	FXkwGF+DkSLRykMkWAOLYTMP1FXLvKfXHiIWHbgmoe5xFSACBJBHRrMdTDtlcgwPXUlyzbghNx8
	paaIxPR1XOd2LjTkeb9DbiYpQU7D5SyIf4j16zBCF160nbHheymhvDny0jCMDXSWjvcDtQxTAtD
	8MlCiZB3gEHOGOjc1PyxQkuZOQtiNmEjMgQdgdnLpi5kq03njDoV5VxoR8KjqUNqo5
X-Received: by 2002:a05:6a00:4189:b0:8a3:23c1:c0e3 with SMTP id d2e1a72fcca58-8c87ded5130mr39957257b3a.59.1796214881186;
        Wed, 02 Dec 2026 04:34:41 -0800 (PST)
X-Received: by 2002:a05:6a00:4189:b0:8a3:23c1:c0e3 with SMTP id d2e1a72fcca58-8c87ded5130mr39957235b3a.59.1796214880669;
        Wed, 02 Dec 2026 04:34:40 -0800 (PST)
Received: from [10.79.116.36] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm22168374b3a.31.2026.12.02.04.34.39
        for <linux-arm-msm@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 04:34:40 -0800 (PST)
Message-ID: <da46bd19-a14a-419c-a212-a06f0f42692d@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 18:04:38 +0530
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
Subject: Re: [PATCH v3] arm64: dts: qcom: glymur-qcb: Add PCIe3a support
To: linux-arm-msm@vger.kernel.org
References: <20261202-glymur_qcb_pcie3a_1202-v3-1-df47f4fee7d2@oss.qualcomm.com>
Content-Language: en-US
From: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
In-Reply-To: <20261202-glymur_qcb_pcie3a_1202-v3-1-df47f4fee7d2@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0OSBTYWx0ZWRfX0lWgFNCsG8NW
 wbqQ6N29OT+4OMEqvkNI0rD038qiHnxQ7f/teU6ep0rNYhm0URYrp2yv+BKkKxs/UepIuYkR/rQ
 6q2wTNaLIVMxWFgL0Krsqu+mFs4Y8PArG050GjBN5cmouvI+pxrRMfAINJ4lhOHlKlzWBiRdAOe
 mz6xcfs3rvvkm9z/Eh7OobTJmO6JY2dmRFt3iuTeFVJ7DdqqZW1sKWM0CepVtGU25WT2Mzr82zN
 bpJlWvrMmFS5f5+3A2L64aQJVc1g+ew2MwBYcwifHz/fY2lh75yZsxFj8hB/Dc2mAprAKjMe/3H
 70ZcL4CwGfFRq4yYf1hW9RY+Udzpn7SU0ukWJAUxKo5VsIn92XZlBp9sA6tfMRvx8KcrTezdiwM
 9DTnI/ZMGRQDl0jIbAUhv1SaoyKQPHai1k0jscMjdXbbnsXayLmt7HaoIxq7xAaol7eF/Euv2xO
 DRg8o4vcRRI15o5WeeQ==
X-Proofpoint-GUID: Nx0O7xKuwKNUhKWeQacwbaBEqGhQ9jwZ
X-Proofpoint-ORIG-GUID: Nx0O7xKuwKNUhKWeQacwbaBEqGhQ9jwZ
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b101062 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=XacW19Y0JvJYgn99H_YA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0OSBTYWx0ZWRfX7xyJvsNAF6RF
 ofh2ESDo2A5VFh/ua+V+aIHOIwJ9kFfbzIa37v7PtenjEmoM7YBbtvd2D3AQGJsT1sL+gFGE5ke
 YMKE7g8ag/vsu0pY9x/65v6cX932z2o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020049

On 12/2/2026 2:26 PM, Qiang Yu wrote:
> Add support for the PCIe3a x8 slot on the Glymur QCB board, wiring up its
> regulators, pinctrl states, and PHY/port power supplies.
> 
> Signed-off-by: Qiang Yu <qiang.yu@oss.qualcomm.com>
> ---
> Changes in v3:
> - Rebase on latest linux-next master branch
> - Link to v2: https://lore.kernel.org/all/20261110-glymur_qcb_pcie3a_1110-v2-1-5f00e79613c4@oss.qualcomm.com/
> 
> Changes in v2:
> - Rebase on patch series [PATCH 0/4] arm64: dts: qcom: Add support for Mahua QCB
> - Drop output-enable and output-high from pcie_x8_12v, pm_aux_3p3_en and pm_main_3p3_en.
> - Link to v1: https://lore.kernel.org/all/20261105-pcie3a_x8_1105-v1-1-d09aa0601186@oss.qualcomm.com/
> ---
>  arch/arm64/boot/dts/qcom/glymur-qcb.dts  | 45 +++++++++++++++++++++++
>  arch/arm64/boot/dts/qcom/glymur-qcb.dtsi | 63 ++++++++++++++++++++++++++++++++
>  2 files changed, 108 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/glymur-qcb.dts b/arch/arm64/boot/dts/qcom/glymur-qcb.dts
> index 3242f8ffbba5..42ef34c2bbbf 100644
> --- a/arch/arm64/boot/dts/qcom/glymur-qcb.dts
> +++ b/arch/arm64/boot/dts/qcom/glymur-qcb.dts
> @@ -13,6 +13,51 @@ / {
>  	compatible = "qcom,glymur-qcb", "qcom,glymur";
>  };
>  
> +&pcie3a {
> +	pinctrl-0 = <&pcie3a_default>;
> +	pinctrl-names = "default";
> +
> +	status = "okay";
> +};
> +
> +&pcie3_phy {
> +	status = "okay";
> +};
> +
> +&pcie3a_port0 {
> +	vpcie12v-supply = <&vreg_pcie_12v>;
> +	vpcie3v3-supply = <&vreg_pcie_3v3>;
> +	vpcie3v3aux-supply = <&vreg_pcie_3v3_aux>;
> +
> +	reset-gpios = <&tlmm 143 GPIO_ACTIVE_LOW>;
> +	wake-gpios = <&tlmm 145 GPIO_ACTIVE_LOW>;
> +};
> +
> +&tlmm {
> +	pcie3a_default: pcie3a-default-state {
> +		clkreq-n-pins {
> +			pins = "gpio144";
> +			function = "pcie3a_clk";
> +			drive-strength = <2>;
> +			bias-pull-up;
> +		};
> +
> +		perst-n-pins {
> +			pins = "gpio143";
> +			function = "gpio";
> +			drive-strength = <2>;
> +			bias-disable;
> +		};
> +
> +		wake-n-pins {
> +			pins = "gpio145";
> +			function = "gpio";
> +			drive-strength = <2>;
> +			bias-pull-up;
> +		};
> +	};
> +};
> +
>  &ufs_mem_hc {
>  	reset-gpios = <&tlmm 250 GPIO_ACTIVE_LOW>;
>  
> diff --git a/arch/arm64/boot/dts/qcom/glymur-qcb.dtsi b/arch/arm64/boot/dts/qcom/glymur-qcb.dtsi
> index 7173ab5bbeba..af9530bf374c 100644
> --- a/arch/arm64/boot/dts/qcom/glymur-qcb.dtsi
> +++ b/arch/arm64/boot/dts/qcom/glymur-qcb.dtsi
> @@ -64,6 +64,48 @@ vreg_nvme: regulator-nvme {
>  		regulator-boot-on;
>  	};
>  
> +	vreg_pcie_12v: regulator-pcie-12v {
> +		compatible = "regulator-fixed";
> +
> +		regulator-name = "VREG_PCIE_12V";
> +		regulator-min-microvolt = <12000000>;
> +		regulator-max-microvolt = <12000000>;
> +
> +		gpio = <&tlmm 26 GPIO_ACTIVE_HIGH>;
> +		enable-active-high;
> +
> +		pinctrl-0 = <&pcie_x8_12v>;
> +		pinctrl-names = "default";
> +	};
> +
> +	vreg_pcie_3v3: regulator-pcie-3v3 {
> +		compatible = "regulator-fixed";
> +
> +		regulator-name = "VREG_PCIE_3P3";
> +		regulator-min-microvolt = <3300000>;
> +		regulator-max-microvolt = <3300000>;
> +
> +		gpio = <&tlmm 135 GPIO_ACTIVE_HIGH>;
> +		enable-active-high;
> +
> +		pinctrl-0 = <&pm_main_3p3_en>;
> +		pinctrl-names = "default";
> +	};
> +
> +	vreg_pcie_3v3_aux: regulator-pcie-3v3-aux {
> +		compatible = "regulator-fixed";
> +
> +		regulator-name = "VREG_PCIE_3P3_AUX";
> +		regulator-min-microvolt = <3300000>;
> +		regulator-max-microvolt = <3300000>;
> +
> +		gpio = <&tlmm 136 GPIO_ACTIVE_HIGH>;
> +		enable-active-high;
> +
> +		pinctrl-0 = <&pm_aux_3p3_en>;
> +		pinctrl-names = "default";
> +	};
> +
>  	vreg_wcn_0p95: regulator-wcn-0p95 {
>  		compatible = "regulator-fixed";
>  
> @@ -434,6 +476,27 @@ wake-n-pins {
>  		};
>  	};
>  
> +	pcie_x8_12v: pcie-12v-default-state {
> +		pins = "gpio26";
> +		function = "gpio";
> +		drive-strength = <16>;
> +		bias-disable;
> +	};
> +
> +	pm_aux_3p3_en: pcie-aux-3p3-default-state {
> +		pins = "gpio136";
> +		function = "gpio";
> +		drive-strength = <16>;
> +		bias-disable;
> +	};
> +
> +	pm_main_3p3_en: pcie-main-3p3-default-state {
> +		pins = "gpio135";
> +		function = "gpio";
> +		drive-strength = <16>;
> +		bias-disable;
> +	};
> +
>  	wcn_wlan_bt_en: wcn-wlan-bt-en-state {
>  		pins = "gpio116", "gpio117";
>  		function = "gpio";
> 
> ---
> base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
> change-id: 20261201-glymur_qcb_pcie3a_1202-ced242461b3a
> 
> Best regards,
> --  
> Qiang Yu <qiang.yu@oss.qualcomm.com>
> 
> 

Reviewed-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>

