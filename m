Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129530;
	b=BVPaHBCYfxlWlWiXPa5r+FyBn9uN9ujt/PdNcfQX1cOwJd4qX1aqnvzLmnn2sDErox90
	 X74fBO1Y93JYEbwQudZ8ZEJBh1/XGK7T5pMe8hdteKszTQjUNbVJqXAa2gU1FgASRiCXT
	 jWESAXj6GLyptNCq18k7fVtBWZkGX/2ZvwnYwrExPNbf9c3Y2twgLReUiAKy00jZN2vf8
	 gxr1fA7qd0RUbhGaSH3and+dZ7vDjsxm9zAAMJoMqsWCtZJM+A7zsAMcmSZjz34kkCRJV
	 5JK2eeThb1hpF+ZkP8h0k+6t77zZ1RaiXYiFNZHj8FWgIYo9PHprw3kwExUCFrQbnWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129530;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5aHaCRw8SemeZc/HZWZNmCo/LJHSs0wgf9uIsjlFbAc=;
	b=a4GQWfDlzRYGpTPYHtbBFjEmbPQC4G7ow5PCQ8RyFIy88B6MgADFmkWkQKyeJRCTznfP
	 JZY2w99Y8G1XWE/gl15vB4LEZwP6ffDh+9DBg0r2U0JeUQk4PyvF4P/vHZ5R4HqwLWz0z
	 1CU3ykphJdO4VTHa5o/aCa8KTPi8poyrB3hkIr2rLgWxo6XqlrTrESK2nMMWUYs4hKd+s
	 8+OUx//0XK7gPbrm4VaHptMhgil+nb5uZ3FX7PTK4t6dgS4P7+32fpuKkhi7uCGEk2k8b
	 KdZarg6iWWUIqSjfZI6+cj0p3dl6wWc70I5igjPdv0J8edVyzpLpOIBMded3hgX0rhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="JR/2Vh9a";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=adPrYf2u;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E4D3606A33B
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 12:52:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E4D3606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JR/2Vh9a;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=adPrYf2u
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AsRJx3716859
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 12:52:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5aHaCRw8SemeZc/HZWZNmCo/LJHSs0wgf9uIsjlFbAc=; b=JR/2Vh9aDVz1Po+1
	PCx77awCUvdappWvwsW48tOM/QdGQLw236o/YiG1B4kpbO0xhXv65dU/XB7zjLdE
	bzY8aOc6dRjJyYJWZag/USxyG2dfEQkVeaQLyXfOhphoOUZdXP4Ax/9Ad2rp9HFl
	V5WkMTs0aHS/mnik19Jb0kGW9LfNipsE2NoaNkgWvDaQfFCuxsDMmXMrSFku0Mj+
	lZe8qI0fI7snNa47EkHCRIK6OwbPDcZ1F/ySpTTBVE5YCHfWmYog5yYt+/zbx1hf
	Z3juFDt3dqP4S1hVEhMuVNV4I8k3bl9QF9OvevB1J8zEAa4OKB56hgIq+2QdQCVa
	Jlp6eQ==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9vw78eed-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 12:52:08 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2cabc2086so394603137.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 04:52:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129528; x=1796734328; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5aHaCRw8SemeZc/HZWZNmCo/LJHSs0wgf9uIsjlFbAc=;
        b=adPrYf2u/64vz+fZxc1HJ0tegGlURaDivIb9rleCDSETgDlGgwMQdai5ZKtqOlyxwf
         eACh/d4at4m4KhmKKK/x3urVdmLpRSUs2XeSh78qg9MptRBMsdP8/sNrBDrYwTW6EchL
         O4aff3BIyLpcL70CP8oRa0dRnvlHXJSQ8gBNOVYrYTkGCjIuE0CTnDkWloaB0hj4WZko
         nv8vmJ5OxSaJuGMNvUMElu237hU8Lwi5lEbfg1ddLONHWj4HbA75S7WqDBZ4psaGLIsk
         TnKU8RNm5RzxHxYDOUPQsfCE8XetgB/d7FB3vkR+IlGqVZDW8fLmVugvg6BumXmxHVpN
         epFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129528; x=1796734328;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5aHaCRw8SemeZc/HZWZNmCo/LJHSs0wgf9uIsjlFbAc=;
        b=QDckSeSEBxjS+8i4fCMCuTjVDKM4pxj+zToGsnUE0gfhuwcUq56mdysE3bTekvlXVg
         uVZxzcYGpLYqzRFDzBNiuXgykcBiMWnefb+aYjZBApg1j6J7WS/7LkqVdMpQN5+ewXj0
         jIlSeO+rhlphOgAqY3VxBQZgF3GCqHb4AFR9fQfXCJD6Yy8Zlu5xFn432yWey3CRmJsz
         r6NFenli5Pn2wtyTBIK5J75Pf8DnHvDzPgvfcq2Jf3PHM1l7UjWe3uthocRE58tknVKG
         B1Cc1pvMGURtZnGOOvxQ6nY44qXPrk3eMdUhJ3ZbB/9x45i0X9RzE/a8lZjFUkdbI49y
         coCA==
