Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129051;
	b=mUOB2u2xTkLHFRN/ceIHxZbpJMVaxittNcehM1jAscAlvtQJNM0OsI1kMJZ7BmnTj907
	 rrhh1flvwQRY7o5IzQh4kahtDpdCPB29km+v/y9W8YWsHatyS/LRi4jvGdFAGalhxTK4L
	 EuzJ3DT3FwsqZlxRjG+AlvAjelTGqeqFEejqr+BRKS2XeKuLA6fgH74azJPbD1iZ+2GHr
	 +GXNAht3mAz2JF0h2r6dj0PKs1TD9yBPam1SIUN1nAcipmyFICVd9lZbGx34cNBY9bD76
	 9M6Vr2bqp/C9TF9czqVTxsZLv6OfIpArLx9gWknOrvRrI8WJxi8rsr+24Dmwr1Oco7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129051;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3zHLy1baubF3+QRYNQ7ilEoneTwNgvred9CIF16kuOM=;
	b=GNUwSu4Ffh0xM3ePCtXK1B6acMHgkYp8N3tJV6kzj37o4GvdHMlj2NEoXIAPGINUBUX0
	 C60ut4EiQXfpM8kYu1SU19cSR+20l+YaF7j3EjgeIPkrd74NIG0ebz/A6T1zf4KVIZVjV
	 aAcV4ainZWxLNaBGGOEF7f6/ilhD7tYKYX2lmQcQZebPK+/yxQ8Z7ylJAecmQt93nDvmM
	 j0Xq9MP2utNMry8xnEg53gAX9rfef6gnf+MPGUPRhe7tF8K6L3lJCig8fo6OEMPFdmGoR
	 aZ/+tPKw6XywcI1hDnsQTeGJbDDI+8BeV+iZ6y+PvsJixasZxu1g35gEYV4nicXPA8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e1yRDC3x;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aqHkAJzB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59A91606A68E
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 12:44:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59A91606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e1yRDC3x;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aqHkAJzB
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AsNBP3716603
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 12:44:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3zHLy1baubF3+QRYNQ7ilEoneTwNgvred9CIF16kuOM=; b=e1yRDC3xupgUAdIu
	hhrX/suJRPwlS5o8viTqnRaVPSbtvsqDf0Z4LdUJj/B2VsUvoZVUBVgSLTP/cjM5
	VBQ+VkIhYUtKG9gT7XIIspRTXulXuLG7gRdt9ek1WPEw6+pefFi0lUi3iiOdlxxB
	h57Jpohobwf57LDHloizk+P9xRGawioM1J1gflzQfG40PzBAM+fQSzD5okKrdoPK
	vB9366nbPnO4W7DWp3cITi3UB9jPp6P2b6LanxVQWubDAu+jo/0S6foYqJBKe4wf
	AvErFFe6C/C0fwR49NLhroZQvOnr51rlvfbgkYC57HlTskgoZDweyvGfTOZ9Fhb+
	U3N93A==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9vw78d67-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 12:44:10 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99c3ff9015aso198606241.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 04:44:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129050; x=1796733850; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3zHLy1baubF3+QRYNQ7ilEoneTwNgvred9CIF16kuOM=;
        b=aqHkAJzBFjgKOU43NXcBLsffnHPLbCHnw15/PCN3NqEGRaQj/iNxXBJzZ0MxIP0RhC
         Gcu1F3QYHGBNvnPT+pqr5icCw/anw6rcJeFdXp0bwTHCfQxyB6gyguqLgM3tVuRGcE3O
         QJ/eezI1dMt/zr2sqr+XxTjSXpovhdwXqaslMySYgaTU5RmZ0sXpLMMYV9edshl+nuXc
         Hx163k/tBZ1iKOk7iOU3WpkVbw/o8BrTydSEqP496DHkjsTjxPwmx4KHlt80QM/hIIQ7
         Mr/fLrrK/HAIBM3k5w9rPzZbqjAuCzPvr8FiCw0iaT6u8guidOvPkMOlCY9b7iFkkCE1
         AEsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129050; x=1796733850;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3zHLy1baubF3+QRYNQ7ilEoneTwNgvred9CIF16kuOM=;
        b=x/8HbJsDA8PVx2ArzZdMpe00nihnEtoToZ3XhLDraEorr4DlAfDdn0+WRO/YZg3sUE
         uzPalB19ZRmEdrSU4rkLjYOa55vflh/mRjsm93krHDb5lN42X7j4Q8iuhcTtbl8zVczO
         fdgdo9MGrknaZi8kklcPUFwAQTZXM9IOby7OaqBZfJeE3KfQtIyo80oUVatsYD/zsBnB
         zeZk4oNd88+tdI8mvEPPIZQdkIagpqJHAg2dF9W1KupoaZewWwP0opPe9DKRM/sRhdh3
         TiE1/F97VwOoucU2NyqlMA5l5CG/Hj8+SoZe7It/LiEjA4Vi0ApmLVYyo0bOOJ3V+gtW
         xOHw==
X-Gm-Message-State: APuU4Z++IVviO/EIje1k3WnrcipmVmlJIFNkk6HJfQrt6PJK1MesXEJv
	CBhTcMHjuXLPcBmb61t5wwuwqQiJ3DrbGBX3QX1waaU6bisDqANTlFp3qyjKccXbBGS6GPh8hyz
	tlhaHx+qjND6raYJqW3+1Qo5dgfyMcVHBMiw3pi1xwn9FJUmuuQduoaFI2ujxNTM/uFLK
