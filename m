Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109023;
	b=TDMePt4+ntgm1ndjb+M5poEe0cn3tFplOMp5tEDiz7DG2iruU4n7QcMtWd+kn32MrNHW
	 TjZp1jQdtw/49iUz+5hCC4XqkzSH/+ZXe448ltepNtTaJWb+0uir6Q2DtTe0DYlB9zqnf
	 N1lIOm2zYzjmp/u5dJ3rV2izST5gmcnqpZvP8gjQEW79vh7g78BxQ+HFU1z2nuCDzsZ3A
	 7V1yw7WIuL+vR8Z8uy0fOtF90bl9IAPMWW4Jg521gsBu339DYrq+6g/B6DQXpvd4kYKef
	 v7lkwh09XNXyAFY1Eh5VD/fncn0ljsfUyPpg3t30Kd4tYCMtaichMhtFE/+024XbqAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109023;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=603TTR6WDL3w6h9pLYQ5O6yh4a34c5DoW+Sz1oqJiPs=;
	b=K68eoRWTFs52dxljIqB0au/QvG0NVxKWn52nY/8B3gj0FYZjCsnTtEBjaAjC61O/BkO5
	 INHzUcgGKxZmRqF4KppiHxPJ6K551mkcEX+E4qfy8L8szCKL8KXrB2Yg0+ddLOItSRfSl
	 3fRynEJiMTqT5RmnN+DZ/0RC1zi4i+FiRyu8zopps/V1hV70QKlwf5h1J76RgZCWmKNam
	 yJAXJlnQhQLtn7Z/5IxvfUDoM8yGjJ+8SvlpgOWBVNxKGSj7GUPk3KR7brh1uMu2V9Ohj
	 VyRiJknOGNObzMHoKwNzL+CJ+aeiWYEvSx3KKOX4FjvIm7C+xO0uqneBmgQZwEVcMww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=anVsx9cB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WOutdjBB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E785C606A339
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 07:10:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E785C606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=anVsx9cB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WOutdjBB
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B16nVAm1232533
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 07:10:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	603TTR6WDL3w6h9pLYQ5O6yh4a34c5DoW+Sz1oqJiPs=; b=anVsx9cBLEl70JWN
	2Ja/Yh3gALBI2IjwyIZhvxfZynTa9vSwxNIJkbOFd1my6O5+OeYE02Wejceahx7r
	JkaW7axoe/6B0THJDhpe5uK0oGAAlaFK12rr+Cr+zwmCwXTfu/oLbGKNo1FiI/Jt
	331iMY0VqWiQLJAqccdSsvbrVfDHPdZyjBuYn2ZyQCimq781fNKph1+cOpurdRTy
	ubEacVpTAcetYY5RMiYP9XdwrLVDP3Qffy3XmWOm+B3mTYulxpRfudOGwSxKZ4Ez
	78/bxe5r3L5b12C/6/o0/RpBSWtOg9C2sygwKYOgu5ZrvffDyfdTULj0YYi9SkVp
	AH3wUw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadg32w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:10:13 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0e3ffabe0so71935105ad.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 23:10:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796109012; x=1796713812; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=603TTR6WDL3w6h9pLYQ5O6yh4a34c5DoW+Sz1oqJiPs=;
        b=WOutdjBBHA9xhYjk9Fah980WeN1vNSulEO++aGKgR+UFxmO7uutS5uCG+uFEUImNmH
         cNqiSyjWgAeUt6EaiPSgy1/k8CeKZ4Vigyhs5qY5HTUTIBImbXxqHj+IWcVmuXY/yGHr
         WLmf/19OP2qGF23CGxqZEjKtNXvZS/AEGc9T2oJBl2CuWCbHOFkXYhZKqEgKDGVKco1E
         7tAwQxr5S+fgE2AQhSPcL75awuXaxZdxT04VeJ4GzjDWW7HHA19hWyaii53E3gZvmKp1
         u4Mwac6QLIbem+3Dqh4WOf6V4kQW0c1eJXFtbBG+H0gDZRB/78mu5gA8VXnRtNBNNrli
         SEug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796109012; x=1796713812;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=603TTR6WDL3w6h9pLYQ5O6yh4a34c5DoW+Sz1oqJiPs=;
        b=VAB5ynjTlOjEDX4u7V7tRRECEWvYPDJCcYfn0sotBCDtSoOzkj3gX4MpFEcH+PSna/
         B9k1cMDq8ih8n7SASCH+wCklGL5a6R2y8QvaRYm/YRgyWtrlzrSFE36UkKH0avFZP+XU
         OKiIMEu0BMBsh6Wtvv3WJS4giDPp7nme/B1ny9Hx/xS1Z9tz+Rbpr8AbL7oia63rn/Ys
         9GIeKEvc1WZ0jL4/3ZUEOeE0Al9LKjjgbSyiQ9rw3pvFR1H1jfBaP8WXrbQmE6RCKvVr
         rhCn5sOfX2hACRoYhcBOjZ25sA2y6C4tZ1AzAWmr/+Ose/6nFTwcJV+tV/SyX5G3hPe1
         AKeg==
