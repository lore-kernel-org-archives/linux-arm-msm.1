Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628168;
	b=U3eToOHxxpknove7AxKLWtDBj4dcY+9L8gm16Wp949wErSjd+jGXAi/DEX/LznFCbOJn
	 ppxtOoZqjMevqs8xzbcLoK7F/UVil1tFTlYNNpYPaKkSglP2syFBaWo26HuG7hCUnx95w
	 mQ4PcaNkuY+8KKaX86A66Sy77iOAs4XFsdG4r5ZnAJ2hOFW6CY6emMatWJQGwXKoUvII3
	 9WbeRt2/bIJoo03rj/w8/hbxyUraChHq5JZoegMV6lXmiFyEiFGnWIagZHVH7eS9HLMiu
	 gcsQ0Z3emTOI234qLkfv4Kd0+q0u7LRg3K++d94d8E+D4LIOZwhZrRN1vizasuvffdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628168;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kCs4kzoT1ZM4PoQ7BJM6IoT/RE2lZp34ZQz586ClzPo=;
	b=p3KS6fg1pSTPJjZfTzrZUVWrwfux7uzEiGLhQ/rLAjNKELgqPR/wgI/qalVsAkaKY4hU
	 r4sQ9mUHHbXSTAKzxNFERdlicVQYUqT6rP5LsUCEf5zX/PawsO+jR3VFhdC0ywYy5UV7J
	 rYaViV6QKOu7dOoWX7cAamPCQYrsoLDNIzqa8p3hicbULULvygROVbTxm8TwiLDhMlp0Q
	 uKXJ0dpOpC5w0hSoAa33nT4Att8k87jUyyaYGOfKU5JHr3d7y8IV0pLT1gcWUX54u5rGo
	 Fx+WmPZv3w4DVE4qMgAGS2T+GNHP8QVFoC/nsti0+SxBWhb73R+VbmZF4Qe4H3oF3Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DNvYcV4J;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hej9D6H9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68139606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 07:22:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68139606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DNvYcV4J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hej9D6H9
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jrXC3274695
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 07:22:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kCs4kzoT1ZM4PoQ7BJM6IoT/RE2lZp34ZQz586ClzPo=; b=DNvYcV4JGlu6kFxG
	mJzUo1uDOW1wtq6jQ0xlerewy+vRIckp/NDPKL8OnR55r34R3TTO5GohA8XUyxOZ
	QqenvVbrSYi8OYERa6LPD3tjFsh2UK5Cs2sYyaMssetM7xYxTsWKXFSRy5jZiOmw
	WZCucGbL4iKOBceuGxa3DWoWMnyaUVpeH0aPHFVKIs0v0Ed2Cz6vtxtWLOAWv4UW
	ser3HQsLbFABRNK8R6h/4ap6vgQDLtE8m1ExzR0/WEMOkUfHysCFltPuqU/Q1NTv
	CHWpmOJfUYWqst4fiv5Qs3rgnzM43vn870DESmo15v0hDz6CLfDbkzeUu7I5Bd39
	oMl1CQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbn4xche-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 07:22:47 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e18bcbd9d7so600627b3a.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 23:22:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796628167; x=1797232967; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kCs4kzoT1ZM4PoQ7BJM6IoT/RE2lZp34ZQz586ClzPo=;
        b=Hej9D6H9Wqz+xiWRREHH3LFr29hvch6UTqjfnSO5zSIZ96XdBQh6oYoWtC2bJjsoFy
         H2yI1YS2TFdfbBMeTioJYcTMM7yBRTMZpywhAa2ysXyR0pIlx4YXf2WJUxR5YgqQyNTZ
         qJm3+k9tqsBmSHQ/k4lpAoqnPnZbNYC9Pox2nVJ5Wf0Jxa8gTYib0K/QIpnP2hjWuFKH
         FsOO3fytnnRe/RR6XKsJUiS0Xz1s1QMO7w7ys6rrgtrumjWu6l9bRW0gcqIVemxWtcqd
         cyt1C4fs3/0foZckpgbCvZZ/cNwkZvBA7LI55CMt9jZ8C8jQjRrqyp/PjZQqU9uhnmv2
         1rgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796628167; x=1797232967;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kCs4kzoT1ZM4PoQ7BJM6IoT/RE2lZp34ZQz586ClzPo=;
        b=m9AjtC6wHqr8A7v/VeS8pplxx3kzkqhzKREOKg1JO491i7a169KDj5LFidj3tonstu
         d5m4p5NKWJ8My0mcKNeEluhLkxNx6IC1eoZh6pRwL322M4LHp4TFxXZW+/ocGhtVprF8
         RU+RmLsCCL7Urdd1ZUxzTj/lxaCY/ABH3Z+EoTmDeWVdFYvVee4Y7SDsWxgCxiOfqaTK
         lHucFH+nTrTZUVZQttgfyJMR1KmXuHxm/UHaI3NFbti8BRJATjYJ2r8yGRWFxHzFZ5Z3
         xipYhYXag7gmFOFgLMmgzRGlS1J0oAyN2aFGW0Sg6En0+XomPh4Otn4r/FFO2RywQCEe
         ridQ==
