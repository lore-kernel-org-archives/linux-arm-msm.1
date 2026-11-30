Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045325;
	b=Uj+0sVECYKvd3GDNXkr/j0exNx1zDNjY5RvAgTBDHVFjnA2ttFL0NugFjPyZc+r1SZay
	 F5ZBfdKuVTQSA4CyxePgLZNjWynUIhQx3BnSCmPOvxdPI2lKqjYerKl+Ta32ak3o7m9Gp
	 20sZKhpsVscngHPjunHtpInlgQS4QHkS/p89vzPyFGGT9GVrSsl/OXp7IVc+D09MCmwdK
	 1grputI7yU4LncWkfmhO4xbvf6t0smY5AJHfWmjRViMFXqo77HDXDny5ugig2m65IHA0i
	 mZAzyv9MqjV2iXNc0afhhl/zCG7oDG/1ZchmdNMmHZHU41kKueUQfOM+qetCAHV0+7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045325;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6kRGL9mL0ypkpT6z2LOhRjRlN2f6jiJDLUXm8AvruS8=;
	b=vKg1gpII3SMwWyRxXwgqFcJ7JoMndSDknLRERXzFFlIZt2N0uufAHD78pDKgUZ1htjGe
	 UiNcZuomXkwYfJ1mR5qjTGT3aPhfPGsCa0SyQK1oZrpm/clUthrP6W48vCWn5aOEkUzl2
	 b5JRnJxQzLO3YV4+MqOVxTUia6ulN/Euwm/7hFmeW01NPyPyyYHY/ZYGtSvprJcLkQOjc
	 OpzT7gAo1iVSETcpc0xS3BepXiM4smwaZgu7zh+Ogqwf8vzgi9uNo45BwReMpPBbMmDZP
	 lQogPhq1AYxLmHorh8JvJLuUAiCaugSQQtdv766gNWN3Hfz9nd8owwybxALFJa3UH7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=avAEk0EX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IHARRaZZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 187C8606A32A
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:28:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 187C8606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=avAEk0EX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IHARRaZZ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8ItA2764071
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:28:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6kRGL9mL0ypkpT6z2LOhRjRlN2f6jiJDLUXm8AvruS8=; b=avAEk0EXBB9g8zP0
	m7F+Ke8aELj+hJFzlEJMaACLn5uz/EEDhmUasB4Q5YPishvUd67yZKgOmttOkCRx
	DV75V3TnjEXb4qRharMdLF3Z3ikX2Ewu0TeoldaSVhdu12abukdiJRLDAiRh/YDe
	l5uqRvloKjQut4Gl4xzRUg18CzAZYmIq4eyM5Vo2MdKYtlEbHys5y0Pn2zFf7gi4
	TUCwGFXmWG/5MOre3y92hDguLXaPC8MOmlxtjib187kqF/flSdSEv88YmueWvvSX
	WksbP3IKyYTt9A0AlII/IS1iGnaDgDsV6V7FtAWtZisYUFPRyvh2C4ywqHW/7esq
	FMaFng==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95nds63a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:28:40 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d2b1f60da7so397388137.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 05:28:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796045320; x=1796650120; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6kRGL9mL0ypkpT6z2LOhRjRlN2f6jiJDLUXm8AvruS8=;
        b=IHARRaZZDOoNKaANaloPmzriUxzrgofHdFhAAYu2Ch/m6WxErF1Z19a7G26XfF0Hai
         WuVjUIJQZCAxyFi6Vlzhqxfa3C5EhB1XPcVSizBzVr/teYy9Jy5YWcquIGQpYJLS/rSC
         dlHrI6nsmF8L5bpNc1j32lCsQiO4YXcnPYmy+uMx5Q7I7WHxqo6/7WqmS45qWmgrYxTc
         JVGggrluPCduWCJCTGOAVvaYEI0x+YZpxCNTIWY2P0Miit3mIBFLGWAIhsFji8DuTI1D
         +Fq74QyfhJFVs7T9UTo9evX7NvyRstkn+t6B0J/WJxnRcOcPaq4L15wedNEAwLNYTS1y
         l34Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045320; x=1796650120;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6kRGL9mL0ypkpT6z2LOhRjRlN2f6jiJDLUXm8AvruS8=;
        b=pULQXFDn+YVM7ST945TU+9HeZ5L4PtGaLjhVxL6xjpJjMnilOK/XHIJvD3l8RZ2Oc3
         9fkhx1k0Sw6s9/vZWLPhVXQbMFHGIYZjk6a/IMX54sOF1qwOkhbp0B43O9nXa0BgDAVs
         ywpLgTVfT4NPehsSoMjmFCyaFuJSh20ZV95y5/5k3oOpQ3wD8+bO/e6QucZoRsKpXZUN
         tFMl2MAqz36iI76O/J3IhwM6QjtgqJma+Xu9qOM0I5U1mLOdWEKIkazXnD5PFd6oEluP
         NCslrL4z3VosD0CyRvKEbmVGCnTQOs1hKsPhQzhohhYEaPYbCpWViyG44DwaNQZIYlG6
         GOyg==
