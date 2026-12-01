Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132021;
	b=et0dnQjS0xH/gMJQOGE96JNEbp1hjEDickG0PKbOjs4wWETjO+k2UGVGvZYTKZJjOQYu
	 KTgBPUZSQlFfwM7tJXhq0k6m2xdTlYKTzWxE4+VBQPg8NxP3EJZGtoZ4MrBdJIM7ws0BT
	 mPvd2+MzD0ZQQhlWBZ7YZSc7cyUS0kX2gcrB3kOAvYclie9az6T5Uvl019nnUszzEUSr2
	 eTL5dkt6XBE08ff7ww46ZA2U69rDYR/smn9aIy+ngintkiMxnSTqIPowv/O4t5IjZOP/t
	 O3AXtU1pAQk7Cplu/lVCyosa9/tgfytPbToRtvNF60zG2ww+3O4pH3sTwcN52PVl/zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132021;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Q0Ymq6QpbDrfB7iWlWtPncPKBJZtuwltLwsxVn/7OSM=;
	b=atE9IaEc6U+5HORgla6NZaxGLp38v9RhtLLsIhKToOy9n6INLMawwv1zmo7gRttyz4sd
	 5X2z8gel0Dl6l45F7REslKs1jprnZQxqYR9wb/hxg17Xdo5z8+rU7/pyzAdosFJRsCbkr
	 7dcHbe1aSP6DAKvWWh3ykcEF/e9QQC++p6f6dkVvQlhAXOUiIjDeQ6dTgt4RBSZNVnIn5
	 cnaIRmx/wW780QzLvyQ4/VpNiyxAA+2aS/6130YhWsEZ0tLb7ActAhDfp4B28TlTFKPcA
	 UeXXuO9pTvKHiNZi2ffpesANxSlJWEB0fEv7lYjViwtZce9XBZoOjQRnedKIXyeQoKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WWIUtoRg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="iJO/71NN";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22584606A327
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 13:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22584606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WWIUtoRg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iJO/71NN
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1d7E007061
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 13:33:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Q0Ymq6QpbDrfB7iWlWtPncPKBJZtuwltLwsxVn/7OSM=; b=WWIUtoRgYCWwZbpY
	tB3DcONv0fQr6DkmVKVXnknb69THqm6aA3OMsSYHYUUYAWMljMMY04sYXIX/Umr8
	HbbRYwA9n4emqBZHHr8RWkXFLQmuNs/0c4U4wy5yecoEp/NSTmRY9PfdYjhWpLvB
	Dpv00vQwxZ3Vi9+pTOKaa8LiQrpROnKF18658Z5iO2ysYl7H/mY4q06zPy3Zn9m+
	86c5C2DkpnEcjmS7kRRluWQ0VsiDbfOT4uZWwZ7q5XypvGNfFjB+RYgJ3daLFKjf
	ELvU6IjmhJYsifi0EPezGg3MVoIdFmX3Pm0KIfeWjOdTNcXZFfhQDGZsYgIQUQXq
	TWC5YA==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng1a9e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 13:33:40 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2d1f86515so437442137.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 05:33:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796132019; x=1796736819; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q0Ymq6QpbDrfB7iWlWtPncPKBJZtuwltLwsxVn/7OSM=;
        b=iJO/71NN651lKydDOSOnwTdsBLpg/pX2Z+4M0ZpsF+0SfpBMmpSZTjOwe0teeInVBd
         TX/03p9VunZ85jhMFuP+n6L71bMXOnFgXoa39DO3AB5uqaXPh88oT+GTw0HamlOsIl9E
         K6uDaF8H14+B+HRzibAg00vrqnqgj0nEnxvGuQ7NYShFQ7UBXN16Nn4wTHaS+YBhntXl
         Ac5DvM7Y8IzhBDA/l73l5rq+FI0Dsdi7N/NCiRzMkjAcFUNeub3e7oC/jTHjfo9b9/Xr
         dZXLwt2cy1OUGXnBCBRhC25W/IE0xTJm2cuGI1+w2gWnf4VELuWrV0I+nUhR2y7mrfT4
         XZaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796132019; x=1796736819;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q0Ymq6QpbDrfB7iWlWtPncPKBJZtuwltLwsxVn/7OSM=;
        b=gKbZdWivL8nag9iiRK0B8eXcwj2LQCW2ctTD5Wzd2HF+ETYKFBY8GP1sUb65ttLQID
         QqoUq5M1RsvqzGkR0jbvA8Q69KbP/ozegj259srHRc00hGhiA3mfaabQEH+tvMEAOpRY
         MG3C3oM02QJdaMYrfVP75IOUbdi/anQcj/w23i4cEIzopYJaPhGeWbelq7a58sapkCY2
         ny+v1XpJXbcpNlDKX0uIyXnITFJgVqR+5uQJh/DnXsdI+e9IWTkDspwA0inmXf6memhE
         7e84DpQAZhxd8MStihSehNImRcG48kI8RX2lQmRN6QdXlThiaBTTnzfny0GpJVhl+gxV
         dfGQ==
