Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204905;
	b=pCzKpW6Nbn5Ei5tyrp2nL+QcukjySpxUil7YoNYx64bdz3Lovscr01nIJomYidktLhUt
	 +NsVvYzZ+dN9sFyFj03ykzo4Q7QaHMBXRaSU0Val2wVSyz6Y6z6LDYh4oSQUw4EOEbynG
	 jHSHLXqWNd3gNCleHLFhZgdGu1cCMmrS9XPM0p5zvMLs+ZYzhlD2AmPHa93kqfJoBHkZP
	 JYKaD/Bsf1dy04zkG7956dYEtYYe5+vkN3c/1Ed+cHujyDooE1Jpe5lECB6GwL+49H1/i
	 Skr978EhVJ1t1LdVuxw9qBdbXwBow4srmBIcH3pULb3T5FqgwoZXK+mir6oNDR9+Dkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204905;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Pb57OCsoto7aiadA7M+hYnG3KhnoFjzf3wosbCz+InM=;
	b=KRi8cqXpRVX6fT++3eUw65Ybh4PgyI6TIKsPb5pQu2/cXnRLCUB9ni0VYQ9aF0iMiGaE
	 EigAXiD+oHgd27FAjSw2nraxCVhQxUqkX1kEH4JmIJ6ioMBx6kBar9KCiTztTiHUcNfrS
	 sm6f7fhPsPlacmFVoqp23MSlAFBkO2h+/T4/Z8YHrhDKzSIZ3zD9KQa6kcVE4gSYlI3G2
	 Ij2iH4GFOcBeAgo4IsIYc+Ruz0upGASl7vsU3sOi+S+vcBt3LPqasxQCTsVAknQV/kUFF
	 tpK8KmcEbbg7hwraSsuU4WRHetw+iJdIwtYg4+Iw6Dg/B34o5f2KNagHjN0/vPB8iEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iLMD5ebQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G1zazaam;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27DB9606A327
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 09:48:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27DB9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iLMD5ebQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G1zazaam
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26ouQa267566
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 09:48:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Pb57OCsoto7aiadA7M+hYnG3KhnoFjzf3wosbCz+InM=; b=iLMD5ebQZUF2ePTE
	U0tN2ZQrxm0GGhzuyvtPD5VFVNDLbj5xN63FlKt6yt8Wpr6DYjQylewPAkTaLkY5
	AoMIhwpFuYBUPm5Wqs2xm2p7wLu9OvRcVggVg07FRWNwYgkfGZssGr0KQcDZtmWm
	nTosst7/CwmjUGk+wmBj9PbFIZtcL+6QTatxNeiXHksiCTyZDvnnzG7NPw2igmLE
	Vbb8KbDyPGes68yzGGGDh+X+F3AVt1TL2/EC6gOx6N59eswnpbahhYVDgz9CMK3g
	QmequQs4LvgOU/cSmDwmcbtWZeN7c/L0MGkvrViaIXbn3rykRbuion3tfABRbd9w
	riKIYg==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3ax3anf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 09:48:24 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92108bbec59so15192576d6.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 01:48:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796204904; x=1796809704; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pb57OCsoto7aiadA7M+hYnG3KhnoFjzf3wosbCz+InM=;
        b=G1zazaamaN/NeVIGGWwLoXySuhhVVaoyhhxz8VtRCBsnF+XBaK8W3ccLhcjgvbKVYh
         9Dt/BT1O0ZJt+T6VKlAOROPbUPH8BcZgYs5W65uAUCPoHKazA3x+IBhUr+EHmahCxbFw
         QORyifj6zbevr19thG88m8rCfAuwnAT7GMZJk73jySSQLqNeW8yxEl9fqMhk0S1VtyKr
         pxWmE46VsUMId0NGiLah+c06tTYy34xWr/3xmXWdeQg3rywjbuQ6hmOMPMVWGnHZ9EbN
         njoOKE+5Z7V7pYKUmZh4pnBo2xJ+jKrz8Tis5sXP9nyxuwTJs79BI7527bFyUAhmQpqK
         r0YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204904; x=1796809704;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pb57OCsoto7aiadA7M+hYnG3KhnoFjzf3wosbCz+InM=;
        b=vU2hgxGj2F7P/fzH3xmZK0oOzOo3w5DZdLbXJ0/Jtry7i2mYJ5/q710Jx1JbrzyOJk
         vy6wrJ15jntktUwzfIJ8cKROUMQKWYIa4NHFhJ1nxwAvVCubISj9zzImlR70XuXUacY7
         noSCMT/JCpvPz+qufVnntfBiaXaxdPtJsQ62k0z6snxljuvw9R/ip7ah2ESTMGEdsG4K
         UHy6ZH7Ob0GJA46fkNA05bx37Diz0U8re5D7bYaQwuhWGIQ9dNL1gMSeyMoUgPSpmCR6
         jTZQCiwqwWljTJpEHXe/OL8WsKK0sdGbQhHosM5rdpchLXYkVT6bgoNv0uA8eVCMN6q9
         8h8w==
