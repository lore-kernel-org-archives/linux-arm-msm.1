Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254446;
	b=Q3Mkmu2cRRGnPE1YHEhpiH371M0NA5m4bQgQYZnx9Xch6gxCP9P+JRsHQW3zB7eLLtJL
	 sLfAE/0+OkdTHxuxxMzd/IRA7joN3RUnW9iIZkBWy0Xu9DUES0SmRzsW1nGN25Y5M3xD7
	 +6cFWv75zmg8jN/LuGaUscJ6tpqUB9nCsg+MPkFPOd9U1PSw+1Nk8qi9u3qXFr6c82PMq
	 y4cBm4k6NpBPZGnioD+9xUiq6JyFlgxIRuC/bbUbdd4CbvpepyN8BV2Y2wCLXSlxfTm7U
	 K3Ig6Pv2aZKGM3FkuISRg6nmf4Hw8IQ4urnQ09b2lL78FQdwmlSKLV7wSEetz5s6xdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254446;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BrcdpdlrjqfwskiXQMAJ47SrvbT2ZI6XjkElrAGHRiU=;
	b=zltBi9CfhTcdkc08c1zhFlaFLc1x9eeiI7j0i751o5uu5lZi6n4MpUHf0ab4k2uZ9vBa
	 ys4nZEqLH9D853V+yb7PJbF2bfS+UB3cBaf1UMF5kEW8CdvJHb2Ua3y3upy3m/cv2pZ5K
	 cn2yXSgU+qMa1j5H4xbe/fVGjrQhbSApsWMiT6VMRiMoiCERQf11fpdRnH9YVbT0t7r1i
	 vuqPjlW/oo3xxSgm9hvk6tNooX/IkmTSpeehqBW2LYFpVepROIX48oqDDRX6PV/HVnMnI
	 Cs/lRqkX/HT9Ksz8fwHVCdfqgoi54RD51sG7f44FQdrG97UKvJjpNrbfbxtnFeyjkcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZXFT5AZ7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aKXBB0Tg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D56CB606A329
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:20:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D56CB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZXFT5AZ7;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aKXBB0Tg
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHFkI1994956
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:20:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BrcdpdlrjqfwskiXQMAJ47SrvbT2ZI6XjkElrAGHRiU=; b=ZXFT5AZ7Wf09Rt7y
	pvvq+ctuQOyKe9yyK1gwBYc7FJthpVtVSVB1OxTzayXA+OaT/6XKJPCGnjHxzReH
	+6W23FLFiSPBCjV25tYqjPGuHTKwHs6/kfkMqxLWxutHQScSE+zefFHTOTZpxrOD
	qahzWUdkLJVE2mfE0hsJltS9M9JJ720ERy1TkpeQBZQo0YmGNGkpIN9EpNM5BP8X
	XukG2St6H91ksj63fbm+S/1Omk+O58JHUpvKRia1hbrhf6nBijzSbiVYndbzqONy
	0nsumSHFs534+bCPZQ+l3OtFsPTATWvRVFEbeFev+XF0bWjXLAIzyceXE2/vB4YP
	La5YCA==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw154s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:20:45 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7db0636d859so122207137.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 05:20:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797254444; x=1797859244; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BrcdpdlrjqfwskiXQMAJ47SrvbT2ZI6XjkElrAGHRiU=;
        b=aKXBB0TgbnX0WcNKtUaUW2meis/rzBXRK50iUPiLDmlo4CRLlgJp7xJjYI1S1Uk5kv
         Yphnp+f67PgSeij3WS5ZQ2Rs6++MyiSU5tGJRkjcFCQ+dgI8N6hHLXI9HllaPT9vtAzs
         +GK1ClpFLDQfUKF367KEHo0XQ8cOSN4KaMXrD67IDa/bnsQaa1OOrYxH0DclkXJzN86v
         Ll/eYd5SNhkOveLrZkjMrOhE7YuOjNfZhMkAqvwB2jzG8GQoPW77PCa2Xz+fcvRDO389
         vgCzkBJH+/ynFqx3axiA94+Hic+XYrsKFM2Ob3cV7YRYlKq2xPk34D7rIIrqZMi4T6rS
         uSKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797254444; x=1797859244;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BrcdpdlrjqfwskiXQMAJ47SrvbT2ZI6XjkElrAGHRiU=;
        b=pUTXByJKC/wTk+guVjbvj4St+lGBgW28iBX7u68EApJ3dQgddxiSEiRStPOStYHKYB
         68NRueOB44HB6Ff1IKDDrPPwKJX59Rx/arfDLSc7ahtsD0ZFX8TsYuIBqHiZjxlALhUB
         lbjofffWVYUOJ3jDMZqfoAbBrPlu8NMJIKjTCfGOElESJjDzXeTu94N8gonSjVrHNDt+
         PqX0AOotJ8a07VJwM3RDXbNhKrh8Tp55wMWdvZnATN/8UiKfViDXD4Q7IkFx5YhERP1S
         +qxK4Z0op29LvksTDmlM5Nn8V76Hngv0wda0bBhIHnuJJ2STyEWc70Nt8yEYYsh1L2Iq
         egBg==
