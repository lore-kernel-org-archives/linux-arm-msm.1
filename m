Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797830138;
	b=31ULUILnNbM4VTtQm5/Zige7VzNDnNRSZZcIpufICMrVxtoXFBYBazWrp3w90P3F38Ly
	 p7DIW0mrP4gh0JJeppw3LNMY5zrIodm49O8NaGfAwp8wPg5wbPHpABDhhFiKAqGZzuqDd
	 IqgrlPWaVhln370l3CQ1mbwmGmGiD+l9MUXqFbVv9z2pJMwUFUglmL/1ZmgitBbvIktY5
	 R+p9OBb/4Rl6F3+fnuKwe3LEuRb7kCxOa/rspCx434E5TFxCJRwJJOen0jKBwW8vgfhCU
	 XyJgUrur1TCkDNncbYsMguaM24f+NfTGSOcQyE4jCO3JWGF3oK96b0YnjWJ0D7Ldbrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797830138;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KT01AQE/dpB7KbiCazZclTltDvAlBfHLdYRtFLhFGy0=;
	b=Lt8VbBHSNR4HPvL3ZfrrI4snHd+7faO81fM1JL88Ix6bVH9g5o4dQMa2CMvrbkorBLsD
	 F53hyrYFduCUlmxOLQMe9gXwWc1zbWhW0IcZ97OPKY3iXfBh2Ahf/ZqkgHkVDNaNM5YB2
	 1ysdr6prTDdjE3GgBTrtX8TNLl+e/Hl5NApJDiM+DqwKM2JM9b4JcDrQfBpsCjZ57wbnJ
	 wssBEQJlk31z8ixIos9GElcKl42uUGNjKqG5EDbBn6K33ZXYcoyc0dpGb5vTwTGl29JRb
	 Ojc3C2jmX4QWoKg1nMywyBn0tEahIQ4FUpbDMCWAuV2mxa787aGm4bpWe3V/MlgHCog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ikUFmVXp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iEpwDETC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CB2D606A680
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 05:15:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CB2D606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ikUFmVXp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iEpwDETC
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4arxv3131829
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 05:15:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KT01AQE/dpB7KbiCazZclTltDvAlBfHLdYRtFLhFGy0=; b=ikUFmVXpKQND5Qq1
	N5j3E4Z8hp01PUMYvE0DsxSffF1zWBYTcUj5uKsMIDtTd2Ld9xFBE7mrkz7eIRhQ
	yHv6FtMYquVhuYN6MRiqQU+jjzG77IOGZuKWTV4gv4eapCx2xl5Cer2UvoCZwMAT
	RPxnRnwAHWuDMe3i+e2qXM1mfpBkqX9zZRnaEyyNp9ZcRcXKvDGcVBWgSB4V3uBj
	FQis4ZkTFpmj4fpe9S33RxZ80XBMFo8OpjDcXAzE7hcHmu3SILD3nUhtBm4g29Dc
	VaatOvcdZiXWLR5MkinxeaId7tY7KTpv8h7O4TgA4rPkE3PqaZcgsUlaNoGK3aaj
	BVV0Wg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnhgymsjx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 05:15:36 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bb813188f1so483363a91.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 21:15:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797830136; x=1798434936; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KT01AQE/dpB7KbiCazZclTltDvAlBfHLdYRtFLhFGy0=;
        b=iEpwDETClt9QVSssKyPLSjVkbGClIIPjBMTp4BhqTDoGbCaeHSlHyUHkzzgZel5MV1
         ek7C5YidVU3gGAWIMvB2tAf8w2BWCh2OEVMY/X/2RT3EEnaYqZZQfhIl4O8Q97DhfqTs
         rXu2+VZqWBReNmw9/odlFEpFxSudN8TC2OrfKQLHOgSDnHuNDK3XedJmzoLkN4NFm/eX
         tVDZpydm6OyGGEFZ0LS71NN6InhMtQLopNUiPNMmuRyFVCQXfIDzJJ7jvvDEGT/3Qz66
         CKQYHQHoLHENq+WH6ZBi3CYF6u1wi5X+DSFMDlSxqHPjatSyN9xisRfYNswK+AE0TWdN
         lJVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797830136; x=1798434936;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KT01AQE/dpB7KbiCazZclTltDvAlBfHLdYRtFLhFGy0=;
        b=TBGYhHogGXu81ze/Ro7T97r3seYzcMQgQJ7XyWeIdZM7T7NPmA7lfNzFEJR25FopmY
         jB7d4sx6VWK1pX60gBk3J0G+TsXNXcxSjMVyiE/B+ddhOmYA8qtAkr80QBz+dzjl5a5e
         9Yin/MHNM8PYGWtx6dLUvzWstnwSssT36NCXE+CP1gkfp89Qky7aGIK5IFkbfl43jerA
         LskxSRpdaAsdIiouC48Iwr8ph3KGvCLUz/03bka0jzbhsbuB+PzhFWiV01wPDS439OaP
         uXAA7wTs95GXRtZTmbMYh4hnnAy830Myt+Vo04K9elZwcaNUcC484FnwSTN+RpPV1VqQ
         pymw==
