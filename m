Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587353;
	b=2m/G3bT4K/2r3OTtcHUC+0WkjVNZh1dkMNrrFTJparv1jeYjidHFb5UA/MghzBMzD/oH
	 Su+oyUxuzW9LK5LVxLyKQFPbVwdf7tsmmVQe+qy6O5YFuIneyp7xNtT4+PTvpI2IXvZxn
	 hMrKTMVB1z8W6B3RVXa77ucHVnOqELrO9joBJXvkKEX13gR3yISKXgz6DUdOytbq2bWBy
	 ch8lKX/ffLE/fBUgqimRCCyVB7ICYNAt4ZXMJjJMoHajD18qW6yeUbf4q3kxiaGGwCIlL
	 8W6lKjXJyIdlaF+PIp16DNXMBec5ufG9pQHNUgHUAVDvEKYdepZ4QP8Z82CaAZqL8Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587353;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UpxxAMWAd/jovIuGHz7qL5bz3ErhG7Ewq7+ugM3FajQ=;
	b=J4JiP9YRfp0e4oHiachG48Cz0wSoonxBwW506KmRDFHe+dXmsPHk4dQBYt5J/jMp6XDV
	 of6CXeRI7dhBPRTzG07gC0ksl5jhj77uvsKIsetk5LGFgE9ahOROhKxmIAlh+1nidKRMC
	 G1l0PI4jTpzh7CuQEou2vLy3DojiG6G5fzDd/59qBGcJfAOjUTXgR6Fns2c6ijdYn2DRE
	 Sh9U0FhFvt6VGWA68kITWvTJF2OQF29A7iRA1bzXhEwSBsqQvResIlLanr9g9tkFKAOt+
	 S/MgoNpd414UwX19Qn2EhUT6L5C5HYolTlV7BEWMwO1MhuDZgp0ex7OllRgaNXH7hVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fuV3AoQT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MG8JRaOu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82FFF606A32F
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82FFF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fuV3AoQT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MG8JRaOu
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q00I923039
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:49:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UpxxAMWAd/jovIuGHz7qL5bz3ErhG7Ewq7+ugM3FajQ=; b=fuV3AoQTNj6uj8sL
	tV/sJTspgTl/+R62BARcShwC8CNY33NwJy/SVpMJd0V0GHTPB4cTlcnpOkMP4iYQ
	BqRvqRf+zP+w9o6zdyfy3aq7x4Gs2cWYMmHl9+tzNGTFj4CLoKGmvzK6i6SRnFw2
	lZEagbTeu0Ps21Se/dsdeiaObeT3m32uhwy2oil6dRmJyF2Hm1KjhowoCznVB/j7
	L3rpqwh2bYPgedRf70K3CWZz1PjSHdSPgBusqar/ZIAheTbYMebLfX+0gEw2ubC5
	1hceS64TtlWJC/7+ilhlr9pVLEwtONsa6XfdEr4/cVRoyOfwKIEZn0u32+xbQpx/
	W1H33Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hu0d1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:49:11 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94fd8fa45aeso22230685a.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 01:49:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587351; x=1798192151; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UpxxAMWAd/jovIuGHz7qL5bz3ErhG7Ewq7+ugM3FajQ=;
        b=MG8JRaOuit3fDcUMEDKLJ1wA9EuanV6r2BAnnoUxCZCnf/aQsQwTSEcAN6TMYHzNNf
         5/zhHDTfrFTdb8SBh2QsLEd+Y3BG5Rv8VJe2FfYwSVW7nHNW4gksy/lsyO88NszBKBP+
         7eYf8+/TB34rRpXaYVRq8rwJJ2J2Tt1ejqufVGO+wNTARMRF/R7iXEd+O9AVV/wo+Khk
         eBrsf6cC6zSboEEw/HZKaaG5m4WaXhPsVMVIknhc75TiVtL8+dD5IUNfSsnxb4eKnuzF
         khebDnGieoFcIXb4chPx434mHasGF1ViVgXYUYww+MiWGF0c0IYY5qw+6mDCPPiFWMHG
         uaeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587351; x=1798192151;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UpxxAMWAd/jovIuGHz7qL5bz3ErhG7Ewq7+ugM3FajQ=;
        b=xUDcHSgXeIYhyriU9NK2aKyAbcRo7GNVlPXK/MuZj/MoGlmFsBI5LhVjRx09plAe2d
         WDN9S16yWzA7tuhxuZ39zilHzS2jglG1LxDXsyHs/Tkb2TQOBC5H2+o7eWDhB2kIFISI
         fEUhmXE1klaq7ZLX7ynyhBIO/NXuW6GVQP4mZczxT3pKrOhpiXgxemKRVNnlUDkvTwrf
         hVbn8f3bygGF23PnBIl5irVHfjQTrSajXsDS9b6++Yib39xD4R6cB+5GcLPVTCQG8q1r
         atUsvMaSjydDzpbqGJQc6XUrZ4ZgDY6BHZWAfCMP353W/reCvtQLBwmYCyaK10ZpA2KU
         xvuA==
X-Gm-Message-State: AB4q+uGO0jerSILE9t0hfvayvsBXm/1OQSqTyTHDEA+Uupn+z+8zE1G2
	BZ+9ioks+COb9QWUYd657X4QpcEfOl5QMXD6OGDx3h9BvOSazfidnMmvRihEij4qhoUvENQv2tz
	X+2jxDXR59JkJ1x+WiN0DQuD4BE+WQnKCBqgNPly9K52iQzIfqw0avihTNJ30V2DinKZf
