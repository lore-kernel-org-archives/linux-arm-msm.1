Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503357;
	b=FQHx7npHlKhua5ejZ/VY97RBqqEskYgvtwb54yLqxl94vE1vxPb4xGatZ522JT8JMzSa
	 rPJjzpgSGI66To9l+4IkOMqsAhepTPyvOjdpYIH8Kp7VqxoYodAbZivUp+Kjl6dw0hwbR
	 bRiNHddh+fiCny/ji/pqpb303L4q2L0KQaU6bT01SmCnE8WoGKm0KDrX+Qm0Z+5XgrntL
	 r3qlQE+AfDjzXVZg50TYKC+FWnrZICf42XApXlG9eM+UPqZ7od2bbP6fa1it8qQ56HlfS
	 9RMcVjx6KFsFAnkDqarpMvWX3Gy4yYtTRidpMfjwW1yvv43p/lEOBYhKUHd6p3THF1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503357;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gyh+AR2Tm/F4UGPTzgvKiGYbItIJgKBq2mqiuL+zOgo=;
	b=SjAOhJtjptdvdfd9uxxTGcjNAuYb5deRecaJRGkrs+fB43lBRCayFnZQ9rihFwnUF1Qi
	 qCrCl3x3ipbOORCNON4GkxWXn82HeaTROb3ls7MxWCyyuIYVeojVKEYoIHnFqYdFII1LO
	 r9KolmubksQvJ5pMQDyaNMKddJPK7/hkJUk3rtuIsfkw5RG+7PWq9hh8GBpRRgTheNnft
	 JS/O9t7oIBkhjZhyBjLQEEOFpOE4CWxLfJ9vU2fIUSaybTZDBx9uhQIJu0hqPqzUxs6EB
	 dtfZyBMAhMtLaF3kGLRJCofEhh9z5ejbeIdFdRD7UOXkikdWM7ZA8XP+hm0a5l8exEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WCfQFsBY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZuzxVCiQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA0A3606A32F
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA0A3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WCfQFsBY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZuzxVCiQ
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH9iSbD3859883
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:29:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gyh+AR2Tm/F4UGPTzgvKiGYbItIJgKBq2mqiuL+zOgo=; b=WCfQFsBY4bpTyx5X
	UpJCDNuYe1z3W8Yu/z3jHUUgpH1nUjSrBsAzSzLTjrNM5l00xmYqCG5+ORcgLY2W
	QZszTytBnKuYsLd0NaK8H2YSJxLTQAZGXC5+Q5CF7cvZoEtK6EkCjYwAg3ivokF7
	g8qQG+CmSf7HU3Lu9A/xtFg0gBhHe9uSeGKJoICE3ADKeHigLUoCTG7yGKOzQDMK
	gtbEIsUCNWIMwOtbNdELDdx63yh4CLHrHM1uvaJIy5TIbBq8EwhpKvaHKfIPP5Lg
	EvnK2wmPqRHkA/yf4PwoCBBLL36VJHg5Nwn6ah62gskGdPBeOTVc1GGHKFycpUFh
	3XbCOA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce86ge-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:29:15 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b04f29e19so7882885a.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 02:29:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797503354; x=1798108154; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gyh+AR2Tm/F4UGPTzgvKiGYbItIJgKBq2mqiuL+zOgo=;
        b=ZuzxVCiQdUbwRyiHAJbWXpO5RrkaA8x0J1rGFVIR44ofaPtBvDXqBIC+YwxvA/je2x
         8C86g9HEfHiMHo6PkqqB4AX4Z4QadV9nK8L6jhESiJHvVzmSe7b3fzoJiEoAklcAytCA
         AqpIxnoNLa2NdAZ9CuxIHXtlRCtIcJl5AD3P6WhgF8Livw9NC5qGy3ctZYq7Wn+P3c98
         CCQOKaMAofa9CJYC9u8BGPWJxXXuyEI+Rf4hBVjBeAsfWyw8U+TsO+cv4t89N4zKbiJr
         IiesnTD63vwgoMSn4NAY2jar+dTQJXf4LyXyLyzUVkUY8V59rWGYaD4GY4O46GJCM8rH
         B0zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503354; x=1798108154;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gyh+AR2Tm/F4UGPTzgvKiGYbItIJgKBq2mqiuL+zOgo=;
        b=fVkXcvaVc7Rezt8M+sXAydBARtkLYRx2KJneokjVoppZ6wB4rl5qW+uN1M8bG9Zrqo
         fHC+xDmxGSnT+GTl+GatyqnDk02kCXMF7KVnwmezI8nn/xJ9+EgNeEnO0svVUq7ewzOZ
         H+5jLGn3vkznh6p3GYBuwmoAOquBpUbDOPfioqQDKni/KW+W5H1HJYFHWhabFivWFVlz
         KLPEbJRsmtDeEwLJ5x8sUcl/QHmPpMwRaaiFB6R+S5aYjFTqftILXUbLPpU3xNpVEcaq
         94gOuP+cw34q6G33MAzWBFehFM2rIQtijbWW38WL7FI0xxa8Y74kKZURBx1xoamBJ+sG
         awyg==
X-Forwarded-Encrypted: i=1; AL+hErHGaydFsJlYvLjFDi3EvTmucRdT5NJJJRSjDyXly4tHXXj4PAcR1qtghmgcwSF/1lcV0RacI3gEh5IDpGAY@vger.kernel.org
X-Gm-Message-State: AB4q+uH36wLTf371XeyudJ23soUvaBWbwIIRuMGmNW9CsQweBuNdGsbC
	mwy8JEJei8hbl4y14R6IsHqwKJqQKirmZRCuuObLs59VH95ev+ClrMZWx3XLtVIfzSpJBHWq0pK
	g5IYqOs9EJGLBZ4jRkwVFGZM3aC+2dtrJA652bRqlqZ9yD/FSQsms2GWprl6gReClRmIF
