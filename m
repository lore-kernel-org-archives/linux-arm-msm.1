Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335855;
	b=ljnOGIK/iGF5OAr1fJbU54a5YZsSJ9uyCow7pP2dG2xth0fT0vYeCnSq1OPiCKQ36e11
	 zsZzxRDGPXPMEhPjfMDpb1qV569EcUVwR9Rps2ovE0tQ8tO7k0Xna5umXciplRAixWCUR
	 tpn+yR+cjjttCZDn38T+yr8G5xqtewus/WDRp0MzxcqcegD4/ljT/7kQDgI0zK/12qsbE
	 QD22ZEstT2enEgi4n9LUeQ1fifngFi/UukLiCByGPMmkGTDyZXfoKCku9C4e9ud9HRiPK
	 615lSE+zwTMk9UTGUsJJW88/DQogG/BFt/KK46hcFxoWDoi7DiiOdfwNSNgX1TyMZrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335855;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vg7WjAH3KHfI+P2I4xwSgyuvG/otD9mlJmfE3Wh0/kE=;
	b=nZ9bJzbi/6vTAT+5e+kos4YpM1ZJ8hA18qgpuNDpilVm7B8PxNdUfiUoI/Nbn7E1djkP
	 mlKZbCxzhPNRdb/rNNHI8LKn3chQkCUlO0hcA4Fq/7Iac3zNq6SitU0S3PrI6WQkTbayQ
	 EvtC32dhDKRo/vRcG4yt9imF89B0M6+6em85zLmpIv/iJbbOdDf9yJ0KsXBAW3WIHCbWi
	 hN0E8zh/sMnuepY4bS+MVKCrX7NCf4t+tcA8vb6GRc9xFWl1NDTjk7Y1cj2Bh3WKLSLNq
	 3WQAtrItPaWt7twl9cZ/ZfS01KI+jidaEg8Fg3MvoU7E4L2acXHwj4tCI5VWml+UVFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="WEn/fP/r";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MZlAqss8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59143606A326
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:57:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59143606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WEn/fP/r;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MZlAqss8
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7cnDJ3917518
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:57:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=vg7WjAH3KHfI+P2I4xwSgyuv
	G/otD9mlJmfE3Wh0/kE=; b=WEn/fP/rEB+jszdafyGGxj/WtLecX3j2qjBTVctP
	8TSFPorPUf2074IyoxRIi9v245/OIIuVbM39wtcK5vdaK22gdmRFni5dfrltB8j3
	uzhALJEoLSxy2AV3jcb/jcCiFCOOgparN1ctx5AtEvd8noJ7WeFOP6wDma7PxfcG
	GHxTWJPwziZoQoKAUl9VM7B3x7LWz4yN7XM8ljyvx8fYUq/GfgBBzQP/CFkAFCfX
	dyjbN3nIVFtH5PhsfQ9TP9/RgKS/AJOsyRLAYtqu5N2ioFQOl44BcKqtdpwNowwq
	i8IxMD280TgJTb9/WvDS/Vp0BzyVLCNsMXMvBDEQGPLRFw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgs6r2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:57:34 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a0f79047so806785eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 03:57:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797335853; x=1797940653; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vg7WjAH3KHfI+P2I4xwSgyuvG/otD9mlJmfE3Wh0/kE=;
        b=MZlAqss8wiCSNRkaK2BIOfcBVoWq/+BFR3t+Nb9GErGalhkfZ3Yqrd1AjEBZmxWROd
         hewi2VahaWR1EfwpFjl+0R280ZFdlibv22kv4maM3rs7tFYXXuuVjk//l8M1e20jVHBV
         5UbXWGHhtjLbF1AQJ78tIB1TQwj0CQlu1spNbi0eiuuIdk8RsQq/sYe9movwhOxVJI2z
         p82fpc/2kPLIalhWgDGMuOl0ccntq+DNoarZ6ySdKdU95Xvi/5mHRoqJlxTRRC4aAnsq
         R4eNFsbXlCXwWsDQBXG0FJI6uHXpgKJrqOAwxJiK6l1NqkeO14YZ4EdSasbziT/jD7RG
         goDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335853; x=1797940653;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vg7WjAH3KHfI+P2I4xwSgyuvG/otD9mlJmfE3Wh0/kE=;
        b=KNfYe9sB1ng9i+oQ1+bi0Ur6PwxInLTe2X8XDpuqly+W8AWsPyAi8HZIcoRdIlsAuR
         Hq6hmHCPUbyhbMqJsuMllX8zeJtCYaNgfmO6IBXxBLUI5f2p99FCu964Sdshzhy9F2eh
         fcaOnRKuC+DUd1+hKIfy3EKWnqpdGipYIDnDsTaiJRr/5/3TezVu969Rm21l2Run/vlu
         qjV8JIiMvWZXnwFGQDD6FqbZtdRMYcoOfT9AffDDG2BChylTCzrdD8tA9Pa7H3wall9c
         Osx5WeA/pVQl4G0H32lKWCrWPJ+SXm062bvoQTWYAU9jyw0c6FuXDJxSpVp5N2f6kiuX
         ljZg==