X-Gm-Message-State: APuU4Z/5Sdbg22sp8EfeuL3MvC2rrFJGviB5gHy78GsqBh9QKB8NJ/Fe
	LAh1sx9YXcOHWir289Z/BXtWURoczAytGiVuvZmfSvSuuAZQdBQ+XExnJCMRMzDdrYBuDiBlT7o
	92LTtGfXgJOL5hJJuRPxFHFISzU3GYG9k1I/gK/zy6jnNJZqw7C9qTJuM0xLeneFpVPQY
X-Gm-Gg: AZFdTZeIMvCJLkpnnZdS6X6zDeexmbEeZl+mI+5hFbb3RG6uYY8mfAupmb0yd2zcO2Z
	8rIXexHhsuNlkXT2/6YspdVUDvHvXOBdyRD2AWSyevktETeZRsv1q2Lmyn4IH+TAW2MHmjl+trI
	8XhiMuo4bNFGjEF2KJVfWhsRJfTCEBPpPZ+jVUtitNho6ZwV9ApwvdcbqYSo3F9ofgC/B1ZaK4O
	K0XxrWNDzSRmsHdN+v63rF4Cw1YfxHbgfpcMiHjL99cO4F7oVIqNPdRG2t0nQzLtioH7L8nWawp
	270DRQ5iqqg37WRelCuwnOG2n0aBocOryA2lhju9xJEHvpKo/L8lOav9ZNVjqPAnUCV1+0Ype2j
	/LEEwL6HQGqkNGCFm5cX7x0EtfOXj76E/wZwCYfT3b8nk0+Z7yv/MZzCJXb2IbK7gqQZ66Q==
X-Received: by 2002:a05:6123:424b:20b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5ee8adf2d02mr25521703e0c.1.1796129528219;
        Tue, 01 Dec 2026 04:52:08 -0800 (PST)
X-Received: by 2002:a05:6123:424b:20b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5ee8adf2d02mr25521672e0c.1.1796129527739;
        Tue, 01 Dec 2026 04:52:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea6e29sm1232693566b.43.2026.12.01.04.52.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 04:52:07 -0800 (PST)
Message-ID: <bda97e0c-2fe8-449e-9c73-1951c03fcc13@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 13:52:05 +0100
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
Subject: Re: [PATCH 2/7] arm64: dts: qcom: glymur-crd: enable WCD9378 headset
 codec
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        andersson@kernel.org, abel.vesa@linaro.org, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261126183806.172485-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261126183806.172485-3-srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126183806.172485-3-srinivas.kandagatla@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfX+uPhbIkxQmhv
 28nbZoGMmnBKaCmNtdEQ0XUZhbxt9MJQg6L/+DgffWAW1kjvPe/HLxYr3b6qMd5z4SgUUD/Qg/N
 LrbXLhNs4r6xJ2imNoLjqq20BZxI+4bufIgJPS5jaP/LZkYU631RdM8jQz+iwnkHBsAJNvbWI+g
 XYxEcAtkrxMiL8q7cG6ABjxYfjqcUzlRmLJe0uxqRogyzxeAKE79Ggq02dpRAVeiCCwnAbipiQZ
 do1t6HM2H3zk3ThedVeLwEO4oZ8eO7lVN3TrO9RLLtC22MxC6ps1qKQSeSser0hARrsilKdu0UH
 dmD19mx2zwi0Tykyggb4OE+vnJvOE8VOxHWucjWDP5CcKKRnuy2jjrMlPkEqXddrkESsbxeq+lx
 FuJhlOIAYRaRaZDmSqqEI/jjT3aI+ntyvwwlc1mT58Y98ot1JRsoOzK9HIl42pvPlL2HbU/JtQ9
 c1cHHbzDHFnM+WUwtIA==
