Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323975;
	b=lwPU4kvRtUtGZcHfTIVlP9iriJdPFhTQrcG2qwBfO93CJgK4h+XwNrhPzX97Ma8xJWkV
	 fZssZ4v2V1WY/gJB9sOz5Me4Saa0lt7oIieIj+jgSncn1jEAcwHCh0k25r2jMCvgqw0SL
	 V2HI05HV7rPhviOU3lKdiLpRzQ9O7uOO8nKVwsCZFjrxMgbBYp/7KSGnCfOtj88J9Hgqk
	 e5Zr/+JvHTl58HtwkfuCpBV5KPsPGmlisQUo/ABHB570euSflDy8QUOasYnNj2r/pEMr5
	 0j7lWrAVKLUU+s8FaeXfQ1xUJg88YoiQNLXxZVedW+1PCgJ0hZdC2rfm1K3ObJv2Jxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323975;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AIZsHYEP34IXlen7wNy3Fe+TfOiyKMPMKHxqy5CIulk=;
	b=PR4ooeB0819zyjW2L18rO4a+8mITyUNj8UeTugB5AIkqdvrCQw32fzctxj21fkOgrJ6u
	 saFsUAndC3IKM7Ge3qZD+RAvFvP5//KYe54JQryBiqvwyVIeg3DkRAjuhJ2VQN8OQEpnw
	 HzvDssg6opmgtVHTS5VH+1k3jIb1qCFAprlD7VyFyxhgzM8C5588oPDG70OwV4eJLxGSl
	 WUBy+Dm8OABQLo68RMgL/NMhXchsZhKwApv6n++AbJzTPc6BEZ8zf+cZhFRNNPGCPEjAC
	 ueo/7BjiJN57gVmiuyIU5nFGFqyoT6htPLezoeFkKq6yPZA0avK/uDleqDERpClAmCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XCG9Mi1k;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b1dCwwIv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7464606A32D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:39:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7464606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XCG9Mi1k;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b1dCwwIv
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GMjZ2932572
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:39:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AIZsHYEP34IXlen7wNy3Fe+TfOiyKMPMKHxqy5CIulk=; b=XCG9Mi1kqwpMkN/j
	Ts34B19jI9O0kyjOOM/tbnLLaj6VBumt3YSHRstuWvJg1bTaQhq6sN99qPDmsFXC
	ejk6+bwJCIrF0jYLSzuwy/eS1CQHlOPFp9ExVmZiiCSluVN36w/eaJ63GzoEplny
	W7m2qME8xxU6Da6kp3Kr4AKts434asRYn4dCaZz34ARG5BsWLKVbwomH9lBenNOA
	FN2Ivs1Hz7YfiVSiRJiNxnLtj6ERE5DbYAPTWnYeXE6do560HPwhBXOsCn7QOkwc
	JOpywiTf/2rdb+KJhnR5/whrvzwpVyDfZlQrhAQamqTFQv4dUu3E8pQ8Zjw1+JCL
	tmq0CQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd5151p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:39:33 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94c4b74fe36so9170885a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 00:39:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797323973; x=1797928773; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AIZsHYEP34IXlen7wNy3Fe+TfOiyKMPMKHxqy5CIulk=;
        b=b1dCwwIvrdYOrTjIkXw0+xhkIQi6NKzpnhz3YBF1M+8ZlJ+uzAFOGZcGGPCKYnqaRe
         EOqVthII8t4QYBiPH21niMSzk/G0S+wh5tCXKdIRFsOTpB22k8EK51QFkcnDBqHjPOB7
         Hyg9DGNCNTu0+iL2tZVRfkoTef74R7/ADDhWCb/+RcxZs6EuXk8SE5fi74IT2M5HPzuK
         Awy0+d1B0wSIyOedQpGbUqPZSXrBbm9Vtoma2K3CiBG3fSe7nfbLUXLxe78Y65YZrbcK
         JBL+ntKgW5TJWv3S00mbh+VIyz5WIm/Al+ZF911GbqMT1hGofg8D0T+snk0LhsQzjFsz
         OEkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797323973; x=1797928773;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AIZsHYEP34IXlen7wNy3Fe+TfOiyKMPMKHxqy5CIulk=;
        b=G7SuU7iDwEjOCdyANafuqvJXX35ApHcxoCoAKJ/fOeTM5Yf6z2mGC1RgHpm3CISLGE
         vMsoBZECnlLXkVBsMm2DqREkzqbVUAipa+7AjbPky3ALdqfdyitJuS1KXUO/nZtc6Npr
         KRLOwctlcGIAiWHxQSw1hJAfAzy04eNyzyPSAeDP2YLIkOqYd4wrWUok36GzbeMkA+FG
         t9G8puPXoDbGkr3H3KTRbzGkwEG1hgvIQX89MqyAe9rQeUPFHpnsaxvxUBcsvgXFIejw
         UeXgKj/JXboH3hexAp4hQlxBy/mZM//tRVkAlU9IOyygXk9K2GHhpSN5iIqy10qFYL9h
         r1zQ==
X-Gm-Message-State: APuU4Z9AcrHKUPc1AZgiMnxWKDoTyVFY+J1C7IfUoFw1UCS7AToaz7hi
	pOKdrYTeTDi6h9hPk47xLZ1Cf/KiyprhivStvVD6vo8NoSEP7JGqjTXSCrQsy5ysNQ5stJBusUx
	qAn9g0tc43u31z21bQL1Ys8+mYIAeha12ExBApnsGwLSvLoQpAp72S0aVlzfo6CTFZQfx
