Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205670;
	b=ucOVf8K5dLLDJGjArI36XnY1DbBCXOHHw1S4JpJ/F+tMM3LRRSW+yWJ25Z3jUV2CNTBv
	 VXv4ZFonqDOMGpWnrLJSkpX+Zgop31E5cZ7ivgeLswUEUYCiNiCyX41B28ei+AeastRbt
	 GoOFmNqb/IOXTVyU3CRRE0siiOY8DIPgMD1wbrjOVqFjp1eQbHWLRl5P261tuZpFwV+Yl
	 /NlSUOvO7bQgWq44aDcmUE08jSgUiFcv03KGMZDHC29pzBmwcnVw8rcuoQXrkba7MVD5P
	 VWHX/+jIMHiu4b0PujrfvQQu8o9tI6wL+HwHD4fOibVjO5e/OwopFe7hJ4yr+Tskzyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205670;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=XvelRABI2BvT2f1ph6pb1a6jTW1hL1w4CWfyNmAaEsw=;
	b=2XMSbMQ6bCpSJXcdpy9CN43Tz3DXuIph/kZ6B43aJLSACP29PEIBncIld3MQ18Q14z8C
	 Ml+0F/GsG8izM4OjsuBdRZ/ze6Fn9AzX6va8/8Ds9jLdqFhztEXGHZBBtHA9mZc0IoWSm
	 t2A8rFrG91YKJtFsmhcTZfxIVBP7OtjOhGBEYaeCdQkzfQuYyEXWj9ja82jevMwQ5/ZOD
	 kDWaDbZEv/Aae+K68e6DQTx2TZ8TIl/pfFpPGKFGa/bgxeuX9zd52UuiGsQ2SgNzvAhTF
	 OlXkiFA4ewiyynmNwExglOeWENPB1dEQpove2DUx90Y0/2h6gqN8Zh8q84+gbzM1Bpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FrSKayJU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ibHFJwE5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC8DE606A32E
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 10:01:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC8DE606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FrSKayJU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ibHFJwE5
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pBsQ3684840
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 10:01:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XvelRABI2BvT2f1ph6pb1a6jTW1hL1w4CWfyNmAaEsw=; b=FrSKayJUZDp3dPlU
	Z0YYekx8LxewOJfzRLWxyMHt6wwxbd4HqgFj2BhCo5MvLpjNV9OoQ7M8+251HX5H
	rZ1wvKJTw82fiE89c0allZrJLsRvlm+ngCqyZ8cMw9KZKD9c9Reh0TRrXF+45siR
	RSNyajtnNHD4FrJjq6hadMGNXsiXycmFetkWsBaA6oBFqK6CAzS76ZeMBlLN4p7G
	Zdk3zzM8WrmbHVvI5a2gWjBjrW1iPD+ZkxEGS0tiOxrCX0+6qhBVkKgwjLsMiZhX
	TU0iTqEN1SUpbc3b8p5m/2BgnttfWhGE8h3vgEnj5b/XCREqMQaeciVs1AcCTpkM
	fZSIOQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k1b0ac-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 10:01:08 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-949d87937d8so73934285a.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 02:01:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205668; x=1796810468; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XvelRABI2BvT2f1ph6pb1a6jTW1hL1w4CWfyNmAaEsw=;
        b=ibHFJwE5f4w4mlMfkB97yfPaRJ7+yAP4pwttokOIUS3OIlmu0bf1HvXvRsxdc6vJq9
         0UdzJlBRlerv+0j55ExrxbTiwSFgGsJa+BY8U5sdBDDL6leecSeBJkmYcAmt90njCR9Z
         PVTdVsj2mK4oRL+hc9s9YbnlL6MRmhJaIObzi5sHXAA+b4u8DJrom8C3N4T0zcFMxzf+
         arbxhssrSpaSfw+GZvLZc18AlhUQe0EKUvvT+qGbmwWSQPIJ6MqiuUIiHymZ/VD1UxsO
         rdhquLx4ZpIXT54DRFQ1njd/5PK8UnffutMZHA/nVMxg/ylzRMfsfa8bIX2MnV7/s2IR
         Ze/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205668; x=1796810468;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XvelRABI2BvT2f1ph6pb1a6jTW1hL1w4CWfyNmAaEsw=;
        b=I+HCr2XOhuA/DbgUwIGUwYr/gJixCiMxneHmzXigG3EDATIpkAN7tQlLeRIsN0MCp0
         Z+qqhZeQEQFqOB+9SkzgvP9HmI/c+2Qlppf9/ofWZcbbKIQE94HCDGHcH0Dfx1i0gauW
         YiKpVy6Purv+g2O20ZHouxJ5QRy4ccrZLskuBXChZmGBvsNsLAatprAnM5ivGEAgBQkH
         b7xserX8b3f8LRf+PrjP0wzTE9sde5w5rlGFbpLujbZhaPGoL6cNK8W4pKUx6gh+b3OY
         jrKiYdLFwKHf+hAyRNIGI0JiFaDtFpEIqSCtIOtcZ2m1xQXC9Jl+JXYGGCh8j5D5wnI3
         v4uw==
