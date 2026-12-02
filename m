Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207384;
	b=rlOvEvpxJEhFvyAC9zm4T34rv9etcJ3Br46si9WVEacJulr16VFfeXf7+JBkY2Qwjg3w
	 SwBycgFLD4bMhBjxKcKuXz5TpjehQqNaQyeldp7x8feVQ64A2nutNMudXtANTV8LI57W0
	 mWyJabVAQbdXxz668T7mB9RO82eWRfnBGtnzqEt63WWHIE3KOCBCViQ/mcezwLFJhPWby
	 JC1VW6F9ssI2dElPAS3TK8LXvM2U1722HGkkuynCtJjzzL5qonfqSkm8iArNqVYFXjQm0
	 8jIOmpuDxR8nVrkKIqHCPOLRRJsXVt9SQoS2ZcYj7Ov2W4AMLKs7ycfM7WMKIXnK8vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207384;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NHzmvH8vOkjRjpp+Mf4MBGk/XlgQ4dT1aVbFBFgjbw0=;
	b=elPciRp8/eVfpIrrOrva7S1YzIH0OsCYskMM2I8xaZTJZYGNbkIqgUDcrepO/Hvi1UNb
	 c0IjEBsdcfm1ZVKYFDXjdu+jwt+/kwf9WTzKpZCrF6RYttrkiSG8uowl64qGMZLBOTVkw
	 hAZYNwy62mKI1814nZ6TGnNVCpnU/pbpFcbSOtIIScA3LK0H8S9FNDGMTZoxRpu8j8QXB
	 DEZnfmIji4bjpUOUWcJ5itptPawFWXaGH45t3GX3I68sQGUWWkaE1CqcYz8686u2EkSnH
	 3jQ+Eq8Ug8lXqXGpTy2CmbCxu9IcAN7Aa/NtRrMQH3GXxh7BmYbp9IxXADoacCRnq3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E6LOxZcd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DIgB5fpt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B99606A684
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 10:29:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37B99606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E6LOxZcd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DIgB5fpt
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26oxql267766
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 10:29:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NHzmvH8vOkjRjpp+Mf4MBGk/XlgQ4dT1aVbFBFgjbw0=; b=E6LOxZcd+myJPfKJ
	U0LGCGcsFeL9T5sNWP/Uq4d3AwZ3gtcFoPrBSEagK0S9uPNI4PVBcC/MfqjeuoqI
	FOTo9hol6uRPw/Q2oQFkRl7qUEZRXXzEmexc9pG/xe7v8xlanR4p1L0lskUnmF4p
	CXW0TqYVa75zKkgvd4Htgr0GeesLrtW86eTR6sHnGsAfg4/KoRGC98rPuV6UZ0+/
	4quqKWNLbKIdkDsJfKapRVt0xL5dbEfRCPeS9eUZ2SAuhOkk/xtPGweA4hwjtIhz
	YvPWvtXxWMvkdMa4ewLp8Gu9lskmWIHb2CGcG0BwAGKptWwDWxtpX+2zWTaEVchW
	icyf+A==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3ax3gxv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 10:29:43 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d3ad11f50so18812871cf.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 02:29:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796207382; x=1796812182; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NHzmvH8vOkjRjpp+Mf4MBGk/XlgQ4dT1aVbFBFgjbw0=;
        b=DIgB5fpthBAjCVrY5Fz/RpVrDqifg1I9xZs7Pmta+WgbnPws1QN+GNsUQE/vV9q/es
         8NYo03IUySZchRYiXlXPRMzY9wtuBlnfn1Iczg5Do5yRPp1ootIuFriEDzbYIVY8hdML
         qt9mPz93CEStRKJQyojJLUnAM9+tt6F8OkyoRd0k8Ut3PqgOKWb6TAX0cI8xq7YHOvfN
         vwSIxLwf2szS6ZiRskrUaouOE7JA/xnFMx6+pBINd6RWNmBoJnrpVjSsnVIMlPozAE1M
         vk37rm4N8evjefayi572jcJ84sSgok+BE2Q4BluYo+KB5SZhFKb9WukCrE2yAAR6SYiy
         50iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207382; x=1796812182;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NHzmvH8vOkjRjpp+Mf4MBGk/XlgQ4dT1aVbFBFgjbw0=;
        b=QdoevFsNOzWMfNt0klcWTi1R+BMHgV9GYvRfDpR2vbCtUCuQ+n3QEtsb6pWGgPD3+A
         BeWY0Ds/jfIrwZhxQaFtSteWTNq4D+2YNnbXqI5oFuUrGK1hj0jn18Ub4EqAVwI03XAm
         e1LgMCmgaP0PQSXYH9qky077jq0xoMcOGEwoSk33mNx/pDDNpoJFKTfcivGAYy+WruVu
         EZ7ED59cFtwUlXboQo4K7pE7wdJYDH3+73BrfcomN3Ytkw2K0M6hn9oO4t+VppyGzZGs
         SQTJNK4+lYRdYcw0o26Dg986Dh1hTDNPEHfkSMEgVTNACLNw+O19RbYs1nhm/h8eCr+T
         WMjg==
X-Gm-Message-State: APuU4Z+bMs+mpyAcpKA5niLXU2MxEjK9R5wGwOTfKthJbMIza3qkR657
	0SBYV2Xb2iETH6BmLALC7PWJ+nIDqyJbnKNPelzRiOXfPfjLXJe/3LiyS8lXvhFh6Rbd5qt/oZI
	hhP4LaE8aUiUd+jVE7/D+Y8GDJT+E5M+PflOHalTh7xEPrFiAi2m86twdRtmXB1h5Ewyg
