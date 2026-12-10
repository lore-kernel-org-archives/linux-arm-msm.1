Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871460;
	b=md1MX/rt21EM4Y/++Tvm5d60FbhSGWuk6u7O8jG86RWJgOG6BMMEDuItz+5fdOmG0etO
	 RJtPUycBBOUc1NoU6PHbPgfBIhNl7hoWTftt2zNsEGqYGjFRImlnRnVxHSfbN2+dBOtH2
	 K6tlbjPKaSoCt03NYVqd67vGlaGj0qXq8xdwqVx+Onr/cqHNlVyruJByvFvM2riOAW6DC
	 pbRWbphJxg5b8ellQ0CC8q2mM7rbFjZEsX4yzeV5IW3uDDqjeN7dNZqRxxdcteqwC5lr5
	 txNWhlbPKsJDF5nT/JCWZj07/9zYRsHsTUJ9kXRE11O2H7iAw8clsDETmngHtQcDaxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871460;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tEPdT5yAYwqaX+DHlMELmpCl/PACjyAoQ/H2AzZoV6g=;
	b=W72LWhI07aQoxmoSq1zKthDy4Yw1abaOjgQoE+a/zViHuSRhn2B7tl/KJh3JS2syckzw
	 MRx1PPJxDe2M7sSiZALRAeIyslT94xpRsi7+fZ2EYdpshXz88AmtsqIQ4/ltJzLITPq6R
	 C44S5MPgJp9Zm0dhfRyIGGdC0wVhDoL81m+AP0VrIp+0gDHObVj1EPco5JCyKXfEXAZmY
	 t+hxD4rFSwQa5l1M3orHsW389EDQ0QO17pjTLZz1t9ssB+MDJh50u/Q++AuuD20y+wFJS
	 sj9+qNUR8kz1NFweuOQmbc91rSf2NAfb+Ja/nrMm6swu52emK/XiGFXEANA8HMUf+1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O2lwGB72;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EbVdBBRZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F06FE606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 02:57:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F06FE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O2lwGB72;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EbVdBBRZ
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9NCnbc1062884
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 02:57:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tEPdT5yAYwqaX+DHlMELmpCl/PACjyAoQ/H2AzZoV6g=; b=O2lwGB72XlCFHr5s
	FSXk2LhkCzydWqD5u0x8TBYMapX4MezM1U0TQ82bh4QjmPG8Ty6nkQMz2pHztjY1
	k7iBEziLw8wdfSeGUYKG/cdsSKq4cqalQWaY/JaZ6l5hRcCAaJcD84WoUkIFVzVW
	PTtn2XVox3qhn6h6plAZ4yciLmz3vGZ8nftwqsg2FQf3WPUGUuuSAmIame+wXOH5
	J0q12ZSwzhSZhOjf/gffVVzZOaTLv6moLwhYFWp/nnJX86dRKSBJWjeYO8S0dx9o
	poGk3aHfPqGMQCfKCQfuYqnLPm+omZP8HOhr5hEscJU9KOkJs65Nj15FCJMkTfNm
	APLAyA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqurrh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 02:57:38 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b41f4ca1bfso1597138a91.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 18:57:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796871457; x=1797476257; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tEPdT5yAYwqaX+DHlMELmpCl/PACjyAoQ/H2AzZoV6g=;
        b=EbVdBBRZI+sgJ1lWponhGUcl0HzaVZ19YKFUdwizBX+D1i+IljDbeZggAKo8zczm2v
         m+vYhSQl4IouVmWWlWNcivxP9j0s2DJGvhlI2XleFUy6U4GAHF04gcGhtHS9n7Lf+ba5
         Pu5VnNEpklt0dwrPpt1iUfYLRIPFg7OnmzY4Vhy5V+s6aVvStNLGjBJ1tqjvFeCRPEEu
         U1FQHyjPR4kbs5QpkM1jK3iLXnzHh+oYbN9jjLlkd2LmcrppCLi20i7Dr4SWwKGc4zBE
         Mf/Fs8rZb/a2i9RCykgjlBOw7unkXcU0TcMuGaW8gBRnjIHO3PUpEJUwKKtBkih3kA1N
         QSgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796871457; x=1797476257;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tEPdT5yAYwqaX+DHlMELmpCl/PACjyAoQ/H2AzZoV6g=;
        b=y9htICtHF5mAaeM5RMhHc4yRVM1YV2lq76iHaGVzQDn9zxPip7OdoZnSWFvMfphIy9
         FzdjQs/sk6cCi4reWaVg4zUi2NZF7++PsTZVrx2MPyd2Vv7uRvheoGlk+gn0u3HPIjOs
         bta//vym2QXWC+ARnV2XpYuZ7jzZ7wpYgParHnizcbobbRwiwcSWMmMFZi7itnF1lN39
         i/IA84lcyaxZHVwppEPo/HZ1QcL3GQjFyIy70XCeGTK46sWP/5Zih6YZ8VyRwsplv8/f
         GFMhS0dZ4SMm+uva7c44A0rPAjzNGk6t7HN2nEXgQeTr8t3b4BpsH1Vre4r81meMCV44
         YQPQ==
X-Forwarded-Encrypted: i=1; AL+hErGrfjP0zNeYzfLBKOAMb9qnETuP9NWu86oEc9QctENEE1gNQfr+lrmwhGwbn0IGv+T/QCbuNxisVDVfPS2M@vger.kernel.org
X-Gm-Message-State: AB4q+uGdAIr8KEX9vR6sj7A7qP8L/4M+vY5abYC7SlkNe9i708cxSXz1
	ZIZg2tTDE3YSP8U1fQkPPSDLk5Nc8wvBZBHjws3TUcyvWhtzMVPNu+z5g08lijucV6ZjFBsY7lq
	bw/S2QS9hBD7VEK6e8+D1zM3BxXNn0+N1l61SC889POpwVY9QLkSJ3CTrQ1cHd0QBZTD4
