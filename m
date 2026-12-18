Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582742;
	b=c1SBflPHlztNe6DER9KawSZtlz+MilPMf64sY98nMJBQ4biwawyXRoH30V2j19leCYaj
	 0N9nmhuNpo5lNO9O0WmPdT8gUq7/xRAnyKIyASbJo3gAjSMQZNKnwPweGpxeTLWxWA3y0
	 CqVDFmDCVkyhN1ebBgfTYh77si/A5TRw/sH0TBG5OSA/TQoBH+pgLRkV9OicMeTTcPtAM
	 e9xCOjttyoHIW4AjJEcmbabM3F1HDbuWI6YaQb+V27OhVztK4x1lkHhWzXhdIED8HZFfJ
	 fPo0zlYE9OPJMDq7cNcYr1D+tSBUqUxQlIlAz2Tg+ue+K8Tma7nhYb7Flyry/UPhtyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582742;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2/3xTaFxLfvfOaYmHcliPXSaMUrxtIED5DPln6cG2co=;
	b=P2Y235uPuUwkDMk9UMMTDgxUtZvEJmWNzjkll2azG5rkaUsCj0qskRLLsx0ZJ4LtEfPZ
	 VH4r9tVl9EGDAPHxDMrAsROo2UpmiDTivy4hdhjPZcqQDpxfWfTks98T/M7et07zzHQng
	 7KoxMxyZq6K/CnXAsvy8CdAklsxluJtzX2l6QsLYlfOX284WNk7uBWm3Uc13Ga4irrWff
	 ApPiFkejmkQ5jZFI1QBL1jw/FLyPsa8rzExuZtPG6DKMfRuXUpfnfwStM36IJpjVyhQ4+
	 OjbARJsca3Qd7SlaykQe7angc8cliVGUBgb6udO27SUrJsSvk+bCfZFZF5caWHRn0NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TYPa3Xrp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VWzhUqba;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AB03606A680
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:32:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AB03606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TYPa3Xrp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VWzhUqba
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Pwj81470343
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:32:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=2/3xTaFxLfvfOaYmHcliPXSa
	MUrxtIED5DPln6cG2co=; b=TYPa3XrpQGeZOCB2c0NBFjxl+7Kdix1KntxciOIs
	cwVyekkTz8e4Dyhh7EgGmFc/4InSeE0jL+Wz7zzV0/3Q1wt7lu/4hSayE493dEVG
	RsAR4IdJPcRVxX0JZSY8QAxNTMOLy6tghh3rZqetg7lotAIPumwyjZbV5/YMVFNP
	SBpffJ5zAM5EuQzbTjOFReVs9MGfxq/t7vvdtN0n1A406bphSbttpgaHqlYXRfFS
	OhiXz6mPO3qzIWsT5uZpdZRDbIhC6v3DkiHbLyPWspaXiJYUNSzLfHxxm9NYtad4
	UkyCkZGkbnrshjY6YDD1qS9sSCy5uQ8m5QtHW5O3nXMerA==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum59bya-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:32:14 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9242a5e4479so32311856d6.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 00:32:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797582734; x=1798187534; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2/3xTaFxLfvfOaYmHcliPXSaMUrxtIED5DPln6cG2co=;
        b=VWzhUqbaCGGW0+ElGNuXUrrEtDDL0mdoPiD3CXVsUosqckNpuZxx4I7J2qrOhRkcp8
         jGJFGbPBCiT2QzgHq7Oi1pc1TIqVSMhAe5mklkhf9vR1yvn23WWL52n7v1S1Si8Lmh5n
         Cw49Z4+lB8QY5yJjJfwLIvKbBnqCfOBNUPK0afi6CIz7bzABHn+8oodZKe5FN1nskzmS
         eBialhPNkLRllHzZaYmPkeR5EiwFtYTK0aIcBFfolHhPHqMM1dqsUWFm16sKhWtaF0Sq
         O7KWbMcM0rnPU4GtIksy2MIv2p7NcUgfi+B8+X/r5oFrvk0AVqsJKPQ0r/7kXvTnRW7S
         PYPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582734; x=1798187534;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2/3xTaFxLfvfOaYmHcliPXSaMUrxtIED5DPln6cG2co=;
        b=ky674h6DpblwfpDh/54nuMx7qcP+YG9GA0MWWPpokS/aQmp70m1kk5JG0byMGt+dOu
         VEYxXLymADkYm/1FhzYiFdvFMPo1IN+0BXx1kvTx4Hrv0bLcnFVt1SvLZ05xw2zWGplX
         0kAchZnGq4m/iwd+ZlC0q/2eoIYWlthotVeEMyl9ICIHzlKU8DB9xY+K6kBkETPLQ9Jo
         Oxma5jRnDGidKqGLgYVtxKI/xcPsvjp5GG1/D7Azkak9rvqzClsnOKyPIC6tlPWnAuAt
         oFl9v3cV/jNzvOxRQXkOFZ9aiW/f4AjoA0JMNVmk2YOklc2K9COJoYvEAJvN/t2eZCQp
         th3w==
