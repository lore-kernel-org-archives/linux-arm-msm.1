Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796125000;
	b=3UTRVxVuWbDxNM1+f+qaz6dE8Z9w3sdMdON6Rm0oQ4/JEZM1AS+YYIAXpxxyK9KzmTXW
	 PZFkG+TDfKXN6fJIWR3TfDPuquBOXPAANV6rGeVBnmScdbXYmHGHOB4DW+dhQurdaemOW
	 wWTi362bJOM0+4jzHQaE1Vi0rWd7/r64I5k5Ae8PmdliH+mgFc6dYWTyVv7cD6HltJkiS
	 F2sXfeq7S3FvFx+H8uqnPcPIAzlWX/DV2gz9+W3OWIJUQniubFbJ6FpxBSmX0kbg5OijN
	 8FGfhYB0MGCCE2NbCLGQzu8gIBsaIYP7tnlnD2Ca9YUbUu1oZnjO01Pe9BLr6JvVcgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125000;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=L7t6Su6l9ztW+AmHnC08Y7nnnGXWQCOAn6EPdCLaMho=;
	b=z58iDjW3mx2FficWxBNPo7LupRXBJZ7OOzdYpiwteGyTI0EPwRkSLvxKCCaWkr+e1Kjd
	 6JWtosz2GFzvrRoWcQOqE8JKR7TKuraBre6S81xChatgLQMjH9eRyFCR0RXufXBK+67EG
	 lq3kccK5JGpu5+dwpbzWtk08V5b48bC4uUt+zy9fb47KqerUHePJbwLkasp/Zy+sxAInt
	 HSHGCkcuGUjZCfFFAJjBiHai9OJEhqgLAimWb52balmPwJqTH/bas0iWgJuk3mVdWC99l
	 DrsJ7qeC0cQFFFhjELk12VeSEdwbRDv+pEpCsVD8H0L+tkaTdB1LCHiwIf+iOPLyVTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o+xgAgx9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eaf4Kd7C;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD782606A327
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 11:36:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD782606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o+xgAgx9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eaf4Kd7C
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQ73Z3856894
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 11:36:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	L7t6Su6l9ztW+AmHnC08Y7nnnGXWQCOAn6EPdCLaMho=; b=o+xgAgx9tXodjki8
	QhL0EGj9kJHe7OXjeugV4vfKLOi4D5g+fWl1ur7YMBVKgvb13FFc2dSxdktbI3Jy
	9zKva/WcHyBAGSlGMSfMcbPOwkv/KX3ZyNnnSvtRBiz4q6qA4cFQ6GZRRNXXS4md
	iJeIKFVugvXdOheWIp654Acx4L8DHaW9uH6VzvZe7s7aqW78fnxJ7W7BNe0Znzc5
	mz+OMbtBoLIFlJiE/zovoyiqISZ5EhAFqYG9kqg+Dq/Vcl41vt+P9Eq7JXRDU9Ck
	J/z5ZvgdrmbTBpHLIJQeVa75ZhAjXB9uMO+/s+V1w5BCQcx4OlPGw2+OFUPahnVA
	GzrzGA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng0upm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 11:36:38 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9308eafb465so2228569285a.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 03:36:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796124998; x=1796729798; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L7t6Su6l9ztW+AmHnC08Y7nnnGXWQCOAn6EPdCLaMho=;
        b=eaf4Kd7CwaC1J5+7VBaHpMuzZckWwdEgKmq6B2/8fOvyDBIp28IMthuL10GIvI82Kr
         ByfEcJED6Hh0wN8nBVeMpo8PyjGvRlxFhtSb18pq1bur5Ix+cNPq6ItyGxjOtVvPdDTK
         e0tL+jqP6jxPGwVjDSpG2sNOzm1otLb279TXkh9Sz5Wo6ANINbZ+WJWLR9lDqUgP1+1v
         AVu/zgdtnG3mY2EtPPzQ50b7KUM11Y86UqtxSX1xP0zcfOEPWm5OP1+2YY7/xLSZaKxk
         XLvMrXaBO/bS0EGaD/YM0dniSmp0ZUwVH8lRaXXK3FScCFjgW4RSJGhYcOPjldDX2srq
         av3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124998; x=1796729798;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L7t6Su6l9ztW+AmHnC08Y7nnnGXWQCOAn6EPdCLaMho=;
        b=syS5rvmU4hkg/p0xyOrIJ7i/+Jn9TEVEt5JmUt3Mkr2+2xEv5nzbCOzNy37SMysYhQ
         y35Kn4zrd5wlN93FTtnZUEkxSuCrH4ntdB/NgTMBXPlUaJhLVbNA5lRhJnbm06pmawSt
         4f5X7IPEwNOocdNzMT32/MGVYtmjSL2UKG5Zjet5TtowBoAxQt5MEvDs0fp6dFoTE6Ep
         fAbYVUn3KhPuSL/0t3CcE54A7BdTRHW3CNCsat1UJGFkM701mTtYVVnW1ufB7rhx+Gfj
         nZFPAHbQGCtlEFQGlYxrRuAx0BD4s5AbKE6O10XgrQGeFu++ZslJF47/amutZ7JisUzX
         eWkw==
