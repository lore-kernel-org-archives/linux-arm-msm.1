Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386998;
	b=3bna3oQtg6Rkn8sa1l3gT7yAjkAJvuRB55o8cl19b5mSzHUeIU14SGAYgBMAxHj8DgVQ
	 m8RLaAf4ahkGoLSAeIug90wM6D/eHG016fB8GLruLhN3hzY2WWfPMyXTUYFILAg3v9jeI
	 FLAKn3TovnmTlY0kCkA79qdUdWFVz1ii/nqqre8QHtOOqtLYuPLyh6lOiSx6SMB7yCZ07
	 GXX1aZAKXeWUB2q87YVGp2BaNQZ8qR0FQqY2k2aO7JXDUZUXFdwNpeBIGUToYhypqGbqe
	 7gwc9t6sXYSwVPa8F80AH7aO4vaT9nr3ex7SLcRi2vhTBDl9EXGi10HogyaV52Ta3Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386998;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=s+2PCtq3mIucWLX3R4Rx6qKgZdGUVuBs5Hx0e/ecgDM=;
	b=zDV5AGNy73RSGv+XLAuoBgBS/J8nlKV9G+pOo8PtcireNt9sg+daxdm+s3kEoL6ObNUu
	 B/ancS1EOHqLmngE9JhPLUu4g2iizz6bdH/CIDE75bEzwx4NayWOxn3KpvThcteBXaK6c
	 Pf+RTpy7PqPvry5fb0xyIx1deY65xHWlcqdBsSP1jy0bbQxjI7T0sWg3ivPLYkXoIIWS9
	 MAeEpCKSqPB4qQWc1iNNokEo8vxk76HZanUnK5p/NAKg0DBVmEsDpd9f0nrS+qjqOhuSm
	 9YmBd9oKWKsh3F9+bLRRfR8pukHQYZwqDpdJiyd7Y9T3uXuQwc4TZ5211TP/UwFenJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AGMgdzeA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AdvNq36x;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA58E606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 02:09:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA58E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AGMgdzeA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AdvNq36x
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bKEE1573669
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 02:09:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	s+2PCtq3mIucWLX3R4Rx6qKgZdGUVuBs5Hx0e/ecgDM=; b=AGMgdzeADFqaWSzk
	kRui5DwVumaFHvLoGj6B1Cad1CY6jjBEzcVjpDzhTPkPE/3P8HuC4QDqjwvE/TWL
	/HOOI2RlpZplU1Kc++8eKJJS/LvWdAMwT29c5pt71sJ+7vytm4pfS2TfdL88gGHb
	fUF/XRXPhxwaA90QUOaiKgOQ0NKpXuoT4DWxrDFSkjxQgGt/jsJVhcYCg5tdII1Z
	CGifK0jWv9YVbMuez9zgd8areP9uFBjTEY7ftoRzBFmZQ3ZrMQCSz77kaVUZhX5m
	dpcJ6Y4RQELtl+UAENCkptAf6U+h4B1PGSz7eMn1K2I2ddZ/NdUiazrPqnYdPKAz
	Yl0Kjg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8tc7a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 02:09:56 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b93133b79cso1176318a91.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:09:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797386995; x=1797991795; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s+2PCtq3mIucWLX3R4Rx6qKgZdGUVuBs5Hx0e/ecgDM=;
        b=AdvNq36xrxsess8kb0LeF3IllH9ZNN2nEjXGVGZFeE3IpilzrGyl/BOjPY6sumhRr0
         NLFlRKCpnsdi8lRap/BgT+GuQ2OKAdBRmQT9rl8FC6DyW5QhUjZCOcFCQav35Z3aR1ww
         c17OGlbFw3Ps5ydB71dEd9544W6KHcyGOSvKZK1A2ogbQxOL0k05outoYHoYMaCMaX1R
         M5UFR5VmLJgrD9/mcZrvsb6Fa6ou9pqnBztbZOJbQos0Guq7RAHb3r8E5K6qZZqC0lDU
         sWQ6M+KoKlUzNil++OySZPDy8PQW6qoSd5lMW+i8TI7ZmtcyA0VQSC6aAKwrwK+SZXHA
         Etnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797386995; x=1797991795;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s+2PCtq3mIucWLX3R4Rx6qKgZdGUVuBs5Hx0e/ecgDM=;
        b=2Iv4qTErrf0A8pcIXVKz4sjfPGZU08cyTA7BkoVIw1deRou+zxuFGpBxJ5tu/ba2K7
         qXh02DaW9Ys9invyZ6OTNW1/fuEMXbB2kqA9MWCgXH6r/rXJczS2SdB+UENs8PnRExf4
         8V+M3cp7gGhhtTNYosif1vn61u/C7d46cxmoTjQhTjh4QxvPelvTCNSYnI78REha3rUo
         PyV5VmKKv9qlrgh2nNrGg+Uk0hp2mQv6KOWsfWc8mgKz1F8hM9ahSqO94hbjLbayN4l1
         XSFJUUBzyI+w8834pdhhOpBsSvkGIUnKEk7glsN+2uxYb8aZWxe3AERjPkFXnxG5jG3p
         qVew==
