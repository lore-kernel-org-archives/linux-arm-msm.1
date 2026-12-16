Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426034;
	b=qPJBIRZfnWsGHd8FjbHpwZvalhvsReIbcUdDflk7xoOgu5gr7qy4QksI2LXGVHT0NrHt
	 QB2BZHqqi2tMMSAsxTezOBqqzYaxsZtbb8j4CuNKGPjIVOE7MrTNvTaeipa7GQ5F4c8GN
	 i1V3oSeq+NX/b0e5wVBGGg+oBW5OmFc0pUD9JRis8fZqI+RKGcLIgA7pOLMTJ5fjEKK+n
	 WlPVlVWljYT+wnkUYsK8utSeqLsodQp1ebyuxxosVK5Ry29ABgkkvy/FGUl6sNoRpwlFJ
	 Pbo9zM3sukbOOzfI7OPXaXJJ8EhEgG/KUj3ppohXA7MP9bFC3p0zlW8oz/zAcRUJyFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426034;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KyTP+WwgsHooBWY2tiKOoOLLLCd8gGmdCX/tDtqqMPw=;
	b=Jvw5kqf/y7oHRNYjaK1uR/W4gdyNDZQX2EFbpI4E5id0pj13gzTX8KSHahvieJrTlpZ0
	 7ki0CwP0VilLzi3x08FtYVQS+GA4JVi72xFjcFA9JxFkAN7RI9ojSj7P2S2uJpqiyLJ6P
	 89zqAjRT5Vd4kigHgcpxmQExxYEBYnFH4fs0f/1JJNrp/om4Ab9lScNBoN0iinoqUXWhS
	 ak34o9yAc+J6Pk+Au4HEkYTnduwsDzdfs6/3zbq5kzxZaoXXwfeSy3fehJFDmVFPXiyr4
	 czuIb50tM0s6ypCzMsqZF+v3l9uHQDZF593bxOVR7BEu5suUVONCVZJtdPqTumd4vuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z4iUd+gH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DaKujZxF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9425606A326
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:00:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9425606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z4iUd+gH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DaKujZxF
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbHXp258828
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:00:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KyTP+WwgsHooBWY2tiKOoOLLLCd8gGmdCX/tDtqqMPw=; b=Z4iUd+gHTZHGBiku
	4UtbgGw406h8hKlkgTdeXdZkt7GzauirxWpq0H0Tly34YwZQBp9GAGOM7ctn9dSF
	GsUuasTQLwLeW529nWm7na61lKiAHGFVlyfrgOOytBE9bHwVF1ppqgjCQ6SWEFhx
	I9PLv7yI/XETKrjOiSnpOrG5G2ztNoJ0T3d6TkcN2WJYZ+tQGmR6baoR5btkGbhO
	68ulHGhArgTU2cNRIP+qOJkKexjR43sYRkheHFUBr+NSaWciwP6VVo0r24HG4lEn
	Xi1GQApYAbvXlYF06/3rc9budRvbTbcRu0//aVddVb5zi/ALhNvTU+qXvUACMm9Q
	he8XNA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0gttf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:00:32 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e7c8ba388so2693641cf.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 05:00:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797426032; x=1798030832; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KyTP+WwgsHooBWY2tiKOoOLLLCd8gGmdCX/tDtqqMPw=;
        b=DaKujZxFSyQvHjI4iWkGZXvWe3uvHTjM/VYQqYcPqccWnG+5EvEqCtxATcEE+qrD+Z
         gxk91BX1X/pXT2xYVK6eE0Eet2KR2MK0bXHAr7TBhptbBESOdQKm499iLYwfqZcIcnp9
         eM5B7c8s5wvIsZml9yhauIB54fV4u7Q6bXCECZpnyODZXJAohfNUBgl4sH0ySHuyGGiS
         PZqAyR0bWa0X9Bq4JIJoviiKIEGo1tBrLew2HugpkB9eDegXass7CP4vUHGey8h/ggND
         gwW3nT5QR1kt4v4JWHC6FYuLANx3RTL4is6sY7RG0JxvO6SP8gsKEeCCy35tUev/t6uD
         pK4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797426032; x=1798030832;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KyTP+WwgsHooBWY2tiKOoOLLLCd8gGmdCX/tDtqqMPw=;
        b=DAfGCGZmtpGD37KJGxerKOzLZzUBOcqdp9A8Jp8nLxktBcxPhZQ8bE9VHiXy2bWiDE
         3Layoa649sO4ebf1KxBz1ws/ed1ucpdTGU87WOyILfkzCC/Mja8LW60aTpPGCt0zbCvh
         TRMcQ/39CoMr5X0nnejKecEoL4MteEc8eOqt42P66GMsMnUI2X8fKSgAX1rpgFQCyyiw
         cxYAYA4mYGqczcpjYjRUnscdaOC9Q2kCUsrQBXh3B5UxF7SAID/MATgNNWsQ1rRfHPW9
         d1FUxobzBTDYe+itK7+4SrV0AzMZTY3lbQEOKNLMWu45PBSqQNiU5CixchxRjrLmU87p
         JieQ==