X-Gm-Message-State: APuU4Z9KCGMcjLRm0S/6x3fZu7oeiQDlBpkUorBIglFFns5L4RvoU5rb
	QFa+i8qBVFcyliqpRNpat+RCY0Vp1P7leKycsnP/g46XP83HXlPylKIcS9TGVg+oqTdppOJhric
	XcBocwJH+4GUcPCpUtaA3+ykgyFTDS1VPXI0bgTY9TSjfyNQ8sPnNg1zDY9SYOkXPBs6V
X-Gm-Gg: AZFdTZcdcgM69RunC0eays1puFU2629xWy2MU9IRSdXVfCrrYzOpqYQQfNey/z+E31/
	5n0Bpp0ScYCNyD+cLU+nCEXzBE4MUE5gI6U0DuF3aPVl4l3JeUvSyO/Ps/1i0t+ZpXuS1qX12h5
	qtniALKMO5U4TPvOqPOPC5M6PcTDBvQ7W6WWnBQO4U1G8qIH5jJA74GFOIrrs/gs2I32Q63t5UW
	j0/d1Jf/9BBlvcaQ3DJ9kIlvFzY31Um9cr7kjvCBqeABsuNkM+yAWdA4IlRCEgWQbYK4C+Y1QLk
	zhfrRBTQ1wFf8GIQJEMi+Y1sou64VdpcIpdUAEJnLo4MOrR2FkY7KFVAQ5kaqX+vutGtrCiQi6H
	lkGYBmgTYjmZ6PuYi+bau8urloGj6EZfe6zxlOXBb6jW2aFyfVzS30LbpMPNFO67mQwrz16eST5
	nz27mc3HbgYKuRQj9HAm5WtthduKDTDaeKxrmTWrZCL/8skwyvlTGkq/uE2LYA4rzfO9EW0oLZa
	GY=
X-Received: by 2002:a17:903:228e:b0:2d9:216a:cdd3 with SMTP id d9443c01a7336-2f03f1cfe41mr379855905ad.18.1796109012476;
        Mon, 30 Nov 2026 23:10:12 -0800 (PST)
X-Received: by 2002:a17:903:228e:b0:2d9:216a:cdd3 with SMTP id d9443c01a7336-2f03f1cfe41mr379855705ad.18.1796109012000;
        Mon, 30 Nov 2026 23:10:12 -0800 (PST)
Received: from [10.190.201.40] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f147a9esm176429315ad.72.2026.11.30.23.10.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 23:10:11 -0800 (PST)
Message-ID: <8a1b4011-57f8-4b73-a554-1e773dbd6342@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 12:40:06 +0530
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: Add HP OmniBook X Laptop
To: Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
References: <20261201-omnibook-v1-0-48e94b2e4414@kernel.org>
 <20261201-omnibook-v1-2-48e94b2e4414@kernel.org>
Content-Language: en-US
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
In-Reply-To: <20261201-omnibook-v1-2-48e94b2e4414@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: kdtSWm323ndVz5UK_cQL9JuPxjG2Pn4I
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyOCBTYWx0ZWRfX3OX0hjj2MrSG
 xhU/VDZjJxTrHetBtMGKSn/6PT9ZYtMFK9Q8hlTOMyqquu7BUcyxy4iLHbwvNKit5XYleZkBRBi
 3FSinRH6YiFHnGSUnav79A9cCSYK8hSDcrwKtxWnocHzoZnzXbEz0V3A+DKem6Wv9Ucg4/Gupjf
 +ZfJUNgvfVoP+XlQHsEHSs5dYoxv7Ya6qY2QW05S6IOGoS2HE3HOFmaI5PVCYNYFuztEX9NvOwf
 gR9Ul22/U3XyPChCEoy3YiseqV2NPQi+j8yZRa3RXTKGWcFTowWUYZ79kSvdYpmntoTbsQAuCsH
 Bmn7CtFIvmGpoFxBp7Geonn78YB48qzwSWmLulr7oh9E4aqYtfFr/LY26qjwICOgrByW93AkYcu
 nIiN+U8xOgPxOEPicYR/6Si81/bumLU1T+JHbc5kDVVeldkJI6QTG53LkYZmjLb+xHbArRPmtju
 ZkDhUdGE/o1xJzpsg7w==
