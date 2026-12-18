Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593947;
	b=wWYXCBbKkNUAY4FwT7AHTgSZ4Qjn3n0Vgc1z+rLL2EypaUI4RhA6p6LIYhZuMhK5I8Tu
	 frKDWh6sKIqFelXqCSVwWShdJhoG0NgC95eYJJHTslMC5Nf5VkVGejSC/+AehDoqzgEkb
	 qEoMYw5jLHw0/T42R2oOatPfYeupW5sVKSIb3cSuWziJF6325XZkeRrM/dzo1oVEQLbuy
	 56xtQJmnru0wtzmfI6AAOJS2qAvIMf4t7B1iDg/exeOyw44NAxJ03IykQrR5DTiAP1t4F
	 IyWWYunwuQJi020cgomhFfEKhaK1qRB4injO3EX/mfy1oI/FQ8EO6+6iuv1hadkQNlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593947;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=m/aJdVzm8bC9uyUoWfbNc7tbr+r58dIJRh5mdLGHgc4=;
	b=3V6rpIT+bhhpiuCAf7p2OYo6O6SGdE6NMS3HOVlQH/P+2eFjGq2Dp2mNdqWw+XGy5iir
	 Vxd1F+nuyCulzTyesHDpV/LYfrXw9aXAtE00iqE5Q/6vnaEl10/y/5NsjWKMFLh78BMXJ
	 S5weg0qIgOYs8T1gL2hHwbWO3mRSl2JP+wQX5yAlGSAVnctSnmkLGkoxt94fXZZXax9IR
	 CD8x9oRx10N9p0pIDncbPJ234B1ex2AWtAqy/bfnk/F1B4d6e2RSDjXtFRJb4qaev3caO
	 xNaIzOqWqlUC1xj1gQPe4aZoa8v9lTF2RJxJ3AwtOsO3oVSIhw3m2J5ZYO9NTxhA7cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z1Aomd3S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ev72QPOW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13D91606A333
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:39:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13D91606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z1Aomd3S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ev72QPOW
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q8jq3125263
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:39:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	m/aJdVzm8bC9uyUoWfbNc7tbr+r58dIJRh5mdLGHgc4=; b=Z1Aomd3SPAHco8/X
	31ltd8bHOzyRKjs8Whp3zzo1eREx0oqrZ7cKsnyV7ZPC3q5C+jhZvKbTKfdfD3ST
	Mo1ls0vcTbx+26P7CUD+uGb/P837UmYhJ8tSoytcnrXHMre9a0oy2ubXaY/zdYJG
	xT6ztnyE9WTtzAspPtDBax86CCcEvJA5bLQCscTCl+6OKYz3awwekj7psLUqMLy0
	EimikDam/BzvEvEjz/pJjIFU+681NN0TUYNVz5uk7poP70NQfwPTWdBTaZ6umtNt
	NhxGTog4U2yhLE+10vdHmMN4MNU8fovW2BKEB0YG2RGGQn4VbQSFTUiysxrqQlrz
	B14rJA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea9707-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:39:06 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55ece5baa1eso4489291cf.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:39:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593945; x=1798198745; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m/aJdVzm8bC9uyUoWfbNc7tbr+r58dIJRh5mdLGHgc4=;
        b=ev72QPOWOSqRn5aQELMf9TgHNqo7T1Z3yxmRj9lqWLj8QFMXo16Oi7h7Bz6+T74B9r
         90ty3xjX+m88CaQNuSt9A3pqU9a1LDNRREffg71vPC5eprQWbA+Ffi6y90HYJUpvVz9R
         HZY1zRFosFqt9tp/n0VGQNUO4juqkNfdDCjoA3txMPTFCsL6zPTSxzwu494Mq8qNx3za
         lgHVFAwakQ/XgkqJ1EW+8GttobomhnnXRrCVplWh6zlh0uPLb6wQ6a2NgNzBjGGdfu7z
         kXnSHE1hqtaV8ZvBuyH8zLTyv+U0nNPbiROhVYE2Kv63RA4FG+1apjbQkevvdIeECjIH
         TXxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593945; x=1798198745;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m/aJdVzm8bC9uyUoWfbNc7tbr+r58dIJRh5mdLGHgc4=;
        b=W1OGBzcjrPafM6CqQxFfNfsLtZpMXNvy4L5grFep+BGEs48y5z6iqfO3O83Fh/bsz6
         2KEcND+/H2RRxrq+00ZgrMVP6iEyP/g19njPHnMsNKbFU2rKyg52f2WJuww0GLf2vtli
         OUegOOzLFUIPFI+geqT8UFbrVBg3EbK5bE3H1kvR4W5u+Io9xF7iYDfEOA+0ErKXg6Tj
         g6h0x1nj4db/zXa5Dn7hCSsDulKb/wyQMReofXJFIhzweqJSWspZ948L0WebXWX0NaU+
         VvjMcLovX/xmbQl/XJ1fYU2Hf5LhzEgSJdYp1vPHU9EgRBJZfV0oYv4773pSuJEwKzoP
         Q9JA==
