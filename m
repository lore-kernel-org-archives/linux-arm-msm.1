Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337793;
	b=G8vt46OTXXXnM9wCfYCAaW/IjTfN7KPIYPGWMaGNa2CdsDlkZ/xJ0eMkEsBrlBdWz7eA
	 efiXROOenZTn+dYxTsmDpOvHOeEwjnz991APp+ST4wGLqSLRVpwj5XKy92vsRS1QCsdwJ
	 l21o5XJpvWL0Ef7Qqd7gET52WnOlIY4o5JXjCW8G3vWRsW7f+ZJhQM5h5jZWSHmEYWG9b
	 JYhiQrLMaHFq2EgUqY+mx8Gp0+qi4q304qCLS2b3ecT5kPL0wetI1J9nfnaJdORqWFMPC
	 N7mQPvDVl6TSOC2K8xDFNg6ri1GqRFUTnoNUqUnHr//ZfQTBetYKZ6xlwz/9c4B0teQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337793;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=l5NQOFP5qYLLB4Nqx6KelFZGN1a5n1h9Jgko1fhQvVI=;
	b=cEEWzRech/kxtIdNq6/E2lHb7ziOwLNhGaMM2xghYglpUtNjeRQmwtMIHhe7PeH+OMdG
	 yIEKz/GsTfv6NPvFyx//ZC1OsYg03IxJELVRBacP8Tnn5IQwoevLrDXANqlXJRIXvzaod
	 QaBAqWrVpRcxo6osdohNnq6KsxHoh9vwzN1SB6bgJ8R8h8qieuElB8JMKuih80dhG2SHv
	 /Y6DTPAmrICfV2cjQiF05b7led1VTDsgPl3s2UbT3X5vHSuXQQ/LgVZi+C0ozSeMl50Qn
	 3WNCRsPKcgW9Lnbfta+6+jcVc9vhyZzDmo1enApFP3k22hYzqs/TbCSB+KwYk8Cyylg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A1UZLX+f;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="HC/ZSs03";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6C8C606A321
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:29:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6C8C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A1UZLX+f;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HC/ZSs03
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFAcXxL4029521
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:29:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=l5NQOFP5qYLLB4Nqx6KelFZG
	N1a5n1h9Jgko1fhQvVI=; b=A1UZLX+f8KVbYzb7Uq182o1WQk17w6/ozF4mo4pu
	Fxqy7R6KId1EKGkOk2FdIaN/+xQFG8t3hR7bpiIWGnLl6VerupkMx00w0hJ7WNhG
	v6F2RtI4+IHzZwD0DDujkCoOUQsqe8xgOSL7SPyoUhywYJED7hVpnxB1Mj3A3u+p
	9Fl9BpMdyW2Db+/P+1n5wXJw7dKiROqVq/7H6wjlw+M7V8u0JbphmV35z3vb0wa4
	BG1gtIoktkFBFS0uTmk7gu7FrzTHfE9yyFojXnylz4jeCyVd8lSRieAsnAAZ1KPp
	akPWXHFKmohWRHBior4rTtrld9g0AqRAaqV1l+8w+JrKWw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh09u7q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:29:52 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5602505b32aso6495001cf.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 04:29:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797337791; x=1797942591; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l5NQOFP5qYLLB4Nqx6KelFZGN1a5n1h9Jgko1fhQvVI=;
        b=HC/ZSs03HqNCyxXWmv3CQWuL51z5onTJ5zCDv52r7Yg1qomEbIHmD3NrA/u6tR0hya
         8mwAFn26aN+1k07uwEB0O3rQVSYYAJy9AxnoWadYplvie64w5ANONm5sHaIo3YDk5y4Y
         k+47WxqpqLeMmG7kwSAJN9UYvIkO+54/WUTP0LjfWK6cqR1rFnblKSv30ue7Y0Yr29Dl
         5Pqrkr6C91TBCeorvYaYmmZr3q3Uku4oB49QmtCk3A1xmobpoSefSrD79VajUPm8eeP5
         34l6M46rWp6r1sQ2/cwBsLWnCA6fdL3GJaOCF0t36AcSaXSzQMEAaJgN7LZArvkjC6Lu
         9lpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337791; x=1797942591;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l5NQOFP5qYLLB4Nqx6KelFZGN1a5n1h9Jgko1fhQvVI=;
        b=ROi0c/WUg2gZ2PhDfIbcjc/WjTXoUSXi2g5cZ3fQA6g05u52633gvPzcPjPjfl4eyi
         6ZF45f4nVZQ7ftwPFYYvNiO0xYlEVQO7KQG5wlszMQkafKRuqfaSJGtX/A+ycRlaM1ia
         61dzULL4aIEc8ghsC7Zxnqp3714bWRc1uePJE2dsat8mo2Ou6800+nuNQwz2Uv1KnAkF
         Xt9A6QEIpTpuo266s0Zw3fvFNg3eZBFw/Zwh1jFwAjIgvSqlic4X8bbmbblOd1GUrLA2
         GQaehHyyZA0Fi/2zZukvWuDYDHoqh2olkbRbek4uqhiRXnB6k8UMHStqhKs3X3OZz1rR
         Qb0w==
X-Forwarded-Encrypted: i=1; AL+hErFt6HuXvm2Fz28djo3XCH45e3y17DpD/6f9SiwhKLSTsYutCEzGk43pwhz5fwNTaMW+0RLZd+UvzJP7mdR+@vger.kernel.org
X-Gm-Message-State: AB4q+uEAHW5hV9gmPJHrxPmxG2nDxPB6UHWc+wgNllqQ0GmNzleeP+y3
	ySXb0erHPkzCDxzY3uJvHysnTLYufhhWAelIBA2qybzSBtUDHR4NjGH5rIC2H5P7ImaqcUYUzMZ
	am8F9qm39IlkmSZg4vC7RhXBQqG3hYYSO3On6RvvP1a9lzKT8Bp+Y+K9Za4iegHEz3U+y
