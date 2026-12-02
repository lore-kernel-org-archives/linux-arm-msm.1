Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796212822;
	b=zwbc0Ml8iOKCz8BEdUfMfgKQdQHJB2ue9apdfj3L6+SEZw0oX/H/l02yCfoq1XYO+QFh
	 tBgdK2PpSTwTbdwlLUw8sKeptAglGHu7maC9ZJB0/GhIp2Jy6DoPfFaEWTvyp79bHzKaG
	 /aG+yRjULDOg91bbXANx+y3Z+e6NZRhBoP1gkaK0061runecpofk8jVqkhil/f2Qyd7/J
	 a4AjkzYKwAgu7EzC4nEOZpjADJqgP1fLSlN6vfDj00rcXIaUmrgmHK1oXuVSdyZ4n3d1F
	 8tr1IuQ5t9JxISncNlmZ5nGTeYLCit+Di80wo4iu/9Xh453seWGqkuRd3posFSRkxjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212822;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mwT9VcDraqxBnEFSTuIHbMURBdXG2jZFXZTHsnyyTfA=;
	b=WQMGd6+yosRQcJBybNY+tnh1WVVyaHE/XnDOb+03Ts/IFB4bqFhxyMkeAId3cMnP4bxE
	 t8BuL3Ges/Gtz6F+YGK70lRH66kHQjzGJltvCX3cEYqe8qpUvO8L3GjOqhAIvOHdum7po
	 h64EXMg/1D55K2c/KCFPCRtUyPtgroVT3yjdBtqXR4JL7UhejAdtaqDfAd/Lu9POHP+2/
	 fqwyrEELNPei5mhvNb7JuSnngWRwlCrY9o218sw0lCbN6bs31ygrmXMnXRXP3kvB9j3h2
	 TANqixHSi0oxgwGSFmLWcDRPZJhb/6/SXx2xctu7kiQyk23FE38TTYAqjdzV2tRGcLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jjqvjaf5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YFoyfWVm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22759606A32C
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 12:00:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22759606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jjqvjaf5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YFoyfWVm
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2B5KnJ4159978
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 12:00:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mwT9VcDraqxBnEFSTuIHbMURBdXG2jZFXZTHsnyyTfA=; b=jjqvjaf5oJqmoljC
	sJBKVhK2ZL8Al6jRXY+J0XmIy1yfV2PM9S1SyIrT1XO2gTQte5b/XUM0ploPZm2Q
	0UNAh4XAWtDQ8au3TV4HDGNHkG43yjW46V2o69GWfWwW4c/wExP7IYFPUUycpqYy
	DRdurlpsXVMmuVIHdVK4Rp3vj0Dp4i4mNm4n08TqLdyqR3Hy0SE6eCGiJqhV1AES
	0Ox0dG48JWH9tasLuso29ZqgBfQaFbyEWkFGAMyHEd8MvYJV1zjaeNuHq3jz77/V
	13BS19anLYqnjJzgOmSEg6Ue5OqOmY18JiawX5iVTI916IlTMFEi0yoPc0Gme/Fo
	+Mc3Rw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj5a062k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 12:00:21 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8a0522cdaf3so8967710b3a.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 04:00:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796212820; x=1796817620; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mwT9VcDraqxBnEFSTuIHbMURBdXG2jZFXZTHsnyyTfA=;
        b=YFoyfWVmzBFkd1nZcPwqDdA0pISTYhlGLIw440Rf+DVNov7ZE9HeSs7zkSC6wowZ1I
         lRCNwgL7ew23oYLM7mpNwZNkIENmvFn+EYqO9GE1lZsg5gplSKfj3suL2aVDuidYqQgO
         drwYk1L0V4W03nXnTWS1q9WkmsqxPJAA/qU9tMQUayiqtUeu82PRt8p7TtGwp2fFgw1p
         JcjGw9SxKHV0TxppbzX3qVn3sbTaa2KpQaw49HBGQ271t/7i+y1+QRhIJjS8I/2PDggq
         EjrLzo5yTKZLYnYksvJdBbVZoNKyqdp/Xrbqohv3xWyLD+xTKq6jLuRxeaNGmITb+jAe
         ofDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796212820; x=1796817620;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mwT9VcDraqxBnEFSTuIHbMURBdXG2jZFXZTHsnyyTfA=;
        b=FIwUk5M0OY5dQ/0Kp++gBn0KalU2cDbWPZBMqGAYGjAP9x1WJZacdHnEH6ExzwRx9s
         aO39rDEnbp+YgD3tyDptYhl4U1g06Tr6xgl+mI+nJOX9qwELDLHsb3XgPRRdEfoH24H8
         tJAQZLJTJej2u3u6L3HuonBsroKzdozJ6A5VNy7la4ottn7Sy6ReRzzZqN1d8dCt/Gg7
         43mh5gJBgZq/SV0r2eFsqu1nglhyJ7qfZuJOS29yvqx/hZ3JZpJEnqhiPaa1a4Ll4Zl1
         qm0IkFRVGuspTNTD9A3AYpWZbajELiH63ThX1KJtg9hnPLdpplyzFKJbDbzpLy6+5W9Y
         4Stg==
