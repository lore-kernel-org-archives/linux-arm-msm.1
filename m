Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341224;
	b=qKyf/Wgs7g55yMM8y/JcKBYfOSFaWZjZ4GIOrhLktKk+MbBgCvhMT4DlgZGogiWSV1T2
	 hhRPJZtirfj+18Ka1/AKxP6CT28ShaAnXByJebN9489QhrULQxV//HrBP7SzNGhmqx9LS
	 CQkZ55ZK1IpDAbs7l3WFpIsH0mix1V2IIv/0uZPGy3Cv3BDSGSPfCYsE+t3gacx1TgRkL
	 R4o6zUg8M8PhvktxtbRfFMS5t6AHIgQcLzE5rReHtjPSgopACsKVtEubFu225iFJLT/l6
	 zLQPiq3pmp3TdseiEpNFGonZdOoQJKQbpjPJD89V2g+ha8t86Iw3ysT6Q46zdFU/axg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341224;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dcSGPveQoJbsvKR/JsLv5oNIjwsnX1MXNBQLYKDXRp0=;
	b=1f/CAbuNhY3IUpgbDxDexxO+WraRUT1wc30DesIXPMj1lQU7mD1Hxh5wMCxVzsjY+XXu
	 1v42jvFfveyUAJWoN8rsbHBqu6f7c+Xd/+qdIr6lqbAWHCIclGAHVquHYthEa3+de3m40
	 2QSWw0kg+gEojE75gNsQxBcswy09RL3fVT+DLk/G+YkuK/xexMWKRNmeR6YAFTPOT8YYo
	 whkFKYnoswos+glpw/PSbZMiu+NXGGwWGS5b01ObHAZUEiJfeHJ7Ng9So/051xM8eSOT4
	 w7ZGgrdhVDrz3vz55th9bn3G3Bx9rZZRZolq+YVGW3Rm6FQVsIZJ63beajQDd3FEDEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FjLwyItV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ihmoNdMT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58612606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:27:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58612606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FjLwyItV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ihmoNdMT
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD18tQ1238277
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:27:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dcSGPveQoJbsvKR/JsLv5oNIjwsnX1MXNBQLYKDXRp0=; b=FjLwyItVQC4mrT/d
	kl4H5kQSKjlKV/WM/U1bx/e/pJdd5PTApVKJ11l3IDL32LzzNTuwdJx+5mnrWQ0H
	JgmdGJWjuKlpVp0ItMewp0qQBwJ66SPSR9IsmP5h+I6Ap9ljq4j45JFQDZlNoYjg
	CNyNGgdCbc5Vrj4YyAE2gCn+WksZ+0Ja6SmcD8fbpX+U+2Gcm5NI6zXq1426xPQm
	o9n4rTZdab8ylNrS9glT9v7Sgc7IzahIl3+3ViSwLSFrIdXp/jUQwZI5fgCdNKjT
	mXXoXspgIB2UedgdpkLIT7kXidlH15MG+T7TBw1O7e6DLV4aOL9qPmI8LywMkxuw
	IqaqLA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mj3y9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:27:02 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7cc450e6e1aso21877137.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 05:27:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341222; x=1797946022; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dcSGPveQoJbsvKR/JsLv5oNIjwsnX1MXNBQLYKDXRp0=;
        b=ihmoNdMTOzJv3HBzgjkYd/2udXuB6o9qHpakutmFmq2p/u05p3Ibum8JnproeAyn3e
         BCUc4MtmxfaeNvttAFmoUurWDVPJVbvmKDl9k/53zw0mvWZEXmqObGB8krF9jNyKEp5R
         v7xE5ioAZMnNmhrLH4n4iJHB6eDKO/eSknEyc3v/gm1yywAoA2adb5VMFJ0iR6QJdoIu
         CvUy4e0kQ6Pcydl2paQfpgvX9bC151Jw8Ej7BquXTdYSvXQk4UKGsc0NTO+vluuKCoex
         a67PaRAiBkwyLbBVDMfiYdHRIB6Rk4t3rNvdqon6irN1KspRaYFNzfE+Qo7732jy7Iiz
         wMtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341222; x=1797946022;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dcSGPveQoJbsvKR/JsLv5oNIjwsnX1MXNBQLYKDXRp0=;
        b=x8OAufB6KOfgRTktJkVdCk0aJXWArjFfWZPtxzkVw09dPOXemMvoTgwVV7AN1LpW83
         kT9mk0B8apuffeWWY5fpVXJQ6QaOr1qfXeIXNX6zLU7XyHMqWjFGHJwr694rNudvOzLz
         91aP1HasVjGvfJ5ExbqgLXRCmm9kDwv4Ae7XJeSCltF0hRRq6aZV144FSoB2mk58zIq5
         9XOa5ONh3jprjIYfABjyv1GhxkFzaTi9qUbdlBVDYdFZucgG49pH7sRpgbUdgJ7hL0J5
         ISXwUhZD/bn6hhQSimqq8mKEteV2VhfVe5VhsFwXj89ryctGMprEsGCNKnRBW1WuWNxZ
         iYlQ==
