Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730128;
	b=VfzdPRJHgAvWSYDYnptuq1XKUA06XBdFhHCjyOEJHanerQpdySANajCHsGJGegMYuh2g
	 WvWYjeXvmv6+FCC/klqRisuGyqP539873WOyl9T9sa3PeJg3LvrPiDKQZgmtHydtZAIFT
	 Dn9q8flYc8c3iFJW/QdxaSR7Bm2ug9OZZMzKC2SLldoUfVrTG2xDOs1Mn26RX865pL40O
	 iitpPBY+n3CbWqE7ofNTbXee7fopCRgHM/EkzGZ9eEPF8ECcYeLxdX9oWKQRJWQPloiZm
	 kpsaMq+DmA2UnBOdQoIKJuEn9HHqIk7LRoEQy3tulqSa/ZgCYU5tELIpUEENp0h/XkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730128;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0UDF8nLPqi2cM/0kfMxDpm5ywLJuAZl07QbKGMCrAJY=;
	b=wktyNPQkd5/HaQ0Pr3fkFw/F/3wfRJWfr8OaCiAVBeDUKFksVYwOCjnCXpSM4mECDb3M
	 nNQVuBkz6TQioMFhd0kKCjqmNw2gfah2GU6sMwqTmoMuGhfMQwr+nYCd1hMnd5VBuPTeV
	 S5PJTq1m2NYq+b3wQLEqv6oDcicUYxvJDSLpG3VAA/8xsttxuAB7gcVZl+6aOlYq5zSLg
	 OlH6yWl0TwhXDYZy7f5nj/EhfqnrJqEsOg9P7/tyDSAwZN3Rdlxd4MuGWLLQO17UxFmqe
	 Hp+Ep/x9xnMMlha213YA5EeXCTbJ+Nb/LBVlXd9reNOmYAYU/dNMHF6u62xDEdrs5zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l64uBdfY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cm3i8Pfe;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76EB1606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 11:42:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76EB1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l64uBdfY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cm3i8Pfe
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8BQVrn1986725
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 11:42:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0UDF8nLPqi2cM/0kfMxDpm5ywLJuAZl07QbKGMCrAJY=; b=l64uBdfYU2KUUQOR
	kp5zmhmROX/fXYCgmqnmQV7cadaI36Djyq1LQZ+QzGAOxeLeq9IakoZOYRFcxu+j
	QiKdkcGZFlqizVBN5e2449JPSVGFgFdC9SLe30Xe7oR1eu+ouJwtcilKqeYpXXyX
	n6gfT/znOEnoRA4xmljqUidX+u5cJgiziMByNN9SP5FD3JepWInL7jbuxBFZe4gs
	aV6+nSC+bVa8EOJE9PIE+KnJHA/RzsXikPLDu5gptIgWnvdBvjg0lB0Hqp1xQzTD
	gW4S6/K/HRctRHgQNfpgfqDGUId/nNlNe1lEXuxvRF6Z+IKPYO8sAn90ZPfgYsYD
	yiLQWQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedfp8w5j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:42:06 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b85f5db031so188807a91.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:42:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796730126; x=1797334926; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0UDF8nLPqi2cM/0kfMxDpm5ywLJuAZl07QbKGMCrAJY=;
        b=cm3i8Pfe/D8SdYwuIB+afYa7dG0UV+/qdXHvV1pCPwuStW9QYnbk0TtAjqwjpLOXz7
         d5L62bFDvNSu07yvZhxYZHApdoTVHP9LZLgWiCe6e5Q54sAQTwn5iUluaJ5p0MZfcLQV
         +3YrXBuDliK0WLk5KwoWOSC9RGMPUVnehrLQQCLe9MnGs5bCGUDEjXurdc2DDJzNvhWk
         k4ws+5d9nFc+rrqkNZUchD6nMnbEP1EsOg7TH2AlaT5ZkEomhS1zVYYA7ZXerptb94TR
         MlKWF0lE0ziVjBwSde3gK3yg4IbgaSK+hAGYWyRNkjLyURlRN9oqKREQgbZ+01MnO1bi
         I/lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796730126; x=1797334926;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0UDF8nLPqi2cM/0kfMxDpm5ywLJuAZl07QbKGMCrAJY=;
        b=aSTlu/ilpXCwFwUNGxnrNZEP3HmqF0FJ1MdVMzlu3n3V6CIvytuIdswxzTvEuoJ96P
         G2q2UhvfaP1yCPPcY/LMXuIIGjFIWGmDyK0SGyXrju3BKakmOMJBbb7ISwBZlAiKziyo
         KQywaw+oSW4b5BMLYLQ34qtpv31hlRjhdyFFahcCwMwZ4D6LCD01TiTN3pwfSWskaXKW
         XVDv1q5qDVyxxAQ+dKypKp3OpkdT/ibB7b2DwRcUjPrJ2HtI3kaj92Uz5R/snNDbFeeb
         FPrh7IEdeDaWoMzc5GpPnu4OE1TdXZ7VzyAUVUM+s09ETkzZx7FqazAfeWD4lV0MvqzX
         erqA==