X-Gm-Message-State: APuU4Z8NCZq3YwufFRzYtjrzaO65blp95JnUuNB+Q7yDKJdmQHURrSib
	yQhGdOVEr5DYrmCo1deN84HiKPWLPngVY3jMASHGXM9aZo4RE4+9WLR0YBVGUYA7hV3FGVhcd6k
	ldjQslFj2oeJhkkbnaZosFAdVfw0WaAKCUqaCG5aiSdd37V78O0EOIxs2gUKdQooyCE9I
X-Gm-Gg: AZFdTZcY9FO5nljThwy/5ahZ9mP0W1keIu9BU/Pf0oEv8pCoIKXUuqUQSWL8Lgopcsg
	Hozw75BAg8kQ9wdusC2YjxPSGsAY5Aaab17qSiFXZBYJIG4yZhPI4emjAZtJ9VGJaqDNRolN7LT
	P7ALTPvTKXPrxifgYuJq4l7DfQ0Tcoa31ukO1eh6rVxcIhaj0DCVWhicZPwYmQunWzozTLQYPPb
	jQCMlKQCDLW4zDfu65MjmV6EDu8SYlEclCmHnJImr6vYVp3k8NCL/klx0v1AwG+GItDaeWSvS1a
	ZOKEPTxfWHa4nP9Zg4CDTEFJmMrK5aKVE0w1DY7twWLAKuItHzdoVIRBYOc/X+Ta4YqBu99jMuE
	G6xvzc342v1AYadulr5Lcn+6yNXTGWZVbuVsrGuNDmYE6Hr+G+7wBTffGTKX1oDyc6c4zsnA5Iy
	9L8A==
X-Received: by 2002:a05:6a00:3017:b0:8bf:d8f5:3c0d with SMTP id d2e1a72fcca58-8c87cb46943mr33766484b3a.35.1796212820041;
        Wed, 02 Dec 2026 04:00:20 -0800 (PST)
X-Received: by 2002:a05:6a00:3017:b0:8bf:d8f5:3c0d with SMTP id d2e1a72fcca58-8c87cb46943mr33766437b3a.35.1796212819502;
        Wed, 02 Dec 2026 04:00:19 -0800 (PST)
Received: from [10.218.31.125] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873c1d71dsm22074591b3a.53.2026.12.02.04.00.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 04:00:19 -0800 (PST)
Message-ID: <712ebeca-73ca-405a-bc76-7719fdb43c02@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 17:30:11 +0530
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
Subject: Re: [PATCH v13 3/6] mmc: sdhci-msm: Set ICE clk to TURBO at sdhci ICE
 init
To: Abhinaba Rakshit <abhinaba.rakshit@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neeraj Soni <neeraj.soni@oss.qualcomm.com>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-scsi@vger.kernel.org,
        linux-mmc@vger.kernel.org, devicetree@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261113-enable-ice-clock-scaling-v13-0-258dc817bd63@oss.qualcomm.com>
 <20261113-enable-ice-clock-scaling-v13-3-258dc817bd63@oss.qualcomm.com>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <20261113-enable-ice-clock-scaling-v13-3-258dc817bd63@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: oTJTKKL5kjO94n8wI_eM70AH0S25mmC4
X-Authority-Analysis: v=2.4 cv=TYYDJhQh c=1 sm=1 tr=0 ts=6b100855 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=QyXUC8HyAAAA:8 a=c40gR4PS_CFvn4TQflgA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NyBTYWx0ZWRfXw0rLTxWTjpeS
 6hjhlb1Bwj8Ca//pPHYgLzjiAmKIR4OLksKDAEuJlxlJvpSKyh9gtS9IdywWFvFGSoF+cANh3EW
 RAUQJEcepv4jM7+9+EbG64uyUKUnau/Eul1L5nTReGMKB8z69FeBhr8aqevDkBXiKg7YG75YLBa
 RAVwH0tANUnSocEYBKZKK7Vf6SkbRud1w26zRP/7ZGMJAJia+BqFFGV67O0B5YS1epWO3QBSIx6
 nRGmEsJmrPZIiVuoXMJL2QrsXiE+/RhnjlmDyBrhUc9fsrnDesM6LFO5KCP0FVUanuCOTQrey3B
 FMgjhLdGq/0IAvg5OXRXZg01AsiCQmCMDzUfbhded05fy2NNjUqjEn55y3j2pBCJAtbQyhtvbmh
 mFrToxKiRt0IZgZcBmfVQYY/g7yI5ayNmlbEf6IbfonmgCkt8qY9yKkKNOpEns3fMAa9sg9krY9
 B9e7f6SrFuYmpwSqMiQ==
