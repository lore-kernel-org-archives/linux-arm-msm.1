Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300312;
	b=2he3Wj7K93cw/SHfgTMU2t6ZTf82ElSVD8+ux367dFJlu+eAr+p/RDPDBNirptfgyZuO
	 QNdh70e0uyh5OqVb6jpXZ3NU8jNfHzmkD0XF/vUR0DJL/QyF/aRvPrp4zmhnGN7l0/Rb5
	 9qLJbtFnUy7zzO+RGHuQChXgnx6+VM86ymDWNs7UihmHZzDip83nUmse0oAsWO+g3B4ED
	 jzzhab8FAPjGLxb5PIOXiFQwQPpBsIxMT2Ajbmrd2xGQZyA30gQLHwNXpP2CRD3N08PJF
	 20boFRWabYDBjOCcMoW2o808kG1IDizxbv7xJ50E9wlJmv3xaKFYtvCBzsm5SopIvqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300312;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bu1I5gjXKqsV1OvYAEfafDGiWdMOGNLiaUUIreiQIPs=;
	b=zHx6HXBrujQDWyAUvyi2tDW127zZzHUShRpdX/kyovqZ+2HwAegYKSnkIASbpV9B66VN
	 ELWAaO5UnIZ+jS3Z9bU7B6ECUnFZ2t7ABkpyASElzpKd3/LCprec4RL9C4lRj3vWSvQ+i
	 5Z+hG3QUPqThW3QKV0B1uVoAZnIofTasRaXdXGs6bARDz1pWvRnIrg1L6BgBSVlp53XEi
	 krLZRZL+8E2+2Olx6FyhRZJncaa9h0Q7XJR/rOZIZJt0agUnlDvZ3mFgyXzvC1YQIt5Fp
	 rB53sqL2XAlVt9wp5bH9wHIfKs8EzhcXktxr5l0b1MrxzVnrrZ0lHA79r4W+pSNeZ8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jOV6cezB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="WUCu/aq0";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08653606A32D
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 12:18:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08653606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jOV6cezB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WUCu/aq0
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGXdM3073251
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 12:18:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bu1I5gjXKqsV1OvYAEfafDGiWdMOGNLiaUUIreiQIPs=; b=jOV6cezBRcBozfZ+
	XzQIxUNoc/3bAK9P7rPYZyrIWJLF3e8t+KjmCA7/5mhCA9vkoJWrx5YL/C90qxIW
	Vt5u/NY9KUOX2ICy4P2/OumU4NAT7QjtGN/eDrMJeyI4EQzy5vIxSL9pAfGyRUeJ
	UC1l9gHmorFpMe1IxNXaPWARFETKczcoxvTs/LMXhkGgge1CrPUZxY8O7GfswqQc
	l+0m465gPw02yh+lBHcNyoSGqmk9XaAXqvkASVb0JdYy+CdDCUtJFWqynPhHrUsv
	HhGodg3vYVXx4b59Ny1ewwpbBXaSbxpuMk14VelhsTS97SXQHSz2O3SzvsFPEpZ3
	NG/a+g==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g41djs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 12:18:31 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9495a4540f2so111917485a.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 04:18:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796300310; x=1796905110; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bu1I5gjXKqsV1OvYAEfafDGiWdMOGNLiaUUIreiQIPs=;
        b=WUCu/aq0UfHZmFwRIeCBYrSRnvkaSOSXIb8alVxTJTmEEo0c1Q0+bJnZAe2GLruYaM
         vBCLkj7PJjw6ozoeOGL/QnxJq4KHhTp3uY7b0xpjlyvR+OKC+ZQWTUvuUZSOkytzZrrx
         4m092j0uPPMyjNeoUVv6PkxXQmfOtaHQekEyYa1b4bVqnAZf/8Mt9E2m8B58xl2stZ9k
         7HuRXDMT8Bue+h642rmN9cjq66hiU9UJofg8LwU1f+jFhsgFB2LqEDkYIZkawJzq5RYI
         fwexuajnpGecdBGrqC0y6f5l6b4HI56Bwzrlr+RCKqzXoKYb2HbCOUQ7EgLlN0c5p9e/
         ukCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300310; x=1796905110;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bu1I5gjXKqsV1OvYAEfafDGiWdMOGNLiaUUIreiQIPs=;
        b=VvFhtq7ZfpYOmuJ1kjSw9fA1zr7lJGOJJtMuwtR9PlqQSDWPB/4CP0tdexfbB1LHYf
         v/UpBziesnqvzO71Tg6HWAXCsvQamoNK9kFyK+Kp2ZuUEcN73Nw1J083/MRH9xYSyvB5
         OSN/6a6WPE07t8+9BaWOP8z5afZsWiYdenNEOUts8uuyKwUOI354JYtiTtVKMkwcYKcO
         W+pSFXQd/R0X90FdKQTZjMrRjkVUw9hTuC1bnmMMwQwPBlZnXrtLRBMjfzsveS5coMFm
         akt42ixZWiVkIgL6DI6FZWYQPq4/PQABzRYUOXTdpOGv7g/utNEzRijlnUvaLXaA53bp
         486A==
