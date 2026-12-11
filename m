Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990204;
	b=2PrTbNLgqSIs3ksZSFdkukhldgCTxFtHG8A9tzirrNBbsi++Zh3xX4D0FhznrrmwDv9O
	 AIIujrYOCdLJCygNTCU/2kJ8Gr0pMbW9vpnlzbaCh69xbtgZYRrXge1CpDnQOIi8QPus4
	 EuEDwZepzHt/3gYQ6BJAUODm13Ke5e6xUcTdv2hiJjbB+LktJX/KIwy067tLlHlOwRZhc
	 9UPVX3utgnpSvmW4PRrBdKrXfOEfP4gkxaTytVuXdeGxDUuvzcqq3rZsZzdzlIYeD0vMi
	 naLxqcs/ZysbiY402M/bhGFu7Ph8pmJ558+nSKvivKLzNsNP+bQx4urojChTPOqvxxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990204;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zBxKXEBb/yyUulSAg+tpgaHkGItgVepSX0Nts1TFo1o=;
	b=OZ45ISMDQNvOZydzjIkpEnPPdrwbUl8n1K9DJqMpIhQTihk0a5P0BQWdvFKBch034yB2
	 ayC5R0+huWUXEO8Izpr1k3IRscSbmBwpS/G7H2qp0gRFPthaORQL4Pu28C0T3vcd88CS8
	 dqYwwxnsdLB8MPdP3e/7acwYjeC6y6qga+EiY5Is0Q276sehBtCt/NwjkQX03/Zv93/Gq
	 EBC6kWhHcCLZFPlPr1rbTw1FgkyYhlCijXL3tAkY5vBe3U/W19e/Mf9IvWzSJnJJBqei1
	 LGn11BaOkJWzqIU2URgkn7tl/lTc0F5DQPmpk3P+3tfjeuoRxCePX7qJu43Z8t5gX9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="YXAr/64l";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YYfvwcVW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D50A606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 11:56:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D50A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YXAr/64l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YYfvwcVW
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pDEx2380357
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 11:56:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zBxKXEBb/yyUulSAg+tpgaHkGItgVepSX0Nts1TFo1o=; b=YXAr/64l9Cs4TV04
	QHMvOu43S8Qiyoc1wmAwDAtkqmNwTC97SiHNKQUB/WuEbWfa0i30ErMrfI5GubYA
	XyQInqyT6yaVBwkeoK5ZwF8DpkFEzzdU53osP+6zsQMToCUW3H0Q64Jm3M0oQmxd
	2XHax3GZCkn/PbvCy8hZPm7C54pTZyIHv/V8PINoF8DujrvWssYTHgF/Gh9HEEqh
	VfOvC68zK0mDQnETtw5wV6tjyTuMl3lcqXVGnown6F87oSTX2GSTt4KHh9GWpcPK
	obczSqsC23cNdvNyukq9HhPupVzbs9mugUyBhtSic47s3Bo45j99+w4zbsdGiSvB
	+pQNLw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fba8m6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 11:56:43 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso2688601cf.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 03:56:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796990202; x=1797595002; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zBxKXEBb/yyUulSAg+tpgaHkGItgVepSX0Nts1TFo1o=;
        b=YYfvwcVWYV0IfA0ZK0akMLy2dZK4iJJaYoSUfva89BFRRWjqMz+ge1wWcUZLI7rnyk
         cYNUsPcTq5g5UtYo/b0QX5y9LNkQZ1LlHxkKtRWH4YDV5t8so47nBXuTMmqJbrGlOxJR
         tTBK8M7inQQwuEfgq9gVfm7PFpWxZYTnNsMV6sbHDTe/DdjS8fnunqvVHrx8ORxRXhmU
         dU4yqaGCsstOPD7jSbSG6XwO/zMhhCN8yMm8jC1eF7zwPIuWamkC9gufIcLGiyyh2ZfG
         ZbrMwqZeciv5CU7ciR3zAcNoInsMSCpez/OZO5YxlMix5DanPFSCB8zW8LAlTYraFsRy
         7h2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990202; x=1797595002;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zBxKXEBb/yyUulSAg+tpgaHkGItgVepSX0Nts1TFo1o=;
        b=NVRGJzLgmX0UKGoQbRJ7Oc3bDa13mfKRS6XIMU6pkZ2RzV60e0r12lmJhqd7KPEen2
         tRKht8NgiPEKApC85yPKxo9uzGw07e79e7Er3wNbhvqew8YL8xM1AZxaeIUhNq5mc6pi
         mUCfaXq4lqxkQ8UXXN/FSBY/rO6E1BGZEU+3EtRPS/hLPTYxkg9URMese1b158rq46S9
         hvby/bVMFFDG9CRUP3vq+DUfcOyvrenoz5WlZHTjaRiGDbnR04rXGR2Sez9oZmtcl4Mw
         1BZBsGuTL8JxKSXlkkhi55k8pZueQH3NAvyk5E8oAk0FF35JMhs6cjS7rvn0LlQhSzbe
         A+8w==
