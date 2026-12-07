Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654693;
	b=ls2NG8zxK4i+rOVt0zn3MlGPrR5q0i4JaXHup+/HHbJ2U6Sqv6gaRD+yAsCHpfE0F92Z
	 5EYBr2RxaeMwL9LeSGWdYA/P+9BPtMsheH9/OyipyE1OdRHsKTxr5Zlr7cmRjumVo8isz
	 CVGbgnoIMg7GiXacw8V/SRgBfWWxO7wW6X7wEDiOiz7CQbMqk3WQe6JdIx5XA0KOaCtrY
	 ejZmKzwAGjVmrcJnva9YDI5XnRxVsWUlYqlgviwGPvpdWxWlJE82XRaATUz6skOMA+qBP
	 7IOd+gthPi52Dm7dyaVrSd6ZMkUh5RVPqdzzrBylGRhjvLh0px7ZHrmPjGiZ0wVP0aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654693;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=oovfgCRDZM0SpsVg22rqS1j2RLxFJWmUYMSNTQsroyQ=;
	b=f9cT2wOcE1MwqeGzSUFP8gtgAbCLf4pCkXvNvSCKBoVaXIC9MKrk5wW1uESb8OjkTTBa
	 9eQv6zhEBr9H0g/7UFcEQUteeTslsmkM6VCs5iGHn5Q4e4ZUb8Mzsr44VH25SfSLLaerh
	 EEpjtJcQcC2Q0xiZQ/ZT5Q9Hr2V3brkHqUj4Cg38grjSir1J4JJl8QayYZLtweiQeHdf3
	 DbOXTNn0XVtU385+bw+in90Kuy/wiYkpEaRTqqi4hoazX09zQWXydAKMt85t/thTPQfI+
	 9Bq87Mf3oBtBc4A+LmLI3JozbcP4UjIcyle/tXQDhgLLahVXSF8iQ2GerxXs5ExYMgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q33eW4m9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UlugAa7P;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4315E606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 14:44:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4315E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q33eW4m9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UlugAa7P
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7CxZbV1751335
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 14:44:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oovfgCRDZM0SpsVg22rqS1j2RLxFJWmUYMSNTQsroyQ=; b=Q33eW4m9a5iGKf/b
	jsdy8rwVk12i6Vf7zlxeLzylbmj+QXQh/P6e5BfYpcQZcp7ZvyZVhOXQgEdO0BXH
	RRqWeFR6sPU6gtePrKlsVw8UIqqayI53wdYQTVnIztM2Pw7mKDyOw4gSnd1CLkxc
	awdFvQULFes7jJCNzHNlQBg9TpWQBIEjPGT+HfZnsRLmnRHwBaQxHgjjcdLYHDtv
	yz6TOY2PY5eWfGqN4PV7as+86T0q7zIxMpfMvMnW4B6UFcrpcfCFaDicUsStWptb
	Vq+1jHgjWwQepqGCSaoiJa6kjfX6odierY0NDQfS4hSlvDDwJBi5Cus+8ldTHyl5
	opFv1A==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw9vrbxf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 14:44:52 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92109408212so62406766d6.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 06:44:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796654691; x=1797259491; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oovfgCRDZM0SpsVg22rqS1j2RLxFJWmUYMSNTQsroyQ=;
        b=UlugAa7P72wCUYI9BXtCR0ZHlbOEtR/HhCxWWtrtmSpu7vbtaBbNhtkxSz1UHj3ufW
         ETjK5zBBVPv8rZE8rpZFLm98gpEZiVdr7iu7j05+ccpjaLvP0wqfHICvw3r2eFCALo50
         4YpPn0oxFKTTjZbVPArZfu4g834rC6TgcYzwCR8LBXITFY2p51LQrl7hjCF+LYG8QqyK
         8eh5z0toRWMR6tLqvXBhBVoCiteKdqvBr+ryZHKhVUWyhhOaUDxuyCarjwOYdZ2vRun/
         Rzi+bVjtRBb0/7GxxidHskUVGsSzRDpwCKOx8xkLY7Qj7CE7r7dycJ6nKd7q/shz973+
         sPDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654691; x=1797259491;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oovfgCRDZM0SpsVg22rqS1j2RLxFJWmUYMSNTQsroyQ=;
        b=Y0cqQbLsGrNHNEvq5rDdkIa4a2VuMmdSIiz/1RPUaG9g9qyCRp0DabiC4hmPDfVPJx
         Nu9d5siHvnlRvxh58LWZmzsYzb68MPiCqZ4AEWXvlvyDnt7/HHh8w9IyIvGnu2iK+BlE
         5z5wQdY3za1ZYrIWcZzD/9n72RVNDyqbXLG8a7Ku9C+4EdTAvtxNyxZ+hn+Mv6Kjv+8E
         elqejHbAevmB6dJLd/vIK7yZInVL4/QxfZavEO16ijjpy2Kj62HPlMjQcglZzp4aY+aY
         P6flAccNPJqln4viC8Buqlz2f9VJDbLCvksszeD4TdjXCEJOhb51pci2QHUkCmdBJ3Re
         Cp5w==
