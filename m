Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253904;
	b=3/vDybG7wfA+glvzTBwx64gYe7e8uY3PXQoCu9MvBlHs1cDR6QmFZz1bgRW/tHH6HpyQ
	 SDfrY4CSUWvIyWjc1oueeHj5CE4BxXU1hMyZKcb12dwDeJXHIYt3hzn5lt/uQZgI6546E
	 UOsUabw05ZSj/4d7jqbtyxqF7l08Yfzr6MFzb5iDmlQdL2KzcozY7VbkgxN8Ciiw29egG
	 8+uzTclB6WmuKG8VfQ79jRhI7YcGXjIvc9hBAoJ9JsohWD2B3GRpmjrK1tjp6TkYKh7t2
	 GP7M5LZ6u5qLBdlJ1oBO4s3Uv7PWFAG7UPaz2UHZkCF3ZaOy4kpX4D9pmpbJJrdaltQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253904;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tiMebLK2B17MsduPLHMA2ytr27LZuoV1YIpf6PeUpro=;
	b=GY5Qtp0QvHioqyFUbIunNCT0YjQPSCREoSVqZPqaRSfHoLd1kID4kQ6qjOKltVMNV3oR
	 dritAAAffNyHaCfX4x/SyfTOH+INSt2KDxQrzOVRVBQk0gN7lGMUrU3PS8kG7rNhS/qX2
	 GrPeeyHsZH5OJYx7a7Ua3/c9a8GaLe82klAv0aukFET/MKZ4tj6GH1Zm+4UIGt+oIOUq+
	 Z6L3IxxkwtrmasIE2rOCfZo916Q15NBkaP3xT13HKlpkLQhJV8LfobCfK5a/Q6dVIaoJv
	 2rxiKirUtMXw9aKU60JsgJQi5nmYcIyW4FxBBcdNmDAgsIFRW3pNJ4pyehcwjgkIpkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pRVNc9v6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LwxJwgTI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB700606A682
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:11:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB700606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pRVNc9v6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LwxJwgTI
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHaZw1966780
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:11:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tiMebLK2B17MsduPLHMA2ytr27LZuoV1YIpf6PeUpro=; b=pRVNc9v6UuiErOuo
	ufC/8t6ceikzz+gMxPhDbDRpFYcdGgAAhCY77jJ774z7s60LHWwW5z29MgvZSvk8
	PRct/BTPTm6i1KkurMw6O/lTuhnPmoaMPdy9ETRde63xZsZuqkvA+M63b66Qvri7
	UCIHbvirdXtF8RWsSI7jhSgTVlLPjx8hYaa11phZG/bIePNdVgmQ139wWiPTTXVh
	Jcuz7eDekn+OhksXhZo+UolULesbLx7Pw/WQuRTnpujTF4YIgVjJ+Gz0gDzsPl/5
	PZ2OTaD5D57dEOX+pH6bsO1lA+tiZDzkXn3g/DxF5foLbKTSb9KUAFD1CRFsxL0b
	AVMnng==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu8u0q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:11:42 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc450e6e1aso120073137.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 05:11:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797253902; x=1797858702; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tiMebLK2B17MsduPLHMA2ytr27LZuoV1YIpf6PeUpro=;
        b=LwxJwgTIQSS6ddv84Zq5tAtg9125kJhtFOKh0Gsc5QKWqTz2o4iPbdeBKKTfKwJ0n5
         nsgITN0RTgOkDmgOJqNKtBAp7eGv3lR2057YXXM4waYQNORfyqRK3qISTDKYicJ3XBer
         If7P81GTg00+Lz6nLjE7+3ixScwPoI6FidEZk0LsVI/Zs1LMD4IJxElQGeFVQsGw4MeB
         Nz6rmWmd86DB63tfFRAdZIlpuTfCvRkC+8XFMOJ5Rc0jXsSF/l6mRprJc4kTix3PtXu1
         LS6/luJjmIbGVfaRMQ/7PDeAGInc+0Q2oKGVckmBd2zi3R9D78GXJUH+nx/KI7pX0Juy
         AxGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253902; x=1797858702;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tiMebLK2B17MsduPLHMA2ytr27LZuoV1YIpf6PeUpro=;
        b=Q5QFjDY4kiO6jhug5JLqRdAVvXvGy1hXN4N7v9KHBJE/AAjbc8Ij7jppkcXMZ295EF
         HixsZLtbQJGIfT51p0AqjSmVvbKTe46fZ15XykdZNqLJHvTZhm4dJOFzpa038Z/tv0Bx
         yCHulTq9OfA5XHRuS/nrt1tYX1i2Lku82dhSNCpN8bMcue0GClMKVlPjaXEl5vC6GUSZ
         vshVhatHW0qwytaQIWETvCMfmv8I6NQdNZ/3BsYeuGSlYfGi0Glj0RVsClu4sqJ+7+xt
         F8M3G4e3MQyMYr63gVUvsML5ZI5GlBbmuJXcfwP5LMCfy0A8sVIFvqbu3fXuZfHQyE64
         ixBA==
X-Gm-Message-State: AB4q+uFOCTgLh0kMzVO/cZQPdf+RknUGa00yPOML39xUDAC+X7Fzk+O/
	qLwEaIwrl+CCduVVgdBwyzbs8Tkf+kBXINS5e3PzcCF4ly1SIKwzFhBePTMYh/qifVfnv/UIxYd
	UhMYWJu1SaqagHlTQPWmqvJLOxV9mrynBmni5t3me8/d1g4C+t5jT4ftALUJ4T2/SG4KA