X-Gm-Message-State: APuU4Z9G045p5VRcQsAnG8z/NL/KDgufMC1OC3OeOEKbzXu37XrZvyAX
	95hpBbrZ/Fbc0VBVbM8XotOTrHD9qdPGL7kd2Qhv8Rg5aj9MFREbrnKzOIuvDPYh6kwvRXdmAFb
	VCMGNutmbGoW8zOObPQ9vkdvmI7ynczuzzfp2l9l7NsAh1EhW+j+QaJVlWo0YFsKmE+Wd
X-Gm-Gg: AZFdTZfvE2QTLo82RzkvSN7SHS6Heeuu4QdurcmzyOYEnG0Kx6iW3A1BLzGQoiIBaM5
	1CGgyULAAXGA163/1f6agIlSjWViZoVFlYjZ2JZMLxpnvwvLkNlCVMHH2ElVSq5qYX8trOcmWnh
	C5wptDSr/VyKnTisp5zb3kZqT4QlJMCYaMKDH/4aKN/hJ/mwKNmHeh1WMH+A/UJuwGWsEZwF07M
	YVRxXfZrX7miQoCwkv26h4qKPuzW7NfvyCpzv/KSITCVYwp10D1M1jkAkJUv6IE4BeY7md4Ljmc
	fUOPTE+QEGGpSbH5OuXXlvIi5wmkV4v0ZZLV38cbc4pe2a9dXFWIyPmw8jDVG4b/N8nLxZDeFRS
	3TrwOyNdnn1SzOt0zrQzyrNnrxsX7yc70xafrVoB/CwVDG1O06Dzck81Uj0ZF+8/AcvBXvSs=
X-Received: by 2002:a05:622a:94a:10b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55e99007cc4mr39823171cf.2.1796990202262;
        Fri, 11 Dec 2026 03:56:42 -0800 (PST)
X-Received: by 2002:a05:622a:94a:10b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55e99007cc4mr39822751cf.2.1796990201639;
        Fri, 11 Dec 2026 03:56:41 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bca72csm72159366b.80.2026.12.11.03.56.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:56:40 -0800 (PST)
Message-ID: <40e56624-fa39-42e2-b4af-88180d1a1872@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:56:38 +0100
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
Subject: Re: [PATCH 3/3] arm64: dts: qcom: msm8937: Add ADSP remoteproc and
 APR nodes