X-Gm-Message-State: APuU4Z9SwGV65EmOD6D/Cc5cJFeTcK61SmztwAcmM7Cf1ciy4jEb+lYJ
	Rgn7jhOQNPaESgs6/Lf7GnRvbUAGbJaZFspZsGvfuFk9DPcfPXBpIcBI4xdyY+hiaYO8RVZO4Hi
	XvfIAJFUp8+X9Vg96JaHyY87pZX405evTxP92tIA7xvxXoRacp9LmJN+lxJE3rJiDKMMU
X-Gm-Gg: AZFdTZef3nP33BnT9eItuDSB3nSPehpn/5JuxAukXnpVcjJ7ZaB6Cdx467265rbiDpR
	Uc2xgkNm/TlqhgpRxzIHg5f21QEVYQHS5gd4J2B8U0loJ7XX/Wh/ppFqpgO78CxljK5wj9q9NhV
	zvpYwE/bZT93hdcIVQ8LcCX3zpG1hv7gb8DUWgTCP6kDaBUvuSahwNdFprVO8ASi7jqqqenGkr6
	LEeuAEdwwavKf4Eqyb0NehfMKxSrxaQ5kLxmi+eMkSk67+gMZfnuWERcxwecpo47OtPi3ftCA4d
	L3Gc82Ji5qWAK9jVvr0YgesHvL25Q5pYPLir7Gr3XQljTDIO1D4h0pdKdV2bvm3ojvpKuthu0Au
	ilWh4GEuxF+XfchGmq0BV73J50jm+C3JTiWa2Wje7soLzA3NH86VLdS90trc1opfx3bR0/qw=
X-Received: by 2002:a05:6122:650b:b0:5ec:abdc:bb72 with SMTP id 71dfb90a1353d-5ee8ae6b2a2mr22601951e0c.2.1796045320026;
        Mon, 30 Nov 2026 05:28:40 -0800 (PST)
X-Received: by 2002:a05:6122:650b:b0:5ec:abdc:bb72 with SMTP id 71dfb90a1353d-5ee8ae6b2a2mr22601910e0c.2.1796045319491;
        Mon, 30 Nov 2026 05:28:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc6fb3sm1142228866b.62.2026.11.30.05.28.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 05:28:38 -0800 (PST)
Message-ID: <55f7f3fd-9b8b-42e9-afdd-7f937f1493fe@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:28:36 +0100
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
Subject: Re: [PATCH] interconnect: qcom: select REGMAP_MMIO for RPM and RPMh
To: Pengpeng Hou <hppiscas@163.com>, djakov@kernel.org
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261130130656.79415-1-hppiscas@163.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130130656.79415-1-hppiscas@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0d7a08 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=Byx-y9mGAAAA:8 a=EUspDBNiAAAA:8 a=XhCcVTaicvfchJVmxzUA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-GUID: qd5nyBAVDVui_CYZxcSKQPaGVzo-fT5f
X-Proofpoint-ORIG-GUID: qd5nyBAVDVui_CYZxcSKQPaGVzo-fT5f
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX7gwLAjqMsow0
 47m7zetPL4WPH/h2cHMDL62wHGszmCWXxt0UXnSfoWZviYBWc2vQ7m0nJGgXffLAR40MJQsXx7l
 JRk3poF01hZ0L8MWGMHD/oAzPIeFNUc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX0DYQs5Yf0tgL
 n552mrGLRfTZ80MUemdSplR7yAGmsIs2zMUE4Mn6skwuL9eZUyWZnmuNobEvBdNj2vpsbXhboMN
 Om5BD4KFqWfjYhN6lby8cdsoKPwnyXmd/EO7rOmWgB3f9L3XwrC0QW6o8f3xKNZHYp/PZ7oZXG1
 JnXyKPA2cU6J5h2sioMUD47StE2l/6mMC2fRnqmeKEzz0WU3Tke6BbMWG01ZmiJ4BdgDPGKiCbu
 sWRrjBuQOZsYbF6iXFLHXsjQ7BbcHAiRf5dH42i0gmSbbRw0o41GjR6TOJiVkwwoyz1Z/9lPAZR
 4WwbNblTCepugpTYJmRrRW8Jd5UvZRl1powDMBOLDm4XU/nXgxF82RZ6QWJfw6E3ECp7XtAI4hJ
 92J6FfqvRk6qrZShkV7SFx70RAZNFRNX60DIyc9VL0wC72+o1TKgf/4YSOB2XUEHtrXbGS/VKiu
 x6o4cDw0RmR0g9j+6Mw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300053

On 11/30/26 2:06 PM, Pengpeng Hou wrote:
> The RPM and RPMh interconnect implementations create MMIO regmaps
> for their register resources. INTERCONNECT_QCOM_SMD_RPM and
> INTERCONNECT_QCOM_RPMH do not select the MMIO regmap backend,
> leaving unresolved initialization calls when it is not enabled
> elsewhere.
> 
> Select REGMAP_MMIO from both implementation symbols. This ties the
> dependency to the objects making the calls rather than enabling it
> unconditionally from the top-level Qualcomm interconnect option.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: 2b6c7d645118 ("interconnect: sdm660: merge common code into icc-rpm")
> Fixes: 0a7be6b35da8 ("interconnect: qcom: icc-rpmh: Add QoS configuration support")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
