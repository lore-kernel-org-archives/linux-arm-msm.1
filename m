Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306839;
	b=De4Wm0ol+isKyWPUE9G/P4L3H3yBIo8dhXBBvRq2HP9DD/BgzwVlU/2gMd08mtdxwBl9
	 59xKsBYrHO5cnzmk/10mL60hxso/62pBJWhHJKlKMdRd1IXAnIIjeEMVbF1ZPzRpvPTAR
	 xl0+djPV8w8Mur544JxzuwDgJhdjAEA4sn23kyCxzjs1iDhC7w+SH2KrUs5UogY9PYjyE
	 9PhLJo+J4qmW7V9aQEiKXIoE0fnxzj0mlzZWj762MD/KYzwwnP+LftKH8AS/P2EzysLVo
	 4IeLP1A/y/3vHBcVaSg3XyV4144eTtJas59o10dFtlVY+x2QSXgd6ogIWJmQ/WF2qAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306839;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/7X/wXh8F46DT/Crwj6GiaGEKf2rEMIwwQfpSr1wPiI=;
	b=cLCov4cNjbYk2J1yZobJpsRxXbKjv4ETUhdRVXZpky9VRovCIuhV+I9Li3zc5ogz7Y6e
	 Ks8ugTsaeIDP+54rXjx1HyTi+qnMp9x+TbJUvqRu1kzhmeJRSY6k4zklp9a+JMFbzB0J5
	 zKIi5SfivJovwDRgDDVV71HeGJDZ0MGoHPk0TQtvhwxQ4BCADqfZ7pQegysQgxEJcTGcx
	 nCYmnRD7VFr6LYLa4hcGyRFXSHFtB2XsglBEgJI80DSO5TngYkFNw+7d04KGmjH87hdpP
	 WW0eSZGeT0pWFtOg167CzuGdsxG+ZvUYtm1n8qrPdnUBAOvTVXbwmYC6rQgQvuI6b5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DBtdqZok;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XSVaZL8f;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCDFB606A32D
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 14:07:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCDFB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DBtdqZok;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XSVaZL8f
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DmTUV2162366
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 14:07:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/7X/wXh8F46DT/Crwj6GiaGEKf2rEMIwwQfpSr1wPiI=; b=DBtdqZokyVpIE4WQ
	cl7AEZJz+xzchu4UELk+xozUrN/tAIsTXHvIxt0kqc8mtowNZ+YRN5jStzHpCYrD
	6G8u2r2y283SQ2kVvn6uwFui0Aj7tupk3kd+ZEbi6vdcI9K9q8LGVZGXfKsz1moX
	OmnVH570ocy7uY/DnAjjpniouB8/46dOejpJWBHxjMYYs4rgK3ARBShHNll3ocQj
	v1KNSKjKWmtlT4PU6KzkiMx/bU4grUEKUxhx134zWvg0Vs4CaA9yv+BJ9fFQ4D18
	87SxTHHwSXncbZF3OqcZzcBHjbRCvpHDOyYGct/CU17pT0zDiFOhe1yW4M2Chvo4
	U3AMSg==
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6durxm1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 14:07:17 +0000 (GMT)
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-4a78d710886so2503844fac.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 06:07:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796306836; x=1796911636; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/7X/wXh8F46DT/Crwj6GiaGEKf2rEMIwwQfpSr1wPiI=;
        b=XSVaZL8fozsRhI32PKV1Jux/xOjIhoDo3z0675kB12KuEksd3pNIMPG6AbMwebLuLP
         fm4bXc1KAk62xIRR/QvSYa/BUIHuFljd3LW/59nFCvJC3kgPjHS7ucAbb3Dx2Tb3eVoR
         61uJ51/cSaiT+/PSRwbzZHgyNWK215Y5XQZupqYD+qf7xPNe8W1j88qBgZnYLeu5AJcB
         BqH5MaVEXmAMZ+Qg/cpxJNBKaHCptwLSy8f3pssWC9s7AorE0xOs1ZXfAkE2HmtDYxO2
         qtwvo1+G8ZEUInDGbTLFTmaTU25jNWR6IDRNqvuW/lNHe5XDQvCDDUayqHVM9Jtmzyjj
         XQwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306836; x=1796911636;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/7X/wXh8F46DT/Crwj6GiaGEKf2rEMIwwQfpSr1wPiI=;
        b=ZVvI1vbSoJFgXLdg5iJFtDHVnaZiODybqufUf6I93pCIbdpfS0tY0ymhm0OqcSuw1s
         i4IzkW5nbnW0u/OyRKRy7O4vvvpF0hOLj8R7bRujyNd+7jRjGvRbb9A2w62sGzaBNuFU
         poMK4glXeDsG/RNmV1byP6KrWYUuHh9IlJcq5L/M2NBThDSC5H0uDs+AYV4Fl7m9oTPD
         teaJgYBiXEGUY/9/rSVDuIEhhXlllon/8uHT7Iqv6xrwxqQskWhsgt7MU27awWhDRhMF
         onefrNgyK2CtsFSnHUytUmw1wsiCkirv5f3CDEDETtUUj3xuk+GZeFZj8wsjAS2ZwhI+
         wbaA==
