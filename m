Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535374;
	b=04h1KU1CwV2vOPAIGZJzGSG7UyhDkFO7FH0fkYtB8BGLTx3LfPes1hoFxuzK9SymuchJ
	 2+IGAg+LtuyVpQ1KbEyCLTfQ4JpAVU70nwoIYK1rQ2Z2TjIbCFs1mJdSJvSAt1YdcFGUg
	 NEUjEbd+JJS2aviH0wPVSpajryBGihNejZtR0mNKHoJ1V/myoZwO6CQN0QqVatRb++oFk
	 th2PgLy6y3klBhVEjw2QN3QD4aBUwueb3xmTvPLqfLDeU0xA4B7LNdYWLYS8EQNIPu19t
	 lgZk8J6VMdCzOfBiNFOCMQFmV982VrcSIFJnasHqfAy8RZ1H3a7WfQS0W8+pwOAzK3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535374;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1RBS49PlerkMKYPzh+hjrkvP8uCqMEKHLYs8XwL2w0c=;
	b=4AUZl2yaIroZjyBbfVXriX5Ma9j/dmzt54OdO+yvQVxAzz0PO+L5PWEOk2/pIpiJkjhf
	 1OyUB8+DbyAhvsGI+3gKtQxouKdqAMwPHF9Gk6v5+QQB0ONaV0Onf8AdTedBWMrhCvEZW
	 bAQQbIRV8rJB4lsqsiSePCti98X1pBmEqTPAJVAhb/NL0XK7nV3C+TY2DJeG6BQmhVfS8
	 fGmGCn9gSWs2/QSD/rhjZWwkrPJh9EJtJOauHVAEuxI/tyrjIQwI5aSoP0dd+uDC1qz7Z
	 ppd6r5yI7ZuF28XPJxxL1niWZwpug3Htqc35i6CK/FHy4tRx3slAhcaS52fQLQXQEBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GPT5lWDa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="bKI5/zb1";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5E35606A329
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 19:22:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5E35606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GPT5lWDa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bKI5/zb1
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHHMH0q1264305
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 19:22:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=1RBS49PlerkMKYPzh+hjrkvP
	8uCqMEKHLYs8XwL2w0c=; b=GPT5lWDaseAfzQEjnwuBRHE9hmypMBZse3yRDQQA
	fjNu6w2Ex4XkzRquYPLPGjWWe2XoCkMJWH50zs+sLrp1YjY8+QzWO8a8uumyjbb4
	AHbNFmYPjRxOyCSfK/M3/Ovkamccb8FqDfzVsCZ1tZV8s2iynovHaNm6RqBfqK+P
	UNRry7UKbb8RMNNadi0P4UydBcztStNTfj2WIaMKtfn/qgD58YHOcWgNWBkM9S5x
	YY6idTncjDrWYTfsroqwmp8sKwogsCG0Bi0zgOGE9lJ8k23CDcOfWg0VTyHD2Pgp
	9TODjWQ0hSlqqZEBU8ArXSHoSOwj8Zopi5B9GbzatRp7Dg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm310hej-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 19:22:52 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94d50bd21f9so236012285a.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 11:22:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797535372; x=1798140172; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1RBS49PlerkMKYPzh+hjrkvP8uCqMEKHLYs8XwL2w0c=;
        b=bKI5/zb1EQW/85aRSfR8UCbidIi72OCUnR0VkA2Nr2gBQacmdZ9xQzNwaFsFRJmNz2
         qwfGxIAidFKSDRPObmR7JGfuIXjPh0ENcIZw1chY5OoGr09+CLmxwI+i7OnmQHbXrdaw
         8yVRCrlDTGf8bEjpo/XKhq79eEkN+nh/nAOUFaxM/bM5h9SH7X7GXc4EI7pXX5RcKJYb
         J1MN2zEvwtbFBqnNyVACGtJgF5COEqojs45x8jCBOdoFcD8HrRivWbDo7tznVsOcj3xq
         vwID0Uxj0KQtqrDG6nah/SaZ6R0Xx1HXgF8Dmix3bxaIb8DEym0YIPZczJrRDVCHtn9+
         Y7mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535372; x=1798140172;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1RBS49PlerkMKYPzh+hjrkvP8uCqMEKHLYs8XwL2w0c=;
        b=UGjOMeFJl10izBrzCd5+T/l16Qs2naEwXEgM27p4jjHvccLZ5l/tw8lquHYRyj67pU
         c6U9XqKQ6PKxJdYIUi7U+miPHEJ5ao7CJO5k+ngaKcqlbSSHG6+EXS5u/zHYXffuJ/MD
         AJlm/7ZtOrKNcKIsnQu3JF6iwF1cp8AnhAhDsfoflK0K9dlrPOBhjgm3t+pdNczPY8Jx
         /+bm3v7/4H9SAStQBquTR8MAgMfvkMls2oWsaP+8aee34H7bpHRjBs16jmXpLgevz+Zh
         pr7bUOtBwaUcdbVHqGT1zFZwZXUhTvSflx9g2nWOiQdkco7CNTER7iYk61RIqQfJvOaU
         Seyw==
