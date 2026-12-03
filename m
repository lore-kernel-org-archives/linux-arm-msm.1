Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306688;
	b=wf22gegXsaN2VICe81PKkA/wJAsTX6nqbfWRWqxpJa2xFIRE56exkZQC97Ms42gvLylu
	 tyU9Grx6yrnqsx6okIRdXqlWuGfHEqo+SQ9bxM6bi6mJoRto79T2OYvpvjwXlNMjeQcsE
	 SW/7lwB8SryXeL8dKXpWe2t2s9Oyd3Jsygpx0Fd1V2txiyYmb8aSI6YNfdmKeb2j/HCb2
	 jZ5mYfqOvHKIHyz/9WCvcKcEr+kEIl9DQwVgG7UMy+OYt5DglFxBbZnWdUEjsRRW9uYp7
	 diMRmDhPP5eSI8qMlLJQA8dqIe6nGw4KlB2/V5Jq5X1Sh7g5wdiY+IJ3FVQdQn0IKUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306688;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ypskqcfJODTeO45JUDy54za0XnW0vnZM9pfZYRNAoKc=;
	b=A+UfAErW1QQMklJwVJMtDbfKTlY/xWpakWJW7iT2m3zuGXtj/3Rgp3QGVayRqSwF2Sua
	 hTrFvFWzUlAvbUoX6RfEfiZaucjddVENf/tLy6OYW/eGonfU2RozF9ZpTCZG0OXs+RZjh
	 ZHeKqCp3Da/ECafgLde3fn79C7qgbOKIF+Yo2aYse9AeITfSiDGCr2voxrbq1AbbTntem
	 aCBFkrqHpYuzoKSLynNniy2IdwNWrykQu9pFhwGehMSiwPPFaQREO/X7dJsOGmYbtuVJ5
	 nOidrblM7cngA3CuzU05ovDhMGSxOFkfsi6m3xKVPGbbBdlO7ahdAbP6lE8KLk/jBcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lRt9F02t;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IG4vBCXf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3C31606A32D
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 14:04:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3C31606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lRt9F02t;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IG4vBCXf
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DmDpW829116
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 14:04:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ypskqcfJODTeO45JUDy54za0XnW0vnZM9pfZYRNAoKc=; b=lRt9F02tspI+C6fg
	j7/ZYCo683rXv84jWKELTxUz6OVUHs0WCpVMZttMVklMvZNbbDR+5Kxz4U4JPOpI
	ow36UKrQ1uz1DA0YbIxXjHZNFgDn/lNXdLPyg5C7OmJvR4dacsf1Rpe+USntwplE
	0+Gy+FU3rV6H4sCbjUHAENgflky3A+mzWDs8FRH6LTBjmhkfirKSgEVtV+8k5M97
	Eg3tkVesUSzsFaz7SxJmJswBomQ1WD9e9YHS0twTP5UbQ8e3gE8SSbfCPZD9USsv
	H3TRoFzRKevPDeVZUbAgujuZN9krBjQ3l402FCz6JBibhcTPHg8o9UW54yXiTCwm
	ExyvJg==
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqj0ch-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 14:04:47 +0000 (GMT)
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-573397e421bso2326182b6e.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 06:04:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796306686; x=1796911486; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ypskqcfJODTeO45JUDy54za0XnW0vnZM9pfZYRNAoKc=;
        b=IG4vBCXfFeHij/DNJlJXhyP4NRmG0EMfsxOv7lVV2s67BihlCPQB22gfriiTBkftgE
         NYm+XFfm8EBsrET9/akFn3YA/Hzz60TXkKTbQ85ItG5xH4fub3g3m8MxyHSB8l/YxikT
         15cxgFZ0q6UzmGEP73VchHVcBqOAgAhJtfQcajH/s057UvQZN+MPb+V8Z9YiCDrOsxKD
         mfo4PS8fvi5dV/yJTbJwvk5iogkvxuDp+3nXtszX4oZUQqkjUMkNY+RI3BGuWKfbNCTN
         sfmJOq4YrKUFfkC/RQSWrQsvog7gzR+VUytaZiOxk3exzZMT5Ynaga9llxtw6QDABJzO
         of6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306686; x=1796911486;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ypskqcfJODTeO45JUDy54za0XnW0vnZM9pfZYRNAoKc=;
        b=fomK3c/4mYfmPVaSaIMAXhdLAHbXO9aaxhyQGy2aOpLCF+MMQDkBDHAveiO91C6Aj2
         f2R4aYFyvSko+Q8ks7d/HAVC2sSXT1jBAQjYzydEBLp4r/t/c+EEvZkzKp3IfVJsEBCk
         7xKTdgWuY7dcn3zdWzpfop/KJdxau+jfzYxqv0+7YbvqoxSqoLpj5KtK2z449JnutP52
         knZ8Ig4cunDskVrZYfAQZSSsRp52ZptyOg1IfbwTmUygQnmbXIyTuX8wHWAOVkja4XNI
         wuiAB2RRK2yLbJ+NU2GN+JuDXPjSNKj7XqYHSsurCHkEl54My8odlQZ5s2i2ert2woHz
         AOeQ==
