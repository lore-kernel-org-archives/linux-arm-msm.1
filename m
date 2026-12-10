Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884172;
	b=BzwtH/BhCAAwc/5PoXuPHJfn5FC3y6JsrB6nI+xB0o6vpyar0XumtryytiI0ZIDPTR4M
	 bne/FW3TtMyW1hMR26PJEXRHk8leY7I+Js4CzJAZyNnPPZElX4gZ2Do7TMb8NoShzpiZe
	 ufI6X/yj8/xjcVtZYX6lLrk2N0x4WqIAJeWJGih1FHNskA8aIxL6ZYH3h0tXxZSIKrPgN
	 nLtr5hXupn3egWqEq5gCDcNDeiN4JEmrEiiEtaPadRKFoPYALcenE2eelU2fL4+SsTDRg
	 Ts6BavwPD7hABW58TnW4Jis9/GpJXlTZ6uqpAUtDoA0HV/xx31w5lZ/0b/ABiTGv11A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884172;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eFI0UbJKR/isQdX7LRBZk0QqcFxAtbd+sFxVPTbqKgk=;
	b=od7okNhdI8M+9uvSfK5fkbDNiHi2F+3amrY4Qx7wIYm2abHjJT3bow9sU++GinigsDe0
	 lC38SD5cip1CAbkPOzoq+qYA1DvCaiuPUj6Q11fynA+TlL4Rh3XidEgZWD/3kUNeZFAuU
	 gb1gfXgEjrjdLPm1cjCXON6En/jvgCpkwx5JPLSbz1GIfi1pbwhG2YpWBdKjkw0b2e0Re
	 uFGIcdtc026y/nQkJRwjvVIWH/sCjvUplTnGgsjk4uYX212N+kxRVo/N7eACIIdAdYZZg
	 2C1nw0rESmh7LwhF6TQnOBJw12qf5rXah00LEKipFmPSBr1D1TWiNNH1g2qsEuAh3yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b2V56qye;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KCiExdv+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9996606A329
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 06:29:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9996606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b2V56qye;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KCiExdv+
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA2i5da2019511
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 06:29:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=eFI0UbJKR/isQdX7LRBZk0Qq
	cFxAtbd+sFxVPTbqKgk=; b=b2V56qyeebkAncLivnKpANiVdL/I9EuwrMSPyy3J
	cZDMn4Nd+Gv1gltpycxUDrY7Tmimycm0x38GDmkQAMJaunxPu/7TLNGS7Xu8+hwZ
	PFq1o9q9kCpHmisi7DSX4rYkU+neladivk5gQqBXPEU4k4pIaHM7/zYxpqI+erVO
	Qw6h1rS1WjZ5UCLhsT7GrnFt4wO6V/4k2OoVB8gwqCfoRgn9MKHrsEx5YDgmSh3d
	cBOssDwoPhyJRlwV33Ol2Fqz6TNzS0GH96MfqmV6CXS18kL/XqB3GTvnO7EFtBLW
	rH6tgD6bXzhh4et3MzhB5byoEUH2Gr38vtI/laoVfSBF4A==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pnbnxa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 06:29:30 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cde02b50dd6so472059a12.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 22:29:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796884168; x=1797488968; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eFI0UbJKR/isQdX7LRBZk0QqcFxAtbd+sFxVPTbqKgk=;
        b=KCiExdv+JIyaj05/pFYqSGXuhEK7FMCa15jXVleD42m5E/sN0AkSSodU3jsrnYWxTn
         OjuSUjOlWHcrjn2EENE2XUGM5ha1RkQkejO2v+twPIuSohUJw8SlpmFlXUMyo75UKsiK
         3o92u6P2VS+FK4Y9P4UgGWXq3wCt1x3N/dh1Bu1AIXR0D6jy9rs/umbVWoZaGz2eonR0
         F4fzgR/ofpwmk9xHgfw61YIyq36j+ZF05X7SdpqUSO+iz8d4e8x22Com7Ww/SxhCBTfd
         Z4Iii5HDa9P42CRsY915GjU4+ZIv7jnuiMsbn1kYpPdKpvyRy8Kdx8qH0CTZHzE9MKpx
         KyQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796884168; x=1797488968;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eFI0UbJKR/isQdX7LRBZk0QqcFxAtbd+sFxVPTbqKgk=;
        b=iMXbhq9KRQZz98mDzWjywV5n4Pu4EDf2wo7my0YBDXTn9QyMaQ1+1ggsKIP17KZg2g
         3naM9s3df5OtQsIory8Zyhyjd3FRDdvDvClKt34drfNCW9/ZByK3wbcPTCyOrE1njyaa
         HXF8MreJOds2M44G0VjmJQII4TCSgccrXP0bq+JkHuHsEIKL8I+ZJen9IPVBK18axnir
         MX06cCktHlPtkibW6MrIguMPVhuY98dEOt/wocowuSXSiGWGd89IUlmTu3KHyQc248bD
         yrjR+VEOnlRNm/L/rbpUa9sh/7po+xP0/tX17qf/xurqeKXm6LbCd1qV+xzAlY5JiXrV
         V+oQ==
