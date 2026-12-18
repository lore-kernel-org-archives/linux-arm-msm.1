Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599824;
	b=44DlmksXFAKC9SE5reSytNiWVGSnx+0/MXbcEb8QmWQrZAeBg2vJiVLQbxoNgG6raoVF
	 Lm+CXE1t6nKbt4mboH0Ewx57VtVBDUTMwurIyMS9zQLT0L0nt0ht//+ZY6nLE66CvNI1a
	 5hsMd7IMAqsEBdGBZu9seaNoVobFMJ73XQAwNRxwvFKuy7w9yOlIcCGTFU5/AsTvTnK0K
	 PytevNjn1kBykLGS1VNA8F3GZVJpbC07vLZxtSsBn7cQX08FV3P08Vs4mXJovuvKWaX/V
	 Sv1dGQhDpMejsr2BL9vDbgZzbdyciOMI4670/sV9g0kUDBws990XQtX3A60qjXoGxdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599824;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bycG7Tj7suBvZp1gso/Ccxx6IK7jH7vZHuOhkIyxQqk=;
	b=O/4FHS8/X3QZ1Ce6oRtcmZdXkj5FiNEfeVwmta7Br5ASrcl971zWFSw9zyz6yz0mSy0G
	 9AbCAq7w04o1uJgLHLDsko+3Ay+s3JtUmm2CtcWv+AD+mRlOJhDZOr4Gr3wYclObvEBX1
	 GtMLDEuBxzJui9y2TAG0jN8PQVwJVpdv3eSyxqQATGnsffcxCsqxA6MOWFWnEyr1avQMe
	 C2lYOMIHIjIlc+NBbCyNGme6CZLnjulSUoEo2ofPmWVW+fdUrngdIlNwCf7whF81/J+46
	 mZRejeNy6QypVepKn5OxXZKrS2sWq48XATUyukNpuJzSDaROuCCTYqNaWlUrXRzH2tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DW2E7Ufj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ds1PeqzX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F382F606A337
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:17:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F382F606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DW2E7Ufj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ds1PeqzX
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg34Y2620336
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:17:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bycG7Tj7suBvZp1gso/Ccxx6IK7jH7vZHuOhkIyxQqk=; b=DW2E7UfjW5Las4I/
	HTCUkvFr576TXAXD1cQ1bpwwg6uC4inM3wkrScM3fhofJscM9DU1wFFn2rwuv11h
	rs1v04pQBstgDAzHXU9mEvx6VFGO6sw8zc8FcAdIjnqjkW6/kEnpr84HTnLLTpL6
	7+V049q8DafDCvXkD4vOLFDMTQNKXGkNjcTPBeDwKPNmhmR6V3FqxihgxjS4bNMo
	KMWwsTCQkuzDG7R/zwJtJYvVCWW/8qviKUBuSoCKlPWmCykPPBpDoIf1EJZxgCuz
	ds2KpYAWa2lj5z3DzqP1TWiOBucgKn9glavMDAbBkiLWigU/f3/Dg2D3L3p7jq7v
	uOqV8Q==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7abuf4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:17:02 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5c9e0f047a6so133916e0c.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 05:17:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797599822; x=1798204622; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bycG7Tj7suBvZp1gso/Ccxx6IK7jH7vZHuOhkIyxQqk=;
        b=ds1PeqzXNzoc7B7K99T3+wSE4W7OoIIebUjLh49kKUAcH5BX/DiVHXhAu3nPkV/MIA
         l/nj9wDr5FzkFRNxVibL3FP0Yr4JlViNCMKDZPwsV2Me2IsDFslcsQMeYVxLkOxEtTCM
         VLwflfs+0V1+qblxHEeBlM83lMxKc1+t+rZ/YbXaUYh4oBFljIsI48y3PEExVEIGX+1Q
         NY/bF2BPC7xVjakfGSa71gb5wnKDAaGIeWPQWnc9BHusHjyjl2Z82bfoQ9ET0sRrNtpW
         OWbtkOWBecgznMkSZXd7jq3Y9Funxq5Yowd4TE7kQqmN1LqhBDsPyeTxiuS/NccJDiPk
         boUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599822; x=1798204622;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bycG7Tj7suBvZp1gso/Ccxx6IK7jH7vZHuOhkIyxQqk=;
        b=OMBaUS/uA1mt4BWWQrTrRMtCFGQ5FGA6rITk/DJXhBWCBSq+FJpXFAeEiYjI8VP2T7
         Fp1AYcFox9UM9qlDcn8ygFHYeta2gSryP6fSuwf+9qLdryFO4yUt7c6NAmWb3YzQ/zyZ
         eoHl83URZYrQ5emSoV/TFKoMKbh8wP9UFF7XDM5MUCDBHT2jIiKWVA0z1bgtX64yX7+X
         8aFRRUSNk/tH2MHfC5jdvCi9gLrVsIZWOOBPh15N7XLO2+br3mGjOohlAYLbFa4vXkIy
         NA02VrT3thJ0i5Ie2HDa+xI/A8rfttSXrP8uEatOv1lwLZVYAOEsgZeMM97UdHKKuNeP
         qFqQ==
X-Gm-Message-State: AB4q+uGjs/61luwmXwR1LLGVa43wYGx5EQ1tYnnVDijlGBsq1Psos45I
	L/tCXq1qsJz+jEcl56htbxZeeYPJ+mxZkPh5sw+70B68gzc53u6YCU2PNiTcX9aVvGlrMET5nIV
	C3qlc1Ezl9fZ2wMLUMktthHl/9g5+0+f2QDJYk17Pbyytr4qObEOMSe06cveRjkq/OP9X
