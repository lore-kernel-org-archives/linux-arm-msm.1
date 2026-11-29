Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916441;
	b=e7TlCwO+CrWUO5il/wyYMNyuhS03EmY2dPZWqJPHKmHK9ZoAIdV0jZZ2IJ/rSALA95EP
	 P0mWWkr3Pu+/9eaYN1uPrKqCnUszeh1s1B1uoNHm4aSsJW8Te2iry8Gm/QCnV2IQeuFJj
	 uHy6Bkh1NGp7rN0eaUYkT+Nlb89AANFyI/TKudScwOWmVMYGwIzvd99zmfqHIdZkoS/S0
	 v3sMim6v2kjvRcKZAmUcf2njaxtg7MWJzX2wpjuhySzDEX4iaBP6t4M0XIpeZnv014M4m
	 Lth+R69qEYd61Cd3OfaXJTCeo06UYxN0YWSKg/W73yXakxHpMIQpV1OwP9L6WLVHGig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916441;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7YhVpMRUn8SbaQN4gsbKs7SG4T8yC3yAZglrlhp5BEk=;
	b=Ot1+NMhO4FZV5b2KoBrfjvVyYkLkK+mlJ4a+RfIf5keqcWx+HIZx0ib66tjj9Kei/dyo
	 FAcyhBQDQ8rZWxq9ZxMgmTyqc0+G5Y2OCnIedFT4PL2Crl/UoPAkoAV0qsNdJEQqQLiSG
	 TbcLA/lfRgrY5CtOgF1ybzsKgN9TLQcVqPLkgeUOUOds3UqJsQt2PextcLFO8ZLIPvpSV
	 1hJckTBLGtRbigxp73EMn2zAfOxvN20ajcg9RM4cNqSr051w2OOyUW20p5+AVZaSKpn0X
	 K4CoPXIY3+sKC19pHY7edL4ItV2m9ycOaCcM7NWMIk1M+UPCPqGFCSVwlcmxWmX2kGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oiEm9MT9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IYH8ShCO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E74FD606A323
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 01:40:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E74FD606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oiEm9MT9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IYH8ShCO
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AT0G6nc1454306
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 01:40:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=7YhVpMRUn8SbaQN4gsbKs7SG
	4T8yC3yAZglrlhp5BEk=; b=oiEm9MT9su9TNUSKSqlAtaHQBwUOOvYl6gA+EYx6
	LwiSWnYaq1OMp6ycNC33HpIOeD+qT39KNmwmGHdnqXM7UCeiIeBfgfcVFlcQFWAN
	qTWa+DKszcBZ5mpXmhyQ15hmp6DeMkSHERS61UipCKXAQsSkXreasAMDa3fMzgtN
	DPSNVqU1fPa3iw6R1Dj1r9CTUP1So+0gRUeXZCe5Cb1UHioXugA/wMFvKqOs7fkG
	TAp4l0pGW+SMgyH4jJdsOJIAeFrxsgeN6e2MIoM+p+hJbNHZx3h2ak36jK4tva0y
	eP4JbEWA3OflPA6A2LHWD+eMewikoSUYOzo5LfuWPzBv/Q==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r899wd2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 01:40:39 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so13455137eec.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 28 Nov 2026 17:40:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795916438; x=1796521238; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7YhVpMRUn8SbaQN4gsbKs7SG4T8yC3yAZglrlhp5BEk=;
        b=IYH8ShCO+zdykDpRjdgVJyJpjC1KL4+1fDLK0GmB0ci/FTAN7KL+vyFkEaMV1Wyu5+
         h0JwxVdiG7nOOioJ0TSLdNHQNf8gWqgFvy+1bR6xvtBj5iZgkIpu8rO6MR50UMRNK2x6
         jcpM5nVFx8HjWVIcNBlXPdZHmirC0XnPkOHPUMPxQLKexRZMGsGtFtkdu7EFPldVVGvM
         NweJEeWB/m02HJ2nyYib4KGL2nG5A6XKVaSBwyZTdgdvpjwmlVrBWpwZ9ev8cCA0p/CM
         48rmOJtRxlzynbSqinebnkXjz51SJ/NSlWZfr1blbL1yybfbSdyQlbKjmybodQ1akVxI
         B38A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916438; x=1796521238;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7YhVpMRUn8SbaQN4gsbKs7SG4T8yC3yAZglrlhp5BEk=;
        b=npkT4xeSJxKPVYzIsxSn3hbnXjoUBRaYBYmAkKCXZN2iw0+j5HAu4G2S31EO3/4ONl
         mbeNmVFHVP5tmGmhDZiu48DslI3PHVai0G45nEyo4IPdFPM6Gy2zK+IDihGBNkYZaVD+
         F0kZkLc+Ev4Ibaisoq5plYH8VOBIJflw0YXY48o2Itu+Q75O8kcgS1UfwFBlyHJSylQW
         7ONt5vu+ohJhrN2q2pyrGsLN5QpOOrJcJSI3UL5n5o8DR4Rykm/2mhY2XvRAG7qEcqmi
         j4ldYCAQILlkk/4rqXR/PJTLe9eOIOe/4b59VPIjZKQT7ZBoyK89VlYgsodL7vYDpEQl
         t2Kw==