X-Forwarded-Encrypted: i=1; AL+hErEPSvscfbjtlzL+R4vDZFME+8AMrcyDWVD4VRkaKBbjBx+IFEl61CpFENfD3wd3IISsycIF3Jb1/f3TbA+B@vger.kernel.org
X-Gm-Message-State: AB4q+uF0FXkg5Yidz/bxWSZCx3uC4vE3Ba7aXHHOuZE/5b0KmdBJB5Ft
	MxXAJ0sONZyKpZ4S0cqAzzaWqCuJKjUIZa3G81laiZhSz7iStb/4yqjhRrvXNFykOHAN5hE6KHv
	UCpWeq786xuFDN8cCK6PpSSY9B+HUHHbnc1YXURParDMGH+tgoaXbvPyRCWmA3aFf8EDXvnWr+N
	UW
X-Gm-Gg: AZFdTZcoweNMNB2+kl1RyEIXPyYgzqRpoRWnvw+9Q+ufSMM199p8SM5T4O1t02eOJbJ
	jqKXDweeufS8o2Fp6V2gSZSI56acq2gTHcKhxYjaiZ2+lLO9U2ND8YQ2vIB8HXv5qk4yMMpAZZ7
	V1rRQ1GIp1EsKfrZc1Iwjb+RfmE+zEsJXzKtHBo3QSAX0UXHDDDxJATXCQH+J+NB1NAEiolq7IM
	CX8N4/dI7o1PKUVFKglA9E0UOMql/mKO09sHshN+56ennTBC8OElFeP7JujMHUEjcn8PRfkRFQY
	un5uoCHZC7UIvmDVae6QaAlBb8ylmxDsrna6Qb1Z2Kt3fDeDqqWSbwRrai4oevpppEr5rKtBXzH
	s8QFUTOK7cOuAmMxzU6x8G5wzsKZKKNkN6uRQZVkuONIZGecrco6YVqgpLW35XPKXSPyJQDUyWo
	k=
X-Received: by 2002:a05:620a:a813:b0:947:832b:5527 with SMTP id af79cd13be357-94f11b01c44mr694976185a.42.1797582733843;
        Fri, 18 Dec 2026 00:32:13 -0800 (PST)
X-Received: by 2002:a05:620a:a813:b0:947:832b:5527 with SMTP id af79cd13be357-94f11b01c44mr694973585a.42.1797582733169;
        Fri, 18 Dec 2026 00:32:13 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7cesm18146279f8f.24.2026.12.18.00.32.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:32:12 -0800 (PST)
Date: Fri, 18 Dec 2026 10:32:11 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Shawn Guo <shawn.guo@linaro.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org
Subject: Re: [PATCH 1/2] clk: qcom: gcc-msm8916: fix the 3.072 MHz I2S clock
Message-ID: <tg7g6wb7stnrueb6g5pyhn4lfoalba5je4ovghpbvjdqza2lm4@mfxxvhrxvrwr>
References: <20261218-fix-msm8916-i2s-v1-0-7bdff80d3d1a@oss.qualcomm.com>
 <20261218-fix-msm8916-i2s-v1-1-7bdff80d3d1a@oss.qualcomm.com>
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
In-Reply-To: <20261218-fix-msm8916-i2s-v1-1-7bdff80d3d1a@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX+A//DsqJ4Zy5
 JSrBVwZD9nnFqn2eWO/L8k2I3QdkKmI5bBh9GyhWJfToprYV7jGAPUmN9GxrdFL2LJP5UsW0yI9
 hk44JttY45MzLZc1p1BJ+mMPfO9xUB3Sz8i5hTCyJUV3CjL/hrUJ+Vv5TO7TPBmnPEIhwsIWT5M
 Xe6unOdn5iQWOkSLWCPkfG8sUowjRrTgGT+pJrLnjDCpPKcdGU2PrOTFKCdfqJiX/VztWXlUdnh
 5jw/XDkB+VC8HP5rUktqZPIMmResAkntbt1QBQ0Ew41idxuyKzTkZ3ZkRdogLjLENPQqlrnwRRz
 ndVC6UesIzSvM9LWJdgqrWXJTvG/MUfNol7HAuDrUNit9hXqjkO/GaL0JFz0ZtYMeF481pZxfE7
 h2jv7toAuiUHANV1ztDy0NPcX8NpIJou9ILFWomn6D7DWpHghTUl2YKK8I25BCVEZGcln5QGSGc
 CUVmZPs1A1nb/3ApxaA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX9P5Evjb4qzVI
 OsBsEPoZgJJw7Vyl5/dLjcAORc+MfAwWbLCZjv9tNXpy2iqyW2MFyewE4rKepMVdyQrwZ3DWg35
 hfugMyjON2TxyGuMmqf6t+QEIuJOxKw=
X-Proofpoint-ORIG-GUID: QKQKh7VpS99p2ER34MB-OnronLtUExqR
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b24ef8e cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=It5EtbB88StjUd8BbtEA:9 a=CjuIK1q_8ugA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-GUID: QKQKh7VpS99p2ER34MB-OnronLtUExqR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180033

On 26-12-18 04:59:36, Dmitry Baryshkov wrote:
> DB410c plays and records 32-bit streams at 36 kHz instead of 48 kHz, and
> plays 96 kHz streams over HDMI at 72 kHz.
> 
> Both need a bit clock of 3.072 MHz, for which the table has M/N = 4/5.
> That is too close to 1 for the MND counter: there is no suitable D, and
> the clock runs at 2.304 MHz.
> 
> Use M/N = 4/25 without the pre-divider, which gives the same rate.
> 
> Fixes: 66d76e92d34c ("clk: qcom: msm8916: Fix i2s clk rates required for mclk")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
