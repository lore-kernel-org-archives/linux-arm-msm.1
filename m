Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041083;
	b=vneJ/DQPKjTWUpPsrw5SAuoUsfSI/iINwsW+iT9xc3+BGgzJ1Xsv1rJeDEO3OBeq4wlz
	 fMQwWc0fXZV4jwO4btJ3DIrdy/2jCNMRZ4rordwSuNEmARvGzXPD9qzdrECfS+VriR3Ra
	 dIjQDFohWzQMa/cGYV1tNV0cxAzXBK9U5axPvPO2q6gSetd5ky5hB5nqQL5NzIIZdPsOz
	 V+9z9jJ6wIKedL2Enxaul+ZOR13rvICOtHKpJ3Qedt06rIvMwcdLPLOAU94Ta4LwDFOu0
	 wwzPgaw6I88SMSjyWnBW28yRzPtW64SpUdhTxn7ksEnEoEw0yIIMsf91Hpqo4jrhBRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041083;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4UX6pQeGdr+BHaTjXjIg3C861NPMRAin9GKHo+eQ4Z4=;
	b=vxIpBYJmEZPPzIZH89luuaELB4b7pVf/tmWF7FcuPurx4thNegG3wExjiOBe8EvRZsqv
	 zP42aFXnWwSXOgp/mZ7DnzKXdyZrWKOn3GMGWjT1tpYt/SgD23256Rsdzd8YwLxPQ3odR
	 r32XWXSph4l1406kYspZOd6WYIdcUiho6ZCwsyfNfwIK5VcRcJNnuEsHuci2iA6PJI77D
	 E6yNK3+fQjNF4oOqKmK8koEk5Ur1MR4vLW7OL9rANvoIT3IG+qzKz+CKSFI3p5/TJ+khW
	 PBYqettkSqG5SGt6RVRsE30v+FuFfQthK6k6Q8EXA61EyjbS/NyTIDhycba4HbO9mmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eM2s4u7t;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hgHulHZS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28716606A320
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:18:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28716606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eM2s4u7t;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hgHulHZS
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9XlE93935663
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:18:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4UX6pQeGdr+BHaTjXjIg3C861NPMRAin9GKHo+eQ4Z4=; b=eM2s4u7tj5BIH5/B
	jfXA+WE2LHsv6ANlmQC2pPqQBM69C2YG0XCwS9q8BPZ8DuhskvJ8uABUucF44yUa
	d+rr+qDf8Ysrq1gMNOsWa08SuT2SQ7+KjT3J4Uuxk601op79VI7tXvpsFDraLWtf
	/gsZqBHdYVXt/NZJq/1/kfIGyVvDi3/M16DIrpJTz1BHn0N4LDZp9/P0mdvnODSt
	kSblnLs4f+UJzX5T5ejQ4oTohgboez+e0mCqowj5yM3muIomxBlG6wgFIj+lV9ze
	kvs7IV6VC2/xwfgXECm8ZdgxVRd76biOjxIWnY52Ync6Mio6zq1bKRB5a7Z/5N8R
	2oZFLQ==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyjr6w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:18:00 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-990758837bdso141461241.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 04:18:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796041080; x=1796645880; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4UX6pQeGdr+BHaTjXjIg3C861NPMRAin9GKHo+eQ4Z4=;
        b=hgHulHZSdQ/dCJ41bAMKZ+9P4iyC9g+Aw1WP9diZZV/P6P9GwUZhIazAisCcC7zr/f
         hlnmN0jjka7xhJg+dSxIQK5DPW/sUus7oIhnFozbJjBbrlg1/s6PgknSWWToSsUFtnsX
         hcLVoSeSol6EjWIWY0NX9qs6AP2i3z4Jf62hSy6vT8ocJ/zHkmCSN7XFXdEVKf+f7MCW
         QrDnHE9+DFDqngnwWloDOfRvBQWAPISeoLfyrQ+JkIGothBVAzoz47vBQuzPSL9+5+Ez
         K7YQCAo89IqT8eZesDCO0swIFXueN3yLTU2YEyzvgC33JsUuY7aeF0edU0EP5sos1Ctu
         8SBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796041080; x=1796645880;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4UX6pQeGdr+BHaTjXjIg3C861NPMRAin9GKHo+eQ4Z4=;
        b=OoEjEPRlTYFfaKy9o6GD5/+LjvMgps4nrm+Mn58FLsPENTHnPKF/DCwHxyE/L/PBjD
         XqPq+Q/IHLvbZ8lewyScpHNO5isuNf509e1JqLMmwEHFAAjnlHn1htgqSEhTAUWpuRct
         UsiPKG84FGlSq52FTJtjfix91L3zkFx/+THRE3QPPy+HkbJnGkDFkE7MC+3OsiiiRmBE
         /4F/fbmk+WUK4hD1HfLzRNH1hpjysK7WJqodTBAteVOsnM9v3lCU8hszX+35Rb06mslq
         l0BkJ0lPJ1KKOcfF5u1AzehQKKgFpN+w6SDbOWCVAZmfYLcYq1yuW5huIjLk+aRuGZon
         u0gg==
X-Gm-Message-State: APuU4Z+NsVAYWsProsKS6FyH8Y00hznVWCIkXW7Z2bTH+ctI5tBWgnYg
	Julr9Ny9ypKHWsszdcn6Aw0kTkbFGy3NKGOFErR0xUppKyKfSHYe1ZnKkbtaRJE4KH0IMzlAQZF
	boh1KUbQZE++T94qXx36Qagb8fLFuQ6zIq9YrItFFBkh66y6XMoWWPVjx87eJVwgRHu6X