X-Gm-Message-State: AB4q+uGlsZY6Bj50r5mOoUQgyL5VcWNOxxyd7YSOjXXRUb0J1RzK/MfD
	w0g/evLCFWyDDCp8ELUa4AlEDnL0GU5uxeXWGsJtIywio71sOxWqFCaY19trB95wTUhFrU1rD2q
	oV3++oaCW/PVNYGwgnbcShlp7MGbDFyad56tFqOtmlnCO/bZqiu3jq9hgBpOqT6BWbXF7
X-Gm-Gg: AZFdTZd+EFmAdjqzpTddrRHN7CPDMFT6RaQ4M88agI6NbRJAPP0QVa/7sSsthp6hJ+h
	D/7zxJxzRAoYiP3f3t2YIVBZ5izmqO+oaDRWqgrzc3feaKRREpEcZha8QCAVv1rMnjSPx0Stw+9
	yZIvyWfO2xvWWatNyTUgAbVAl1++KqJZQAVeWDBkH8ix7oGyfQVLImRLqdIfKLtirDktaVqrDKS
	sXR1P2n4G9LcxOIjuAhBTcq3OhcGK42JUDLr4oEBdbPgvez8sNFkqfg4HmZd9MGAMlXtVObURur
	IZj4olA0kZkOacUXASupj6nSPF+kXkHLp0Y+o6GRM9co/xR8DkW9iNHi8Ghj3YnXUl0qL/60FY8
	pcFg9mkbOnA5XX2AZBUp352rpttjKtZU1mCSoI6LNpfp7j6uo3GMS8Y6oncuv4i7VVPTN/IQoGT
	ugfHzj8w==
X-Received: by 2002:a05:622a:a38b:b0:55f:142a:f097 with SMTP id d75a77b69052e-560508bc349mr89047801cf.2.1797593945106;
        Fri, 18 Dec 2026 03:39:05 -0800 (PST)
X-Received: by 2002:a05:622a:a38b:b0:55f:142a:f097 with SMTP id d75a77b69052e-560508bc349mr89047351cf.2.1797593944392;
        Fri, 18 Dec 2026 03:39:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada2esm258754666b.1.2026.12.18.03.39.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:39:03 -0800 (PST)
Message-ID: <179686a7-02fb-44ce-b31b-807ffd72fc17@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:39:00 +0100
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
Subject: Re: [PATCH 1/2] arm64: dts: qcom: qcs8550-ayaneo-pocket-ds: set
 chassis-type
To: azkali.limited@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261217-pocketds-additions-v1-0-f7bb09360b0a@gmail.com>
 <20261217-pocketds-additions-v1-1-f7bb09360b0a@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-pocketds-additions-v1-1-f7bb09360b0a@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX4gJtTXSenGj/
 u/VYaOkdfXxIq7Ca1188t7072DRopxbCPcdowgT7zsjT3OcPHL8aBr2jmKpPC/RSSamSGny9lje
 BE5rsDM4P+OqkfQZSauxgsUZGd5xCvNWsvQ+xZgtQ6118iChkyyBkoZf1MUuKV1It0Ks/qnV4Qq
 Kn5KvGwQcf5Ngn5HL43SIZzYNEdLrY/Tx3IgBcxRdVqXlX7FZAi62Gso/lm65fkIFur3KUBqoGm
 4bE7ezirYvqk9IYGARckAbeatjsLeFKlmk8YGv/HlSKI2KdWb6KCvH0orhcyRvEkxjom1d8mhbg
 qoZtACfEvC0jbqFIMYvH7KbIm7dlmVNF5kCeT0V1zJA821cOyMA76tk4wa0SKNwyzQSJzdjk13D
 i6V4hSVzN7k2hE7mB9ij/bRKNwwXEFl19DriAmLGyyONBiHctoOcYuEYqUoZN3RGeB49/Y73k9p
 W4YFckOJ0kILOrdqmLA==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b251b5a cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=YG64nluAAAAA:20 a=pGLkceISAAAA:8 a=nCjAOWs4XwwIlWePY-kA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-ORIG-GUID: 2rUaUfEzYGmd_6oAZwxG3nnZs36-zHaK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX8Md8yUgscAB0
 n4HV6MPjG4X2wvSu5F8gVQ+hsA6YRJjWkEfpnb3n5Bhl6kaYbSagOlbXK2YgAhHaklrEmSA4tky
 frIYaaojL8fsakk40uaF1GUQEmwvQwg=
X-Proofpoint-GUID: 2rUaUfEzYGmd_6oAZwxG3nnZs36-zHaK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180046

On 12/17/26 5:13 PM, Alexandre Hamamdjian via B4 Relay wrote:
> From: Alexandre Hamamdjian <azkali.limited@gmail.com>
> 
> Set chassis-type to "handset", like the other AYANEO and AYN boards.
> 
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
> ---
>  arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts b/arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts
> index 72c81667c085..044c25ef2753 100644
> --- a/arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts
> +++ b/arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts
> @@ -30,6 +30,7 @@
>  
>  / {
>  	model = "AYANEO Pocket DS";
> +	chassis-type = "handset";

Out of these:

https://github.com/devicetree-org/dt-schema/blob/main/dtschema/schemas/root-node.yaml#L21

this one is more of a a handheld.. or a laptop? ;)

Konrad