X-Forwarded-Encrypted: i=1; AL+hErGu0jypHsx/DcxL9FOjkkq+AtMn8XoGSVKmyV2HRW/vivUzk1JMihx2CO43+yFK07rTTO64cYRZ4epxX+3d@vger.kernel.org
X-Gm-Message-State: APuU4Z/+TnQuSNVPixtSaxURYwfszOiQQMIRaD9FCOwZN6WHu5/vmwOE
	UkRNQfPo+M/ZNFPRKecJzRKMrUYfCuFeFNPMAiQ2Ly0z4YtdlVjamctGFSV69o15LEPgUnUwL1U
	hDuZ5z3EmY6yaAPRHwOxsrdnC9dBhoswBbO7N+xWWJeTSzveI61fEa3dLxn3hBx4oOyaL
X-Gm-Gg: AZFdTZd5dLhNTIp6/LIIUyepnpR++fGJKpj5Q0OwyRqxYpvUMik9c5q6Nim7pYWpMAx
	7Q/OqvzpIXlghDsaRbLOxyvEK3jc4/hxmZyH2Gp7ImbZnaOqXuNuV7gKH3YlJaLDbuls8FWbDEI
	ifOwewy9Ekt4XxkP7KDQ8cbDFnm6LigV2WcMiTkWtIIBE+RLwSyREcAJ4vvIYjRDvBE42M+t1gv
	S2MB3HLivWQd1rTo1a3C7mf2iwDotDSFY4Aw2RA2z6II1qYGxIJaTymZe+LwtK/LCRtAZTR/O2Y
	w8cDXC2yxf/zPgvJY78XzRLVCLpEK78tnUoPW1aqo20TAxXqnXbRXFR1cVcI1nLbes9sfHo0jia
	fvPE00x72E5sWX/unZCCkqkyqLmrbW6cOr0Fy4kD/FMEIdVgBB9KcO6iWvxT1nO3ZdJfQ0w==
X-Received: by 2002:a05:6123:59c:10b0:5ca:7731:d376 with SMTP id 71dfb90a1353d-5ee8b009d61mr26755129e0c.5.1796132019135;
        Tue, 01 Dec 2026 05:33:39 -0800 (PST)
X-Received: by 2002:a05:6123:59c:10b0:5ca:7731:d376 with SMTP id 71dfb90a1353d-5ee8b009d61mr26755072e0c.5.1796132018619;
        Tue, 01 Dec 2026 05:33:38 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afeca8dsm1285517766b.75.2026.12.01.05.33.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 05:33:37 -0800 (PST)
