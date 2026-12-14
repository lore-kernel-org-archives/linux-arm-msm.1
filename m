Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254769;
	b=r0Muhb17QF2xl+z9znp2HiiYEdk/nDfqpuzWcehTd6uiGPUQtt1SkCx7D1NbpDn8c7WN
	 FWcgQV5UboQpizPpnfh4tPdMmgvBSLWD2vOEbqdVcM6sMdbo7DYi3tR8yA3QYAEUwAxnH
	 CuwdFweuPaAf/7vZvbEQeZDK8PPKElSHxG4M+ZSQo2S2gj7gAbGCWiXF7D1smfNs8qMUR
	 rjxFqUZqxw0U15kmPfzzmkxSc3fcrLYbRSW+wLTGiL2WP8UlnN9zm2gJyR/OzXupCTyFG
	 vLK5mYdJaFfgNEmNGV8UiT9FDNPNea4hkudGiAbAjT6V25ca8EBub/EvvjfPUHd/u8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254769;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=H+lnlee/ceJHvJ4hC/8LU3Joiwxo964iKefcUhoLNHc=;
	b=ViaHMnUIvyDbjJ+kaThAX/1FVB4QDn3hANrQOHMz0SHSFl8oCsbFu4GuSrdjtfzILPrS
	 GVO1q8S8xUNdIw91rk7cOKL5hsQb+vBOHT9jyTspwnv2B7gX3HIFCrHkVBP/KMFRrXSf2
	 vI5hRyJTl3eK2HCKWv+0o6SRGnJaGTReFvnzMak6wELuVQ6ZfFJHnWgicTcJYqGf7HQjB
	 P5dXcV/kqYH/SS1C9r4ytRyqJpCah5kMKwu9D7PeBG0YlLkHvSl/pmTtpuTjgQGNSNqhZ
	 dwkddA48PDyRGESxXXH8CfKNzwcZybTpx4WX1md78A9YY+6pa6w/zX0nBkmYftsmpFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OpgPFylS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bZugX299;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D9CF606A336
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D9CF606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OpgPFylS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bZugX299
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHZnp1966774
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:26:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	H+lnlee/ceJHvJ4hC/8LU3Joiwxo964iKefcUhoLNHc=; b=OpgPFylSOHomGHPM
	QSzHIUOcGz0LeS1o3IeSeW7e7BsVfZ5Muysoq8MoVgaSYKQv6VPaXrBWOPAkJjWO
	w0hAK9iwYk72ks7WrbI95rc4p+s8+HLJc0gqBkECn2FfwFyxMHUPKPPbw8SA5lA/
	MKGMXqH7FHXQ5Z5GXAVKtrC1Ly3vOYZtvpEA3B11CRcEufoA46Yp/K/15D5WS24s
	0f/zqF8mJ4xMqoiwODBklDOo+Z6D/EifjAG5qFNtcw8uySsZqOK2JKvCcPRIcrHz
	Mnmr93HuI6sMQOWJLb1j2bSNq5nImCdGwth3kkOl/JVPSayBNQrXJ0BHZtByPzbK
	V2oOyA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu8vn2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:26:08 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53657d237ddso6145641cf.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 05:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797254768; x=1797859568; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H+lnlee/ceJHvJ4hC/8LU3Joiwxo964iKefcUhoLNHc=;
        b=bZugX299fn/bR9HKbAHRo/6jVH3tFFVre+sF0LrZ2zPQ0IKFYgmbW26QqrVVQa5aW2
         NDqPaYlReMhAfkXqZc98pgucbnoaY/3S0CxeUe5HUX+IHMcZ3wRYIiggnv+GdxK0r4OT
         y5fBcgsmQB+UU0RKwuYmtjS5oy8HzQ6E3i0xtZgrsaiwsAimmvl+0cptj3aouijJYcAo
         /x4EQX1PTtAK4Fw27vHnUZRfH5H/wT2iTFEhsxG6MBepw1XCmBqhvNNHlIC+3X9wwYMu
         AOqf4i1Rf8ie05YG3kYtX0B9mx03PoHAa6NIimjTLhzw3F5mK/Iv5SflubqWzsL1i59B
         Opxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797254768; x=1797859568;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H+lnlee/ceJHvJ4hC/8LU3Joiwxo964iKefcUhoLNHc=;
        b=VEdG14QPWJjSH7VmbapBBep/ILviF/YLpDXkxPy8kslEACVT0N/Woa6wjAP4+QpP/z
         wyf+27Txo3Omhj8vPxK5EXTXerYigoASrmvGoFogJb9bV6g4C+HWQ08yd1VHeaT1YsHN
         bQyU8p9ilSlluXVEhjM8XFLc/0IN1UkFqaSKsx0qvfzyCrzZBOZcRoN3aofNJ2wsjyXX
         VBp7Z3brpx5JgzCA8OwFdZN89YfFbYYV4RM7Dt892XHcgNYufLnWEKXD1MgAVPPwWxDp
         Y8SuWuzJR6aeAxVGJtVmiVpAfjS5SQ23s9X6P711PyhtXUNkxU8yVGgO7vKO0kxmh9LW
         jTrg==