X-Gm-Message-State: APuU4Z9hsiiq1aLjSqia+TuxyzwI3DmKVfN6F2gkOW9DdspFW76ZtQop
	kjpZvEqz6V0ZnuIYrhwpwvy6RhSNTte+hGNau3AJ0HQI7LYsY9kZ8VpNL9uLbwERzZdX00oHAUs
	XUtxyEdpExTLVljEXV5zDcfD8FRg7GGuEjOAP7tzW7RyQzhnVXllQnaXY1FbWLm8i/UiI
X-Gm-Gg: AZFdTZcXOXr7BL0bKA2usmZWbzjOxxknA0L871lpYIA3i9FoXAgqms1XF8gr2ykANCa
	4t+0mxXwBm5WiFrKtWt5VeOHrCs98fTqZ+Wumo1khpeVKEbe4Ye9IILLfMETSUh/0Lmkfhk5jS0
	HhxKt9toMtZmmohSoMblUD/wQvOg5g0vvFf8JLDip+gaFomejZB5FdlsQi6d+XpRfQxj56BKhN6
	kWzOuUl4TMdd57KIEhvVMyVRLJLnxb+fcYlkqg2y2xrTdWsoEHLIrjlW7JNTvf/xcbg+qvNji0h
	YEAGvg6UsYS+Fu96TWwbH36w1RCdOqPdcikbqPt0P1ICPSWqzCcnvvEgRBfUvcz76dZ/mSIHvZD
	B7aTcRZcTn9suXM+swY+/mU7/t9yWjXI+MxSXzstek/V1OGU6L3Z2boUsjgfLwUVnaCAbjg==
X-Received: by 2002:a05:6808:1490:b0:4b5:7880:14ef with SMTP id 5614622812f47-57f0d56bbb3mr2404608b6e.6.1796306836557;
        Thu, 03 Dec 2026 06:07:16 -0800 (PST)
X-Received: by 2002:a05:6808:1490:b0:4b5:7880:14ef with SMTP id 5614622812f47-57f0d56bbb3mr2404548b6e.6.1796306836166;
        Thu, 03 Dec 2026 06:07:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0419c2sm10336509e87.52.2026.12.03.06.07.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 06:07:15 -0800 (PST)
Message-ID: <c0ef2af8-26de-4c0d-b550-82ae306a34f4@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 15:07:12 +0100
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
Subject: Re: [PATCH v9 02/11] arm64: dts: qcom: ipq5210: Introduce RDP504
 common DT file