X-Gm-Message-State: AB4q+uFii2lxz7men0faeyNfb1Ytex8FNgAaESLfde3J/3iFVg2UIb7L
	K//ovXTgfTyIIV2qoZckw7Ab2AyJxW9PCY+JcNnMraXDO3L6nIDPz8j9Zfw4rqxANzBIn9Un0LD
	+dY3wcM13VK+KqwRmN40eD9xKGB8CmcZBA7XzkyPCzc1M0eX/YIyzN1RK39eN3k+JZKBY
X-Gm-Gg: AZFdTZcxFNJiW4aRDRzu1Jaa6Qa0llts986HDhL9o3bDwMEiY+DDfsh/qM40raiIxdY
	4cTjH18hNC9EbDzP5fgb5QYNNxm/FFAFnUyZ4B0ODwNzijLNebDY4sdfw0p52l8WPzYJwEBQgMQ
	G5Ut5IB+FzxRda3V6KrGjRlp+ATu8ShX+6v5zusYHnNGuE5MphciLYxqwb3ykIfguzfJSqp35ck
	stGPQnQuLqg7qhHlH7zpEjsPznA1hklFnfjbtzfqM0NZ9QHrSQhPirEIuyanijY7FEtl100Cxi8
	YVxVypcn1xRoPMQvEmgglKFjSgDPzCTia7j31hyQgWKkYSg7h2a3BTuK+HWoqNUXnGX5seD70GF
	laZneZO91ncrmjAsr6DXKdGJdAa0QsWP2pBKqwNBodyo/XWJCUXy018ao46qrTduHHSzRwnY9JR
	eIyBA3kFNcRkkjuaPuNNKYczjDAPY2+5bclGW8JPDTTu6ldPGA
X-Received: by 2002:a17:90b:5251:b0:3b0:91ce:672e with SMTP id 98e67ed59e1d1-3b9b690046dmr4160536a91.17.1797830135312;
        Sun, 20 Dec 2026 21:15:35 -0800 (PST)
X-Received: by 2002:a17:90b:5251:b0:3b0:91ce:672e with SMTP id 98e67ed59e1d1-3b9b690046dmr4160510a91.17.1797830134768;
        Sun, 20 Dec 2026 21:15:34 -0800 (PST)
Received: from [10.133.33.172] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd23eb2sm9210294a91.1.2026.12.20.21.15.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 21:15:34 -0800 (PST)
Message-ID: <443adcfd-28a7-44d7-b7a3-0bc57ec7cf3a@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:15:28 +0800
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
Subject: Re: [PATCH v3 4/4] arm64: dts: qcom: ipq5210: Add NSS clock
 controller node
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Georgi Djakov <djakov@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Richard Cochran <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org, netdev@vger.kernel.org,
        quic_kkumarcs@quicinc.com, quic_linchen@quicinc.com,
        quic_leiwei@quicinc.com
