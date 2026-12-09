Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832992;
	b=34dGhhPnATsyqX8tcNXkftZ61LzZPXr8y2MLa2ghi8QNOhCXulSuBw/FIh4VhYVcjBNw
	 ZI9Di5WJ8/5ePaN1Ahvswn091c8JhAKUauN2yqTeoAquTac51XL6gkCQadhHASlWrLxU9
	 3i23sRAQkgUjqgQPyCaoSmNphTVA4BWNbDrjToNRYGwj5y82FBK7Je8DjRZWE8Chfvizn
	 2YMyKUiMFqei7izY4dfewklSB9ePOw8i+0WrT6arvxF9iI+Twl2mFqm1pi87Hkt/CM+hi
	 tsiC2D50j75/4xqLKmFGoT8yjnW02PCN1eaUZr2FfAztRYu8wHK7Jsz3u0MdvWeFUPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832992;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MoFT7kYrwmc1rbyP29dMF4Al8/Swb7rXmIjdgApaUkk=;
	b=Yx5fo2VLXVguJUpUmITGDZ1sgWt3FUR8Zs5X+62K4CUzDhLkkxFzfXR3VofLBkAdrsBF
	 qba5UQcNkq3mJ4cWhT+Laabkwx8Gz2AuHOLw24m19wJccPZd8Pti9Hbiil58uAu2ODu8L
	 wIrzfQT6OAiWwIp2uy664t5ahC0V88QKLY69ihSK8KTQOeeJIGHXqn26vwcP2AuXt39FQ
	 6paCXspajRSk/9MCDATfWVIhB8VvYeGzRGzJYHZVDciO3Zn1lxXA/R5SLrWwOF8HixWmS
	 li6EQs5MTSfiarGfLyqGTiiEJSltEd1xtwoQqo36BxFDdP8wBNP0goxEs/dI/U0lq/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=khOp2BHo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ftokImUK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C3B3606A334
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 16:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C3B3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=khOp2BHo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ftokImUK
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Ee0Bt1658572
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 16:16:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MoFT7kYrwmc1rbyP29dMF4Al8/Swb7rXmIjdgApaUkk=; b=khOp2BHoBm5mQrRh
	F2T4rVED3bAkKgzqOCOp5UMr+Jh2r5iMxf91NbAtp1jHrKbEtOrMqNVmUaq8TIlv
	9GERcUU8vBLS+S2EKgHnptT+onpvGGaWbW2zgneqaZ0pJkA+ZGr4aUsYqiRx9BVZ
	xY8urhOIhzHK5oWc31Rr6VlKcgIIdtioWuERTl4qYZPilvdWV8yAr13RwXbO7dCQ
	ylkdyknQMe4iUDGJR2PI6B9YA7G2Zk4c2swY5k/tr9YvwEGYdk4iexNBHZm9gyyQ
	kVmHgq4EVPOjBJy9rMJBkWqHvccT4kCALwdWUtxGS0gnFJhEFIN8QzyROCrzgxwP
	cSzisw==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xv8hxf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 16:16:30 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2b1f60da7so51556137.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 08:16:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796832990; x=1797437790; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MoFT7kYrwmc1rbyP29dMF4Al8/Swb7rXmIjdgApaUkk=;
        b=ftokImUKJVpRme2TKaZuqSXsj3TQMgfEt9pyVkXq8pjgt7+1kiTwFdA1iRCC2qIxSx
         BHQgja92rraW8cStEtQ+LFUmNPR6zTqLMral2D/pNWFqmwm/AtYWuW7h2hkiwP8hbN9s
         VXScU6UiQOt2102FFOwtnRs8QPNmDOsQHYCpC4mTXSYBZt1K2hED2FBlN+lbIYquSkpq
         65jgBPr8qR/BEmOoSGj8scTomFKH/eagrawfPJZprB19xxUKKDVm5GrEKYSz3WcApNrM
         XuGTYyqGSfO82E+Fx5WGIe+s1RE19Gd9xNw+8oUCWrSWLAjQguPw84NxAX3BgLXYPwaL
         Sm1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832990; x=1797437790;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MoFT7kYrwmc1rbyP29dMF4Al8/Swb7rXmIjdgApaUkk=;
        b=SMMC/By3i2fw4d1M26BnLwJKyB6sE0f3OuGUAO40ggvSQUl2Ny+Y6Fzvnlbi/MZ+u/
         DAeVSuJ/TpZA7cxJr0F4jf9btiieVQktXsAZXFnhsIQD6kTJXAAUltsPjZ4O6oJIkUID
         L1bknVcPQ0HJR1U5bTaUvBMBQTLRsLSmxZ7r2xbGUx/HTHgZl7wt9eQva9mnTT/XIy+E
         szgEgw/F5fDTrW6AUHn74yhETBMclADSeEeeQl/ZTVGoW/+pSWrAYt/MZ+cxE7zSp4ir
         iUidGeJvoohInxDBVYQXoxz347qUXUIhKNZ424iCiAXPlgRA65GiXrtwGZQADyKzWBkV
         6TKQ==
X-Forwarded-Encrypted: i=1; AL+hErGu/UTYB4xHceIK4L+4hSWoAQrWZYkf5b0y1d1zC1qCvUyS4hGKo5RNEdVkgGqYS+zk3sCFqXk5WMQnrCWY@vger.kernel.org
X-Gm-Message-State: AB4q+uGZbNOMf7ycG+POCttgEtABwIt7WoA6ZhmL6oTi/NXTdl2dtnLO
	nWcwmgKt6Da8SsKUfm9ZqLlSs7YBUWErVXH2FMSuXK2xpHUJHKmeCjbZGaxBFOalmrrL/Z8hujO
	oe1RqUV0Xy49XoRi83DyzFWg4oKBkPnNxjegd+z3FFYVcR0dMozOuKf1U2wq3C4z1ngky