X-Forwarded-Encrypted: i=1; AL+hErG0m94lrMk5B7MmXZjLpki8zyTs77iEk8bwf74fSYjH+hP6gdumi1pNR9uj5qgIfq1BCjCYhz1dCspVs5Dj@vger.kernel.org
X-Gm-Message-State: AB4q+uFP670aIQ3v/EHtbZMJL1vkrkcAt7W3sndUvoOswWiBeWlfczJG
	+0+QjBVEUUSvUbfGRewX/exH8J7wlOiIwXQeo3YMBAMs9jQX5Zsy0Bx+oJkiAIfiO1iG//+xIIq
	M13xQLVLPmjZiP29Otl6ffttgklpgC2VeLlpMv7E1X9OJr2HYnqPOyajjFnjbAixBAqPU
X-Gm-Gg: AZFdTZcID3fQLRbNrt/bkD3/Rq33w74iA8u+alwki6ivkT5orItE/8HA/ry5hZLm/rh
	era9zzt4MTg9S9pNdnhR8X0OanlWxgtdE+3L/OvKtOMCHRDBP0Y6SPqimGWE+r8uqNQemV51ESq
	oayI7uRQYBBTrl3zU05bHcKAE+1Y9wh7uQRvNsSu8e/CAG2ueV6c5InLXRzFzdKCvSDAnODZvT0
	ZN4XE28bbf5DmTabJQqcmcZ9Gts9lCTXUqC+uThkfilwUUrOnq69zV77lHRCF5PDd1YM6iTrELQ
	9jkVA2Jf++79rWPA3JDs0G2w61TumZgZjlnDwbHLQosq2EPUZHrWl4ZUKohlfCQPKrsznb1xt3g
	k9JPXrYOOD7tEvDkmwT1is3BqTZHrjBK9q+dfU4MKTKeY7eMzIqnBmKQoWkcB34G6ul9wTrteS5
	kNsn+QPGSE7Ew9vrn4Ui9avI0cdzRgBhpljd684P4yzyHJQ+SB8hU+0gk+8erREx/eRGYMtVJv
X-Received: by 2002:a05:620a:398c:b0:94c:9cc1:df3f with SMTP id af79cd13be357-94f11622943mr386979085a.25.1797535371831;
        Thu, 17 Dec 2026 11:22:51 -0800 (PST)
X-Received: by 2002:a05:620a:398c:b0:94c:9cc1:df3f with SMTP id af79cd13be357-94f11622943mr386974385a.25.1797535371397;
        Thu, 17 Dec 2026 11:22:51 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040ca62sm1914927e87.53.2026.12.17.11.22.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:22:49 -0800 (PST)
Date: Thu, 17 Dec 2026 21:22:46 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
Cc: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        vikash.garodia@oss.qualcomm.com, abelvesa@kernel.org,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 35/36] arm64: dts: qcom: glymur-crd: Enable AV1E video
 encoder
Message-ID: <usszm5ljs2ueccstsk3d3r4ojs3gtpwplolvsjbqmajmz6qfff@d3nuefj4azk3>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
 <20261217184700.2460913-36-dipayaan.roy@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217184700.2460913-36-dipayaan.roy@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NyBTYWx0ZWRfXxjE9lW2ZhCn0
 KFcetWH+ArC4Fp/1jw1smM02SolePS45TX06O6zl7cbkEr4gwi5U8Mh41nGQGI9LZWrojugRs18
 RlMtj5bfiQwwrcYhpehdfcaWZCspM84=
X-Proofpoint-GUID: MaFYG-jCxWr9YZnLakBzJT8R5Me6rfzo
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b24368c cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=COfFiGo_tbYmUevP0K8A:9 a=CjuIK1q_8ugA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NyBTYWx0ZWRfX+iAtUReZQxUe
 qybS6t1J/3sQL6HYess3LgL0ociyR9a+wY4tqaGEI/NNmsfW6uhpGBxVdoyWeCq7wP2BF+9N8BH
 lkt+x/YVJDxSkEjba+X5r+7fZZgfZYkXpjkuT6THZ9UKscYWwxtKgLlNHlrwtph2RvQuhT2niWY
 EZ5hsUr4wlDRZilVcXjcIrUGCwfq4ryT3p7Jx4HIWILy0mkb4OLQhxzdBDEK9kQz1I2GzZHuFwl
 XuvBiHJwHbr77SvopTkFHoPdqBMP4zjsPZiAU5bYx8/JI0f/wHK1HbvsINPncDGUYTJU+WtiTnV
 HP5OU6zu7Y9S+Pog/ZYMQvpl7TczuK9viMKplErfmFK4pRcFWgZi5eOPQWCauEP73YTJzp1G5Hy
 MPtfYt5+09DTWgxceeQvEpSgRYVrOAKAxUtzZj7SYrf/zACZSWGZ+332BqunHA5CWPYNMgD4yE5
 Ck0ADFCBrlK41aSoPsQ==
X-Proofpoint-ORIG-GUID: MaFYG-jCxWr9YZnLakBzJT8R5Me6rfzo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170077

On Fri, Dec 18, 2026 at 12:16:23AM +0530, Dipayaan Roy wrote:
> Enable the AV1E video encoder on the Glymur CRD with the CRD firmware.
> 
> Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
> index 58158b51fe29..7f15774f05c8 100644
> --- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
> +++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
> @@ -589,6 +589,12 @@ vreg_l4h_e0_1p2: ldo4 {
>  	};
>  };
>  
> +&av1e {
> +	firmware-name = "qcom/vpu/qcav1e8480.mbn";

Looking forward to getting it in linux-firmware.

> +
> +	status = "okay";
> +};
> +
>  &i2c9 {
>  	clock-frequency = <400000>;
>  
> -- 
> 2.43.0
> 

-- 
With best wishes
Dmitry