X-Forwarded-Encrypted: i=1; AL+hErEeBjX0gGkyr/HsQ1RZNy6z1rgWZF9WS+pRVZqgENWeC94oFTF+/3F06fAkoqs8CWYG8ymhfa2g0dZoPLGF@vger.kernel.org
X-Gm-Message-State: APuU4Z8XBkcVNfpWHhGUn0DdeuU28qb1JHoC745m5Pzid6A9/FyXLZzz
	oZJN7uoPjG9nUSecCsIufTI7Cdz30N+ONxLsCmqpJh8KRsuolnWIURAiYwNcCB5ajf1fqhgAyq4
	ZOVCBGCsgqq3TrtTsWNPNZvNdchgSVS9Ixc4JyCFBlxbsNonZ7wNMU7pLEugCiJeAyECcprrjCq
	m9
X-Gm-Gg: AZFdTZfLoRYMZezuAWmp5diwmrqPrT3WJhjflgSCDMKFTLcNjeOJo9soVbEzj+o+d44
	0tCAysVwFSBCq+X2CgQgF9Ppe/+ZRkzQhSns0E8Q9NitygnLygoz0B+fC8RVkTHioPhcEITx60B
	4KnXOLxJiAV4lD38PGreGC1NW8TNQWPR3DF01fk9n7cwNY20W7InNxr10N4sjho8jNBllHqnmAH
	3TlgUtN/i6VNaWD43I6HII1iUj/Kt4XrFOiLctILoi4DNmD5FCaUm+ZS1PdQiHfBa9mLAxtLbcp
	09ZLxaS12CqNG2CRddLLJprO1on2q3sn5TnBUoOf9cIPwRj3oTt0SJR2dGbPXDYqwHzFIifQ6EF
	3wA7F6QxrCZaQ/fDJ+oiY3hqK2ebX8caWqY50nJ79xYjM73KI12T2jO6flGqDeUn1j/KOeBYiX3
	lFrvOB1zgJJPucT+o=
X-Received: by 2002:a05:6a21:4d89:b0:3e2:91f1:387d with SMTP id adf61e73a8af0-41dae6b2f47mr1298750637.19.1796884168487;
        Wed, 09 Dec 2026 22:29:28 -0800 (PST)
X-Received: by 2002:a05:6a21:4d89:b0:3e2:91f1:387d with SMTP id adf61e73a8af0-41dae6b2f47mr1298724637.19.1796884168028;
        Wed, 09 Dec 2026 22:29:28 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1746e81c0sm2810056a12.6.2026.12.09.22.29.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:29:27 -0800 (PST)
Date: Thu, 10 Dec 2026 14:29:21 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-remoteproc@vger.kernel.org,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v2 1/2] arm64: dts: qcom: nord: Add EL2 overlay for
 remoteproc SMMU mappings