X-Proofpoint-GUID: oTJTKKL5kjO94n8wI_eM70AH0S25mmC4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NyBTYWx0ZWRfX0S7G5mQ+NkTn
 LU5BPSzGLxL3rhjpGXiu5jGn7/kvVB+GWjuw16VhkNtaZtScz0eggqE8phIcjIWhNvtEy/824nC
 7v4O/sghne9Xi7jX4ZWR7tWxwf8cEbg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 adultscore=0 malwarescore=0
 phishscore=0 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020047

On 13-11-2026 04:08, Abhinaba Rakshit wrote:
> MMC controller lacks a clock scaling mechanism, unlike the UFS
> controller. By default, the MMC controller is set to TURBO mode
> during probe, but the ICE clock remains at XO frequency,
> leading to read/write performance degradation on eMMC.
> 
> To address this, set the ICE clock to TURBO during sdhci_msm_ice_init
> to align it with the controller clock. This ensures consistent
> performance and avoids mismatches between the controller
> and ICE clock frequencies.
> 
> For platforms where ICE is represented as a separate device,
> use the OPP framework to vote for TURBO mode, maintaining
> proper voltage and power domain constraints.
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Acked-by: Adrian Hunter <adrian.hunter@intel.com>
> Reviewed-by: Adrian Hunter <adrian.hunter@intel.com>
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Signed-off-by: Abhinaba Rakshit <abhinaba.rakshit@oss.qualcomm.com>
> ---
>  drivers/mmc/host/sdhci-msm.c | 22 ++++++++++++++++++++++
>  1 file changed, 22 insertions(+)
> 
> diff --git a/drivers/mmc/host/sdhci-msm.c b/drivers/mmc/host/sdhci-msm.c
> index 32b1bcba47d6b75578f01d8de6ee9beea3b1e080..652c5cfc87bcc3c59b845b9e2fd785bcba197fa0 100644
> --- a/drivers/mmc/host/sdhci-msm.c
> +++ b/drivers/mmc/host/sdhci-msm.c
> @@ -1902,6 +1902,16 @@ static void sdhci_msm_set_clock(struct sdhci_host *host, unsigned int clock)
>  
>  static const struct blk_crypto_ll_ops sdhci_msm_crypto_ops; /* forward decl */
>  
> +static int sdhci_msm_ice_scale_clk(struct sdhci_msm_host *msm_host,
> +				   unsigned long target_freq,
> +				   bool round_ceil)
> +{
> +	if (msm_host->mmc->caps2 & MMC_CAP2_CRYPTO)

Calling this function after setting MMC_CAP2_CRYPTO and again check here?

> +		return qcom_ice_scale_clk(msm_host->ice, target_freq, round_ceil);
> +
> +	return 0;
> +}
> +
>  static int sdhci_msm_ice_init(struct sdhci_msm_host *msm_host,
>  			      struct cqhci_host *cq_host)
>  {
> @@ -1960,6 +1970,11 @@ static int sdhci_msm_ice_init(struct sdhci_msm_host *msm_host,
>  
>  	mmc->caps2 |= MMC_CAP2_CRYPTO;
>  	mmc->caps2 |= MMC_CAP2_CRYPTO_NO_REPROG;
> +
> +	err = sdhci_msm_ice_scale_clk(msm_host, ULONG_MAX, false);
> +	if (err && err != -EOPNOTSUPP)
> +		dev_warn(dev, "Unable to boost ICE clock to TURBO\n");
> +
>  	return 0;
>  }
>  
> @@ -2160,6 +2175,13 @@ sdhci_msm_ice_suspend(struct sdhci_msm_host *msm_host)
>  static inline void sdhci_msm_ice_restore(struct sdhci_host *host)
>  {
>  }
> +
> +static inline int
> +sdhci_msm_ice_scale_clk(struct sdhci_msm_host *msm_host, unsigned long target_freq,
> +			bool round_ceil)
> +{
> +	return 0;
> +}

The stub is not needed.
I think you can simplify sdhci_msm_ice_scale_clk directly to it clk
scaling API.

Also, did you check on talos where legacy binding is present?
As talos doesn't have standalone DT node and is bind to sdhc node.
Means scaling also will eventually keep at same rate only.

-- 
Regards
Kuldeep

