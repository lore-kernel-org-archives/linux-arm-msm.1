Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242463;
	b=Jf5j/kJKGqWjp+0iGJQA2uKfZApE7azas2oT5Kkj85cyUXqJ5fzXX4YxLx4TUQzpVKP6
	 bfPznGZSQam/Os5jupyLENsgUHcbqwUmumy8CKB1lwprFKOh3Bisc0u2HpoVT+5ucf0XZ
	 SRjEpE02cU3yRFJWrh7U/627EVdox9EbOtzffElZXk2G8+SsqzmYej0nulovo+FCOEUcB
	 QVI4ACFSZLbo9cKaZkbDtQBLg/hIil/Mh+/FC2AnbLwxoZk1FM1+ClZU+A8T/w0Nv8UXV
	 DjTjJafWHsUcinRH/J0M/dDy2hoUR3vSOKrAMyna8GRJH+zymsQS8K7IaPTrA6p2U1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242463;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xFG8ji57PvaxCGjaiSSpF6Hx6jDN6w1G9cuyxjYN1a4=;
	b=ntY69xvAjSETueZJSPy9l1iqu2LW8ucbHSDsaxw2A3toYk9SwEtGBzN7J560pmJTRcex
	 acWx2dFPoXzXtUmxczwf1TBQfKzVQlaabj0NLTzUJBNfM6cP44Nl4McuKbZmKBq+SyzBO
	 Evolv4JpDdNX4jbm++g1HZTLB4ltX1As4SJ38HY6basWztQjjOM237cKWn2m67eXgZwKZ
	 3oD9CAaa2hgJRjmJnGbb6pWwvtUsoA+B7giZQk0/8USiZlU4SD4r51kN/NXmU0ojhdcXb
	 fbwafsM+ipkOw7Vb9wI462ouhmpikmKqzdPIx92QFV337i6N+dnplldYR72C6o6Isug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PwcBoU2G;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rc82wVlo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 708F8606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 10:01:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 708F8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PwcBoU2G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rc82wVlo
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE8oUhX3893292
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 10:01:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xFG8ji57PvaxCGjaiSSpF6Hx6jDN6w1G9cuyxjYN1a4=; b=PwcBoU2GkgTrOy54
	ApJlhCknAtqHZAs7SEV6o2aFLnW2NqZHEdThowYaAcQ9JH8ReeLzaGO+wLUDSCDO
	OBQk0qlXMth9FryaaQy3kgKnNbyYT8pb3GnraFpsAdSB9pZFKhlzLA0rlCf0I6Zw
	xrDxACcwj0ZER+VbiuQq4NmFiwU9B406fvHbzHlzAbAon/cDaDbbprtMX+CEkkTV
	YIXCjRXlv0QBimp6uCt8tEGtka8x0yEl9ZbEQM7g0uIpPu323t5iysUyBWH7WPE1
	2EQ0UHL7856xPOw8eP8yipPunutzVH/t1i6RQvirYkioqdxT075fttKqibM65TfA
	jLBf7w==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2g9fy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 10:01:02 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b421417c3cso2820650a91.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 02:01:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797242462; x=1797847262; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xFG8ji57PvaxCGjaiSSpF6Hx6jDN6w1G9cuyxjYN1a4=;
        b=Rc82wVlojb4MZFWtRezXsF0qHuFqQX34V3Ukk1v5rezzk1s9+Rirj4Swgb1jUWyEjF
         vF9oXlNrQiAR0LT9jsojWJxYshaVoISJp9h3wHoPEU7S1uNbf/49aAZxmclxVeQB/umq
         zAmZO+C0SnDVMYRn395HJVesgc8Vf0MUXR9zSt1zz8gtRMUqrGfDFgEwlbdhPFegLtYA
         T2DZMKpLQNe0160QG8A+7Ln6rnTd62ZaRvJxCiYfdtE90s4ykL7iaJqSe8C82m9lVYyS
         Vv6j2jQhVAVKYUc0NP/K7LtzPxSj6J/XpW3lOTukLnhD1hTgcPVz93IpAOVcARsi60lB
         qR2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242462; x=1797847262;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xFG8ji57PvaxCGjaiSSpF6Hx6jDN6w1G9cuyxjYN1a4=;
        b=QTc6tD4vTojaPSp8anJqAV6Wfw6p32zE4BwIvaoNbRW1c1sPyggq71rdUKl2GLRKno
         TiSh4hv2Mx4X1I2z7Ycm8o2aEU+zABNG8lMjRoo01UZgNU6d3yXmF3pjwbuce8rHOi/X
         gH2XCTqEwbK/ML7GqEGZCycLy1OZJU25pvkHdaQ9mjlCW3t9+hI84mfva3DeengKP87i
         +TcjN+IAPyZ5udXqZeksq86S140J9S834RQvONEsVf37qfz6n8jdU3vbJUoiwmd2O2tD
         vfrwjGh1GcHmluem/ERjqOJzCHfd4mJ2ifSYITO0oCxN980QID59IW8nLC1Ju1UJcjjU
         pbkg==
X-Gm-Message-State: AB4q+uEQnJiWwRKcbzr1RLu7tcCNWe8rPGHVUt+YJjJw7nD22cu0tx2Z
	CAjDuUQD1S/+cYffEyNBW2hGXvBnABqWrvkQSnvEOqpei1jqnepaL6XnZSLzhGAjBVobBtTfzzO
	wzYRjS4CRhkOIf9szIgeQquzczr7KRNWwoA/SjL9QOM6QKl3V3LU6GVdMjVCNQ7eJj7/R
