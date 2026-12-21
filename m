Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860158;
	b=M8GxbAqo4GW9p6ZOEJB0C2s9EmnLeGJiCtsuJuotbsECjbJvwPYFQ9/Lv2zSaslFTYha
	 PlKP7Q6suDXdSWhNtmOa/iltP0JhHNvyiLbpE6PkyepDo5uw/ZuHbrccQDYasKXs6oEEy
	 2SFjrNhhU+Mv/itxSVYr2Sr92zYEtBAI2voXN/wkop1ZsRivOxwbDhto+XISVik8q5c3x
	 8vEGgIfwQfLvMREe8U6S2ajaAiN+W4/GOvrap2V/VnKUIlLb6DX8kTPFQ5Yt3sl5hGL+y
	 94dJvJX0YdMZrt8XFGi2gOooLVyNvUwdawb/9qK4bHRbYklhVuWgKCF8Qftzlo9rZxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860158;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hs22sbewkst5lNb2HmohJZpyzmvPNtf2bFytABnyiIY=;
	b=c/KZVbYQvMlp/iRv7kIdLtCV8obTagdwtXt1R5q2pq+0aTrnEgzPxIMmQS+jz8MfvCAX
	 MJ+Wa8vo5ISzm1iee4/CoO6Hj42VfxecBDrc1WhcoFjCxE+4VlWVqoyl5UIzqxbj3BFQL
	 Zou7UWVkLLLSu6urwqs5fEw43d5jk6T+7ywvWMnmNYH9i07wBQxxpqesBaIzv/X6awJJV
	 G2u6VZE11wCL1zuMpeS1Smtdr7scUIt1UpIR4uAcE78P+n2tOxPTAALUQiobnBXpg1DDl
	 qqYc2l63HMsgP4n0mLP/am9mB9SwmFb6ZXytpx+2Kafh6bVkdN8fNS2VjVv+qhHCKMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R5l5s33Q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=keBbIUxN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18250606A334
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:35:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18250606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R5l5s33Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=keBbIUxN
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUw2J1885947
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:35:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hs22sbewkst5lNb2HmohJZpyzmvPNtf2bFytABnyiIY=; b=R5l5s33Q1+XK8G6P
	cnA9EaU1PXHsKUNZSjmd2g3FLyvv/r0xXnyBgpmb7N/JgV4LWgkTxu6LYO/jrxKD
	f9ZYRpdNiE7vZuCvs6MmL5eytjc5CRXDj0unUstLOco7xvyfQkdJi3IzNysgdqMu
	Yuu8pyK0YcHI+i1qzKpc7FApefyA+2qX9r0JtBcPuh/dbQScZc2GMiBZzhliuUlX
	eDh6ShbLuu6lUg5O9G+/m9y6DTmHy/XBcE3VHspJFp79phPsqSxDVE7mv2LU/6So
	ja0L1ezNP10Gb8O1odXB1v+mH2nggcdugjRMqumZ00lLRqq1zQH7zdBI5nRM5z2l
	rl2Rlw==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq16xguqn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:35:56 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f1dba327ecso45420e0c.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 05:35:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797860156; x=1798464956; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hs22sbewkst5lNb2HmohJZpyzmvPNtf2bFytABnyiIY=;
        b=keBbIUxNxZCHeE47A7YCKj5AIQuIeXnliXzisOLpZBPPRY1kPOM1eVKjt4eBvt8ytm
         upP6jxvBIX08LkSJsfQ91+zMR46ukIF9dN025qKUI7YdapLzzhaADb9PxGynzy4ci5oA
         auQ99Fp2BkgIAuJVPjkBQdWU/cnJHag+vmSC5344t7EzGRS9yY5yrY6k3/6E4QVYI73c
         P1oz45jSqSLuFQEQfxVV3+yxxlqotOWyU3DO4KnH8NiL+iTJymyRERH/aheaKf70a+sL
         HK6VNQ8J0w40VgdJw2EDkahi71lMwIIEC2ZljWYkmhI+pV0jCsjWAuApOjfPVX59V4QM
         KTuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860156; x=1798464956;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hs22sbewkst5lNb2HmohJZpyzmvPNtf2bFytABnyiIY=;
        b=QXiJJdLVbgvEQVnFy48BFGmmRDI2FoyarWK1yZinarokO7V7iSZ7cslcTU3B2Q5mBD
         s9z6/xG04I5FrV9F6lp/+QTTmzX8cuOo+WTAJzaRnj4ebtnASgCKBIXAOzMqGod+Q0Qv
         bGxNAWOWFz3ImMvIXoqLvDa18eLKeyA/oLPFjqCZoIRDePcx/dXxe8u1USWBnb5IfbmT
         mvdq0KqIQ5UO0Hxemiy30v1YUB7+3BxbYuWV+jdX9gCnh4OZickIBYsoa9I1gkzNFWLI
         vPcpdBsnFe41oolVrlDFCxdr5Ckia4akkTwjxngvq56kytqCarg4AT1XvEPRA/MXMX59
         Qk/g==
