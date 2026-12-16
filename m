Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414452;
	b=fRP6PE56UaQ3uANNWp6ubajUKcuu1zfV2A/3Z5M+iUzQsCTSh3pihkaQ2u9a1dv/TwWL
	 YzhuG2dqlLgSDLBBU4P8cOCRbDrxe0xP1BPEgSQ6Ua2qxDgEX9Uf+zLSfx5jSlOlKeuEY
	 JjKZjLacMnV5vyXO9FfMJm1+tep26vRRZRAurhFwmu1XfeQjxRuwDdeCRvhDq0Wi6wYRH
	 FbzsRdjwgUFcKwTVl+fXZxYwwZLbSsdUrK57AJ50An9w8zuBvagyQEqm4T3+0lZMx+db2
	 V04dSObUlsTv+c2ys0GV6UdqsKOu5CuujCU1eV5r6+5O1wLAIx2IcerJmXPrYuFSRvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414452;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=u5lcyOo2PjqpW0exyO6njypUjo2vT+8cwCWL+IVb/yc=;
	b=hhXzfdaG8aYkf9YssM1QBgpaik2Os6e84lFRDTdaOZyc9n1Y/ydkhBhntq/G/c1JrKvE
	 DtBALSteQe9zmyfzieh7aX0eT5N/h9ghkdyt4BhkDe19RXL3pZcufCOGxyWAiaCaLrejR
	 p+xLlRJfQoVdO1NKXw6XCiTRa6sPstDLARKWwFOPKjP9hk2zsZzVl7AOrtnF3wuyzqeE1
	 mlXXQ0Z0CEiWGWg/0Ju/rBOxKAjl/2FUpBGGz0ZGhpGF46wBFtDTvZtera/RkL5g6glHi
	 ZGcffTA+ZJAlsv/Wbgf61afY7b9qHJLfq2mwW6J0BxrP7H3fd9sVubjjxf9puLvWFTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="b/q/CoVK";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ce/wwRCh";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7B22606A321
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:47:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7B22606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b/q/CoVK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ce/wwRCh
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8AwEm3435757
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:47:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	u5lcyOo2PjqpW0exyO6njypUjo2vT+8cwCWL+IVb/yc=; b=b/q/CoVKUTGWFAxT
	jBJrAk6Ia/lLpfPH8/ahWVToehvvQ+xGSpi8x3hnlf7AXTr+ArRJeLjThKx5so3N
	hhJkJNdWXp0EXssJFmE7VWE4infUMJlwrG0g72QhKLPWUzLYy7Ot/9/eRaIhSwDB
	Zh/Qd/mWxZR/pNjoQflsfc61iMO6MTqcPlmOAaaDbCFTy+NEyxgm7Snd4b/WxXVa
	5Wu9SGuD4b3i5Bj/lYbgdD6jiKSRHBcr+z9t9Qd5xy766zBNJy0eA+jAZxFfG7Dr
	f1fznr31qs2TbYqBtrM6BKBepHflwXXku2y648dY9LLnrd8K48WmGEknErH9x1c4
	KpAMXw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh1yah-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:47:30 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55f5dd405cbso3853461cf.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 01:47:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797414450; x=1798019250; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u5lcyOo2PjqpW0exyO6njypUjo2vT+8cwCWL+IVb/yc=;
        b=ce/wwRChwLP5W04bkr5uNjBaeXM1v9wK8wRPCLXfHz+UGcnTuSnu9pDh89lzXNtdOE
         TDtCRwWrxO3Tap+/THth4nKluB8bSYTdq+qSgWX7Ied9EXTz/pi4YM3njovpTffQD9ZQ
         Yh6SQHwCdRXvNnqggq4f1U5GwosLXn352ubdA9V9+q0iM3W/6j7TqCaNLJpNIr6EiCeu
         1JLsfj68BK/wxmO0D6AE+wpEh7xWRbZynHdjZT6irotTGc4Hq1m6Tgm8ygESTdVNJtsk
         q09dPXKLLqkGGmaRKEGm3DrQSKds3FoMO50tdFFhV0ulvCe04n3NchaLzT5fevQVqUja
         v2jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414450; x=1798019250;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u5lcyOo2PjqpW0exyO6njypUjo2vT+8cwCWL+IVb/yc=;
        b=xrv7wHtL8b44Cis1nZh0lu0HjWXcSBQGYsW+It0CNUW3B8z4KmlUxG/IodPvaSvjdm
         RqsXHngcYf+ETZ0Fx8hdUDvigvZgTd4L+9+oitMaYB9MomFl0Gwq62QJsp34dQp3xR4t
         qrNbjQN/wklYRUC+OHhmer4YM2mdqYY8+6sWQDZ0ebPsYhRzUsa5A5++FyHxtc12a6Ph
         HeZe6wBbV5CtVZbh6/u1sgm4hXouttQs0/w6b/Lx4YdsXd/r6qVt59UIjlJf+wDDI/Or
         U8yi9gnA7MtgPKFbd8OVrux6r5HLpnusaTg+O7rX5ZyhOVOLINs8u3EDafa84F78P0ds
         FJcQ==