X-Forwarded-Encrypted: i=1; AL+hErHljRLerY2zlrOCoV7weGMhUuuZTk6/peoCpEf5YVoXMeGCN7OIhZYInXYnKF2mHbY/0Ahw3vh4QWXw5XYv@vger.kernel.org
X-Gm-Message-State: AB4q+uEYNsvJ9QfZV45gcb4saGoM49WiE870dzUWAxAa0DkpN03We9yW
	8rFhZFEWwudQr9mZpM38Oy8US966W81eemDPKbC/qv8eTWFKHgf9IZddvw4PT8tshHmhV1Q18d0
	eajKUNYRSnu3E1cXbjAuac6ghODxgUVCn43dSCN8VUrOouHCUS7PhVzgiIiRFaTjN9DNh
X-Gm-Gg: AZFdTZfdBYZATwtUaDnvOndrymW5IENukgnSxdlPDYJ1hzrZnUoCNaB3c6iFg6HiVnO
	l9Sb69b/AUEuZgIMNCob/4OjyMsSaJBCTI1DWmYhyrgOy4zaqE2+MJh3F5fexrC39M8m+gnnDdi
	gmplRY80JxhnWR0CNB81js4lJa1mUzqVYMGUqrFxDY6GkgS9i/J2rbHzL6tObzgJZyFVTslnsQj
	oCx49GNmslhCiiKG0IfcYGFzqAE3hX1BqQmRauXEfo/beDLoyRE61bGNawTmeFVZJwjzFD0h0Se
	7tZDQ0bSD7b/lldprcCmCI/F5H5QOQdajWSMb4JoswjlxLHgxvYWoAK1nAQz4ZcHge4hTX+ain7
	3WtkpcvGHinLRJAf1blPbQ9fTHmL/3xXcWt7iWpafVQJMw8xpsQMhQkEWLAo9l7Md03xrGT+XOV
	ljHrbm0fdsr0b09IS5yuJZWy3lNg==
X-Received: by 2002:a05:7022:b155:10b0:1b6:2c3a:ad25 with SMTP id a92af1059eb24-1b783bca698mr1540224c88.8.1797335853195;
        Tue, 15 Dec 2026 03:57:33 -0800 (PST)
X-Received: by 2002:a05:7022:b155:10b0:1b6:2c3a:ad25 with SMTP id a92af1059eb24-1b783bca698mr1540203c88.8.1797335852603;
        Tue, 15 Dec 2026 03:57:32 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841bdb5csm3568947c88.9.2026.12.15.03.57.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:57:32 -0800 (PST)
