Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833420;
	b=cC8gCXfP5eTc4GnrE7LbYGBaMbUnEuNJiT7rcSSrTzjdw3TNp2aAtiwIxySujhvrFnXS
	 sUu8CtJF0YVLHZNFHW+4HSK/vgv7HMnXsudNxYzxIgmZd28lLfsLVEz9Y7G9iqHO7qKTZ
	 oDS6vDmiDEVKX1w76MaTEcyeilt4pnUktyVeB0a6wg9c2H+xkkRR7u23dBRF2ggZMLc16
	 3vtfsGFLhvKx3w6cqV5KV+RP4dSxpOWTY2r2YtLWGUgtEf0qG5nLyX6NwIQUcWnVA4Wmq
	 9LYV636eVDCRC/6grYoL1k0THejpYT0uJVaMgMoL1cOMSdSG534Uw/rC8+miNmYwvQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833420;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0e6qTogScJYe+CtUGsE6GHMiTDx8vL/+9bwhUzUFM1k=;
	b=o/so7dA+qMe/PZVxUH+y+drHdW0ZzRTC1tXWEq9ew2tEtaoUR4pEly89AMvgNe9pedai
	 8Ve20LicoFydUCSqsu5yWGjWAZd9oMw0TGS3SOV1+sBNX8p63+m2u+KXrPoSdarFrq4ws
	 rvvM/YZZlZtpM0vmHp/Eq21nPEVHt6E+/TlNkxcjabaud/WoKWVDLJM8QUiURBJnPEf0J
	 MkLy2/9MiEMTGYGgxjsh3wRsKSYNuKlsAdJgtHrmf1tYyKUe94JwBb5iVUJ+olTnffqPx
	 XGqHoNGF7Uur3H7G0l7g+x2ZfXOJhZGGqPnKlxGbmlLsSlqFc6tyq5hIdZ5q4LX/b1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PIYwcKvO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aMmqMzA+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28AB4606A32F
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 16:23:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28AB4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PIYwcKvO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aMmqMzA+
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9GDG712236128
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 16:23:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0e6qTogScJYe+CtUGsE6GHMiTDx8vL/+9bwhUzUFM1k=; b=PIYwcKvOTRKA8/II
	uS8UKGxyGwOwX2hA+ZVjMkCeqTB3bHn+PGZzVA9cG3dfWt56RN5T0katzsiAR743
	5JqIM49E9NQ+Lh38Z6DJJOtdvP8PeyL9asOdMA+hkK0NX6S0uWkEXFrqRhwB5LbP
	+cqzKIg3W6Z7yUQNv6C/d//rUo9MAoXhy6A4b++ExrVZ+X8jWQgWhw0r1y7jLv6F
	Jyby7y2nlUgf0CrL87HVBL1jVaMUD2wtMKz6+j0Vgwf6cQ7QFpE8QKY/WuVP8S/g
	X+6BEvqlE8s9mbNtcV61tGNVlLKnKnZfjdrvXyc93ovv0o1QFYYQj9sB78XK5uVQ
	5lDaMQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtckd85-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 16:23:37 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d3ad11f50so1927761cf.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 08:23:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796833417; x=1797438217; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0e6qTogScJYe+CtUGsE6GHMiTDx8vL/+9bwhUzUFM1k=;
        b=aMmqMzA+5vs+qFprajQMkKsjMSuLz/p2OKiXjE3gmOJbgURBqZ1F6LbgMAhEN+BUlE
         DI5xDmEAEzXBjFzvngF3mNOYKuGiNQqo8KOG8HGAlZM6WdDrd6NWtAmxWZuysf5rXJsH
         M+NNZwMDdgf0xuAeajZA7XnqGpw+VXqddKl7ukxnpg7ERg+SIb97gZbCOfj6KCLqss15
         MO++JV6EYPiOnkQWPI3Tae9CT4XzH8rQzHfjZp3ZT3q7zRj3Gm+UHZNhEaIoYQtALCpA
         jOppzBNLf65L6IhWsPThS7qzNmFxQt71Puca4XfzOJO5dI9sRFjW2Kvm07/Ef/fVQEe+
         3VJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796833417; x=1797438217;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0e6qTogScJYe+CtUGsE6GHMiTDx8vL/+9bwhUzUFM1k=;
        b=SunO0NoGcolFwB0bmc7ZEwPObmvpupMDJPNkvqbwXskU+oZc81/SaZ/ycYIIfP8Vra
         8Cng8cMrmqE/7wRYA7ZPvDHbISBkVD/90/Zw1SsSNquZY9U+Qm6vSqENVbBBSLOtA4vo
         g2wi29M5ru4XuEEOFvDow6GmoA+9wsM9ZgwdQppk0dx21yOcHZi2TqPuUr07SekbtqPd
         wUxCaZcQvq8lTITd06k1tiUNJ+qiCcgEd/T4yQtt5PSJPAOebJFw7T1gn0AM6oQmexow
         kGuPn1SKu1RuoezGJPA3wDlxW0AIwV5sYNkqa/O92lq7FA0zKcR27JMs8EAX0hLgiDa1
         96Bg==
X-Forwarded-Encrypted: i=1; AL+hErGPuZqRFFx1y6h0AasLQ5YANGA/tLR2IRqHrAHU7DCn2i0/dkqLtqIzR0EGV2eSavn2a7YptGQx3ZuB6yGP@vger.kernel.org
X-Gm-Message-State: APuU4Z8BBPPjU2Px29qSCpQ7rc1Fd3LV7PAh645vViLFh59sy+lOHZuR
	vUoqhWW3HG2qEpRH3AjR0GLlUfQlgFb8s1vogDU0c86ZDbY5x/MCdN2mb2qMBoRpKFwnqpkSNuv
	shcfqneiUXd7E1yNC2K/+qyxZcRRUQ6vr68EISCVN+en0kQB5V3V30L1COAqLlvJ6mOGi