X-Gm-Gg: AZFdTZeScm26jQxtXh7EfUTvbURVJ8/VLTHuF/U710TrJ5bnH+Y8X0pA9raj3weLOVJ
	mfbTYFFfH53D1aCChIT8OBKFN1E1OmiIKB8jiexPgZu3IUhYDU7MOOtiwx+UyY7kzRnl/8ENpgG
	qSUvq+UiOh79r5e80SayaGLjtOaVBOsKFDORguojri5oxYL1q7tfhT2sd+wfqc0qgY3pLEzIU5S
	HnfCRhRzHb5E/aL4QLz5BZRsFJoJG/oMEaW37szKEtWWw5bYdHNnJtuLVHyi6QcRHALb6d+nYjb
	rYZ71aeeHHgy/abTQ2TZVwMcZdZaoIo+q3dGSYg4bNZ6k6wNyxNrYzCIWhTUO/pAWZhhevhvPrm
	Wzq1xAvwS7CYPHQxdR5UhY2bTnzUsnRBfxXVLEN1eLI4j8O6NgD/1x19b7/Fi7oeBtb6UWd8=
X-Received: by 2002:a05:6102:8659:10b0:7db:3a85:7ce0 with SMTP id ada2fe7eead31-7db8728481dmr2606635137.3.1797253901990;
        Mon, 14 Dec 2026 05:11:41 -0800 (PST)
X-Received: by 2002:a05:6102:8659:10b0:7db:3a85:7ce0 with SMTP id ada2fe7eead31-7db8728481dmr2606611137.3.1797253901465;
        Mon, 14 Dec 2026 05:11:41 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51ae13cc8sm1359646e87.2.2026.12.14.05.11.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 05:11:40 -0800 (PST)
Message-ID: <c7803d94-160e-407b-971c-96905b947c06@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:11:38 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: shikra: Enable GT911 touch on CQS and
 CQM EVKs
To: Nabige Aala <nabige.aala@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261214-touch-changes-v1-1-40b5d24c88bd@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-touch-changes-v1-1-40b5d24c88bd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfXxn86KlcPflp9
 xBe7FDZyU3RFAdcpVnvyNiy7pOjFL8GG8atIFV0OIIl+z40mrA6v0nbid8TmVGCCOKp4x6SVw0j
 /xQHn1NzwtNBN5Vpv8yOhj3zIMZ9RLVU7Oh3Nvce0olKGn6/ydhjQ12yxrXAAsp4GmCZLeRKmUS
 VBOouPxxZ5eN4m5ZhwC/S6H4uerzPLTVH0kihRe7Jteg74dbUsLh+QjmjzxtGz5qJ0VOarrrG0X
 JbA7yiEnKPc5BWsUAE7K8XKDitKxu2+sSAmYnLbvjSA2DV5iY8bT5Ail1aR08zXojveXSmMKLIf
 ouuSDP4Vl1jMtHISDSZ52nHzGK7RmaRkfrShe/339TJUVUzgeXgzWllpkmF0tXlEGtron1pUBlT
 qubKElBgxIkgiBQTiYP/YCJxVJ3P5P1QfWPLIkANU9RHT+lo5S+L2RXOb3z4JkAE0XwWtJuzUmg
 iRQXD3IFSMR2oEP+0yQ==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b1feb0e cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=4OUzVJ-O0p_Yip579O8A:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-ORIG-GUID: nH5HIMaoxMd297Up38EEtMan-8MB2dRt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfXy8PZ9P0MGBWr
 +jlHd404h94FYixYxGitUi8qZ8ycP3k8wTTa7nkuGruqelpCDcdMwppPwK+J3qqeH63ea5l26sL
 ApUSjaJ9IMvaJM8XVY0zSvj4As00fdk=
X-Proofpoint-GUID: nH5HIMaoxMd297Up38EEtMan-8MB2dRt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140052

On 12/14/26 1:57 PM, Nabige Aala wrote:
> The Qualcomm Shikra CQS and CQM EVKs boards use a Goodix GT911
> touchscreen controller on I2C4 with the DLC0697 DSI panel.
> 
> Describe the touchscreen interrupt, reset GPIOs and 3.3V supply, then
> enable the touchscreen on both boards. Link the touchscreen to the DSI
> panel and set the 1080x1920 touch resolution.
> 
> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
> ---
> This patch deps on the following patches that are under review:
> https://lore.kernel.org/all/20260930-shikra-dt-changes-v5-0-8eaf658a0e38@oss.qualcomm.com/
> https://lore.kernel.org/all/20261207-wled-supply-series-v2-0-8bec8c11c578@oss.qualcomm.com/

This means "we can't do anything with this patch"

> ---
>  arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts  |  9 ++++-
>  arch/arm64/boot/dts/qcom/shikra-cqm-som.dtsi | 50 ++++++++++++++++++++++++++++
>  arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts  |  9 ++++-
>  3 files changed, 66 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts b/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts
> index a39da32d0b63..f3a6ab452f2e 100644
> --- a/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts
> +++ b/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts
> @@ -61,12 +61,19 @@ &mdss {
>  	status = "okay";
>  };
>  
> +&touchscreen {
> +	status = "okay";
> +	panel = <&panel>;
> +	touchscreen-size-x = <1080>;
> +	touchscreen-size-y = <1920>;
> +};

Please follow the existing style - status is the last property,
preceded by a single \n. Label references are sorted in their
scope.

Konrad
