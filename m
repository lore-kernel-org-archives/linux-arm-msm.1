Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504744;
	b=WG7qWGTb0nsE0KivfvFCEG6iI0bDTwU3fLRNq/sBFD89h+aCVA8LMyI7o4d/GDXeAjTR
	 y3X9b8ETHwbQk1eb7ZIJYYaUhCCCGNfBwOonjixHmwoLokVg+8JuIIKNvkl0z5vRT+Zzn
	 mvw8o/L2lAuHAFCs+S+dvE3pOfuzyTvM7MwZr+b+lmPVoLFoLa2PTFAtLADvgRVydD7eS
	 YMFQmQGg1vb7SHcR3O3+83ME8ilY6mSREhqSVHuH2pytyFb7NBy+cq8s8vjEo9sl7UL7L
	 UEVPvRNukEwvLon554JThA+GZPhasQSAY6g0+UWhjAQQSPo+FbB6f2L4ZxwwzNMvONQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504744;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KqA5t6u5MNjKcFhlzVD4VUrWiY0VACrojbmwNjiJZXs=;
	b=2xPrFfziG5Bn8/61GHHuSZUmZU4UA2Mux9cWQ8Vaz/jhtbLfD5r/4WQHvuqlqVxbBoo1
	 UWkzlvYkdDwwWfcMBkrrS83cw8gR89ahgJEQ4N7PMeIQRi/kQdAopP3peYea8RhofIv0+
	 OatfKbQE/o0gOCMRWOaZCUyaU4cuWK5qgaegwiUiZj5cBsWcm5sG6f9EYrbPvZ10y6Nmv
	 eaoJkDzFG7GXIgGITq5yEB8wUFYWf1QwAkmVTzV7SdRTOeCa/YGbaRPHD6wVpSdV4y/hy
	 LNPTLYE6HzmTW10AFj9EJA5j2jAq0DNLkPVXTzBzxnE1YWVDrICRzgMJcgC6LDC6JDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bXM1AGdj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dimBGovo;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C899606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:52:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C899606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bXM1AGdj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dimBGovo
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHAoO9D4008583
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:52:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KqA5t6u5MNjKcFhlzVD4VUrWiY0VACrojbmwNjiJZXs=; b=bXM1AGdjIpi+OJE7
	BGGs/rCghTLRx0RAYCqU145RE4tpz4m0PFU15oX04z1mj568Nco3/HKhGg2gLMSI
	SufkyHNmn2EWQb6pRplGy5MI5HKNyXyB2Mco3Vq03gsjK7lPk3s4hsirQA5cxSAJ
	bzuwWwjl6+w0cvDNfwNcALqIeOAWy1zmagTjFEGnqMr2wXYf+ALnfp5GPIfqLX4z
	etaRZeKb9oSDRMNZRznSBNj3IBhvwhswjo0ppV6N58Xw+3VPXIm1kKlw5suSDJyS
	vBsIk99PCbEGZyXU7dgvGOeZ1NZE4w1RfZrKl332oLk3FiTksvEJ2nxP+q0pIU8y
	0W+QaQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce89an-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:52:22 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94e38b1d393so17034885a.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 02:52:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797504742; x=1798109542; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KqA5t6u5MNjKcFhlzVD4VUrWiY0VACrojbmwNjiJZXs=;
        b=dimBGovob/LG235If7XeVIG128130S/+Fwu9IvWTb1OoUETF1yMe3PlfzWo5Ttc1Ra
         4Q50MGaYs9iLvyckgy6wm4A1cCl4laL3LJdfPnm31LcmmNvAv5i+M565F+3EmrY4zxWx
         hp8CMMNGvITlq+z/OJsuoHWxFmkUJEYwx9XxeVvXIS0b/bIb5hGcP4+B5St5S6TyHl/M
         IhmIoakFbM2ETuBi2zRhM8IpnD8f8N4TKFeWsBgr5irpAT1ZGRa2g8hIUrfyIH5YJ8Dj
         41tkq+ZW40OIdraqKoQIPdmqTj+48tNdtI5bb1D2P9fqZg9ZgKqkfBMPAliptd9aRA5C
         YeZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504742; x=1798109542;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KqA5t6u5MNjKcFhlzVD4VUrWiY0VACrojbmwNjiJZXs=;
        b=McamfwiTb4dM5E+gLQLlOmYzuMF23mw1JzPJ5hPFC+bjf+hk173h3WA3yKhVyD/G4P
         rO4wcF9YOpBzIslHqVGfi3XiFsit4OD4WVMGY8yW0hMdGabnj7OlW2SH7eMsZqDfcNZn
         rGQn0DDw54u98PYpuvukGjugDDdBDYjcVEtsg4pVXunAi3mKSfouy64FCqXGnCch3TJc
         BD+//OkMBI2XU0zYCu1rzvrIc1dsdNxP8cL9gKAY5hRqZYJyiiiZvmFQ0BIXbgo9DJV2
         8IEAg9m5UX0R5qkmjjlDVY9lUGl+xRYaEaIXznUYTK01mRXw7xfHfHbDnn6llG83286f
         wN0g==
