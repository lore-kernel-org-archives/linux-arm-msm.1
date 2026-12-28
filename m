Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455004;
	b=w3BZRPYG1os9pJO4wUirm9yvNF0Y2qjpKiJUXV2RbyM+hTwnbaeu7YWqRgXK4dqRmqzK
	 THpudw3i458ZNseZRxEccpF1ep2QMnfJ85MN9SgUAfk6rgWYR6PdHq4u5Q+tJpb4bZD3H
	 lEPIF6voe4c65TepehlntTK0xJKqknqXiWfBLfy4Kxje/J9oIuuUNXTGJ9ANXdPC3jY+7
	 WH5NXi8eMEOF9N2fB4T0Id3MuNvXkYlKmWiP+vBHpaoaeRbfhIVB0WYTVLq2QAzVeN+/m
	 EE441pNK/5+5llpyp4F8dW/No/JgEbn1vPyGcNtAUgrRu8f0kQlR17thqoE1jttI31Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455004;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Or4jFxsJBmAYSbtkud+ZMYrucANn3NRxRvj+QkydKJg=;
	b=L9XY8MPPFoeoeN7isf8X7a8UoBCohIfdJm01JWehaw2SsSdFnsR9wAr0WKpmcCF2J3yZ
	 MS67SjqfGX+qyg5ZvNYQwcXTJW2BzrlVIZW5qmEr3zWYz9DTYzKoIzPnNj/YmA+Adwjm4
	 hR/NXocvYhh7Pxx9U04YScmnj4GCFsm92q3n1eX8va6lkkXNgGI5XlSCmygGdRSGo6AZU
	 M62M9T3g13I341X2ELJifvK3lFZP4VlbwV2DDn8Hk4dEyidDJzi55TaJr5IsyLKH7/UNe
	 9zVsXIFp0nM5Jwllo5bEt3zoohKn4RWW9PTzKm8m29WJUarlCEYZqiDBAj84qty0S5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K9TMOqkF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CoILMKze;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77039606A683
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 10:50:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77039606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K9TMOqkF;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CoILMKze
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7p3cA1376259
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 10:50:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Or4jFxsJBmAYSbtkud+ZMYrucANn3NRxRvj+QkydKJg=; b=K9TMOqkFbKNRHNUg
	dX17pEkKo411rZf4sxBHsPc+x1dmPaWE3CK5AjYcyMl5GZwMaIHmyMq2OkBtIkrL
	68Z4ZjqRwaXeGPTpjqvMgpPXGyvU+5OzpoExSUuU4Fys52syOWrM7AC2yOXQthUd
	zbNFWPUrmUkN+d8jdmiKtro5b6Af5El/8ZgueTvf/ImHB2qGmaINEPEcYIvkSR5X
	L4oTnoe97/MHE6vHlGwjClmXyl+OtwNCqaKPaYyy0DdhCCyJo3b1LLc1OBb7eb90
	HAKKrSfkniaFMa4JBv3sdg+YngoHDhuv3yXFcIcfEtlmYvd1WXcFT6pj4nrcARYc
	iHqfAQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6bfmucs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 10:50:03 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f76729f505so54456185ad.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 02:50:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798455003; x=1799059803; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Or4jFxsJBmAYSbtkud+ZMYrucANn3NRxRvj+QkydKJg=;
        b=CoILMKzeLcw7HtkGZRVivMoJies1xzqSeNGDDYT8DRWyw+5amZsjFWo/eaYfo9Kyzv
         1MqKVlDcvZpIi79SzBxt6LPluyEiLhwq0j3t1ByUs0JhN/L65aCrIDj8qYIoTbidRicx
         BOTZ4cVrwxHPwVAMV30wKeq6R2LuzNZ7AjrMeE2kxIlbTB33Uw4dhRsKPLd4/Nzi/VdQ
         c9myRr9UGzKKwQm6cxF+7uJgZiRU2wMv4JLynkKg4/Ybu2UM/D5/zZuE4+6Jtk3jRxuz
         SY2MQp/iDabA0CgspXiDNxFJoIHzvzdBJGLlL1iukAGb3dV94qoh17UE6KllIEQcE+it
         NhSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455003; x=1799059803;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Or4jFxsJBmAYSbtkud+ZMYrucANn3NRxRvj+QkydKJg=;
        b=x8uaokYY53vCtxFChM1rbsUEkwZpCHbwGxsW7MskBWLM0zBcSVuirXqD4n+Tab52+O
         lzJDwgtMkM8GGtbRegTPEvMTG7Oomp1x/adEqqO4lfNaNB4GiE5/MK0mF41tbS5b1tKa
         lbh5qW5XLk6uiDfluz7ghwqa+XTAadmwyDA9ygLbkaVB5e/9ywePnIq1r+inEkNc6yt6
         PghZ6wQRsTAP3xGis1TA96cSO6YnSw436IxNpkpwmQScN3SvdS+jZ4puszbz0IQMIezl
         yoLDRoYW5Q5BMpGGC5tfsp2elRIo7WAp8hZ1xO84Sd+FwiPLHV4QLiKZU7Gz7re3uoq1
         9IYw==
X-Gm-Message-State: AB4q+uG/S6PiI+hlcSraqZ2I3T7GHculrXwBhqi/Oz12tCznuoiDSsjY
	WbPOcV6nHMS97PzPcU6syAsKeSxxfeJ4oSo0uFdRu5hE3/2nj0Q72dKOV3L776WGvlQUipVYB1U
	HMReK6+DDOZkCPLV275mTfXzYCIK1zICcpO1TaKKDCpoEifYjkFqvMKS5rdXVl+FWogIB
