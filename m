Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253229;
	b=gDHL+V8wo3oMdFc6THuqOxwa6QyLm2WkYFfhQfKKC1sFRntiXWCFcbT1qvQBNdlZw52F
	 nEqlEssxMJ2PXgL7Y/DfLMvzyRI7xewF9D/azgFFaAlR7HlsOcmUJsvEc7GiBh4KPIuuk
	 Yg2QE6jPkW+qxkxIf3j9Sa24dzDJFN10WTr7UgFBlVwjvs2JovKZ3vU49UWeV7gSJjDra
	 PKwlB8KqFpErm2yNbC03no8BwsMbUQUj+wssJxp8bvoBltUr0O/fDaH6Bw7L7SFkqcVi/
	 zitEKJ2DkSlz+p1j4gfHvOgXhMJTuUiTX4ctgKyezR+unMhTPtGOUcJAeLj/2SWWkSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253229;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=g1kpjLQaqgTX5rSqdo0d+2OI3NT6VYm2oPGbim/WREY=;
	b=Uq0+z3fFM8MVod72XFKVXnKOUymT7fbUxCJcr0Xrsduq7z/UQgCH+RLU1kmYKZGe3QO7
	 BbVw9IDTL7enSdAKnHKS3jqBsXidV2QL75czsg4zqCCTobtf0wRkwS61lz2hh6p+g3y/q
	 Lze3loTrTkl/y+UTesJBThW3l0iLyYI2WAy2DFiyAXLAEQzsYnn5RwG8Xt/wLMw2Y9bOj
	 4LJod8+r07L1qJPB3uCo7KJwSAmjKNJHV5S+CFyHBoeiTRRpJ1UIhSbQ/226ecqlzxiwi
	 LgXFPnKrwctjxPYIo2DWVsVXvOmpLVZHlAHxOPi4wt7PJxja8/QBh0Y6wMVWOOTgV7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YwyacpvC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hjGZjQRw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD81B606A32D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD81B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YwyacpvC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hjGZjQRw
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHJ1O1995007
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:00:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	g1kpjLQaqgTX5rSqdo0d+2OI3NT6VYm2oPGbim/WREY=; b=YwyacpvC140m9GNC
	Y4FTpgonJG6GapVOr8KTdxQ7YGln0hzNNimdacHaRAX/unuIY6var0vn1v2Bs7mf
	ChpFhjcyr3MAMLAtx6fJ4Si+B2jiQOTXuIUfk2wmXRztgB208ysVkdkWwetJRWtq
	oV++2cF1UYszH6/+PsgK1HDGnHjULgY3nn1wCOXum8WqdFud9cRC9IPqBfdgex8Z
	SI9g3UfVOM3f9uFbjXwjq97dm79/v4hXCaAHAmDDzKRCHJlbgp+8WAfkSSZYnI8g
	xeBnI740dHEfT0iX38YAc6rniNI1T3ZjzPFN5YeLr0+7A8MxhooxRF8fAv89hvjm
	cvNzHQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw12rf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:00:27 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55ece5baa1eso5291091cf.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 05:00:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797253227; x=1797858027; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g1kpjLQaqgTX5rSqdo0d+2OI3NT6VYm2oPGbim/WREY=;
        b=hjGZjQRwT2aoqky4CBGXZU/nREAjKG4IA2wJt7qLhcYX20Dkgg/GKAWm745WcugDKp
         X2B1JQW7D9jwrB+SRy+PXyNwUz7kle16X3Br+MT2EMQJWv+AUnWClMjiG2G72E0bmC1G
         FUWQ2wNeNeFO0KdnvOiFUjjj6in089tdqdxW7TCNxCfU5WpRhnv5c5yU7T4mEO6h7wwY
         A0K8eGXEDFnikVXZWRug/CGhdGai6rayus35yjjSrK6FHMlMlAkVt7MpyZlSZguGCbPZ
         gB8+gGaclg0/c8bHxyAoc0EB7ocDTibdMmUnQS8N5sktWXqIcotAjLnwvk7vemYusR6p
         W7Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253227; x=1797858027;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g1kpjLQaqgTX5rSqdo0d+2OI3NT6VYm2oPGbim/WREY=;
        b=baDG303Qq7nCUG4uLwMUP4jVYq8VEmw5dOHiVWh6USDvmjIEtvQhKraMd6PDkCvGrQ
         jG7wc9gYp+CzuqJBdPe9THRzd6IEXZjQZrdQBuE33g3bgjTJ6kjIP3FvwW3Kn14/WZ8p
         l68MOln6vs0MCvvq6GagMqwGId6f3meJbBIhXTvxA2CWj1z7Jx3RGOptppGw6aXY3LB/
         a+A6IzWD1EDRPu8fhrLBm5fkA4mcaZkVPB24w1dlHkYooSOw66FVwskvfX4vwv2NjibE
         5Tc2j/QBJiotp5t5rfe6FfwKnhmoGc2UPFosbrE6KYcwdiakMwLYk2yxGOCWAwbQi84Y
         iypA==
X-Gm-Message-State: APuU4Z97BWgMaPTpJZAqBYyPXUSBC61tq0EJ3/KjQtg+XkdEI2zeT9Vr
	YBzwkALGDLL46RnYCzy2dCWD44+r61u767gL33cXMU4FGLAzU7RsikHtTxcjDH2Q7h0GjR0LVwP
	Gk7H3iNvhL7JP56LHgYLH9QahnhxzjzWoXkCvlK3u5CCVe3rFP+rYZllhs3ds/15yfjag