X-Gm-Gg: AZFdTZfs5NdQWmXr/7oNSQHhK8okqzFKQQdDCXqKFT9bHDB+AmjdQfd9EJWUBlJ5kk4
	qqzgPW1/RjHrHUWiD0t4Oa9VMapFSuSNaJeHP16uTqlQYwzCI50oQgEVsdmeSSM3vh0vTDxTzH/
	B5c4MDSvb7M5K0EdJQq6DYixPhW+cWI03iQi9iyOOvI3RXZ3Gzu+Iuy7XlDn2UH2wX7ZlqONUVK
	A88lvvW9rf8/zV138FbnDSc1uHo7LGBfeEWKuwTfx8cCN9KkIbVoM/MvQrBFuc6PuoDc7RXkm1t
	VJneDF7jYvNUa6RfdX/60EeKiRqyhGHh+MkRmuED5aO4QbGPR3FsWmPdq1rFAviumJBcZO7oX2V
	Ky1Nf/ppHRyJyTbk8HiKw0sNNn5H78nC5uGRVH7HAeyuI8W8/KNL+1niXzR/9+oCsoHSjdg==
X-Received: by 2002:a05:6123:424b:20b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5ee8adf2d02mr25505675e0c.1.1796129049611;
        Tue, 01 Dec 2026 04:44:09 -0800 (PST)
X-Received: by 2002:a05:6123:424b:20b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5ee8adf2d02mr25505656e0c.1.1796129049190;
        Tue, 01 Dec 2026 04:44:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc5396sm1242375766b.58.2026.12.01.04.44.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 04:44:08 -0800 (PST)
Message-ID: <3ab7abcd-c8c0-4284-91ac-73983d938a82@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 13:44:05 +0100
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
Subject: Re: [PATCH 4/7] leds: qcom-lpg: Add PM7550 PWM compatible
To: Vishnu Saini <vishnu.saini@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Florian Fainelli <florian.fainelli@broadcom.com>,
        Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-leds@vger.kernel.org,
        linux-rpi-kernel@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, venkata.valluru@oss.qualcomm.com,
        Jessica Zhang <jesszhan0024@gmail.com>
References: <20261127-eliza_disp_all-v1-0-a18be7f65fd4@oss.qualcomm.com>
 <20261127-eliza_disp_all-v1-4-a18be7f65fd4@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-eliza_disp_all-v1-4-a18be7f65fd4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX+X6iRgXzNcn3
 cXFYJDUIyTX6U5zu5u1yxg21jqM/lRdvjH+iRJOjre95WcE/ZATHtcOSS+8I6NxEmf/OZFvpwst
 1Y/QrfDISL2OeOEGO4roLGHHiDbfp8bZQEssK3x/ADyehoK3nyASjrQMnL0u/yrrvjiTy+aXNbS
 /NYqfWobUqSMSsknyCG1lSVCndnAKaAHiNuWdLcHGIYhFEIj6yAnnrOLgU+gRXL1FoGvOfs0/g9
 9xjgCxKbGWZRyRZg/PL0boKreulsMp+KGtCraGvEtL/JqVMwMF0HaioBkhWKc3jnVuACXWA1wZ+
 Xxa6LaQgyPUuKoRLGEqMuUcW9BtWaWBJiRONtObyA1+GZP0Js0aRRhstY9zLuNnCkW2yP97K7+v
 fe+NMThedoCb1Y8hkSOihHS6eC1kpS9kx9EzCpusSk3dUtZfUgltqvABsfNbNXpn6SSIzGxJrE3
 EsFhhPcD3r9bkNRH88A==
X-Proofpoint-ORIG-GUID: zRYBTQGy7cwQ6-EcgxW4EwZW75l5_zbW
X-Proofpoint-GUID: zRYBTQGy7cwQ6-EcgxW4EwZW75l5_zbW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXxivtdW88TOZb
 FAiKq7gJiphWOZRs35ScG40S/4/SDGDYMfwn29LWbih9FRatymIu0Z6mBkMV0Y15XJPIUYt2sUb
 gN+NZ52DhkCiVQCNoT2Q5vrtyP+/MbU=
X-Authority-Analysis: v=2.4 cv=AItH9idw c=1 sm=1 tr=0 ts=6b0ec11a cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=cXa7m5GcArKUln-XBakA:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

On 11/27/26 9:49 AM, Vishnu Saini wrote:
> PM7550 provides an LPG block compatible with the PM8350C PWM programming
> model.
> 
> Add the PM7550 PWM compatible to the LPG OF match table and reuse the
> existing PM8350C PWM data.
> 
> Signed-off-by: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
> ---
>  drivers/leds/rgb/leds-qcom-lpg.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/leds/rgb/leds-qcom-lpg.c b/drivers/leds/rgb/leds-qcom-lpg.c
> index 98e39e03b9a1..6c9cbc75bbfb 100644
> --- a/drivers/leds/rgb/leds-qcom-lpg.c
> +++ b/drivers/leds/rgb/leds-qcom-lpg.c
> @@ -1827,6 +1827,7 @@ static const struct of_device_id lpg_of_table[] = {
>  	{ .compatible = "qcom,pm660l-lpg", .data = &pm660l_lpg_data },
>  	{ .compatible = "qcom,pm8150b-lpg", .data = &pm8150b_lpg_data },
>  	{ .compatible = "qcom,pm8150l-lpg", .data = &pm8150l_lpg_data },
> +	{ .compatible = "qcom,pm7550-pwm", .data = &pm8350c_pwm_data },

This is out of sorting order. Are the PM7550 and PM8350C blocks
1:1 identical? In that case, you could use a fallback compatible

Konrad

>  	{ .compatible = "qcom,pm8350c-pwm", .data = &pm8350c_pwm_data },
>  	{ .compatible = "qcom,pm8916-pwm", .data = &pm8916_pwm_data },
>  	{ .compatible = "qcom,pm8941-lpg", .data = &pm8941_lpg_data },
> 