X-Forwarded-Encrypted: i=1; AL+hErF0lIp1a6OMVpsm/0dkW/xbih5IXl7vR572bxfN7W1xNe6aRGSObBGobUl4uy/1qtpQqAAt9djBwxQNCGdg@vger.kernel.org
X-Gm-Message-State: AB4q+uFnheW+72Aqia6H2hqV6d/rFBFv0xSstzJACgf4kyTjtC0AeaqF
	siKCcm5/7dMODE4OoIxQdoOX2xMk/b67XtQsZKPuBZSyWB555tug9AVMDE/4j4CwqprPQv3FPd6
	MkHAUBKq08+IYysGO/ifDglk+TCE0GL1B2P9/Q/2LbirH1xArbnSUwuD8bPt9rb6bddy5
X-Gm-Gg: AZFdTZdrFqES8NLvwigBVfkk3hA8kijE6xZtLFJVMJq285BtyqDMvOERJHJnLLXSMqP
	OaXPN5/mKkIy8mM1/XYA6/W3C9QZD/E02ZMf0mW0KweW52/iknFg0lscmRVcSNfeTKyjNs+tYis
	bBJWn7hHgFnaEg7UI/bdCQ4sQnjqYFxVOsrdeaxwtb9780E/hqUukBFFc+073UQ3njIIHeuc8nL
	dOiBeiok8xl2u3t3067YpJj06uVUFD25DjVc9wHSSIEgdSJmnto5IlNbyHD6QTUQ/GPveG2dTdy
	Sv0qHSbhWRL9AshJbK05wV4Ojt69w+EG9hh/3R8uxckEUaSO3qVndWboAurHNOZpcJDgr78nFiE
	xgDWzrR8QTzPP03Arg7KenoRJPPaHIoTx1RPxKTqVXsGnz1bSqfU6fS3VM8t3VAoGZywAu3kscV
	VgL88oCQ==
X-Received: by 2002:a05:622a:8595:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5603dae6231mr48554691cf.0.1797426029521;
        Wed, 16 Dec 2026 05:00:29 -0800 (PST)
X-Received: by 2002:a05:622a:8595:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5603dae6231mr48548911cf.0.1797426025691;
        Wed, 16 Dec 2026 05:00:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef5eacsm76678266b.71.2026.12.16.05.00.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:00:24 -0800 (PST)
Message-ID: <ca8e1fe0-b849-4301-8363-66d4b528f2c2@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:00:22 +0100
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
Subject: Re: [PATCH v10 2/2] arm64: dts: qcom: sm8750-lenovo-elden: add Lenovo
 Legion Y700 Gen4, a Qualcomm SM8750-based tablet
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>, andersson@kernel.org,
        konradybcio@kernel.org
