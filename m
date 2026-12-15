Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329913;
	b=GC9W6Ne6f2ZoOkdwRXWPbTfA/WYlxbmLa8UIahcaaUumw0Zv3SCSezuYr//2P6bmEsUh
	 AMJlFXMQ7E2HuTgOVp2lXxZpupD/KmFQbmvjjEKQHWhWqEM5bXufG7Jiksl7iAaw8+gJe
	 jDtOkZJK+8FmJlXjSYtglMZSUK/Khb7plzwvQzJkcD7R6Q7dEBN7SnAakTGaGRlc7DcmB
	 0mR13x/ZWfRbt3Nk001/0URgiqugFnuXFwI6IrE4UlswKnHAihtCtRN9bojzqBAUpIHGE
	 dI+D0yZOwrn7abrv2cqCzBaSG9MbavnK8SLETrLGTC6WeLCBxJpCVdr3Uzuci7Ybygg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329913;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=LuJsYi0EjWcdQwlLCuxSHeSp8hmc6HUSQiUmhBYKrOg=;
	b=qqb8In1wqqqE8AATfn1t4Y/6ioLMGEaJUR+tFMonc45yI4jVy+71yvksyXHUt9UR6qe1
	 Uc4S0oK7U1EOcq7FOkxYPuJdDUMSOW78vBsGq9juSTHI2Ifo28OjJozaFZL6Nk+rMl34F
	 SdFAW2sESCqS5g1SEEh7rXNctZpH3928O3lWHsY3RUNhOG0DRQ/mlMHXRhrXHTySZpcAZ
	 xdRUdVqGP0f2H+ZcLGScdbsWi6hzGU89/D+hBUwO6uVKra3ahB1v3JBoq2T7t+aL5230S
	 s77u259a50zWNMauedqScO5FQU4R+tt8LdwdwMe4hpIo3YA3Jl8vMWAivFUkWVH3z5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ErUGq3ba;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M7gxSTgL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A00F6606A327
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:18:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A00F6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ErUGq3ba;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M7gxSTgL
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8wFJn3215821
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:18:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LuJsYi0EjWcdQwlLCuxSHeSp8hmc6HUSQiUmhBYKrOg=; b=ErUGq3ba0v+poNtu
	gaHcfwNrghRJOSkaa4LQKrSg67i+7dl8eykhK/SoTIafeQgQMNDqQv7qvAW5NWLd
	Zy3uifoXNgeyjNsam6GoH3J81Dh1ux4QgkIumuouxHbUNxdtOegZnLKksda4MvC2
	hJjQ0tpvEUxOM3+claprDgVDBOnd4M5MqQ0gZC2gtNpjyuU+XeD2SihM+n8falKj
	AtXOgkHPfuvs51jF6P0pIwmnPu+8BlQHTwUSxxH2LFfPHtg67lwTNCyIYA4FxI3j
	ShZ26xzmwenaZ4yV8HjQF3kGe04Ihf9Oq24SBNOX0yFNx8sPOnEoTweQZm/4QQR+
	pmzPug==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gtqhw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:18:31 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5360b8cf8f5so1135231cf.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 02:18:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797329911; x=1797934711; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LuJsYi0EjWcdQwlLCuxSHeSp8hmc6HUSQiUmhBYKrOg=;
        b=M7gxSTgLsnflPDOx8aayZkudMvvhUsDdMaLK1o1mDTZP1V1e0Vc8rC9WDZdj7ol+66
         1fzgrGPt9D006aDXT2bYaeqivElwq99xhUS5L3KAI/YytXkao7ejm8NFlTqvlIf/GTmI
         rYephBkqCy7aGGwetuznLe5uqOPyqBweh2Jm9hNyz3UrLzM6pFzRVYcwLJwddri3pasf
         uurftrwzeFy4lsMNW2UY3H1Nkq1yDcVInOtBljXDVOqbB9GykPZewTafty4SUH6iDwF6
         EY7zGrUeZLnsbB+9VP1dgcUnUKryNDOFllk7KlWYREiuzA41WnoznVnU+ZAtjKHlxGUJ
         e0JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329911; x=1797934711;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LuJsYi0EjWcdQwlLCuxSHeSp8hmc6HUSQiUmhBYKrOg=;
        b=bfDBrcR5u/aF5jfvcFGoGtDSSipYiUDyL/c70a0ncGf4nFuN5fRRHvqNIWyQ+/wSLp
         uAFcsohZo45wslaOlI9bTAQoGFWVLBUUGHnfTi5QjqQKF11oPWpPTDwqPZ1KCKFNHI9L
         fRaEu43AGAwFZQ7AyELw1o+NWMzCykHhG/m6J+wAIXtHywzO79zuAM0UcadjtBXBHJC9
         NRgmAdJR/jSXFR/gXoiY5IqhvJNkbr6s8WT3Xo8Sz1zdS5sJFQg+rliML1ledFIMzNgF
         O6DhUd5Zm/28yuSiq2f0C1MwYITLPvXdQ3E18sal0GC07nKO7mlKACkzXn+J6ncbtm5m
         6ELQ==
