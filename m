Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294379;
	b=CtMIcWfNkVLDJpjgYkxTkRUw5n7Q0D+Mw0XREGh0r1EzKFNnPMskvmGVoG+eU49UGgFf
	 fwH+EJPfbRbYR+VZFMpyjB8zXLXxhG6+8qdiMreo3OL3XMxVaVDSQX9U6GomekVdnqf67
	 ydBGl6WWk7if+JZE7bdLHyLDVD2+mJzl+ZcSdX4YrzNw6I3J+Lo/hjY/YL9B61gLH30tz
	 +99LNtnsRP2YNiotIR4pswMuk3FLro9wR7sFJiXZ0islbJMGKvcyDur1lJT1hQtMU4crZ
	 M0O0jk0n7tECRIo1C3bedrgWvNEnKUVn4r75RemJijEFfVyc24i8+VAEl5WSArfqNFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294379;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hAarRqXi0pAiHq+RKm5iRJp+gC7fRfEmwmfrqfPsRa0=;
	b=4jwIWaIogLNuw3NRhoA2ChTdwCL6iaLbel1yuzHrP8VQYQn91vcMFYfV+CGlZaZt/JIa
	 qFsZhGYMVGmS85KoNAtYU/Qa4TotDLIuWFuqh9AIOHFhNzsPXa3a82EP6ACtTklsYN/7w
	 wHgOn6NNEVtPdu8qhmL6rczYsS6daciyrNjeuBjbzGJMjnifUV8NbqBmvhYMseOkdVo/X
	 0bD1olkyHGSkZwEYQd0o1oX4lawlw0mBQ3GlYEGu1VvlLDZfWZz/k+m0E3C1nAer6KlF0
	 gcGPYxsVs1kzy1AxC3VD4SGDCxvvOOk7Irr8a05PlXklnP6GPjiUYpogN3B7U7lF0uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nupcaNvN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gk76xJ++;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB38E606A322
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 10:39:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB38E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nupcaNvN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gk76xJ++
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGQtF3169960
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 10:39:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hAarRqXi0pAiHq+RKm5iRJp+gC7fRfEmwmfrqfPsRa0=; b=nupcaNvNpLuYFxra
	qkeJlNGb42ziTciHqazWFxD64d4H+iWPLbJcgoPyJFChfW781mN5gHfF2elMvCFT
	DE3ayiUg72oaMePK4dDoStpdQC4SiC8rM4XvExr+medDOVLcYdKLB4aO+42ocCzH
	G8y6Cs96bKkCWfQ/HevGZgJdKx6LYrT9Va3dG+CI2C5aovv6wrV/1JZg/PeBSm0z
	UHBjfNdIYJIWZvI+M7+MiOJj77I1dvNKMDfSHa0SYumjLtc+P6hJUzVJoxTwZYkx
	Ywzk7DW7xhHYRggtHLOIMzeUbgBGGgSrWmLSqQdaFH0UFFX5l81i6T/ANA3f7l78
	p+P/hw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamypcpre-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 10:39:37 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d3ad11f50so21415831cf.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 02:39:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796294377; x=1796899177; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hAarRqXi0pAiHq+RKm5iRJp+gC7fRfEmwmfrqfPsRa0=;
        b=Gk76xJ++0qItPgChnIq9UkAgNqCXukyVdryUfUF/ZFyRlnuQ/8zOaErt+uOStMzACv
         df1YvU39OSWxGx60abfTAEXO0wOOy8PU32uRb6wFvG0Y7jM9bEBn4WYFwx2XNNYA9gDr
         xn1NC9kNL19qtbMaGnBV3H1V6HiNmpgbwrIg5TdtYER7sn4lBg4LG2SyDCna4lgXESMg
         nB7inUkaLF7RO+qbM53pNAitwug5sMimKCWDOJDF9vsmDHf7weCJjP3ZaFXWk9AXYyMb
         jzOO9B5J6SFl1aKTGzqE/MyEfQrp8QuvLuAR8zmi1tpopRkDaTFk6hV07j7j5jqYXzcb
         GQNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294377; x=1796899177;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hAarRqXi0pAiHq+RKm5iRJp+gC7fRfEmwmfrqfPsRa0=;
        b=MZ2kva1DrKlQ20jxX6w94xSil+sXJpMBBbGG++p8b+mTHe5eCpGlB2pM8+DNmIxYGx
         YvVV30wPdfhjmcyjMVJwyGtI8J89iFbLAy4FcV5dDM7iBkDwsXh1cHLBfrN9htsq8JyZ
         BRSMK7eFvBMB+C8LiLQigt+36EY9iknFBp4u4PqJgi9w69cS26izk2/qPabaxuNVuZ9C
         qkpagjl69XyBbpria0qQEdzZX6imThXAcJbodo4ndyddmzBG3z5M3OUs6tR9kiqsanZ8
         M4nG1WuzhVS7O6Zi7gCOmnh3WRavw2VqWT0VmNGpYv0lWnYQctJRr8/SnHzxJgnNyXYB
         5V/g==
X-Forwarded-Encrypted: i=1; AL+hErHsCcNPrZXOD4dpD6DG6/dZIlHDNFkj9DzV1x43PxujlzgzgEsdFaEGTn8QzkvEYeRqi6olgbewPbdr8y7x@vger.kernel.org
X-Gm-Message-State: APuU4Z9R/VUMKq5I7GlCkreLTdfopG04P/bIPKF0/KZMxSV0qKo3aDj3
	jGZPbUHeqyEcanVlVQ97kz6uv7RTRD6JAHx0FbSEfoMk8Yf0oJT4O6pf6Eno5NjQHEW5fy061in
	inZJQGimw8PvBdABOPsaH5hBKKbcE5HqcCgYkylj5A5GVVXl1fzrwQn5IqdMeDkFUafcPtFtJov
	ck