X-Gm-Message-State: AB4q+uElrqUVu3v4+EwXhzBw/JPGUlg5nlaiX2h4LU/Od+nwkjxE7MXx
	MoaS6ssYhhJDaBxixg9KYrSX8nvOO/9Bjx3sMJfCsRJw1+l8kP+YAQBpy6O2EFDQsdkoxdNtAD5
	T2oY2OBS03ftS9iAY6uS4kXOPQj/E8SyrPLUumeAMQZMMeywZVtoxfATy5lrn1xuHiEpb
X-Gm-Gg: AZFdTZf//HYDO0qoIlTMhnTbrnnbybMRfGKsihdIkzHQrxaJ4BoKawoHFNxAHWeIyBd
	Tg7r4rxFVf38nKgwxIY+n1TTyfVsXSMJHJUcbBA2nbE2JzMs61YSvhDYki/tLC7AqYTn6eNwmY1
	PeNylQedAxq6yEQ5e8RC/evgWktyb+8voufKAVKwU3CJvHpxS1+869ka9x2CQQ9bo9dTt3dPbwS
	S953zzXf/W0WS1FZ0iR63R35F3NFaCt2NX6/EDpY5IUZYZdeP9wf3XPwjrmr9zri0EKISPxYpDG
	sOvcjVRID+vAlFSJpEpuee2Hd+gr+FlL44IjSfKT0a9MUyZQnQAOmHbQedtfMWtxF1iswnz7bPf
	64zmegvnhbw+8LEqps3Z6T0MAOAwYs6j0csRn4Sa5MxBqdklC3oEMmm9s/6jOHxk3inBAZlimpR
	Oik3Jaew==
X-Received: by 2002:a05:622a:ea10:20b0:55f:df53:2577 with SMTP id d75a77b69052e-5603dd19ab0mr37227591cf.5.1797414449674;
        Wed, 16 Dec 2026 01:47:29 -0800 (PST)
X-Received: by 2002:a05:622a:ea10:20b0:55f:df53:2577 with SMTP id d75a77b69052e-5603dd19ab0mr37227301cf.5.1797414449045;
        Wed, 16 Dec 2026 01:47:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c567078191fsm64757566b.0.2026.12.16.01.47.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:47:28 -0800 (PST)