X-Gm-Gg: AZFdTZeurJ8IzMzi5omviuqeWdBSRnOkRVY/l+0DEgn9dDVO23W8cfD7gprwy+zEnfk
	vhJhSdLd92irmjFfRiHUFwRirVpV+hFk1S71JVUwD1kW+4sRWBmCnHZj0LX4nRXqziMoCtiK7hn
	ruNt8DkFbmXPmZTAIFZw4n1aTiSMz8diEYl+i5vrwYKN26vRK3vUH8XCdwgPQ3hZQlEK0rbtDnU
	KyccD6wVBKL8jFq/VhF8LWn8G/QJOUuzWwYWFkdd2iomeazX0pfSzcTwoji/Vu/7OdoDYTHImR6
	ONaBB+ma+6mNCzboHo8r6kuUbX6ayCHYQtt+CROGqtOfDZs0X4y7IJt2ZwVwQmZedADZJtpKWSB
	Ey8GVDzey3Ei2+UbfNUObTNjDy9KI/n/LpzEYJgVJkBsADNksCeHMJDbt
X-Received: by 2002:a05:622b:105:20b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e9fd250a5mr149705281cf.5.1797253226418;
        Mon, 14 Dec 2026 05:00:26 -0800 (PST)
X-Received: by 2002:a05:622b:105:20b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e9fd250a5mr149704521cf.5.1797253225814;
        Mon, 14 Dec 2026 05:00:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b5bf5a54e2sm12347911fa.22.2026.12.14.05.00.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 05:00:24 -0800 (PST)
Message-ID: <cda244ac-26fe-442a-a8f6-be82dc7b90c4@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:00:21 +0100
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
Subject: Re: [PATCH] phy: qcom: edp: Fix v8 PLL and SSC configuration for RBR,
 HBR and HBR2
To: vjmoralesmora@protonmail.com, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
References: <20261125-glymur-edp-pll-v1-1-068a4d95a12f@protonmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261125-glymur-edp-pll-v1-1-068a4d95a12f@protonmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: -NpF6oRcM1hHJxoaBsRh-ZeGeVdHxtEc
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1fe86b cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=sfOm8-O8AAAA:8 a=c_5r6PodldQhRmCnKPEA:9
 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22 a=TvTJqdcANYtsRzA46cdi:22
X-Proofpoint-ORIG-GUID: -NpF6oRcM1hHJxoaBsRh-ZeGeVdHxtEc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX1CQH7xc5kaIT
 C+HbRyZ1h0tQKGH61xE8fbDMKKY+2/Ndf/Zz46dN+oexHjAGsaNJnG73m1AZntw3vNTjj6n8cpF
 CM9RQEIW6UdA9BvkJmWLCkUyy8LEAfGSOCZ03ukHBlY0rf+oy2GqYeAJeq7v5doFl/2N6tiuDIw
 1ujYh7cB0Wylev29ojrRROq31VwKTX1WpQQIN9rvKlLNTeK0mvbTCtRctlcwNpW7p2wQOqzzcBf
 VGTdHBFVT9IqNhxXlZr2j2ZStXebt81ZJ0r4vbqX3RZSRdaq3PNX393KjrDVwO6sNpJfDLrWIh0
 uqDIox6j02FNZQ2jNX30gbQUxVkFEG/YR36nn77V+6okuM/SpP7Iu47BYJktPUlKznFPRtF06s8
 71yNkJel/dmZa0NgqqNSf0WrtmngzXho3pdhKH73tug2MsE7JJwIP055bQHBGSBi7Nv7xZh1kmP
 lKEcqRpU96Ukwx/S4hQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX0NJU0451B+I6
 rrXb/ZNi0vDoAQbHc8ZpLbZViZPr/GkdFu4qOKIEXKg9uQEVRj3pFfXTjKe3s1m2lrpbqxHaC/w
 2g/TKVwCyR/o7RNHBKvlg+3Hl+cdaGY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140051

On 11/25/26 8:50 PM, Victor Mora via B4 Relay wrote:
> From: Victor Mora <vjmoralesmora@protonmail.com>
> 
> On Glymur, the eDP PHY PLL does not lock at RBR, HBR and HBR2, leaving
> the panel black. qcom_edp_com_configure_pll_v8() uses values for those
> rates that do not match the v8 DP PLL programming sequence, VCO_TUNE1/2
> are fixed to the HBR3 values, and the same SSC step size is used for
> every rate.
> 
> Use the per-rate values from the v8 DP PHY tables posted for the QMP
> combo PHY [1], which use the same QSERDES COM register layout, and
> program VCO_TUNE1/2 and BIN_VCOCAL_HSCLK_SEL_1 per rate.
> 
> Tested on a Lenovo IdeaPad Slim 5 13Q8Y11 (Snapdragon X2 Plus,
> X2P-42-100) with a CSW MND307QS3-1 1920x1200 eDP panel, using a local
> devicetree based on kalambo-crd.dts. Without this patch the panel
> stays black. With it, and with the PHY status read from 0x114 instead
> of 0x0e0 (needed separately on this machine, see the Nord series [2]),
> link training succeeds at HBR (2.7 Gbps), 2 lanes. RBR, HBR2 and HBR3
> were not tested on hardware (the panel supports up to HBR).
> 
> Link: https://lore.kernel.org/r/20260828-glymur-phy-v3-v3-3-8e73ce7c4636@oss.qualcomm.com # [1]
> Link: https://lore.kernel.org/r/20261116-nord-drv-dt-v3-9-e3d3bf0e2c49@oss.qualcomm.com # [2]
> Fixes: add66a6673bc ("phy: qcom: edp: Add Glymur platform support")
> Assisted-by: LLM
> Signed-off-by: Victor Mora <vjmoralesmora@protonmail.com>
> ---

Can you please test

https://lore.kernel.org/all/20261207-glymur-edp-phy-v2-2-8248f71f56d2@oss.qualcomm.com/

?

Konrad