X-Gm-Gg: AZFdTZeNgXRJfe67Bo/q6JLo0P4q9H06tWz6R7UkRd8Eo7EIeA8uEHLB0yoqe2zJBFH
	xY3xFHSGAPKxTu/5Z2C96nMUKjF6reZQhKScYQosijyTDravdisTGr3/XaTMhQa9YPJJ4X3fx4d
	R2RFS9j0r14zfGG2Aggo9Rx8hS+06qTGW9NBl4U0Qr9kss6PDj2CyKd92a25K+aG/yW9P4/V0sJ
	kL9H6EPUtrLH199DhC5af21DCQ+mmu6UgxrR8PQf4Rm13F7nkNzS6WQ8xFBnnOfvK6ktFqztmFF
	nBXjZ8X/d813sf+kMzVjTlLa0IzujXqbLM55auJP8N00He+y0YUtSH+zYDyPSmvquwIJViwmJff
	Q70lwCH55gDiXJ1EyS+87NBy/mxNqmvh1oqgj7UcXWRq9n5oQW3ToH8w3ACBPbdSdRZVkNQg=
X-Received: by 2002:a05:620a:a198:10b0:94b:3ad:634c with SMTP id af79cd13be357-94b03ad6bfemr1439512685a.6.1797323972725;
        Tue, 15 Dec 2026 00:39:32 -0800 (PST)
X-Received: by 2002:a05:620a:a198:10b0:94b:3ad:634c with SMTP id af79cd13be357-94b03ad6bfemr1439510985a.6.1797323972322;
        Tue, 15 Dec 2026 00:39:32 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d77c4sm432117a12.30.2026.12.15.00.39.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 00:39:31 -0800 (PST)
Message-ID: <a7e45a97-4ff3-403b-989b-4ae280b144bf@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:39:29 +0100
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
Subject: Re: [PATCH v2 4/4] arm64: dts: qcom: sm7325: Add Samsung Galaxy M52
 5G
To: korryasdlerto@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli"
 <gpiccoli@igalia.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        David Heidelberg <david@ixit.cz>, Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, oe-linux-nfc@lists.linux.dev,
        netdev@vger.kernel.org
References: <20261111-m52xq-dts-v2-0-063289405882@gmail.com>
 <20261111-m52xq-dts-v2-4-063289405882@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261111-m52xq-dts-v2-4-063289405882@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b20fcc5 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=pGLkceISAAAA:8 a=ZpIz5-jtHXeZxJRh10YA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX1ktj908yPr6o
 /UNwl7oCY7Q74sZJ9GEzvSflzYsdVLbudwKrE6K2hhIKKmcJtVbF7EZ3HZGosxY7RQjiTNQlk3U
 5XdYEljeTFmgI8SVsBRH//AJOMAQmf5zYSdlcyU7heMOtubx1Rb6x91mRIvTYYH4xyJyOOZaIAA
 BsvFdjYOtiWmWqZS8l/SD/D6YifCTeZktO6OuneFOsurFpXOfBg0m5gO/tuIMN6j72lVkSEZ8PA
 KmX0VTfh+e8QUvP2la+oXc9cbpufcgC2Rfl+9N8EUfPDs1R6leGU/302KtXA3Zdd3LqpbszUox8
 rMqMunUF+tcmrFvLxdrleW+5FZMblPj5yPZciFE0IVIvrFGmW6oCyX9E6o3rnG2yjMqaVAgXaAS
 ZPTexsdBdTM0Dc3QAV90BTF8ivYYimQKyTctgdwx3zdrbMUD6LbOu8yU/ouu8ZbFcByuN8JPbqn
 yAPMDrzMFu93DDAJUnw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX826Ij7SKq45Y
 hfSoljpXZEI6GQq+dBHQJrDfJUvAPHntBslDfkfyFDAvjuLYCu/yC3jAVMhkr/c0PjOfU7xm1Dt
 giRJ/vy5wfacCGFv4Ap7jQkzeAo4sfk=
X-Proofpoint-ORIG-GUID: Gm4Wf5zAvm2nTsUaUSVP287-uuiSs20V
X-Proofpoint-GUID: Gm4Wf5zAvm2nTsUaUSVP287-uuiSs20V
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150034

On 11/11/26 4:07 PM, Asdlerto Korry via B4 Relay wrote:
> From: Asdlerto Korry <korryasdlerto@gmail.com>
> 
> Add the device tree for the Samsung Galaxy M52 5G (samsung,m52xq)
> smartphone, which is based on the SM7325 SoC.

[...]


> +	/* NFC chip power, switched by TLMM 42 */

Some of these comments are too verbose, e.g. this one we can clearly
deducde vreg_nfc is the NFC chip power and `gpio = ` tells us the
other part of it

[...]

> +		/*
> +		 * S1b, S7b and S8b feed LDOs: below the stock levels the LDOs
> +		 * have no headroom left and the touchscreen loses touches.
> +		 */

I'm not sure I can parse this

[...]

> +&ipa {
> +	/* the IPA firmware goes to the Samsung IPA GSI PIL region */
> +	memory-region = <&ipa_gsi_mem>;

Please rename the label to ipa_fw_mem and drop this override

[...]

> +&usb_1 {
> +	dr_mode = "peripheral";
> +	maximum-speed = "high-speed";

Is that a hw limitation? (i.e. no ss/dp altmode even in
flash mode?)

Konrad