X-Gm-Gg: AZFdTZfB1LOWtc8jVzhC8Xt3zG/H65rGp6f5WkcKfcu94LoL+UKSN9Ee2jsUlAzJZNa
	vi6KR1UrYF2rSgOtKaYGuImEOnkvFV6ThW4gLQy1dqvqhXOmGjqZzlmybJI0AWjC/NVp27maIuP
	S/yafN0nIiaGAhGgiGgU7J/BRyQ3d8UH6clK3/Kh/wPB5dA2heO4jTALrsmlIfqyV2nXd6dyng5
	kZKznoqg8iFkFYwGktzJMd4k4JrqlrFfbSoL9CHznPP1JvLh7ujNf+FuhMUEcKKVIZkvRHLX8HT
	5MOpb+BKb+H5oIq4tJqcR+8fYCgbJaSyElVZovfxdHPDS5a6cybhazV+2bXqVaJieVuOressjYS
	qjslcatkv1oxASehg1GL8cLOQ+2+yyJXafTmoQSGJeg5XBZr12HOIZL5/yKfGGotFfvfF2w==
X-Received: by 2002:a05:622a:a8c6:10b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55e84f9b1f2mr27407351cf.1.1796833417232;
        Wed, 09 Dec 2026 08:23:37 -0800 (PST)
X-Received: by 2002:a05:622a:a8c6:10b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55e84f9b1f2mr27406711cf.1.1796833416443;
        Wed, 09 Dec 2026 08:23:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c52d36sm92145066b.61.2026.12.09.08.23.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:23:35 -0800 (PST)
Message-ID: <82fd01b4-af5f-4ef4-9448-ece058522bf4@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 17:23:33 +0100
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
Subject: Re: [PATCH v2 1/2] dt-bindings: power: supply: Add
 qcom,pm4125-charger
To: Raj Aryan <raj.aryan@oss.qualcomm.com>,
        Sebastian Reichel
 <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Lee Jones <lee@kernel.org>, Stephen Boyd <sboyd@kernel.org>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        mfd@lists.linux.dev, Rakesh Kota <rakesh.kota@oss.qualcomm.com>
References: <20261126-smblite-charger-for-pm4125-v2-0-20656509518b@oss.qualcomm.com>
 <20261126-smblite-charger-for-pm4125-v2-1-20656509518b@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126-smblite-charger-for-pm4125-v2-1-20656509518b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: LcrHZ0D5lCwFCJ06Rn2ZNKjBd61Aawhh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MSBTYWx0ZWRfX0aVc47s1A/5N
 13T/xIH8+i8YSkfWjakLeR2gu9b5ggrOYJkYTvqkcShiRP6Rk9SbvTbMH2kclBI0iWesL/KXusu
 Hye1qvXIEW3YTnPrp9IVxDGs+W4zKVs=
X-Proofpoint-GUID: LcrHZ0D5lCwFCJ06Rn2ZNKjBd61Aawhh
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b198089 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=-Vrl9hGkI0eceBTUBAoA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MSBTYWx0ZWRfXyzlf+fyK5Do5
 shKHF9oSGn3A3gw6TY7otiMG+Stax5YE4kYsgPhkEk7/yWENr57br00YHKkW3CuuDYMVr3onaVT
 19hujw2qK0aFZtudVQa07CDhX9NBiZZBd6YBrVTJqN+t+ZtI1TyYKBDfQF6/AmdtIlMwFt+wUIu
 YbCtyGUJQYyvPkCAoZGd0Uuulc+cmRT1Y6jwlqRVQXtyZSQrig71k1DXuGPKj7To/YlUe9DkINO
 DoPirzsh4WJX3nOWliRsXMpOT2ypwIOfrzeiI6GeZs4/QFxg9ClEgz0ByF5w9VOqIgBHZYFBRqq
 J/qCbKnWc2uRV+aNyqiI6PiEZ2o5uSXN4GFIkgLwijqorjRzOPcETzCne2b4LmiyJCE17GOCIAS
 b10Ni6qTf6LSQzgazhdF4fjzg3zeYRVC6oNQVlL9IKwShGXVTXQjkXxkNxbJ+vvbmtYFEEd3Ega
 BV5IfOW89nJGO7soX8w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090061

On 11/26/26 12:00 PM, Raj Aryan wrote:
> PM4125 integrates the SMBLite switch-mode battery charger IP, which
> differs enough from the SMB2 IP already supported on PMI8998/PM660
> (separate SPMI peripheral bases per block, a different interrupt
> set, raw ADC-based JEITA thresholds) that it has no existing binding
> to reuse. Add one to describe it.
> 
> Signed-off-by: Raj Aryan <raj.aryan@oss.qualcomm.com>
> Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
> ---

[...]

> +  interrupt-names:
> +    items:
> +      - const: usb-plugin
> +      - const: bat-ov
> +      - const: wdog-bark
> +      - const: usbin-icl-change

Downstream lists a whole bunch more interrupts, plus the USB ones
belong to a subdevice @1300, please describe the hardware
completely

[...]

> +            interrupts = <0x0 0x13 0x0 IRQ_TYPE_EDGE_BOTH>,
> +                         <0x0 0x12 0x3 IRQ_TYPE_EDGE_BOTH>,
> +                         <0x0 0x16 0x1 IRQ_TYPE_EDGE_RISING>,
> +                         <0x0 0x13 0x6 IRQ_TYPE_EDGE_RISING>;

The second cell spanning multiple IDs is a red flag

Konrad