X-Gm-Message-State: APuU4Z95tjM3VsEgh0AE9Jvt+Fv281LVvmZlvVkpdi9jumeU72hLEa61
	KrPz7/hu9K7qtwxscZUr2+nm9b+f5A89z2oJqsWNUqx5C6B/OqBi0mXFbOzNZhUC74yEoeMe/l2
	LazksG8GzfPt5FL8u2Drz7EbikbaClh5WKhPSwyAXi1j7cACQaA7JfERLw7x/THv28EB7J0AIAM
	KR
X-Gm-Gg: AZFdTZf8ReEdnTLcpbgtR5oLnTNvCRCKqsXXThiL/58FMsK0pAqYN44REjj1mfZkPKh
	I4J6PtphZLWwZCDkcoXi8wIwCPDuSPeNSq7GJMQw0Vi2Wqjp7UrNhEA6XaIz8/1tvp7pj53f0oR
	jrv0b2q34J49/9XCQaBQewN+w1mUf7/3vU8oJnGCPfNHW6ubQ5xjs++jjxlqI1aK/VL1BwAxOd2
	iuiHlusI8vBhK2xg2B0mpkXphLxNXTIL3axjBruQ8ACIC+3XYV7GMCuba5gCCx1n2s8Lywoj0Rx
	jtKuujLo8RVPHP3VdnuUxOCq231KQr/rmFA/yP4CX8keDqMi/m6MQdYnNBjyQqN58MLg1ccR8QL
	hgvhU693DwYF6JLtO5HZzyEL3u3oM1azfU5BkZxA8ccKmT8TXOol7qf1tmd7MNn8E3gY=
X-Received: by 2002:a05:620a:29cb:b0:947:920d:662d with SMTP id af79cd13be357-94a82dc8179mr1470078085a.35.1796654691343;
        Mon, 07 Dec 2026 06:44:51 -0800 (PST)
X-Received: by 2002:a05:620a:29cb:b0:947:920d:662d with SMTP id af79cd13be357-94a82dc8179mr1470074285a.35.1796654690843;
        Mon, 07 Dec 2026 06:44:50 -0800 (PST)
Received: from [10.40.99.77] ([78.108.130.194])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbff8f96sm3141056a12.27.2026.12.07.06.44.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 06:44:50 -0800 (PST)
Message-ID: <7e500c64-23ec-4a96-af3f-3e17f023c1a0@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 15:44:48 +0100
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
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
Subject: Re: [PATCH 2/2] arm64: dts: qcom: x1e78100-lenovo-thinkpad-t14s:
 Describe PCIe M.2 1620 LGA connector