X-Gm-Gg: AZFdTZeULugCLLxQPnEBqcxjhDfqYW09yPbFnkhLmAguUKIANBpzeWZWAaYij4/3OmU
	c0eSYRryRwgo2jGurraqDyyutkkPXeylfsHZQ1ub81I3DQqLkg2J9VY+4poR4EB7cwWJab+B5bz
	kgxNprK6lFLrl6OPcmuPS1kIcf5L/kOXI0DXJyYE2QupVHgtq32qj13Fy1MxZbRWtVHXGYb4OYY
	SWtUnzgRaci44+LBP0Otjk1wfQISQaRu5UvmdtI1pGwElYsg1kzw8GTI7RsL+lxy5LoYiCS1iDT
	zGWxk7duEtyl5zyuP3rQmlrFKDpVAPlYwN2X4j/LywxDh5CPfax2vR9Kg5vSLbXCS7DkPO96Rxy
	5uaBerWauow27JwBodd9is1WYMzmFrAk0NUHtr/gC4YrGI3Pj+fO0GNggCrxT5Ym9nOtHcg==
X-Received: by 2002:a05:622a:e409:10b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-55d768cdf01mr690209411cf.2.1796207382230;
        Wed, 02 Dec 2026 02:29:42 -0800 (PST)
X-Received: by 2002:a05:622a:e409:10b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-55d768cdf01mr690209221cf.2.1796207381682;
        Wed, 02 Dec 2026 02:29:41 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea28f4sm1371317266b.33.2026.12.02.02.29.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 02:29:41 -0800 (PST)
Message-ID: <be82cce7-abee-4ec6-9350-8dc22968044f@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 11:29:39 +0100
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
Subject: Re: [PATCH v3 2/2] arm64: dts: qcom: maili-mtp: Add WCN7850 Bluetooth
 support
To: Yijie Yang <yijie.yang@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261201-wlan-bt-v3-0-c09de113daa1@oss.qualcomm.com>
 <20261201-wlan-bt-v3-2-c09de113daa1@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-wlan-bt-v3-2-c09de113daa1@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX/1VkY7FRShYW
 dwIdhkxFkmFeAA3dVsaxirsjj6kDkExsdM8j96G30dwtvOEkj05yY3NQY+rtiQoC9V1Qk1e7q47
 6qKXdvQdPlPhzpWFhPKMsJb/PIEygsM=
X-Authority-Analysis: v=2.4 cv=J5s/fwnS c=1 sm=1 tr=0 ts=6b0ff317 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=QLAcEuZ4_GruktJ1FCMA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: HFIWKZ5lUyJo60Gkr3BF0bBD4I9G5_37
X-Proofpoint-ORIG-GUID: HFIWKZ5lUyJo60Gkr3BF0bBD4I9G5_37
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX6bSQbuG51qj/
 B5b/+CndedW6Sop1oeTjp0/gdA8s/qPI9WcNwDF8Cs67f1rLRCPvvsau1moLqNXhrwWODKPk8Fn
 IJjKBelJ5y4KXDirWzdTfMFylMZSwgQS0TVZUmneIFDIad8DuIzcEAjrffC1JU4maaanLQ/ys6q
 PtJALkZSHksrPhXBlMEHvzPC8QGH2+sKm1DslLuMFL0nKbgC1ajkVjkqLKpLkpiz4W0miA2yey3
 r8XmLmSeUUY2qc2pdD8IPaYYk3l9BnDUk9ZsoqKDx9BpqoI23leLViUezYWUl5Njd87oozSgd2U
 FfNIFw//LWXWG7G9x48YNgGo0x/7qutGLU8gFaI6vqpHXjjYFWDmsJjIXb3KKXF0FCH+6Dwvjy9
 5ffz5XUry203o6UfHSdpNz5mt2qyrBUUyEqdiReuQ4irVtsIhAMM+rk/Bt8/DP4AXndbCugs5q6
 qhi/g92jx2yNyPqUlOw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 spamscore=0 clxscore=1015 bulkscore=0
 malwarescore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020041

On 12/1/26 7:04 AM, Yijie Yang wrote:
> Enable WCN785x Bluetooth on Maili MTP board.
> 
> Signed-off-by: Yijie Yang <yijie.yang@oss.qualcomm.com>
> ---

[...]

>  &pmh0104_c_e0_gpios {
> +	bt_default: bt-default-state {
> +		pins = "gpio6";

nit: please keep the entries sorted by pin idx

otherwise

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

> +		function = "normal";
> +		input-disable;
> +		output-enable;
> +		bias-disable;
> +		power-source = <1>;
> +	};
> +
>  	sd_card_eldo_en: sd-card-eldo-en-state {
>  		pins = "gpio5";
>  		function = "normal";
> @@ -999,6 +1013,24 @@ &uart7 {
>  	status = "okay";
>  };
>  
> +&uart18 {
> +	status = "okay";
> +
> +	bluetooth {
> +		compatible = "qcom,wcn7850-bt";
> +
> +		vddrfacmn-supply = <&vreg_pmu_rfa_cmn>;
> +		vddaon-supply = <&vreg_pmu_aon_0p59>;
> +		vddwlcx-supply = <&vreg_pmu_wlcx_0p8>;
> +		vddwlmx-supply = <&vreg_pmu_wlmx_0p85>;
> +		vddrfa0p8-supply = <&vreg_pmu_rfa_0p8>;
> +		vddrfa1p2-supply = <&vreg_pmu_rfa_1p2>;
> +		vddrfa1p8-supply = <&vreg_pmu_rfa_1p8>;
> +
> +		max-speed = <3200000>;
> +	};
> +};
> +
>  &ufs_mem_hc {
>  	reset-gpios = <&tlmm 226 GPIO_ACTIVE_LOW>;
>  
> 
