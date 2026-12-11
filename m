Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989863;
	b=JK1CdXG3y3CWLERMIMktOX4Xdg2jfEji/YhZvRM/jE6hDxRyur7qsXs3E3BPI5cxfh3X
	 MXJ7q/09fD7Y0QrT35xMQM38HnBVEWzMGDVUbk1CUcKKbRaJGNRg2UTiMih/hDFgZ4u+H
	 SFNDvX5xdw+UjYNwGUilYcxw7TnCTJSe8Kl/JMON6VFCxaVE3Aw0cerHrWfOZvBOn6W7J
	 rOxNr0bvY3VaZ2cSuhLw6Rs2avNhmAmCzHug8+y5pZCmQahvDx5xaPaswcUFet+tJ7V+k
	 ALHvhExsYiSooVf57ezm4JgATSLoOTx6sCTpLPIqljGCSCpEvTmp1kgWqZ6rvtpUgfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989863;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5Y9cT1UquawuybBi155I1rDeKIAU+xRekS0NqmGP+rk=;
	b=cgroJC5JrCuumqSmWmB3GDr4vX8cSlW5hscpgWcgTiBrFGymcM2MsaCkZUShWibF9yV4
	 CErhTDp6HC2l2Ua3ExeP5pWnpKJ/4D1Y+YOkGAlcByxPBMj2PFELArxKcBrdTC1t/jS+w
	 1LhX79VHTevN8eqpiUHdIZJGexku0Dz7rivmNeAhO1vBkU12FBdr6dWXty3eYVjwfXkR9
	 eNw1rhfDx3Q2Xstg8fDXqAVCytollbiHHkRTRYKm3wf4yJTZJAuTdl7v2l4mchku5sprC
	 w3HC75REO9dbbTpzJXeUF7HWreNi+m/YRD0NwGY8Bxu8KyKukNf54ZwvytPnEuejsiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aFD2eXZQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CSXay+p1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95E9F606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 11:51:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95E9F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aFD2eXZQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CSXay+p1
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pUmY3513015
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 11:51:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5Y9cT1UquawuybBi155I1rDeKIAU+xRekS0NqmGP+rk=; b=aFD2eXZQmd2dqmot
	9uFnQYOcFCkWdTijGmTRA0yrQB7o1fDrpi2q6WGTGRgrVQFuJ4XuqDUD7DTriP3D
	LpPNADUvw136L3EGfm2StVuDi/qMNpv7Iylbwec347hqNabDU2Ms3C1Js7oHLmxH
	CEpiKfm+3SGGwkTR54CZIZiba5hwooUAHFEnoGsuGiQTc5fIbYzHdz/qEoKLYfa8
	zboN/H5gc/CRe4NY251aVFreMn2VFo3EekZnWj02OOoco3zFXtV0rRtGXHqThIcj
	6O4bTyuFlREvbTxZkV/5U1hVm6p5MuB6Vj/G9fXjISaWR2tO7qKsHoGubgB280m3
	y3HDbQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdb4pb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 11:51:01 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5476f5bd009so3163461cf.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 03:51:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796989861; x=1797594661; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5Y9cT1UquawuybBi155I1rDeKIAU+xRekS0NqmGP+rk=;
        b=CSXay+p1bMm4dBt8ErhEuIWFLAcqIVSXd+zZ/9ul3ZV6odEiYGIks/vyBfC2oMgeE8
         KoTmyXcMt0MuoVbXViP4ed5wPBsYQyVSM5lgnhp3nsii0k3G9Sq3w5A3yExScq9/nGbV
         cJQMMmyxOLs3z67OOH6cXu1rMu12PmCIhT/+ImH7WGcgZoPV+sHkuEEqcYmtBw0o+45I
         k4ztFItHv7bs5QFKev+HQzIAMD2XI4PvxVirgvTln6FFhf1LDYGC2poHyEiAB7MMyWVn
         RQl7qfXtGwsanZcQ5MsuOaFwIUtTOzMNgvB3a9r0/q9xn1Rn4teJEfjvp+FAEgDqeI7+
         JGkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989861; x=1797594661;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Y9cT1UquawuybBi155I1rDeKIAU+xRekS0NqmGP+rk=;
        b=y8AnF9NXIV28Wjd8gO8MtPCZRXg9u942qhpEJ2zfQZZ/yKQXO9Mxe763NGRgWc8Qtg
         hpxW9vbroFfVR7Rt4WzzfQcdMOTmxkhEeZ+w8PbXGzqSrA17W0tCBRjQ8/rLZnkYRE6A
         +iyTpjHIeSkQXu04r73lvxem4LzEA+JxaywWuj6YKKNYBR6nlbTuOPUPyW6P9oq5fzCV
         1iKqpT5ke1lP8hoTF0UDm5geVAnKPMiNYPMMevdi+NutrhgkmX0YeXrYQof83fGGyPxu
         KBwaDyKX1FJVjvSjMLgC0xfG+AOjvcrfJqVV1+cahtBtEYiAX656/mryKG+5PqevJpUp
         snyg==
