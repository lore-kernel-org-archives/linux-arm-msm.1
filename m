Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813414;
	b=Mf9a8/x0dUpu0m7UZ0HG8Tjj2Mab3tQ6qzmjeuJ/+JBpAZQ/Vkj6O+nD4ea0gBzgOkNu
	 jX9G4dtv9vkVwh9l/avH6jD7rXbVgXfkVcwtH+sYQSkylVnT//aUHS6yH46qsjMKM19nK
	 67kmX58HsorReeSZph7FYA9SvihtUkoZTB+pE9NHB0FeMvwjiTQqtN5rzHmUEqKWgDm68
	 W06VtJlXIJM1NOkjw8+G83IXfmbJsQciSHAWaiCa2KcPHJ0YK0OJBUn8f5tN2d9oON5WH
	 zxTEOYUPHpT3/N1JsF9LXS7TvU86A6ytiYbvNWu+GgWjdrz1+rzP6kYsX2TTHz7Ydxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813414;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5Z4VJo8kDsTGuBQmq0f+djmihARtXNgOY08AJQRGrt4=;
	b=NhCYe6xY5ybGX/PdxLY+UOmlYhL1rtrZKLZmTsC3FjqYc9UKvjcRrmmO2Yowhab/E1Pv
	 6hkUmBnthSu2KiS/LWnv2DSnJtU5EGcGALmXR49z6Me7r9sV1369mx2Nk36WDMZNn631w
	 4fLfUWTJKYLzWSsR+eM3HbDatIXBUDYeEFTj2JGtyk4EbL0RcF3uaulIrXOAewNPSguZc
	 ELffUL0eeOtAU6U32prQ1XBzzeRjPPWvHkEx+C6EfgOp36sUZr5TFukwoqNYDA+xOcjiu
	 oo9r9k0F2uOLoHYmmAiw1op94qb7eIoSE1zycJsb29CgsOfhouyxlCiV5tTlyMktWLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a6M3EWM9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YX5XKEEM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1413606A336
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 10:50:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1413606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a6M3EWM9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YX5XKEEM
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASUDr3665903
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 10:50:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5Z4VJo8kDsTGuBQmq0f+djmihARtXNgOY08AJQRGrt4=; b=a6M3EWM9yDtJcVHb
	9RHPAA25wuwTY8qxOnLKsr2JOY//81IAXlO1yenOe1j81pQTP3Frwl0CLXTwdhAk
	aC9bUIr9JLyvAm747fOVELU9FXUN33kJlapTfZYIh/vTD7KLnuF9/9myFlE2gctW
	O5Rt+hvFbz2G+doEbd8bXcB12KpOJMhkbIMMU+koJ7uhPfR+8vjS2+4lqj9cbOA1
	nV4Xf3JgQz9GYaCPqVqgU26JZfmxv3Cqmvgd4hp2xMvxIx8MdKJ92GRl9JjUyQYP
	njX8vK5kghXTY+a0EdngAu06Zx6NmChJhHMxhTzQetBzsvFq0FYDWkeUFatF66oK
	gwbBIg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9aa3wk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 10:50:12 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55c4997063aso1831261cf.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 02:50:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796813412; x=1797418212; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5Z4VJo8kDsTGuBQmq0f+djmihARtXNgOY08AJQRGrt4=;
        b=YX5XKEEMSiv+dRvg74g1uV/1pPcezIP8tVXUwzhafF15rZEVO/FwGuSaYX5KoIZI5y
         gt9QrtNW+faAYVXDuby1/v5Fp1+o9cf+uoLzR7PBesvpOgGZ9sig+7zzNUdTCb8nZVi+
         DmZ72LgLsfZ2G80Sex0rqU4JLtTv0lk4kEVfKqa8f1InUp71bufMkCd5MPT8MkOX1MX1
         BClrgVc+bd2iHKHQQw0xapjeJybDAUDVeomxap90OmxGjaPmg/3do++2U2Y6cBfCEMI3
         X0u4tXWTb41FU4VIoDipLVfMziVW5geLJrBppgsbkAkEa9bOfyPHxTWxd4r5fujJ6M2D
         hFJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796813412; x=1797418212;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Z4VJo8kDsTGuBQmq0f+djmihARtXNgOY08AJQRGrt4=;
        b=fRriR10OKHmmlhL2RbYoyylcnCzUXT/JUUhuTx0f2yNFV6pCl40/HYlxMJXwSshlyh
         16hvovmMIuuRfrFXrWpt3fzMNaKKC971Nc7whqnLRjRYmlseRstioyP34OdpHGqkauN2
         L3xUoropyYJcndSog7W3Gg+DAoIFumVUTjHzQ1WQsj1cy7CofSfJIQPeJeczJ2QqsIX5
         luXvvFbhyJ8x4Ybht5N7YgADezmRNloADnR2J5FNvqIGFQz7SMGAY/NrBF145x6IfOKS
         qDBTQmHTtRTrYeIU6Bo3eKiCQsjQ32HhZtwNcmwEQfaQifUbR7wguYWunZYtQYDwqHcx
         B9Gw==
X-Forwarded-Encrypted: i=1; AL+hErHDSox1FfLGXccMXjPQooDz4LXMTRSMCj33jN42DC3m6nxYQlkKVMKNNM7K9kZlMo3ZGZaMXILZjmaHDWqs@vger.kernel.org
X-Gm-Message-State: APuU4Z+X0et8q+5nQIFJ3h+KVXlryEj3Mv6ZFc8q7h6WIwnrBzIrUdZ6
	44Ev7VPnW81W3kGiipGlQbetSpHURi2XlKota39Gsq8S3ZJ0WelwyY11sxHJ7TV0n7IaxhtLaLY
	dPiNmm/sJBBO61SYRVf7+S4NvXEqhxuCcAzC7lsueLVZ10gZJyPG/jCrCF5zcy+kpQwNAsqEFxE
	Vt