X-Gm-Gg: AZFdTZe12AfHpVp6ao/loZFQ7dilriueokibKj/VnyRusXE0FJ07M2/9rl+mxnJ03xc
	OM2QXDdzduFbm1uXfPVifnVlwEWDsLzTeZbFwy69D+9H4GhrKN+rxIziR+uyxOVc57OjuErmkS4
	A13Mzw380G/uNvdV/jeqR1nygELWOFL5o5Ouv6/wFirotoANQ8pNeFm+5P+m0AzDeI80EEICjup
	BOXAaSf7qqdiQhMsNhEQ7ObBr2FVel/TayjQtwFvIcIXtUlnA90pBkLIXPTg7nF222ibFBuoBOw
	Ii6UxKvJL2vgJSOuWsSmXsMWeHVZNFsx+Sbe+OCuEAxRnSVz90U1bRlgzYkBrvy17ipVyQOkznV
	vwqm3WgKzSfJ1dRWS7wwNEhZD+3bj4HI63eUbv3XVqtFpBENyk9IlT8MbIcIgAq81egLciQ==
X-Received: by 2002:ac8:4912:0:b0:535:f9db:3b86 with SMTP id d75a77b69052e-55e2ab0c37dmr18133971cf.3.1796294376920;
        Thu, 03 Dec 2026 02:39:36 -0800 (PST)
X-Received: by 2002:ac8:4912:0:b0:535:f9db:3b86 with SMTP id d75a77b69052e-55e2ab0c37dmr18133721cf.3.1796294376474;
        Thu, 03 Dec 2026 02:39:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea3701sm1492900366b.48.2026.12.03.02.39.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:39:35 -0800 (PST)
Message-ID: <ea010cdd-b72f-473d-975b-d95a2df07e70@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 11:39:34 +0100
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
Subject: Re: [PATCH 06/10] mailbox: qcom-ipcc: Remove IRQ domain via devm to
 avoid ISR use-after-free
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Bjorn Andersson <andersson@kernel.org>,
        Jassi Brar
 <jassisinghbrar@gmail.com>,
        Kumar Gutta <vnkgutta@codeaurora.org>, linux-arm-msm@vger.kernel.org,
        Manivannan Sadhasivam <mani@kernel.org>,
        Raghavendra Rao Ananta <rananta@codeaurora.org>
References: <cover.1796286447.git.lee@kernel.org>
 <461b81989c852bbc9f1340e98f81dba49b828667.1796286447.git.lee@kernel.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <461b81989c852bbc9f1340e98f81dba49b828667.1796286447.git.lee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX6RtPpGanR2M3
 t6hLdj0U994rtBrsZf/gPJPkYEFIQt2hyIzqfNP7FqHWiVIlsyT6QbBz1IdIS5R2YHAJyHkQt1a
 KNlgVVE+DPCsS1OYo4bT50dKRVc5sIc=
X-Proofpoint-GUID: lqPF8IyDwiijHkV0S_-D1d8VsF1GtbMI
X-Authority-Analysis: v=2.4 cv=U/8Hnuru c=1 sm=1 tr=0 ts=6b1146e9 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=61CPhN0ODZCNHQRGL1IA:9
 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: lqPF8IyDwiijHkV0S_-D1d8VsF1GtbMI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX0s7e3Mkdi4To
 z4sa6vI9Xp/aMU/YlFWlTxn1J9PTywia6yhaTMwhWXNR9ap+kiaVQv+6PzGLEyJk5dOsBSTfmYc
 8RHgHDF3rPZHy4ToZwdi+PR4W7w7ePUYv8g8UzTWzOFaZYcoeYGlbdPJmoMfn5Vz1UZq+Fvot87
 hUCFv+WGDkOce6Fa2Sfpizv4MNeirTjIpN1SUM2XJ4Q6lE8DS/FrBYKsOODN+TXGvq2Uf/34uZt
 EHETkc6a7RTffidXBRA5q3M+XIBXQ2BuoCb8m2x93xusSRIMk+1/5V4s4BAEm4eGTA2UAhOhtDm
 lziuaXzVFKUqqYpOhXyANXI90esfP8sQKq4zdsJ4jnUeufY/YlutrOZUdfBEAsS1z5/9RVIF3uN
 h45E832Ou57D3f3V1XtuUxSNvsUdFSWoZpGMXftC1Ev5Bi5/SX23J8/ZZflfkoepsbXE9v2rD5T
 DuZHd8T9EJB725b6xfA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030042

On 12/3/26 9:28 AM, Lee Jones wrote:
> qcom_ipcc_probe() registers qcom_ipcc_irq_fn() using devm_request_irq(),
> but qcom_ipcc_remove() manually removes ipcc->irq_domain before devres
> frees the interrupt.  If an interrupt fires during unbind,
> qcom_ipcc_irq_fn() dereferences the freed IRQ domain.
> 
> Register irq_domain_remove() via devm_add_action_or_reset() immediately
> after irq_domain_create_tree() and drop qcom_ipcc_remove() so devres
> tears down the IRQ, mailbox controller, and IRQ domain in strict reverse
> order.
> 
> Fixes: fa74a0257f45 ("mailbox: Add support for Qualcomm IPCC")
> Closes: https://sashiko.dev/#/bug/linux-f9f9c7a3-ce00-42b7-9a78-843c2f3712eb
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
