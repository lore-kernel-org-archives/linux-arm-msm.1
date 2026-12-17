Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505374;
	b=YtZR3NHY1x/Frvrs9CJ2DXPDFgwjri0kBp1ynJAYXR5l0ppauqnouKiXzclLjAwJY5z8
	 QTBQAhqQESf4X0uWVUBKl0GIJvcJ35mHEmQfPfftvooyjnXcB5Fpl/Kh03giABKW4rRNY
	 4WkthHoglRgrOceVQMxLxZ7H+DZAlfb6uabgAw8bgETT1c2wbC3AjXEs55PNf9Mi6hYqz
	 WwE1XIUcGQs04+jvdpPAamuHdAi2flEY5+vCQoRvJ/Shxy0v8/Cn9Wj+8KAC7F8LakS5S
	 vbwTWjN5gWZtG8wXgUXwtCyyKq8eMNCiCSLx6I6cwToc9CRnKt3xIFX9FEZkJVwxPHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505374;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=amMo1IZ8rsF4RqaA5ci+QKDY0hx80fKp+Po2XGmfelM=;
	b=l9s6IbFpgp+OLk/mAL0S36sqkK5orBzWRQHdhLR6o200q9PPye/Wq5tKY//47Pa5P6vf
	 Kv72/B/s33nUZhuAzocggZ1rYVpzB16GK5Wb6wJhXxQiU1Wbn3ZITOWwBEDjufkI0Tpkz
	 eBD98CHvouBzeZXYbqvzbfzX1xo+4LfXQIHQ8LHOmlRF+0KdICxeaQdGWToCW/MUKgNv0
	 PFPQ/LTD8xUy0IfM4P1NH65HNrecGNACs35OGUPZHAD+swx7POpZZia6tph+jpErBS567
	 JhvSLxWY1X2jTrzSNz16f5RHylDrXcqttY09DfXaMDCx3PIqezClHIWVgmRlJDppvkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LMzSs3QZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XbiSZLfq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DED75606A32C
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 11:02:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DED75606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LMzSs3QZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XbiSZLfq
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHAoMvS4008446
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 11:02:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	amMo1IZ8rsF4RqaA5ci+QKDY0hx80fKp+Po2XGmfelM=; b=LMzSs3QZKqe8z+02
	EQ5joH8Kg7dPuS9QyIxj2ymCLX2BzaOVKeic/Ik8uSSiHjPwQC+GJnw7clTQS4/T
	q2fcNoS49+Z2NhvyJDZC2yqFf6zhvQLD12oizxabytp9SV7DiBGTS6qvOr6Q4rIk
	ujJbJ2sAqM6jb54Umky/+LXQO7hwLEc0RTfh4fExG5FQfvkHZ7UdcLUSCvqrhwzj
	oT4dESL33VClF4B8u8x7NORMNdguOuzKzghWw48867Mf7wfPwC+/F4L9SswmVEjf
	VZ0VlzMRw4lXzr3/horHxKDiAzZ6kiQRFy7yEbp9cn2Wr+Ae+I3gIbSUeWIplpUe
	0V2Cqg==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce8ach-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 11:02:52 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f02539bed9so15042e0c.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 03:02:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797505372; x=1798110172; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=amMo1IZ8rsF4RqaA5ci+QKDY0hx80fKp+Po2XGmfelM=;
        b=XbiSZLfqMIV1sjrOTI0kgSzcN8EJbeU3KyX6IV1+tscJAgbTbHqBTew6UNEA9JSDCb
         7qf3MPTuMMO4yOR12iQ0D/+3txZbo9i1cDhwb2bN2qlylrBlCGel5w2/r/ZC4VVbG9Y0
         GoNrf/GbyK2JR4NEmOg0YC5VbWGsvIyNJu4SAXFVlF05pYHycT85QL/gZUMQCveusiBW
         WApVAAifrao5JVxK1id6S/KhZ0eFWNZ9NrU/H04FYlivOir83ugkmiFhqTnZ6BnGJlWv
         086SvO9QRE3RwNgW+M5KIJf2ifnK71nJpjH5A0BsJe21BpQHHiRkreuhT5O8MICojK/Q
         xvKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797505372; x=1798110172;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=amMo1IZ8rsF4RqaA5ci+QKDY0hx80fKp+Po2XGmfelM=;
        b=CndKXql9kzEsUsb2f7QNIXbk9eHPqnfoHr1FQwuEBNl039kckNP17UAacsqU68yNLV
         ozDQNpb8qyC3vWdjiLrMCp+5GxCKoE2T880oBcOgIhOpQu4UCqMdYzITiklUtYHRWn9K
         9IHoLXrVwFKro/e8GL2xQIGpLdN+rme2sX6kGGpR2D1Km05VaXR8+WY06y5XveHyvIKg
         KUC5ZsUAU+ThGPpvNyH/jMPOizD+L7Dek8RuyUxVMJd9ghpDQxlMHNZvCR+R66R9k6v+
         ikyIAUcHmCvv6G9h6dPh3XZMUYgcJh5AO8iGcaCgvidTp8aVJfYq2tKiuftQOSv4pG0Q
         iJNQ==
