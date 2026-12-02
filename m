Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796198780;
	b=SspjqXJsVEefABo6Du8pU6S+Xafe/p3A8bjDyJ8dOMW3zCxd9e6ZkgDpqXvonJCD4hv7
	 nMKQHizn9GUxGOgwQJ4JJt/vGQ2QqCgBdM29qmXmzNbdVnaTurSJMoEb+ot7nWtleGyLe
	 ktg9rKqhuj9OM7isDZYQ3Sz23zNqEMqN2gNuqUWLA3Te/ig9bcVhJ6sJWdC+p6nUDa+J6
	 Ym8ZrIS0wGp0vmkAyAI7xZohfAze0PUeh0lUWLnn4xTmkm6qbjbacdSlTgMww/XkwA5wT
	 OH2FPcu89G6AD3QQblBxcZevI/nKqXldAwqTPYpUDj4A6v5vbOMU+ZsLWHStlVB9nXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198780;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vdPeOEaewpg2Qop/r4VVl3Kfx2kKUqnhazvPVVCfJ2I=;
	b=xDd2k2LToCMi1GLlOwlK9vX4+tPnHrwxMXy8hH+4dLLg7tPYigA0+0zBzajoBtg8WZOm
	 scRDvMY2k9ogKSrIehoIqE/4B35iC9bCV8WbePZUI1sp6IrEPnlWw57wkxEXyG7JPJqTD
	 SunEmcED66TyPSb8/SY4hnA5N01EpzinKVb7sPGq4auWrWjMtcQulXaW6+VYreawlxiOY
	 3ZhuryI2irax8rxklObK8vDEMj3uv8LBx6qVURg2NUESnR5ZTv4EXXtpwJuTUKX4D0Kt1
	 TY6qK0PVOs4Wm6IGeyS1+Kja0Sws60s6fdGBhrTXk+rtMWLJP4ToMgfTpwItNtLUnOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RAPDEfXw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fja2i5VS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D642606A329
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 08:06:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D642606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RAPDEfXw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fja2i5VS
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p6S02382915
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 08:06:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vdPeOEaewpg2Qop/r4VVl3Kfx2kKUqnhazvPVVCfJ2I=; b=RAPDEfXw4avDYvaK
	6b1D2eSoZpSS4VcEXRzWhh43x9lTRAr8qZjVu5+a770h2CimK8N3j448IGcnpyea
	5D00MllLUOjTokxtXhs9l5X92Pm4zdb4Cetc4mvVihEOugacWP6d2vVUc9hJtCxL
	Iu4JXiHW7T1GLK04lukq+LccJK8BkWv1LAllRyUhv3OeIpuUIagkGSVaes6RzIGu
	/cHquCrHoOkyveaLaJj7NYV8sSLC1iSswRPAIC80hvzfTKCLbi+VyHhUbCxCunhX
	TeqZYrJMLzOmQuV7mu7jLVFhiIht+Y3WSZt4OmnHwIm/BDhoflBKBzCJ4g3NzCmX
	b9qahw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9j7ym-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 08:06:18 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b7cc3f8a4aso9200662b3a.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 00:06:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796198778; x=1796803578; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vdPeOEaewpg2Qop/r4VVl3Kfx2kKUqnhazvPVVCfJ2I=;
        b=fja2i5VS5UYtb8jkr0A9eNAMVQwcU4IwUECnfqVX8YDVbi/QF65iB6P+kgBGWdrpc2
         3mYBKIJwpiOPjJJ5vNugUCfq793odaRvoAATEqh46KmuHz5z7vkc79s6da+ALJYoAsGX
         rU/EschLpAfTQc13taO/Ox0QI2KIvFQ6L69OiZXzlCKwOd4uvEgc/5JMQbqUXBmO46yE
         0tj4Tc/wJfPU5coBu/hduynOZExas8HreXK+ZolFfjGVF/JeEzSoGpG6rt9PRHVYpWTA
         XEHzr+OWsdhIQMXgnixL0gweYwdlde4qgSZ2lKlpoUBKa+Dip8lhxheiIXsoXLVv2IK5
         NmIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796198778; x=1796803578;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vdPeOEaewpg2Qop/r4VVl3Kfx2kKUqnhazvPVVCfJ2I=;
        b=Ik8P2sCXhtynraycGQCIE+IvbQQiIJYnLxmgeXZcfj/MBHnqv7NGWl8XlWzL0gzRCt
         o6c2pgOfVMWDdZxdoTnmWpymyZ0fQ+OUQwSAkev/tUo6F32pSrGExNLE2eWKZ+nGrAAV
         JjvkBysjfm3B8WWc2DuKXX5QqpONJ2XhUEEPy1gDCKz109OwoI7+lwxU67T59HSRBIUm
         ZviScCmgdFHq+EOUWByX/x8Fkj13dUq1TZ9UZhKTjsfc0EQguKoRmodOHfA6RnS7ukEd
         ObdscqcRoXmo2wDE8TniI1UaqJ8sLwj0B2CYMyyn4kU7d02lxtF+Rkx9qv2m7cTU8z1Z
         4z7w==