Date: Tue, 15 Dec 2026 19:57:27 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] soc: qcom: pd-mapper: add missing CDSP domains for Nord
Message-ID: <ayErJ8SGOK_i_N_j@QCOM-aGQu4IUr3Y>
References: <20261215-nord-pd-mapper-cdsp-v1-1-c2cb25ff65b1@oss.qualcomm.com>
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
In-Reply-To: <20261215-nord-pd-mapper-cdsp-v1-1-c2cb25ff65b1@oss.qualcomm.com>
X-Proofpoint-GUID: 5id4r536AVsHxU0Rvg7SCjrMveOdRuYZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfX6fWiIo90E36s
 FUa5UaePUFLMcIspHQs9Hr+bobMxQzTy18JysqjKrieK2838+0+cBk7EE5OFDsyZu42FaZoYYmj
 UWLYtdHdXx61lwfoPJ09qWsjKA4Dfb4=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b212b2e cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=CgXO-y02NntwLxJH4f8A:9 a=CjuIK1q_8ugA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfX5cdZints3YHi
 9U+bEocuOaEfKP+FMnsI/weFgHQrmhUrmQMx7Z/jSxMeYylnDMOAqLWkg5gTsquDgSWRnNS3XwQ
 pN65khTLGWlSsPHLrIsWUF6YDHNs6/ckNIslbm0ywiCwpuslZXZrFOqHrvdjKg9OldoaKTou9Ws
 6JULlb+7vzV3Y81PPmhk+faCGkaVAkKEti3UJ1sgrHFyrrRXzGw0oAJrHlB/Kvaby2sqpeSffdq
 +4kRIw0j2My/oCsw5gcvZlLqgsDZNl/bOrDWtnifA/XaGYnKMV/DaPt9bCk3PwiyyJt7RA4fC69
 kroLbB6qhNkJC0k0j52wkHmVhcdTVphb7uh47Dc17Ym4Oqvxa4qTxUBtIIj0yFR6nB/VIvp0y6+
 rCfMvKLkSUAgUWQ2Za0eGm5sDMnS1OAEZRV2Ca/ESeCKl2xe1m5eeZluOiJMdGbtZclYhmFoN8i
 FEQ6Vm7T/oYBrw8Kgxw==
X-Proofpoint-ORIG-GUID: 5id4r536AVsHxU0Rvg7SCjrMveOdRuYZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150047

On Tue, Dec 15, 2026 at 10:53:52AM +0100, Bartosz Golaszewski wrote:
> Each of the four CDSPs on Nord runs in its own protection domain but only
> the first one is listed for Nord, so the locator doesn't report the
> domains of CDSP1, CDSP2 and CDSP3. Add them.

It seems to contradict with what commit log of 6efbc32fc895 ("soc: qcom:
pd-mapper: Add support for Nord") says:

  Nord also has four CDSPs, but they
  all share the same instance ID and root domain, so a single
  msm/cdsp/root_pd entry covers them.

Need Rafi to comment.

Shawn

> Reported-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Closes: https://lore.kernel.org/all/a8336671-696f-40af-99e7-7dc188ddb09d@oss.qualcomm.com/
> Fixes: 6efbc32fc895 ("soc: qcom: pd-mapper: Add support for Nord")
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
>  drivers/soc/qcom/qcom_pd_mapper.c | 15 +++++++++++++++
>  1 file changed, 15 insertions(+)
> 
> diff --git a/drivers/soc/qcom/qcom_pd_mapper.c b/drivers/soc/qcom/qcom_pd_mapper.c
> index 9e2e7c8cf943516c13cee50202488629c06dc536..3c962857a248bc118bf4136ee85a251c18064f9e 100644
> --- a/drivers/soc/qcom/qcom_pd_mapper.c
> +++ b/drivers/soc/qcom/qcom_pd_mapper.c
> @@ -328,6 +328,18 @@ static const struct qcom_pdm_domain_data cdsp1_root_pd = {
>  	.services = { NULL },
>  };
>  
> +static const struct qcom_pdm_domain_data cdsp2_root_pd = {
> +	.domain = "msm/cdsp2/root_pd",
> +	.instance_id = 126,
> +	.services = { NULL },
> +};
> +
> +static const struct qcom_pdm_domain_data cdsp3_root_pd = {
> +	.domain = "msm/cdsp3/root_pd",
> +	.instance_id = 127,
> +	.services = { NULL },
> +};
> +
>  static const struct qcom_pdm_domain_data gpdsp_root_pd = {
>  	.domain = "msm/gpdsp/root_pd",
>  	.instance_id = 192,
> @@ -432,6 +444,9 @@ static const struct qcom_pdm_domain_data *nord_domains[] = {
>  	&adsp1_root_pd,
>  	&adsp2_root_pd,
>  	&cdsp_root_pd,
> +	&cdsp1_root_pd,
> +	&cdsp2_root_pd,
> +	&cdsp3_root_pd,
>  	NULL,
>  };
>  
> 
> ---
> base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
> change-id: 20261215-nord-pd-mapper-cdsp-95bd1c041cc7
> 
> Best regards,
> -- 
> Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> 
