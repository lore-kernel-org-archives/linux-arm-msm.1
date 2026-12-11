Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977078;
	b=vr3J5XuL3panJWR9+EbO1q1G1O2qWXojykDYMo5jCMWZ60pknvomXYlbnL4olY/bMZZw
	 WhmJhliohoiHby9CX11WpIj3puTcaygYxm06ki15wG3yo6+fSjSbfY7VKbPpunuc3/042
	 bwqKcRMGJrxtF6cms7raMKZY6EmX2uySahjs7UMN62gw7Tvg3ec+UoaK8am9StdKE5kFm
	 BihKtQIfIsCoiCZjYoAiuBv4WrnK0uPJergcrOl3KthzpPS+QMg3aAm0/bE2NnGqDcFz5
	 7X/jkQK5y8jc5wLJD/jqNE9wsYZ3Wdr2FEfSzl9SmsAYOVcVerFM9RL5cXz7/bpPOog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977078;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NkDHvt+wDVg9TPrY5g/6DQguVLzJ9Kc/Z53P+BlKSsg=;
	b=Faws1ntHTuVto6ADyui9tlHaOTmfEVnrq7RH1UFEs76I6UxAy2k2MDmnGJuANnuoSj20
	 kPJXP5c5Msx1yAatOH+APV4g/qAzZODEbvDCCNO+sppEu+iiWZ8oWrd0zxuTG8SVLneff
	 nvdjjWP7KW/i8AZxh4ilmdrLHz+V6faqk22YM9HefJSHDOO8CFUjEvYPXaQgzFd9bEkt0
	 IqVWjEzhnen3Ur2kDWv765HkgPEHF0bDRfb8SCkcGpQI8t6reH8vFoDyokfIGt+IOddAt
	 Z15X1ADhmasTmDvXJ+LnkSvuTrQGHiXVcae7Wixu9F0u0/iHHXAa8cScTO0yFpRyY7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PteR0dMh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bILSYGMs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA93B606A327
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 08:17:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA93B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PteR0dMh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bILSYGMs
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uKAt368673
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 08:17:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NkDHvt+wDVg9TPrY5g/6DQguVLzJ9Kc/Z53P+BlKSsg=; b=PteR0dMh2Or3QoKk
	qG3sXefk08uBCVuOeTGj2gX2TpiPSvC/TzUpc4d0UYxyCC2mpAT03RTgH3SYMcMs
	HANyUrqraAxBii7NmblvAw+sJCrMn/Bsxhzz1bkMoKNKz0Zy5QTSSmO2G7S7as0k
	GYSX3f2SiyErTFPs8uT17ioO+NnDGVkOEmUkicive6IRC1dIALDQf7uz904WH+Vb
	jFVTO5wAgbmbJo66rDh0YCu7M7GZ3laHgO4owUJymsEpLN4YWgMe3mL9bdNkgfbS
	aB6jisdNOyAYQOBZlmSoP3vg5CliZL0Gs4jV3gef1jTG2jtSy/YqD8eqqt2wmt7G
	Ng+0Kg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bp9hj3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 08:17:56 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e0558afebeso852989b3a.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 00:17:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796977075; x=1797581875; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NkDHvt+wDVg9TPrY5g/6DQguVLzJ9Kc/Z53P+BlKSsg=;
        b=bILSYGMse+dDQjoJOfzG6OQMwZsel0Oo1F7b1XNznuGAb2BKN1cbXz07iH+/XhFsPO
         0dqaqWL1fdWRz0vWJj7Ywr3Ct8OQ0hahbuehstNNgs/G0TYm1I1pFLnl6sL6mgoRsmMc
         dqMCppAN4LuSKhSWaLJ1qasTEPItA0FUIYAhYLCZTSD5QRO1A3VIxUOhFPkKGqMiFOK4
         Y+ZBEUvIIcVfmcCaA1hZcarEfpn/M8y5DPk2Xk+gR887K5f+Ame6u1bP1jC7xCdrUqKI
         bmreP8NsplWVUSQEHUr/YXGnhEE4Hc+O/L4+9Uw9n7OgAbVJSDHDOy8lf5vaSLdEXCp/
         vAsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977075; x=1797581875;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NkDHvt+wDVg9TPrY5g/6DQguVLzJ9Kc/Z53P+BlKSsg=;
        b=y1sV8Q1jL3w5otIZ9EiE4usbEoE+h3BTI4yyfaMAm5anasMxh+u3uw5MqcK6hc8lKR
         EIA09K0/2/R8lN3daUgAIwwmMoTAYljQ9vWvHiEHP0pkzwTkGaP6fCojLIDOdhgU4rjR
         iIy/Lf3z++PPrU7kF4EOhrvnwoZDu0CQ+ioPbW+heNYgCPksOokoxGWydqTre6Ck193V
         ED7mazh1NnP/cRRHJT91hd3TwVZ1vrEXhN6IfU61eYnIctzYOH37ZbvrdoE8V0mMA2+Z
         CurkAKCT9pG6rIAOJnVoiVWbb8EhZL84OOWFPYIg4eV6xdPZWrHfvFFWLqEkuKQ3e1PR
         /0eQ==
X-Gm-Message-State: AB4q+uHGcRGbqCLetnwxZS6tgVQv2DblA4EfVjbL9iKtNPGu/+YHazf7
	Khhpc09G+rhqGC/sxdX+mKDM1GXh6B8A78rI7iLkEHGiu1con/OMkTP0Mus0RmU9Zu28Rg2L8BY
	yeeIJwOCLoqSiIE83Es6V6nvPaQJjOiwn6S4FO7s7R0HW5BLlrpJn50MY02z+FFlip5Pf
