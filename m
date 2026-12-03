Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308514;
	b=DCrkPT+KvzpH8N/goRRvmJCHpjb41DH49Zm8evds9M+EMPpY5FJAeCNxVC1q84Rs9kp8
	 Qw2PGo1h/HVeIvtuKuCikRmzjTYaoY0SMNjRAb5fbNl/q0zaYTWpqEtJcO0CVa1zxnn4M
	 8yBWGoUFtC3rPQDfvRlRdaJrwVxIE7rMSLOiSYzoDu79jPNunrx8iNftWJnUB1Ese+4kT
	 b775Khedo5RQswNvpXMa9gWLY4KvCTJldxMZlgAwVa/J7RNB6UlMAiHAGKcInf+3IXORj
	 Y7ntRyJbZJXVBa374faVDSdluhJhHHzALoNnlNHpUMZoYT9j9PPpMYIIoyb7m/At7wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308514;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9ZGJZ/XMIJXOD+xtnPdbU8Ja1LzwNiw3UOgntqQGCaE=;
	b=GU9rJmIxUdKG65E1I/B1phDZLjDCqfwxz5lEIAYs64Hn8KgqKQsKFWBNopJfQTSHD4/C
	 UnfU/jyIylNbxe6yaEvsMUkh1VyGuNkMgG0PXjTJ6sWQ3AehfW3c0LTmMBQAubiBF2sCY
	 iarS3mOEjsrm0O9CwYCyADtg8JfFVrX5GciIFDAnj8xDjQISH+UXxD287ttMv1iPiF90I
	 GP+RFVs9xewgabm/kZpQ3PFzSxKevt50T/jlzW/3ygCDSFS0/pTF5n15DLIyw25mKglym
	 MR1wH6CJVSPz/JyCT1JZT+kJYA8uSj1qE4r5u7Hu03TM1cUg1ny34iZaH2pNlNPtADw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kgn6P9MI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bpO5cEjI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54B21606A32F
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 14:35:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54B21606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kgn6P9MI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bpO5cEjI
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EYF5G3279698
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 14:35:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9ZGJZ/XMIJXOD+xtnPdbU8Ja1LzwNiw3UOgntqQGCaE=; b=kgn6P9MI3qW0Zklh
	ltZ3JpbCM6LAaswOXSdMhDi+TPOHcEftZO9IiUZN6cNDLJHt8TOokiAxBG/1NFjw
	k94HBZjUHqGUKbIhk8BAh7pNoNLh6KH9crUgR0AKzjMIOsJppuc+TydLnb32DJal
	wyWgrcSDG5LSt4Ym/RSiAzwb0zcvoM1VyPVV67PbEsMR4dgN8ebP2tCjs+tUBACC
	AKHYd4M0kvdq+j/qAiWm/+pALgFUyWAeUoOq0cyMHDD8ZdXva+11sJhOTYSaDE8b
	8M8/X7AW5BbVgfBGsVYQfKt+ef3ZM00vHf42NgUaSyIPNpNYK9Rm+Pqy35O+h5+Y
	fDvtPg==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28ga8sa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 14:35:12 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5ee433ab272so702561e0c.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 06:35:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796308512; x=1796913312; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9ZGJZ/XMIJXOD+xtnPdbU8Ja1LzwNiw3UOgntqQGCaE=;
        b=bpO5cEjIsWEJaRRti5w8KsAs2AXxenheaauVBOhwO9J8tf++GLQGT/DqlCZ93o4Vtw
         8rROKP1womSseH53iaPDAuuGA8LUstQx9DGamhbjYQviUC0hEzQ2M/+v0RWMnvUN25o7
         Kqgdd7Mm2wgfAhrjfaZmTOF6/CxlnfTC6YK9p73sJredBq3NnuaAxIXwOiSSs7zf5jDl
         zXQB1cojZ2s5x+rDOe21xxPEJibfgyPUZntD7Lx4xB17QJQgfDtVA0gywrh29cWoYiCK
         etxpFz3LGFzG3vwAmk0QD8ia+V6nDBtA0mZe0oFD4ZRfXJ6ctarchnuFVARM7C/30dt+
         a0wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796308512; x=1796913312;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9ZGJZ/XMIJXOD+xtnPdbU8Ja1LzwNiw3UOgntqQGCaE=;
        b=WAaXpQ8vTceIEkMboP9J9wBQR0cZ8ZgFulAISRwoRDPrYAwXD8FJ4kfE77hNzqY6HV
         t1FKu/CGzf+adEwST4gnVL9NMiItY6QEWd7zlZH611PcTy065PaZCHXT4h5t9jVN1JrE
         PW3dZXFw9wGBM7353+VHGMxYtemge056TWvDKsH80UXfWHT+/S+A8cBGn3EW7/k6yM7x
         9/NL7ETRv9VMxRmgre24G6I2WD6eIRTyRnXHIPuFHWGcjFxvZWKpBSp+5LkdmJH9ky9r
         /9vuovS5+R2N1RMoishsZiMZsjfW1Le43VnrXNh9D7+wTOWwtmKG7iuSdcokCGXpDj3h
         bAVA==
