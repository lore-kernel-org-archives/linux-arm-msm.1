Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994727;
	b=A86t51dWg7bG58kgPALSC2IgtZQlVSXoTi37+weryL3uNu4MNLtGeHomyvjHxxh54cQx
	 ryMPTTGux1ZP6phyJw8JSQRhAy0B7KaEadwObDJnIozb8tnpKlum1n9A4WkE+iZ7Hq4gJ
	 0peiXth17WweuwqOdLKbfyWGKjjYhTxXwcxtBTnMshMxSfiUVuk5CKFvDTKO0fj9wTyMF
	 xBD3ChS2cxBTJbVcfzWdUWMrDJ7EaK+LDn8fDQUXZowKaRgPAI0rPB25053Mqh7/rFYJS
	 AvWkClqsBA3LKQoiaw+zNnZSHAPWS39zJvDBpb4p2LPcdQQq6rpVv5s+XeBKaS4Bk4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994727;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8T9o4MEduUyBpqpycSCV8IWqsMKevLF4+DFwIQ7NqUM=;
	b=CiPipVMprNUcdR4EFcyfCarps9m/SG0muGQOK/NMj4T0JckDsQHQvhKnYYQtF+jrNsay
	 K/fJbP7LUgJu1PbWGFox1Fyd9bYW+k1SBOcoEebr1kzLaacmCh7WuQ2ixyWMQnYlmOSUh
	 321+nrLuHRRkvV27oQhS1tJzRdxtj+vDeoKpfgAxfQDk6GOdL/uH/yauVg1p6+GOu/iCW
	 HAAQN4jUvU5e3uOZgBWediFgmowxfIcNVl1TMCTzseJRUlqDGjvXHRZV7X+sUPbvSxDsV
	 IbE+LtJdvmvmDgaZdxFe2hzKbuy6Ig8U7y9WdwOm0KURyodgH5K1akmkkNC1r0SJUYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fqoOWZwp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="FqIW/YXK";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7761606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:12:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7761606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fqoOWZwp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FqIW/YXK
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pFmC074272
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:12:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8T9o4MEduUyBpqpycSCV8IWqsMKevLF4+DFwIQ7NqUM=; b=fqoOWZwpDrlvs5n7
	W8wPBgGqLcFP7/+WCMk0uccoJEZFCudCkNsfHbxJkdhWPnFzbKpxqlzifybdKkYC
	Esk7i6tdNXYM38WLBnyNuNVJ8CYAZq4v+OsxIk9TYbO2ds5QqfNe/LHq0TLARyGk
	m3EO4qNpdcjcDpsLsB75g74xZCisNheXtxFonQTBN0ZXoxJRW1EMq0WZ1qDtcXcs
	v481S4ZdaCcHtDavWVKfNd9E3nELhbpt38Qj3l3c9paiCxKyQFV9kJmoswmcN79F
	sbhbU8vJNAcv7a+34Jmmt2+xBAqs8AAZ7CcJawWfvwos2dktf5+G58e1U6QE5sCy
	62WqRA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt91d7b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:12:05 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7db061f9f1eso19395137.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 05:12:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994725; x=1797599525; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8T9o4MEduUyBpqpycSCV8IWqsMKevLF4+DFwIQ7NqUM=;
        b=FqIW/YXKiuKIiDi0wuJb0P27VEfwcULJwt29sumB5h1z5SWcTvIqzNKPbdZM8z8INc
         t6lITUG1SIhrC8od0G/s08iAlYg1ewSKDW3PJid/r830LRid6N+Hrhy8ciqz7KKuyjjm
         ZbvGwKsgwEcFQXtTJjGCNqbtT2nHC7WbtPv8Rh/7CZLyCXlrC7z/9aU0F7gYf2BdgbFj
         8GCwcZApRExMt0/ISzwqemG/kJ3FjLmEg+ku9irQgG63yWvQr5XIuHu48qhmZz83V+Vt
         2ntwthAsMrGG3VC7BQk/EaP/0F4+I6P/auSWvbudrEoaqlGt+pQ/kFCi7oYlS7bk422l
         NOpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994725; x=1797599525;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8T9o4MEduUyBpqpycSCV8IWqsMKevLF4+DFwIQ7NqUM=;
        b=g7pvCutqpWmGULNfXNh7lB5+H+e+WpPbY7PvL2p0czM8IY0VHUO7l/7bbm77djd2k1
         el01TmXEymoGMesJx/5t+oIzKc67l3kHBPimWgLlGwWpaV6U0Tim5d/8kJzTw8qP14CF
         DiUcdFVZZKX6yfHUtf7ggMWZlm42tO9BeyQvefwNUB/eJ2KPsLGGrFwCAeANRlkRLI7i
         kq4EPQwIN1JW9/53w0+xfvL2/Y2jFopR9hAeA+OgA1x0X4QAZb86ath4oS/zQ/fzeFaV
         e14EeOe6aVdsc0NxmWYDzMoh8gBDjinH92aFTQe9i2JEKP8o8zEUyU0pzXaJBLr2RK7J
         AF+w==
