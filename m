Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812610;
	b=timJ4/E+jMSWeuxrwpj0evd5Cy9E6sa7ANpWE8tFoiPOdgJYqjEp4RfAtufUZsnPQPI1
	 B3I4flUBa5Qpb3vxSPvG8RAI1xrrGimix1CiHGatrwSD7Mt3dPc6pFr6iENdmaziMjDaI
	 Dp5XnRSFga5C/kpv0WHwUZqDPnfLGJWsVWK05WDfv3whVa4GddVDJ6/XVz85h9jRS5tDB
	 cg+wae0PTsS10eykXsDhS4zNYblhSPLrpTkQqGIPV7nV3GWxhFREjnqBGi50avzmyY8Q3
	 Imdlv7PYX4ysolUTC2aleh0+YcnHb2J75sze2JVLgUNrySZKRg7rdNe/5mEHBlI8A9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812610;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AF1o09hO+0x3D6N5zejuHkvJ/fwR5CusQVNEGFEjin4=;
	b=O94m2yWTsiyyIY23X7aqqzGJileWzj7QoiR2JiOWeh3PfEDghyccjq5bLYFEu3V/nNj+
	 ZtJTgHxsczqWlxfmo85ehSXrInadRrclQHn+PAs/yub4nQe3KGR1BSiHcza5T0Fk/MeQo
	 OvolTVISaB5ttZTn1POlsJDHug6yF4PjIcgV+k3pBXdnEi/xuU68H3xKRESrzt2QoNfE+
	 NHkRoUwCVXnpZlUe9w4BP6ZDyljQSZJ4FC3CH1Q5PSdhWQmIzuv6J0Jo4oxAZbULHQqYC
	 2rODGYFKeZMhW/TYy2X2WXEXFTAZ1YZ9DIhmu9FmGfhDLPLsmYIAcDdw9AlTKiJsN8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ti7WZiLI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MHujtxxJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D5D2606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 10:36:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D5D2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ti7WZiLI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MHujtxxJ
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASUJg3665882
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 10:36:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AF1o09hO+0x3D6N5zejuHkvJ/fwR5CusQVNEGFEjin4=; b=Ti7WZiLIAAAn/SVg
	f/xdvQ0z2ukq5QFOm1UV7E38IdXwIU4McaJn1sRka2PogRP3NDAST245yETQzOQo
	pcx8IsREOkybY83Er/6R0yhvXZFyCWmRIeT2lsfkxcKlZJSvAYQGTya0KerCeuEy
	bwYf/l1iIKrtGZaczFozcW/eMGio7GvwkIOzsPBSY49lSZCe+oGAToHomAtgqeyu
	EZNzMdPnVVxXDKBpKk/bLp9qs5K0+m62a7XX736y9f6E7sL06zus+1UKsiba3vVh
	riCw2VWHDkyjwdi371kuHxEVkmTdqNbuOUJWRmDb6z7bazbx/Fbkrc9qiVoSmPSw
	JPdMmQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9aa2kx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 10:36:49 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-943fffbc5dbso17433285a.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 02:36:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796812608; x=1797417408; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AF1o09hO+0x3D6N5zejuHkvJ/fwR5CusQVNEGFEjin4=;
        b=MHujtxxJhXyLFNA5N5Uqhrk7Aoivqzo4uYS3hXVX9/vFvnzCSFOhroVQswXj+cL8uc
         OsrxLFRlbwEYCX9SdrftYpG/xiI+xnN7o0RZ6atHdQQsjc0qbOnr/Mi2c6Ov8rh8zC0y
         4ka/g0tk9EKMauPNz2FRQxAsWdP5rTGjZpXCowMR2CoCRBKTkOckcX/MHyzbSAYGrQYd
         3aDrhqOc9JAspP2R673wYjGiQl1M8ErS5SCNWTilix4RWQ/LkWUipbkXitbV2hxh+6Pu
         TvBB7FcA9mqrpflZJz0O/UjcRFMRSWtiMF1zG/JV+JT5bj+LupTO1CeQWWTbkmROeKEg
         vtyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812608; x=1797417408;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AF1o09hO+0x3D6N5zejuHkvJ/fwR5CusQVNEGFEjin4=;
        b=P4sTrLz04doHsnbJV94rOi6Ukri0+Utu4O42j9Vo+kFPynOHCPmoOB7VBtvZJR78Nj
         mHLgeaJ5HqTK5qChlU5Ab5CqQ3go7fx9HtV00HtaxuDxmT/04QMhT2DwGf8OoldEwKq9
         7boDBxhSZ+DAC3AHlSvdh/KIoCxaaU4MB8dUOYr4ZiQj5104z9/qidLCPXWhenJ1ZvTE
         WHvf4sMkNVLZQkwaOcCpfZKR2rfeGFIugUgULbhuWkZ+4LXUozbD7fzggfqPBfmWoeHJ
         fH9r/KmovtirC5+bEwk1gRexVpOPbgNZsJOpF6/mCIQ8v0fkbednrSBqZxpX1wZjr531
         btxQ==
X-Gm-Message-State: APuU4Z+NTxv2wYjwtqDdQM/wi/94sKp8kpy4Po5otGWCyX0VhAYI6hVy
	8o2MPT97YHuctSi4daz6BuVzqB1Q+FFVtLRpuQ9pAFDs8oSVMj/y/ZTVstx3kVUMV+8XNJ68qEA
	RmbPERkuLeOGfqN8woHPP7xDVPy+dZvuQrt3+PRGhvqM+qFkxzQXuo4IkeeovL74k9Eui
