Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435203;
	b=BDkdwgDuuVZVibGZiVXv0cB9tWvt/OhoiHQff6L28rR6M+V/fBRbtGWfDEyu/OgxrWQX
	 D0ivb73k45edexxo0TZxhGPmSGjAozTQKPIAkC0rWLePSZb7E4b4Do/YxwcsL0dLT74jL
	 RiXftRW3lpzMf8p7O8bPYvuCKz0xQc8QO2LWGB+5MgtewPu2Tqq3xI5XKlqWN4ekHZt0H
	 HSwakwUfiikaqieXdo6uGUgmR3HCsiVUVRNssxs3zTcKYUhL1EqIQcUsLZ8hrPWiD+fBg
	 LMQWP+XE/rlzGNf9kkZvKz709lPv26eHgNzEGe8f4U5CCKkWSRTcqnoOGS6lHaCfMog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435203;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=udvOPXFmdvZOivzVO80ivvBdltifN3mSetdfj8Cdo/g=;
	b=kmCIxpBCjlnD8QdjlCdlMvpMJMIRephrZVQdHWcDNX1HzkMJfbgSwN8oxavk3nWbqZCj
	 /NBkQ3sK9surTg1GmcVAd7ZsndswgJiTU814k3b+QT+VGYeF5GvAfNO0NzYaDBRBRzEmJ
	 phlkWvxi0CRsboo9kVMON9it+Jm10w9chy9pS7tBf1MXzwCVHtHeDWoyje5S2liVL+RGr
	 RHvS1imVKbnxn/Vl/by9uq+0BSSw5DZ0Lnfmu96WYkBFtXuiEORjIGXznNNyP2wqTXuJP
	 aiJHIvGpn3jU4l4gWa4g/ebeZSyB5Qawy3WyfPdYC585O5Qp1pFWUlw9He+6qw8gYHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="N/VSXLOz";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LgtbiDBb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 977E2606A32D
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 15:33:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 977E2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N/VSXLOz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LgtbiDBb
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb5lj3380507
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 15:33:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	udvOPXFmdvZOivzVO80ivvBdltifN3mSetdfj8Cdo/g=; b=N/VSXLOzLluEN1Kc
	r5azZJj+GYCQFRt6+bKlRv6GRGtv5s6kUdHz46bPMEn2B7aETE1Va3kA78qNwoO0
	4v4LoYyLlT+KagGN0CGo2QxpjYS7/257LtC/Owmn8CfZd6/Zm5mPrf88l+gnPBnH
	TN2lvVr9LJmm4u7C1YWT7mcWy6i+XqeJr52OB54BRciTBYGb1/xiHRgYjY6/QtK0
	wNechMW46DKrysjK1R+JCxoSpiH+km6tgyqyLehCGp4919+oLj2qw3g3ijeyJs4j
	z1D+dTtNGIBBbCOHhuFhEVhoG20ISmkfXIMnUP1PwllaOh78K8W/MKYqHRQ+lrxn
	M8377w==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9a9sfe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 15:33:21 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7db0636d859so124400137.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:33:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797435199; x=1798039999; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=udvOPXFmdvZOivzVO80ivvBdltifN3mSetdfj8Cdo/g=;
        b=LgtbiDBbYWnvTOohVnp+1AhJsCo0kXDuMdrXqhAhblM9F5TUnQUwszzZ46/DIbKxcj
         CruYOo/Gb1mJ7vJoQAxEpa5CWOjOMn1HyT7OdEV/QeYgaifpQbmaU5CJ3/L/cJwWDZEI
         oKttlbzTcJ0rh3GwSGySIZLn6NpCG0URm79j0AvbQql30W4AxmyIpYvLqYUu5cPEo0J1
         lnRtrQ2SGTwXUs3fRtHxqB6l0ZD8g+qdWxcnUqv1oICWYS759ADEraYhuyiPzkJFYeMw
         Q4y+ipr+qCfzZOzm0PWYjU+51rwN8a9IaG4zvk9ecu8Egql0ovTWgHHUMYaotnHJ7c1f
         EsOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435199; x=1798039999;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=udvOPXFmdvZOivzVO80ivvBdltifN3mSetdfj8Cdo/g=;
        b=R4ibbOl2jxdHOGJ0MgJX+1cQYFh+SlnnuAH3jGcbNPiTkbo4OrmGeFANJeI30PNaKm
         Cbm6YEVD3GhjZgIuZUQieqSjKQUaTTCiIFGuRbKJ3diQf4Ebcx2OZcFZSSE/gKLovQjk
         FFATSoA6CN1mRMGAMT7BnuoUqCPfgpiupqPCUMGyeeniC8okpvqfohWME4K8QKEPVcDh
         8z2IryCoObtwLAUKD7a4d+O/b3JRf7DijdcXD/zfZ0QWNNg7wmaV15J6yvlKL2JNwxpx
         EPy9qihV1giK1Dw/0ehH5G6Q3eJ7FhdQotKUF4BjfR9I84IhY1AxAwfQfd/89DA9t1Q3
         2meg==