To: manivannan.sadhasivam@oss.qualcomm.com,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261207-pci-m2-glymur-dts-v1-0-adf125da736d@oss.qualcomm.com>
 <20261207-pci-m2-glymur-dts-v1-2-adf125da736d@oss.qualcomm.com>
Content-Language: en-US, nl
In-Reply-To: <20261207-pci-m2-glymur-dts-v1-2-adf125da736d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=bd7+w+PB c=1 sm=1 tr=0 ts=6b16c664 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=rrvG0T/C2D967D07Ol03YQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=wAg4xlqCj8g2IuOs_9kA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0OCBTYWx0ZWRfX2SZMUqu2zU4K
 gO6ROXKvkawguE+ozin8wcyJFDsVsn3A1tIfIs0yk+MPZcAF1rJHPXccQj6VZZnrOLqlofmO80A
 JbCLrjqF+69F+UnLl4LmQ+szWQON35eQiL44WvvXY0Ma6auTWKDHDhb21cH8roKRQlHpIGlt9sp
 Ez+vjQpRZUVR90ZuMjty/guwfRU8q9dY5zHM0zTiEuQljm9Biqcv/O1WPDRDH5VnkC26SVwv0/X
 SVzrzc0HSORuXEjyzKD5Nv7FZvw1xqyQPrPCB6tPQvp4dXUe2fV/lCdir0NLyyqG42gmm7KsrWq
 NDY9Y4/JcE7H9ks+9Cgh/xJQWJJsIFfl+IhmaHHPvuD1zCX9mGbh3Rc8/rFbSsZUqLeGgzFyrRW
 DO4il1+PZ1jXG3BGgsGjBhwfdxyN1ZaP0dxCmoyh1s+Sm9fgUQQSQka9xj2AzExDjz9jqqJexWc
 VUDKWFSXsS5V13xWT3w==
X-Proofpoint-GUID: U3_AJSSvtbIxAJjY5viZlkXlR-_xwG-X
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0OCBTYWx0ZWRfX13+tDp6ytHSG
 3PNivt2R8/sRMBS4IWnug4E/dASofGM06h5x/uXGATzddEF+VHinXjdbrAQEqijWDBjAU0Xfgo5
 aYg/NysOH9fCKqIup+B8PXTpOXLg0LU=
X-Proofpoint-ORIG-GUID: U3_AJSSvtbIxAJjY5viZlkXlR-_xwG-X
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 bulkscore=0 spamscore=0 clxscore=1015 malwarescore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070048

Hi,

On 7-Dec-26 15:38, Manivannan Sadhasivam via B4 Relay wrote:
> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> 
> Lenovo Thinkpad T14s is found to have a soldered down version of M.2 1620
> LGA connector. Though, there is no 1620 LGA form factor defined in the M.2
> spec, it looks very similar to the M.2 Key M connector by supporting both
> WiFi and BT interfaces.
> 
> Hence, add the M.2 1620 LGA connector node with fallback to Key E.
> 
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

Thanks, patch looks good to me:

Tested-by: Hans de Goede <johannes.goede@oss.qualcomm.com> # Lenovo ThinkPad T14s gen6
Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans



> ---
>  .../dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi    | 91 ++++++++++++++++++++++
>  1 file changed, 91 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
> index 00b69124f35b..4ef8f2534c47 100644
> --- a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
> +++ b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
> @@ -20,6 +20,10 @@ / {
>  	compatible = "lenovo,thinkpad-t14s", "qcom,x1e78100", "qcom,x1e80100";
>  	chassis-type = "laptop";
>  
> +	aliases {
> +		serial0 = &uart14;
> +	};
> +
>  	wcd938x: audio-codec {
>  		compatible = "qcom,wcd9385-codec";
>  
> @@ -360,6 +364,22 @@ vph_pwr: regulator-vph-pwr {
>  		regulator-boot-on;
>  	};
>  
> +	vreg_wcn_3p3: regulator-wcn-3p3 {
> +		compatible = "regulator-fixed";
> +
> +		regulator-name = "VREG_WCN_3P3";
> +		regulator-min-microvolt = <3300000>;
> +		regulator-max-microvolt = <3300000>;
> +
> +		gpio = <&tlmm 214 GPIO_ACTIVE_HIGH>;
> +		enable-active-high;
> +
> +		pinctrl-0 = <&wcn_sw_en>;
> +		pinctrl-names = "default";
> +
> +		regulator-boot-on;
> +	};
> +
>  	vreg_wwan: regulator-wwan {
>  		compatible = "regulator-fixed";
>  
> @@ -525,6 +545,45 @@ m2_pcie_ep: endpoint@0 {
>  		};
>  	};
>  
> +	wlan-connector {
> +		compatible = "qcom,pcie-m2-1620-lga-connector", "pcie-m2-e-connector";
> +		vpcie3v3-supply = <&vreg_wcn_3p3>;
> +		vpcie1v8-supply = <&vreg_l15b_1p8>;
> +		w-disable1-gpios = <&tlmm 117 GPIO_ACTIVE_LOW>;
> +		w-disable2-gpios = <&tlmm 116 GPIO_ACTIVE_LOW>;
> +		pinctrl-0 = <&wcn_wlan_bt_en>;
> +		pinctrl-names = "default";
> +
> +		ports {
> +			#address-cells = <1>;
> +			#size-cells = <0>;
> +
> +			port@0 {
> +				#address-cells = <1>;
> +				#size-cells = <0>;
> +
> +				reg = <0>;
> +
> +				m2_e_pcie_ep: endpoint@0 {
> +					reg = <0>;
> +					remote-endpoint = <&pcie4_port0_ep>;
> +				};
> +			};
> +
> +			port@3 {
> +				#address-cells = <1>;
> +				#size-cells = <0>;
> +
> +				reg = <3>;
> +
> +				m2_e_uart_ep: endpoint@0 {
> +					reg = <0>;
> +					remote-endpoint = <&uart14_ep>;
> +				};
> +			};
> +		};
> +	};
> +
>  	thermal-zones {
>  		/* Sensor in the charger area. */
>  		charger-thermal {
> @@ -1279,8 +1338,16 @@ &pcie4_phy {
>  };
>  
>  &pcie4_port0 {
> +	compatible = "pciclass,0604";
> +
>  	reset-gpios = <&tlmm 146 GPIO_ACTIVE_LOW>;
>  	wake-gpios = <&tlmm 148 GPIO_ACTIVE_LOW>;
> +
> +	port {
> +		pcie4_port0_ep: endpoint {
> +			remote-endpoint = <&m2_e_pcie_ep>;
> +		};
> +	};
>  };
>  
>  &pcie5 {
> @@ -1746,6 +1813,20 @@ wcd_default: wcd-reset-n-active-state {
>  		output-low;
>  	};
>  
> +	wcn_sw_en: wcn-sw-en-state {
> +		pins = "gpio214";
> +		function = "gpio";
> +		drive-strength = <2>;
> +		bias-disable;
> +	};
> +
> +	wcn_wlan_bt_en: wcn-wlan-en-state {
> +		pins = "gpio117", "gpio116";
> +		function = "gpio";
> +		drive-strength = <2>;
> +		bias-disable;
> +	};
> +
>  	wwan_sw_en: wwan-sw-en-state {
>  		pins = "gpio221";
>  		function = "gpio";
> @@ -1754,6 +1835,16 @@ wwan_sw_en: wwan-sw-en-state {
>  	};
>  };
>  
> +&uart14 {
> +	status = "okay";
> +
> +	port {
> +		uart14_ep: endpoint {
> +			remote-endpoint = <&m2_e_uart_ep>;
> +		};
> +	};
> +};
> +
>  &usb_1_ss0_hsphy {
>  	vdd-supply = <&vreg_l3j_0p8>;
>  	vdda12-supply = <&vreg_l2j_1p2>;
> 

