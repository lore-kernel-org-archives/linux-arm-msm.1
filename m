Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300620;
	b=giq68pru+5rwThNAJne4/HxlnID7N1jtV/5vdZ/z5izir1jo7BUI4sQWvP9BOWEIoqtW
	 zklNkdTGfBac0/cjx3KtrVKLNwDFQ6V6RqHmB66cKXcwjcKrjbzQ5xOWB1D4t9y5W5EFN
	 duDUwjRF1kiAQqsyIyG3O49CJf3HdCoRyjqjygdfJlg70dIiJb36w5al/NieIoe3lufuG
	 mvyKlui+URImu76Hv7vjihn55QVxowMZ4sE0E8ekdmPutjKEobR7UqA6uu8KidI02pGBm
	 uTnmKFSa1ENOh2UDUeaDnCkI5pIYEfYTdboAqjH+7qS+Boh3wwf0Co/RcLo7tUUbxtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300620;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3bOAASAM8dpBIe2oear/AD58v/Z09FyIOBrFjR1hp0Y=;
	b=uo+R9q6Wzcrl2y4XfDjTMVhWWLm6LT0VLW6msTDpaUpuIxMy84FxKDeZPJpfTZBVrESv
	 1OuU9cZUFNaGv4iNaKDIBJDxkvfbwEmEDbIgcDPxZk4AIDwj6ms2I2IArRWcKPJIthZB5
	 2Pou74CaBG3oCACiNwl1tVuJB4dzhq+V6NoTZ4Zpf0SzbdMC8Rv/eXH3KmGj8+vtlhDme
	 F4PljYf1lL0XonqCC8iQHiEMDvmA8t3B7ifsWh961Mert40G/JOuKSji7WCOnbXt13Kzv
	 +T6Js4Xt6jrIB/ZSqCj70N/2ljAW9779oNdUH/0IWLqKpciBiS/+TGjmYNWMf/TQZmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IjlunB6C;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bmYSPUiw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A83A0606A335
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 12:23:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A83A0606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IjlunB6C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bmYSPUiw
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AG43e346255
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 12:23:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3bOAASAM8dpBIe2oear/AD58v/Z09FyIOBrFjR1hp0Y=; b=IjlunB6CgYL88ds4
	qGnEICXuN01l7X05gua5vMAB/48H882qz9HlBAseczjInyYs5ITgAtw/IhLUy2iS
	JkytkiJ/3X1Hn+7aUXTOzK2sB72lEH9Txdytv4ROef/3VxBrgG3qChVX/jn8PI5y
	n0tbd1dWcANjBI1DT+yX9yvfbQBgkoe5VXRnLUVmpTJtvGhkvBmUEYggi8BEMF5C
	EPYeieYHIkKOsDdeCsWckryd8HfUqjoRx+aCs53iEKZJYu4tGKbz1ilRbSRKTh+B
	IswKLo5R5rN4mVNav4NZL6sQVra6vfvqNw+sXnQFquGRU/FASqzEZt5x9R46gWwC
	3e0/qQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqhm4w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 12:23:38 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d3ad11f50so21671121cf.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 04:23:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796300618; x=1796905418; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3bOAASAM8dpBIe2oear/AD58v/Z09FyIOBrFjR1hp0Y=;
        b=bmYSPUiwKakF5qC4MUy2E92klhvMm5JZfHN39SRoIo6ZWZIHh8ctGYaJms1fWAbSqO
         2gjoQwa3vYFrAcE793sC1CZijntb7XjleBAHaKzxOPlCSf2rBAXyyCBDiPuUSdh+XY8W
         G5kGFBCNK7k+Huupum8lBplkv5v5EPDJJ71dyj2ONlQisk9/UGsDhszviu/dnpRRlgQG
         jhYjOnN6ZERgIJMMlV4K+AbLGJKSirv4V4b2caTK1PyRJpllT/qEdkeRUeC8pQeL9/Oi
         ly3rkzN+LHt9HwbmFs2VhnBGK9Vwxryp16fTZMtSQA9c9eNKkjp/07yC/ECdk+vpCgFW
         KbZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300618; x=1796905418;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3bOAASAM8dpBIe2oear/AD58v/Z09FyIOBrFjR1hp0Y=;
        b=rhhWKTbuKfxq7tJCzWNvPHK4T5h4JsiighwzsVTSGpfLxfQLmiEUoTPuPHYgkopVXM
         r3VfX8qbSYGyYNgqxtiBiGeBnr9YZsKYzkCMz8pQfRs+LDoBVk2lFfAZHC6wD7klNjIL
         BUfFdAeo/o98OQgyS56aQD+hewLJnBDfn4dGwx+66Y8iH/SmkGuvAyLruSXjgvsu2/Fo
         8p8RquMSL2acZ4yv8jtdVetnRz0Hydl1qQwaqpbdaOXoZ1DvseX0c9PFS+J7cKpop9+U
         /HNe/AbGw51ZMJ3XBSZwzevsDiBfzL42bMR0oEmWxP/UZxH6arUcH9gsawYgAAxxDzj8
         /w2w==
X-Forwarded-Encrypted: i=1; AL+hErGPBWPphUHmkbQpwjUK55S9h88A1GxorsG3G0WcKEeX++H/3kC0w24zz6r1FoXR6QshBuSSL1+LN/+1mkrI@vger.kernel.org
X-Gm-Message-State: APuU4Z936nZA2mEE331mjFI6LCcLeP2LMsNIXiWfas2lqFkqLiMjP4oA
	Fye+uAh0TpcAztU6U6ZS/0qkM++8/aJz+z4NteyyDeEkz40Gezfh/ubmUxCHP11Pze4oHHxhHpU
	14HvBszOFVvg4x9frc0iMs0uNgC30bwMf4P6K1jkqbZk6QUKRXsy53VVtwlKN+Plc8NbpB3zMVS
	dl