X-Gm-Message-State: AB4q+uE6q2vwrZNBZjAD6C5fFxN8OKcye1qm+jr5wJsxt8JOzVrYxuzu
	XYoLrbMLa4fRyK6+h/SumaXGCBid1dJD7VhqmfgCXy68uTx99zASHCT/eXv/ReJgAeK5fWL2iLk
	892W2gsz4XcSvbJDvQrn8rHAYNefsi1G/qy/d/xLse3VSfWFWneMaxF7tdEA43mOAYFo2
X-Gm-Gg: AZFdTZcL+yXbIE+vCqlMjQAR0W2kdI2TC9Fl6/pb4x0nXvTK8FOUgKVai57ulCl3YX6
	ta0p4IR6rCIRpYct6wQSKkcLFvekKP9FV5unAVDS4bX3IiC2y8mfTMTfSM7/v65EVvyHunpLYkO
	H0cyHSwgR+EB9su+YUyk07s8gv69TKnmSeEew2VptoqxZ1TdJP66XSB7QtzHAsAEhcvsmHJWAfO
	YQr40iPfKUIPWbCJPyZcrhxINaAX2Wma/KqZp/QVlg0FE93E4+3YJAYSEszIFgeZZe6qEuKlQSd
	uB6LK+jfQzLpKNMYQaxeHHg5+xD6G4SsmS5c3s+lZFRm6AwhyY2FeAQfpXoc4hmcWzKgudWyqq1
	04YknA9dDHG8dwRuEkLPfIlX3eqCl/PsYtsd2v73m/IAYxUPh1UE9zHgZX2onu9TLQq0UTuWSvG
	ExMZCxiw==
X-Received: by 2002:a05:6122:860d:b0:5f0:4d5a:2e67 with SMTP id 71dfb90a1353d-5f1ab6e54acmr1960584e0c.5.1797435199323;
        Wed, 16 Dec 2026 07:33:19 -0800 (PST)
X-Received: by 2002:a05:6122:860d:b0:5f0:4d5a:2e67 with SMTP id 71dfb90a1353d-5f1ab6e54acmr1960537e0c.5.1797435198756;
        Wed, 16 Dec 2026 07:33:18 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed2c26sm88878666b.64.2026.12.16.07.33.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 07:33:17 -0800 (PST)
Message-ID: <f187d525-b1bb-45b9-8e67-f698f193d93a@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 16:33:16 +0100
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
Subject: Re: [PATCH v2] arm64: dts: qcom: mahua-qcb: Enable UFS
To: Pradeep Pragallapati <pradeep.pragallapati@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        nitin.rawat@oss.qualcomm.com
References: <20261130-mahua-qcb-ufs-changes-v2-1-35d6b0650d23@oss.qualcomm.com>
 <d90dbf38-421c-4b36-8fe7-bda138a1488a@oss.qualcomm.com>
 <d6a52b39-e03c-41c5-af1b-bc252a560b4e@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <d6a52b39-e03c-41c5-af1b-bc252a560b4e@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b22af41 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=5E7zKe9rIpU9fvZd1AQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-ORIG-GUID: KZvl60PtSjAGFmdZK4VwbkjuIHr2WQ1U
