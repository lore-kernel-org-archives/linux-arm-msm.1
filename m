Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026776;
	b=w5v8ruEcIMrABxRL2+2gOCj7jEr3jCzZb03lU94KnVada2BmHhEq+LX/JKSwxknVr2kc
	 VGf511itUza3kMovn1DxXm5yxF4Rxc4eykjvwuMS1qz+AZsg0ytc0S/dshr8km/UXgM6y
	 V1oR1HGujoUe66zic52dEHbxYmC1y6wG4ECPL9VGgJpphTIaTyx7B+ceBf4Ised9le3yG
	 aXeFDOZ3spHhCPJiMjShOJ+jA9VBU48ICzLlk30kVqyrMelkrHkNqifk8izw423eKMofu
	 jNVgoYB7tqryUsOM33aPTjUCAwErQD+KTmbfYq01P5k/kgCiPzPfVSMXeAC2gX/hVyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026776;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=x/GSao03u6giRdejZS+RpDDXQBGUc4T/opPRa3qPXUA=;
	b=FpWlU+gHvudiDgMxdORyji1WJKjM+j71uEucRDmSLj7uXm0jrWOVw3aFhr9a7hjKmUbq
	 ourJShy23l2JVOd9fnmiZlWMuU0KWudD3jhGG69MpZliJOyXF9ZhWbIs1TPgPkTzKR2qv
	 QlCvw8Km0lq/4a+rpaThHdH2TyXFEexZR7W9l1eUg23w0p250jbqYT0qA0UNL2fC+OMMa
	 +SnBHN1MuLsxH7grV8fiV32qTPOJWHJUPA0CuPTQWbX+/fOMfWR3pItIPoWPjO0RK77Id
	 qEbu4i+nlE80p9f5lWfXbJchqNO/vjfalX7WsNWPCcgXlrMvjSyGKY24WZuIIaDRXig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="dFu/vXMR";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IyZL7EjV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B57D0606A31C
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:19:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B57D0606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dFu/vXMR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IyZL7EjV
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GIpN1713680
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:19:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	x/GSao03u6giRdejZS+RpDDXQBGUc4T/opPRa3qPXUA=; b=dFu/vXMRRQNmOm7k
	wDmlLa9ViIj6Og8mYbkIqLnk8R1gtAh1BCquLCiDrcnRlB7qylMiIqFJrEgn9Df5
	jEMw+kguweJAF7OVRZJYW+wt/+pKBAPv8j/JNOXlumUzrJzcpMdgWNr0uWAI0+fk
	KDekI/+ATjuexS18p4oWcaZydT9NprqzoYRnSz2JMQOZ1lqeEBHJ2aF+l66nP2l4
	WCjwEsFVq8KC+EXuVG0oefQx21QzcwnMAvI5/BjnsOp5iB6U4dKhl+d54P2pdh0C
	vnddKkYVsAWquslbV23l20CPhpcZG3miLft48QvyHGEAwANFmLIg+MXkDgDzULrR
	tZsz1A==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7q635c21-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:19:34 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d3ad11f50so14212571cf.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 00:19:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796026774; x=1796631574; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x/GSao03u6giRdejZS+RpDDXQBGUc4T/opPRa3qPXUA=;
        b=IyZL7EjVOaWnO5O17CzUzvdTwDJ0R1zpsqWa3Cu9aBj3C2+fIijlYSXkMp0Xh4aIZC
         IoM2Fenh+DkanAW36u9C4RCpC3Cu1RPrQ2TSof6VYou23mGHVxw2RiLYIeIw5uh76R0i
         b1SsGdc0tN6hJkcEKQ5X/pVD/u+4t/B8fgwY9NJ2GAr4wd99ZKd2g6R47WTOLSdO3e0p
         4+/yVABsvfVFpbKH7ppWYtQZtJsiqEW01lideS+uLDAvzuAYliIVhHWD9ySEESX6Dh9v
         wjjsdceFX444UX0al3lB+8coxuos01TaPqtGz+b2Jkl/OyqrjMDePpQfIYDQkKOCqd/r
         NBKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796026774; x=1796631574;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x/GSao03u6giRdejZS+RpDDXQBGUc4T/opPRa3qPXUA=;
        b=O8y3xgSHNTD0AYbDdPWwQVypRejkiWW/4tzqQ21FzCG/sAGeqTB4Im8sKbI1Oy3y3E
         Jw3Fi8FaoLMuvVdcS55s6cLdcQuhD05kOv/+jFZZ/vTSFzScm2JPeqt/hTNY7MX+/4qO
         cZZ818rTmYiZaiumy+geCgf9tA48sOLMWGEimFCYILSeIBHjvRzfoMqnNnWef5JjSjBG
         1C0TU+5zC8CJ3W/xTXUCuCb0fcKligsqq2EgRklfreRVnml6efg8BLc99nr/pGpM/goD
         AXGxrwU/Dy6eKhQ+UyOJnhgvj9ACc9BZaN5RIvTQ539BYcP7n/qVi8Itwjv2e3MNxwGI
         ObOA==
