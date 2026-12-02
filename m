Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228715;
	b=jfhdVm0Qx8RzjOTp4S0gi6f4nidpsZ5eodFjQqNEK/DmxPEsipCk1oWRl2Oogw9rrP5W
	 ICX6dPBu/w39YrwKojh6hSpn7eyFHvHi4UDE/HN8N2NCoBxGyGdGSD97qpSsUFtJO8cTR
	 pmJHVw7L/B4ucjK0ck+ewo0nY2yT4owHDEdCIRYmTGPR8Br87O42PWgQAGQpE2UIwFB4V
	 9nkZL33ihFTIJuHr4+FITYNaVWSmfRD199uwn4CslVc8weGx021oqcDgQvbDme3+7IFom
	 QordK412oVvRQxVHrqvbKGC+YAS5BItfUokHBj4hxthkp/UJWwuPdjiIQfq1jjz/TUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228715;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=44grHay5fGowh3ORHr1MxNIp/4Vyh/ig0Uw80+gPc40=;
	b=b4qQ2n42sbuJ2wL73kdfoPd7n650U0otfb0IFKFhT6TvYX0M7vCdfmLcmD1Dw31cFdW2
	 z7cDtNmSdbRxIV9tbtujZyRB1SUe7Xanj3Z7hPByG0U0G8SO9Eg2jXHagVqDBasRnUC43
	 8XCIxsP/GjWiDZsrjbdFhQJoGZZyKvAf0d170M1UP+hsGA6AhP1tr8Jp7tS2itClxICWS
	 W88jd1F/6QmZf3RfF8EC+tOxecX7UO5d93Qz0KsqeXAUqu9uOuu0ecktFpvbU//kRG/NI
	 H/93AdaaO7/LBDFQHormRDePOSwDOn0YLiTn1C+spfo1BqVGGBE6zwg7HfQrwcWnJtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AKOJDTJ8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ciQkhYil;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C8C606A32C
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 16:25:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58C8C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AKOJDTJ8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ciQkhYil
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQ7x9038422
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 16:25:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	44grHay5fGowh3ORHr1MxNIp/4Vyh/ig0Uw80+gPc40=; b=AKOJDTJ8/Tvy3R+L
	q3zdm4alq/wZ/j6zvFUF/NH5XfmsCEimZT8ik7+ueSRpqSLnub0QcJGJNsvOTC5l
	wAtouX1GdjUS/T4c2F7ug6+6UCsQyOPwpeyj8Wbg5QEemb3nHjEyOF2145lwoymt
	/Hl+KelckYY4gWN5/XHyjwWy9WUpDarLmIxye9Q8LUnWbaz5v26a7FSijqovvtw2
	0uZ3flOVL+byjlv8/EO22cc1jlf8ApKH7Lijo6A4Pv7rQVIT9pkJtg0oGatB9mtZ
	vKjz7umUmeoURme+xLEX/yKeBtxH5U9UisOtntSlQvhvU5Pkv2zzJmViUBsm1w6z
	VNPm6g==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahbx1hqd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 16:25:13 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5c97957d83bso497860e0c.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 08:25:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796228712; x=1796833512; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=44grHay5fGowh3ORHr1MxNIp/4Vyh/ig0Uw80+gPc40=;
        b=ciQkhYilOJWc/hEksfsTcmqf9Q1XHtP3Q/1/X3akNndO0pPfjxw9JbObLrWYryhz4Z
         9SneUYrdFLk8lEppiit4wjrX03jNuro0Hd7Zm0JE4iPLDyw9lTq4y4b96B31SAZzLMtG
         leFsFZlf2TkuVWLm278pwdhzonSbFp/5W+qVFHU5eIuubixIEmdAE1Sae01KNmDk4ikX
         vYi8mSPMoyZ0t2xg2BZfgxuNxbxggxQF0Kii0E5JyzccJStx9RiQEM8A0bSC65wpFeb3
         rDxOzQEsQUMK/oaZiZ7URpmu4aruXKG85rPE7h6RTQ4eIqTU0mKTIgkMBSj7SxlU+Av+
         PtSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796228712; x=1796833512;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=44grHay5fGowh3ORHr1MxNIp/4Vyh/ig0Uw80+gPc40=;
        b=zmkL/6dICxJ+V57LTslT7/2B2d9XMHS79fgK3O00FbsL4RbeCzpz1T8lCNgHe3ZDFQ
         94y76RQ68LKqDDA0J67zblpttlbcA7I9S8D+62EaO35SFUzHEYX/RbvYC9bN2D606AA9
         0Fo4SZr4XscrwHYtmwap7eHpJbINQ11K+wyQIydmt8+m7JA3o3ftKCYZHnuV+rthdWpD
         mnlF3lpSwhwsLV23zuhNT9hLPTNJhxdrBfBgD2gt0n6sfp+7Kvg02UDZOTHofRORrvmg
         pNGqh5kwOjbcb0Hf7yuDLQwrI4j4PVgW9ICTdheriRrNF5aAdf6cdGRq9L0wCuAILBeH
         qrKA==
X-Forwarded-Encrypted: i=1; AL+hErG502iUg1BxvKcjNKjN7Adpmdon3FcdtbYcALZpOd9YY6f1Gt4Hb5yrKTkmMTP1efIrEgieFJZ92qNySe1m@vger.kernel.org
X-Gm-Message-State: APuU4Z9htqsEi9WmSG1gMAORlRjr261NbS0MRxFvQu85tK4vkG3MEBOW
	iKrpbdZm4FOU2mV6fZrs/aftrSUShbrpz6xJANSUwQGmKj5005Fi4CeeTwnivkeEl8hqEDaywSZ
	iAEMRLLYF0IVwPDsY+ZvMTXTU2gZkwz+QbzpA/BwZf+EEAvyxvq3eTL1LE6dMfGD/zhQzU5uodn
	uE