X-Proofpoint-ORIG-GUID: kdtSWm323ndVz5UK_cQL9JuPxjG2Pn4I
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyOCBTYWx0ZWRfX4AowmJMq5E9T
 XkbrZhykTVMuUndtlRumJd71l0QsFunyWcI8H2nvM+YYDdwfuMfB+jXFykL7T7DQoKSCjNYM4kr
 hyZ/bZ2exqdF31NHGx4ZV3DxYqDTbVk=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0e72d5 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=o7GSjv2neGuWR4mQyu0A:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010028



On 12/1/2026 12:03 PM, Manivannan Sadhasivam wrote:
> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> 
> Add a device tree for the HP OmniBook X Laptop 14-kr1xxx, a laptop based on
> the Snapdragon X2 Plus SoC (X2P-42-100) codenamed Kalambo, which is the
> 6-core variant of the Mahua SoC.
> 
> Features enabled:
> 
>    - Internal eDP panel (samsung,atna33xc20)
>    - 2x USB Type-C ports (SS) on the left side and 1x USB Type-A port (HS)
>      on the right side
>    - Internal USB2 camera (HS)
>    - Wi-Fi and Bluetooth on the M.2 Key E connector, through PCIe4 and
>      UART14
>    - NVMe SSD on the M.2 Key M connector through PCIe5
>    - Keyboard on I2C0, Touchpad on I2C4 and Touchscreen on I2C8
>    - GPU
>    - aDSP and cDSP
>    - RTC
> 
> Features missing:
> 
>    - Audio
> 
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> ---
>   arch/arm64/boot/dts/qcom/Makefile                  |   1 +
>   .../dts/qcom/kalambo-hp-omnibook-x-14-kr1xxx.dts   | 658 +++++++++++++++++++++
>   2 files changed, 659 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
> index 19310879349d..d61e5dd3b96b 100644
> --- a/arch/arm64/boot/dts/qcom/Makefile
> +++ b/arch/arm64/boot/dts/qcom/Makefile
> @@ -65,6 +65,7 @@ dtb-$(CONFIG_ARCH_QCOM)	+= kaanapali-mtp.dtb
>   dtb-$(CONFIG_ARCH_QCOM)	+= kaanapali-qrd.dtb
>   dtb-$(CONFIG_ARCH_QCOM)	+= kaanapali-xiaomi-nezha-cn.dtb kaanapali-xiaomi-nezha-eea.dtb
>   dtb-$(CONFIG_ARCH_QCOM)	+= kalambo-crd.dtb
> +dtb-$(CONFIG_ARCH_QCOM)	+= kalambo-hp-omnibook-x-14-kr1xxx.dtb
>   dtb-$(CONFIG_ARCH_QCOM)	+= lemans-evk.dtb
>   
>   lemans-evk-camera-csi1-imx577-dtbs	:= lemans-evk.dtb lemans-evk-camera-csi1-imx577.dtbo
> diff --git a/arch/arm64/boot/dts/qcom/kalambo-hp-omnibook-x-14-kr1xxx.dts b/arch/arm64/boot/dts/qcom/kalambo-hp-omnibook-x-14-kr1xxx.dts
> new file mode 100644
> index 000000000000..7ed0c42c5ea3
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/kalambo-hp-omnibook-x-14-kr1xxx.dts
> @@ -0,0 +1,658 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +/dts-v1/;
> +
> +#include "kalambo.dtsi"
> +
> +#include <dt-bindings/pinctrl/qcom,pmic-gpio.h>
> +
> +/ {
> +	model = "HP OmniBook X Laptop 14-kr1xxx";
> +	compatible = "hp,omnibook-x-14-kr1xxx", "qcom,kalambo";
> +
[...]
> +
> +&gmu {
> +	status = "okay";
> +};
> +
> +&gpu {
> +	status = "okay";
> +};
> +

The gmu and gpu nodes are already enabled by default in glymur.dtsi, so
these two `status = "okay"` blocks aren't needed.

Thanks,
Gopikrishna