To: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261112-08-dts-v9-0-c34de4f78fbb@oss.qualcomm.com>
 <20261112-08-dts-v9-2-c34de4f78fbb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112-08-dts-v9-2-c34de4f78fbb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: kwA6YiPhEskn5Bx5wJ4gIR2OfdzTUFSG
X-Proofpoint-ORIG-GUID: kwA6YiPhEskn5Bx5wJ4gIR2OfdzTUFSG
X-Authority-Analysis: v=2.4 cv=ZsJ4uN7G c=1 sm=1 tr=0 ts=6b117795 cx=c_pps
 a=CWtnpBpaoqyeOyNyJ5EW7Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=UmvFHw9nYtAFbSz4J1QA:9 a=QEXdDO2ut3YA:10
 a=vh23qwtRXIYOdz9xvnmn:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NiBTYWx0ZWRfX01l0V89QMj9P
 WK5cAwc9lk2jr0B/iBrumYiw4H7Ny3qSmi6TTeHKrTPyY0YM5XXnFiUr/3CQ2jDTVnfGvetYgR0
 gg1Di2JbKbs55P3ThydGiLPuXC0biuJ8JCkpeuCjcQrHw09UPNNF2A4DztDNY6SqcpFCEZ2W92G
 ovH8pedLU+J9Y71SSul/K5poX/fd9nnHilhjg51+gQbUKvnXwvf9p7pLbfWDDVDuOwLMmHDo6L9
 mtOix2Mr6MsFOrEdouBaXT4NkHAfkQEhf0zsXjQy8c+sUcszTKnPaf5MKty0G6pGbuObhqhrqEo
 vS4oz5m8jgPJFgNt8lU5/6vLSrO8gEankB4xuUec1DqtIYp4dhsE0L8qxdnThK506H+2G7UeI0C
 YoYiAIIq0IAKL+lyEGIQvJxIT4zzmzl4ODMav+IGx903YkDN6GvuYJxJJF5bMnNXAerINOk6GbL
 8J4uLg1atqIvm/diicg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NiBTYWx0ZWRfX3DkTHwi1IdLf
 6n4URg99td1X/omI7dSDFJ1zNi6eYoyFGkfc8WwBGej9kXikyY6Bf5aGiujvwiEV99hFntRzAyO
 CXbMG/c99hdBJ9Y12Kz13pVebL8b8rI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 spamscore=0 adultscore=0 malwarescore=0 bulkscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030056

On 11/12/26 5:36 AM, Varadarajan Narayanan wrote:
> RDP504 has USB, PCIe and SPI NAND devices populated. EMMC and NAND
> share the GPIOs. The board has to be reworked to change from EMMC
> to NAND variant. Rename ipq5210-rdp504.dts as ipq5210-rdp504-common.dtsi
> and include it in variant specific DTS file.
> 
> Describe the fixed USB regulators, PCIe reset GPIOs, QPIC SPI NAND flash
> and required pinctrl states. Enable QPIC BAM, USB and PCIe for the board.
> 
> Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
> ---
>  .../arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi | 225 +++++++++++++++++++++
>  arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts        |  79 +-------
>  2 files changed, 227 insertions(+), 77 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi b/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
> new file mode 100644
> index 000000000000..6fb8666ffbfd
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
> @@ -0,0 +1,225 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +/dts-v1/;
> +
> +#include <dt-bindings/gpio/gpio.h>
> +#include "ipq5210.dtsi"
> +
> +/ {
> +	aliases {
> +		serial0 = &uart1;
> +	};
> +
> +	chosen {
> +		stdout-path = "serial0";
> +	};
> +
> +	vreg_misc_3p3: regulator-usb-3p3 {

Please order the nodes by their node name

> +		compatible = "regulator-fixed";
> +		regulator-min-microvolt = <3300000>;
> +		regulator-max-microvolt = <3300000>;
> +		regulator-boot-on;
> +		regulator-always-on;
> +		regulator-name = "usb_hs_vdda_3p3";

And let's match the property order of glymur-crd.dtsi

Konrad