X-Gm-Message-State: APuU4Z/tB3HsjJRpSevn0HBBiqpJ3dONyKMmgFajQGoY+bWGhYRgseLY
	9ZE5iPWbxmPTKt5EZkEaMgvRZ2UI6vx9GgVW5NRpagd2QscKcEDx3izf/uU2A6Val3X5RNZbPG9
	dd7wxQp8Ooy7g3Wgk0SvByAayMOric/ouyNpLbqxx0oUTq0obY+axV4FlraRBph1Ub3DV
X-Gm-Gg: AZFdTZdCcLFreZuPuP3+9XXBtri+CQt7GNrdYxochbTZNFVLNrCuBwZ9OOaYuhU4txc
	ZEa8G9Kr4UAlCHWsQ5RN8nOTN0xF7L3XwoslgUggZrB/k8IfTbKeEWjI3GFaZ5NOpVoz6ykUs5s
	dsR7tBKD3/uAJifG455+yet1GX5lhClq3Le0U996c8znoYwdQ8GWb17ruCkGgiD2dmvmpDuDajF
	SwGP9f18T/zAKnre/kD22BNBudnr9HIzDNsF0nlQo1r1LfN1KEOa9Sm8bpA6OzTp5gnSsZkXh8J
	cE+e1m0A9vZVzGWIutE6bV2siboOjFuV5YnDxNB5TWMbqxrfI7Ze5sVldYZ5N+/KyKFeCCQbHvg
	OkXH70cJNg0wMe5U45j03Bgq4VdSNGpxlGF+l1iyCMaKCAgwHgQZWWzHLvnpgw2m/WDkOm7I=
X-Received: by 2002:a05:622a:ea04:20b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55d76740b19mr580222531cf.0.1796026774098;
        Mon, 30 Nov 2026 00:19:34 -0800 (PST)
X-Received: by 2002:a05:622a:ea04:20b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55d76740b19mr580222191cf.0.1796026773703;
        Mon, 30 Nov 2026 00:19:33 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae68788sm1139652766b.29.2026.11.30.00.19.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:19:33 -0800 (PST)
Message-ID: <ec384633-771f-4893-9c35-6e752099dc2b@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:19:30 +0100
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
Subject: Re: [PATCH] drm/msm/hdmi: Do not put runtime PM in detect_reg() when
 resume fails
To: arina.kharlamova@mbzuai.ac.ae, Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org
References: <20261129-s2p-c04-v1-1-3eeebb302b72@mbzuai.ac.ae>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261129-s2p-c04-v1-1-3eeebb302b72@mbzuai.ac.ae>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfXxLYx1xr7NNKP
 sjsFfJZhulF4XwWR/gXNz2lc2i0IM/9DmaJsmeyA+ZlYjuG6o7Kxwfas3XVmGVD73K12i8IK47N
 zaKqxRTJocEubDrCtxmM/jN1WJZOXq8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfX/bbztRsUZ/BC
 CgzDGXqVsnIashwJey3ZjBrTZoCmpP8OKYyVQQi26fCCgH1adFPCl30wVTSI0qKnQGzNzP/8Dd+
 yJ9U+Fwq/yfMVDeDPbG5qrOuDe2ODRd7ryKe2A6oZou+9EF6VRRnefQwLIhSq62dSnEB1BWq5OK
 lgi93/OHfe7fdO71HonWE/UzeJMwK4cBS31yp5A21It07HlxGGRFb0UFUmW4Lp6xQs78kIZlSIQ
 0JPTEqlEVLh3sJIx2rZaf2UCkumTbHatbdb53Bt+lgrHd+XhW2dPA9GY0DJZtTrA3ScmIJv68qp
 tr4fUD/PKR2zpWqCx4jbGrpSNALOtdllS8EB1XaBIzVTI6I6iYwBZcAQjAKjQXZoXLdhbVBH55a
 iDWEp2l1mPOSrM/SaEOkZcH8j/sz6QLBT4hOqROZ/kd0Lr+GsTuMm4kE7exlnlq+7GK4TRWOL1r
 fvl7Pn93wCmWyC65WsQ==
X-Proofpoint-ORIG-GUID: m2NOlSdE2_uoUcVRqjnsNJD7pNO5auTm
X-Authority-Analysis: v=2.4 cv=WtO+otfv c=1 sm=1 tr=0 ts=6b0d3196 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=zUFaLUPGn2b__EvcGCMA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: m2NOlSdE2_uoUcVRqjnsNJD7pNO5auTm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300032

On 11/29/26 8:26 AM, Arina Kharlamova via B4 Relay wrote:
> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> 
> detect_reg() jumps to the out label when pm_runtime_resume_and_get()
> fails and then calls pm_runtime_put(). The failed call did not take a
> usage count, so this drops a reference owned by someone else, or warns
> about an underflow.
> 
> Only read the status register and drop the reference when the resume
> succeeded.
> 
> Fixes: 81aa83419706 ("drm/msm/hdmi: switch to pm_runtime_resume_and_get()")
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