Message-ID: <de6d5c02-7bfe-4e87-8ab6-5354272e4148@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 14:33:35 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: eliza-evk: Add DSI2HDMI bridge and HDMI
 output
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
References: <20261201081953.140894-2-krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201081953.140894-2-krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 2zmeHLblMTCaMOwycaRhdW-5bxBi-hd2
X-Proofpoint-GUID: 2zmeHLblMTCaMOwycaRhdW-5bxBi-hd2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfXx6zULCrKGOrS
 5iz/4YWXb44F+rCEwp8FlVSBdJlY306fSp6oV2iNlvat1H1MDgNwkN+BIDiqfWqSU1Xfu0ZAALQ
 hpWqA83ndGyVunaWRTo3G6ntTxmmQyfgN6eWlN6IMweYdF3fYBh43eCVgFtuYVygwPZF2qjon14
 jiZNvkoogoBsNFItfKN27W7pcWaS9IjBnhsVqV+kCNsBD6X9op2tsAKvmUm+yNP724mgYz5Gz+5
 QpUrxPP20YOJbTvtnJaSwmCra92YXsQMYRBEUGCocJbw9WsI8ukjrtu3tfPSQ4wVx/9KpTACo5a
 AlVBTykgfCLjGtdqfT+QswgZ9csdz4PveqljsJM9Kx5OMkLPdLpKXVJAKGEum9TS9EYrb2OciF2
 Mqae+DmLKByh936M+5F4xk3iUb8E9KMbpYcRZJtoe7b3Bl7Fq/9xzx/sKt/QcSgDteWbxAsWd49
 dqF7kHJkaa8mggOzsmQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfX+LzPk8TmxnjU
 Xa9aaw2H2WUXuIjRPL1mKhSXojui+22xl96K3Veq3nfAFs/jwgzDu0+Fh/gYsNs21GsD6Ot/p39
 QJVtgThGkQiAl7fLxJAtXdyV04opl4U=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0eccb4 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=SeqAWCqKOSoz4xF_05oA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010053

On 12/1/26 9:19 AM, Krzysztof Kozlowski wrote:
> Add the DSI2HDMI bridge and HDMI output for Eliza EVK board. Note that
> DSI2HDMI is an hat, which could be missing in some setups, and it also
> requires matching TZ firmware (meta) configuring the GENIQUP8 to I2C
> mode.

Should this be a mezzanine dtbo?

> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> 
> ---

[...]


> +	hdmi-0-connector {

Is there more than one?

[...]

> +&mdss_dsi0_phy {
> +	vdds-supply = <&vreg_l2b>;
> +
> +	status = "okay";
> +};
> +
> +
>  &lpass_vamacro {

Stray \n


>  	pinctrl-0 = <&dmic01_default>, <&dmic23_default>,
>  		    <&dmic45_default>, <&dmic67_default>;
> @@ -323,6 +409,21 @@ right_spkr: speaker@0,1 {
>  };
>  
>  &tlmm {
> +	lt9611_default: lt9611-state {
> +		irq-pins {
> +			pins = "gpio13";
> +			function = "gpio";
> +			bias-disable;
> +		};
> +
> +		rst-pins {
> +			pins = "gpio16";
> +			function = "gpio";
> +
> +			output-high;

Stray \n above, but I'd rather you drop output-high since it's probably
unnecessary anyway


> +		};
> +	};
> +
>  	sd_cd: sd-cd-state {
>  		pins = "gpio58";
>  		function = "gpio";
> @@ -342,6 +443,32 @@ spkr_2_sd_n_active: spkr-2-sd-n-active-state {
>  		drive-strength = <16>;
>  		bias-disable;
>  	};
> +
> +	usb_dp_sw_active: usb-dp-sw-active-state {
> +		pins = "gpio177", "gpio178";
> +		function = "gpio";
> +		drive-strength = <8>;
> +		bias-disable;
> +		output-high;

And likewise this this and the below hardcoded outputs

Konrad

> +	};
> +
> +	usb_dp_sw_sleep: usb-dp-sw-sleep-state {
> +		usb-dp-sw-en-pins {
> +			pins = "gpio177";
> +			function = "gpio";
> +			drive-strength = <8>;
> +			bias-disable;
> +			output-high;
> +		};
> +
> +		usb-dp-sw-sel-pins {
> +			pins = "gpio178";
> +			function = "gpio";
> +			drive-strength = <8>;
> +			bias-disable;
> +			output-low;
> +		};
> +	};
>  };
>  
>  &pcie1 {