X-Gm-Gg: AZFdTZdS8iLEVF08KwEsinO0OcK0KYSBcYbPlKhGPdZgQ+E3u4VCsHJ3c5ixCFfn54k
	/FRppQ+DilAhBzjs1w3ZanFDUE+ZV4ZjGFVZOjj0hegIRn9xzIxi7Gh/TCELm0I9LyTOvbr3X1B
	GofJKBn/lQtkUkBKAWFdQpt+bVJP3QyM6sMReeyCvJl+mevKp4rhVdbZcSMrfQ4MgOKYhzkIZkg
	JjkvaBcWrpcdv6rHcGkTzqcr/mTBToxkHFqxgKyYQmCCWF5Ud7arGiwKpTNzhwSq0oZR6yy+Lcu
	5bv2p/8xY3eJFz6REonlCDwPuXkTrjdkrvqZDRsOKzU7wR6/Ditcqg2EjiMkRnPYm4Ap4t2mRfN
	wc+o5KdDSE2AduWm4ERAf4JB77JgISO9Kqf/pqRtQr47Yo0xLYta0ImyWF0sXCW16yOlq4Q==
X-Received: by 2002:a05:6122:553:b0:5e9:2e3c:2f5 with SMTP id 71dfb90a1353d-5ee8ae12633mr40544086e0c.2.1796228712539;
        Wed, 02 Dec 2026 08:25:12 -0800 (PST)
X-Received: by 2002:a05:6122:553:b0:5e9:2e3c:2f5 with SMTP id 71dfb90a1353d-5ee8ae12633mr40544041e0c.2.1796228712110;
        Wed, 02 Dec 2026 08:25:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8db37sm1358014866b.35.2026.12.02.08.25.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 08:25:11 -0800 (PST)
Message-ID: <1b0e5b60-7490-4118-88f4-acb1f7b65732@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 17:25:09 +0100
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
Subject: Re: [PATCH v5 3/3] arm64: dts: qcom: msm8916-samsung-j5: Add
 proximity sensor
To: Christoph Rudorff <chris@rudorff.com>, Linus Walleij <linusw@kernel.org>,
        Jonathan Cameron <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261106-iio-light-gp2ap002-v5-0-070631a7252c@rudorff.com>
 <20261106-iio-light-gp2ap002-v5-3-070631a7252c@rudorff.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261106-iio-light-gp2ap002-v5-3-070631a7252c@rudorff.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=K5+3jCWI c=1 sm=1 tr=0 ts=6b104669 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=qfT2Yf8mAAAA:8 a=EUspDBNiAAAA:8 a=2qrD7GC35twE_FXrOnEA:9
 a=QEXdDO2ut3YA:10 a=XD7yVLdPMpWraOa8Un9W:22 a=nKa2voRIl820JbUdVH2x:22
X-Proofpoint-GUID: Bmm66gfb8Ycj_PJUWxCgN9n3MELDbPAk
X-Proofpoint-ORIG-GUID: Bmm66gfb8Ycj_PJUWxCgN9n3MELDbPAk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2NSBTYWx0ZWRfX+c2swTyS6YGJ
 KDJ9J8eqegO6BV6gpNQ7qEi99S+aP90goJaYt4+0Rp5aJQB82VuKlIrRsQ0fqjL85vOYCiy8PQQ
 50gv67pvTOoFOe9Hfnvf6R4xubhYv+8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2NSBTYWx0ZWRfX1bV0Hvz++Fga
 n268Vud1BETpOf1PwCB8Zd3iYWlwZH+A1zuF+XUvDudJoavipGgEaH5GSWGJCGlYIh6W2F7vvJ2
 guM3LFjNqCc2dbF0Acbf37BNXEKvsJDNNYNrcRKG88pXLdWUs3UMtgBedkHVu+RCYnVE2xDDTGI
 GZwyXiwOvfj3efph6onKLcZ6zmaKCStmzWNVBFWVccAHxoDaUwMeXtTqyixIy9ON9FIcX9ClOlM
 s38wUHLdLI2hq6n2j0spChtnyGJfeFIhemhnHK3AczVbDHue6ryKz6oKTJFCy8yWDELgtuq+w+r
 TNVwNQYoF3clqXn/9u6EqEY+HjuVWzEMKRu6Y9zOoFUuiM7lHGNfgcIV+MpfvSRejZ15UdXiycm
 h+OXNMNOlLN6GT+Z9i3HLXIYhByll1oPKXEKftko3a+iGOL/GKR5vAva/Uy6unpBa4X/Zv5xBmK
 Dda1HhmTKOY1kArEFsw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 phishscore=0 spamscore=0 impostorscore=0
 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020065

On 11/6/26 10:33 AM, Christoph Rudorff wrote:
> J5 got a gp2ap002 sensor, add it and it's supplies to the device tree
> 
> Reviewed-by: Linus Walleij <linusw@kernel.org>
> Signed-off-by: Christoph Rudorff <chris@rudorff.com>
> ---
> v4: moved declarations from j5-common to j5
> ---

Still doesn't quite answer if this sensor is used on more than
J5 specifically (and not on all the common variants) but someone
with those devices can always move this to common afterwards

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