X-Gm-Message-State: AB4q+uFS8t8XgxLgji+FQ3b+esFr7WtgeF4tvmIrCRgKRwzXu2rwfpUh
	8Z9L+W3QRB3TIXiTby2bpGb7uthaSDdHdBgpw3XHrJlOMUsD+wUw6yNFpZbKt7aDUJXbvLA9oWO
	KYMTDLmFnnGhKq/16pQ7HOzMgoq3bBAAxgvfARK9SZVo9A+RZEA1eShaU30RdXMezFAEd
X-Gm-Gg: AZFdTZfaVLoS3D3v3QH0n3P2ajJ99siDZpi0huwpUdmJQHasiHz1XZ5/dfc7NzcFNAC
	/qFN/lml1FWVCnotdL7eCe2Hd9Mfjlk+6zMGh8IicBEojRjpjWd4KKETQAoCHDI0YvkJ9dCPqsK
	KvbdD7WSVQXSyVzCvKQSbnww++G6EerPDuDDO/Q3sGYFlokJB2jzwRakhkMhDYvjeRkicP5oZQv
	P2vBqacnXZUlKsC9utVmrmQCQMybAen23MIq7QahZuwur0W7vxAojy8lUCpYXWUjT3r7LghoZ42
	GjZZub0NNHH1XHJjPrb2xm2OJtS0xa72R/AYoP9xKopqiYX0HAD74p1dGwmCZrKCtiAnGBqVvYh
	MW+U6cjYI7w2R4j4laoia4/Z5NLJNcYEd9TGiurWKX9DqC7FDRHJAQLqdyHiVzLc9ZHKK62MGfW
	4=
X-Received: by 2002:a17:90b:1843:b0:3b3:bb55:d9c with SMTP id 98e67ed59e1d1-3b5e054cad6mr12227939a91.2.1796730125780;
        Tue, 08 Dec 2026 03:42:05 -0800 (PST)
X-Received: by 2002:a17:90b:1843:b0:3b3:bb55:d9c with SMTP id 98e67ed59e1d1-3b5e054cad6mr12227924a91.2.1796730125267;
        Tue, 08 Dec 2026 03:42:05 -0800 (PST)
Received: from [10.206.111.19] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f846e2fsm1820677a91.3.2026.12.08.03.42.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 03:42:04 -0800 (PST)
Message-ID: <525936a3-60c2-4dc0-acfb-3edfc7820eff@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 17:12:00 +0530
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
Subject: Re: [PATCH v4 05/10] arm64: dts: qcom: hamoa-iot-evk: Add camera 3.3V
 regulator and CAM1 pinctrl
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-5-dd77cb623734@oss.qualcomm.com>
Content-Language: en-US
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-5-dd77cb623734@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzOSBTYWx0ZWRfX8Rt6BppeYUaI
 wQomZg3TYnQYWfSZsCHxmfWK1MYqfWmZ6H7as2xSt+dBVSr39CBuJM6rIjByhR1T4TpZPeFz/X0
 1cxCGAoRvu+BroOeHZVUukLfaFNTVLU=
