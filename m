Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313227;
	b=n8oB9uwa5MjOo6ftrUIL0YSrkdgEAfw/z/L2jd+pMROi8AtWRWxY/d71eInRIHHUgeBI
	 z6qZgfPftkU36o9Xs5rgM/KT6IY6XUjnadIQPCqL57bvrByhSz/MK2y7rX5K3VXklGqEa
	 6F+brcFSi43eeiSAlofb3hiWngdK/LEX5APKhjQkZvg4y4SXknWt/QfWxC27GfjHTG9F5
	 mx6iQqgd2xifejEpnY0Q75GtVoC73d0pchuJhJH6FEQi1rtu/Fr+NdhmwPyY7o3dVLlwu
	 YQP9Wk6d7lx5GLWZpRxFUykzyVXeWlIscUdlN0zm9qEkLNxyzbUsft6PNJzG0wkhGPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313227;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=11L92Zq5PqKzIv6VegHZPsStONL2Xm3Q3yWsJgKjL5Q=;
	b=twvIeNqNGEsGbFWAsKwOr/4MrFMA18FjozaMJZVk1C8ZBPrsZS52IpLLg8Fmfpfjicml
	 FD8tC5U742nZyT6lFooSUXeGPCrTXBGtw4MRvuqxY31MQv/+o6l5A44rW186i6+Ti/cHq
	 1BSxVX8ud5rMsf/jWy3giESd5EJkD4EGiq1d0cqTJGjaXIjPjHl2N0CDVdEyQ3sAEIqXa
	 IsQNWNYY38LRUXu/OvVOn28nPOlwAp9oBCHzu791o8hIZiuholGLVUUKrU/VKcHx8bP7D
	 SNxfRiZRR1x+Jql31oiDbo6S/gULwRS3BoyF3SeRc3qm9tjQgwfNEf5vF0nnDF7gmMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ViUrK+mX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z+KBTqHJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B814F606A32D
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 15:53:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B814F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ViUrK+mX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z+KBTqHJ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Fme7r2625395
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 15:53:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	11L92Zq5PqKzIv6VegHZPsStONL2Xm3Q3yWsJgKjL5Q=; b=ViUrK+mX0Zmrx/am
	syqnBASB2OH/Ir+6cS6UFWTA9OIDLZl7XBsHqHeVD78/3sXSQy4gmiK1X4etarvf
	zjVnSMba5Efw21v68UKRuRuXv39N6hWl5GBl+JuqklvTuBHnftfWgdJUr8ESQCls
	hmx6e5Snb7lyWPxhu03h90gFU+2o0KXRE7O3pcpg6ATc4LRHb/43cuWmWxU297yO
	HApbSZUUOltHTczrlwr9eQ99Ei63F6csObd/uh0C74qDn/DeHmJiCylxA0uAGW72
	bu7OVo8H63WbfYaqp1Tb+kdHTyddJuD4lky2mrFkuHnmeQNc8vVBG8SyVXO4k564
	L+IKGQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f2a9sm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 15:53:46 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so5953662a91.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 07:53:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796313225; x=1796918025; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=11L92Zq5PqKzIv6VegHZPsStONL2Xm3Q3yWsJgKjL5Q=;
        b=Z+KBTqHJ0a2zXigtr1lebFZ13VZBbK7YNBmsFoz55vnoyW58jgu35JUloLLHlRZpEV
         OBFsSSm1BVGnqxXH/cwDbmbL09WOQjFsDJwYbj7MyXyZQfo7PB5yJ3KrV9x97k2khqBN
         IYwiZPWIKErK2MJAhmlcyuoDJAQHJgvNwy1fUOG/tGPm/rddKqnNEd64c3i1CHA0Xj1H
         +hnaL5si1cjcZFihsuVU9pb4UptFMkogWK+n75lWxqRB84sXN4ms0bR0GXCAdJmqCgt5
         5t8Hw3ERXLCbOyfNQZsAxUdZ7qMpogb9soAQIDfSY2CPNW1Ebf70jz1CxC+CFt6snhin
         /AYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313225; x=1796918025;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=11L92Zq5PqKzIv6VegHZPsStONL2Xm3Q3yWsJgKjL5Q=;
        b=NcM+3kOGfbVfMdMMZI8BGrhgAMzumDtH/GyXMY9lSQUQcRnCeHxyYxW+sb4V6DtgLT
         RtZD9+g7kwqHjXSw8SBEgoQf7+I/vg5/oa/YvdQBkBJxVmTG7refOqdXrDkiLwkw5qv+
         0TqBq0cOpTcneVr7csvoivT33Liw1unLXflo2gg8ol2UWcz25me0LQADimMskWkhb+Ub
         s1WL8OfiLIUZrmghX3kAQ4If1LtYe/hMGW3B4y3BlW49W3NyugnWnsRp4Cpe8Sx+vPVW
         tP+IpOIzgUfk8Z8l8nIKVKWwEpO3vMgXo2n7dH5FjXVkZT7i2f93OfH3k/BK87b7nzig
         NGEw==