X-Gm-Gg: AZFdTZcw+xq5jPynV38VRAPzJXlounhzNWUFakJk66tOiMyOf1/Fm4YOdMEUSfRhg9/
	GUh5Efqa2uk78j31cugW2h9XZ2QKEy59cU9c2JmKnCE21pyNu9OlXkDtkjF4DkX/X1O+fF/WIjK
	69WAjXaRi0ljLcatpLbG56icLBsllJGzxtzZMybiK93KWMkWQ2D1Hd6eNYexAlS5jVP5SnWVECE
	zKYDFlYVwxzRIDALGAA7r4yI1hBTMO3q4T7nKM2QQ44FldDSLFUkVheA7Vn5d6envtQjqn+mDKV
	ExwtQ1EgBiiCJqXkd0jgzgLjzXSiX1vmhtms6PRmm5H3p8zEZqC4WY+EGB51rxPqNpSotd7DoJ/
	zsYgWOX/uKMLeh6W4ZLI1jtGD+uphM8A3c6Suof0so/89snXDBeoQx11xe4q5xKwNzeDHYa0rZl
	/mPBjE
X-Received: by 2002:a17:90b:4d85:b0:3b4:1926:9e9c with SMTP id 98e67ed59e1d1-3b8e9fd4735mr4271808a91.30.1797242462158;
        Mon, 14 Dec 2026 02:01:02 -0800 (PST)
X-Received: by 2002:a17:90b:4d85:b0:3b4:1926:9e9c with SMTP id 98e67ed59e1d1-3b8e9fd4735mr4271777a91.30.1797242461693;
        Mon, 14 Dec 2026 02:01:01 -0800 (PST)
Received: from [10.218.25.112] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0c58d9sm16470570a91.15.2026.12.14.02.00.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:01:01 -0800 (PST)
Message-ID: <ee680ae7-ea65-441e-8a10-051ef312dbdb@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 15:30:55 +0530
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
Subject: Re: [PATCH V6 3/3] arm64: dts: qcom: monaco-evk: Add SDHCI support
 for eMMC via overlay
To: Krzysztof Kozlowski <krzk@kernel.org>, andersson@kernel.org,
        dmitry.baryshkov@oss.qualcomm.com, konradybcio@kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        mani@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, sarthak.garg@oss.qualcomm.com,
        pradeep.pragallapati@oss.qualcomm.com, nitin.rawat@oss.qualcomm.com,
        shiraz.hashim@oss.qualcomm.com,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261105101955.3732723-1-monish.chunara@oss.qualcomm.com>
 <20261105101955.3732723-4-monish.chunara@oss.qualcomm.com>
 <052844e8-00d0-4d30-94e1-1ac3109e3e9f@kernel.org>
Content-Language: en-US
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
In-Reply-To: <052844e8-00d0-4d30-94e1-1ac3109e3e9f@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b1fbe5e cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=OJd_BdblyHRd_-GIpY0A:9 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: NjGW9n95E_AJjb6r201l0o9hzYyfn6nB
X-Proofpoint-GUID: NjGW9n95E_AJjb6r201l0o9hzYyfn6nB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzOSBTYWx0ZWRfX4VmbJaLmEMiP
 L8Q9ehRAX+bg8gyuFkOEkJUfKdYbFe04sZjKNvoSgJvmPR20eOzzo8sSaVRxLQGZM4WtnjRAM3z
 e/Z8rQUMDKNmH9C6pxMldxBEGG42kZDNWa4LxRPo+h/oid0f6rM6YHPiorH/07kHK4ndBjAXfcf
 Y0G6Z+JiP5BgLrz1T4KaKi9tWxfXnawYFjdEl9ksw5zSvwXm7ZQiBsLCOiFChAPGIQJ/LbXVUY0
 vtPZ9Kx6OzlLo+GA4eWL8h19f3ZpwZOgAZ2bB6S8AlH5iGppmyKTzOWGgnbgdtVkdc3UFFDe2E5
 BSZpKSyxNLKBaMWeZOu+Vge9i1UGZLg8AYLrWXLfQKKfiJ07hrtdFCftNt9JjkONShvCSvVYmVu
 Hn4mQRTZy8OQ+rBTBi2OI2E/qswFJbV7n+58qZSQe8m1FO+cU+zOmLHPnlLt11aHpLvbzSJHBg0
 574+L9XteGxUKeL3tFQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzOSBTYWx0ZWRfX4cfElcAhZdlL
 ZefmYtzX3VKM/f3IBOOqRaNGju0wGslWZeaFdartc1Bw0pJfU7iZzCtoBg0lzLJqCNkon/nypAc
 M77DChHL9VUSqDH37FGPtquz0eDA75w=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140039



On 05-12-2026 19:20, Krzysztof Kozlowski wrote:
> On 05/11/2026 11:19, Monish Chunara wrote:
>> Enable the SDHCI controller for eMMC functionality on the Monaco EVK
>> using a device tree overlay.
> 
> But why? Why would eMMC be an overlay? Memory is soldered, attached to
> the board, not pluggable.
> 
> This looks like pushing downstream overlay approach to upstream.

Agree, memory is not pluggable, but selectable on this particular EVK.
The board design allows enabling the sdio lines to be routed to either 
of them based on the DIP switch position. 

Hence, the selection is required at run time to enable corresponding 
media. Since the host controller (and hence its address space) are shared,
eMMC specific properties are added via a separate overlay.

Regards,
Monish