X-Forwarded-Encrypted: i=1; AL+hErGtE29m2B9CoT57VX3oQE1AKaj++l4oghsZNuwwOfUiLDzqyfboNIbuOulL8CI5LV7dPtXZ0nbzvtTLLMBV@vger.kernel.org
X-Gm-Message-State: AB4q+uEt7HMil3hDbwNyC27PAK+RbTJ5NQrAUNiPtoTFN1fkhMWZg79n
	i9TyiApLny0CwehJc+YLFD97E2UutSf1y9tUm1BsXHOVyb+TjbIdGjxEvNUAaZg31wzAT5SRCoP
	70M6LrbkXhnPp0usKe+LHEC5YJ2OiMMmdmUOoqhswvzvJaBh1JyRrn9abyMaW4T7c6O5F
X-Gm-Gg: AZFdTZefaE1Jna4GdRgQ6Wte1TC/Xw/gyx99guN5W46jslaToL15hF641vdbr0lTpFa
	PQ0rS8TjHEK5qBvfuRI6Gnvcp1qvh+pZ7VxDvT/1pnz+CZ4DmSW1tCJqSFGC6TQFFAh/6jlORVu
	puf9brLkhN2yxZGQ+O56tIib7B5RMl32rFHUBbepYYIyItJai+RmQA5PGJddRJBqApZZYb66OMb
	xj+4UE+XJjNEh1QNCBCAu29hVPHHSt2RDqc/Kzc9GFpfoo+kASFLYs5szgMyyk9iDdKfyegjYaX
	BvTgc8Vosu2zdt9ZzPtqh2gs5HzjLtdKkhYEJH4oDBNdD2lb3ib5a76Iz8JyNxzI8ViozWNUpTy
	UKEmpQaPfsfKudkgweMGyxjNbwt79V+uHWSO2a2KlEkvYyEA8habpLdRK/j60aHKcuQIjIMqgl5
	2boDWqSZZbmo1J
X-Received: by 2002:a17:90b:41:b0:3a8:495b:d64b with SMTP id 98e67ed59e1d1-3b94c73a07cmr422979a91.4.1797386995299;
        Tue, 15 Dec 2026 18:09:55 -0800 (PST)
X-Received: by 2002:a17:90b:41:b0:3a8:495b:d64b with SMTP id 98e67ed59e1d1-3b94c73a07cmr422951a91.4.1797386994753;
        Tue, 15 Dec 2026 18:09:54 -0800 (PST)
Received: from [192.168.29.32] ([49.43.231.14])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbbedfsm7061839a91.12.2026.12.15.18.09.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 18:09:54 -0800 (PST)
Message-ID: <7e9d128a-c0db-4078-aeb1-78d1b288df6e@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 07:39:46 +0530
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
Subject: Re: [PATCH] clk: qcom: gcc-shikra: Mark DISP HF AXI clk as
 CLK_IGNORE_UNUSED
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org
References: <20261215-shikra-splash-clk-support-v1-1-fa343661a749@oss.qualcomm.com>
 <41cc19c5-2055-4386-83ac-55f3bb290b2a@oss.qualcomm.com>
Content-Language: en-US
From: Imran Shaik <imran.shaik@oss.qualcomm.com>
In-Reply-To: <41cc19c5-2055-4386-83ac-55f3bb290b2a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b21f2f4 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=PqePdxWfRigZv6JK1aOqrA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=pGDqv94-vlZJb1X-GGYA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: s812LM9ZUy4mOFzLV3uaawMSw9g8FmrK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwOCBTYWx0ZWRfX+R8ajhG6DNXz
 O4D24H91keoKUx84PONB15DTcTolG6CBHz9yQwmeP8eq0c4BPoZjaKNtbRfxaKUUCDOpbFESeD/
 3ZqQTznRUPDWpnYbBs1D9C/gzeON7+w=
X-Proofpoint-ORIG-GUID: s812LM9ZUy4mOFzLV3uaawMSw9g8FmrK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwOCBTYWx0ZWRfXyPl80OQBpeuV
 22pWQx+LfYaIoqyKfjAycIx5H+OJD7vL0DogZMQbc7htSdM6LALM47xqIVnqy4rmwDEF//wAp6a
 +CeaG/eUiiX6nrFWOfe5qasonpZJc4+4ss0PHbzg3r/Kd17fhC67ruVykMXfKmrPXjWToWYgGZ0
 nhd+dWDv0IqrF9RVxbot68wDQoKDGiTm2g6dA3yME33ixU5tNEr83LDD6QZ1dlSpCTNYMyMpgCO
 3ruIGQ6/Sa0KFvu2dViTwgpRG6+mPwwTnkRz3WBDdOJfymBWavtlUHqT4hHnQS/ExHTLWCkf9gu
 StbFiOpx7Iy0bKI32YdbsfLoXLZtthgTLE2BV0Xg4UBYrKw+AA7RhP59S3hT/s1kbhlDFFP61G5
 6ZEff9YlIDMdFVjLH2VX+plRK1qLkbjNbpfPaIC6dCEvEE60LRSaegr8MGLJlDkSGlFb6MGws3c
 paL7penLooXl7x3u6dw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160008



On 15-12-2026 06:56 pm, Konrad Dybcio wrote:
> On 12/15/26 2:25 PM, Imran Shaik wrote:
>> The bootloader enables the DISP HF AXI clock to drive the splash screen,
>> and it must remain enabled until the display driver takes over display
>> management. Mark it CLK_IGNORE_UNUSED so it survives unused clock
>> disablement.
>>
>> Signed-off-by: Imran Shaik <imran.shaik@oss.qualcomm.com>
>> ---
> 
> This is a band-aid solution. MDSS already takes a reference to
> this clock and some form of sync_state should handle it
> 

I agree, since clocks sync_state support is not present on the 
linux-next kernel yet, added this to support the Shikra display splash 
screen
requirements.

Thanks,
Imran
