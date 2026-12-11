Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989932;
	b=JhZYgPsY6Ce3Ds4bO20iC2wYITvB5HdAQbcJ+jKQnCor2KbrC53slJSe0PgaIex2dj7S
	 3C6A59EOnaoMcHicKrvrZJq/l8nnPd0cG/pyTRDj8gDyBlHqSobRnqDFcnLGSBR5Ta+cK
	 awNKTwbLNzDougSdYJPiEl/2BXJWVGXl9cet07UoQnFMWbhs5UOqjAjAs2IXV2WLz9hHr
	 FSkCtbfbcleNyEhKgKVKUtl3Ox6qyfgo2ro84sobnYYYRkhtaY9UJCbG/uQsr7bdARKR9
	 Nzw3TcGJFG+e2Ri4HgVV6RL9zPjq7JYOP+9eRy4jY8b8GkjZHXmYDv/JsecJptNc7Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989932;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=85e0WOyI7iCyhfeHGpsNyWl7v908EnoSIQiP971CJhE=;
	b=UOEXsR3vEBTJwuwDe4J3NCoG7bMrarEfXQ66vjyI8xOPhqdkNXQrOMGehudwOyhQmF/e
	 sFdod8zgT1kSygfPuJTAbTgyKYQUQ6e25RolLDP+Izz/QiSeGL8JtmNzoIB65gzMAzsfp
	 l5FREgcDGThNpy24l/bNGgVXwWBE8kEfWzWe4j/bJRqWTzVrh4selZ4m8MyVejea77VZb
	 8gUaCCVemXU6FI4ki4xkrf3FWa/3NDGUaHHjV2APXSVwGRNbg8k2J0K41C6/T45Pwlj5+
	 zBA/elgTi9K/GD3HcSYTLp54ktSMZQPl+IiYVxw3NQrNTq+1bdv08dx+I6VHPEW/3zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lb9vOPRT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YUsEadOk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2E38606A327
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 11:52:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2E38606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lb9vOPRT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YUsEadOk
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p5ZU1473690
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 11:52:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	85e0WOyI7iCyhfeHGpsNyWl7v908EnoSIQiP971CJhE=; b=lb9vOPRTCFjNJG6w
	yBj4xEYHpiPyOHfVf352dPjF+Y+KqlP8F4DjBZzjMLxsZBF6FnyPQt/OwY+YD4Sv
	QuLXM9ezJKBvJ8/+ab3GlY4NLAjytCWOjGXrnpAIh4lmT60Ue+bV7+XpnnacwZMr
	pD8XnpFDuyElRYOfiSz+z1SzZgU0meBbPvZ+qXhtmbtKYSrfECO6OUC8gYNRkfFV
	SF1mW3bkfSNKoR9hqm2+MAor6XJ7gZIZ/plpqAmdcgdfjNijN27pPDzUbzFmNiwH
	QxD9qfjXB/Ucy/bjFxFybFNxgMHELn/Hc4QDXSdKI+T/05k10e1OpvQeh1TLUqU/
	24E+Aw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf14h0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 11:52:10 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d3ad11f50so1811291cf.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 03:52:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796989930; x=1797594730; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=85e0WOyI7iCyhfeHGpsNyWl7v908EnoSIQiP971CJhE=;
        b=YUsEadOk55C5s4p2m7f082r/v1ISRRAK/5tu03McsksxDRNXfDllhaMjM6y6dNYN+x
         uQrGT4vfkJoVAAgChOJMpPp8wn+8NRSadS7zFmJ8Eg+2kwo41p+HxdE9epU2Wc4nI9Vr
         tIVsN+mBN1eNOvWWTLzqibWcqV1avgJBKC96KCgUkgyG6q4F3BsaaYRItFSnlYnjcGdy
         GHVjgzQWxudsD20+b+WPTSj6ZVBTQme2BstkGx7LUrvRWJD4YmEjYu4GcQwRWBAsTw9O
         H9RpyIivnR1QYwDKBFhKg/599g/foQeU8gd/Vw/9PWuKZv3lDGGgDY0QptyVGFX4WxcK
         vccg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989930; x=1797594730;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=85e0WOyI7iCyhfeHGpsNyWl7v908EnoSIQiP971CJhE=;
        b=OdsTXe4t03gQzg/W/9gbmPRV/U4bY/WEZ+Dg8s/uQNIB2L/cNoGG2pXqxutRRxGXGi
         nINLphRGp8fEOOpsuETJjzbCiYMO7x0LZvghDz3gTmIeA892Rtny3aio26Q/ZPWiE3Ab
         b1SKDKUM94D5QHJjYRFimmBfP4DmZhqGng5YZsc/T8aar8BSSw9D3Pqi3wr84/W5FQOE
         eHvg0Q7BswnPd8eH2Ob1863N/F6rBap4JZzVcsUSdQHS+F6rlLtnwK/sznhRCPeNxpin
         gVdD3HS/gC8QOgxvxnjCWowd1ZnSjVHwzQ3/6iD0/fkEW95wIY1BnBVVb1eNwEwoG/Qz
         MSRg==
