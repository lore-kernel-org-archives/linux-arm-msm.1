Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908554;
	b=UyjUTrzjZ5OEMhZdx/V+FLHG/OqLt5kGO6EoJUE/JBp8d3ipBOAx3+Vwt0hR6MUDLjYz
	 yC94fHfkL5i2lCCJv8fdC8hCgyiWeK9SvCPkcr7OE4qwCNfJa8w01dQxNsb8y6+zH6I0W
	 u+sYET8w4sNXOWqz5a82InEpzgnazS8vkRiTYcFPH4M9YcTuMGs9rTpnajK/qB/ij7BjH
	 3okXi/0e9HjfU+BIKyoAT9xgzeWm36CcFpL0NNYzIIyCEk8e0RkZCcks80xhbHFVflpJ2
	 ee+aPUJGwEbRL8g8gePKX746dotMIsWDR7AciwpkMwT9SaxUQ2eos+slDPX/gch4n8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908554;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DrdKc8sG+pRn1ZoMkejKfBR+qO/dyW1iVU9vIlkFzew=;
	b=xAmS2Z9QzD/EwrcbyCRdcMyQEh1wf7+Cpu6u6JSAGR7k5jBJcQ4JGbnXGWEx3O6+Ps9k
	 g3/Prp+2qgJcvlUqSY5yhrWkBf/wM2qRxLsTWA/3ENlkpy6rFHngqotpAfayhub/QShW8
	 Iniye84LG8ZqVUbbfgWuvCNSObJa9xfOlzOkLRCsmmOve6XBqRaVMxzrR3/ehsQN/ZXy4
	 J2V1rU31csWfz8ogdTTY6mhxZLFp6JtiTkL5O6+HrF8IW5j4TU3lH4yvpNHEaarNsTdwW
	 lirm6YMZQz/47qXOaSb7ZB5TopNEaDzncCNfFDBuCt0SyBdzMIcmijYPAPkeNJ5LTzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DBaMmGt1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YkY7zoMa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80934606A325
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:15:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80934606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DBaMmGt1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YkY7zoMa
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAJOg32667847
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:15:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DrdKc8sG+pRn1ZoMkejKfBR+qO/dyW1iVU9vIlkFzew=; b=DBaMmGt1VAeUa4ny
	q/+KCKAETL2Phbxm3POhKBUDrGW1I9vA0JAyZtc/9bFKUqzmlB8NKK9oWXSu7yuK
	vBEstrH/K+l3zEPryhhK5CxrwruCKrBozX8Fg6yWJcSxCYV2mgp34KKtNnvCyamu
	fhFe7vNZQQJNS0AOiip8vqSnrQ9vfDk+zzMVuhgSnXqbVEatBdF7pDmvT1l8XVbW
	Wp4cXrbqSH0dbFpLWwNHKmBTm1ReZYNPAbJMm7jazrJcPT+yZ0Dgs2tt+r+ycONg
	tR5/g1MUAC+Jqi0/wCeQrmAMEp9z1DJITuyPSROErwIq07OG+BQ0EcJ3srvONh8b
	WkMUXQ==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s0kjs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:15:53 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-990758837bdso27611241.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 05:15:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796908553; x=1797513353; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DrdKc8sG+pRn1ZoMkejKfBR+qO/dyW1iVU9vIlkFzew=;
        b=YkY7zoMaJ5CCGnXeJ6doLaEco68WcvgnSFfIjhKI3bjl2XKxcq1gCaL4TfNaP1i95W
         NBP2aNcr/x3wwgFRKYT9zyNCQoBfh9BblpMy6tjI8tBaMkpkMBia+1wU6yk+hMLllva9
         p3KJUwcQyfgRVX1PhbHedqGrRcV6U78uODL/V/qByfj5lfP3VGiqtezoJyXwWdZ0v4ek
         vsMFLdIWV1FQ26uUfRqApgPN9V8MphuS61Ae5U5y0LOsSE6B43AdP0pjNzzpxQ5qeHN5
         ADAwV9d/psrStdB/J3jMGYwG6P0RCJKxue6lQ2MQll3w1NxwAhbpf+a2W5Blat/0jCIx
         Mbhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908553; x=1797513353;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DrdKc8sG+pRn1ZoMkejKfBR+qO/dyW1iVU9vIlkFzew=;
        b=wRTOOdtd3300GXjIKZT6JSSO4n+UoM6kIx1FRRMDKyyXPDjssFt1RcrdTYvdRMAdtj
         ZyA4PuMyVhAjFLGbJoYVk3waCgd8khBsOGIIjIqlMdxBPaSlD106w0ENFzjwC2NFQLm+
         2NYLinROOuEJLu59tuv2/1yVG6HaEg0209YczG7pniEuJZngAkS4VDZwnqnd444L+sGF
         DECj/Y0olHl64HMS0DgDmEjbHygJwsJl2RbJ0KVTV+jS5p/T8izPWCWVCTXFCfEIH65z
         wylxkbtrJ5kmL8GHv+72R5N1aJdxA+88scQhUgo6/xzg7NgGp+97Fn0Nyy76DXNWA4Mm
         4VlA==