X-Gm-Message-State: APuU4Z/Suk61WliZITaUJVmnG6CxVFZhImQzG66khMWzARufLpLXuzc6
	cHqhJ6/mnbEsx5lcj0rH5dh/jj4wieCZI8OoZYGGuzzXI0NTVaepG5mjfGeXofB30US1xin7oKX
	WuMYunaClSgmtU5dW1WmYFRrAk1dIzmk7957azAxkFLJmtxnqUgsVWTvMNDmeulyLXn+D
X-Gm-Gg: AZFdTZfSm/4YbtJQm7r3STAE7QO1J70W5h01YZlywnHr0hJjKSOsCsL16eZxDxB0Nwp
	lWqIxRjIyR81z5ZvNTbu7dzIvHrGafhGoiJHe4tNN4fACAmuKPMYgUYTQiyCMbHaMFGZen9ATC5
	E4vGiTVlyfYPEuks/g3MSyoREgcon8h7+HICOW14PQnS1/o8VxU7bGwgvZyZyqiR5xVbVsQW75J
	o3rwIB+KHWGzVztM3suvnZAsH/nadLRRTd1f3BXBn+YV4BKdhr8jqWuYu4Zjzgbuwr4Uoe/N1Hv
	4VGriKUlPe20LBnbgixi6050wK/pYs/OogxVoxvcmWOUuXnOcVur+zbHtBPpP7rXYx/Qdt/eDrf
	d4q/3XA1bZvCI/t3DqeX5lBHMu0wvHsdBulTQ/XR/g3tLqWBuGU7f2C/415Hy/pc2rrk4ieZiR/
	W3eVPnq/dLCyVYEJCzvcbfEsASAaa4ls5pXNPbAA==
X-Received: by 2002:a05:6a00:a117:b0:8bf:cc92:55c0 with SMTP id d2e1a72fcca58-8c87ca5202dmr35049616b3a.37.1796198777733;
        Wed, 02 Dec 2026 00:06:17 -0800 (PST)
X-Received: by 2002:a05:6a00:a117:b0:8bf:cc92:55c0 with SMTP id d2e1a72fcca58-8c87ca5202dmr35049575b3a.37.1796198777227;
        Wed, 02 Dec 2026 00:06:17 -0800 (PST)
Received: from [10.133.33.228] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8d329855224sm9544036b3a.38.2026.12.02.00.06.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 00:06:16 -0800 (PST)
Message-ID: <3d91105a-2643-46b3-9448-ad92690ee03c@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 16:06:10 +0800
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
Subject: Re: [PATCH v3 0/4] clk: qcom: Add NSS clock controller support for
 IPQ5210 SoC
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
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
        quic_leiwei@quicinc.com,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261116-qcom_ipq5210_nsscc-v3-0-1eaf92698379@oss.qualcomm.com>
Content-Language: en-US
From: Jie Luo <jie.luo@oss.qualcomm.com>
In-Reply-To: <20261116-qcom_ipq5210_nsscc-v3-0-1eaf92698379@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b0fd17a cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=wCSeJuCzoy4qADlHsm0A:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfX5jwOjuwPdV8j
 phK0SZq2RQvN3ays8nOEflMT1GYz19x/u3Fw/8QPoPJ/hyIawMwWPK4qLA+LZnp8YNXoIjC1CAc
 VAU4ZW9kSuyHnc9ZRgCTi1GkbuGG9ZE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfX9atISsAzacx0
 pwij5F2xMfkZfF4VA5KnF3xO4t0/ky7DxnUebeuCDOpJQeV9HzWEVAo6fZJT5uQi42pjcG8ULp0
 1KUSoYVURcOlm1jS8UPM+1rTcfIkyMNm04/jzBv/LmkbNyZMT65HcxcWvUF4xnxWrcMoQ3R+eJA
 HUtRvXFYvZB6S2Z5b4J4yxaz2KSVo54BFQnGjqV9eMBkCx074E28pyDC/KZbnJryPseQu1OSz7E
 vAPeRLIqXRR0kt9lgrvIosuAEy8abVubJCxnNlpK5Cs5xIP3Ulv2L9kBU70uk2jOb4F2+72vua2
 cOhFgBs//vWBvHzT/U59BfTxSuqcQiMjg98lxZtZjAG3nzSyhrDAegLFlhtyAb7TJ1RN081p70a
 Uequ0Jv5zfVVEaow2z+P+DvOpfYocm0bzl24PFWddJU9Xs0fF0Hvef8RPER5jM6Ux85nVN3OfvP
 rqbhuxSlzqQ9s2ihcPQ==