X-Gm-Gg: AZFdTZe4MWSxFx/vdjU6SNFblNsz7wJ3A429BpkPeqQqgJf0XGBUHU0KglxwjuLTZV0
	6lowSM1RueC0KVBBC5sUAbKZvowYO6jjOInfjQBKDHQ7EYQGAWorQ9MmO/PmQ6XOfWnxEmT47Lx
	J3kZ8kFTHsh9FO/LoeMuCxPlkY/8w7WALS5t6f/uQXSNSmtwGc4CjMGIAXAs7aRSjA52LOm9XyN
	rNsUdpgG0Y3Yia5Nth7e9nLWgPYUg7cKAPGMulwLPYn94JVf8uoLc182t/vDgJGj0eimFrV/mA/
	tvFWMyvF6kVXkwodZ09tx0boeIbMkFmQfDSBeFKJSMdqOG/5MWx5W8DFk/7dVgAvIc8XMKt0QtU
	Runp6hsp3Ircx2H88HpbC+X8QPaLX7yoK04E2S/BbVnhUbpx4AmqGeH0i7Y4b2+TKixDRH2mO8g
	==
X-Received: by 2002:ac8:5a4c:0:b0:534:e675:4712 with SMTP id d75a77b69052e-55eab5b39b3mr138825101cf.52.1797337791181;
        Tue, 15 Dec 2026 04:29:51 -0800 (PST)
X-Received: by 2002:ac8:5a4c:0:b0:534:e675:4712 with SMTP id d75a77b69052e-55eab5b39b3mr138824621cf.52.1797337790452;
        Tue, 15 Dec 2026 04:29:50 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm68620895e9.0.2026.12.15.04.29.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:29:49 -0800 (PST)
Date: Tue, 15 Dec 2026 14:29:48 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Tapas Rana <tapas.rana@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] phy: qcom: qmp-combo: tune glymur USB3 PLL bias and PCS
 power state
Message-ID: <zib7lnrpjafilasjnzjobv3pvqjxiglvoseoo7s6jtxjkganzo@kxbqeulm3w3u>
References: <20261211060824.538995-1-tapas.rana@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211060824.538995-1-tapas.rana@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX5h83y6a+8GKh
 szObIflj6UVImZzCP/0UbIyK3iYO5tKZuny7Bzf+xfwmjG22uH7PWkiLeSu1hz6iqShff50gX+j
 AkgCU7ia/kSrZcnLR6PMpsbUg/5OfDmztE2ZpDeX3oXVp/7YyzLAo6+iNPpRKJcTm/22BSJlWUd
 PQETjDKX7oxA6wfzvwT6RyvmNoopV56VHtVJFGmsZaPFqrEj4MdS6+9C7BPEiUHSdqEtm1zPBvl
 V6KdUkHpK6sSU7gd2Jl9JzLN8ccAtmq8JNnATEmrNNY3hl+ZHC3pFxgCsYTzpKXyJXrGxk0EK6E
 CilPV4sJ+LzcxN9BZkU8hUcvtBC8vTDpj1OF8LB1cIuEJQT1WiKoLlvcgS7TH+1l276yh6tiIKc
 GRe+gP+sByD+IdxW4yXsW7yx86JAp/mTlDznQFFgSRQB3orC/cweSQN3wM2AiQfKawteW2/lpCO
 twWR3GIgWJN1h64wXig==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b2132c0 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=XvTTbcG2mKdhg7I4BuYA:9 a=CjuIK1q_8ugA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfXyftlJ/LT0CYU
 aq4KxJVoDO66ywpQnRPgXaUz6BzhI1sDax4LncjQ2G0Od+FBemffwMlUx1w/ypdFyVNelnhK1FS
 +oy6g3Mg826BGaMeD2tjehanHny6qHI=
X-Proofpoint-ORIG-GUID: OPO-P7w7Ng_nfI2TgWV0OKB7DloAb-Q_
X-Proofpoint-GUID: OPO-P7w7Ng_nfI2TgWV0OKB7DloAb-Q_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150049

On 26-12-11 11:38:24, Tapas Rana wrote:
> Two registers in the glymur USB3/DP combo PHY init tables are left at
> their power-on-reset (POR) values, which differ from the characterized
> targets. Program both so the PHY runs at its validated operating point.
> 
> QSERDES_V8_USB43_COM_CMN_IETRIM sets the PLL IE-branch bias-current
> trim. POR is 0x20; the characterized trim is 0x0a. At POR the
> charge-pump/VCO bias runs well above target, shifting Kvco and
> charge-pump balance off the characterized point and degrading PLL lock
> margin and jitter across PVT corners.
> 
> QPHY_V8_PCS_USB_POWER_STATE_CONFIG2 POR is 0x0d; the target 0x3d also
> sets G12S1_EN_VREG_USE and G3S2_EN_VREG_USE, sourcing lane bias from the
> shared lane LDO in the G12S1 and G3S2 low-power sub-states (P1/P2)
> instead of the always-on analog supplies. Without them the PHY forgoes
> the lane-LDO power optimization and loses the margin downstream blocks
> expect in those sub-states.
> 
> Fixes: 5b289913959b ("phy: qualcomm: qmp-combo: Update QMP PHY with Glymur settings")
> Signed-off-by: Tapas Rana <tapas.rana@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