X-Gm-Gg: AZFdTZd/lJUoDe++Ke/0/MJZnPnEL0zcdbSXxtYi7YOdM+Ehd+VfU2n7XxB/5zfWFU/
	zZQ9McOATNOru0W7fDpkWJtzT9B86+5g2r6hyI/UfHcdLDZXy1jyNiWXVM4O5Nd3ccQhpgZTL1a
	57WK01QWk/gF1G2Ba8SXuulmTZdGp6k0rVikG+RzTmAA7cg9hcGmGkBjzyWmMlu2/+9RNoGXRec
	Kbi6/CD8inj8K+3+Lak3fZhMnSduYoZ6zS0ghDQ5XWi/YGDs9MXeUk6O38NhWI+oSKWScfq/wLb
	80g0e3LUscBANeUMG5FONkrKYuXnjbW8hf3IwPn2U2warM8XdqA1b7gH/ZZrYzc9Hehxoyxk71S
	xn53822LUsFPWhPa8qLAZ8JN67Gtqkd+JrMHqwxYvQMsQ1RuWf/J9cU/pZjwH0fFDUmy8iA==
X-Received: by 2002:a05:622a:e4dc:20b0:54b:5752:cd94 with SMTP id d75a77b69052e-55e850776c3mr9464251cf.4.1796812608430;
        Wed, 09 Dec 2026 02:36:48 -0800 (PST)
X-Received: by 2002:a05:622a:e4dc:20b0:54b:5752:cd94 with SMTP id d75a77b69052e-55e850776c3mr9463941cf.4.1796812607926;
        Wed, 09 Dec 2026 02:36:47 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c10919sm66174766b.47.2026.12.09.02.36.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:36:47 -0800 (PST)
Message-ID: <4fec9ad9-e6ce-4005-90ff-7f8bb679858a@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:36:45 +0100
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
Subject: Re: [PATCH] clk: qcom: gcc-sm8750: Ignore PMU gating of PCIe0 master
 AXI clock
To: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Melody Olvera <quic_molvera@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org
References: <20261208-b4-gcc_sm8750_pcie0_pmu-v1-1-c3b030c5956e@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-b4-gcc_sm8750_pcie0_pmu-v1-1-c3b030c5956e@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b192f41 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=4jJeX3SS3eWmX4V5KPsA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: FjVVNr8vzRaTB83Zzngx_R-LwcqDcZH-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzOSBTYWx0ZWRfX9ZAB/M+K+5BM
 1wqaHZ5gicQeCP2n1D3EOZATOIiEB3ouA4D+NqY9hvskSnKeHZgJhm+x76Ulxp99Mjuzusd524A
 2Y+LSL7KEuzSJHA78T2gfvseCccNspMbnMt8Evns6bkm+Dz9tkiAAbY9lqYnWW9LqeZHRaJ+exZ
 2yNLlxU5SfECmjXYCVsMQSam6Vv4ojR9B1OFmOtNo3vjmXMWFh5gJayzd1qXwEueMeLvreRe81J
 YU4zMOaudI7c4nnymkc2evOcQ9z0JZLWNrH7PxU13kn8vKfgM54dBcQabyhe/BDGXC6sFtHNnFA
 ghe14GjkXPyVJQxMk/vy8kuPzh6Xn8p/F22BErpPiJDQ6HJ2JZ7GI7uFWHwDyGlOMn/8nqQI6nz
 QaCQVSFHBBuj2wGlKuk0g+4mjZ0feuFSY34gfYrCOTj+OZ48rnRdvCYAqoNUhrEEpwM4KzW0kat
 yc/szIxrjQvr4Zm2kcg==
X-Proofpoint-GUID: FjVVNr8vzRaTB83Zzngx_R-LwcqDcZH-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzOSBTYWx0ZWRfXwOVQv+C7AQ7o
 3fXwHOihJ6BzsoZAF45E7YTu4HD45QPEO5oJMyEf8mUI383ky9f4upK3YnHXlbBGTK8gySss9G3
 1b+I8gXCTzWqMZ3b+mLF+SSvDSd3P58=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090039

On 12/8/26 12:33 PM, Krishna Chaitanya Chundru wrote:
> The PMU can gate GCC_PCIE_0_MSTR_AXI_CLK on its own when the PCIe0 link
> enters L1ss.
> 
> Reading the link transition counters of the PCIe controller through
> debugfs while the clock is gated crashes the system, as the controller
> registers are accessed without the clock running.
> 
> Set IGNORE_PMU_CLK_DIS in the CBCR so the PMU does not gate the clock.
> This keeps the clock running while the link is in L1ss.
> 
> Fixes: 3267c774f3ff ("clk: qcom: Add support for GCC on SM8750")
> Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/gcc-sm8750.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/clk/qcom/gcc-sm8750.c b/drivers/clk/qcom/gcc-sm8750.c
> index 80b8ec119c55..0144d9f5fcd0 100644
> --- a/drivers/clk/qcom/gcc-sm8750.c
> +++ b/drivers/clk/qcom/gcc-sm8750.c
> @@ -3206,6 +3206,8 @@ static void gcc_sm8750_regs_configure(struct device *dev, struct regmap *regmap)
>  	regmap_update_bits(regmap, 0x52010, BIT(20), BIT(20));
>  	regmap_update_bits(regmap, 0x52010, BIT(21), BIT(21));
>  
> +	regmap_update_bits(regmap, 0x6b030, BIT(21), BIT(21));

regmap_set_bits(), please add a short comment above like:

/* Set IGNORE_PMU_CLK_DIS to keep the clock running with link in L1ss */
regmap_set_bits(regmap, gcc_pcie_0_mstr_axi_clk.halt_reg, BIT(21));

Konrad