X-Forwarded-Encrypted: i=1; AL+hErF3ToJ7D43ijoKtU+zAuhR1oGoeFGdOJK4cPrFeGSR2TPYEhbmxZe7UDOclNgpuQtdL8LiD1vSUjXktlJV9@vger.kernel.org
X-Gm-Message-State: APuU4Z+F50V0sPCkUrWOWPmnKCkWhwO0fxLOnbFK5m5MB15rM+WJL0id
	gVjTzNZLc8PQi7KRTTOAcjeW2iN83bjOEO6F1OMUvhZMkem46O8knJwqGa4v+B92YO7YZ+wjldy
	LzPa56Jwezmv4vsSIZ0QRMkrGT8Yt4ZvK/mtt5KSxwUkpqfoJ8kspCJ9ofpSVT8o9TGBSxl3RMU
	uq
X-Gm-Gg: AZFdTZcDwmn77iz2Nipze+lA4VZlz6eRYCnsWBBnvTBJg6KuYXW24xnofozfbKrt9m0
	jeePmAdvbtmiKkc9B1gMZ5c20SCEUDlK/+mOZ4q9m9DdyZh17QVaysm62aGkT/60/My99SR0N2k
	66omurrONc2TSq+VS6ZocullmfDq9LGHgOvMcxNuAwbS84xLihj+YjgCEvpDrVtG8g4IzEoG02D
	So0t3P/D8gch5AhpHH7MKuFV+UXHjulV+sFVGHr1tSC8erH411yCht89WNqcS8cp0gdWx9/zb7n
	fCBKtVaa3nigAcXHYl+yuqwatO5owbmy3jvpNoXX04IHxPuoHXX443lCNDcr4LxboeLT2lETM9D
	R3VlrLs5SD2bzqBD6c7dvUUBzdv6jxU6u4ezhzS19z+2kuYC0DyBUSoBGUqgGVdU2JyxU776hdk
	3kQFAzbv3nK4ZFE5S5eI0pXeAXPxIdbIYzI7B/CW23MXIKLotOK4hjnLNbyOn/LIB9XK0UqcmgS
	Q==
X-Received: by 2002:a05:6a00:9084:b0:8e2:c9c5:329e with SMTP id d2e1a72fcca58-8e2c9c53609mr586524b3a.37.1796628166825;
        Sun, 06 Dec 2026 23:22:46 -0800 (PST)
X-Received: by 2002:a05:6a00:9084:b0:8e2:c9c5:329e with SMTP id d2e1a72fcca58-8e2c9c53609mr586500b3a.37.1796628166347;
        Sun, 06 Dec 2026 23:22:46 -0800 (PST)
Received: from [10.149.81.110] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e306daf314sm83566b3a.57.2026.12.06.23.22.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 23:22:46 -0800 (PST)
Message-ID: <f376af80-2c9f-4fc5-be99-d66446e9ecff@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 12:52:40 +0530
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
Subject: Re: [PATCH v4] arm64: dts: qcom: Add Microsoft Surface Laptop 8th
 Edition
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Cc: Rajendra Nayak <rajendra.nayak@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261129-mahua-surface-laptop-v4-1-b6ceb31303fd@oss.qualcomm.com>
 <42a4b218-f55b-4e36-8ca5-efe534f4eba4@oss.qualcomm.com>
Content-Language: en-US
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
In-Reply-To: <42a4b218-f55b-4e36-8ca5-efe534f4eba4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: ioAvnMfYYSqt1b0gY7ev5miKoFzICpzO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxOSBTYWx0ZWRfX60ECbFsNoF9F
 hXP+aT6dV6osvdQ6+60x42BxriTc2R11MugAMD7BB+4MtZfrEWtsFxewTXvVZNZjXLQskOekWoK
 YJ7btpiFP/Chb9deo8LXcK6YNvaRUNU=
X-Authority-Analysis: v=2.4 cv=QvLLTlyd c=1 sm=1 tr=0 ts=6b165ec7 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=D4izCfKxKeAR1pW2kqQA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: ioAvnMfYYSqt1b0gY7ev5miKoFzICpzO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxOSBTYWx0ZWRfX8iPWlMlfrLW8
 9XIPrNXzdiY9bO0gs+LATaBdDGMVFX8YGHy6c3yAHiIpJWjLHs2LdJljfZ883PTyAlOC+NGWbdi
 guEKmyG60ZD1UAKYufZhT8wDHsNRASY1SpASGAPLqzOcCXFsYkJSUTzbj6aU7xrfVMWCkKKak+0
 WuT6gZSCAz78myId3C/e59fplVjXoG4tSYW0wJeuEbB57gJLaTLT0IzoqjjxdEpukSQcF14tRSk
 eEs/JWYe5rkwwvMiHRKzns4MLgBwPlATfFmCTNPHSz+zya7fdLjWRtY9ZFjng6Sh4/HqupAXHs1
 TNgNRGFS/Ng5I9tsJfzh2rb9vPuRGrbtLWaUs5yTQ9xRF3NYtG0OvwZTNF46iABhaFRp2tceu50
 7sXwWecNpkl3Agn2ILc5Z+Cx/L4AZkphKQRnaoRoHIIGzUNb1/MopSrsGu9GarRG4BRkZ9gts7w
 TukxPSWW2HJ8kDyMezA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 phishscore=0 spamscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070019