X-Forwarded-Encrypted: i=1; AL+hErHPkJ4Jx77zJVQ3HTjyqNkGAB041iRLBsQtvGlhnBtyeDt08OKBIZQgRWGtr3ZTlpCrPNaIT5SmcmAyXZUK@vger.kernel.org
X-Gm-Message-State: AB4q+uHY/a1dq9BT5Ec7rg2kKyS0CvFNhHGA1MCm4ZvoZkXXWmKveMAY
	PmfZKEiW4VflTXrEVTdwy1/m1Jm/+YWgpvhvx/I+sEubGGXSr9cqYvIWPp5aiv877CB3+8ffYgH
	oazM4X2vepCg2XIlretWXJTuUfSfWzBI7fQlHdchuIiYC841hdv7Y5vIus5mxIyC7aDnN
X-Gm-Gg: AZFdTZcmiEozmmwEH+leiWT07KQxoncN+g0Hg3WYOiAcn9CA1g+b9yAO+4P/9xBC8/k
	sI3LK2tdnfygZBBRyl4H8Qq5euX6GOD7IDWEMa7XanpnDzDC90qv+/PRF1ZuyZfjOAmn0+mx1N+
	LZJNZ8gvCMS5ReV6YBmYOw1yOdapMYdNdUK7X0w/+A+3nd2sTbndNkFp04VfzP3vuNKR1gSdwo+
	xJo2SM4x8DG2fb3xIWLpnbM813bZWhyGRHc63muS3rADPChd9lciu99b/u5914EFIUM73Le5i1N
	GlBbMlxKZ664OGJvvKqQDZLyD/N/2rCy6AkEmia+r46cjUeN2RDQQhycu2UvfJwg1LuYIAPf9mF
	jxPehTCrPUexSppGhSRAt3cz2CHdz5MdZF+TNMweDwsd+9AIvaH0VXZp/nVYTcbkvHykvsPE=
X-Received: by 2002:a05:6122:511a:10b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f17c744d75mr3118981e0c.0.1797254444060;
        Mon, 14 Dec 2026 05:20:44 -0800 (PST)
X-Received: by 2002:a05:6122:511a:10b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f17c744d75mr3118965e0c.0.1797254443676;
        Mon, 14 Dec 2026 05:20:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560168125csm179435366b.3.2026.12.14.05.20.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 05:20:42 -0800 (PST)
Message-ID: <17984956-f65e-424a-9c74-c3289dd7f0ec@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:20:40 +0100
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
Subject: Re: [PATCH v2 1/2] arm64: dts: qcom: msm8937: Fix CPU4 thermal trip
 point type
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Dang Huynh <danct12@riseup.net>,
        =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Cc: Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
References: <20261112120030.99510-3-krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112120030.99510-3-krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 2WeO8SwxtMw9cW4w-oUi-t0arp28WHA2
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1fed2d cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=nT8EIW_gvmIwDm9hc3oA:9
 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: 2WeO8SwxtMw9cW4w-oUi-t0arp28WHA2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfX9zZaD4ok83fG
 op5fwXzgTdB1u3VCd5aqYk+8cyBNeET1M4jN/+CZcjb+yHsT6yhytNU8fy6uet/JJSszoBVx8Os
 kC7A0wc0vgzHiok7sct+aVtRbX4JvKR7FGkUvXhclUs6+KUmf1tTHT5MlDe33W+iwBB3bpM98kY
 MO1Hg2SErU5fspEiO6wvPgy173csQvx46E4kqY9oKM8PsdOQ8Tas1hKJ6UrRI/0BYYwx3I5QfFO
 hXC2pOs7kh22KNRcMenEI27I+SUc60q1VCAF0tO+BgiPQhjrTLbyfxXj79TCdzqoImxa/8FOZgK
 8akDJ9W7coEpflmPXcZYTer64P/3B9XQJwS3jUi/KMXcc87YbZF4nK21ueItW0h8a89tNwvgWli
 y5WKG7xlBxnQJEihf+cKPCB3YPEzeoKILaazrp3pKO6HEcbbWE6MTKtain1eFec7J/YdwChx7ED
 GBYu51dohJWwLHu/4rg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfX6eu/HbqVA8eZ
 T1gKoCtS7rhZKifOZG47BZXeIWRugo2vKlvqVhiUjNcVlDdJenqlKgTbBZv3VRYvkKu81oHMmKd
 d+q6lyn/QUBdL+qVlfIRN4KMZBsg8NY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140052

On 11/12/26 1:00 PM, Krzysztof Kozlowski wrote:
> CPU4 thermal zone, unlike the rest CPU5-7, has reversed types for
> 75 and 85 *C trips: the "passive", not "hot" should be used for alert
> triggering cooling device.  Wrong types could cause missing thermal
> throttling of CPU4.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-3ae74c01-648b-445f-9a65-114b2d3b2ac6
> Fixes: a829f6f2e8a7 ("arm64: dts: qcom: Add initial support for MSM8937")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
