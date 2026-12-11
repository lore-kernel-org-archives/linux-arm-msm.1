Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998019;
	b=ReuHLlzRtuQuS5uKRVez6Z6lZq3ZiCrW9QBF2DljMX4jaCfEdwcWOyaxk4h1WamIxZyx
	 fwDS/cgYZDwIYjskwrD1QAUo99p0dcDKhm6/0ugl8O5h5u9zyvcLrPbpCcT1VPn91wtE/
	 wLuQV8DWZKUHxoTo/QBcT3JxtG5kEQl34bttUMG0FBO3EivAEIr79QBaY+CvclACFuD75
	 aQxhUPCuk94JBQPUa4Nie9pjLEe9XG88P+F3wmKg+egwiIV4f7nbbI6vTKjezXgfYWBEc
	 TTwFESJb4h/0A52wi2B2JEKof/oOeqTjwA5dd+dWovkrgSJ756KP5UCNJABYrNA3zdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998019;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YHLsUcx1/VGBmHDf73qU2yEuB/bYv5IqdeYIU2fxc3A=;
	b=DMhh9hWlCkhxiThq+RDl3qw8UbcUNW57Jub/IxQu3xmmIf7xfJesOBN/WUGdVJP6yryL
	 kHIL1O2/lV/AgBAI8ymte+6OanpCDq3iWY5i4x+F3viawXllja+dJQwK2IkIT46LGsy7t
	 YkX4psOGgnLnJR9Ac4NP1mpBHMMtXavM5vIZ43o0rOh6pTT7TWanPGO0kOhd2wSgKcrtk
	 al0/6839sWgU3wuZPcKJrJ1gNdklnGK5TzNvojkUuJjkGZb7q+r5PGDLhxXtos4/0WSbg
	 W0DrqyjnsL3/5irUb+czlu7kOnHokeNaFnT4LyRhfSSKda575iyafM5Ywu3eL4ASCOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DCzJ1+SE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Y/M5eiIh";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E851F606A686
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:06:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E851F606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DCzJ1+SE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y/M5eiIh
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p31x130684
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:06:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YHLsUcx1/VGBmHDf73qU2yEuB/bYv5IqdeYIU2fxc3A=; b=DCzJ1+SEl03VFKTJ
	xovgsMKK8HbDvqHvirHf8p609C1uQmoPcFrvcxD8gwzIw6jsHnx7YgV6b0Ly3pHA
	0+AU6ll3zDnMmiuaRLKmEtJc4mmkod6656i2qpXEMiGZNnYl0RiwxnFqYVRz4tDc
	LH4YFANV+r/XGzzOoHq8x4QIhZ6sUtcfDPGDXo+RtoB8Fqpm6V+LR6nBbZS/BsZq
	6fqAVnB7ILy8zXGp/iEo8vGPWHDmNaa1Xw0FQUWJl/PMdl4sFnu+WEy7pN9cH6yW
	IwHlmn/iXUSwNuqQZUSAiT1iX/AQwIFyIy5MFIylmFR5ye3InJgMpQUGHP4JNVTM
	2ST+Cw==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8hj79-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:06:54 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99f15942731so11629241.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:06:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998012; x=1797602812; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YHLsUcx1/VGBmHDf73qU2yEuB/bYv5IqdeYIU2fxc3A=;
        b=Y/M5eiIhDwvJCdPKZ857innBH9DmUFLM1BLVRnXPxRBDKPhfosPhtsQBmwl6RuoZD8
         IgjtzNckNlRaFiwrgofz9XHnrsVH3l7S/HEiaRIBH1qSw2Ds3Vvb/c8S/spLtCQ/Vdoo
         WKWnJct4R/2sXzY3zFiXISQ5pPRnHJUTkZjBcTmPgHuGfpt9m20J/JoT1YvIpHPKo4PQ
         YSCkp9W283y8NTQxLV1lrGYejNxLHi65CZbs4cjSajK4u0iAiNyOTrwPJt/9HCJrKsx2
         UvH4PCNYZ3Hz3C8trvRm1Mpt+qT1ecZDVsdR+ASX4bRTCBuOy4CQSgdCU4Q9v4U5GXzO
         Ir9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998012; x=1797602812;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YHLsUcx1/VGBmHDf73qU2yEuB/bYv5IqdeYIU2fxc3A=;
        b=dZukR/dGJBk6071xjQqsK5SeBabvLy4paf12RVv8Xrk0XbQFbobpFKo4YmLdeSXjJ/
         gHNQwDuvlfQnlABaZLnMZZKKFs66HiMbrvZZwyYUyH123YY0NmXNs7hKq7N5/x70XgGv
         Ng93DtqUC5Tg2sNp9Qd2ejj/PESLGnR+t/qeIhKg7tshz+q+5gfa5jkTo6UEEC1rsGu9
         3abv6GgW7iyfE0M93KT9MsvGxV41I0yy8Bt46eF+Nljj6iqro54MKGeBBKsdyNMRKxxf
         77C9cP1bK7zFuTUruV7pk5X4x6CSicA/6zJVBkzi92Ei+6DS/tH5pXQFGUJFIMGnS3Bg
         eH4A==