X-Gm-Message-State: APuU4Z9a8GWReEd8vVZIz9SjFqNa+JfquaTaSFn3HpymiVhgVqqMKstF
	bREOgIxZU9A0Q6N0cMr+X22eJccxmQWcU+GPZmn3r2/N+UMePRm+Cq3WcWNJ4ZY/li9l5m8JGA1
	FlNb36gBb8kFQMQwNklD+prJfTE8zjWCefKl8W3XkSPvmftaCYKlxy4fAR+7wQt6Bp7FXtyqu+w
	Jb
X-Gm-Gg: AZFdTZezSK3O7SBzrbHuK4IRzWxPjkpHLl/Udm3vdhJyG5NM1aXLYNpsusLgMF46tkU
	4jsFsLM1a6IoKFdgwYP6aLY+ZAuZYYqTasNnYJnPxtbShWKoHDc9GRrl2PTtoUP/a/kVhPrI2n2
	ja8oc9yPwDG1uB5wlv41THkqKMpqSlBs0mi2gIptDKG9uEphVFhuXYph1ffcR5ppFo3ijhOFUNr
	TIFuZUmhdas8cAlPU0bH8+ou7hRTizs64uP6bMpb/IgmbqC3U+6jrandU+o+s6kwhZsFJjAyTFj
	FpLdHqsv5HgscZa+TvbYw2kkcM5rQDrDBdG4d9j4615ICotVh3ytx7laA4SIowF7NhNqYejrSs8
	t9TSwDE9N2UsZDfTemn3GVnRBytpUwZKcaLEuMZVscI7ibKYxaj7W2P8AMpByLZ96D0UMOxk=
X-Received: by 2002:a05:622a:17c5:b0:560:32a4:1c46 with SMTP id d75a77b69052e-56032a43d83mr26140681cf.2.1797329910940;
        Tue, 15 Dec 2026 02:18:30 -0800 (PST)
X-Received: by 2002:a05:622a:17c5:b0:560:32a4:1c46 with SMTP id d75a77b69052e-56032a43d83mr26140081cf.2.1797329910162;
        Tue, 15 Dec 2026 02:18:30 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578d4799sm41220666b.76.2026.12.15.02.18.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 02:18:29 -0800 (PST)
Message-ID: <47eae26b-71e8-4d13-a0e7-5dfc1a394362@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:18:27 +0100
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
Subject: Re: [PATCH v2 3/3] remoteproc: qcom: pas: Add Camano CDSP support
To: Aditya Choudhury <mail@inferno0230.in>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Luca Weiss <luca.weiss@fairphone.com>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261214-camano-remoteproc-v2-0-a04dc8dc8d0f@inferno0230.in>
 <20261214-camano-remoteproc-v2-3-a04dc8dc8d0f@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-camano-remoteproc-v2-3-a04dc8dc8d0f@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX3XH8IF8EA2tS
 MBtprLKinylT8YH2jJT6iDovZCF3w86cRSvssiY/AgJsmq25Q32GWiVL54mBchOuYAMKl7Atzlp
 ZViz7HCnaf0grkeYMz44jI+MbB8wbns=
X-Proofpoint-ORIG-GUID: GZd6b_c8AviTq6Z-2kdXG4PKrb3M2Lyn
X-Proofpoint-GUID: GZd6b_c8AviTq6Z-2kdXG4PKrb3M2Lyn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX4pGfuvgSxmJZ
 BePInx7paYU+fFXDhLlUpb+mOUJGVBGodl61Sp26rYMP7PyijDgvU/2DYJeEBDLB6tTma3CmECm
 x7UmT7ZNtP6V5Y7dpPbeIgJkWvlsuy4Yf240UZU6bX+3pY5UapzblIOkNOeNRjCYYr4OrpcxZ4H
 VjNqbQrCZSSr6XF7SwrtgaRSf81H0H0JJh+m1pSmyCWOPCyP/ejJOcoFOJ9q+7xWCBzmh4i2qzQ
 jB7u/ON4A2D2cF/xGLuwLpTnIuShk3S8w/QmZTbjDMPhTwyycrINs3iVg2+IpiuZiTg0Fx2trBX
 y6DJByw+OEzob91aRUPIN963Tw2pmtTown5qu+xetkxC9xqvKBHFcVcbJxYrqQxHjCDlKRNAxtp
 ZLB4+Z116xsXd84i1yvj903YiqBaKepKIMN3c8M5Y4BRjMNeBVhnJDccCkNOdFPVF9oPu4jUKon
 qZuYmCLX6V+Qow78nOA==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b2113f8 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=-GDVGII9v2KZbLdfg9cA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150040

On 12/14/26 7:45 PM, Aditya Choudhury wrote:
> Add dedicated driver data for the Camano CDSP remote processor. It looks
> the same as for Milos, except Camano uses the MXC power domain instead of
> MX. Tie the new driver data to the Camano specific compatible.
> 
> The ADSP, MPSS and WPSS fall back to the SM8550 and Milos compatibles and
> need no entries here.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