X-Forwarded-Encrypted: i=1; AL+hErHBbl5PpxCuSr02S+WJp6upifbC1M/cI8Tu77lZ9s4fAh2OeMi9t6z/z8BXiEZWZ/4ubiKlcncp0eHNyrL3@vger.kernel.org
X-Gm-Message-State: APuU4Z+I+BTSYvipOt4jhd56UQ+XSV32h76gXxEyBOuq/bxGHx10QRHG
	lqVXAoQVyBnCLhnACi/Zrh7RzIcGHuKGSzso3HEO9nRshFjWEtfzefyWnafdOOtKEzrDHMJiC3y
	xpY8DcCXv2hoKXM0rSpseZR/4bG1Aikz2O7bMZCqjCHLOEK1UuHQ0E5pnSuelSTAkghQ/
X-Gm-Gg: AZFdTZfevo/ORDS0pgCRg3vyorY7uMjBTuY625XxtfxCGWNpNIz8WZQ6mcb21Jxm/ef
	72XXplBVY565Qur/cQSrjfhBSyoe1GlFQtzNol2aqLdUBhiXC47SyycUNhCm7e+eWhqv65bg1k4
	dk8XG4fJDnuTx3AEtFiz73tk8XNE0JXCoRMKgQJ8Ld2ejk3xhSkxoaBBX4EBgmOzCckluzgFlm+
	8nvmaSS3nOfLemktateQ5aDrFpkAFyW7IeGc/RiT15qknpRviskBru7Voq56i6yGfYnPHJCwtiC
	kKkgDoKLEmVF/C75Uy20gmQ72foVVtSzGBdnuuwVgxBdhaaCZII8DzJvuiLDt/60AiAyh03o6Pi
	EFdMQSBUG4q+kg1EGvsrArAEL846zMczfd/HdEGr6Hfd8C1gm3cUjsKW0OPrEFFQ954vTujY=
X-Received: by 2002:a05:622a:94c:20b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e99144fe9mr38329391cf.5.1796989929878;
        Fri, 11 Dec 2026 03:52:09 -0800 (PST)
X-Received: by 2002:a05:622a:94c:20b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e99144fe9mr38328971cf.5.1796989929341;
        Fri, 11 Dec 2026 03:52:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d098560bsm72353566b.43.2026.12.11.03.52.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:52:08 -0800 (PST)
Message-ID: <2dd48696-ad11-43a1-a873-5d06707c97ad@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:52:05 +0100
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
Subject: Re: [PATCH v4 2/4] leds: rgb: leds-qcom-lpg: Fix LED color balancing
 in HW pattern mode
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
 <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-2-0c26c69df009@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-2-0c26c69df009@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfX4UGEa4v5IU0d
 D26sc6mpjZY6gNjFz61U3GBgbZoPKLLhSn14J4fvJ5IYwVwmnxnkELcQsQA5WTMAe7px8iJdOng
 ybc4gTjQ0Cb7k7k4LtotUQawOeHKH44=
X-Proofpoint-ORIG-GUID: 4leZhIM4XcXT2OTRIiek0LeNx-XT_4ov
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfX/EgMG+cUaCWX
 aYIjPxxXJ4FrzhIstqRr0aFpqbtY4HLcbNsXgmDy3Ttdbc1fPvQa69zwq7z3RHIph8GESiTSoAB
 MrYgfupBYCzXSxcFo5QAgdb4gqlim5WnxXfRq75oVxOQbLtRVdVOeSSbuUlMNiJri23DVDBn14F
 IzQ7oVDSSgGDrBG/YE9iqo4nVVMyz4kHyBlZB2TqkLRMqPEYrmboL64wnnaaPi7eumcOh4Anxl4
 Co6mRbjZvz26hj3M+cGT80+yD4o1P6mkkMe0F0Ck/uUb3rfuZxBIcA+KLSVdlsuOoDkYrIwjKE3
 MbPpzulgFAFzFwEjtZ1ms0lntpF8AV6nkt6kf4jJ8VqGRBHQ2qvU9nzfWH+gkC9eA7wlvVRCzO2
 lnDLleVEsXSPofDHskMSdXUyMoW2bQ==
X-Proofpoint-GUID: 4leZhIM4XcXT2OTRIiek0LeNx-XT_4ov
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1be3ea cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=TquoZpFQlUlflV0ayeAA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 adultscore=0 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110047

On 12/11/26 7:34 AM, Fenglin Wu wrote:
> The multicolor hardware-pattern path has two related issues.
> 
> First, lpg_pattern_set() programs one unscaled LUT and assigns it to
> every LPG channel. RGB and multicolor LEDs therefore replay identical
> brightness values regardless of multi_intensity, making the output
> white-balanced rather than preserving the requested color.
> 
> Fix this by normalizing the requested pattern once, scaling its
> brightness values for each enabled sub-LED, and allocating and
> programming a separate LUT range for every active LPG channel. Stop the
> channels before replacing or releasing their LUTs, and roll back all
> per-channel allocations if an update fails.

Sashiko points out some lifetime issues

Konrad
