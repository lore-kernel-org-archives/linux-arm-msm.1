Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500262;
	b=Kj//5KPoEYuxqwKbo6m7XfacNNCyzTFYo+dbp/YcejlAxCw9TS5Phjy480tZ+ObANQ9j
	 wqFTUce5UWqETQc/9jZ0BCy934/ua687CdM6KtUPhHG+efkm6NcEh306RjrcQbk/euGy8
	 gKN9w26ErUDbafGDAJIpmOhzAv47PVYVMUb8/agoub09v3ByAJ9YAHRkv4C4YGkK6UZ8R
	 WeAbXCkhp22dyR8AMoTLa6ky+OaWO9JQzntaleAYxVTa64+CZdGs3B5iDxWEKg2EIRNYU
	 zVejoDOP/dKXnFzokv3QMT6e6EtjPIK9y5sP+Vk2Jk496Zwng1XbQEEDTedAiYlT1fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500262;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WlTiv3WVIo5JHtcwNkMcnBAXROo5zw9Q47sUKVLSiUQ=;
	b=sqR9EkOAkKxmbtbRfQdZ+tHnxglvuKxra2tqzjO0OITpMCXBVQLJgTMOWemAV9L6hxMn
	 G+6dOIIaImZodTMkN1wMKUGysH2YiiX3L7wGueAlRlfeqHaBce3LqR+HxNaB6gBlven1V
	 pNAhYOEo8HXO+i4xEWlR9J76DaQzGg2121RFS7skyO2Cpo0qRMjDvCRtWaFKv6t9iOYUw
	 3HXduQcJULo3yCEFa5jh6FaPqLUPbp/40CAH5lmgFujNrgGS9htKg47SjX8zicf5xjNTI
	 gyNMonmWrGUQLMNuLwFofQ5wFT5YKJaA2ExbJIt0FoJSqrlTIHV0t56KOYDpYnSqgCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iRVJn8j2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mxy6TosM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 429B1606A32D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:37:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 429B1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iRVJn8j2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mxy6TosM
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cD0i2944094
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:37:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WlTiv3WVIo5JHtcwNkMcnBAXROo5zw9Q47sUKVLSiUQ=; b=iRVJn8j2cqBsfuVd
	+Dz1lvelj1HvJ44QP/rBKp/iLy+/Ga9/9xsaa/XAdlVYdOIr0spgeJElRfrkQRRU
	84bmRKeA1BjKsaD2rhx7l3qjPEnD3ZyD3QbTflqkge4uJ7e/pdwpH/D//GemqL7z
	nDx+8pga9e8dfVZjtGPdMWVpuvBHqWty7gEFJ9lPEpHC4h08ZJIk+Kfkv9LkVjTw
	5VNQ9ISW2JZ7EqVsDyVuAqckMnx8OUAwxCuaaqjGYGPdbgVd/oEz39xMaBOQz3Vv
	1IhUuF5qhFy97OqHibJzf74n1nxGhbfJz38v3AI89LexHtwzZhaS/cWwGVCqW37R
	jmnoXw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hghdup-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:37:41 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-56033a7dc23so877511cf.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 01:37:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797500261; x=1798105061; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WlTiv3WVIo5JHtcwNkMcnBAXROo5zw9Q47sUKVLSiUQ=;
        b=Mxy6TosMO45abiUtd4dcRnuR5hU9/UdynvzS+DS0HQYsgpZETYflLsgUrWV1fncrER
         rMr5d0QaBmn7+RsusxDLuqDI2HzK5AOCeetbXfZRg3OY9HiuQEIcjG3R/W1PLzQ1y4G2
         BSEq13fN8Illn/yKWQj/E/sil/7rOz3uTj+Fhl/uJ6KcDW+77R8oQi9BFRU8SIAlFdpa
         JKbNgQS54Q4BMOdpOdsBkvQ7ykag7pD/kg+yrBtFpz1Slu2f32S0ZX2WsGnfvzAF18Lp
         75rn37+GfGSkMslcBWks197CmrGdoQcl6hJMRD+3/atAjpyHuvPdYXwsiWPMxQsiUVYR
         q9iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500261; x=1798105061;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WlTiv3WVIo5JHtcwNkMcnBAXROo5zw9Q47sUKVLSiUQ=;
        b=fL6BdShzS3IG0U6ZeCfNu7LvL/ZvNWNweNEiLOpubbOsYe6D/Gxo19lgCBwiBR9rLT
         ktfCfEgkFLpfGL7mx3ZD/w8S36CQdZ9YQB83XK+UPydidpg0vEfmctUKEy5sEUJxBoZm
         JaV9yg54/IyYkYV0ve+SolEA/T6cjp0Izet0Aras1bNz4zLYRgCaoNNip9ZLvWkxnFKt
         +jMHJf3YMLZBhi5UloTWOA0JXrEqgjQA2k/Ta+B3NkFmoV6BUPbXFRPpK2LHOQMLUhcm
         wQomq3MTOTkebSK7PrFvxc81leGVNpkChe7+udCigJRqqk8mN6LAbcltvNqw0THbZ+Wq
         06WQ==
X-Gm-Message-State: AB4q+uGpXxnkX5LQTYp7NqcO+HIMt7Vft7YWR+4If3kgWpj1o9Txr51R
	RCAc8hJS9Om8WaGNyEoHym+J79hClOV0WLFwUnGJw2iYEJLEf9B6mCWeBO0cSiCRBnjUyoAuuhZ
	ZG6EIcMcq4SlwvOyMuRIt5k/9jQG4iSUk4aiA0mjlui9nv7bwxWVdovuMWy/6yYyLRO03