References: <20261116-qcom_ipq5210_nsscc-v3-0-1eaf92698379@oss.qualcomm.com>
 <20261116-qcom_ipq5210_nsscc-v3-4-1eaf92698379@oss.qualcomm.com>
 <cc9e601e-8574-49b5-bd00-385dc5a77402@oss.qualcomm.com>
Content-Language: en-US
From: Jie Luo <jie.luo@oss.qualcomm.com>
In-Reply-To: <cc9e601e-8574-49b5-bd00-385dc5a77402@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNCBTYWx0ZWRfX5arVlwpRgYPx
 RbmS2WSeucM3xOJi9JgeLuJZF2yhPAnIR4BCA0mq45gfYGAj+8SXJOvdLCmJP0mIyfiSFcuxPoI
 Pf4uMBOy2hWBxO88pkgBa1PfEgCaWi8=
X-Proofpoint-GUID: EGEIp7sAlkB6C_GTkPPAN1cR-vVflSX4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNCBTYWx0ZWRfX+pS9Rwf57Q/A
 NwbT2w2t2TmrxBNvlzDor4Lz+aehNu0sskeOgUxoC6hmZOaj5DOrfb2l70c2XPTavouKZReTqzx
 APLgcXERDOpspY691kMJyy510mrVxAn2jfJNSys+UNWZ6bWiYdLB7Csl/cvYl89iIXnOrrCPYG2
 ZvS8CQZ47z6oLV9gE6QLpdh/SHDxix8fI50pP8Zzz24QeW+HOexFWwXVrYsDGKpKCko00dCJlqr
 pGbThc4LibwG3EeIo3+ha6M0h4mXaUESWCkGt8vjVG+co1wD2roz1qrqFrvs+bNjv/7TUzRDHOr
 MT0ChyXGqiocUtasQZ2wt2UxB3mcF5k/4cAWeVyVmaDECh3PifTMqmuC8XUBwdvEHq1fPeElowp
 5ECHtlmg5r/TsuIzKT7c56qLRYLa5ymCGQmy5UeOmDvmQF7F+FjhEyU6UkgC4T26KLt9hKyYwlm
 oVTen28mL+H5opkHXrA==
X-Authority-Analysis: v=2.4 cv=RYAFmFtv c=1 sm=1 tr=0 ts=6b28b5f8 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=le7G2npM_9UIWpD_OBcA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: EGEIp7sAlkB6C_GTkPPAN1cR-vVflSX4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 suspectscore=0 malwarescore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210014



On 12/18/2026 9:25 PM, Konrad Dybcio wrote:
> On 11/16/26 11:19 AM, Luo Jie wrote:
>> NSS clock controller provides the clocks and resets to the networking
>> hardware blocks on the IPQ5210, such as PPE (Packet Process Engine) and
>> the integrated EPHY.
>>
>> Note that the CMN PLL output clock names are reversed with respect to the
>> hardware block they actually feed: IPQ5210_PPE_CLK is wired to the NSS
>> hardware block, and IPQ5210_NSS_CLK is wired to the PPE hardware block.
>> Documentation is added in the DTS file to call this out and avoid
>> confusion.
> 
> But is that a SoC-level confusion, i.e. are the internal connections
> mislabeled, or is that just a mistake in the Linux driver?
> 
> Konrad

It is at the SoC level, not a driver mistake. The CMN PLL clock IDs
(IPQ5210_NSS_CLK, IPQ5210_PPE_CLK) follow the names of the CMN PLL's
output divider registers in the hardware documentation. On IPQ5210,
the SoC integration routes these two outputs crossed: the CMN PLL "PPE"
output feeds the NSS clock input of the NSS hardware block, and the
CMN PLL "NSS" output feeds its PPE clock input.

This cross-connection only exists on IPQ5210. It is corrected on later
SoCs such as IPQ9650.
