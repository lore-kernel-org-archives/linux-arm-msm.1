Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306548;
	b=q0wndnNbtB15kq82S0fz7O6ZeceUkyj2Nz8KgTjYLyTw1aK8l9oRxsNl1+IzBlDQxs10
	 ZMRkOeTpiyRD2IeWkdDosgnv0P7BmG4OnaEB/XA3wxjRn7bj5GFTu4bnSw5S3D+JOXHwd
	 6UdF/gLKtWWg6UZ3uehOgIC1W3eB+/HNoi6peV2GYMdj9Qq8abUXXnBq2/uIMzniozbyu
	 3TwamDHRvcOJyp8VPn2k/dVfB18vAlFfcnGzwDaV6XIPTugKoLrJ90kcgYSBCrsq09aK4
	 7tjFdGjk6SoxAqoEkDJhsarNpzO0fP0Y6+1b6hpjdGySwGqtbYdBMVDpcIy4Iw17UMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306548;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xUB3pwOnoBU2yc4kBSXZWxZvrFCRSc0oLaoQnsgZ0II=;
	b=3ZUHkoXNSvj/IM7b6mWdha+L7QUaodhFbV9GRg7OpJ6kcq5RVfByQbqGKSKC7l/p/7Du
	 RE4k5BMqDFUk3p2Dch2CQntZ9EczC0onC71rmMYnEKJNa+UAghrJAGu0qzc0LzNCw1jXO
	 yr9dAuGCTY95a1zc3ZCFBtqSCKX0zDMD4h2tRpS+h8zEHZdBqfqvAt4t4h0oGmPmv0Sd9
	 LtTXW5pkjUd2HfRr9b9dnx2zlvkSqmTmrP2k96qKrnEtrV7zpvKJ4RsDtpm3ZlB4fTNSr
	 vSE+72WMU81TGJ6jsR6A1plahrYwdfC6FfHiAkZJtpoPPke4dJVyST1VSE8Cf7cdkKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o80VSo4Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ya9Vvm9K;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F7A2606A32C
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 14:02:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F7A2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o80VSo4Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ya9Vvm9K
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DmO84678788
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 14:02:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xUB3pwOnoBU2yc4kBSXZWxZvrFCRSc0oLaoQnsgZ0II=; b=o80VSo4YtPi1p//C
	J8fMQJOT7JfeditmTsFtWPiQqB230R3Y+d77uci2kwVr2uOOA0HafCV3FdnARmfS
	WEFGMvidPlf4rq7cHD6lyMjbuXNjd7Ap5GQ9VNNUViUWRCRmDRs5V6fiuZ+eJD/J
	IigYvaKd+IADqhaxRMSHruafCcjmN/SJI58G1Ug9CLmEaHvu4h2B6ZOdILwK8q0a
	N/PNa6qd/2sQFFELDPTokpnEdK0UXGuIXoad/s12xNNjBQVWYogsQklDu7GQRlZj
	04MxlZoxGCOenCG+Yka3HCxaXTN6OsEfuWzHXrDgqM+yElQN9+aXv2MDplkhqerx
	SafQXQ==
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6cnrxuf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 14:02:27 +0000 (GMT)
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-85f012673cfso2702812a34.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 06:02:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796306546; x=1796911346; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xUB3pwOnoBU2yc4kBSXZWxZvrFCRSc0oLaoQnsgZ0II=;
        b=Ya9Vvm9Ka46gMGM/HOfWeUxaD4p9x/HRxUoXRRfxoUOnmfiAZIUqL6sQqlZWaJoUeK
         2cv0R+fyA6vqLcO2ElExuXEs+H6Du2wFq69mKQZVOUGx0gIwmhZTjqOGGn3LnOLBUk5h
         DbcSi6KW3ZqNPB8xMsNwtyO1vj0+vPaUrA1ElHlyuhgUSiH6Oqsn/nXJh1CMZ/MUIWKa
         TwOu8NnuC2QUyi+cBxuZysCO2cNJ8IQJXXyLOD0KV8154AnPFl8nmMWmD5oUQnGtblh0
         ops9AcltrVXv8gnuPb4cI9jSpCwgOt40CxWvvWF+EPm49PAXF2vVXRXJFA3lk7b1xizI
         waPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306546; x=1796911346;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xUB3pwOnoBU2yc4kBSXZWxZvrFCRSc0oLaoQnsgZ0II=;
        b=dLQLgcJ3TdB7AVuIrMWVuwemch3WpTxNveVYiRjOvTm5v3rBCDqf4RmjRgHYq5zY5z
         e9Kl4uHMddMbPm04vfxJUg4XouMpM2GO4eXGE4u5272mZdsOJ9ZXlp2iKMzWoWw4sKnO
         zmaI8B42RtvPpQEj9hJqPuW8lxAvfRGNUS+GMpGpes+65aJneepvV80FUDYyyeaughmH
         15TH5afFJVStGsVIqPgma1C6Gdk7Wt1aUBAy5fYV1O+iFs9s4ggoOI4HVSXuDt6fxXCF
         Idin2Fr4Odh8azIvCDtBaDbTopS4mpKWiI88Z19xNXwmNfk2xom6nqJ5yoLGITwjO0z4
         HrAw==
