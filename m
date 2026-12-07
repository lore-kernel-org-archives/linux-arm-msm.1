Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643842;
	b=yTE7ulIj8lSDyMG4lhcUeo6k3j5f/Oxo7nVqMAIDZXxYo8dmavo9sOWi0VMh3ShL+9HG
	 bKFqmERYxWOoAfqNzUH7rJGXqS0q3AmIzr9xyjUpdmm2dR76uiM1ZqHzLiuG5jdcrWd1+
	 K0Z3a46M+b4U609gci/AVJkAxaSJWK8wsVOwrnSJFO4iNk2QMjUCbUidFV1QkxSi0pCTW
	 zKtMX/tFG01GePT4W4acHglovVj26nk79VMI49NjOASRBf2irDca/l190wc2KmcVui4um
	 xN6ogWp2GN21z2t/hB4OPf/rA/mJH8Q6MbAAnBriujOnyW7HYb/gIlpWBMJwZ/OtITw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643842;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BVXk+x8LZjvky2a6s98GmDyf1hknk8RhRiw5bi5g6ls=;
	b=1gZkuveq0HWcW78IcwScHRYDkV4wyk2sNyGlteIC+br2gkvOfHRsmXj24AewzBAEvsZg
	 /K7uYvWHWuFDUpilmrNOyFrwWqKpqGPytXeMky416INwUgjvCSNh1IYNAl/bKrozohQqp
	 DnGYC58CPvZhXBTPN4hadHrVHrFfFLmDkgb55ufL0EZMOQV7h//lzjOMN0Q6G5DE0W0b7
	 ehNaod/G4aDCWvZbJwkwB+7EFI4SEHhTSim+4UqRGqnZzm+ShR4xp8KnEXwcKN1OVnuaz
	 toxjGfFxhCsHos+XkUwYcKevX6ib27uT9VxLmAP7DeNWzeDAjALT5cbr+xABnzfQkJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X328Go+5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gCZNZPmx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9AC3606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 11:44:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9AC3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X328Go+5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gCZNZPmx
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AjPBI3090600
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 11:44:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BVXk+x8LZjvky2a6s98GmDyf1hknk8RhRiw5bi5g6ls=; b=X328Go+5KpTxBDGO
	NKKL5ORY6SW907dJeQKCMFAt9LtmPOo9W0m1WR7pO8Ed9+j9T/3yDRTbwX/57uaP
	nx7ObPs2/TF9/kd5+KQSo215hGncxHUKKD554kd4b1QjVby1wwHj3dba9p+6Apbj
	5Th1eylXYFIrkDq1oeSygudvSni1oCdGhu4YSth94TUOUZQ/KTDPZLq8ZplSHq4W
	XbO8gGOllV5C7yAC9uzMcRrf5UIwfGfLXei7hsnJKSFCvhcCWRqsHKkny1K3vlUB
	gblrStU6hOwMovqykiVzGfCifE96QoOxFcAQxZbzJGNvhLiDvQFUh7wsvGxsUcQ4
	pAB2bA==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduayg7mw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 11:44:00 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-920fc1d3ee1so5362006d6.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 03:44:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796643839; x=1797248639; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BVXk+x8LZjvky2a6s98GmDyf1hknk8RhRiw5bi5g6ls=;
        b=gCZNZPmxc/PCZIEJ7tN74ssUC7xBaZxD5YS521LjehZzJxopJl4FXu4rhh4IDwuSO8
         6+tNNMqxY6/z4Car1m+IXJVPsfSN0FBgahSeSuZNaFnTDHlul6Q8nXKmrnRAjHuVJDyV
         1YcO8nhR8y5+ypTsdJmrih+bpQktxiEt4wKZ04gyddcQC7WvKcp0JKZ15XiwKo7eCwHt
         BxxG34Y8/4ptgiFyLSq6955TgaG5ygD4/3W1CyQWAXlyMPZG1GlGkce8qy6/LQKBU44v
         AMGyj8PeIh+hWfc71+/tWFDk2FmjrdVO6VoVHX2bOAVCwfX3oRcS93gX7gBG8NNfHjHj
         WSUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643839; x=1797248639;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BVXk+x8LZjvky2a6s98GmDyf1hknk8RhRiw5bi5g6ls=;
        b=nItcjiR+/HB+Kn+KmkHNMItEQb5/t1O5QspPb19ttTTXxYb4Qh+PpFtuqqYLJoKzgj
         kXrqoYKhE+q9upUMxKVsuEf+lCI0DKPdFiNvTCToLWe60+vO9tHCUedeVEgcuBAth2La
         UtSqMtSPNicH/Rmw0Ao0Q9a7TesmH7QlXfGjNg+rrDBPu98KQzHOoen6qJyfaK9LWW6Y
         slxIfR1wNJz7mg1cipn+0cSvC99Ntp5J2W0hSIbU04gWNCRjZqb1gFD1/lvSOfCZB1Pr
         EsYv26CqJuMtSgKvehzazxkF8ZpRlrrzbre13aiFnuV72ocOvjL3KQk2/XUUmCi5LWFY
         5nLw==