To: devopenm@proton.me, Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261211-msm8937-adsp-v1-0-769130a489df@proton.me>
 <20261211-msm8937-adsp-v1-3-769130a489df@proton.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-msm8937-adsp-v1-3-769130a489df@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfX2RZLJ9Hovqtp
 nv81Y4v9JbQskxJEnpxLUH/eZ2n//KGu3dRalbhfmcsRe0aFxLic+rSUoFeohBTxTVuAL1YApg+
 RuAnvwX+UUzC4kDAwD9L0pW5qMbvDaM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfXw62Cc/4QoW6j
 cYW3ArP58bSUvzG72oZ4okgs2qDB9F2LdBU//YdkCeVa0dCDiJIDtHD61QIbslDvYrKPT7P8ZR2
 vKmdjmWyH6vyRrBoFCieRQd6ngYdoAdYm1iRR225Skbjo+/2mKLUnnhlLkJk+7vh4csKMvuvL8I
 BTTUxVaysNj5QLvEJAMjpAk549xTLFFVpeoxUDhbsIOCGECeKe8Xw7ABjOaCgkeZPzWFzMkc0lJ
 YFMPcsonUSc7mzbILMA1dNew0vM23psxIVP77/XB+m/BDJtHh8oBmzgzjO+oKEU4gHloTwKWAQv
 Aq9RCGib54NUGA+bf3xDF8k/SWe4egYcN9LRgJlzBt+pgZ3Du9j4eY6qtXdhbSpjvU6csEkFvcm
 rB6sp4UQbHVs7rikAgD6L+XL9GwIUxs0B7BIdb6WQXmjVD2wFQ5HGrDJBv/vRIywNStetaQb8Kr
 Jtl7LV7fh6lnR0q9Dkg==
X-Proofpoint-ORIG-GUID: BRtmgPuYiBgo99w1luQmLQ72teiTsh8z
X-Proofpoint-GUID: BRtmgPuYiBgo99w1luQmLQ72teiTsh8z
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1be4fb cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=iHvFKtNKsoAyxcb1hrUA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110047

On 12/11/26 7:22 AM, Devon Openheim via B4 Relay wrote:
> From: Devon Openheim <devopenm@proton.me>
> 
> Add the LPASS/ADSP PAS remoteproc (remoteproc@c200000) with its
> SMD edge and APR services (q6core, q6afe/q6afecc, q6asm and
> q6adm) modelled on MSM8953. The q6afe dais node intentionally
> has no MI2S dai@* children at the SoC level; boards add those
> along with their sound-card wiring.
> 
> Keep the node status = "disabled" at the SoC level for boards
> to enable alongside adsp_mem and board-specific MI2S/sound-card
> wiring.

Please ask the LLM to scout the last 10'000 messages on
linux-arm-msm and adjust the amount of verbosity

> 
> Signed-off-by: Devon Openheim <devopenm@proton.me>
> ---
>  arch/arm64/boot/dts/qcom/msm8937.dtsi | 110 ++++++++++++++++++++++++++++++++++
>  1 file changed, 110 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/msm8937.dtsi b/arch/arm64/boot/dts/qcom/msm8937.dtsi
> index 7de6447de..3ad4cef11 100644
> --- a/arch/arm64/boot/dts/qcom/msm8937.dtsi
> +++ b/arch/arm64/boot/dts/qcom/msm8937.dtsi
> @@ -8,6 +8,8 @@
>  #include <dt-bindings/clock/qcom,rpmcc.h>
>  #include <dt-bindings/interrupt-controller/arm-gic.h>
>  #include <dt-bindings/power/qcom-rpmpd.h>
> +#include <dt-bindings/soc/qcom,apr.h>
> +#include <dt-bindings/sound/qcom,q6asm.h>
>  #include <dt-bindings/thermal/thermal.h>
>  
>  / {
> @@ -1840,6 +1842,114 @@ frame@b128000 {
>  				status = "disabled";
>  			};
>  		};
> +
> +		lpass: remoteproc@c200000 {
> +			compatible = "qcom,msm8937-adsp-pil";
> +			reg = <0x0c200000 0x100>;

sz=0x4040

> +
> +			interrupts-extended = <&intc GIC_SPI 293 IRQ_TYPE_EDGE_RISING>,
> +					      <&adsp_smp2p_in 0 IRQ_TYPE_EDGE_RISING>,
> +					      <&adsp_smp2p_in 1 IRQ_TYPE_EDGE_RISING>,
> +					      <&adsp_smp2p_in 2 IRQ_TYPE_EDGE_RISING>,
> +					      <&adsp_smp2p_in 3 IRQ_TYPE_EDGE_RISING>;
> +			interrupt-names = "wdog", "fatal", "ready",
> +					  "handover", "stop-ack";

one a line, please

Konrad
