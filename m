Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825587;
	b=DfvnfCujlfaEjcEyHBhk9H9Zt4X0gOnz/y1sUV5pMccla6zNBiCzoDIl3QR2lvBfzS+N
	 Qiimm/eGW1807ZZjN0G0kf2u9zMxqD20PCom4vcZEGU36s5WgsYX/uRwdZwaa1VEGqUT2
	 1p8aV3cCvBrVBp2aZNzQZ07W48QkeeGyEZSSo3i/HljPy9kMUgckeDU2KhLgczaB84fzv
	 KvyaqyJucoLPaMaKeh2c0iaMlXLYU5NErxf8ZKHz8FYBXA1wyDDUoC/Hdfi9mooBHxtJS
	 3OkovDw6AQtWE4J8IIFgxvWSz/THSBHJS7ES6wlGv9POxfzrj8zB+xd8MdZEQ0e4Hrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825587;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GEc7H4gqBJUGhmExQXRdqFpdRdUobBA8FifMp2GDGKU=;
	b=nG2oyctbCXuiqfvCjAOOcgB5MNJxcY301BGbLDawzxnMGjhSESHoZ+X2JKROKswVTTDZ
	 UBMC3e0Und5uQ3Jm9dUYOABHvyNsrbhPyqjkakv0l675P2UJZyfvFhNmVJdf8pSKoy6c0
	 2jbMuX0F2ybT2svHKsCXKBxcxzNQodMTJw+Do0tTtZUFDU0QSSv5/a/yET2mt0UHflTec
	 GwQ1gfHJFnPu2ns48W86sjyAxugtBm8ecRZPp5+zijYXwn9D+aFM4Ml8/1IeOwqRUWInk
	 xWRzwBe4DgS2jsiLfwC66qxYo14hBWgl+FVxq2A4rDnxIlenKZMOQp3zCltuNjPrABg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lRoboP7U;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N5aV2uYF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7B88606A336
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 14:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7B88606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lRoboP7U;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N5aV2uYF
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASMsu1498667
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 14:13:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GEc7H4gqBJUGhmExQXRdqFpdRdUobBA8FifMp2GDGKU=; b=lRoboP7U13uqSHBQ
	mac/heOIVXq/asOiH50qpnysYRs+LLO9ME5O/mTv0R0c+mx2N9iFzwjONG/n6d31
	bEKS66i/LhmoNIp6EbzT6rdZldQgJNFqwjwYE74ExQD2nvRITictNsl0mLecaxwo
	ZW/qBQ8xcBuX7wozSdUk+k+Njxydp8nYm9ga3hgtRjifc2tN27utz2vQ/Y1R6AWU
	xNNcRYw395EgtKYP4ETm+oOpY2y8tnMGQmWYC/3FzSn1u2VKIvz67JD1YKcBWyWe
	1qr7vhADyfqSH4GT8n851QSiBq524cujQvkzAu0nVi6wmDIGzw6OOuQRP1SfXoKq
	fa1Jqw==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1c108-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 14:13:05 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-73a1cf1638fso22947137.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 06:13:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796825585; x=1797430385; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GEc7H4gqBJUGhmExQXRdqFpdRdUobBA8FifMp2GDGKU=;
        b=N5aV2uYFgarnQeQdLSdhLaXcULZUu6i2CqGUxT3IG8ReXic5E/Tgr2pvc9u/Q3xVIC
         EEIycRJw6Zkn40DNru3S3ISUtVfjCNRnubNs4xXrsSRvmJnuSq46owELis4Oo37Jz635
         Pp5+GT1dmJ9XA+3BpnWJ3c/EF0gGZAsK5a2lptLY3lwLHhkmjRZ+LNjYlLWx66eyrYIL
         EXIZHaIbLDiUC2fg9MnKmHu9JGEVvaHS56mMlIDMu8FTU6ugIBoey1LWjjvlTNpG9ChE
         zemLLsf70yAQNA7mf3PHUdJNoHfHUvo8Hn603jnRhsM5FZAqG5JMD5y/UT66YaSO/VVm
         fvvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825585; x=1797430385;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GEc7H4gqBJUGhmExQXRdqFpdRdUobBA8FifMp2GDGKU=;
        b=QhXrRbtok6PRd6AZphaosFueyWENyGxBxIvdwqVu8gRNqyrSBd7W/LdR1Ocgor5c+/
         3fNrAJ0OT7DEf0bohqkdete4pb1sOh38BZWM6diFlmguRMDFZ8X2GK5Udn8YXgmdBu0V
         GrB2PqonnWukJ2i52AL5o7usQmmz047eli/8MbUVZQA0negMqjEiZOPiXbnY7u501m+J
         eUnqncCHXceHm4WDgr1Ll2/hQ7wsTSbJDQgL8xaMlpaVO10Yl2XxCdUgcWobIptQPEJu
         7TxlYLLu2kNMf9v/OsnF+4VZp/H54WLKyT/Rup2PmqZ0eSHbxWNw7IjMVPhqExFawkVR
         axBw==
X-Forwarded-Encrypted: i=1; AL+hErHdBrny8iDCE3JilEMlYz1Yq+ADfrq/q8AYhHBgUK+vwEzSQL1Qcdra3KLoqye8zNKYeQSfv6oWdp2W4SL8@vger.kernel.org
X-Gm-Message-State: AB4q+uF9VePvzA1HRYnaGGOX2KulAZ6wFxK+Lw1KoSnaZr70xp20tepf
	3cM1/q1ygJeljvkYQJtTD8GigNKJTbgnBkDPfgiz4x36HZnl0afTO/YnWaLCnOuQZr9YUiXktnj
	oLUiVPBMpLHDl305oFT60uLMhdrfPzqO2j+WMVF3im1EikzETijvviIviF5Gw6M0frQDe