X-Forwarded-Encrypted: i=1; AL+hErG53h8NhqjeUyvUsj/mHwoU5bQBpGmUZALB+buHMFGMIZLCQdPTSm3AGY/w//twrKLXJLWAfRuM5DyK+S+l@vger.kernel.org
X-Gm-Message-State: AB4q+uHszJpuK37YZIDt+oNEMVEtbhPx3EPzOVnuYY/5hDFliwgLDnxv
	dO5i3zZ7iy1eubNEzbPjt6VDggArvVHpbp9Ad3CDr6dxLVZDMUQXg0MurYYcGU8Z6XGZGzdUFag
	DIb63P2JfS6ZiPVg6QI+Q/FZtqlmlFOCiEb6DV6orlIJu8Xj8AEP8sRD3CNwt/sRmVDEP
X-Gm-Gg: AZFdTZeiYJBjNh96mn0dTDoRhtQEAWkBLTAw2LIxxaiCQMhir+eRA2s6R0yhWW7R0Qa
	sDC4+eHQK9rHW22lYygKtelZAABwoSErw+HaxmBFGK4Xikd4/K56pz75A+ixSeX9KX4EUVTMqt2
	nJu6eFUEX43ee+PmNw4yzkqleBOL3ghU4j71wle6V+jT6EnzDjzSt0GqJ9hp07B8Z2IOcjB5pIl
	zo3K35MYfD5A2+KtlId7uQIzOJQ8T6KeWX8EklxfEPa/aOIRBTozaCQhxNWW/H1hixb2jVa+kec
	bhg14S7TbCp1teLKQ7jBsy1tDTNENesQmgMfmyBzm6ajPIGXn7z4swDj5Gsx0d9BqWxYTatuFBU
	Hc8pBR30ThBLkkl29/asMRfU/WMD5TCLbD18etXY32TEKiw8ZG9pV2rZthTFxJ/vUbYj5yBrOFf
	zCvNnv8Q==
X-Received: by 2002:ac5:c7db:0:b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f1bfb65112mr245351e0c.5.1797505372157;
        Thu, 17 Dec 2026 03:02:52 -0800 (PST)
X-Received: by 2002:ac5:c7db:0:b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f1bfb65112mr245316e0c.5.1797505371624;
        Thu, 17 Dec 2026 03:02:51 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada42sm165025266b.10.2026.12.17.03.02.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:02:50 -0800 (PST)
Message-ID: <5397149c-5ce0-4519-975f-fadd8d94e2df@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:02:45 +0100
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
Subject: Re: [PATCH v4 02/12] hwmon: Add Qualcomm PMIC BCL driver
To: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-hwmon@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
References: <20261005-qcom-bcl-hwmon-v4-0-50b9a8c730b7@oss.qualcomm.com>
 <20261005-qcom-bcl-hwmon-v4-2-50b9a8c730b7@oss.qualcomm.com>
 <b7bc5c82-6812-4df6-9820-122a4c957036@oss.qualcomm.com>
 <f51b9be2-acbe-4d4f-9f81-bf5b289eab0c@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <f51b9be2-acbe-4d4f-9f81-bf5b289eab0c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b23c15c cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=hG5dBH4lKWRV_VhdSXYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-ORIG-GUID: mKCnrtBqvzSK23uOwl6_kfGIkFYErsDP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX90cDipD72roz
 tjzY/jTcicc8L9AXAy51TT/Ju+2s/Kwx307+lDTeW/yMqgiOG6e/gRPIVv5jR2JXYkHFr/KULTX
 F/icecMFuA68WfKj3c3LI+VCTVj9J+g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX+lusTyYlxvvQ
 vY541xTC0bZe8UmA+Mf+Vm8u+YddS1g3msCUJ7SQv3s+iG2SndnyNvHu9U7TSgMLEgiw6B/on45
 4p5SSUh26LRpUp0f1i3XCCovv6d8aBo926E4e4hnWh0CnM6SRe15ycIAD94aTu4bCcZ+C70unZa
 rAvR9K7vEbnOvoCdeghkvVqStkC5xvBAAsn3xXotpIP9Z044jboiy+NM3Dj9cJEodxIiBXDHelh
 koOUUVzU0s3VVl65A1UvF3vPQsCVF7EHQAVVr7Kzj9l6ZS7nZNNFC0ParxNH3z8l8UIgqPYxQpw
 y2p2CLcHrHSQulmYWgyXsFEwifdj766V5alqm2sOPyRNMST+6YMA3RkuSBcGSc4TPipr4jO/hlO
 lZXBv94s2nOuRN54S6DE/WVJewIdQ/eoLzN2p4Zk0ak7hK1CfUCHRIW9iLpHflMlUB9p3NqYd9x
 a16Iw1g85OxOfA1xDtA==
X-Proofpoint-GUID: mKCnrtBqvzSK23uOwl6_kfGIkFYErsDP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170042

On 11/4/26 1:26 PM, Manaf Meethalavalappu Pallikunhi wrote:
> Hi Konrad,
> 
> 
> On 10/12/2026 4:59 PM, Konrad Dybcio wrote:
>> On 10/5/26 2:24 PM, Manaf Meethalavalappu Pallikunhi wrote:
>>> Add driver for Qualcomm SPMI PMIC Battery Current Limiting (BCL)
>>> hardware monitor. The driver exposes battery voltage and current
>>> monitoring through hwmon interface.

[...]

>>> +static int bcl_hwmon_write(struct device *dev, enum hwmon_sensor_types type,
>>> +               u32 attr, int channel, long val)
>>
>> Do we expect userland to program these, or are the default limits
>> sensible?
> 
> There are some usecases where userspace needs to modify these settings
> like in different ambient condition.

Can you elaborate more? You're adding an interface to let one
completely reshuffle these settings, so it'd make sense to give
some background

Konrad
