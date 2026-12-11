Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998075;
	b=GfTzmMRYPWxwGDX/GYgmTQa6R4iElhFNySEfbHFo28l/2D95bDniAXIQLwaImfs9TWRc
	 44/eWFIKxWpbCOg18sgDFbww52DzYJ3TThqkQQKKWNJIR2nsAu5O7i6fUVY7lgS9xtjkQ
	 qXU5vOXVhK8VU4AN/Eb/RqfVdBlVWFYWXhc834lRVFIyniE6QKJxwiiqDhVFkttptTmjr
	 a7/XLuxvxj1GqxZKvQhHwYKYoyGkvtJHPSKCQj+HNVugYFUmSgMUKOKOpLtTFyuEn5PD/
	 xQQgfz8LARM0v1zaiH+iqhTzj/7k0e/i8lyAwB8/8hzLZHX1Nuc+9UWIp25uNOauP8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998075;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KjWAgIrnpr/qJNy8zncQNDFf3gPFD0EeQfBUnabiGrE=;
	b=YNklijBD/sR0HNi6XHHEWeyIrP4bols+/usxzhB2cNlluz1u3uleXYkXjwHY5Cv0E2iF
	 aEoZswnTgXVz/+OYObwFrq2JyQhJWvteYs3F/0Sv0IE9akajEZ7aAxy/+2FemiEeepjeo
	 AzK8lNGS6lN1VuTjiTgFkh928ADTD94VXrn4qQxRweiS6sWO+GD3OLMxJ/nVS7Y8eM9E3
	 bgSnda4NzRVEg0Dp510Il1z/QLOyoOuQ4g6lgHeYSgnSK2hC5oqf1pwUjc99thY7jKbAB
	 pkEeq+87F8fU2bLXDgpoBLT//Q5MxCLFxLy6Dk49gcQQo4GLQTWV/yxXXY/I/ac/6bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iwPzOWkG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="DpBaM/ZN";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22C31606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22C31606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iwPzOWkG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DpBaM/ZN
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pSuQ2956576
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:07:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KjWAgIrnpr/qJNy8zncQNDFf3gPFD0EeQfBUnabiGrE=; b=iwPzOWkGZ1/uRUCg
	FGJ/Dmu8DBkRx6JeoafrkTA1bIuMmlmBlkTRqZp/YmjRub0Zm83/1TY4JlYpYz6u
	Z19VJ+LqjV5ofTTlpqrTZSo5x8ovY6+EHmUrGqMLpTebXI1D0+7nxxiEvGAWj/D8
	EnrJyHa77RsEPClF4khpMYQJ/9Bp49DJdw6Tbs9zZgWCJ24cQg9GITZelLfp/Wz6
	pFr+RlQysVPxS+G0Ilp2i/Bbo5CNnB3PTC4YonyCWxv+1yLihOu9wkO2LDxSmi4B
	3fqO+3FYeeShAa5JbXCtIytL3poDkOBrtWNsrKtCH0eWZNGvTENx7zVJisFPcr+W
	BYPdbg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw38as-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:07:53 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso3056901cf.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998073; x=1797602873; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KjWAgIrnpr/qJNy8zncQNDFf3gPFD0EeQfBUnabiGrE=;
        b=DpBaM/ZNIWrtWqQVbcnFviw8rxdN+pZAYQVDqU0tvTFZZb240AuZuWvVOQEFSjzfQP
         bmAF9aZPVSvppBd09fpwUbk+0RQYROkGvhaXjrhgNPHyOdNFSipcgWZpg/xWGP10umxy
         aAcJvwW3KozyQ22kkNxxHxBZc4teKvkLi3zvsav4yZMCsLLNbjvMtVk2mEpAyqLgEfd/
         WvGIqGJJv2hPd7GQmZqoGeaJnSBwMc13t6rwT458AmYPjSQUrPSxVprU56zNsOxzB64D
         cQdBKEAWuA+vGsDkBTF4PczcYZazgahRFwVYiP0Baulg4xuApzg5unkvA+5aJUbo6zr3
         9C1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998073; x=1797602873;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KjWAgIrnpr/qJNy8zncQNDFf3gPFD0EeQfBUnabiGrE=;
        b=xUo1Xu04A1/P+sgyQW72KyGlG/T+M20WICaYQEuQpmhjMeC0gc/gR1XJaLcbZNl1Tc
         iNqd/EJYguQ4dWxxa5TYo7pdE3bSwGr8k0nQb1eM6VSdiZi4V1u8zBeqMbH4xkgq5gic
         jU3O9919wJWIiKq7Db63W2+oBUgsQhuF9lTdlOV1R/ZCqB4o+xHzuQsAxnRdoiQ94+7L
         C3JCLrOm/E1+SzUi5SCd0AVpTx9eZjMG6CHI3Jwx6lus7uYTSdwC8sfA4HvnT4msTxHz
         OWkMQl1PP2OD8xUUE2eBZivC86r2OyOeXT5zgWJf6qSObUspOIfkOU6/vt2k5JHNj5+C
         m9ZA==