X-Gm-Message-State: AB4q+uHs/uNNNep1p6uKdSMBtFQccEpyf0xot0UwPPNSmKlL/V91HGRz
	gxNtYgR9QODzJilF8nV4ObXm5dTbq1csZVLt3aLlOaWXy1nbP88d4l8xbvUiDyhh06WBnvjUpNP
	jHmg/xisg6wB8Dk3kOwFsZbwCqV89eCcb25gw84ZI/wBa+OWe8zL1ybOajEp43vqJyvsN
X-Gm-Gg: AZFdTZd3SRmTi2vXOlYZZwzSnvlKHFzFpEeIiuq5H7OdUvYJ97fcXZ07ypFIt4BQQcs
	qslctXNhH0gMEdGTOKkp7PKn9YM2UD3PseiX3Pvxi2+RqfEc693gCKcy/mRRl7jDcoVgltxYRku
	iXcDD9crMkUZIylYwgyPzOWP02Dhc9UWGDrwIaNnu3XePhSrjtFcW+I5IyGB70lYWRiCGcBD6ZG
	8ah7k2BZ6saocIEpMFmbDm2g/cuzgHbMKTLtoDWzUhK1/zafmIrBQxujL8tIpRBxRAr7txiLdCm
	9KR3e9PUIoe2Ah3PcKtiJ2jdVOXx929PEcQsAp8nFWCjK21wZnMhiN/ke2tzpKs6Ju1zhjbpv1o
	V5/KLDugIVg0MAlB5J01l+/+dhlVFBu/qLff7QDmFXR3haTRRsiWSaqK4n9TzZOfh+In7zQ==
X-Received: by 2002:a05:6214:5682:b0:921:e1b1:77cb with SMTP id 6a1803df08f44-921efb9b07fmr157118376d6.0.1796643838898;
        Mon, 07 Dec 2026 03:43:58 -0800 (PST)
X-Received: by 2002:a05:6214:5682:b0:921:e1b1:77cb with SMTP id 6a1803df08f44-921efb9b07fmr157117876d6.0.1796643838252;
        Mon, 07 Dec 2026 03:43:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm426669766b.3.2026.12.07.03.43.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 03:43:57 -0800 (PST)
Message-ID: <eb5768c6-592e-4876-b938-782d0a38d518@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 12:43:55 +0100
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
Subject: Re: [PATCH 1/2] arm64: dts: qcom: sc8180x: add SLIMbus controller and
 BAM DMA nodes