X-Gm-Gg: AZFdTZe64C4HsePrvlMe4eWF6tp53sTRrRRaQof/lI+DfHbSkZ0j+Bo+N3kW4GMQlS8
	Dm3yzAFlKmHLHL+bmqS4cfN7oJM+3ZVrdD9VcGlzWIhQ2id81CLM7I82YKy8kNN8ScaxHdlC1gB
	DeLz3IWMVhq1R4v7Ho7A2fMlBiTHPZQ5lfuCP+ZSXksNGfqu/EDGq33acgFH10IutspcWODraS2
	YijNShei0i8LWUrVutiNx10HkURoBQFyiO89zFTVw6K/Fut4WhezJAMtPr/SoHJgbHJT0pXyq43
	0fl4/p685tI/1ZYaBA93Cs4vSRW2G3bv8xtMW6qyDDXyZ9stOi1W4yzmGshKBPDoVAnvNbfjlX0
	4Dvk+8v0LqoMkFbdcdSG5WK4HrtOgRWIFWp0s+zcYP8pjFXKoOUyu6+FoHwoKz8vE00CY5Q==
X-Received: by 2002:a67:f0d5:0:b0:7db:228f:226b with SMTP id ada2fe7eead31-7db4ff2cf25mr493900137.1.1796825584849;
        Wed, 09 Dec 2026 06:13:04 -0800 (PST)
X-Received: by 2002:a67:f0d5:0:b0:7db:228f:226b with SMTP id ada2fe7eead31-7db4ff2cf25mr493865137.1.1796825584276;
        Wed, 09 Dec 2026 06:13:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6665ea77sm727770a12.23.2026.12.09.06.13.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:13:03 -0800 (PST)
Message-ID: <59ee0ea9-64ce-4cd5-8fc6-83557aaeaba2@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:13:01 +0100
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
Subject: Re: [PATCH v2 1/2] dt-bindings: arm: qcom: Add Xiaomi Mi 8 family
 compatibles
To: David Heidelberg <david@ixit.cz>, Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli"
 <gpiccoli@igalia.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20260915-dipper-v2-0-cbade54919ee@ixit.cz>
 <20260915-dipper-v2-1-cbade54919ee@ixit.cz>
 <20260917-heavenly-weasel-of-criticism-1add6b@quoll>
 <b324f0b8-0875-457f-936c-89b858d082fa@ixit.cz>
 <0fd3e0a5-33f7-4bc6-9146-dcaf035c3ef5@kernel.org>
 <222ff97d-2c06-4c84-8234-8495602abbcf@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <222ff97d-2c06-4c84-8234-8495602abbcf@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: aIYa6CcfuFgO6V4XAYQXsK2c27wjts9G
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b1961f1 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=-VnlOF3B9i587MYnH4UA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfXxGo2F6F5SoZH
 Gn2XKEYKjHeYZ+xQlPy9s6SMnGxibnWHvEI+vrDHZdhngMvC18dvOlXZIflvE5xQMQmDXP0nHZ3
 k4uLECR9MsC8ayKhUrVqeKaD7MYlPjH1DbiZt5+HHNJI7CkRHe7Na2K2oRgRKLtpt9sAgk9X4Mr
 hRkbwaJBXG0WLPnpFpqQIsXZPZQbn/NH73M0VSy61v/9XC7+rREI0RnYZQ1sRU4jDYnZCxW+YZ4
 hsW/LDUrhBWZZ2emp49Y9Ug+InrkUVeFAHItsgUjETp0sp+xpCY8DEjWpctcgOqM6MedX7KJF+Y
 cSitrUykA+COq4UZfZoeBEXDNx8Ms8NZ0qExMZivvRZDrqP1rYrAKQTfST7tD8zWz/kQJlbWDRY
 SKIlKCroFgojScMM3QOLAXWRrtu/zR+HaiZoZUxJgyim43F1eL1O5wY9RMh/7nvBGGzAXiWNd8l
 Mjpi8M+kdBXJMcFDQZw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfX2DTWACJ0qwRe
 yAgxj/m/Gb7nluWRLb867mnQMmh9c/Zm4CsZFpmn9oV8dOy8yGbHPras3j0OBCv32O9+DMm1IFF
 HW0my2ZcJYsqbDJAmkW1OzAlQszvJsI=
X-Proofpoint-GUID: aIYa6CcfuFgO6V4XAYQXsK2c27wjts9G
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090053

On 11/25/26 8:38 PM, David Heidelberg wrote:
> On 18/09/2026 10:40, Krzysztof Kozlowski wrote:
>> On 17/09/2026 12:25, David Heidelberg wrote:

[...]

> The change would be such as:
> 
>        - description: Xiaomi Mi 8 family
>          items:
>            - enum:
>                - xiaomi,dipper
>                - xiaomi,equuleus
>                - xiaomi,ursa
> -          - const: xiaomi,dipper-common
> +          - const: xiaomi,mi8-family
>            - const: qcom,sdm845
> 
> 
> The files like (because the dipper doesn't imply shared base):
> 
> -#include "sdm845-xiaomi-dipper-common.dtsi"
> +#include "sdm845-xiaomi-mi8-common.dtsi"
> 
> firmwares would be:
> 
> -       firmware-name = "qcom/sdm845/Xiaomi/dipper/ipa_fws.mbn";
> +       firmware-name = "qcom/sdm845/Xiaomi/mi8/ipa_fws.mbn";
> 
> but for specific devices inside dipper/equuleus/ursa.
> 
> Would be that reasonable from your POV?

Why do you need to show this lineage in the compatible string in
the first place?

Konrad