X-Gm-Message-State: AB4q+uHu/R/py2dStjqGeZ0o5iIBGp9FDSid/MW0blFjfLb/snIABD2p
	jLAaCUfLMDvswGGii5qOnZPeF4bvKXiTIhTWQ3XQl9tEf6/e+QsHbPMoToLIxWNgmFJnoX7x8jY
	3cpBQ8V5DqhjX9EF+u27bnpkExyw2o+KUFlfW/2g8Fva2MwbaOfw5bcyPRdFLwoPyGme5
X-Gm-Gg: AZFdTZdnVLGhn+b3oJHkCq5sM41kAbiamxdV1IwUca2QMmdCGOqs9Pm6Be2k4gj/xHZ
	RWzKmfrttwRTeyoq0Xy6MXe0gLX9wJkB7k0z9hu28U1G3UFgQwj44eJPta5a+Cwsi2XxAf8JW4W
	zIYmmFR3sbTIoKgPEFPhTTFk/12nMdE4D4Xo6gtJNbSvuI4gYCiUhEqwwInLv90GNVvb5CUlMJ3
	sEWyY3jLMSlj6vkmliaO9FNSaDTfLhw7g+coFFeGcoSM0STrA9Nk2wGoWwm2JxcVY+n/RE5UAhn
	43RvDMrScTe8V4sDnZriwSV/o1vOKP22mn+71W6DyY66Ma0g3z0vTPWrH3534FLrk5AyCGmCKLn
	pZXkoUIPcfLM4aHjid5H5svUUnn0k3/8zGYNNW3hNZQza6n6oqqPPXwn2LqBt2bQabv8VI7SjbI
	SlOwYXJg==
X-Received: by 2002:a05:6122:152:b0:5f0:6027:a2a4 with SMTP id 71dfb90a1353d-5f1d89af037mr1748112e0c.4.1797860156369;
        Mon, 21 Dec 2026 05:35:56 -0800 (PST)
X-Received: by 2002:a05:6122:152:b0:5f0:6027:a2a4 with SMTP id 71dfb90a1353d-5f1d89af037mr1748091e0c.4.1797860155965;
        Mon, 21 Dec 2026 05:35:55 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632c41sm174252866b.52.2026.12.21.05.35.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:35:55 -0800 (PST)
Message-ID: <ca0d95b6-19db-4d4f-8a3b-dbb17b68496e@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 14:35:50 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: monaco-arduino-monza-camera-imx577:
 Add DT overlay
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
References: <20261218-monza_sensor-v1-0-b2bc4891c1fc@oss.qualcomm.com>
 <20261218-monza_sensor-v1-2-b2bc4891c1fc@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-monza_sensor-v1-2-b2bc4891c1fc@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NZ5zRGD4 c=1 sm=1 tr=0 ts=6b292b3c cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=fNMmvbdrdlD2suN_VgQA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-ORIG-GUID: k9jzGiKzRGDU_RCTTcnm4DHBOZick6RT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfX6JzQd/N6Zgyk
 TMOD0oi7uju852/uhplvBKiJDBSe5+DBv1PA06i0Uk5K03CSTn4aXgM0atWaJYg1XmUO0ELHAf3
 8VXEaTOhw4/+5nrVU0SH7OnFZGRJ14AglYOI4tjnbTK+TJq9fgYPITDoimftsRUtixf7bWCZ4bD
 Es7eGGZmLJgHT2BBsFMnTxETFP2RzBP16GT5At4H7sa5pdgrkvgcU31oRufmJyUI3e5Xm9RoVDS
 X7aUfn+zyddIgeEQofvY7KOWzt8fNK+rzXLDp2ysfgeG++ORNpniELWI3wCIKOL7zJKegpmOLyx
 PnTYF7Nxof5AJeezJ/Ubh36kc+1jyRCy+5ZDiAWyYM/FyFRYi7IwVV2bwHzloouDyqN/y9S6U1M
 xt89dLqLCArwSiN6xYX0eRZmKXaxx6s7M0tKo5/i6yAnI2FmSjuEG/7WhJdzGKkzefqda3GDvbC
 xnhNyMNdekpRenHTBGg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfX9lY97WOZuGWW
 D8HqdEhpJdBLN1HXaLI0az7P0tupt+Xg4Fc49UA9g658HUlNR65JkT7qWqUSrVoxFcaeRCQ7rJB
 25SxSLMIBjK4yjeeQlZnXZEW/rwb2G4=
X-Proofpoint-GUID: k9jzGiKzRGDU_RCTTcnm4DHBOZick6RT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0 spamscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210032

On 12/18/26 7:40 AM, Nihal Kumar Gupta wrote:
> Monaco Arduino Monza board does not include a camera sensor in its
> default hardware configuration. Introducing a device tree overlay
> to support optional integration of the IMX577 sensor via CSIPHY0.
> 
> The IMX577 module provides the sensor clock from its on-board oscillator.
> 
> Co-developed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