X-Forwarded-Encrypted: i=1; AL+hErG+yrReMMrRyGeXf/h8ojop4ZtF++BjHaKW66OtacsLv0QympDg/6t6Er2vfNCk2R1QUvG+3YcDLTDbaK68@vger.kernel.org
X-Gm-Message-State: AB4q+uEHKKqTiahBKXWMOV8ATrSAvo2jqHLcEDfyD3Sg15llwIWntB7O
	RkHWdfEeeCJX84tQN/FhMoX8UV85exfxUkTi678LqXciwo3UxQd+4EaKSR6VDVbu2afbAtzsPBW
	rob7hQzeKqS7NpAQ3GnOCbG/yD0ITNHgwM1BILIkC/celPhO/T2lHdtjeSJH+TdeHgEO8
X-Gm-Gg: AZFdTZfSdRIZBc/xOWE+32xJJ38u1mawzo19wo6DaWFVFtoet62XtYsoPSrr2sSHyJy
	HdObPIDynlKaIHPN6Vx1dDyb8T8PDMAjqXoRStGsH62s9zSpsyly8KYVKcNQmSe3/MdwKm1CiJ3
	u7Tx7gE0zo6fWi0aU0Kg5VDmLcmJzbDItNsIihX+6oMsruGhO2IpW6khOilWnmQZfLHHtKsJbKO
	KIWgI2XKaGCiQVeBhhkuo3M5+PHYR5PHV2vAvnXOOkTn6wxlS8Rb0oSdaqEnaBP58yJfL4KPo/J
	BZdH/gXsqfCDfV1NR4f3LEMf/WRnJT5dgyqupHQnIEn8yDOmz3F7ZtQqc1CP/1KgCm3tjevmNK7
	B3zQQ/g8RMnMddMS6E+lOjREBHTZc6TCxrZYXB+SiR4rozBwLLfowNSxmf6FbLBixxgUXjX0j8i
	zeYa//mg==
X-Received: by 2002:a05:620a:8fc6:b0:94b:7909:b201 with SMTP id af79cd13be357-94f123e2c95mr183114585a.4.1797504742174;
        Thu, 17 Dec 2026 02:52:22 -0800 (PST)
X-Received: by 2002:a05:620a:8fc6:b0:94b:7909:b201 with SMTP id af79cd13be357-94f123e2c95mr183111685a.4.1797504741719;
        Thu, 17 Dec 2026 02:52:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf205sm157514666b.55.2026.12.17.02.52.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:52:20 -0800 (PST)
Message-ID: <ab5d6e55-ddb6-4c30-8078-9e3275ace3d9@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:52:18 +0100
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
Subject: Re: [PATCH] iommu/qcom: Undo the programmed contexts when domain init
 fails
To: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
        robin.clark@oss.qualcomm.com, will@kernel.org