X-Gm-Gg: AZFdTZchShCOCKAY5KdK7WrdkG5tNiw89Ac5udirpoTXuXxMh15u1m3E1zMvNJWbY59
	OpZ48ES6hLF/QnBDIjt4M/d9Htb9x+Z0cXDe4sWUOqLRz9wTHF6oEIArWzabc7BAdVLXyBRVNL0
	GFCt/5eqPUKy552Yc6yupUtSoDA98A+lFTFPKNLuee1FUFMu1E81bDLxcLi1nhAcGL1v38ErN/z
	ZYRyU1q96enB0MUvV3n+a7pseAC9R0U6GA4FvAF3vGcGCXNh7qLXSuhfcAoaByWuXF8qnXOBxvk
	YBsjLWopKzr5o6rn2SWRSHD6W+HGpeOu9s0B038835bmWzA6NzZAr/EdY8ER+PETihhkXwWGkrM
	ex2jraxM6cpCrbvre9BxRFhDaw9/re1BOb6+VVhoeAu77LtTK+We/kxGFKO3JTpxHSJh9IwEwda
	SQK1nKBw==
X-Received: by 2002:a05:620a:a811:b0:94e:49e3:9e0d with SMTP id af79cd13be357-94f13655570mr944934185a.5.1797587350642;
        Fri, 18 Dec 2026 01:49:10 -0800 (PST)
X-Received: by 2002:a05:620a:a811:b0:94e:49e3:9e0d with SMTP id af79cd13be357-94f13655570mr944929885a.5.1797587350039;
        Fri, 18 Dec 2026 01:49:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b2868esm3764717a12.16.2026.12.18.01.49.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:49:08 -0800 (PST)
Message-ID: <83ec447c-245c-4363-9e6b-7e7aa10fad44@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:49:05 +0100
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
Subject: Re: [PATCH v3] arm64: dts: qcom: Add hamoa-10core dtsi with fused-off
 cores removed
To: Dale Whinham <daleyo@gmail.com>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Jizhou Tong <fqwqf@fqwqf.xyz>,
        Haipeng Lin <jimmie.lin@gmail.com>
References: <20261218-sp11-x1p-10core-v3-1-35f3aa6214db@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-sp11-x1p-10core-v3-1-35f3aa6214db@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b250197 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=pGLkceISAAAA:8 a=zfNuECduAAAA:8 a=EUspDBNiAAAA:8 a=gb-UoNAcxnwCWigwZT8A:9
 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22 a=EUuLU4E-60pLtsqvbPQD:22
X-Proofpoint-ORIG-GUID: 7vlbA5nXdijm76QiUUw0xysVPBVjMFf4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOCBTYWx0ZWRfXwPoJyxkQovZr
 2dWEEBX5tSyQqD+e/kOt0IRwYoTgWdlyWot7RVWOl+8z7P6Tx05MVi71uv9x+mi24AB57D+OOxV
 5xhAI6uxYjdCHkDgk/gsfit2DbFsi3tTnZfg1pOx3HDwQsCS3EtXohm8E7adtvOtHXMbnK7vH8K
 uIbvJ1vkps2Yen9GwAfPs581dcXEnGBrCkpZjOVg2WtD8L3pKxodMu5kUYRTTlr+jfjCwdWMsbO
 WGWRMaDqEUguQXc//Aq0bjja5VfI8/reKS80QhkhTJmlvO7EqP+Ev1zwVTgCjfmkrZyXfF0sDGr
 OB8WRCs1VB8tBMiWrz3YU52u2s86H/r3sS2ip3UIH/33iew1b/lBiyK+6aEgqpJ/gZyg046UKWb
 X3CM31uVzQ8iOkYQeTsYOUIT9mT0EhsGuKZqodPjCw6BPc0HsYU0Ok48e+nN1mR95gvrYditXQf
 P40GJBKlFn9xw9ViFXw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOCBTYWx0ZWRfX5goT9hhEFso2
 vLGQVmwGCaps+wHIUGPVgbjIxA7F8QPUv96Dk9LDIJUX/ZMenlOSTloSzEqKvdbgjvj+JMBQYeN
 7q6FJqJ2BCRSYuCYkwx4fl1jGTLsA7s=
X-Proofpoint-GUID: 7vlbA5nXdijm76QiUUw0xysVPBVjMFf4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180038

On 12/18/26 1:54 AM, Dale Whinham wrote:
> The 10-core hamoa binnings (e.g. X1P64100) have the last core of
> clusters 1 and 2 (MPIDR 0x10300 and 0x20300) fused off. The Surface
> Pro 11 LCD MADT marks these two GICC entries as disabled, and booting
> them via PSCI fails:
> 
>   psci: failed to boot CPU7 (-22)
>   psci: failed to boot CPU11 (-22)
> 
> They also show up in the cpufreq policies' related_cpus.
> 
> Add a hamoa-10core.dtsi on top of hamoa.dtsi that drops cpu7, cpu11,
> their idle power domains and their cpu-map entries, and use it for the
> Surface Pro 11 LCD. Label the two cpu-map entries in hamoa.dtsi so they
> can be deleted by reference.
> 
> Tested-by: Haipeng Lin <jimmie.lin@gmail.com> # Surface Pro 11 (LCD, X1P-64-100)
> Tested-by: Jizhou Tong <fqwqf@fqwqf.xyz> # Romulus13 X Plus, EL2
> Signed-off-by: Dale Whinham <daleyo@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