X-Forwarded-Encrypted: i=1; AL+hErFmFxcsV3mo/by8Mg7KSWm7MZiFoBrltR4D5w+TqCEwcTLL0XMu6O5Falw26vuAlXKDYbsMubtYX5U0FMyJ@vger.kernel.org
X-Gm-Message-State: APuU4Z/cSsp4p6e3OAtPP27M18zC7/kJ7Nrvdt4Ci4MxOA6PBkVVt0fu
	hq8bEZsU3noayS8MrLgvBKaKYiXnwkia5J3QaSz263IT+Yn44oUKAabxQ0GzQJooQjsrDZMvZUk
	iY4DmuxoLb387B+HivCSTTZUthfYvdabYgnVlyDqkSDQR//ZdP0LCD25MgLzEBR1jdUDj
X-Gm-Gg: AZFdTZeEYxpr8Dc02n+XLI8WmfI4GM495/b6IQq1ZtpY7hjb1CcoMYEjj4e8csh6K6S
	JCwxv1cAamoIpIAlwgAU+N+WROr6MVeMFM5zVFltZQ8xq02vhdC/pIzGgP6oEpGqZdLV9FoBy+D
	5rvdSE0M1KRGQs4QtIsgzgJqibQCA62wU6lUF3IsPyZx4dY6YfgUEDJz697mKlzu0a/ItK5KagI
	UemtxToQZ+L/FeOJ4/nIlOGgsaPCSziTGRiup7GAGeSrJlc0CoBYXp87d3qv/cJ1Y2lXD4jHV6c
	n9hrV1LoSdi7cODo+OqDqRFosmFdE3JA50zNWoPKYjITrbOj9NCUSTACc3GO2yPZPvc4zIhge8r
	X3mlBFHeJWJ3FEiuzZYXuYLww7zNmtE0R6houEwJoZPeEe/AWYXkrulKycs6HZgxoIUQEsA==
X-Received: by 2002:a05:6214:246e:b0:921:7c5a:5791 with SMTP id 6a1803df08f44-9217c5a5808mr589312936d6.1.1796204903520;
        Wed, 02 Dec 2026 01:48:23 -0800 (PST)
X-Received: by 2002:a05:6214:246e:b0:921:7c5a:5791 with SMTP id 6a1803df08f44-9217c5a5808mr589312176d6.1.1796204902764;
        Wed, 02 Dec 2026 01:48:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad01b0bsm1312146666b.10.2026.12.02.01.48.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:48:22 -0800 (PST)
Message-ID: <bfd2592f-e52b-4480-a6f5-938f8980be4c@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:48:19 +0100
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
Subject: Re: [PATCH 8/8] pinctrl: qcom: eliza: Add gp_mn pin function
To: Taniya Das <taniya.das@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rajendra Nayak
 <quic_rjendra@quicinc.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Jingyi Wang <jingyi.wang@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261201-gp_mn_tlmm_x1e80100-v1-0-28ff4074e09c@oss.qualcomm.com>
 <20261201-gp_mn_tlmm_x1e80100-v1-8-28ff4074e09c@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-gp_mn_tlmm_x1e80100-v1-8-28ff4074e09c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOCBTYWx0ZWRfX6TsExQXR6JZG
 iat6X/m8Hu17yFX+G+4L557CDNByP1F1+2FIGf85vNokdXgNT8+KbuHZkY9vhgmbD3DkZlLxqmD
 0HfQZKykpWgziLPBR951uVdj0s6SizI=
X-Authority-Analysis: v=2.4 cv=J5s/fwnS c=1 sm=1 tr=0 ts=6b0fe968 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=RLq5PtnDn8t8wfp7-wMA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-GUID: lPqota5LXzHssQZPJ7lcliySE6ivCKtu
X-Proofpoint-ORIG-GUID: lPqota5LXzHssQZPJ7lcliySE6ivCKtu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOCBTYWx0ZWRfXwh2zFRNvYLEP
 2mLv9nxeMPz4TVw26N4VMxmjp8BtQoPIODTqysmtII4LKUWhWSkLXD98mmfU03/flmYRAsNEAtc
 BafaWuu4gr3I5zrcRtDEP/LF+GoPFD0ufXjGRpdD+FV5x7HQda7aOqr4MmCVdyS7+giJmOgLmRZ
 xFxMdJsd/fwzMJMGFHpgbPIwiLeqEXFbilNqYppWKluPMHSHvXifnZViqZsHnjYfJWw9KmCuUWr
 6/aThFFsBZxFvaCyBEnrlc5NNF+UthEWAR47u9IkWjRvXzwN+fJ4/0kaA75a37/IuG/yn8WhQTN
 WZjIy+CKSdHkHt5WTrtW21eUUsiV1Awf3z7OINz1NairOb/qGn5JUeNA5sfsmkTUifv9cfbvgN1
 kdidp7aKcK3M31EzPAvVglbHykZBasCqew8KqGCxXXY9ATCCILc+Pr3sktm7ZvcWq4yTi1IsLq7
 OVsxrEiNWn1EPzpGkOA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 spamscore=0 clxscore=1015 bulkscore=0
 malwarescore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020038

On 12/1/26 6:23 PM, Taniya Das wrote:
> Add the gp_mn pin mux function so the GP M/N clock output can be routed
> to gpio18 (mux selector 4) on the Qualcomm Eliza SoC.
> 
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
