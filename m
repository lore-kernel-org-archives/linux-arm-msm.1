Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498898;
	b=VfV7l1pwcTVWzuHr0lFX3Kvb9K8U0mfOjLOtwhJVDW7GhULXEorG1N9pdhdfLEOjnpfa
	 Wfz4WmxVo6ZUbM7wWIzzQtaUaTMQ0bWCZ1VCOXZ7+AbQrayNwhpEHZGOhaZBKPaxzY/EN
	 JMC5CHmx9NVYojIcSHK1icHN3DFXRxfryyf21OzUJXOotBjwlJD/KJyIjCmivv/eMJBz0
	 vMH3qwgo/IOlW++l53wocH6mViUqqjd3+o/jlQhMb5NoZYzXWpY6uf+e1uC9WpygEyFgI
	 3sr/oWSEuyq5G1gE5WtYGtIf64qPPFVoTGlwVMiPNqTVRUZ1WdEBNBXxuPDaOqoNz0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498898;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5SswvhFl3a4twGhYCU2gMb4lTOlWp8fqo+jjwiTt8Wg=;
	b=RLDmwxQ5/dPydkQnDaRQNlMnAl96uPiQ0mAeUDirLPh/Qw3yCH7u9IcUG9MmVhrzjGZg
	 /VHvgqQ8wK45QvTanRVSksTh6y6PPNVAZX6XbRbPCUC7nejPt7yIZaxRvq13y4FsRXReH
	 LCVVzcKpU2XiGUZWlcQ49WpAWyf89xv7pbEdKMkgUkWRXT2a0RQZ5e2Jr6S+ZX9qDo9jU
	 ofWsg/lArRwRKsAtzjr21zCbQMX7jjRK+PRotIzgxfDKv4S6p5jJdWG3mAt15GIHmUWjG
	 uYPZRM3LaKgoydr+yhMCRxyzzjxkfsrs4J/kC0ezflXeB+WIze6adBhQ6OT4OT8oJMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g6Jp8PZr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IJCbnRgw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31992606A329
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:14:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31992606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g6Jp8PZr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IJCbnRgw
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7bkDw1417597
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:14:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5SswvhFl3a4twGhYCU2gMb4lTOlWp8fqo+jjwiTt8Wg=; b=g6Jp8PZrQQfTeaGi
	F3dQieTkotiyov8iQf2fkWq/hxVcNfDUFzIpNR8k/cyzGqwCSvY4H1qq3uaDIt4h
	+DPeyKBUmLl4oiNNvuo4losMQyjuAbj9P6nufCHICYu6JMGNK/EusD6tvGzIor2L
	z2nbxORHOI333k7aAIDXFL0K934ZeNeiZrjB3P26smhYJi2/Ae/txv24CnzVyaM2
	0/D3sMGUgnhsWTlwUm2CTwwmzmp2R+MQQGA0GliAY7qX/1TKRE6c6dlIRMoHffjr
	kqkKLpacaqQWroLZlRuhDMx3aVKR5aO9FcQc3Hkdi94fZVaays8sd94n11ZQBZqU
	VPQcLA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxrtvy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:14:56 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8dfc23cde93so505661b3a.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 01:14:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797498896; x=1798103696; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5SswvhFl3a4twGhYCU2gMb4lTOlWp8fqo+jjwiTt8Wg=;
        b=IJCbnRgwsfA5x+XpN2HnLBpXezGwDvgnB5eou6NsrlqHyAtS+pOvW+CXf3vy+xP+Fp
         90zf4AyXANxp2wXsJN1Ak47/PJ5I/B5dHipSJ/zeDwWI6ChUcJ9EB5w500Av5ECaKW5f
         v/cMruKqJemsgLRXBmbn1+KYnGsSkEeuisHYEdl8o0g3wFAFUHi8O9wYsCssGxyQ0d6Y
         2TF2GwlTI3mPulpP6OvDS/RlL6vdC7G1xO1Xw5UVMFHjKqwiaCdoupwj4oS36M9QiM7y
         kpj74q7ObzAoXrjuKC5nQB4qt1BOS1Dx3XuDl1r8PAJ22mrEj43e6WBzvtRXkhRDSNl7
         L6NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498896; x=1798103696;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5SswvhFl3a4twGhYCU2gMb4lTOlWp8fqo+jjwiTt8Wg=;
        b=BwY7U4DgqTeUn8N0w1t4LWL4QTHYNGzKZiHV/xcWDmK8gdBlcO/GdGBQvEy1R4zq6D
         eoRypVni2Wozig8HALM5q+gNpvxGEHtBB9DBI5rPe+KkPrKNSCpsFI0TePL5bz5CpEOh
         Me83se59v1NW1UPUK6eh5F8GSdSl+KOIvqheqfiR4xGt5OViMJd8WpFmdJyJAyPt4vHf
         U7BEYFMRpoC3EWVyeImbuahiubbF1bRNlTiz10YjFnRvCRn/izvukXY57sVRI+tk/8kL
         n1Da3IwIa6CTO2cUQtK/H4nj9foJh07DAYMQyPTBC9YzCMJF3qZSdclsgsT+5wBss7gc
         9m4Q==