X-Gm-Message-State: APuU4Z8Cepho8DXX23IS+Cx5vLQ0zuwjxMCcPzebhoU0SZzD9NZv9/Hx
	YypfzlrOXlo1uQqwgN1YgBCdF6un3qhJx+t07FB/WaM/BpWGD+1yMg+h3fLVWvtKRv+MIi7J/71
	YsmvGUI6jRyYi7hoyLP0YisVy7TY9ffBCGr0cKVKJUwKzGtt9ymMPYuq2fAyOChxFRVaG
X-Gm-Gg: AZFdTZeA7ngHZnYDUQwireLsXB8DWdteK7uiCS2ggWzsYkGSt515ywjEacnQ2SVCsR9
	dPrHZOAW2MztwYnCd/FQQGxmOO7LCYPmfDwYv0CbrbdOHeyckGEUxT4Lj6DN0rNbUAooFDssujy
	QuM5Ef9VurtEuu1EIlSrU4Lf1DHUIldN4JBsGOt/h0MfgCD4I9fWtw64VinP2Ul6/Kjh8Pb7dUS
	L9ckuvEIf1PpCk8nfOVpZttDolExSEdnJWZKv4wlK96HEHI0diRcz+qNDw1Q78n6eiAO4XTbFYJ
	XixvMc8pKu3tf2YxQkOCtls5Vn4ylJ+EPTYI+dISukcUhv1zV74kDrFvp+dNvbsBUlK6ZiiYtRl
	CCujO3XBsyJ/quy4zoi4vZZ5IhXxzQ20TJLth43BJbbwC5ZQClYEtGqXqdqPoi4zqnycuMw==
X-Received: by 2002:a05:6820:a28d:10b0:71a:c9f5:2e01 with SMTP id 006d021491bc7-71be2c21729mr1615021eaf.2.1796306546370;
        Thu, 03 Dec 2026 06:02:26 -0800 (PST)
X-Received: by 2002:a05:6820:a28d:10b0:71a:c9f5:2e01 with SMTP id 006d021491bc7-71be2c21729mr1614854eaf.2.1796306544532;
        Thu, 03 Dec 2026 06:02:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae65965sm1463462166b.23.2026.12.03.06.02.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 06:02:23 -0800 (PST)
Message-ID: <c6bb1f59-9da1-4782-9791-0ebc1b722a16@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 15:02:21 +0100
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
Subject: Re: [PATCH v9 06/11] arm64: dts: qcom: ipq5210: Add ICE support to
 SDHCI
To: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261112-08-dts-v9-0-c34de4f78fbb@oss.qualcomm.com>
 <20261112-08-dts-v9-6-c34de4f78fbb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112-08-dts-v9-6-c34de4f78fbb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: pOsck-_tf_CE2yYRsn6Dz-uMmkRlcNka
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX8AsvgouLwo7W
 QJ6tnpWYRsw3BVYEq8IcovBJmzPNC+R1hVax0ARX2FuyZObIDVQ1+0hVuncvX0wW5+WgZIvKT0R
 PwG81o8PZlvZ1zJGawtl9cnxY/+Ln8E=
X-Authority-Analysis: v=2.4 cv=drBOmFg4 c=1 sm=1 tr=0 ts=6b117673 cx=c_pps
 a=OI0sxtj7PyCX9F1bxD/puw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=JlmL0V_uTdHqst6myCQA:9 a=QEXdDO2ut3YA:10
 a=Z1Yy7GAxqfX1iEi80vsk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfXyQ3TjItnMSsW
 zdiGBBg8Kd0dkIDaROjcuVtdM89gCazcf7gE3l2NXhm8bBrCYas7q7Lck3v6whOOsbGsbsxmjER
 487Mj2D9PFqrJRbLnRYeKqQ30J8JP60aDsqQ2upzIL53+hoyiDwKeBWLTjGAZaVJ1rMM5lkQtsY
 IOQM3n3ETda+yc3dAxFI+g+N7TQP7PjArMnT+gTrj0q7TOXQeubjIcbZPsdWnsjgyIVLkzM/B0i
 LKwuiJe3Z02+CfqKpSGc6FaQP8gmSUnnMDcl+D5Ky8VwbRYRXcQ/hubQdydQuTjtxcXAZL8a2tS
 gYECI5nPg73Lzo5Z0JjXsnaLwiFgg70PBqxKl5YmamK+diNDsNxwjVEVukUzvmx8KMKsM7S3biW
 f445a4kLcrP8c3ma7UcUlxpP2ATXGX5I6w+jYDeHOXm06SS9EbN55fWmPmrb9BlnZBpfwkW/NLm
 +3tR+jFneEibnvcJ1qQ==
X-Proofpoint-GUID: pOsck-_tf_CE2yYRsn6Dz-uMmkRlcNka
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030054

On 11/12/26 5:36 AM, Varadarajan Narayanan wrote:
> Describe the SDHCI ICE register region and clock, and enable CQE support
> for the IPQ5210 SDHCI controller.
> 
> Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
> ---
[...]

> +		sdhc_ice: crypto@7808000 {
> +			compatible = "qcom,ipq5210-inline-crypto-engine",
> +				     "qcom,inline-crypto-engine";
> +			reg = <0x0 0x07808000 0x0 0x2000>;
> +
> +			clocks = <&gcc GCC_SDCC1_ICE_CORE_CLK>,
> +				 <&gcc GCC_SDCC1_AHB_CLK>;
> +			clock-names = "core",
> +				      "iface";
>  
>  			status = "disabled";

There's no harm in keeping it enabled by default, please do that

Konrad