X-Gm-Gg: AZFdTZfFw08sI6D42qHKYia6qmInL9jXfXOc7dpisOz1kud5VU7z03rLLoYILCHW0Kj
	a5T7XuQUg0ATVgLC3ZI3/PBgTH0uuD1n1l8oPhuOOQZt4nuPYwmoUqgfoXOJop+3iJv65ZTa4ES
	L/KyxYJrvKHND4qz81IORTK1Y1zWNNlQeEjxitxRSnmKyFkw98aSj2cgLTQ+KtP3BbDcyZ0kGaN
	2lHD5wY9dGlmZE+L83gUDcFmJsUS+KeTTpCTaGs9uzjsOvS2+3OHcYAd2Pg1pZ6wFTGWsvcf4G3
	1dhruZvQ5r371u0lF8XnS6av+Vdf4Uzsu3QAPW582Ry3zGLmURxIlzR8i74kvLoaAhOUssNbKDM
	5lP3HdZi4L0zmwTid3stgu7XgG+5sO0X5ox8rcafskm/3ytB6iGZ4Fv5VOcggk+f/q+d0o1U=
X-Received: by 2002:a05:6122:6846:20b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5ee8aeb50e2mr23568284e0c.3.1796041080055;
        Mon, 30 Nov 2026 04:18:00 -0800 (PST)
X-Received: by 2002:a05:6122:6846:20b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5ee8aeb50e2mr23568184e0c.3.1796041079071;
        Mon, 30 Nov 2026 04:17:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bc02a36522sm800220a12.12.2026.11.30.04.17.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:17:57 -0800 (PST)
Message-ID: <31e7cf32-3710-41f3-86a8-f3a002dff677@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:17:54 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: qcs6490-rb3gen2: Disable PCIe ASPM L1ss
To: Sushrut Shree Trivedi <sushrut.trivedi@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261112-rb3gen2_disable_l1ss-v1-1-aeefbf366595@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112-rb3gen2_disable_l1ss-v1-1-aeefbf366595@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfXywazz5yj4wp8
 x+UXpT/u3qLHJY2QlMpCMd4va3BUzg9KZ/5M9usU+8/6m6ghbt1Q/PNGRbt3Zoi4N47aJNRKFkf
 TCLHsEmljv455gn5LfKAKF1mSSYIz3kSEeWFjNNilqE7KKlm2G6WxotWB9lk8CMpLF+eXPSn+So
 eQgyEIIw/mqpuPzxHeqlK1/nvTrSXVmkQwwb64H2+zrmAWM4BOy+zGeNnR1qDjnKaxiEe/FcS0J
 g/kOMfsVLMBvmKE96UksvYdMUYLqkLuCBq31ORlOLYTOfFWTRnq6rd11cwDkSN0Jth6xh6PJUm8
 38EHwyGAl1AWduE5YBwAG71DuEZYAw9SYYGxrFvIDsaQ14zDtc4iXokTwFoUITn6SU7gk1kOSXN
 a8YEuzpcHJy7SOaNHP5iFbIojHfO4r88TA5XqYdIymVJ6aWjAYFESgWkwLfcTNxCHzK4bN/ylqL
 58UNHkrNzJMdyKJvGCg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX6rvpl5MF4blr
 pi0ibxBoN0nAnJmeCv+V1Y8n6nVv9KoDEOarWJUwNfPXygDnNA7EFhRsmRnbLuF9DgE9ibzaKE/
 XZwa95R1H/qD/O5G1rX8r2XnOjjMAD0=
X-Proofpoint-ORIG-GUID: E5pPEalKuZCwqIBAS3cVMTVfX_0r9cHs
X-Proofpoint-GUID: E5pPEalKuZCwqIBAS3cVMTVfX_0r9cHs
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d6978 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=rI7MzuvFdzHe_VVINmYA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300048

On 11/12/26 5:40 PM, Sushrut Shree Trivedi wrote:
> On the QCS6490 RB3gen2 platform, there is no mechanism for the
> PCIe endpoints connected to TC9563 switch to assert #CLKREQ and
> initiate a L1ss exit on the upstream link between the PCIe1 RC and
> TC9563 upstream port.

Is that an issue with the switch, or is that a very flowery way
to say "the CLKREQ# pin is not connected"?

Konrad

> Hence, once the upstream link enters L1ss
> and the Renesas uPD720201 endpoint connected to the switch downstream
> port tries to initiate an L1 exit, a link down is seen. This is
> expected because the upstream link is still in L1ss and PCIe refclk
> is cut-off.
> 
> To avoid this issue, disable ASPM L1ss on the upstream link of TC9563
> switch to keep the PCIe refclk always on.
> 
> Signed-off-by: Sushrut Shree Trivedi <sushrut.trivedi@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
> index 909039816a21..df26c78e8a8a 100644
> --- a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
> +++ b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
> @@ -891,6 +891,8 @@ pcie@0,0 {
>  		pinctrl-0 = <&tc9563_resx_n>;
>  		pinctrl-names = "default";
>  
> +		aspm-no-l1ss;
> +
>  		pcie1_switch0_dsp1: pcie@1,0 {
>  			reg = <0x20800 0x0 0x0 0x0 0x0>;
>  			#address-cells = <3>;
> 
> ---
> base-commit: 630059a5a632377b9b7b487baccde92b7ae1dd47
> change-id: 20261112-rb3gen2_disable_l1ss-dee3d53fa53a
> 
> Best regards,