X-Forwarded-Encrypted: i=1; AL+hErEGzuJtsh58lZZUm0HqrgWYY5ELol4i4RZs1jv0Om/hDqUYfL4T0H3eGOA6LPdKq+KYGhilMYQzfgYqV3IR@vger.kernel.org
X-Gm-Message-State: APuU4Z9tT1e3jL6moTvbu64ThXqE96ZdG0HTISwBu1Elr82sAa4xkXQ6
	BuXBbnqbk3DPddUY+48JVTeky+ZIMINhKoZlRNG0sUtBx7JsXILiF6ksdxrQeTggZgsEcg/e9pC
	y4yMF+yuNDsUnuToOfzZFhKIvy3G54FeS7ihXDuc7jMazI2C/ImnC9DJrCwnOvXOLwOtJ
X-Gm-Gg: AZFdTZeuXnrHltr2ABMS+K5YnU6XXQHtFt/HtMyu9FvqhpvSylax6mIRiJGE3Hjzlp5
	16ynozX+lCS449u5ibYh50mxlJmK/XKvu1fyHpY1UUQnw+feS916KCIjD2dhpI8lxlimDGJmPC5
	j6hC86bYSy8Zj2D5OotBBrjhIBWlnl5bogsecMHxDIvuuhlH1HhhjQtAVBSsHlfe2+3IBBjqn8l
	j1UMTqUHE8Rtes8cgMj33agmORC8r5GPSvnyKUqpT7BT5q3PYg9BaHcHwLzBhvvE1OP5u4PA/Fh
	WF9N+uroct8cQxizx+l24okPFcouMRoDzzSvQ+DupC42b4D/4f7alz0uku/+cW0VPrmS/jR3K6M
	w3iD7AD3eu0aqOW4ofSDZ7oGJkB34HWIcnnLtVXXeoVaHb3JF1TEMBdaTFfhZ8u2kevmUORcGvR
	G0NeZnhiw=
X-Received: by 2002:a17:90b:3e81:b0:3b0:a9de:9884 with SMTP id 98e67ed59e1d1-3b41c92a389mr39917450a91.40.1796313225270;
        Thu, 03 Dec 2026 07:53:45 -0800 (PST)
X-Received: by 2002:a17:90b:3e81:b0:3b0:a9de:9884 with SMTP id 98e67ed59e1d1-3b41c92a389mr39917420a91.40.1796313224718;
        Thu, 03 Dec 2026 07:53:44 -0800 (PST)