X-Gm-Gg: AZFdTZeLa4vCSxeK6QhimSIj6cBk6GTWAFLs+pzlvGiQIOBpn7S5+T/f7IRhPPpZYrV
	Lhuj+hYfJXIkI0Qy9wewrdpDJzdChrxVX76DNjYCd0UxLlMhtyEkMl4Hmb+ZLV89K60/1lVdWpO
	5K1GWXZSIldQE2Vch8P02G3ECywXDYCVSCcXV1JtW8Wxfhcj/93+8kZtCk1eu3yDn7Z+iSN66Ne
	Kf2jFtIsOM1+i4qK8AsxUVxmP7vJFfb6hixXL0w1RlrNv93eomOpjgPt/kMyb4kFWB8mOhSnFWo
	7VKJ+p/eozmIYCiwUWvTcYEKxDuCIgo5t+81ctYytGgXwPUPaL5BGlcmcALrhncEcwlAFYxRfhn
	R66X5Pec+MHfmq24u2p/EzMbUJb9qn+s0iBIBk4Pjbp+ii0AYkVCeYsQndDCcY3OjPK7b777UF5
	RruCqfYDmIGnsn4h9gWgEDoqghQYFGUAHbE5xscH4o88+bCLtfok7MZWQ8Lbo9idJG6w==
X-Received: by 2002:a05:6a00:1daa:b0:8e2:5976:3e47 with SMTP id d2e1a72fcca58-8e7c78c7daamr1933752b3a.11.1796977075439;
        Fri, 11 Dec 2026 00:17:55 -0800 (PST)
X-Received: by 2002:a05:6a00:1daa:b0:8e2:5976:3e47 with SMTP id d2e1a72fcca58-8e7c78c7daamr1933734b3a.11.1796977074978;
        Fri, 11 Dec 2026 00:17:54 -0800 (PST)
Received: from [10.79.116.36] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e87b551becsm556339b3a.48.2026.12.11.00.17.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:17:54 -0800 (PST)
Message-ID: <0daae75a-d662-4d9d-8c04-9e16044b859c@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 13:47:49 +0530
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
Subject: Re: [PATCH] dt-bindings: crypto: qcom-qce: document the Seca crypto
 engine
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261209-seca-qce-v1-1-54d51b39df7c@oss.qualcomm.com>
Content-Language: en-US
From: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
In-Reply-To: <20261209-seca-qce-v1-1-54d51b39df7c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzMiBTYWx0ZWRfX5LsQFT3odKSN
 M9LBte7Ph0qvHdhbxGCdsSEjh6GobFo2Hk4NrbAJarKfY6+7U4gHSHqIZrAX/yzL7p071UZvYe8
 84ErLaqshulr8HoRUKimhKakhr1YXC4=
X-Proofpoint-GUID: WuGjuYesBmxlKUg8mM83-j8bHz_Rsjag
X-Proofpoint-ORIG-GUID: WuGjuYesBmxlKUg8mM83-j8bHz_Rsjag
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bb1b4 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=YieGK-6WMtHxuM8UpQkA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzMiBTYWx0ZWRfXwG+H6tN/jcm2
 PTl2n2+iv7ozqTt+lFBgPmqA80B8qShrBzG2XHLTiDslHfkSLMXkodnOBNHYiwEiR+WXt7JbGtK
 0DFCXpCeNypkA7QFgxkgRMyWjv9szZfsSivNtEN0csdgm5dSkPRoFfk7tBIjYqjpufmYvFLhjWn
 xgYCaqk402DbLVfNCSLQ8/dH8FzoPNfWQamHtU+xVYHk4vWsLLSN6qPqKP2beNWuRJSd6nH+N2r
 RqJ8dpfZlei8qypu/4MSBZr9twtsw7qYhjWChPtmu3dD+EGSu+0xe9TS6kuW719JqweHM4D2nlm
 /m9OoPYbK2pqJkL1pE/JrUSLyVLPqMb48MvmTFrDwLKv3gjh0XkyE5iP/gt5CE0J7xp0pLJomK1
 IsRa9h4MKqUd+aeN9ObmcyLOPvjYVYG9vGXraLrIHNMs0hMWCyZH+JOIq/Bm4FGf9O1b3eWiDBn
 3NVIDXXTIxconmf1Zvw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110032

On 12/9/2026 10:15 PM, Bartosz Golaszewski wrote:
> Document the crypto engine on the Qualcomm Seca platform.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/crypto/qcom-qce.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/Documentation/devicetree/bindings/crypto/qcom-qce.yaml b/Documentation/devicetree/bindings/crypto/qcom-qce.yaml
> index 5a653757ee752b004d1c9778e512b74ece469f36..f0aa9612895a02c98da5bcac1faa97ca5aa389e7 100644
> --- a/Documentation/devicetree/bindings/crypto/qcom-qce.yaml
> +++ b/Documentation/devicetree/bindings/crypto/qcom-qce.yaml
> @@ -54,6 +54,7 @@ properties:
>                - qcom,qcs8300-qce
>                - qcom,sa8775p-qce
>                - qcom,sc7280-qce
> +              - qcom,seca-qce
>                - qcom,shikra-qce
>                - qcom,sm6350-qce
>                - qcom,sm8250-qce
> 
> ---
> base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
> change-id: 20261209-seca-qce-40fa9a482078
> 
> Best regards,

Reviewed-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