X-Proofpoint-GUID: zOUxmIZLmQyt3G0tC4ce4X8sFdvpwIDn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzOSBTYWx0ZWRfXyw4FhaZ2x25o
 mEb759+RMdQ6VTOK7kiiirxIxLlzXji90kSKjybJmHcMc4O9WUTqd+16J5TcjKGOTB/xrkMB51W
 EKHG5y5n6evqbeQvIJBq+yMzL24DrQMkFny2e2pUPQamP/v1hYmH73J+dmWJj8dNIAkWa5X//Un
 mt+4DvSdniq3jyaToVa4NfM0yUS58MW9PUXK16bJEyH3Xe7CB9JOowyDzd2FGtSNeAedXSZAD/E
 +Pj3idpsjhAiwzzOhti+Sm+rR040/79FHqhlCw5y10xj8qoKN7zl9tKV5UsY/iAaGo9vaj4DnQv
 fht9g3EM4IsDzv1V1PFbe5WCreLuNj8UXmGxle25C8NdNCxC8itAE2bMbSAOV3jO8cwW5TDhac6
 SlRF68pn+9fuWBXpRWcNEL3fjgjy+xYGMOjlAFjCzseEQkFMpdgM0elS0XfQRhtPNK+8B5ULTGP
 ihbSrCPvkjewJkrQTFg==
X-Proofpoint-ORIG-GUID: zOUxmIZLmQyt3G0tC4ce4X8sFdvpwIDn
X-Authority-Analysis: v=2.4 cv=CLG/zhrD c=1 sm=1 tr=0 ts=6b17ed0e cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=cLPPZ3JT43K8JVzKFdkA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 bulkscore=0 adultscore=0 suspectscore=0
 impostorscore=0 spamscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080039



On 08-12-2026 15:53, Wenmeng Liu wrote:
> The Hamoa IoT EVK provides a 3.3V supply for the CAM1 connector, switched
> by TLMM GPIO19. Describe it as a fixed regulator together with its enable
> pin state, and add the CAM1 reset pin state, so that camera module
> overlays can reference them.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts | 29 +++++++++++++++++++++++++++++
>  1 file changed, 29 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts b/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts
> index 561d16b64213e180a375b1f73a7590a827f60909..86f1f86d633b5d9aba1e0638694c0fd8a88ae50d 100644
> --- a/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts
> +++ b/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts
> @@ -221,6 +221,21 @@ pmic_glink_ss2_con_sbu_in: endpoint {
>  		};
>  	};
>  
> +	vreg_cam1_3p3: regulator-cam1-3p3 {
> +		compatible = "regulator-fixed";
> +
> +		regulator-name = "VREG_CAM1_3P3";
> +		regulator-min-microvolt = <3300000>;
> +		regulator-max-microvolt = <3300000>;
> +		startup-delay-us = <1000>;
> +
> +		gpio = <&tlmm 19 GPIO_ACTIVE_HIGH>;
> +		enable-active-high;
> +
> +		pinctrl-0 = <&cam1_reg_en>;
> +		pinctrl-names = "default";
> +	};
> +
>  	vreg_nvme: regulator-nvme {
>  		compatible = "regulator-fixed";
>  
> @@ -1251,6 +1266,20 @@ right_tweeter: speaker@0,1 {
>  };
>  
>  &tlmm {
> +	cam_reset1_default: cam-reset1-default-state {
> +		pins = "gpio110";
> +		function = "gpio";
> +		drive-strength = <2>;
> +		bias-disable;
> +	};
> +
> +	cam1_reg_en: cam1-reg-en-state {
> +		pins = "gpio19";
> +		function = "gpio";
> +		drive-strength = <2>;
> +		bias-disable;
> +	};
> +

Can we keep the entries sorted by the pin idx?

Rest looks good.
>  	ec_int_n_default: ec-int-n-state {
>  		pins = "gpio66";
>  		function = "gpio";
> 


-- 
Regards,
Nihal Kumar Gupta