X-Forwarded-Encrypted: i=1; AL+hErHEhBzaKPbMlRI2VURHYSWikXPz5Gsfr12akI1Bv+3LTgR7G8RMpPeFhgHQ699VqB+eO0kq4IRDVAwhoDqB@vger.kernel.org
X-Gm-Message-State: AB4q+uGm/ROF/LtESJL3bmms1TY4ZP5Z4k9M/K2xG9+foDg0wD8Aa3he
	J4GHDnM3kpjRg12lGjrVcxeVnDVtUiiyfX1+U31drcFA6Oqbeda0DK57ir9/+mRhXyKlHjWbPFG
	S4AiX72yOhuxm9ZIVjaBP8Qf4RBS9nU2NtdkPDt4VyPcUYICJ0SA5YaCLMRnFNtydQsMp
X-Gm-Gg: AZFdTZdiOye4yYylsnrla+HF19bvRmddSJW6exnQrNOnMR9DaWofJf5mnJYAxy/l8h8
	xbENDBt7URDMMHTtZcyo7xSDtDyK6Lc51uF2qUdBVWlwxpfQw5O5bujhu5ak0bpm4hw+UVhuiFX
	miF5A3a5FT0jNAyGgDrLhNF+vdPJMkSfFSiNd8/A11rh9esW28/Vtzaw/cfCiyV++9qz9Qkp3St
	sShfT9z8Obw+JqyERggceYUozeyIX7IFLYHsKWTtT2LlM/+GUnY8kGKfhNlLIu7Bzm1GIHPZvHg
	0UFq6BG4n9yMOGh8dg6gAoyu7EgIN9Ez3aJHSAZKc5ZIsO3zpMZWRd21r2IXJ0nE+J0bD/rnVIK
	C/iknsWAwT3llNbAN4FH0P45ROm4z63EFpEIOPcR00jz+JFAzvCe3WuZW1z0TeWFw3pX4QSoUXH
	K4sqE7PsT/zuv3XJE5LYY1a1n5vbJWl6qrftE1Kd6I7uFLPAxqtCobIYeQH7zmeKfch+ZL8Iqno
	YRU
X-Received: by 2002:a05:6a00:13aa:b0:8e0:b503:ad94 with SMTP id d2e1a72fcca58-8f20ee6ee20mr990026b3a.1.1797498895962;
        Thu, 17 Dec 2026 01:14:55 -0800 (PST)
X-Received: by 2002:a05:6a00:13aa:b0:8e0:b503:ad94 with SMTP id d2e1a72fcca58-8f20ee6ee20mr990008b3a.1.1797498895446;
        Thu, 17 Dec 2026 01:14:55 -0800 (PST)