X-Gm-Message-State: APuU4Z9TnzdVt2auC0wI+xCStPQ9kDchEpYzk7UCzO5wGm7iq19GxhbG
	VmM051nYFbisdiwLPogt/CkUqyPxKvYMKY5t3TARBrij2ouATfiLu/Td2qTFvRHLPaHGHrSgOTx
	mv9xibPUqsRXY81ofwOljA9f/ynZI+tdD6pwNmA0KyA6j52e+ycQ7qB+X6FviDOMBowbW
X-Gm-Gg: AZFdTZe94DLtjVrzqdhzzL4mWuNBYgsNFOi2UY2rxTN1FX3/ON9ejKFsnnyfEDtCYBU
	X2kFWml4ClsAmgxlc/iXc+GiTmdwcyEtiLDqksqFjmiq42veTNcMDYlnqBFP2cI/jJLnTFnqw1H
	kLhkWec5ci4nwfwrZTa0wBTz9/ZkmNhnahlrHBbmZU2NutbTVEgEzbJfuKWITknCONKwJyVY+CW
	t9Y1XfX0yrza+LD4Ko38BbaQTkadVrM1p8OX7/LCpE7yBur/tKOOVW7RRDpZfAZAsm+RqjdxuGf
	ppvZhw6sppMQLvF7BUSZkw0zyNsVkrHDJe4m4qJadlOyUcl14mqhoVG11z1W1ssRR2wsfAZXv1r
	2Q/c70q3FDvRL7RYjV8lKUUIELl60tdF0dOY39LwossHkV8+hsu0DrTNKC2s9hZrrPvCJ3w==
X-Received: by 2002:a05:620a:6a07:b0:949:a3e7:e0e8 with SMTP id af79cd13be357-94a746e25c5mr213206885a.4.1796300310034;
        Thu, 03 Dec 2026 04:18:30 -0800 (PST)
X-Received: by 2002:a05:620a:6a07:b0:949:a3e7:e0e8 with SMTP id af79cd13be357-94a746e25c5mr213203985a.4.1796300309612;
        Thu, 03 Dec 2026 04:18:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae68788sm1462800466b.29.2026.12.03.04.18.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:18:28 -0800 (PST)
Message-ID: <cca1f132-78b8-41d1-a2b0-92a4a185dea1@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:18:27 +0100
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
Subject: Re: [PATCH v2 3/3] arm64: dts: qcom: sc8180x: add IPA node
To: robertijtsma@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261126-sc8180x-dts-ipa-v2-0-e919ed1643c1@gmail.com>
 <20261126-sc8180x-dts-ipa-v2-3-e919ed1643c1@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126-sc8180x-dts-ipa-v2-3-e919ed1643c1@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b115e17 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=pGLkceISAAAA:8 a=eaespEtqatY_W6lmoGsA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfX0A9dWsD8u2+K
 3RcAewxlRxyE9k/8yiy7ul6h4zYfWx/XW+WGdK4pjn7MYNRoTetlhrjHanEl8tcXP4FCrvHUdvD
 VOzYVl2yps0IAdfccMavV+SZtPhTDphG1+m5ffcQd6KDJfAiPY0uwTXtHz9OESAxBos5Y0FgQ/q
 aAm6Hl/RRN35smBeCn30zkDkbapC9Lc6d9vUOlhRHQRe+uf6DUFebukQXEwmF2sxl5GmnLOmVrA
 We1P7D6Sv4ctmDa3KIxYKuxMaoR2YvDrPbnfUeYrUgXskR3H2oGrtPOdn9XyBgR749aQqGgPniF
 F6pR/bdj1snERbTNlw3dmqB6GlzhLYQqfYQprm5W7Lvid5PbVUwaoUpJxvKfAl0BlJLA9SfQUKq
 hTMtFZVRwE3/7i71oAFFFERPDWPp+MRxJzdJRoy10U9tSZDVkDuMthdrBtqR6+KNEhN3xjdZHJo
 RpH4uge5jXg++vlghSg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfX08eFVqMvv2/V
 66C6PbU1IWlE3hFsVfZZ5FXSRe3IBCKtLjJLo5dcRn7dYpfmsJUQ1cEvIjFU0nD73fHFBk8irYW
 E32Ni509j7IvxpigJe1SjZiylHL2NBs=
X-Proofpoint-GUID: C3xXqD3DWnfgyDxNGFPjjuvwMDNmpWQ_
X-Proofpoint-ORIG-GUID: C3xXqD3DWnfgyDxNGFPjjuvwMDNmpWQ_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030048

On 11/26/26 3:10 PM, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Add the disabled IPA v4.1 (ipa@1e40000) SoC node to sc8180x.dtsi with
> its register regions, GIC and SMP2P interrupts, RPMh core clock,
> interconnects, SMMU streams, AOSS QMP handle, SMP2P SMEM states, and
> IMEM sram reference so board devicetrees can enable IPA with their
> board-specific firmware and reserved memory region.
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---

Actually please also incorporate

2279111cca4b ("arm64: dts: qcom: kodiak: consolidate IPA properties")

Konrad