X-Gm-Gg: AZFdTZf41HPxMIdpJU8JdS6hz4JzcKBLjDcbfkSsSymO2CL741woxFHcQ8gdyIRmn5n
	GCrKz0Xw0Q5vJr/Xx6r5w8BI0lVjVuJ1HorsYikXQ9ZZROHs5sXnHZgfc5oEY2zxvQKkf+Rfqju
	W959MSWQAZZVik+cVft8q2egmhynmU4ItIw23VSyNkl26Imv75G6RNiCMXt+gMLXRfQJOf585H1
	zLtmXBsmPaxAKrNhe3Kay3waF+nRasPA5tiKd6pX+t+ijvFoMdVhZ4wa0eEMFqWlZdHrO2UGV4R
	uYS3p48CVLD5P1bqRzptet/IUG4/8JWCV5yP0HDU6CMoiGuu5Es9snd/lMWD8OmNG6rRLBsIH7q
	VWL/7yQ4PoHFGtU4A3+7RuBT7HTXIloDAXbkZiqqEHWM9Zwvz2EEx97ThFkUUj32qK/3nlA==
X-Received: by 2002:a05:6102:8381:10b0:7db:3a85:7ce0 with SMTP id ada2fe7eead31-7db50155984mr996968137.3.1796832990199;
        Wed, 09 Dec 2026 08:16:30 -0800 (PST)
X-Received: by 2002:a05:6102:8381:10b0:7db:3a85:7ce0 with SMTP id ada2fe7eead31-7db50155984mr996918137.3.1796832989716;
        Wed, 09 Dec 2026 08:16:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be65e250cdsm803268a12.4.2026.12.09.08.16.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:16:29 -0800 (PST)
Message-ID: <42c6055a-5eac-4927-84f9-e1ca497b9b84@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 17:16:26 +0100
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
Subject: Re: [PATCH 3/4] remoteproc: qcom: Fix bounds check in
 q6v5_wcss_da_to_va()
To: Atul Akella <atul.akella@gmail.com>, andersson@kernel.org,
        mathieu.poirier@linaro.org, sibi.sankar@oss.qualcomm.com,
        quic_srichara@quicinc.com
Cc: linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261106184312.100-1-atul.akella@gmail.com>
 <20261106184312.100-4-atul.akella@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261106184312.100-4-atul.akella@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MCBTYWx0ZWRfXzluVFJgK4d6z
 lhrcQDMTN69bYaX7DF8Lrk2Rk3BU01uK86zr/2KyGPacWpmRcqM/8C/STK8BxJ7riDqYRtLwHPp
 h7IFu5LTCAOit3tpjzn1Dcbcgkz7q18=
X-Proofpoint-ORIG-GUID: nttfzxlquofvFt_lWcDliEZwizkbX2SM
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b197ede cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=E4ycadI1TCjYcBWHacUA:9
 a=QEXdDO2ut3YA:10 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-GUID: nttfzxlquofvFt_lWcDliEZwizkbX2SM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MCBTYWx0ZWRfX+Q/F68DXGY17
 DlKAkPHlvLbLfV142Dx1BzT5o1hVr0lDCcKY2oOzMXS3GJY6LrbyvAjTy4YqgQoPwAiFL6XCUQZ
 92KrzDN2ojp0WKwmtjE2We6Z8Mvz/u33x6JQCb7sNt+pnDzgTGXAjZLoKCf201jyWMMTtLCHsvY
 EQbRY0A4shcwmM9r4sU06SjtRikwNZoL3Z38luxQtcoIIGTSMFGA5CIfgNxSLPgI+AtnPq7/a54
 6nlt+DOAz1T3uAb4klnVfbJyqNflmtoNXL+HPOmDj/e4P2cDt9BX0F3RB6FU2YIExsIT4kGRB6u
 HUCIgkHktSLvmrKZ6LWq+WgmXywXXl2YoGbHx6q+pG+XFLmGMqt80VTQ0n0HomCSd0Xa7Adivtp
 Kbrc/PLxYYHKSqRMXm+H/t0AttJIsBApPRDnb+9VNpjGGTHLgkKPwpqsjOpQwKga+IclJQmXZT2
 mpPS36Dtpmw9l0l6kBg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090060

On 11/6/26 7:43 PM, Atul Akella wrote:
> offset is calculated as da - wcss->mem_reloc and stored in a
> 32 bit signed int, while da and wcss->mem_reloc are both u64.
> For a sufficiently small da, the 64bit difference is truncated
> into the 32 bit int, bypassing the offset < 0 underflow check
> with a small positive value. Additionally, offset + len >
> wcss->mem_size can itself overflow when offset and len are both
> large, providing a second bypass.
> 
> da and len come from firmware's ELF program headers via
> rproc_da_to_va(), and the result is used by the ELF loader
> to write firmware segments, so a malformed firmware image can
> cause writes outside the carveout.
> 
> Rewrite the bounds check entirely in u64 arithmetic. Reject
> underflow before computing offset (da < wcss->mem_reloc).
> Replace the addition based overflow check with a
> subtraction based one (len > wcss->mem_size - offset) so no
> intermediate sum can wrap.
> 
> Fixes: 3a3d4163e0bf ("remoteproc: qcom: Introduce Hexagon V5 based WCSS driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Atul Akella <atul.akella@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