X-Gm-Gg: AZFdTZfqBh4yW6bRhMpycCwdHuiYW2afZRbwuLgJVOjXFOcXghP/cf6Hzy5cB6yLogC
	hF86k+BgE12AwoqAyYojKFSqyVMEKJ+IjlRKGDcEsjmsbiiqZXg0JfSK5Bj/cgdVPCZ4a6HgniG
	vNEVrE0URATTXobOYq3ZcjI738LTPVHqf3eI6pH+wXGLCpE3xe879tBj8V0V9mhtN1K5jwetX8O
	LdRe8Crg8Npmk81sXGTxFfAgB73KZDITgcJ8j9lL6vFEt2BGiSS+wqktfIpnuhmYNG+ijPSCkeZ
	I9tjY4Uny2MwQoPt5CIVo7/npfomo2jgmltsPP3s5/Xju/i6PjincRxL3vke5A5YXGdiEHJ9BgO
	ZX26W/MZpKJFyeHfBNJWiGS9FUPs1gXQYWe0yHS7r6dzH+TDQ2+q/DR2Pbi7YLqXraxPfI4nWOQ
	aN1QEL+Nc=
X-Received: by 2002:a17:902:cec1:b0:2f7:15f9:39ea with SMTP id d9443c01a7336-2f7722fcd6emr176646385ad.24.1798455002946;
        Mon, 28 Dec 2026 02:50:02 -0800 (PST)
X-Received: by 2002:a17:902:cec1:b0:2f7:15f9:39ea with SMTP id d9443c01a7336-2f7722fcd6emr176646175ad.24.1798455002469;
        Mon, 28 Dec 2026 02:50:02 -0800 (PST)
Received: from [10.219.2.72] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f720de1eb5sm168412895ad.40.2026.12.28.02.49.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 02:50:02 -0800 (PST)
Message-ID: <50ee76f8-76a2-4a5f-898f-438cea2aada1@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 16:19:57 +0530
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
Subject: Re: [PATCH v2 2/3] pinctrl: qcom: Add qcs615 lpass lpi pinctrl driver
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261117075100.272535-1-karthik.s@oss.qualcomm.com>
 <20261117075100.272535-3-karthik.s@oss.qualcomm.com>
 <46e7b998-ffad-4401-b90b-862b05dd668d@kernel.org>
Content-Language: en-US
From: Karthik S <karthik.s@oss.qualcomm.com>
In-Reply-To: <46e7b998-ffad-4401-b90b-862b05dd668d@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MSBTYWx0ZWRfXz+P7UqTP51iG
 iuKAYGXYVTdMhxT/B6PAeO8L6agSmt47aOqkc4gA/iaxWekRH8Rg+gBMP/m4wPKC89UihAD0e2h
 T45YdAtd52YtuPMiWCZSqtfUnNl38c1fiLwRkjV41tynzHbmeILkU28sjhXWJgmz6qLTRDxHa5z
 NSkgQcQcwxUvkm0ycHQwxN/CT3oypn/3YRYYJlFYRak5eVnGkxBZtq05wUKUC/9V6aLnNk8BDDd
 PlIAvwv8kH/3Gmu85V0zA/n3q9LlJz/iLHliRCc1ho1eGBiuiTnjShf6bledrY7Zu5SvTOoVAea
 wtAlkxKq/VYcVtMUHq6KLz/rwmXjUem/6q9YaGMTv6Q55jWv8jyOwiCx89NomEmtx1zQRFMYZuU
 qNZXro222c7PZRf3zFm3088hfy0DNTkgg9JcQtYoJ1Y9Zoe4k++ciuO7+MDzlPPb1mSIE6g+x2f
 KMjCNKLYJe1jpjpp89A==
X-Authority-Analysis: v=2.4 cv=YYUodARf c=1 sm=1 tr=0 ts=6b323edb cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=b6kyUEhZgIY0Ic9KEfIA:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: kTpXxRiN4NM5_cL_ZE9VvwecYmSjvrbY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MSBTYWx0ZWRfX0/IG9damMIt5
 0bgoUe9ppqV09nd6mMIXmBu4722NRBVs6O+j6kHetlTQBdzZqhs44hhviBFM4DHQkRXydgfrX59
 MtjhMW0J2iQfrJ+fewc+tc2pS4r14fc=
X-Proofpoint-ORIG-GUID: kTpXxRiN4NM5_cL_ZE9VvwecYmSjvrbY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 adultscore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280041



On 11/17/2026 3:44 PM, Krzysztof Kozlowski wrote:
>> diff --git a/drivers/pinctrl/qcom/Kconfig b/drivers/pinctrl/qcom/Kconfig
>> index 707067b9251f..abe7155f209f 100644
>> --- a/drivers/pinctrl/qcom/Kconfig
>> +++ b/drivers/pinctrl/qcom/Kconfig
>> @@ -72,6 +72,16 @@ config PINCTRL_HAWI_LPASS_LPI
>>   	  (Low Power Island) found on the Qualcomm Technologies Inc Hawi
>>   	  platform.
>>   
>> +config PINCTRL_QCS615_LPASS_LPI
> Why breaking the alphabetical order? It's not really difficult to spot
> the next entry after this one.

Sure, will fix order.

Thanks and regards,
Karthik S