X-Proofpoint-ORIG-GUID: J2Q9mgYNlnLcuSkcQzcRoTq9o-lZ_cMq
X-Proofpoint-GUID: J2Q9mgYNlnLcuSkcQzcRoTq9o-lZ_cMq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020032



On 11/16/2026 6:19 PM, Luo Jie wrote:
> The NSS (Network Subsystem) clock controller on the IPQ5210 SoC provides
> clocks and resets to the networking related hardware blocks such as the
> Packet Process Engine (PPE), the six ports, XGMAC PTP reference clocks,
> PON, EIP crypto engine, and the SoC-integrated EPHY (2.5G Ethernet PHY).
> Its parent clocks are sourced from the GCC and CMN PLL blocks.
> 
> The NSS NoC clocks are also enabled to use the icc-clk framework, enabling
> the creation of interconnect paths for the network subsystem's connections
> with these NoCs.
> 
> The patch series is organised as follows:
> 
> 1/4  DTS: fix xo_board parent clock to ref_48mhz_clk
> 2/4  dt-bindings + clock/reset/interconnect ID headers for IPQ5210 NSSCC
> 3/4  NSS clock controller driver for IPQ5210
> 4/4  DTS: add NSS clock controller node in ipq5210.dtsi
> 
> Changes in v3:
> - Add patch 1 to parent xo_board to ref_48mhz_clk instead of xo_clk.
> - dt-bindings: Move minItems before items for clocks and clock-names.
> - Drop CLK_SET_RATE_PARENT from the XGMAC PTP reference dividers, so
>   setting the PTP reference rate cannot reparent the shared PPE clock.
> - Collect the Reviewed-by tags.
> - Link to v2: https://patch.msgid.link/20261111-qcom_ipq5210_nsscc-v2-0-7e2c1dda3ed2@oss.qualcomm.com
> 
> Changes in v2:
> - Use RUNTIME_PM_OPS() and pm_ptr() for dev_pm_ops.
> - Rebase on next-20261110; drop the CMN PLL DTS patches, which are now
>   merged.
> - Link to v1: https://patch.msgid.link/20261105-qcom_ipq5210_nsscc-v1-0-d4fcb5c32b51@oss.qualcomm.com
> 
> ---
> Luo Jie (4):
>       arm64: dts: qcom: ipq5210: Fix xo_board parent clock
>       dt-bindings: clock: qcom: Add NSS clock controller for IPQ5210 SoC
>       clk: qcom: Add NSS clock controller driver for IPQ5210 SoC
>       arm64: dts: qcom: ipq5210: Add NSS clock controller node
> 
>  .../bindings/clock/qcom,ipq9574-nsscc.yaml         |   47 +-
>  arch/arm64/boot/dts/qcom/ipq5210.dtsi              |   42 +-
>  drivers/clk/qcom/Kconfig                           |   12 +
>  drivers/clk/qcom/Makefile                          |    1 +
>  drivers/clk/qcom/nsscc-ipq5210.c                   | 2201 ++++++++++++++++++++
>  include/dt-bindings/clock/qcom,ipq5210-nsscc.h     |  106 +
>  include/dt-bindings/interconnect/qcom,ipq5210.h    |   18 +
>  include/dt-bindings/reset/qcom,ipq5210-nsscc.h     |   60 +
>  8 files changed, 2483 insertions(+), 4 deletions(-)
> ---
> base-commit: 84abb955b1015477aa11a96e2f3ac1b938b77f48
> change-id: 20261104-qcom_ipq5210_nsscc-fe4b2c8d4d18
> 
> Best regards,
> --  
> Luo Jie <jie.luo@oss.qualcomm.com>
> 

Hi Bjorn,

Gentle ping on this series. All patches now carry review tags.
Could you please consider picking it up?

Thanks,
Jie