X-Forwarded-Encrypted: i=1; AL+hErHG6AmMmmn6gxUAGYXiazFoWw5tiWEDwP9Jh2K0k+6uQBazTXCCe0H9nftYD5vCxfWrkaBalS+s60awwgjV@vger.kernel.org
X-Gm-Message-State: AB4q+uFAU3CatqgVi03Vou5m/Mi2DTERN5HW74kzacCNfYILtZgx5Bwy
	73fUZ6giEgyonmFPRPgXZX30qRswgqQhS6VK4zmbssfavMWNYucfsIBzog6lx3KCUSydjD62Ufv
	CRI4VFl7sCq3v007JQPcEnZX68RahSdL7wk+YphxHyYuaYfnuawsBD45jkyDgoXwz2z1V
X-Gm-Gg: AZFdTZdBqOSAWQZkO1EgtSmtgZHLyYFQ+UHRE+hjqp8mcH4FHiabmNl5qZkIBAc0hOB
	yaKnJyA+zbMR52CpdaiompXzV8qzVe4onHf+DyVkYe/CWi9TREaksOhfbgO2/6I/Li8/cOZZNnU
	XWITt0sFxqExEtNw1Yv7qqFdLfvmwxc1cmbVvSi+ChsQp9ba3zYejPE4abfgKlsi8fHrMMttAEA
	Hrj1YEiVhvb9dIJYXE0GhlBPPWyJQ5nJyaFgGEa6Fk3hsBdjKe51uersr2VlhlZctZK85r0J3mO
	yAhdLv7S0H6g1+nV7j4a2u4A/mPzUd0K/ER0vuA+mOWn1onCl0ZguOwGtHs9zA+Ak66y2BfbcVb
	tbVEwlBcfMpgKvqKB5pKT6OF6YNTErJg0QEive4BvUHXIFTwjjyUlDWJFMlXGgnJt6/6Uxjo=
X-Received: by 2002:ac5:c926:0:b0:5f1:a858:393 with SMTP id 71dfb90a1353d-5f1a8582067mr225677e0c.4.1797341221410;
        Tue, 15 Dec 2026 05:27:01 -0800 (PST)
X-Received: by 2002:ac5:c926:0:b0:5f1:a858:393 with SMTP id 71dfb90a1353d-5f1a8582067mr225670e0c.4.1797341220871;
        Tue, 15 Dec 2026 05:27:00 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ef28sm58920566b.41.2026.12.15.05.26.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:27:00 -0800 (PST)
Message-ID: <41cc19c5-2055-4386-83ac-55f3bb290b2a@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:26:57 +0100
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
To: Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org
References: <20261215-shikra-splash-clk-support-v1-1-fa343661a749@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-shikra-splash-clk-support-v1-1-fa343661a749@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: eoRfoKfEGth93bcmjecs0PVhmK-B28_D
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX/rFAeVG1Srue
 BQpxdhpYiLPnPA+4nIPc7aJLHy9rUa5WauDxxdkUZmtMYjSHnr1bNw7R+HLJ/JhhqNIE7BiGHHt
 1IAcgeqwzThhO41PhvsLV+wqvikz1tAh/OJXI+V2PmVu5zHQ89bEXQr/dmd/WzSC++fMJG/gc7G
 i+BoasuGF9ZaHESUKbiYN3nDtzcQwOIlNFyaxLFEb5qC0OSLmHrjRX5/toUqdUmFidNmgcJAaGt
 IxlBM7IVlbz1ZgjCd/xZvCBolUYOa3rzZ6+YiXd+0M22AMKiUr1+pl1CFseNWfA1OWeufpk57Ry
 ic6ehsYbqc71NSJw8tt+GKTdOCMouPBkaxzC0iVOpZK9BT51mb3BZDuvWQa5UDqzkq6OOutxaxP
 D0z4LhpXHtU4G7F2h2pMTDASwMjdInIwXLvuzKKBYQiyxTr6vk58c6jOYvd+gkOVFrZRjGZLE9u
 jegppw8kYdSWumpa4QA==
X-Proofpoint-ORIG-GUID: eoRfoKfEGth93bcmjecs0PVhmK-B28_D
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX/AdRWA1GxG9H
 TWL8TV86a8FimkrUD3PkmpQoAYA/KCUWWJxnuBnboBvGOEhw7qrtV/7CcNa2fRL4nGN2zJLimDV
 ucWRLzeZh7Zk6jYUJy2d8xCXmdFtAQI=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b214026 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=-qlNVHGqWvpmxHQhNxUA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150053

On 12/15/26 2:25 PM, Imran Shaik wrote:
> The bootloader enables the DISP HF AXI clock to drive the splash screen,
> and it must remain enabled until the display driver takes over display
> management. Mark it CLK_IGNORE_UNUSED so it survives unused clock
> disablement.
> 
> Signed-off-by: Imran Shaik <imran.shaik@oss.qualcomm.com>
> ---

This is a band-aid solution. MDSS already takes a reference to
this clock and some form of sync_state should handle it

Konrad