X-Gm-Gg: AZFdTZeRC3fQupuw8yIK5DcJrVyQNXdpTz+MH1p1ncCaQiIHlVDBzYZ3VA9wC9uo0/a
	9G4drO3p70eH5kQdV8hrShk5bOEXnJdjO7DwCXJSsQ2ph6+6BqBxEq99VCXsZbum6ObXALfECa8
	g/zhnFa7tQT0jg7pYzAdr+Oc26nWCpVOR6X9SGx1KeVRLUmwnuTloUbuSXernpo6b/2wH+Dpi8S
	AUeuyX3+G9j9mxa6O66DOit9zv+CiAPkV7ltlMacG3f7L9IIRyHPzvNemNrdPUG85ljojIEUcak
	FDEZMAy4y2IgBrshZvR8IZbaWTL1OtoeXEBO39REyNAA54oIHQDeF28qoSi7jnJ/6w79ETxq0qA
	542K6q26vLWZum88fxQt1DEF7xT0z27q/363aaFMjVuNhfx+hMnobfbGxuwI3t5JNG6puHw==
X-Received: by 2002:a05:622a:e31a:10b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e2ab58127mr17873521cf.5.1796300617750;
        Thu, 03 Dec 2026 04:23:37 -0800 (PST)
X-Received: by 2002:a05:622a:e31a:10b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e2ab58127mr17873141cf.5.1796300617196;
        Thu, 03 Dec 2026 04:23:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba37109c58sm16885631a12.33.2026.12.03.04.23.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:23:36 -0800 (PST)
Message-ID: <99e8624f-db2f-4782-b1cd-f5ffc2db5aab@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:23:32 +0100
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
Subject: Re: [PATCH v5 1/2] arm64: dts: qcom: shikra: Add CYPD6129/CYPD6229
 Type-C controller support
To: Akash Kumar <akash.kumar@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261126104201.1613183-1-akash.kumar@oss.qualcomm.com>
 <20261126104201.1613183-2-akash.kumar@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126104201.1613183-2-akash.kumar@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfXzvvNSD6cjx5F
 PJvAfO5gs3NOMa0uTcrB2cG+i23s0GCKxqyqtUjfmCfbsNiMOVKzFp1A8PNqhzlUR+rW6P7TNp2
 fh+29inxkBOLW7CcE1WaT1XF0jfrOcgIposBphDMAukHF/NyRYEyHKK6sQLbe258IY95m/VW3j5
 2PxQuP9ITinEPX7XCMS3FZ3HMDSuqDW0wjnEHgenGJUunQdyQjTxIhcV9L0mYByuruP7vaFpm92
 b3wc9pZGJCoQ0G+bcAEcYgZbMPM37qz0Dh3EYHJnKsSw8+A0HATQuM37L/7vy7bl5bBuDTNhQND
 fuDu2rKyLYxoZ1t/vijSuIf3TQ/ZRt/JB+3F9E7Af46jfL3apeasGBWdwEQf51i7cAUC1oKMk6Y
 LixnbMiNnvjnMAzKdbMjgSw2Acxcptiaravod9l8XsdW2eS6PHaDebMi8g+TzOhCJBIsWoUUMHX
 7KYNDMDuq5zAIr7xriw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfXzx8uQX3gNYd2
 9e0kCIgsqYLzlRrRa0uKJiQY+78w81mK5Vp5W1PRvjJM3xZDI60r9zaBu+OyJUV5c29/KYDGcrO
 WTlQzy4CNLoYK8Y6cZpHcfX53qh2aMI=
X-Proofpoint-GUID: hkg4jYIFLzSnr0sqRh3w6elAUnC04_9t
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b115f4a cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=6e8MmgHl7bhPx4PqbOAA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: hkg4jYIFLzSnr0sqRh3w6elAUnC04_9t
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030049

On 11/26/26 11:42 AM, Akash Kumar wrote:
> Add the Cypress CYPD6129/CYPD6229 Type-C PD controllers used on the
> Shikra CQM, CQS and IQS platforms, and wire up their connectors to
> the corresponding USB controllers.
> 
> CQM and CQS each expose a single USB-C port driven by a CYPD6129 on
> I2C3, connected to the HS-only usb_2 controller. IQS exposes two
> USB-C ports driven by a CYPD6229 (CYPD6129-compatible) on I2C3: the
> first port is HS-only and connects to usb_2, while the second port
> carries both the HS and SuperSpeed lanes and connects to usb_1 and
> its QMP SS PHY.
> 
> Both affected USB controllers are switched from the board-default
> peripheral-only mode to OTG, so that the role-switch framework can
> move them between host and device roles based on the data role the
> PD controller negotiates.
> 
> The PD controller's interrupt line is routed through a TLMM pin and
> marked as a wakeup source, since Type-C attach/detach and role
> events need to wake the SoC. On IQS, the 5V VBUS boost supply is
> driven by a GPIO rather than a PMIC rail, so it is modeled as an
> always-on regulator-fixed node, matching the existing boost-supply
> pattern used elsewhere on Shikra/Purwa. It is left unconnected to
                                   ^^^^^ ???

[...]

> +&usb_2 {
> +	dr_mode = "otg";
> +};

OTG is the default value for this property

Konrad
