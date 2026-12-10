Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918198;
	b=q2VxEy9gfWbERMWc/mt8Q7v3SSbRZjdMb7m6/MJXdkQKc/HmJmwiwb3x+ukc6R/gAc3Q
	 lqny5BK/IzOcwNp8IXMbTPK3fAyvkZd4UZi0V54jIKdDg4e+v8VeNhe67YQ9j5JdvVyMv
	 wDkR7i+SM+0jEeuPSi/775WyploR9hIMgShckxmtt6xd3WeTuiA9CVftkAOLoyFayy+f8
	 dvhV8GLxvLe9KCDnkqM6gyekxBc22Ha4sd0aF8N0xdVt7ECfZg3kvESGg8ZooQBU56jbQ
	 gH7jAUhqlZdmeRQEjo5kEMBk9QFMuY9j4Ff/PrALF9gnw0G6qF6xpYeblEqdYLl4g9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918198;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=b6P979jXh99cl7LombQW0i5tAhLCkrK6oNtJ+BizkmM=;
	b=Ze8v9Z/pqpXn0Vp48pqAXB8KE93H0gy9UrK/xdVkv03UcyVsP339g8SjdfCwA3SPy4zP
	 alLlWkmEklPdIoCtus9BaaogYkzb3rz5soDSAKtxrABDVBjMcPo7KDylwqmD0+YCSe80t
	 jk0P/GmW4kOhiBt8RiRNtk4ygwTMS0QfOgAyFGtwjI8nIv+2DyZaIyQmJi1soXY4X9ZnL
	 TCXIVlzSgmWw1VXkbRhzmAYDhPGuVOAb5Vs1Tdq7/GLLmyeS4asX+8B9rfyOuwJiUSCuW
	 v8U9kPhxqEXGJEYw41uC0twNSw5D5eQo6jB3JDOzF64C1IafjSTaUzHiwhU6ItoCqHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZRbrCTFD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R2JSCRyy;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 936E6606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:56:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 936E6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZRbrCTFD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R2JSCRyy
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAdQk32397141
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:56:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	b6P979jXh99cl7LombQW0i5tAhLCkrK6oNtJ+BizkmM=; b=ZRbrCTFD8dEdBKsT
	64ekDW8InGJDwhrpCFDkVM0YrCh5pm1lVSFfvbu6iwvzUu4G8Ch2l7hf1re/xSS6
	CSuGx/p9Srr5WU8ydACAAgrbiSveZ9qm8OoCGVcFzsexFUYPn0Vc2Bi+WpNV+z5b
	8g9nJq/GqbV4lTPeuQld/vsPY+tR91u4rK4ys7dwik++Uo+hiUzg3cQScHMSJmvF
	abJSuhcArZ2WST+fYw7BzkynYdYRnmHhLMskg87TGp9IVbLcVjUnQ0KmjIsX8e9x
	9MaY3qs4b9YF95fDLnIQbvd2UCbAhAlmKfa2ehoeFukPTXYCzqynOavn4wjye0NI
	pMClNw==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfn2nah6v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:56:36 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f04ab90a90so145428e0c.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 07:56:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796918196; x=1797522996; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b6P979jXh99cl7LombQW0i5tAhLCkrK6oNtJ+BizkmM=;
        b=R2JSCRyyxl4enbRuT6Qll77INfat7dvpw0FyM2iu9eOlfxAfhUliFblisiTQ7rLBjB
         R31mqZD8JW8Y5hOTbGYrpBQrIsYmMvtAPKPmZyTCR65PeZnCEShZt2kgW7X//EK4BrVZ
         Di/hiJhCZysIzTmunpSJWLKDjg2cce/CsrQAh1WmWSOGmIYjm8tVOiV1UHzjnlexCxvL
         CE6o3PRU2IP6hz7l/H2VXo7sNWpDbsaUcmZsF3VlHLTTUhCbqOUqqXhlapFWgW0QdgtY
         IXpjsSWsbOxIP6wxKUwYju9XRkQhNKDPNpGLFWWGzAQk/Eb6buTE97AbrzUSyKbKaUUw
         Ve7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918196; x=1797522996;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b6P979jXh99cl7LombQW0i5tAhLCkrK6oNtJ+BizkmM=;
        b=N1Pt/gfGFv0gCDmjqqILgAeVFGkl6R58XizxmpkXPQtX3EIJ+9GjpOkzUC6hn4oLMu
         IWhjw8QLkwZRGmjyCEuVAwbsKacfFg0M//7OB0I/0zDuHGBTRAt5zJcW1RcwY53cc0QT
         EnEN6QoBLG+mU8v3wAXJXY++maeUdnP6Ti7rKIy2GcV5UqtuuUtOVepa3KjORGyq+QI5
         lDe7Qe1jCL3fi98TqZ5mnjxUkxA56TozwDMQ1rDkYvw3pj5zh+jDfHzHrWIqzwEwBzPa
         wwP9ww9aqWK8owVY6VbMcbSaxSHuJ979EY8xIIocRdzZ3E9ctv6kqc3puuWAS5mJjzS7
         HPwQ==