X-Proofpoint-ORIG-GUID: VmtXSkgQcTR4CeMPR8kbsRNBH6dJUo6U
X-Proofpoint-GUID: VmtXSkgQcTR4CeMPR8kbsRNBH6dJUo6U
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfXzI7WOB77mR/M
 G+KAZ9VNmC7eSnC2gKGp6xPBbUvb2moISjaRDiUvMT0MNjMqyZRkr611v+5xfGeKskeFUY9dRuU
 KyqEVgWG08QkLP1LiAfC+AFBv7Asjss=
X-Authority-Analysis: v=2.4 cv=AItH9idw c=1 sm=1 tr=0 ts=6b0ec2f8 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=DS-4lZ_gFZ0KjRYaRKEA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010051

On 11/26/26 7:38 PM, Srinivas Kandagatla wrote:
> Enable the WCD9378 SDCA-compliant headset codec on SoundWire.  swr2
> is the SDCA primary and swr1 is a DATA-only multi-master dependent
> (lanes 2/3); the WCD Playback and WCD Capture DAI links run through
> the LPASS RX/TX macros.
> 
> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> ---

[...]

> +		wcd-playback-dai-link {
> +			link-name = "WCD Playback";
> +
> +			cpu {
> +				sound-dai = <&q6apmbedai RX_CODEC_DMA_RX_0>;
> +			};
> +
> +			codec {
> +				sound-dai = <&wcd9378c 0>, <&swr2 0>, <&lpass_rxmacro 0>;
> +			};
> +
> +			platform {
> +				sound-dai = <&q6apm>;
> +			};
> +		};
> +
> +		wcd-capture-dai-link {
> +			link-name = "WCD Capture";

'c'apture < 'p'layback

[...]

> +&swr2 {
> +	qcom,multi-master-mode = "primary";
> +	qcom,multi-master-peer = <&swr1 5>;
> +	num-lanes = <2>;
> +
> +	status = "okay";
> +
> +	wcd9378c: codec@3,0 {
> +		compatible = "sdw20217011000";
> +		reg = <0 3>;

The unit address suggests <3 0>, but I assume 'reg' carries the
actually-correct value

> +
> +		pinctrl-names = "default";
> +		pinctrl-0 = <&wcd_default>;
> +
> +		qcom,sdca-compliant;
> +
> +		qcom,port-mapping = <2 2 3 4 5 6 7 8>;
> +
> +		reset-gpios = <&tlmm 191 GPIO_ACTIVE_LOW>;
> +
> +		vdd-buck-supply = <&vreg_l15b0>;
> +		vdd-rxtx-supply = <&vreg_l15b0>;
> +		vdd-io-supply = <&vreg_l18b0>;
> +		vdd-mic-bias-supply = <&vreg_bob1_e0>;
> +
> +		#sound-dai-cells = <1>;
> +	};
> +};
> +
>  &remoteproc_soccp {
>  	firmware-name = "qcom/glymur/soccp.mbn",
>  			"qcom/glymur/soccp_dtb.mbn";
> @@ -961,6 +1034,14 @@ wcn_wlan_bt_en: wcn-wlan-bt-en-state {
>  		bias-disable;
>  	};
>  
> +	wcd_default: wcd-reset-n-active-state {
> +		pins = "gpio191";
> +		function = "gpio";
> +		drive-strength = <16>;
> +		bias-disable;
> +		output-low;

Drop output-low, the driver will do this for you

Konrad