On 12/2/2026 4:12 PM, Konrad Dybcio wrote:
> On 11/30/26 7:58 AM, Gopikrishna Garmidi wrote:
>> Add support for the Microsoft Surface Laptop 13.8" 8th Edition, which is
>> built on the Mahua SoC. Most of the board follows the Qualcomm reference
>> design. The keyboard, fan and platform profile sit behind the Surface
>> Aggregator Module on uart22, same as on the Surface Laptop 7.
>>
>> What works:
>> - internal eDP panel (link capped at HBR, see below)
>> - both USB-C ports, data and charging
>> - USB multiport controller behind the two PTN3222 eUSB2 redrivers
>> - Wi-Fi and Bluetooth (WCN7850)
>> - speakers (2x WSA8845) and the two DMICs
>> - NVMe
>> - keyboard, fan and platform profile via SAM
>> - touchpad and touchscreen (HID over I2C)
>> - lid switch
>> - GPU and GMU
> 
> [...]
> 
> 

Thanks for the review. I'll fix these in v5.

>> +	model = "Microsoft Surface Laptop 8th Edition (13.8 inch)";
>> +	compatible = "microsoft,surface-laptop-8-13p8", "qcom,mahua";
> 
> An LLM flagged this discrepancy in the SSAM driver:
> 
> drivers/platform/surface/surface_aggregator_registry.c
> 521:    { .compatible = "microsoft,surface-laptop-8-13in", (void *)ssam_node_group_sl7 },
> 
> [...]
> 

Right, I sent a fix for the driver side [1] and it is waiting for
review. I'll list it as a dependency in the v5 cover letter.

[1] 
https://lore.kernel.org/r/20261027-surface-laptop-8-sam-compatible-v1-1-022cc782b0f4@oss.qualcomm.com

>> +	sound {
>> +		compatible = "qcom,glymur-sndcard";
>> +		model = "Microsoft-Surface-Laptop-8-13p8";
>> +		audio-routing = "SpkrLeft IN", "WSA WSA_SPK1 OUT",
>> +				"SpkrRight IN", "WSA WSA_SPK2 OUT",
>> +				"VA DMIC0", "vdd-micb",
>> +				"VA DMIC1", "vdd-micb";
>> +
>> +		wsa-dai-link {
>> +			link-name = "WSA Playback";
>> +
>> +			cpu {
>> +				sound-dai = <&q6apmbedai WSA_CODEC_DMA_RX_0>;
>> +			};
>> +
>> +			codec {
> 
> 'co'dec < 'cp'u
> 
> and the link nodes should be sorted too
> 

Will sort them.

> [...]
> 
>> +&rpmh_vregs_b_e0 {
>> +	vreg_bob1_e0: bob1 {
> 
> Some of these regulators are needlessly redefined vs glymur-cob
> + the label diverges from there
> 
> [...]
> 
>> +&vreg_l7b0 {
>> +	regulator-min-microvolt = <2790000>;
>> +	regulator-max-microvolt = <2792000>;
>> +};
>> +
>> +&vreg_l1c1 {
>> +	regulator-min-microvolt = <832000>;
>> +	regulator-max-microvolt = <832000>;
>> +};
> 
> And most of these overrides are probably invalid (or neutered by
> something else in the chain, as PHY voltages are preset for a SoC)
> - see the consolidation commit
> 

Thanks for the pointer to the consolidation commit. I'll drop ldo4 and
the twelve overrides of the CoB rails, and use the schematic names for
the labels. I tested this on the board and the rails come up at the CoB
values, with NVMe, Wi-Fi, USB and eDP working.

> [...]
> 
> 
>> +&tlmm {
>> +	gpio-reserved-ranges = <4 4>,  /* EC TZ Secure I3C */
>> +			       <10 2>, /* OOB UART */
>> +			       <44 4>; /* Security SPI (TPM) */
>> +
>> +	edp_bl_en: edp-bl-en-state {
>> +		pins = "gpio18";
>> +		function = "gpio";
>> +		drive-strength = <2>;
>> +		bias-disable;
>> +	};
>> +
>> +	edp_reg_en: edp-reg-en-state {
>> +		pins = "gpio70";
> 
> Please keep the TLMM subnodes sorted by pin idx
> 

Done, including the sub-nodes inside pcie4/pcie5.

Thanks,
Gopikrishna