X-Forwarded-Encrypted: i=1; AL+hErFfiC/nbBiNd1rF34EgZzQ0Mxr/CRODuJg5N67DKBafIVtnZSVZ8KjHaH6BXCbRPtU4IbMRoeXinTpTbCtI@vger.kernel.org
X-Gm-Message-State: APuU4Z+4Me4/U7RN9cKMhExoQRmj06j9pLQW7E13QGgVXjFKjWLpUlb6
	opJcmH81j/WLTD70eIdVz14GklJXbHTBuTDiD6wbsdExfQRBjNj5mPj7GzzTazqYHdhEcC0dktz
	ltLgbtA23INFwBbyKmGZsJVZXWG1DwL/MEF/u/etn5jLZDHaF5lOR92fg4aI4fVLD3VmP
X-Gm-Gg: AZFdTZf09MJaoHaaVI7cbN13txZXUGBgZrzuvrd/QLbLOgKPzHjAuyMaXpiXb5pBqsD
	7czRPKz9rOHz/kZCEGDDZtH/Ff4ZElCUyPLenWHFoQxTJH//bP3atynRBDCL0A/3KPDuJ6hi/Zf
	S+VwVBPp6wkkkbiOf/YnsCmKBNXKGt7favrGzQCUddqPLIC7Xx8KNIky8WsUTYkYZ/Aym2/R2Ku
	KFbPjYkaTjsbllWnN+OmiBUsB2J55RMTNjN+obpdw/kYfIyaS89tmtFrHQfweK9jJQelVB9RRRE
	SWSzTsbDhRSI/+RPxuRpZZBiqM/ULfw1qJ6POXsHgtzoSJZ6xgunS/1lUE2uI1Cn/7vyNC0Xn5P
	ewb/3nB+et35T6QecgccHKl1k5BDKl2IULhPSOE0Un/83l39pCBQ00/vqJ0OV9v74itDtSEup7o
	sZENLBt+k+7+3i
X-Received: by 2002:a05:620a:6607:b0:93f:2c95:658c with SMTP id af79cd13be357-949ba99c7cemr6486648585a.14.1796124997845;
        Tue, 01 Dec 2026 03:36:37 -0800 (PST)
X-Received: by 2002:a05:620a:6607:b0:93f:2c95:658c with SMTP id af79cd13be357-949ba99c7cemr6486644885a.14.1796124997396;
        Tue, 01 Dec 2026 03:36:37 -0800 (PST)