X-Gm-Gg: AZFdTZf8rP0zZd1hxbG91dndOs7AJ37YlSAD/A45wKzIViIII9fbjalBJiXJfoiRZYt
	w3SewPN3OlNLSfyJtTUDVrjrGNsllz4aNgRpwXGagjaeIwuOBQqj+Kp4pJqjZubCmXrCbmt1dJq
	5tXUxAKJJoIya3fXemkqYkx19UJfS8HkChAIVoWJ1Nw9hbvUmzaTTzWGfTgD33AWQxSWq7Sg3Ho
	x+FoAVZK+up//0bvy0yGOyPmb6hgn6hAQ2Lc49/YkFuJuPqk3WvXKX2zaX+3sagqgTXCsq024Xi
	gebHUCNJ0TGmiWApxQIAGefMOTtyjb6dAnG1zXaEkHo1iS9WGNQQzzknV6dasROQKs/7+V0rIoD
	hCxsvWbm73yulsR1WNsaF+eeU279kFEQ0l5nTvxveV0C1clO6bP6bvQw/nJL3r2UjmGsR/yqSSf
	SKAl9hqg==
X-Received: by 2002:a05:6122:e01a:20b0:5f1:cb96:9a1c with SMTP id 71dfb90a1353d-5f1cb969cd2mr633018e0c.2.1797599822082;
        Fri, 18 Dec 2026 05:17:02 -0800 (PST)
X-Received: by 2002:a05:6122:e01a:20b0:5f1:cb96:9a1c with SMTP id 71dfb90a1353d-5f1cb969cd2mr632942e0c.2.1797599821507;
        Fri, 18 Dec 2026 05:17:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecefe1sm262393666b.54.2026.12.18.05.16.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:17:00 -0800 (PST)
Message-ID: <abb0f816-c827-4734-92d6-40fe7b28558b@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:16:56 +0100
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
Subject: Re: [PATCH v3 22/23] arm64: dts: qcom: Add initial Camano dtsi
To: Aditya Choudhury <mail@inferno0230.in>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Srinivas Kandagatla
 <srini@kernel.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Krzysztof Kozlowski
 <krzk@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
        linux-mmc@vger.kernel.org
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-22-33971f121835@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-22-33971f121835@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b25324e cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=qMWoSTNsDcoQiBdHuD8A:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX7P1rumeZcAvB
 /19+gb7OjbPJWoxbuKXR2GNEXHbu61IhrG4DQpFHYNmPnA/lD48jt+9sbbBNsi+QJiET0QiqsVJ
 3JLj8gwFILqosS+SUZdDhk3X2g7da0g=
X-Proofpoint-GUID: p0Y1luWyGHHXJHK4q6Eht9RUdTRmpDFJ
X-Proofpoint-ORIG-GUID: p0Y1luWyGHHXJHK4q6Eht9RUdTRmpDFJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX1Y9uzGcUDeXi
 26SJQEhqtvb1Yfbl6woXtH5AkKBQpOAgioz+fnglclM0v/PihvWELIWAiUyJqmEAclCrsxkXxhW
 dB7chZxOKqcuX6APyQI0nKtYCbUtrxG//tvEdOlsTqkuoXOvnbNBUgRhllD0sO30bPey2eHnT32
 q4BQThZEgmpsIsgYX7VNSn41fYxK7336R9J5bEsvAW89695pPsN/dN62XbcHbFevkreMsiT/QTj
 Mi4K28GOcN8PX9f6rh9jF3EZ1yKIZFOEzAYZxlGkreIj8Z8W64a3phRMIxbxvuqde3IEmZgnGws
 cUrIydQ5wbhEiDVv8lMpXWFMYIzxUG8vtfPhAHnG0yZfUh4jPYFJtxYNwd4823jgLmXp0AU6yk8
 Na718/1q7kt1hSRCRGOlnUAtG0V0pn9hYauWHANjAvGtmE0w2J6j9IBhrw7WhSjupvP3SB8+Vpw
 n10hquvo1wSbPu+Ld7w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180052

On 12/18/26 1:25 PM, Aditya Choudhury wrote:
> Add a devicetree description for the Camano SoC.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

[...]

> +		tsens0: thermal-sensor@c271000 {
> +			compatible = "qcom,camano-tsens", "qcom,tsens-v2";
> +			reg = <0 0x0c271000 0 0x1000>,
> +			      <0 0x0c222000 0 0x1000>;
> +			interrupts = <GIC_SPI 506 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 640 IRQ_TYPE_LEVEL_HIGH 0>;

Sashiko suggests we should wire these up to the wakeup-capable
PDC interrupts: 26 for tsens0 uplow and 27 for tsens1 uplow

> +			interrupt-names = "uplow", "critical";
> +			#thermal-sensor-cells = <1>;
> +			#qcom,sensors = <16>;
> +		};
> +
> +		tsens1: thermal-sensor@c272000 {
> +			compatible = "qcom,camano-tsens", "qcom,tsens-v2";
> +			reg = <0 0x0c272000 0 0x1000>,
> +			      <0 0x0c223000 0 0x1000>;

Please use '0x0' instead of '0' for reg

With that:

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