X-Forwarded-Encrypted: i=1; AL+hErH6caPH0KynjIwb6Di18Xi9PDWhJlPI6o/UvAjvAj1UK3JOr4irj+IB+NnnxwzgZnKEPZs49rPicDmX+RD1@vger.kernel.org
X-Gm-Message-State: AB4q+uHakBUbb5xyDRBQKifGBjl7FLMnvfgYiyynkd0p/ZyxKbudp+/s
	ZwqK2djkt046EOyvY7prnzvdDz8JDhFL3lo7VA9lhThQb9G0TGuNKPzsohxSa3lRGypEZoThqER
	CXIiof0mmwIGSbCkuoQ8m+nW80HpclIXtf1PJnupjbVL7LbL4Ft3XL4j4wwfmo9/visOF
X-Gm-Gg: AZFdTZdINSh6vjHQk3sxcGZSDsFaNXmPd/Phyn+y5WfVtKVJD8EiOfdG+fUATDVrHPG
	jubo17jJmAKuIjmnv7zeyDo/yWASfz4PHpsMc7Zg28hHP4/sIUfmHDC1jUIch/UaCxDIaNteMCV
	IDzRYfiQd2je6Fk0/JINelo3QTA98gcalDSZV8AgJSKFqU3dfVO+h40tdVHRApttDqmQ4CFcQv1
	cJMkZTbyBOpRXvcbiZTEdB5Y5vZg9RXPw5rAmJJocM01SiSxuv1x65tLOWWAV5kBSNimsFhYeZP
	m8tljJEAXIl2rfc0CAyJIpN5mBXydUUhrh43axccNqgLwp9GfvMeTsC7UFoVoauF9ibnUIVa1as
	iM40qh+VTtYklby+xBNapTlvk4wLPSAZQUHdYNe4UwJp9JnWgyAZDovbO46R1EJqMcO/vuEQ=
X-Received: by 2002:a05:6122:266b:b0:5f0:3828:11f with SMTP id 71dfb90a1353d-5f05660df78mr2653040e0c.2.1796908552699;
        Thu, 10 Dec 2026 05:15:52 -0800 (PST)
X-Received: by 2002:a05:6122:266b:b0:5f0:3828:11f with SMTP id 71dfb90a1353d-5f05660df78mr2652999e0c.2.1796908552160;
        Thu, 10 Dec 2026 05:15:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c8dfbfsm187541766b.74.2026.12.10.05.15.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 05:15:51 -0800 (PST)
Message-ID: <7afbc9c9-6964-4987-a4a3-d8c34b0599c5@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 14:15:49 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: sm8250-xiaomi-elish: add BT
 swctrl-gpios to qca6390 PMU
To: me@dawidwrobel.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Jianhua Lu <lujianhua000@gmail.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261210-sm8250-xiaomi-elish-pmu-swctrl-v1-1-09645897922e@dawidwrobel.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-sm8250-xiaomi-elish-pmu-swctrl-v1-1-09645897922e@dawidwrobel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1MiBTYWx0ZWRfXw62xYVT1a+Qh
 yEdH/Me96nRCJznTQ+2avQtvj0vvTxaA0xVsK/5zDJTlrYGw4WR6OhE0xNBkpEg5VRNroPwV4zN
 Anvd3F/Jzqq8lfrKKxAVPmitsX07UtLW1UE7eOFFbrFh5i08gDjIVMdTdoGKQe2TGviDhaBuGJx
 eTIsy+cvRyiYBrbLJk7nUyzT1fX4E21+SwvecSq1UO/Jqx8841hNwZlQn0m4HWCXuX57qTjTmcT
 Q0uA2wcFX/32YD+k3iItbYRypv8c7Y9+nqnQ1ypEFzE3785Nj6KMrTRzsDuRBg6ZHqpj8IWVG64
 uOvUiHTb6UZ84dAdPIaKb4bKJ9b/m9faTsIWvuyaA34oLDzGqhErfCWQ27C6PeQ4TpAZVrkL4SW
 iWOaC2XLXlKvZuZvacINyJjQ8eKujq2yoidsDKowO2X+RMU+9Et0cOES/5erp1Ixhl4ziw3OaTw
 opk5Y5W+KSDzZkkk3lw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1MiBTYWx0ZWRfX9bFt+bpThGk5
 JG2wWn+jKGTZogngOfFw2oU0qoc7K1//chCXqg5D9b/cEWamvMG/26MiaE9JUKncqFqHIJ7CftR
 LP7aDsp+mjE2pmlzKOhgQn423pzH9MI=
X-Proofpoint-ORIG-GUID: 66l8UEIu_iqP5ZEiiYVFncwc1KoVIdym
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1aa609 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=br21HGidAAAA:8 a=EUspDBNiAAAA:8 a=0SEgsm-Y3Fq4g8QQ6cIA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=TOPH6uDL9cOC6tEoww4z:22 a=rq5_1Q1BYlbxkLLkNd_B:22
X-Proofpoint-GUID: 66l8UEIu_iqP5ZEiiYVFncwc1KoVIdym
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100052

On 12/10/26 2:11 PM, Dawid Wróbel via B4 Relay wrote:
> From: Dawid Wróbel <me@dawidwrobel.com>
> 
> Add the swctrl GPIO used by the qca6390 power management unit, following
> the vendor device tree.
> 
> Signed-off-by: Dawid Wróbel <me@dawidwrobel.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