X-Forwarded-Encrypted: i=1; AL+hErH/xg/PWtlcZz2gLs790LohQ/rTFdT3hJyBxYkOaRJfwS6DvIn1EDYiJSfbBZk+ikG3AIc69syt+n64SroP@vger.kernel.org
X-Gm-Message-State: APuU4Z/r0FiID/PWQd2BX6mSmx+wYeDtvSykndRhMIrnbSz2q4FUFCpz
	Rm6t8CjxOJUWP+I/C3WbBcnVd4anLV+kc8MfdAhah2O9wGTaEmb0biKCQEPTn2F/SgCQYjW5em4
	NUHsnrqgm3PiO7XKrWR9e0ulGICixcqDW5rLrtwi7HzT3j707NwDkgHvfNEFHhboQzQGk
X-Gm-Gg: AZFdTZfCKcBN+fq/5swiN5WC5PQ9g5EUxuLi7wukr5BGKpFEAz3CfBdQnBuYGPiUb0v
	z67XA312ihTuVgrOFUCoLZh85ISJLX5XsSSPg+bHQTIjTWg/zI3a7iqLVmZGFFg4vg1cj8+6G3R
	xAIM9l4zIhu8tjtJO8WaTPIAh8qJ+LjGgA9jaFxOuG+GQBkh2mr0fBYsuC+1Ji675GSwq5Pn55V
	hQthLO3SHYIw6KpKbMyecFO1+GWI/VBbTa2Buo57BoN0d2Ucl72bjrrKTOz/MrNucQRVrtDxzVu
	zT89s4xcEUA192OtqHjz4my9MPqvKu5ysF+ZpjpJgFLwdqZJ2KIUvEe1zQYnMWFt+YxTD0/zzD/
	gaUi5NN2iE4X+n3F+8tFAxbheEC6eOw7JKKMroN/Iro75F87lp0XXmHei3zLh/63h8bvg/w==
X-Received: by 2002:a05:6122:2988:b0:5e9:397d:b197 with SMTP id 71dfb90a1353d-5f00f7a3a64mr1388881e0c.3.1796308511456;
        Thu, 03 Dec 2026 06:35:11 -0800 (PST)
X-Received: by 2002:a05:6122:2988:b0:5e9:397d:b197 with SMTP id 71dfb90a1353d-5f00f7a3a64mr1388838e0c.3.1796308510986;
        Thu, 03 Dec 2026 06:35:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b003eacsm1449523766b.81.2026.12.03.06.35.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 06:35:10 -0800 (PST)
Message-ID: <74b41164-52ea-42e7-9568-e1e8be0b7827@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 15:35:08 +0100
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
Subject: Re: [PATCH v2 4/4] arm64: dts: qcom: sm8350: Add camera clock
 controller
To: Vladimir Zapolskiy <vz@kernel.org>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Conor Dooley
 <conor+dt@kernel.org>,
        =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?=
 <u.kleine-koenig@baylibre.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261107173621.3538964-1-vz@kernel.org>
 <20261107173621.3538964-5-vz@kernel.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261107173621.3538964-5-vz@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: p9YbZyJ9r1zmhOf-HilZDavOsXzGCqrM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX0olW2m6aAt/D
 WJ2Dwo8SkB//2gF99S6gIBRP6QJi4OytCg/HRadBC8cPiGdtdd/biek+4IqTYM7kHUWRamPiyK/
 b6uKoo7i+5H3hpDjhNdwMPhBRgr7IDs3bN9KFqg3yXgLTo1QoGstV0vlJzlxBfzZAHQdJ8bWIgF
 +XHw5El590qFNjKMSVR9rWpcVTmVD8GpWlus8SNJjmvVGW/dOX71Nk1qx5fRoEFAGAJoODuR5Nt
 Qnu1w0cKKOfTGdEsCv6FTI03wCcSK5JKMP07jFs/0PfCVu0cOFJTOedoTSnrrYimpbiDW6Eb5FP
 CecO0YEQ368t8lN/biuaFc3Nmf9dR+m/6zqGUvQ/ODScyUsWrDqVfipyg/qA8lxFK8rBcvHbTg4
 z6QOTp5UpAOsIEswlkkDMIn79Bn2ch2Z5hok18vOeUddWzxhFtlotMd5QoDwTE56jfftchh/jy9
 Cc35J/zpJGjAvR7p5DQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX1igazAHrfmTN
 42mI1IGCPSNScc8lxCNlA352ovD4mCnq0WRE6QcVjN7VaPgglmJp9YsaDuj4kg5SFUeJQL1+lOk
 lVqcJUu/bqdFw0zg3SYzqtze5twKiWU=
X-Proofpoint-GUID: p9YbZyJ9r1zmhOf-HilZDavOsXzGCqrM
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b117e20 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Tm8VFhQjbRRl4xH2PoUA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030057

On 11/7/26 6:36 PM, Vladimir Zapolskiy wrote:
> Add the camera clock controller device tree node to SM8350 SoC dtsi.
> 
> The camera clock controller PLLs are powered by MX rail, CAM_CC_PLL0
> runs at 1200MHz, which requires SVS_L1 level of MX, while all other
> camera clock controller PLLs can run at SVS level of MX or lower.
> 
> Signed-off-by: Vladimir Zapolskiy <vz@kernel.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