Received: from [10.79.117.70] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7ab74110sm7627082b3a.57.2026.12.17.01.14.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:14:54 -0800 (PST)
Message-ID: <1b8500bb-2b98-4e34-a160-b1f5590fb636@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:44:49 +0530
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
Subject: Re: [PATCH] arm64: dts: qcom: nord: describe the PDP SCMI shmem as
 mmio-sram
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Deepti Jaggi <deepti.jaggi@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        sashiko-bot@kernel.org
References: <20261216-nord-pdp-sram-v1-1-226a9bf15e1a@oss.qualcomm.com>
Content-Language: en-US
From: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
In-Reply-To: <20261216-nord-pdp-sram-v1-1-226a9bf15e1a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b23a811 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=WzK3YKdUtzPqde7hrbwA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: iMtaV6XfgkPSwOjrKfQQsTUFLbAHiaLy
X-Proofpoint-GUID: iMtaV6XfgkPSwOjrKfQQsTUFLbAHiaLy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNiBTYWx0ZWRfX1nEQUXMntnbO
 fNkEGfD97n89pdxy8Hha9jfg3MYTF3z1MMCUcC4vbYz8Jd+qoiOeXcsj3cM4TdEqP/RHi8jhuEr
 XZ9LhEH+vaXujnPUIreA8pwx2axGnu6LvtjDVxC8xTq0SnC+LcNmfN2VUjk+FS3XfS5vJfQn//I
 2vc4FKymPf+FUHbAxkSKhwzNQ50sX7nfZd0aIi+Bifrb6Poowmi091kEYGnH4D7E5CZ0PTqdLO/
 4rMH9hUJjcuAU2WjQY8quFdvurtfwByHhklI//dI40piSZ6T5lrRiXyETYyNyAq9DUOykMUSS1a
 x9ORBXj40JboSe7walYbhmwGTlD53NpUbjNUAV8taM4fyxgEVUJ5ks/yY/j21FlU770pS8czJNB
 0NBFgUg3/v5mIvsZxdSLoO3x3bP5Y6QOYKP+56JRsIvO6B38hgmFX0ugaxfz1p/0PqlYEjP1tIc
 mBP2j7dh3+dxID4YJ7Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNiBTYWx0ZWRfX7VyAl4vtf0l9
 pQFP7OYORVGP/akhwEPwhRHUdfIztIx/Y0q/SM14c0IrOBBaN2qcJea87fSmGZob7R//tPbhQSw
 oBlLWLPGFU/OYVoWtMuCOSU9nLBD2tA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170036

On 12/16/2026 7:34 PM, Bartosz Golaszewski wrote:
> The kernel only reserves the range from the first entry of the reg
> property in a reserved memory node, so the second part of the PDP region
> ends up as System RAM.
> 
> The 0x80 byte shmem nodes also leave sub-page holes in the 0x87608000
> page that memblock still considers free while the linear map rounds them
> away.
> 
> Reserve the whole PDP region as a single no-map node and describe the
> SCMI shared memory channels as sections of an mmio-sram node.
> 
> Reported-by: sashiko-bot@kernel.org
> Closes: https://lore.kernel.org/all/sashiko-outbox-268742@kernel.org/
> Fixes: 5e97460df08d ("arm64: dts: qcom: Add device tree for Nord SoC series")
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/nord.dtsi | 34 ++++++++++++++++++++--------------
>  1 file changed, 20 insertions(+), 14 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
> index ed6ef7bdc4961..7d72bf3688f65 100644
> --- a/arch/arm64/boot/dts/qcom/nord.dtsi
> +++ b/arch/arm64/boot/dts/qcom/nord.dtsi
> @@ -669,20 +669,7 @@ resource_scheduler_mem: resource-scheduler-region@8759d000 {
>  		};
>  
>  		pdp_ns_mem: pdp-ns-mem-region@87600000 {
> -			reg = <0x0 0x87600000 0x0 0x8000>,
> -			      <0x0 0x87609000 0x0 0x1f7000>;
> -			no-map;
> -		};
> -
> -		pdp0_p2a: scmi-shmem@87608000 {
> -			compatible = "arm,scmi-shmem";
> -			reg = <0x0 0x87608000 0x0 0x80>;
> -			no-map;
> -		};
> -
> -		pdp0_a2p: scmi-shmem@87608180 {
> -			compatible = "arm,scmi-shmem";
> -			reg = <0x0 0x87608180 0x0 0x80>;
> +			reg = <0x0 0x87600000 0x0 0x200000>;
>  			no-map;
>  		};
>  
> @@ -3725,6 +3712,25 @@ llcc: system-cache-controller@21800000 {
>  				    "llcc_broadcast_base",
>  				    "llcc_broadcast_and_base";
>  		};
> +
> +		sram@87608000 {
> +			compatible = "mmio-sram";
> +			reg = <0x0 0x87608000 0x0 0x200>;
> +			ranges = <0x0 0x0 0x87608000 0x200>;
> +
> +			#address-cells = <1>;
> +			#size-cells = <1>;
> +
> +			pdp0_p2a: scmi-sram-section@0 {
> +				compatible = "arm,scmi-shmem";
> +				reg = <0x0 0x80>;
> +			};
> +
> +			pdp0_a2p: scmi-sram-section@180 {
> +				compatible = "arm,scmi-shmem";
> +				reg = <0x180 0x80>;
> +			};
> +		};
>  	};
>  
>  	arch_timer: timer {
> 
> ---
> base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
> change-id: 20261216-nord-pdp-sram-d8d1963bf409
> 
> Best regards,
> --  
> Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> 
> 

Reviewed-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>