X-Gm-Message-State: AB4q+uF4NBYUhSXqZ+rbQbgZTVSiELtEcdVjCzYrruea6cIqEGBQm4og
	m8Hl42PgN0tATvq6uwgrEzG9JWtfv2HfdwaHjvUJoGj3Y0wq5KO5+oSHSOuS/H+S84HGThWABcT
	Izm1RN75TmnZeJabGRwA0bOeu9r9TAmRl7HrnzQwgDGncFQ3Wp9QC56Wa9y7c3zBQkhHQ
X-Gm-Gg: AZFdTZfpWVXgtwCQNQg0IM6d+eh8rDOCvgQgS8KBLQMURptPu6ZO+MzsaHtpBXa3/cB
	oKgWBRwG03zCwqSCy46ApkogyE8PtByxAk+hpiPCbd9+MeG5pgTqrtPVxuOnAmhCMgWp8DoX/e4
	ucvs3LzvQAIsoH/JGqLQ8cmXQWhcajXck5F7AVoZCnx6pMCAopydURBFN4morkg9kekWcVWsAcG
	pO23+TfWX0tx+SQL4tHNCqPhfJephNt76si74GYHqmEROSliMeYYEEuWqNk2Odv0mGbwDWom4YV
	uIIqC+f1qjpK8nwjaWT3TuAvHOWxcJMZFGhcETbl1RLtHwLX9/82MOo54GWMw1VrQ7n93P7X5Ks
	7DEWpneeSNtsZ62rk5WsPoomaV76ScJgC1CaQNQ4fQaxCmKkjXCx8j6P/2xQ9/Dg2zNu1+/w=
X-Received: by 2002:a05:6122:266b:b0:5f0:3828:11f with SMTP id 71dfb90a1353d-5f05660df78mr3203246e0c.2.1796918195755;
        Thu, 10 Dec 2026 07:56:35 -0800 (PST)
X-Received: by 2002:a05:6122:266b:b0:5f0:3828:11f with SMTP id 71dfb90a1353d-5f05660df78mr3203224e0c.2.1796918195237;
        Thu, 10 Dec 2026 07:56:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf7dc6sm203604166b.36.2026.12.10.07.56.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:56:34 -0800 (PST)
Message-ID: <9b172276-d2a6-45a8-b187-95fc7ef2d6f5@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:56:32 +0100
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
Subject: Re: [PATCH 1/2] arm64: dts: qcom: sm8650-valve-deckard: Add the
 MAX34417 nodes
To: Neil Armstrong <neil.armstrong@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261210-topic-sm8650-deckard-iio-max34417-v1-0-602e53b62f57@linaro.org>
 <20261210-topic-sm8650-deckard-iio-max34417-v1-1-602e53b62f57@linaro.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-topic-sm8650-deckard-iio-max34417-v1-1-602e53b62f57@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfXz7zJTSOHDfRh
 P2bZw+525wRcVX9qW7xcWGyzZQ617T5eHC/D8/g2UpQdgNBVvOWZ4kICySQZEodFQPddNTM0ibL
 VUHq1JgPF74vmvcGQMOiwxOpa7h1uf9xqmxk1me4WnwPbUpxCZn2H57sk42wmd02b1JkGQZwHwJ
 2w8VTNljlLXZ5RA7bPvXd11F2Gow+YQbLAz6sixeMHGRhEQ1x3a+DMeRrDOYM0cmNzsE3v51xky
 iAlNHCWHpnRGgQ/2RLXet+myR8dFz44tvHGfYTkyRxoQkYkM5hxYZzGe1XUAiROQpFovuja2M+N
 ZgOXs5X3YZLL/HGq+C59Cz2nQPBou+ZRbcDYQjD4i/7EGK+IHcvqQDNUQKj4cJ/gJA7EbEujFVe
 khu9v3nQa1K3wpW75wNCS/Wydo+Nq27xyf8gkX5eUNK2ujqU5+ZXjpMwxfhNBzogr6EqQFDlALe
 ONfYbWjcuDV00/ASHow==
X-Proofpoint-ORIG-GUID: yp-rl5Fwa-5JheukofwD2uA80jBSLKzq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX1cde5Nplq6bQ
 FvpOaC2SJx9U3ORDLIuGdazuer9VtNazvFGRfnA7OX9rcqLEU2kR/NZ/KWM5jQyKdP74wEXa7Vv
 l0jGs0ITtERyrJmXba1u+jyIv+pdgLY=
X-Authority-Analysis: v=2.4 cv=dd4VTnXe c=1 sm=1 tr=0 ts=6b1acbb4 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=aiNqNpjCaIT1_hdVEdQA:9 a=QEXdDO2ut3YA:10 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-GUID: yp-rl5Fwa-5JheukofwD2uA80jBSLKzq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100063

On 12/10/26 3:56 PM, Neil Armstrong wrote:
> Add the 3 MAX34417 Power Accumulator used to monitor the major
> power lanes of the Deckard headset.

Are they present on all hw revisions? Usually vendors shed them
in MP

[...]

> +	sensor@10 {
> +		compatible = "adi,max34417";
> +		reg = <0x10>;
> +
> +		#address-cells = <1>;
> +		#size-cells = <0>;
> +
> +		vdd-supply = <&vreg_l2b_3p0>;
> +		vio-supply = <&vreg_l15b_1p8>;

nit: please put the cells propertes after the supplies

and please order the sensor nodes by i2c address (so above the
eeprom) lgtm otherwise

Konrad