Received: from [192.168.25.64] ([94.155.124.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853c9170sm1060616535e9.14.2026.12.01.03.36.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 03:36:36 -0800 (PST)
Message-ID: <962202b2-f33c-4c16-9383-b2d613be1e2e@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 13:36:35 +0200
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
Subject: Re: [PATCH v3 4/8] media: camss: csid-gen2: Report the hardware SOF
 timestamp
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261127-camss-hw-ts-v3-0-e4b6ad98ce9c@oss.qualcomm.com>
 <20261127-camss-hw-ts-v3-4-e4b6ad98ce9c@oss.qualcomm.com>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <20261127-camss-hw-ts-v3-4-e4b6ad98ce9c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: UWBRC7AuCxW8YRqg1IFZ6k1JWjm_UQ92
X-Proofpoint-GUID: UWBRC7AuCxW8YRqg1IFZ6k1JWjm_UQ92
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0NiBTYWx0ZWRfX2B1ZFbtnL9Ym
 SGMqu8pBnobUKU4vXzVguvLhywQuKEUDC3VVi0lgMnlLsxr7W4aKyQRSXeCm7agFOnd6R82GQij
 m185QjCwRQJ28uhNGUupOlFVeu7TKAbbt8vc5cqkzDylb8EMdJNgwypzI3ztrw37WIxwJFwiFWd
 /ElgtsuD6Y7eCEAJ6bYDnJDb4TLI9MyagqAiSaS8m41hONFkdpyKfH1HRxSJVTDhFwBh3qo/fwZ
 B67hb1OeNQa4pjMX1Euk3tehQQv5d/tQkF1zsa+ZoOXSC0s1INfH6OKgSX51ddVqw4waRxZQTqL
 qSMHCiw6r673zc+I1Hd/7hI0ztuDeTR7hZbn8t4YvTRb/kTJlj0HqnhE85BDIXudTUZjMCvUTuy
 QV79oo8Zs0V9b8iBwod0ixNDy14q+BBDvt0h0CKNm9NEDFKsAh64fu3o05DBnmleTZ2x758vTkP
 AnOXyZ0vTdv8e3lcW1g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0NiBTYWx0ZWRfX6O5LK3jp8v5a
 UcVe/JckYjWhqZFQq3GrxZMl3D0bcxNdhH/L6HoTJYMdTBq0hH4SJfKTIymVPiadX8SpUrt/J6n
 LGb29s3Iwv4lpXIO+tI+LnMW6x98M2o=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0eb146 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=eGCDHFSXubCXFTSSGhjuOA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=C1iuyIOyw383eEmvdYgA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010046

Hi Loic,

On 11/27/2026 6:11 PM, Loic Poulain wrote:
> From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> 
> The CSID latches a free-running timer value for every RDI at
> start-of-frame, a timer that keeps running across system suspend. The
> driver already enables that latching, it just never reads the result,
> leaving the frame sync event to be timestamped when the interrupt
> handler gets around to queueing it.
> 
> Implement the sof_ts operation to read the CURRENT_SOF pair
> instead, and let the CSID core put it on the CLOCK_MONOTONIC timebase
> the event carries. CURRENT_EOF and the PREVIOUS_* pairs are left alone,
> following the reference Qualcomm Camx code which only interacts with
> CURRENT_SOF.
> 
> Upstream CAMSS uses a fixed mapping of RDI to virtual channel, hence
> VC0 => RDI0 and VC1 => RDI1, so the event id indexes the register block
> directly.
> 
> Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/camss/camss-csid-gen2.c | 15 +++++++++++++++
>  1 file changed, 15 insertions(+)
> 
> diff --git a/drivers/media/platform/qcom/camss/camss-csid-gen2.c b/drivers/media/platform/qcom/camss/camss-csid-gen2.c
> index 85e9eaf78df75f95d5f44f83b45dc7a3633401d0..47b0881e9c9942eeeaef53d8aa6b466ca21a366a 100644
> --- a/drivers/media/platform/qcom/camss/camss-csid-gen2.c
> +++ b/drivers/media/platform/qcom/camss/camss-csid-gen2.c
> @@ -376,6 +376,20 @@ static int csid_configure_testgen_pattern(struct csid_device *csid, s32 val)
>  	return 0;
>  }
>  
> +static u64 csid_sof_ts(struct csid_device *csid, unsigned int rdi)
> +{
> +	u32 lo, hi;
> +
> +	/*
> +	 * The pair is latched on SOF rather than counting, so it can be read
> +	 * one word at a time without tearing.
> +	 */
> +	lo = readl_relaxed(csid->base + CSID_RDI_TIMESTAMP_CURR0_SOF(rdi));
> +	hi = readl_relaxed(csid->base + CSID_RDI_TIMESTAMP_CURR1_SOF(rdi));
> +
> +	return ((u64)hi << 32) | lo;
> +}
> +
>  /*
>   * csid_isr - CSID module interrupt service routine
>   * @irq: Interrupt line
> @@ -459,6 +473,7 @@ const struct csid_hw_ops csid_ops_gen2 = {
>  	.hw_version = csid_hw_version,
>  	.isr = csid_isr,
>  	.reset = csid_reset,
> +	.sof_ts = csid_sof_ts,
>  	.src_pad_code = csid_src_pad_code,
>  	.subdev_init = csid_subdev_init,
>  };

Looks good to me.

Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>

> 