X-Proofpoint-GUID: KZvl60PtSjAGFmdZK4VwbkjuIHr2WQ1U
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MSBTYWx0ZWRfX7vW6F9BxZv2Z
 Z+SoqcKj2wTTTybSxiJQ74lIRtL9RfiPDkcEZx3TU7qs/g0PLqkQ6OvWLeDZHDVN5N/OTrpOd8A
 v7LhMeImC+CnAO7tigC93BI2Xl8alF4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MSBTYWx0ZWRfX8mrXcoBCNm8K
 s62o/hCeZ1ZUfXNFgxiBFix7dtY6K8QiJ7XUkoKaa4oIrAKGmvP5ZCAsQDpVe0RV85AXGBHuLEW
 4+hwn/Iq03v/tC414jXx5DoHDz/UXBxWgpDMG/9fnkiotov5e5WyYfLbKV9GsREFiq89SYeaNdJ
 apKbwTif4Caf8WoPGMlL81anYXVlkZDo/2kMsM6p/BJBermyfE7dxh3pAhS9c5d14kSumbgJoyw
 j3m4Tvf0huxse0k9ZLSnXRWQ6yk/vQ8JGjLzlqQ3PJJipwcZnwU78vAj4RFTnH4YToRFAxENMPl
 ZC0zuJ7jYYET1fWuuHNluIqYH7Zao+NQ8bQ7cCm3voROTYiEAMQCYkylgXfGo98LLD/ZBTZ4iMp
 jnRpZABkVbis1mQU4I+GeONarTXyT601qJjOXHBMkrCRH/5B6E0lGrCGwuiGbS7Z19PK5WK3FZk
 csqJTWPP7xfS2AzO3NQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160061

On 12/3/26 2:55 PM, Pradeep Pragallapati wrote:
> 
> 
> On 12/2/2026 8:03 PM, Konrad Dybcio wrote:
>> On 11/30/26 3:11 PM, Pradeep P V K wrote:
>>> Mahua reuses the Glymur UFS configuration without any changes.
>>> Move the UFS controller and UFS PHY nodes from glymur-qcb.dts to
>>> glymur-qcb.dtsi so they can be shared by both Glymur and Mahua QCB
>>> platforms. Also update the UFS PHY handle for the symbol clocks in
>>> the GCC node.
>>>
>>> Signed-off-by: Pradeep P V K <pradeep.pragallapati@oss.qualcomm.com>
>>> ---
>>
>> [...]
>>
>>> +&ufs_mem_hc {
>>> +	reset-gpios = <&tlmm 250 GPIO_ACTIVE_LOW>;
>>> +
>>> +	vcc-supply = <&vreg_l17b0>;
>>> +	vcc-max-microamp = <1200000>;
>>> +	vccq-supply = <&vreg_l12b0>;
>>> +	vccq-max-microamp = <1200000>;
>>> +
>>> +	status = "okay";
>>> +};
>>> +
>>> +&ufs_mem_phy {
>>> +	vdda-phy-supply = <&vreg_l1c1>;
>>> +	vdda-pll-supply = <&vreg_l4f1>;
>>
>> Please move the supply assignments to glymur-cob.dtsi (I think the
>> microamp values belong there too)
> 
> Sure, I’ll move the PHY supply assignments to glymur-cob.dtsi.
> Regarding the microamp values, are you referring to the host controller? If so, 
> moving the microamp entries to glymur-cob.dtsi while retaining the corresponding
> supply assignments in glymur-qcb.dtsi wouldn't make the configuration less readable?

Hmm, I'm a little torn on this. On one hand these regulators
go out to an external (UFS) chip, but on the other hand they
are the only ones that can be used for this purpose. I think
it's fine if we just put it in glymur-cob then, worst case it
remains disabled.

Do you think that's reasonable?

Konrad