Cc: abelvesa@kernel.org, mitltlatltl@gmail.com, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261126052057.1544590-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261126052057.1544590-3-xiaqinghuan@mail.ustc.edu.cn>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126052057.1544590-3-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: zj1WfAhV9x9pOOon5Fgog77ooOafyLEW
X-Proofpoint-GUID: zj1WfAhV9x9pOOon5Fgog77ooOafyLEW
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b228b70 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=Zmd0VXE0YId7WjPWGW4A:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfX46Bs++COyQnS
 ZO2wsFHHcGCGW6OafbiQbsvKsEjmU4oXGHyebjwqKQIFn/ccBOXGglGiRuG08BX8TGQAVAB3Ye7
 1j+puWNep2meZLu9QwX5e1EcfFwXYsA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfXxW1VvcgNb7G3
 Yf722nhoK8f5X5V9DXdBMWhXp1hSB5qV71ORPxNSx/J7P6DOF+UA3GgYIetdBvraXEH6MzUZ7Bj
 WRMUF1XvjDRMSthMVHMZvQWnnt6JzFoGV/Di/tlj2aeDKFYcxlkxQSSto9CO11fy6gbl06iL+AI
 JzpiYhp00opVUbvJJnzd1T1GisAkhjooG5tNlyDzCsSlZv3IA6wwmBvoiNZF1d3PDmQWTLRa6X6
 zbDG78VGGUutXUP6/37EaeNfPXS45Dpu8tJ5JA0FPi5EsW+qRWL5OqNIpq/sx58BuYB0ATARasr
 vcQ3+rLfyWiVKI3G5LG3+6kF567DxFGMJmhdK1+trfo9CfpMevabHjXYJMNGC5elWrFUa1St0Hf
 UXSgfDhn+TLQfCntt56U+KUBKB6oodvom6ueC+FaBT4snPSpZR2bl/v3XNzTtZU/PtkK1KUYE/2
 2Ft5yofREJVvqR6LElQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160051

On 11/26/26 6:20 AM, Qianhui Xu wrote:
> The Lenovo Legion Y700 Gen4 (TB322FC) is an SM8750 tablet.  Add its
> devicetree with the board compatible, the chassis type, the GPIOs the boot
> firmware reserves and the board clocks, which the SM8750 dtsi consumes: the
> XO and sleep clocks and the two divided CXO derivatives, as on the other
> SM8750 boards.
> 
> The camera devices are powered by a WL2868C camera PMIC on i2c10: LDO1
> feeds the rear sensor DVDD, LDO2 the front sensor DVDD, LDO3 the front
> sensor AVDD, LDO4 the rear sensor AVDD, LDO5 the VCM VDD, LDO7 the DOVDD of
> both sensors and the VCM VDDIO, all at fixed voltages including the offsets
> programmed by the stock firmware.  LDO6 is not wired out on this board.
> 
> The camera PMIC has five inputs on this board: VSYS, which powers its
> control logic and its I2C interface, and VIN12, VIN34, VIN5 and VIN7, which
> feed the LDOs in use.  The SPMI PMICs that generate those rails are not
> described yet, so all five are modelled as one always-on fixed regulator
> standing in for them; the board's actual input wiring is not documented in
> the sources this file was derived from.  VIN6 is left out together with
> LDO6.
> 
> This is one logical action - "add this new hardware" - so the board and the
> regulators it carries are described in a single commit.
> 
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---

This device tree seems a bit useless as-is - no USB, no serial,
no framebuffer


> +		regulators {
> +			/* Voltages include the offsets programmed by stock firmware. */

This comment is superfluous

[...]

> +&tlmm {
> +	gpio-reserved-ranges = <39 1>, <74 1>;

Do we know what they correspond do? It's commongly NFC eSE, FP
scanner etc. If you do, please add a comment like the one in
glymur-crd.dtsi

Konrad