Message-ID: <axpGwaUF08fGOtHN@QCOM-aGQu4IUr3Y>
References: <20261203-nord_soccp_el2_dt_change-v2-0-93a7dfcae3e0@oss.qualcomm.com>
 <20261203-nord_soccp_el2_dt_change-v2-1-93a7dfcae3e0@oss.qualcomm.com>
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
In-Reply-To: <20261203-nord_soccp_el2_dt_change-v2-1-93a7dfcae3e0@oss.qualcomm.com>
X-Proofpoint-GUID: C0fIEo0tKHuq6UIEm_ijz6KnOKtRpZtb
X-Proofpoint-ORIG-GUID: C0fIEo0tKHuq6UIEm_ijz6KnOKtRpZtb
X-Authority-Analysis: v=2.4 cv=W+etxhWk c=1 sm=1 tr=0 ts=6b1a46ca cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=Rtikj8gkjaPrLKLVVY4A:9 a=CjuIK1q_8ugA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyNSBTYWx0ZWRfXxxcZ2Ereo7nY
 +KMN06AiJLfzm1QSKoukMWoKgSwRp8yyNW+zx47kB0RvHEiSiFRz6y1bvGZh9WI0m3GCDEXOfnE
 fB4GpL56/hWOYrEbmvFzZru5i9kyydI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyNSBTYWx0ZWRfX0qqGs9hqfSlw
 ymV3tBYUSewlFNuRremBVUK5Bse3vLwdmgDrwnE47LdPDqPbYmkq83LN4TyV1kj+com/t7+vlxx
 ZZWLmQD54e52SkWl5sfk0OrlQVPGt/+zOCEj2EAbgpZxk6Nl6Pe/pFQ5Gp6ibI+8nn3JwDe3Lgi
 p3H3NHHTOTH+DOL6Ka5DhcNRWANWInlUWN+dhj/+t/CSinRERFdn2Ce2IvV7Oc5QjCBYsyht1j1
 H6zu9zS3JvsOlpiW5Oakmw5SuiLi8wiwUUizItGbQGSSp4fkHHH92cdHUEGki3Hsh+xG2eMEXn9
 5GfJMKjRoFexsTnSEHvaSz3OwjOeL73ceZFttSQCDVTvIHhBixJVgMOztHFdzuTPvlcqKu9j38c
 rGZARpUuzDponuNYlIUrAZ7/PnSR8bs8VRhdh+8iE98YuXu0YuWEhnj2AHpTVn5YtQFU2aTvVi7
 AeVd9UhYQPp5HTrkvfQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 adultscore=0 malwarescore=0 lowpriorityscore=0
 phishscore=0 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100025

On Thu, Dec 03, 2026 at 08:23:24PM +0530, Anurag Pateriya wrote:
> Nord boards currently boot Linux under a hypervisor that manages the
> IOMMU streams of the remote processor firmware. When Linux boots
> directly at EL2 without the hypervisor, it owns the SMMU and must
> describe the remoteproc firmware streams itself.
> 
> Add nord-embedded-el2.dtso carrying the iommus of the ADSP, CDSPs

I can understand that el2.dtso will be used by "embedded" boards only.
But from the essence of DT describing hardware, I'm not sure we need
to have "embedded" in naming of EL2 overlay which just adds iommu
description for remoteprocs defined in nord.dtsi.

I suggest we simply name it nord-el2.dtso to stay sync with other SoCs,
including Lemans which has gearvm vs. embedded variant but also names
EL2 overlay as lemans-el2.dtso.

Shawn

> and SoCCP, and apply it to nord-ride-embedded and nord-rrd to build
> the -el2.dtb variants.
> 
> The base DTBs are unchanged, so the existing hypervisor boot flow
> is unaffected.
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/Makefile               |  8 +++++++
>  arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso | 32 +++++++++++++++++++++++++
>  2 files changed, 40 insertions(+)