X-Gm-Gg: AZFdTZfiiD63ptl05JvTjsskTEtEL/SCiLoxJty/AJCxK4GzK8qH3yQwXSjlRAruBvr
	n9D7uZY5kvAduPRbT9cO3qI74a+6p/xtV5IO1J1OiBIRS/86NM0tAchyvg+2sqJT0OHZMp3CW1V
	tggqRXM3cgjUDGJAt8zYdCxBsGFP5aZtlr56sDuW5Wu2oJRw+zBEPGEeRxY7li52hraIMN7B1vc
	Lq0Gj+l727VvkqrHf8xFBKTZOer413jMsAr+Gdj3bVaSGcwkHsEJB3x5A+3kQJnRGh8MXwtRrxl
	L/iFJFQO9WxSkd0Ej8wKjPZBrcYLDdF5e2t/U6AcMLDGBWMvXqQsxktWbrJYQo975JSAtoYTadk
	S/XDAL0u63zhH3ohQkUQ2eNlglXh/yf4O7XlKeKUHPK8Re8Z1iD7NHqRW1FxAlYc2Qe997Q==
X-Received: by 2002:a05:622a:6841:10b0:55d:36b1:9291 with SMTP id d75a77b69052e-55e84ea277bmr10078111cf.0.1796813411678;
        Wed, 09 Dec 2026 02:50:11 -0800 (PST)
X-Received: by 2002:a05:622a:6841:10b0:55d:36b1:9291 with SMTP id d75a77b69052e-55e84ea277bmr10077661cf.0.1796813411019;
        Wed, 09 Dec 2026 02:50:11 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc70e0sm67014466b.22.2026.12.09.02.50.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:50:10 -0800 (PST)
Message-ID: <508c4ad6-5582-43a3-8d44-ed514d4bbc08@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:50:08 +0100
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
Subject: Re: [PATCH 1/1] arm64: dts: qcom: sm8750-lenovo-elden: describe
 camera PMIC inputs
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
Cc: andersson@kernel.org, konradybcio@kernel.org, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        abelvesa@kernel.org
References: <20261206140441.3420706-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261206140441.3420706-2-xiaqinghuan@mail.ustc.edu.cn>
 <6da2fa7e-0952-4908-8445-33e0b6720417@oss.qualcomm.com>
 <179679625835.4019180.14963105166187788552@mail.ustc.edu.cn>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <179679625835.4019180.14963105166187788552@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b193264 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=u9x6-gheYYajJZiUJiMA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: uCZHE5YYAG_WitBDhufvhOFjIYbG8xY2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzOSBTYWx0ZWRfX5zdkJchUA+rP
 hzZVMIOhHE72hzA6OkY6ZRYD1KjJPrv9Wtwyws9AxMyGu0F4g/Hb6v2sptmdBYIlOo3eDb8huuH
 g4NvMq6vw8uI1yCJRNlQ+vGgh/05G+jyQQf5n7ieABgydxFBWo6oDyXd6WKDS39pXnTb2CyISJo
 JhNjRuvrnsYB2f+STFdiZ9YnrOqe8fIYx5WkKByZXN/ThrK3m4oDuNgvu2qcYke+tDkT9HVt56d
 1FwYRCD0/isKcYIsKW/wztDtD+rRWcizCqJKfgpjmws1AXhMbOjK0r7VPq4S9QNHDuEcD2VzHoi
 axFDpsCmQ0M0luq7vlXGDXAF7Jep9qwT7iFrLJmRkD5KZNM00y2XkGOQF3bxQbczXGGZw2nOhHu
 yWWyHhjuT51VXJoIREv4GYqvzfEHjm/d0gauT7YfgIBMSLrtFiImcIrfLQLmPzgRv/ODoM7Np2X
 RUATDJH57AZg8aNwI2w==
X-Proofpoint-GUID: uCZHE5YYAG_WitBDhufvhOFjIYbG8xY2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzOSBTYWx0ZWRfX8pYu2xzAaB/I
 he6fboRTLIfpC4+okHnFM1ALam4Ko0R2PGxWrqfe4NF3x7iEoAlROb6GptoQsjzAztn3J0ahpmP
 TuQcQ/KPC574Q0uTQB32Lbyi7aVWL9s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090039

On 12/9/26 7:04 AM, Qianhui Xu wrote:
> Fair point. I tuned it on data: 10,000 recent LKML messages, 2026-12-04 04:55 to 2026-12-08 03:33 UTC
> (cut from 21,208 pulled off lore), split into human / bot / ours.
> Where we were off: cover letters sit at the 86th length percentile of human patches, replies at the 71st
> (median human reply is 7 own lines / 277 characters), comment blocks run 3-6 lines where the median is 1.
> Hard lines now: reply <= 12 own lines, no greeting opener, no "hope this helps" filler;
> comment block <= 2 lines unless it carries register values; cover letter near the median.
> Each rule cites its percentile and msg-style-check.py --reply enforces the mechanical ones (skill upstream-kernel-style, section 7).
> Written by me, reviewed by my coding agent (pi).

Good, thank you. Your contributions are very welcome, but
the untuned model was difficult to work with.

Konrad