X-Forwarded-Encrypted: i=1; AL+hErE+iUWa5o9nRqSb7/XGwmgU1dpvbK4KgOBR5bG3PcQ1Tom9CYFFn3avR7b12DvweoOGWjUlZ85k57CgvZgI@vger.kernel.org
X-Gm-Message-State: APuU4Z9fMU3gTvlhSfWG2oJM5YdfPCz44L6owymKnRmLJQ8St/l7gWhO
	8Sgb8z1kNezml6VgvBQS2hQQGV4iSszbY4PZZwdKd7hdfS2mwozHSM1r1u9tUhmZWsLlsTbOE/i
	tBkTbFECbroEH1q2hglp6xwETUqI4Z/KkzeUeAr9e2DVwhXMs+WwY1DBWnEHGiMXIMeylxSGXB4
	FcThw=
X-Gm-Gg: AZFdTZebgWs5n6I0FxQGmq6Pux1UMjrlG8CGCgRJxgFQzJl33PG6HzGos8615qOT0QB
	x1VIQtPQ+r64B55O58nO8yPTVGjQra3pruCyU4Ag2Va5/hYvnFmwCRU6b+zCRye8B5WtgcW5kxm
	bIJssOYYtgFwwAYoLFEF9h2BdzjuVWoHy5rAtVZfEmMH3Vy4Eaxq1PWfkiqwqjSX3Ni4nLQqcsJ
	F+YT9Erjf6y1/LGrAx6q2OQnbBV0FasC4DRaZ/kGbpeP4VfSLBFSBWp6Gmmbv3MKBCEjeSx2KJO
	l6tyRMhWOC2LsO8+XnMmYNmUqseYYTfqQGrc7s4a3i2eeriPDG+mYM28yqBxXcT1BpXZOGk6jr5
	+w/SXoDJvnR7ziMvjzXy5aQWIRqiIcaaWeyfUEjGtWvFkdfKbSuPG7LVR2yYu8h1y3UW/XntFDG
	NWD8y39J7SpF9tOAk=
X-Received: by 2002:a05:693c:8641:20b0:383:50b7:1d78 with SMTP id 5a478bee46e88-38571223ee7mr32094209eec.40.1795916438232;
        Sat, 28 Nov 2026 17:40:38 -0800 (PST)
X-Received: by 2002:a05:693c:8641:20b0:383:50b7:1d78 with SMTP id 5a478bee46e88-38571223ee7mr32094195eec.40.1795916437716;
        Sat, 28 Nov 2026 17:40:37 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385f68bc0adsm81088193eec.13.2026.11.28.17.40.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:40:37 -0800 (PST)