Received: from [192.168.1.102] ([157.48.158.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d11sm4926819a91.6.2026.12.03.07.53.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 07:53:44 -0800 (PST)
Message-ID: <e674cc25-756c-4c99-b5a1-8bfaa6dc4406@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 21:23:36 +0530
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
Subject: Re: [PATCH v5 3/7] regulator: pm8008: Add mode voting support for
 PM8010
To: Mark Brown <broonie@kernel.org>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, linux-arm-msm@vger.kernel.org,
        mfd@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Konrad Dybcio
 <konrad.dybcio@oss.qualcomm.com>,
        Dhruvin Rajpura
 <drajpura@qti.qualcomm.com>,
        Nihal Kumar Gupta
 <nihal.gupta@oss.qualcomm.com>,
        Kamal Wadhwa
 <kamal.wadhwa@oss.qualcomm.com>,
        Oleg Keri <okerixx@gmail.com>, Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>
References: <20261116-pm8010_i2c_support-v5-0-5626ba17c0fb@oss.qualcomm.com>
 <20261116-pm8010_i2c_support-v5-3-5626ba17c0fb@oss.qualcomm.com>
 <179572311835.838304.3101127250585330182.b4-review@b4>
Content-Language: en-US
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
In-Reply-To: <179572311835.838304.3101127250585330182.b4-review@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2MiBTYWx0ZWRfX49Qh1KZfLAdu
 vEbu+iMgy5HgyN7JqfpxrZ/H4oa+LFu0B5/LUav2oh52MRtHuFzfAgnJlKnoN1F7xFUUxfS28CN
 YTQEEF/OSuyTAx8fUlIZ5iddMD2yjqky6bnLFI/KhVMo+iPByNCHe9QYAZSDXPufv85n0OcZfVZ
 6m6j+CoykKcQELxaqEAPAMDjOUrdJYWm1KRX+KM1XuzpqR1Pwat8OJPblDshVED47xdlbIxPnYQ
 KK+4Bv6KYIOHtTRx4k+dP5zovF2OPF9ZW84pfU3zsLOVgeCZqGl+ds7uMUzgK9XTdDYssE3QO49
 uW+6/wUfhlz/Sl3CK1O8z/UsZ/sNE1Hj/8tjDZkY1vWGYhp5dDYfQFXz12wPxco/G5xjzB65MPX
 Zv+H76LfQ42EZUt2Xi7n16Uf6VIfaUNs7UKigEF9aL92IVlZPsVRX9qHhEW/ePxWw9s5l/BT7XD
 PJIyewI4QTHjRPCI3bw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2MiBTYWx0ZWRfXw1UNaGv59+u1
 KeVLHq3fOvcMrxkn/b5RZpGNv8HGHgCjzgOa3qZrr1MsOhgm2kPtCxjohVr6sKxlXkZC46YUR43
 UMVc+L5n7/BrO8J85uagwp1XkoPRuc0=
X-Proofpoint-ORIG-GUID: Jk6KM7uNQAqyHdBqrT-eSuZr0PojeQJn
X-Proofpoint-GUID: Jk6KM7uNQAqyHdBqrT-eSuZr0PojeQJn
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b11908a cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=aDZQcBGyHTBaoMaea+J5cg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=KEgvAH4nosCLr4WuvhoA:9 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030062

Hi Mark,

On 11/27/2026 1:28 AM, Mark Brown wrote:
>> Implement set_mode/get_mode/get_optimum_mode support for PM8010 LDOs
>> using the mode control and status registers to allow clients to vote
>> for LDO modes. Mode voting is supported for L1 and L2 alone of PM8010
>> LDOs and not supported for any of the PM8008 LDOs.
> 
>> +static unsigned int pm8010_regulator_of_map_mode(unsigned int mode)
>> +{
>> +	switch (mode) {
>> +	case REGULATOR_MODE_NORMAL:
>> +	case REGULATOR_MODE_IDLE:
>> +		return mode;
> 
> These values would need documenting in the binding (or use the existing
> HPM and LPM values and map them, LPM at least looks appropriate).

Yes, I'll add a patch to add new dt-binding macros for PM8010 modes
and document them.

Thanks,
Jishnu


> 