Message-ID: <9e8a5229-3270-4bfc-ae89-9ed5eb71ce64@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:47:26 +0100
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
Subject: Re: [PATCH v3 17/18] ARM: dts: qcom: msm8974: add the USB3 controller
 and its PHYs
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
 <20261216-msm8974-usb3-v3-17-22f424155c58@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-17-22f424155c58@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 34pcNxwz6mPEchssYKBnNh-wbvSPvaso
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b225e32 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=TW9wGqM_VwtU34YUd0gA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: 34pcNxwz6mPEchssYKBnNh-wbvSPvaso
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfX9lf6ebtzGC9y
 jigWCLCKEnAQswOTJGXGq30e9uV2GAG+bPIU3Yv+DjYEGoKuhpK/7qwMswAXvAc9hsR5gcxBw2+
 Nx5+CLBdaUSG5xoDEo5Yx6i0r5cyL3I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfX5BjlyCPxCtTs
 xCdIdIpPmqQHpN5fD9PHZCg0tHlGNT9+KAOxed/v0nXYm02uld86RHKHygf4pFKYoxJVshdOK6+
 PMwB2uB28w3FjKjIcR7/alUIEqgnBqU4+bXh9gDyKnoLGyCctz3lx55Hq03W8qLMyWPe74HR1WB
 HJq7RuFyghid5i7hRaIaCs/QmEol4KbYcTACGtllbkLEhf1EE4jYNg53AAwbJWMpYHlFw1s7VFF
 cKYK8sPjWBYczccjN2QHrj2DIsBtBWbfmo8hhU7xQkqFtt1ZcSFfT/Mn5QtjJLgeRte4ezEg7Gj
 i6t4Y1yjXRxUTPt+Z3/irPQlsftl30IisnFjzKzBUFXGpPEtb7HzXfxIcEEC+D0TfGTVrNd/JSw
 hNxM0nnwzC/egSDoGcYChbJ9Twlvy5TOU2R1UOy65g3mgw0bKSwMiFUi3+58BYPU7LSIsR3vPr5
 tJFYxLKFBy00QjEOolA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160038

On 12/16/26 1:26 AM, Dmitry Baryshkov wrote:
> The primary USB port of MSM8974 - a Synopsys DWC3 behind the standard
> Qualcomm wrapper - is not described, so boards can only use the two
> ChipIdea controllers.
> 
> Describe the wrapper and the DWC3 core together with both of its
> QSCRATCH-controlled PHYs: the HS PHY at qscratch + 0x00 and the
> SuperSpeed PHY at qscratch + 0x30.
> The HS PHY reference is the 60 MHz mock UTMI clock plus an RPM vote
> keeping the XO alive; the SS PHY takes its reference from the pads,
> driven by the PMIC differential XO buffer (diff_clk), matching the
> ref_clk the vendor kernel hands to the DWC3 wrapper. There is no USB30
> GDSC on this SoC; the controller and PHYs run from VDD_CX, which the
> vendor kernel keeps at the nominal corner while USB is active.
> 
> Like on IPQ806x, the PHY nodes overlap the QSCRATCH region of the
> wrapper. They cannot be children of the flattened DWC3 node, whose
> child nodes describe the USB devices behind it.
> 
> Both PHYs must be described and initialized even for high-speed-only
> use: leaving the SS PHY dead does not just cap the speed, it confuses
> the upstream-facing state machine of at least the TUSB8040A hub on the
> APQ8074 dragonboard, which then connects but never answers enumeration
> in any speed configuration.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

[...]


> +		usb3_hs_phy: phy@f92f8800 {
> +			compatible = "qcom,msm8974-usb-phy-hs";
> +			reg = <0xf92f8800 0x30>;
> +			clocks = <&gcc GCC_USB30_MOCK_UTMI_CLK>,
> +				 <&rpmcc RPM_SMD_XO_CLK_SRC>;
> +			clock-names = "ref",
> +				      "xo";
> +
> +			#phy-cells = <0>;
> +
> +			status = "disabled";
> +		};
> +
> +		usb3_ss_phy: phy@f92f8830 {
> +			compatible = "qcom,msm8974-usb-phy-ss";
> +			reg = <0xf92f8830 0x30>;
> +			clocks = <&gcc GCC_USB30_MASTER_CLK>,
> +				 <&rpmcc RPM_SMD_DIFF_CLK>;

These clocks smell a bit..

+ both PHYs need a VDDCX handle

Konrad