X-Gm-Message-State: APuU4Z+zhCqD9j7PvjUKrSLe0FP38TtxkxVQT5e6RK4pvyDb+RJtWs2X
	djxgjcWBElN+qNWkDBXv4spe1rZDqIoplhHQSPjL5RH8H1/ea5xSlrO9AoOfhrl8USY5026Rvjt
	1ANS8OkcnFCdq9UuS3591dp8YVzM0a+Ie5YFZZXm2pwpHZ3M9uYu6+UoutfZIn4XMe8aX
X-Gm-Gg: AZFdTZfLiBrY2KOdtvo33d/Nr9iTWvoFKxMM4OpYJW299MneX+hHmT7gaCgnRFszMdd
	1QuIoRUoDEsGTA0d1xh5PoBRBbjSSib7k6iI4TYnRX/3kZAlIh4DpksT7+GwEo4i2SH6FZQQIbO
	qJTirn6ii4IhPF2b/tVZUtE93ryQAbc4OiPJU0AHSEwql34KY9czuNmPl0bjintaao2kDKwm+sk
	17sQ7UOymvv11jvAgrae5aC/HlLHX5FlB9lgcoqoHNwZBHpQPp6WWXJoSh6IteLEpq/uesXPHP9
	7iE1a3YNrXhF+wex8pL0Z40fSkFdwfArhbhMaNTEBYokdxFvdM5OK+m/J/YdSQhHP74w4QM5xcg
	xXfwVWROUclrfWRbfqwLJw/YmJDL7im7YJrS9aZpxk1+aW6IQxuODDjzjdic9nvahJYC/NA==
X-Received: by 2002:a05:6808:1523:b0:572:221b:221b with SMTP id 5614622812f47-57f0d458040mr2279511b6e.5.1796306686356;
        Thu, 03 Dec 2026 06:04:46 -0800 (PST)
X-Received: by 2002:a05:6808:1523:b0:572:221b:221b with SMTP id 5614622812f47-57f0d458040mr2279444b6e.5.1796306685888;
        Thu, 03 Dec 2026 06:04:45 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c35052142esm3490623e87.46.2026.12.03.06.04.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 06:04:44 -0800 (PST)
Message-ID: <b037ab92-0446-40ff-872f-ab73e82232c1@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 15:04:42 +0100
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
Subject: Re: [PATCH v9 08/11] arm64: dts: qcom: ipq5210: Enable the PWM block
To: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261112-08-dts-v9-0-c34de4f78fbb@oss.qualcomm.com>
 <20261112-08-dts-v9-8-c34de4f78fbb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112-08-dts-v9-8-c34de4f78fbb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX/H0zv6wr0Ha2
 929aRy1nRWeuHT8avoeHuQGaBmuirQPX+oGaGwRfleJPXOA7dLWWq0wFeCy1tXLYodsxemhUi2q
 smleqc8uct37qv5CYzSJmVWTODmisIhF/2dXgK9GmJu7550fWLOhxZANDSu/mKgxr7ZEzA1bkGN
 2178gO4DU2e2RQ9W4X3jfbXjG+iMBPPcvBn/V57T4cqrYQ/8KiP0tXl2io4OTYppVYn+UxjXvdb
 F3S3ZUwkygxr3r2OUgO/RnLx+Ao+ZBDh3lBwbA+RRgiXCSw2TI+IE/TtR9773143LB+0Mdrl45F
 wBb7XDiSBRjn5MbBBpNEt/nHmYIH0gqfj3qXtForZkrwAkRTnGj1xGFxSgfHw2wVAZ2mo2S9fw1
 yGJ6/NLgIwQHLRPal6USziCIcazfFoMVEkiFHCg07k+ZuHQlBx3BubfIZllx3+CtbGmRLamDoCK
 dL+dTnNaN49qxtqUmGA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX3NPwvNEBCLYV
 IjIeV/tkxE6TnLM3a2v3fRqZyAG2qf0p1A9TDsdWApJm1EBeckXP11vsAx/Vm5p0wqKRxciJLpl
 +qa0ghxgqTtrVZgMvlLAiC0/KWmKF5g=
X-Proofpoint-GUID: sFfGZ3TPIu3OQflPEIDv4FUgEpEi0sPx
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b1176ff cx=c_pps
 a=4ztaESFFfuz8Af0l9swBwA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=kZuahOAhE0Mm-EGJNqAA:9 a=QEXdDO2ut3YA:10
 a=TPnrazJqx2CeVZ-ItzZ-:22
X-Proofpoint-ORIG-GUID: sFfGZ3TPIu3OQflPEIDv4FUgEpEi0sPx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030054

On 11/12/26 5:36 AM, Varadarajan Narayanan wrote:
> Describe and enable the PWM block on IPQ5210.
> 
> Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
> ---
> +	pwm_default_state: pwm-default-state {
> +		pins = "gpio11";
> +		function = "pwm0";
> +		drive-strength = <6>;
> +		bias-pull-down;
> +	};
This function definition can comfortably live in the SoC DTSI
and be assigned to the controller there


[...]
> +		pwm: pwm@1941010 {
> +			compatible = "qcom,ipq5210-pwm", "qcom,ipq6018-pwm";
> +			reg = <0x0 0x01941010 0x0 0x20>;
> +			clocks = <&gcc GCC_ADSS_PWM_CLK>;
> +			assigned-clocks = <&gcc GCC_ADSS_PWM_CLK>;
> +			assigned-clock-rates = <100000000>;
> +			#pwm-cells = <3>;
> +			status = "okay";

That's the default value. But because the pin has other, useful
mux states, we may want to disable the controller here, following
other IPQs

Konrad