X-Forwarded-Encrypted: i=1; AL+hErEoGoqteoJzNuF6Toh63/NoiXodyb6NbDLoUijNU0runf7zkym+iWOAa1QfAh6cxV/yjTqN0lAxMf3/kttP@vger.kernel.org
X-Gm-Message-State: APuU4Z/Bm69jF1IIPh0qm/aEPfhUkzZAdEiw+zXD/kpm/7Dz7pQ3ok/Q
	sYjse0qK8eLK5VJZASEHAAiRCn474Wf29aB5GoRFEEmCbtJN17YfpFK7syg6Ym9DaD2OEwRIT0o
	HOKD1oO5lM283LLg8+3LJiwazwfnfw4PCSvfrWfJ9MewQkgIbEQ1mS+SkSmbhlLtzgS7a
X-Gm-Gg: AZFdTZeFDYcVmLR1ttN75x5GLEaxY49gtX1CMczx7cegdFtgjjYK5pzizzikZjym9SN
	7Rl3OK4VUKVuoYrJH/zwGS9Za+/brU2Tp2z15USM8DIhNRHh4Rii1xatO01UgyMScLIbESbgb0B
	bWndxTHdoequopoYkVf8eys25H0f/23wA2xIdM8GXt1RmG11Lm0sXT0Gn/gJ7G5qChniJjrRH72
	y8EN4MQOUTg5fkHjahAbd9m3Ju8UJVCzl2ltJvLrU8Qan6qG7/qRUypafmIsa2axsb/GTQQppvq
	VnYbA+/7xf1ldcYdkqtUUhZa3KRKBVpoheZ/HG7YB9RaeZ0KzzCPGCbaH35QPBGsBkwLgYAavDu
	F3gULC5bsfmcn2W7iEI9bI2IGzAB/aSIEXUj6h+lb4YiuaN1cyx6YV4aIB6MQM+2LGf97LkE=
X-Received: by 2002:ac8:5316:0:b0:55c:395c:610 with SMTP id d75a77b69052e-55e990f592amr43983751cf.4.1796998073171;
        Fri, 11 Dec 2026 06:07:53 -0800 (PST)
X-Received: by 2002:ac8:5316:0:b0:55c:395c:610 with SMTP id d75a77b69052e-55e990f592amr43983201cf.4.1796998072523;
        Fri, 11 Dec 2026 06:07:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0950148sm87333966b.29.2026.12.11.06.07.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:07:51 -0800 (PST)
Message-ID: <d7ed41fc-44d6-4cac-958d-5a6e2bf0ca0d@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:07:48 +0100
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
Subject: Re: [PATCH v2 10/10] arm64: dts: qcom: sm8250-lg-timelm: add QCA6390
 Bluetooth
To: Abdur Rofik <rofikcoga@gmail.com>, linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org, phone-devel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, linux-input@vger.kernel.org,
        linux-kernel@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Torokhov <dmitry.torokhov@gmail.com>,
        Ivon Argel <ivonargel13@gmail.com>
References: <20261118120714.31505-1-rofikcoga@gmail.com>
 <20261118120714.31505-11-rofikcoga@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261118120714.31505-11-rofikcoga@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfXzNq6d6vAkQBf
 6q3RLvE4FFpdYnTWOfYCUSrr7TRhXQ6JHOASDNtXRldqIZIVIdzfn/bbzCYQq55hQpuIpoCfssF
 +lu9A/bpDwyjmUuutqRqPgHVW+QaT49dfvfRJZvGr+oQj3Ems12Qj0LgE0+L/Ov89u97/dIz/Du
 t7SbO9pjdLpy5AjP9NxckNfWZGYAdL52JXiU3k4bUo7GVHliLtaz9PpgrpkE6yDfgjG5yhJBfhA
 ilDb5dj0NI/DqO2gEIJrA/lP11CV0vsVJ0PfJUfRk/qdJ3n3ZVstn/k0ykfX9SCmGrJs/xpcIDj
 ytAHG6/15Fjwaf5VfMWo8kP2dXOvwJgAk1KfRkkmGpA7v+VVbzKu91cGtRgrjcMTJvkbNsAI23G
 88/6o/NMmGVJS8caE8sDXYJqmRVeebtuHZSanSjFVG9L4/19Lo6JmcGgmETsH3+H1g8da1QHYwB
 j7gAEO0dxt5EBF4NEVQ==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1c03ba cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=pGLkceISAAAA:8 a=YoArrGrVizIdNv8bYUsA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: 5rmfjZd_4ZRS2KAzVkGEZ5j9EIPorj57
X-Proofpoint-GUID: 5rmfjZd_4ZRS2KAzVkGEZ5j9EIPorj57
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfXyZfcKBLrZ+6v
 30xnQgnkAL7q42Hxjpk1MKkXIWA0MPQD7RHShJAA+Bs/+EDz/5Arw4iGZwut7+Xt3Bq1uHBbxGE
 hzKKhe3Q1b6Cug3sIxv15xbcLp3QV4g=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

On 11/18/26 1:07 PM, Abdur Rofik wrote:
> Describe the QCA6390 power sequencer with properly voltaged supplies
> and enable Bluetooth HCI on GENI UART6.
> 
> Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
> ---
>  arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts | 92 +++++++++++++++++++
>  1 file changed, 92 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts b/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
> index 12ca5ea921fff..3356099696a5e 100644
> --- a/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
> +++ b/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
> @@ -67,6 +67,67 @@ key-assistant {
>  		};
>  	};
>  
> +	qca6390-pmu {
> +		compatible = "qcom,qca6390-pmu";
> +
> +		pinctrl-names = "default";
> +		pinctrl-0 = <&bt_en_state>, <&wlan_en_state>;

Please match the property order of the pmu in glymur-crd.dtsi

Konrad