X-Gm-Message-State: APuU4Z/78Ir90JAZ6FbTcKc6dxEvEuRF3YzzSHsOVtc1E4UxoMjM0aeF
	NVporwcrD4g6fuaY4fVAlnyRFUTJ4P8QPt2XQ1w6J9cKN7FwaHwO/obOhsWi0LxqHNzilTt0y20
	U5g9puFfM8+/GU9HGONyj0S5AJzq6OSI0LzApppoCz10LgwsCr3kWDPaszNFLlZ9z3rtN
X-Gm-Gg: AZFdTZeOM4XyDvpRuPQe1rZ6D/zB1DibM9qe1chYDH2d/wEm+ksSjp4ZAu0eg4z3/00
	CU8wpXjNMAMslFcChcexDGSUXdeskOyOCRReaSUaUpUFl26PKJCZeSqiOznrbo06JRAHoULk313
	tiWBE5HgSofN+f9kxfh+y3coWSBiHorFeQ33nAI5Z6genPuvSihYker7wPTkQ5NauQQf6hdSmYj
	UdkHyc8OWo+XtEu7qhDVwXi886ifWJkf9eRPg9A+8IeVv3nRAp7+bJzWhDzY545Aa7ffvfBaBaq
	QuQjg9A2qcZ7qJYlplxlTspdsvLU7qO9F9Dpe8l/G1IzVegC3TY1k6tiv1S/yexxh39UPXtSbye
	WmDtcfcNHfKOISGtXN0pVDRKKMzzVgIGhngkzBVQLtDPvuAIqoWu+mQM=
X-Received: by 2002:a05:620a:6e92:20b0:94a:5607:e1b1 with SMTP id af79cd13be357-94a5607ebabmr853739085a.0.1796205667977;
        Wed, 02 Dec 2026 02:01:07 -0800 (PST)
X-Received: by 2002:a05:620a:6e92:20b0:94a:5607:e1b1 with SMTP id af79cd13be357-94a5607ebabmr853734085a.0.1796205667481;
        Wed, 02 Dec 2026 02:01:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e355easm15613532a12.3.2026.12.02.02.01.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 02:01:06 -0800 (PST)
Message-ID: <c5fda292-b297-40a2-b601-565b18fd1cf1@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 11:01:03 +0100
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
Subject: Re: [PATCH v3 2/3] arm64: dts: qcom: hamoa-iot-evk: Add camera 3.3V
 regulator and CAM1 pinctrl
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Bryan O'Donoghue <bod@kernel.org>
References: <20261201-hamoa_evk-v3-0-d3dba76b3267@oss.qualcomm.com>
 <20261201-hamoa_evk-v3-2-d3dba76b3267@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-hamoa_evk-v3-2-d3dba76b3267@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: zx0vIy7XkQ6n2McC9pKRZvLmQzE-7eNs
X-Proofpoint-ORIG-GUID: zx0vIy7XkQ6n2McC9pKRZvLmQzE-7eNs
X-Authority-Analysis: v=2.4 cv=F5DC5ahN c=1 sm=1 tr=0 ts=6b0fec64 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=LXIqEMSSS5GdpMzRHhgA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX3ZbGAxTNgre/
 FlgMqjnxKKufZFiTe1srW3NOzVALFStRicFzpwdr3QoOMJjoVcqaN9A34Rh6agS6FNtqSzp5pWG
 OvPtbDav2rEZ6CuD9ssWFIPefIdsflSjFliCirwAueqJl1Sv+nMFBELClYE/jvzh2Go9rFfjVAs
 vOdhRaY5Ko/Krh6XwPy0K23RsBIhybI8QqGpoaXr9bWiG1WOnXd1St+qsbxjlnKna+N5+xb+Jim
 cTDHzoS4i6VCdsm2GGGx60bsyGZKyMfWCITNSYbMOcQ0ytNzG4VVs2W0bw460tedleTvGaErOjZ
 vmBjQD7I+7/mro1J/jqQm74wRZv8HsWPjYSqohUjDsUGSTkrgM6aMPGKwIayeHWxyGXvA9HS439
 l4D6RDqoQs9cvYWxx/GEswWrBOHnKCrhDGt8b9x62ar+9JX8b3rgLb2QYlE6fRVdc5jttbZWQe1
 5z7mFcZmT89tcGM37sA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX8kPI6spTUHR4
 c4MvW/4vWwf1vpjR5rPDOGhp1x1KCsbxIkvgBR9C9GecrwqMswV+IZn0UTPk8an1F+2EXiwtAS+
 HGzNSUTnHPko2L5vuolBUjyQtVgXBYE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039

On 12/1/26 4:26 AM, Wenmeng Liu wrote:
> The Hamoa IoT EVK provides a 3.3V supply for the CAM1 connector, switched
> by TLMM GPIO19. Describe it as a fixed regulator together with its enable
> pin state, and add the CAM1 MCLK and reset pin states, so that camera
> module overlays can reference them.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---

[...]

> @@ -1249,6 +1264,29 @@ right_tweeter: speaker@0,1 {
>  };
>  
>  &tlmm {
> +	cam1_default: cam1-default-state {
> +		mclk-pins {
> +			pins = "gpio97";
> +			function = "cam_mclk";
> +			drive-strength = <16>;
> +			bias-disable;
> +		};

This definition belongs in the SoC DTSI, vide 

fd3850cde71f ("arm64: dts: qcom: talos: Add camera MCLK pinctrl")

And please keep the entries sorted by the pin idx

Konrad