X-Forwarded-Encrypted: i=1; AL+hErFcv/CcgO0M/7ZcsH/FeNhZQe9yidUaJOAcjxQJcBjw29JrKtRJB+s7CV1n52/W437/1rnbUicecm2icKN2@vger.kernel.org
X-Gm-Message-State: APuU4Z+oKdgmzB2bDuOakXAZEcjCMvb4x/l7p6wGpiDN1t0cdRnuoezN
	VBlKBOkjLmBrUB2y7tj/hEGQyxbVmqf2PmsiCRLmd8Kes7iOmGJv7OHl6HfB9o6muAVGTpL++52
	x6Sg7BLfLffUm2MadUid7J+X4HlM5h73dQOcYSB7+Y/78QZOlkiqgigF+vjT86VnzprBp
X-Gm-Gg: AZFdTZdIcNOAEefsp34jfQ63pk+g6Ms9eoFeQL70uDadCF6VgX8XcgAkMROwJeU2L5C
	91tVXdvPl/OO3XjT7B8OwnigPAjvOMO+Xy+IQNo8JEucXmOvXcuZQ/KMkiEHqIToI+fl0mY4Xwe
	cSkY5OMLh3kmiKiYjBLi4rxpZLrxGalSPb47fDhCzF3/hGAEuJVEcO24ICvjmwwY8thtqrG3/jI
	IecAbbEkGyNJCBziv4TvyKET48YUPmDY4kgbYENwgI2DUihl5T4/vyyrZw5a/0AeLgn72nWStfX
	mX4HGiMpnYQ8zC1udaUK3Ab1rwy07WewImBusBz7+VW7Jx2Be4fBmYjf/pMMDB2gcoyTFC//SjD
	RChNtuOsafXsyQwnJRSJXg2/GJVp180q0yX/ZCJv7zQqb9boIHs1otIrDJnxXo/IempIqd0E=
X-Received: by 2002:a05:622b:3c9:b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55ea6a5daf0mr167589671cf.1.1797254767683;
        Mon, 14 Dec 2026 05:26:07 -0800 (PST)
X-Received: by 2002:a05:622b:3c9:b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55ea6a5daf0mr167589121cf.1.1797254767238;
        Mon, 14 Dec 2026 05:26:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601789316sm177465166b.24.2026.12.14.05.26.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 05:26:06 -0800 (PST)
Message-ID: <fb923a67-5df2-461a-8da0-ca56887fff90@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:26:04 +0100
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
Subject: Re: [PATCH v6 1/3] clk: qcom: gcc-msm8953: fix csi_phytimer_clk_src
 100MHz parent
To: Hikmah Gumelar <hikmahgumelar@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>,
        Tuan Kiet Huynh <huynhtuankiet33@gmail.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261204-xiaomi-tissot-lkml-v6-v6-0-385bf76f42d5@gmail.com>
 <20261204-xiaomi-tissot-lkml-v6-v6-1-385bf76f42d5@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261204-xiaomi-tissot-lkml-v6-v6-1-385bf76f42d5@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfX6oaSKuzDxQ+U
 LgsWDYV5yqtkifqTR2JkGXgf1ao/qZv6WkScJ8I3I7fiwHAE7+R4m154pJMNOZWxo86T4bSCMfx
 LQQPGhAcki3VWfH2NhwvlXwnayMgwlyIrvw65KZ2DDrgweN0dE5Pf02rtThOGFu256OX5YtGPdN
 x7G7UhwJnd+jEdqRVuBsS4bj4hniSjG+KMLL/pWRIa+C8mYHyn7wo/TV6Sy/SClHt2AEq0A5te2
 R5r/3vaZxHIlLCTUsaRCijfvNLdsTyuCfI5NrqSHnSOGA10kBjZSKVc0Kw6UrTY9K6ecu4UNysa
 cype42BIL4HEUZxvscCIy+xyYoYpovGv44EsUkiNdstTt8irr5adrIPwyI5pb7+7Vli0MNOUuTa
 YcpM5UV9SScqzY1Vxyb6YN2+yPr/4CXyH2FZeSlSwICrqoTII/4p1Af2AKQMJ5B1dJKNSy6yR7r
 208XOR36L2Pfw79CJTw==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b1fee70 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=KXGLyoiwQHmIBpZKRX0A:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: nUGDwZddtcX0V51Z9ah26tw9-1znlNXI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfX1W/R2pfIrh3u
 okjIYI2X/e0X/SkkqFaLHt/GmvA/MG2LZ5hWnGUnyx84WVV23GPFLK+ogR1cyXQf9dq7sSlp08R
 BaNhBB/QgT6l6rV/a3tAKIBwJTE1o9Q=
X-Proofpoint-GUID: nUGDwZddtcX0V51Z9ah26tw9-1znlNXI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140053

On 12/4/26 2:49 PM, Hikmah Gumelar wrote:
> The 100 MHz entry in ftbl_csi_phytimer_clk_src selects P_GPLL0_DIV2
> with a divider of 4, leaving gcc_camss_csi0phytimer_clk stuck off on
> MSM8953 platforms.
> 
> Switch the 100 MHz parent to P_GPLL0 with a divider of 8 (800 MHz / 8 =
> 100 MHz), matching the downstream MSM8953 GCC clock table and verified
> on MSM8953 hardware with CAMSS CSIPHY enabled.

No, the current table is correct. The div2 clock definition is missing
a CLK_SET_RATE_PARENT 

Konrad