To: robertijtsma@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-sound@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>
References: <20261207-sc8180x-audio-dts-v1-0-cfdf058c6e54@gmail.com>
 <20261207-sc8180x-audio-dts-v1-1-cfdf058c6e54@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-sc8180x-audio-dts-v1-1-cfdf058c6e54@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNiBTYWx0ZWRfXxDd7SjTG75mE
 fwLyeYHzKq27bWA2onlFADEon2MNd9ZN3nqm5p3uMonK81zgvpA/yTECmus3lrnkMNadRzBlEJB
 vm9MeqUaQ5jAag1ogjd6nGCy2AijYBfQ8lF9rEWsaTs5PVZxE8pYHdblqsBEIqYU5429snvmzoS
 9weomvT0ln1MalRL9Fx0JpJyH5NPlF8Zt/0OWtFq95058sNEkME8By3fz+HMbFUyb9ukyHUEtwC
 C1CXWBjWEItkpeEcHp/bIiA8zcFzRyRgK5XxLY3BBi/8kWxXlvxHaohD8sTGzE62fWDbFAR+9qK
 lSfeAq8QPQPrV9o8T5gRCcvU5ery8vVd/smMWXA5GEAhnPgOjoGDVnZpt3pQh/gpuIF7HMluA43
 hOHIKD1XR8EC4XSboeHjohvEJleiHEzefbvKWr7wJDkwqN0W1idqhN7DIssfHz7/4prfGwmz5Fq
 7aKdXQGeF9jDYz1feOw==
X-Proofpoint-GUID: Ui7h0f-Bnd7MgvYDHk9FJSZVpfyjKLMc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNiBTYWx0ZWRfX3faI5DHt7iOq
 CIKKgT0Rtc0LpCw9mEKGMTNN91t4h7xR8j3cIfVcw90H7B12Q+JvxpAUY+pw8OhPeij1jPDavGn
 QhX7jkuwXMES/Jcr+wGRxIQugh99KvU=
X-Proofpoint-ORIG-GUID: Ui7h0f-Bnd7MgvYDHk9FJSZVpfyjKLMc
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b169c00 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=pGLkceISAAAA:8 a=MCS1H97H-hn3gISNR_sA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 phishscore=0 malwarescore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070036

On 12/7/26 9:27 AM, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Add the LPASS SLIMbus NGD v2.1.0 controller (slim at 0x171c0000) and its
> companion remotely controlled BAM DMA controller (slimbam at 0x17184000)
> to sc8180x.dtsi, disabled by default for board-level opt-in.
> 
> On SC8180X boards such as the Microsoft Surface Pro X, SLIMbus connects
> the WCD934x audio codec (and downstream SoundWire WSA881x speaker
> amplifiers) to the ADSP.
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---
>  arch/arm64/boot/dts/qcom/sc8180x.dtsi | 25 +++++++++++++++++++++++++
>  1 file changed, 25 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> index a85e3211958d..aa991b026f08 100644
> --- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> @@ -3730,6 +3730,31 @@ apps_smmu: iommu@15000000 {
>  			dma-coherent;
>  		};
>  
> +		slimbam: dma-controller@17184000 {
> +			compatible = "qcom,bam-v1.7.4", "qcom,bam-v1.7.0";
> +			reg = <0x0 0x17184000 0x0 0x2c000>;
> +			interrupts = <GIC_SPI 164 IRQ_TYPE_LEVEL_HIGH>;
> +			#dma-cells = <1>;
> +			qcom,controlled-remotely;
> +			num-channels = <31>;
> +			qcom,ee = <1>;
> +			qcom,num-ees = <2>;
> +			iommus = <&apps_smmu 0x1b46 0x0>;
> +			status = "disabled";
> +		};
> +
> +		slim: slim-ngd@171c0000 {
> +			compatible = "qcom,slim-ngd-v2.1.0";
> +			reg = <0x0 0x171c0000 0x0 0x2c000>;
> +			interrupts = <GIC_SPI 163 IRQ_TYPE_LEVEL_HIGH>;
> +			dmas = <&slimbam 3>, <&slimbam 4>;
> +			dma-names = "rx", "tx";
> +			iommus = <&apps_smmu 0x1b46 0x0>;

The sid mask / 2nd cell should be 0x8 (for both)

Konrad