X-Gm-Message-State: AB4q+uEzBDnqjpIUvrSYUJeKBbK6rki69t/b+W+2niS2Uv5lVVAUBX6P
	7HW92wfnTxUY27k991PQv2WaHltsmWOPGNf4DfNeyxkPvIgGOrtZhxDha57iAVHZqWhbxClGixz
	+/tXHAygKtgYZKNaJuSnLVObNmm4/ktJgBW9ajpuObII3LvCHiWqSHb7AM0sXB7toYY6I
X-Gm-Gg: AZFdTZeH6laY6iS6U1FYGhbswmRBVUfCrLkZSrKYpUHvkoPgEuSC6V7NMh0z3FeV4EX
	6YWYVs2dNB5WJdDOjBxkoDuaEwhvh9GrAlKTl84kHIQUYQnQhmUUYI/J1eMp9Sihs3f882NmOf+
	Ce5hYIFYXoOwza4jjhr23cb0dlMZ/7qbs6ZNxBWBW7GEVZwOW3IqCeq8KF2Pa3Ly/Y22ZURL60H
	DJMLiTB8vp81aVDFQ5zGViTr14YrtuPYFIVvbKKjXU50sF54qz5Lm5o1n2EbMfHYsU2C4EpvV2M
	UQjI/mZ5KgisRFuAZOFeQCiy/xo6WrpsRQ0vjKJe7Qu5O1ERfhrY0qXAFIna/Lv9tBc1jdqN8/O
	knhj5V9GeR0yCIZpslQzXz5pUNGNB1SmQ1Mkyr9SbiPLQM2tkxawo2itpKPuYHw+elfDOKRw=
X-Received: by 2002:a05:6122:4a02:10b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f0676ca01dmr1689372e0c.5.1796994725150;
        Fri, 11 Dec 2026 05:12:05 -0800 (PST)
X-Received: by 2002:a05:6122:4a02:10b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f0676ca01dmr1689321e0c.5.1796994724690;
        Fri, 11 Dec 2026 05:12:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0950653sm79293966b.18.2026.12.11.05.12.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 05:12:03 -0800 (PST)
Message-ID: <513aa4e8-0e1e-4241-9f06-d23c91d56b2d@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:12:01 +0100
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
Subject: Re: [PATCH v10 30/31] drm/msm/dp: suspend and resume the MST topology
 across system sleep
To: Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jessica Zhang <jesszhan0024@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        Joonhoe Kim <26rote@gmail.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
 <20261208-msm-dp-mst-v10-30-22c4606f51ac@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-msm-dp-mst-v10-30-22c4606f51ac@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MiBTYWx0ZWRfX1Ajl14HfMiis
 qxjRbETfv8xeq3BuA7q3gl5kElXR8jjFd1oqAPSOEc61tVkq8+T/rFEaO15V7Nihm0JXmRYD7SM
 scvkTLBC/xWtmfXk71BOLho9Bq9Qa4Y=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1bf6a5 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=aEB_Kgjio7g5rf7PxPQA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-GUID: UG-Ded4aDdmdsTnqgG63W5d-dwZCUW1f
X-Proofpoint-ORIG-GUID: UG-Ded4aDdmdsTnqgG63W5d-dwZCUW1f
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MiBTYWx0ZWRfX3e3eZxiN1XBN
 P9FM9OpW6SZ4mx/GWrfAVJCHDP1A5n9NMXmgEfqPcr9dN0i3EyMw+DNvL0PM6KFQsc45xdjA1Du
 XF/KB13cE7VQwAv1uhLKu0okI2OpaNidY1dJiKq+Cq/GeldPVsQ2xMiVRYbzV7VsblkCvNW5JP9
 8+WZ6FABOh11yJBzSVWgu0f2dAyOD/qRqOfSAD59HHRQyd5HNu7jzOTCZFwfzimIJRAVT2T4/Bq
 64cEXD1BLZwjioerVyS/9PakEOSmCzNPWylbjqnIhKC4aN2B13gHuGCg8HQzuggpEgFIVZtneW3
 Gno50RMGjUcLh84iB9DtOWEaUOCluRbWwPQK5l8eikY/dry87I3WdwkdI0gHOmeIVL/d7zeiUXZ
 ChDrXnhk7Uc76PzJ/EMfktw5y2Gn2PO+qbHDGO6JZW9ZQhEfWyBPUzqf77cFEkgZIl1xfENiV3g
 ArsHL147iGB1SJMOO8A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110052

On 12/8/26 12:05 PM, Yongxing Mou wrote:
> From: Joonhoe Kim <26rote@gmail.com>
> 
> The MST topology manager is not suspended or resumed across system
> sleep. Its work keeps running while the controller is powered down, and
> on resume the streams are restored on a topology that may no longer
> match the hardware, e.g. if the branch device lost power or was
> unplugged during suspend.
> 
> Suspend the topology manager in the DP system suspend path and resume
> it before the display state is restored. All streams have already been
> disabled by the DRM device's .prepare at that point.
> 
> While MST is active the PHY is kept initialized so that AUX can read
> sideband messages. Release it while the topology manager is suspended
> and initialize it again before the manager is resumed.
> 
> If the topology cannot be resumed, handle it as an unplug and send a
> hotplug event.
> 
> Signed-off-by: Joonhoe Kim <26rote@gmail.com>
> Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
> ---

This commit should be moved to before MST is marked as enabled,
otherwise bisect will be broken

Konrad