X-Forwarded-Encrypted: i=1; AL+hErEVyOm+74iRJi7q06KQBvk1QbKz2kpgFeGfW4+LkQoglaIikVOyS7tUA9GCjgRfSMGX+6Zrg7o0ZZgDYH00@vger.kernel.org
X-Gm-Message-State: AB4q+uG09Hd8QYh1zkfUTT13eh5rxsY+Dih7ORZTI/gicVQhJ/hfptMb
	y3NobAi9fgVwW2YYykB+x4WH7MinuT7LPCnVb6Fzs7MDfc9ymYivbQBJ6Wu/gpPH6Enj5eSz8Lg
	x+qlDsOboSf9yFbE6GjzG8NFPJwXVkxL2NxAqDBvfJ1i78Q1n+QNssnXezHvqQOsIkeO0
X-Gm-Gg: AZFdTZdBF0EJ5X7u6FG8GQJQOgjvqFB9G6m4AgO17UNZkh8aF69q2wPGZ9kxp3UmZVw
	txn+97y22d12oiNd1tEDQjZyIQRu0ry/iNGPZazpMsRK68YP+pjXIIGFczxkmU+yBZ9k+eSN+lp
	BevLtkzih9+UZBZc6A9uboP21E3RiepbKIIZ6wDymx3rdG/AdpCzMwJ5uz5fX7NkA1m4yDlpsJp
	2DVQXDoCiCeQUzfU/tehd2Rem6b47qcn6wUpJAZgWoQrsfwMLTmnJKjm5oArRxX6QL/q5IHVl24
	WYW4H1SkwSsf2fci4xw3svsBV+nLTHKylrbalVCy2gQ08bjLcIMtNF7Um2zdDEiYwSdltlnXgwq
	lnyz9VOyTXe3OZwiJd0NbHdxDcnnqe8KqQvFIB7U2P4T5xs19KN1YDmRpJ8ipFliOF5du6f4=
X-Received: by 2002:a05:6123:5c5:20b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f0676cf77bmr2027973e0c.5.1796998012225;
        Fri, 11 Dec 2026 06:06:52 -0800 (PST)
X-Received: by 2002:a05:6123:5c5:20b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f0676cf77bmr2027879e0c.5.1796998011465;
        Fri, 11 Dec 2026 06:06:51 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aae72bsm85251166b.51.2026.12.11.06.06.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:06:50 -0800 (PST)
Message-ID: <19cd05c9-f7f1-4292-8239-68e87ffa20bb@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:06:48 +0100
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
Subject: Re: [PATCH v2 08/10] arm64: dts: qcom: sm8250-lg-timelm: add SW42902
 touchscreen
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
 <20261118120714.31505-9-rofikcoga@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261118120714.31505-9-rofikcoga@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX7ck9CnTMvSTT
 Jqv19bt9c4jXYogUb9IF08TlOhgHQxNT0NtDc1qu76hpSDzSVafxL8JT8AvHNCfQA3g+Gm2WBLX
 xf3IcOPXxVhyPiQd7dTJE2YZzW+TNZ9jr/xqgw+jUXqopqqA5uDdbbW6sSLMFd3J0FXqy3w7iWM
 YXpQdWXjkSbF9JCWpSPQiWnABB3Fe9A8TTpqedUkw1KYnxMjuRn+CMBkr1OpwyW98z0lR091hmZ
 b3s8+ovWLwNI3vDejJ0Dp1armNtl1UgYvexkaXA5u9yRq3ebiLOaj7G7tk4fJ3XzwIC2mTstUbL
 QYTcNST1Uc+aEi9Ioa8wOAUInZTtPXv8QjP4uGrgi2B4smN9M5/+yt5jMuuxjWgZAa48FlidrmA
 faIpAgJOdeXU9vQ/BvoepaBMfcoFRDWLY8lTBkZK2IiOI/mjWrM3bSfaPHu1p+JGmGFkgz0Hm36
 nZFQi/U5swkFCNvQffA==
X-Proofpoint-ORIG-GUID: -Pri0RUQwcM54xC1lfLiGSagT2uosapg
X-Proofpoint-GUID: -Pri0RUQwcM54xC1lfLiGSagT2uosapg
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1c037e cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=pGLkceISAAAA:8 a=Y8ln4-QtFXwO-0fGEvMA:9 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX6Na/qAf4rAgk
 Bd40MCWn7rp8o2HOpLjSfVPH6SA1wLqK88jxp+deo0L25dAU02HvpUlpbv25A704LxP0t3SZSvX
 pr+zfgYLI1a6Y4BQPxcuzIftEQ02YvY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110056

On 11/18/26 1:07 PM, Abdur Rofik wrote:
> Describe the SW42902 touchscreen on GENI I2C13 with its interrupt,
> reset, regulator supplies, pinctrl, and native 1080x2460 touch area.
> 
> Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
> ---

[...]

>  &apps_rsc {
> @@ -461,6 +479,29 @@ zap-shader {
>  	};
>  };
>  
> +&i2c13 {
> +	status = "okay";

Keep status last, please, with a \n before it


> +	clock-frequency = <400000>;
> +
> +	touchscreen@48 {
> +		compatible = "lg,sw42902";
> +		reg = <0x48>;
> +
> +		interrupt-parent = <&tlmm>;
> +		interrupts = <39 IRQ_TYPE_LEVEL_LOW>;

interrupts-extended = <&tlmm 39 IRQ...>

> +
> +		pinctrl-names = "default";
> +		pinctrl-0 = <&ts_int_default>;

property-n
property-names

in this order, please

otherwise I think this lg

Konrad