X-Forwarded-Encrypted: i=1; AL+hErE/eW/dcNKC1YEcMYQlcLynglUHVAE3lu7KumclC87QsbBi91C9y8MGXjj1yNWY0GaHejW4zOM6fHo+wNzD@vger.kernel.org
X-Gm-Message-State: APuU4Z94iiMy8yrwBbCqEu+sIo44H6KaOdcnUZsWddNf8yUDrqWfhsjY
	G5T7/Qb4/S5RiLYicSYt45nusyjSAy3SINU4+eskXnMKSKlHOICgScRRggoMbEThX+DZraCsQy+
	JHf2zU099FuJimxVE/MOS2OezaBFAya0wRK1xUTR90Iz/YOrbsWgc8EMBRrwCzkrA6a4dE/n50T
	VY
X-Gm-Gg: AZFdTZcqBQu2BbTYxaXifbPuHpwidyF2LwURZouRA1o+BPD6Y+XeNvecw5QMGs9Jg7V
	Z0reRMT4pWWT+Ipj5nLamO8eyFYDXby0blCR+qBT2Do5HbzEYslIVXSW6vUWsl24BA5au9raVyH
	I7/+AL3UEoBlaUphfrUtp1PY2m2h71pW3K1SILiYaGx3+8Fig2WMhlIdrK6++U8IpAYFCIIclRg
	uon5ODt94ke/nDJ9rCq+3vvMjN5N8ZNiM5dHPmaV7NrTUydkoBzwn7HkmAKJAWKsMdvytG/V9ao
	Cjd6r+gV9pyWKJYT6g0l4+Z3RL/t6Y5ggF22BunEFDP2rbmNT15yI0UzSC2mYtIb5rnbT7KyhWw
	y0aR1frH6OXwvFUtDlFZdNW1+0eTHzfMf2Frn8IAYCb9wXRICgVnsrMeegWk1jhf+cIPzedw=
X-Received: by 2002:a05:620a:44cd:b0:949:a1be:c22a with SMTP id af79cd13be357-94aef31e3b8mr164520985a.3.1796989860648;
        Fri, 11 Dec 2026 03:51:00 -0800 (PST)
X-Received: by 2002:a05:620a:44cd:b0:949:a1be:c22a with SMTP id af79cd13be357-94aef31e3b8mr164516485a.3.1796989860198;
        Fri, 11 Dec 2026 03:51:00 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0656a80sm72073566b.8.2026.12.11.03.50.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:50:59 -0800 (PST)
Message-ID: <0bf45919-d96f-4142-aac5-d202f69ebc71@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:50:55 +0100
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
Subject: Re: [PATCH v4 1/4] leds: rgb: leds-qcom-lpg: Fix single-entry LUT
 leak
To: Fenglin Wu <fenglin.wu@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Anjelique Melendez <quic_amelende@quicinc.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Pavel Machek <pavel@ucw.cz>, linux-leds@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pwm@vger.kernel.org,
        linux-doc@vger.kernel.org
References: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-0-0c26c69df009@oss.qualcomm.com>
 <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-1-0c26c69df009@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-1-0c26c69df009@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: XgybNJNDKsq2x7KpMT98RWk2bkf76YVp
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1be3a5 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=TNBR2Ax_Vb6X5Hj9ytUA:9 a=QEXdDO2ut3YA:10
 a=zZCYzV9kfG8A:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: XgybNJNDKsq2x7KpMT98RWk2bkf76YVp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfXyrkfYYWujoGp
 UjmaMRMkrGzGmMOtcGpiRq103/TTDyksx9XjZgAJZXLsaOhkHBJJwxMZd6w4+5X9Tsz4cPlG2ni
 F9Sk+/U3tFYUOhLJDPducLPuFLdEoJm3AKU+yj8rnYtA72n7TvtWecbmjFZ5908FCKTdZrH25Tw
 FXBeixUUDNgcyHG/p+TThF5F88whcpD2Livkx+0VU2PAY3Lpzuc2xetsB1W/4JZYqzspjw6qi4P
 RXpYzT80W4ueXZlfgy50kw+VXyKiswDwUI8OK+YZS85Bb5StI/nGONWWqMPzMne54Q6VVcdRsDp
 NIer+LU0tM4zCf/ihVOkBKZzdzsVOzoUhslwRY6PfzbMAbHMDnG1jRMMnxD/Pdz75HlqIDGNzy9
 xMKXtyZXOZYj0cjI5IDlMPnrmUiTeebNxLGSM1+LTXQ2/ZSo1+yO/dH5WHPs7Kpymb3WEJvIgUe
 6YpfEg6uaKyuvCG6e7w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfX77QbMFY8uxG6
 WnC5k3vZFTMLyzgxAxX2Z67Q8ioCpPjqXTqoexndwtK9mHf8E5LOr2pDVuDe0QBqoAw3YNhQEkx
 JEEGkJ4Efaq8CSqI473/4/ofNpks448=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110047

On 12/11/26 7:34 AM, Fenglin Wu wrote:
> A 2-step palindrome pattern is compressed by the "ping pong" detection
> to a single LUT entry, so the high and low indices of its allocation
> are identical. lpg_lut_free() treats identical indices as an
> unallocated range and skips clearing the bitmap, so the LUT entry is
> leaked. A single-entry LUT range is also something the hardware must
> not be programmed with, which is why patterns of length 1 are
> rejected up front.
> 
> Avoid ping-pong compression for 2-step patterns, so a LUT allocation
> never ends up as a single entry.
> 
> Fixes: 24e2d05d1b689 ("leds: Add driver for Qualcomm LPG")
> Closes: https://lore.kernel.org/linux-leds/7e474cdf-fcb2-468d-844d-f8afb5976d16@oss.qualcomm.com/
> Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