Cc: robin.murphy@arm.com, joro@8bytes.org, jroedel@suse.de,
        sibi.sankar@oss.qualcomm.com, rajendra.nayak@oss.qualcomm.com,
        iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org
References: <20261217103757.3764736-1-gopikrishna.garmidi@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217103757.3764736-1-gopikrishna.garmidi@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b23bee6 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=_2I056POfhFqIFb3TY8A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: mOqE2-_DzwiT9EAPWktzXsnirHPRLD6L
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX+37RAqNdq1KW
 MZlDanGJyrcuprePNljZR7wxSRUHWRBO9MG9boUrMyUmbDfQNBlBraOfl/Lg7kM62jajrsu/xOj
 J/iWoyy/HR0nw86XxAOn4ySHOJYI1do=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfXxl/7T0BLUG6f
 UtDMaB3ZkjxW/es4fJxeLSS9puAxosGXwiz4h1p7e9gvIAvq+T7ek/TN5dOfz1Zt0Q17T+yORWP
 B28wxezbo5G44ETSXZEdbQ1FfJa+LLcIPyc1LLAq6khKQhUO7+CqsToyl2W7Ilx4/kPan9BAad3
 BTgrqgsXJRt5qwGldkmXMIxeXmfwCJq33Jy3vlcawnjh29KOyXXFQd8S2qS455x1bIWlkI/kzI9
 tx01gGqHTjzfbB0YL2ztC1r3fss+56JDiLgh5xCbTqtWWGJkCTaVWFBygOqVe7Ve5ciWzYPyrjz
 s3zDPOc6mOWKzNt95oCbqwc4QQtFN+YOLsCCPwsfLwob1xNZCZN6o5bcONamafMaHxdncv9bi2p
 uyswwHcX+cb1qpW0H+9sOVXuLnNPICZqjdHXnHXgu5YTJcmPkrKim7pofmH1fCYN3rnN4bgTcy4
 DiHk6/+5KcI4b/0BZJA==
X-Proofpoint-GUID: mOqE2-_DzwiT9EAPWktzXsnirHPRLD6L
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170042

On 12/17/26 11:37 AM, Gopikrishna Garmidi wrote:
> qcom_iommu_init_domain() enables the domain's context banks one by one.
> If qcom_scm_restore_sec_cfg() fails for a later context, the error path
> frees the page tables and clears qcom_domain->iommu, but the earlier
> contexts are left enabled with TTBR0 pointing at the freed tables and
> with ctx->domain still set. The hardware can then walk freed memory,
> and a later attach sees a stale ctx->domain.
> 
> Disable the contexts that were already programmed and clear their
> domain pointer before freeing the page tables.
> 
> Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
> Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
> ---
> Found by reading the code with the help of an LLM.
> 
>  drivers/iommu/arm/arm-smmu/qcom_iommu.c | 11 ++++++++++-
>  1 file changed, 10 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
> index e5af6de4bda4..4652029e75a3 100644
> --- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
> +++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
> @@ -257,7 +257,7 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
>  			ret = qcom_scm_restore_sec_cfg(qcom_iommu->sec_id, ctx->asid);
>  			if (ret) {
>  				dev_err(qcom_iommu->dev, "secure init failed: %d\n", ret);
> -				goto out_clear_iommu;
> +				goto out_unwind_ctx;
>  			}
>  			ctx->secure_init = true;
>  		}
> @@ -313,6 +313,15 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
>  	mutex_unlock(&qcom_domain->init_mutex);
>  
>  	return 0;
> +out_unwind_ctx:
> +	while (i--) {
> +		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, fwspec->ids[i]);
> +
> +		if (!ctx->secured_ctx)
> +			iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
> +		ctx->domain = NULL;
> +	}
> +	free_io_pgtable_ops(pgtbl_ops);

https://sashiko.dev/#/patchset/20261217103757.3764736-1-gopikrishna.garmidi%40oss.qualcomm.com

Konrad