X-Gm-Gg: AZFdTZfHuUXylIMy0J6B4m41pT1Ei61k7k3dBkE0yS9q2plaMUU4V24rJRek8gjnizN
	gvi0aqxGGfJj8DxCVEKaxQAcQhAV0ecYDdhZnS5zwCg2jkZb61M1qks6l4vzMO45XWPQYrI1RzQ
	bMfvlbUiJTCo7XbzZkiQd4K5WTNJPWAbzbph5MCa8HN1dh7xVxmbUtTfDnYSbmaExSyuRP9tDIv
	3Iq4RzkflAMYmJtQ6lFW5sC7c3GyRBWwV1mH9KDAJPHP5OTYLMCadfrPg9pVVaGSCepkcIkkWAM
	1DtI16q53aSVximCTStizHcqJp2KKkTFUp4DaM6HJqp9Vi25ULBmEb0a02JmG71HEgIj2SYCJ/3
	axJNKJzcX4C6JvFLCPn46akuOOuq/VKQiSyDMYljNiRN82SKzUK8B13e36tea+N1OFX0DW0VmIS
	IFK91YS6E/1Ny2KAAK7EcCAz8XrR3ocmTYWY691kzusCU=
X-Received: by 2002:a17:90b:548f:b0:3b7:e5d2:6378 with SMTP id 98e67ed59e1d1-3b86f39c7f6mr4686016a91.29.1796871457452;
        Wed, 09 Dec 2026 18:57:37 -0800 (PST)
X-Received: by 2002:a17:90b:548f:b0:3b7:e5d2:6378 with SMTP id 98e67ed59e1d1-3b86f39c7f6mr4685998a91.29.1796871456999;
        Wed, 09 Dec 2026 18:57:36 -0800 (PST)
Received: from [10.133.33.133] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f745b37sm780922a91.1.2026.12.09.18.57.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 18:57:36 -0800 (PST)
Message-ID: <556023cc-c0d5-44e2-a5c5-bfa1003b3a99@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 10:57:32 +0800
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
Subject: Re: [PATCH v2 1/2] dt-bindings: arm: qcom: Add Maili SoC compatible
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261208184155.3615314-1-prasad.kumpatla@oss.qualcomm.com>
 <20261208184155.3615314-2-prasad.kumpatla@oss.qualcomm.com>
 <fe275dc1-0d01-4432-b7a4-1c11a39fa689@oss.qualcomm.com>
Content-Language: en-US
From: Yijie Yang <yijie.yang@oss.qualcomm.com>
In-Reply-To: <fe275dc1-0d01-4432-b7a4-1c11a39fa689@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b1a1522 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=DHvN64vHwAPHg-n_XwkA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAxMSBTYWx0ZWRfX5VRTDKdizBzO
 n1snkpe9irHr+XTSlJVRO9g2FNUBLtYcVcPtqqUwU+So6YS8+ZZwkr3FE0cOOzSeojMRov5J8ld
 h4yqXJcRphtsLt/N/lnczPxd4k2KLCI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAxMSBTYWx0ZWRfXzhageqaIvPsF
 aonElEpDuokuPemIP2hgv67klBVLhO0BLJQ9IcBq61XTJGkQjmbjAEa8vO6WtlJ3P97f+pAv8QP
 poLxoRwUQmtbg+YcLpSLsYGDjwmb2cgZC1AMkZqM+AWSKvVQsiT+6h2sRIYRcxmcfPjLrbIffPZ
 TsySDBjtHlsklooAFNd57fm6J6w5hfWMfKJgAjY90qvxi/E7/xNGbrva5msXHNFH8OGOeALhzRc
 2Za2/43TYYpyXQGnb6ETW8PFFhU8Ws+j4wUeVHUjTlb1krMNVjslEf4iwLp6L98+AfEyYZiwsj0
 iqMHw0KOjafXAHl3UhqHyc75irtcztwKBMOBaqU+DXk7MUrmBpOqVmK2gFH7W5r9YnZGb3GTqfF
 SlEJ9Rv3qy6kEFkuazDi0XQ2BskEFCAiA8/kwOwGH40okvXo2W3MtZOrQ6GEdroswjErvOEpvx5
 ff0bvayLJu8zx1OE/Cw==
X-Proofpoint-ORIG-GUID: 9FZuYSr_saKj7_GpdFQhBcPDMRovzU-6
X-Proofpoint-GUID: 9FZuYSr_saKj7_GpdFQhBcPDMRovzU-6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100011



On 12/9/2026 4:03 PM, Konrad Dybcio wrote:
> On 12/8/26 7:41 PM, Prasad Kumpatla wrote:
>> From: Yijie Yang <yijie.yang@oss.qualcomm.com>
>>
>> Add the qcom,maili SoC compatible string to the QCOM SoC bindings.
>>
>> Signed-off-by: Yijie Yang <yijie.yang@oss.qualcomm.com>
>> ---
> 
> But why if this commit has been in -next for a while:
> 
> e36a49b011bf ("dt-bindings: arm: qcom: Document Maili SoC and its reference board")

It has been merged together with the board DTS.

> 
> Konrad

-- 
Best Regards,
Yijie