X-Gm-Gg: AZFdTZdS2ZbQIobbUupZU9k5JIaVvMGOUcg0zEFqPoxh+WaR5NX9bEnFpX6PDvVlKbd
	d7IO7d6ZcW8uIg17l0w/aGWm7cL4QSySf36269BLO9TIDpvWmLEK2yv8vUkcTxg6RC58ilraIEY
	hOuVVitzhS6vxumzLecApEWQuiiOcrdYjrZfLcwrzPeBmIipulX1XLhdfmwGMMnP+GB3V8sPlbx
	S7BbGyIxBsUuar7wRzRUogVZ6pI1NeuKjawKLuGkGbToA/Av0z6Kxc8wOLTpNYqzyzc0L4rtH9Y
	5jkmsHz9wWhkXq24esFOAHscihoTlJ+gm4hCamK+ZzW9KVLuyskdsekVKEQURz8ZV4YGBjAGOOg
	Ws8qig5ZbKThOebl34mV7AJcEPXD5CruF3Wqu2eap/p090p5KYvcsXve+CXxXcxQP33WqEIRpMu
	JR11Nq/Q==
X-Received: by 2002:a05:620a:a52:b0:94c:8ecd:ae17 with SMTP id af79cd13be357-94f0c3d282emr231394285a.0.1797503354121;
        Thu, 17 Dec 2026 02:29:14 -0800 (PST)
X-Received: by 2002:a05:620a:a52:b0:94c:8ecd:ae17 with SMTP id af79cd13be357-94f0c3d282emr231390385a.0.1797503353504;
        Thu, 17 Dec 2026 02:29:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f17920sm157833566b.84.2026.12.17.02.29.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:29:12 -0800 (PST)
Message-ID: <fec59e63-46bd-4849-bccb-5482f0712f7b@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:29:10 +0100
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
Subject: Re: [PATCH v4 3/3] arm64: dts: qcom: sc8180x: add IPA node
To: Robert IJtsma <robertijtsma@gmail.com>, Alex Elder <elder@ieee.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Alex Elder <elder@kernel.org>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261206-sc8180x-dts-ipa-v4-0-ec706490b5bc@gmail.com>
 <20261206-sc8180x-dts-ipa-v4-3-ec706490b5bc@gmail.com>
 <e3d4b816-dfea-454e-bcc5-171b63ddd216@oss.qualcomm.com>
 <CAPcTEm_V2yxfi=0wtzpa2M8KkiAGxEJpC57rSvf1LrfKsmH7iw@mail.gmail.com>
 <89cbc3c0-d507-4f95-b83e-907c734e8640@ieee.org>
 <CAPcTEm_3ZMrJidpT1BdZepZTcwA5Pn7XNu9nnqUd2jJr_cpMjw@mail.gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <CAPcTEm_3ZMrJidpT1BdZepZTcwA5Pn7XNu9nnqUd2jJr_cpMjw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b23b97b cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=9oEiekKaXYlpaCkM1FwA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: 7ttGYQeZUV7A9fuLT8kS2C2EcOeYUTmf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MSBTYWx0ZWRfX2AdZ486CmI41
 Bvd6Paq29UJVuCIHTH4XybabNJX6slcQ3CpeMiNtMe1vkx9eMZhUSpqIx8XBj+0VJguhNi7rRo0
 u/pLkkdAjkSo7yZxFFlXd8kDie48kVM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MSBTYWx0ZWRfX8e9F2J30oBOu
 Me3EvMIC83TCnZ5Rm0nZcKVS2ZH8qH/PZnWCPOxyWMp/Ig4Sope+lo3y22KN/roMIvJm3gSUA3I
 TOUYCJmG1E9RlAkAY92dc9rdsDVRgd5YWBoukV3F32WSN6QNJNASrBVGi+SL6AU9wqgGMMNzoFM
 /eWma7JFw3A0wv/oz2rfPzcL3uOVnFLSBoVIb4s956Noa6q+wOuk/4kG/NxKWxYHZEiIzjkYaPf
 kfEz0imaOcJmPVxZP9nKXm0FU6OnXq9c8kt6XKEJhUqjJQdV+xjUaT34TEppMjNm2+kFd5GSH2/
 MMU2s2e0Uel8rggONdi9kdr2cs2QafCkb/D7t0GsCuvx2esCmQdKqwzalvKUFdYJtWINpfL8yfl
 fSTye+EgcY1KwRUSqbyoRvJVhccVNbXAIoawgvR+NEgIeAGYC1p0IpjKUw+seRs7pxeUh+zOvnU
 mEFbzI3GOWrsS79933A==
X-Proofpoint-GUID: 7ttGYQeZUV7A9fuLT8kS2C2EcOeYUTmf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170041

On 12/14/26 11:00 PM, Robert IJtsma wrote:
> On 12/7/26 8:51 AM, Alex Elder wrote:
>> Shouldn't both of those regions be carved out of the adsp_mem region somehow?
> 
> Hi Alex,
> 
> I don't have a Primus board, so I can't tell how its ADSP firmware
> uses that range. Given Konrad's note that gpu_mem shouldn't be deleted
> there either, it looks more like Primus' adsp_mem is simply too large
> than that the ADSP really uses those regions.
> 
> On the policy question, I don't know of a written rule; keeping the
> regions defined so nothing else ends up there is the usual reasoning,
> as you say. So unless Konrad prefers otherwise, I'll leave
> sc8180x-primus.dts out of v5 and keep ipa_fw_mem defined in
> sc8180x.dtsi.

ADSP should be at 0x8be0_0000, 26 MiB long

Konrad