X-Gm-Gg: AZFdTZd4COjEWtcTudjfPI9Xok8P8SMSFztUfywjTwKQZqYh23BSNpS5DMotosst2gU
	s+qegdKmiXAzKd8n+dlONmZOFb9si2o7keHyEHCfSdSVpKnd0f85d142OAy6QlKm117+C65eUGe
	EArFq1WZkkulf/CeiDmo/tX3N63dvEgO8xzQBAKUHfx278AMETgSb7MxdqSI5aH5+SKFmok0fbP
	DkjFVzwuRZKLmoAI1s7RgLtNvBIa/SrFUwl1ox02HZ0w2tF4Z83eG17pmjUGzoHuh4NwEWdbF+J
	4R4DuyBaSI4BO7TH2hfUp2BDoagxTxTAvh/Ojlx41RrA4NYp3KIQauelng0sGTq7qmrQMCmXUNu
	hzDAImAHSk4DSmS4QYvFZ0/dJ2p52x7bKhkHJ43l7Oi/PPMLBcUFCDWJJSQLQXMj7uGl5w+o6Xr
	CRaKnliA==
X-Received: by 2002:a05:622a:a38b:b0:55f:142a:f097 with SMTP id d75a77b69052e-560508bc349mr19534201cf.2.1797500260588;
        Thu, 17 Dec 2026 01:37:40 -0800 (PST)
X-Received: by 2002:a05:622a:a38b:b0:55f:142a:f097 with SMTP id d75a77b69052e-560508bc349mr19533811cf.2.1797500260009;
        Thu, 17 Dec 2026 01:37:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f0030bsm153554466b.82.2026.12.17.01.37.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:37:39 -0800 (PST)
Message-ID: <a1338dbe-aaed-41e4-b45d-2a01eec1fd3b@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:37:37 +0100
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
Subject: Re: [PATCH RESEND v3 2/6] arm64: dts: qcom: sm8250-hdk: Add LT9611UXC
 HDMI bridge
To: ShiTou Hong <redstone.dcity@gmail.com>, andersson@kernel.org,
        konradybcio@kernel.org, conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ShiTou Hong <dc_redstone@outlook.com>,
        KancyJoe <kancy2333@outlook.com>
References: <20261214100225.2115624-1-dc_redstone@outlook.com>
 <20261214100225.2115624-3-dc_redstone@outlook.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214100225.2115624-3-dc_redstone@outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: G_MIHVhXdC7X01E_Ew_Sl7iCV-rmjd-U
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfXz6R2o8SwXY/S
 ZvuqtC4VLwPLpdtdpeYZdPraQ104gCEex9FIVyUWpunEVqCGipUcsfQ5Zd7UhIDMjwP2PBqo9D2
 ZF5yBvVjIRiBAO7dqrn0vGwnTWK7yT/y4qano661qJB5KNVV8iqz97N+5RXisJ5RJ07JU/R/IUH
 cQeRmou3wqOThZ9hUI2NPPlKVF/JdCP72jdddENLkTF67qJB7Yx1nyFIKOO7E3h0f2cy8tbShL9
 E6grIQsFOSvAAeqP7U2BPjH1ZzNBrCDCYXIfZyFkSop30SPe7ChHaCXGP70LUk9sq+CdZ0igHVO
 E7Ix+vFso0rpMgI5YOz+hARmv384My1V5nciUvWdyB2gxxymDJWKo2t+iRY0/MUJbDD2Nk1BRR2
 w624W3iTlblncHbZ5Sm1S3xWAg88xzRKZb+GsxvkB6U94EuU+06cG9s3DORBHomQJAnfGhskL9M
 fNjIi7VZOXuIed0Qi7Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfX5tUpOZSSyJ9j
 VzHraw5NgrKGj5o+X1EsO6oxTevih18Wg/E9yy5Rf1rnMNegLAfFR3oky5DgppZ3vKyxmgbC+cs
 Vvxk3p1nQZ/lYI5nQ3K8/u3FDof34lU=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b23ad65 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=UqCG9HQmAAAA:8 a=13fkrbWJvj_xoKCIhmAA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: G_MIHVhXdC7X01E_Ew_Sl7iCV-rmjd-U
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170038

On 12/14/26 11:02 AM, ShiTou Hong wrote:
> The sm8250-hdk has a video bridge chip LT9611UXC
> converting MIPI DSI to HDMI, which hasn't been added
> in the dts, so we have no HDMI signal.
> 
> Add the 1V2 supply node for the chip and the HDMI connector node.
> Enable the i2c port of the chip, the display controller and DSI port.
> Add the pinctrl of LT9611UXC's RST and IRQ pins.
> 
> Co-developed-by: KancyJoe <kancy2333@outlook.com>
> Signed-off-by: KancyJoe <kancy2333@outlook.com>
> Signed-off-by: ShiTou Hong <dc_redstone@outlook.com>
> ---

[...]

> +	lt9611_pins: lt9611-default-state {
> +		irq-pins {
> +			pins = "gpio1";
> +			function = "gpio";
> +			bias-disable;
> +		};
> +
> +		rst-pins {
> +			pins = "gpio2";
> +			function = "gpio";

Please add bias/drive-strength to both. If downtream doesn't list
them, please read back the state (/sys/kernel/debug/gpio should be
good)

Konrad