Date: Sun, 29 Nov 2026 09:40:32 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Navya Malempati <navya.malempati@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: nord: Add RPMh sleep stats
Message-ID: <awuCkJeIiH-CRu1Y@QCOM-aGQu4IUr3Y>
References: <20261128-nord_stats_node-v1-1-bf12bd1afdb2@oss.qualcomm.com>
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
In-Reply-To: <20261128-nord_stats_node-v1-1-bf12bd1afdb2@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: 0JJnfFEpYk3Lymm_n5BqbmvR62LVo8MJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDAwNiBTYWx0ZWRfXyH72vSjLAtTV
 Cmr25sl02Ddza12POYGkrFIpZWIKXcZBDOZFAvy164dmKE71s2lKVCA2n6ZQsf0yjiKeHB6mj2r
 aDzcpZke1EXh0HRlLHD21Hm9wqxyki8=
X-Authority-Analysis: v=2.4 cv=Eedd0/mC c=1 sm=1 tr=0 ts=6b0b8297 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=5fpA6mWRmHOoXQah3dEA:9 a=CjuIK1q_8ugA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDAwNiBTYWx0ZWRfX9VkR1fEOddI0
 e2lw+p8f0BfuCZh8RXOWn7xYJ6xBDgNblFAhTbE7d3z9ez0EzQGy4ctKXaQAU60ACSxaeoVmJeF
 QRJGcAZN3rMvsMcnKe8bIPt5orla4dU6GeuQsFTcDvjV9J44Oav6RfNOvZNF62FW5ks9/z2pSv7
 kaC7mrWaBwT43m1nnabhO57iFhYx68A7NYvRu85mp1JsnsOfAgVDp3warzUnfRepPQ5G6RTm0En
 EljStSA91aVxE6kMN4qszXiUtY69ZSNzqHpoIyX29V69TQ/3/cu4BNUfj2AZ+U9gnJ+gg6H7Oid
 pcxkDTDi7ndeLFP5cV5GdF8rzyBnyRJHtAmvLhSApxEI93g9aEJWBW6hucyMlI/0xNi+1SY5s6K
 SJWrOqQZtrGV4luIzAAXO+K7lBVDLiodhnjdSUG5GsKqtan5glrXFlmQWh5XWDqTFBzF/6ZOE4s
 RBoD4PD6UNyZqcrX1Hw==
X-Proofpoint-GUID: 0JJnfFEpYk3Lymm_n5BqbmvR62LVo8MJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_01,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 spamscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611290006

On Sat, Nov 28, 2026 at 05:16:51PM +0530, Navya Malempati wrote:
> Add RPMh stats to read low power statistics for various subsystem
> and SoC sleep modes.
> 
> Signed-off-by: Navya Malempati <navya.malempati@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/nord-embedded.dtsi | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
> index e6d0bd21744e..f0534769f41f 100644
> --- a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
> +++ b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
> @@ -1845,6 +1845,11 @@ dispcc0: clock-controller@af00000 {
>  		#power-domain-cells = <1>;
>  	};
>  
> +	sram@c30f000 {
> +		compatible = "qcom,rpmh-stats";
> +		reg = <0x0 0x0c30f000 0x0 0x400>;
> +	};
> +

Not sure this is Embedded variant specific. Should probably be added to
nord.dtsi instead.

Shawn

>  	tcsrcc: clock-controller@f1d9000 {
>  		compatible = "qcom,nord-tcsrcc",
>  			     "syscon";
> 
> ---
> base-commit: a9c48428cbd8d96b26f92631d0db6f8519c5fcc5
> change-id: 20261127-nord_stats_node-2e73e579b864
> 
> Best regards,
> --  
> Navya Malempati <navya.malempati@oss.qualcomm.com>
> 
> 
