Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333934;
	b=weLjUqQQiPP0bXZXdhOzBW9ly2OQ+HFT+cC/iTS7t5398Ib9dvY8mQV12lodH7pYs+hR
	 VLpCPATDeMajV+6+kfY6Wz2JlN0f/KrWZzPePseMqlI6ggg96SHvJWLWwnul8vqLLAwBQ
	 ZrxGcK8TiVLmPP/ayg1/QjznrDXIIoEHefQ0RKYuzywdTR/ndiDnhT3/IhIoTkWi4j/Js
	 i7U+QN2wrLB539nJV7brogyl6bi5kt4IfEJCvx5CBl5LwUsICZoY76eASfmpGz6j91CTy
	 Kddmwly3YTKGrIGdPh/MZVqkQBS9MvQ8La51cx/FBLiX9CNwrXP70dLoUmsCRsZ92zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333934;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cJpebk8NNg45hexmlwKGKDrYRGUA6G+oU91tn6wBnMk=;
	b=VI324PlYFFoTw97CF8wVB6+kPprI6/AkpvZSyXms7Qqy2vqDLhCuF8Zh8VGyr2qs1MXD
	 WMGf/2mkUnQqlGtYgYbUBcXUM/UFh4GMIAXzqgAzKwD24Ood4KPIdh1LP0SMnkEWjrADb
	 yOwC/nn4vFInfzSQ0Ey1jo84H+DHgrPGkUpOHXcJVD8l+BvUc6tdMvoN292rOswqa38O6
	 cN+V1v/kw9jYJPNpVYpDySMdbEXrp+CBwGBsh4qBF0mV/CkmacbQw4B9IyD0rO6F7P/M4
	 4x1tCGOQV5NiUhmY7nPAaFqIW9o+bfYaYazEzCe1trydVFnCei1tX25sDp8xkeN1yOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="jZ5S/hrX";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ABZt6W7d;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12968606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:25:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12968606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jZ5S/hrX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ABZt6W7d
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9CCix4125896
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:25:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cJpebk8NNg45hexmlwKGKDrYRGUA6G+oU91tn6wBnMk=; b=jZ5S/hrX0PkMyFG2
	uafve+beXI0dxxYXHWPPH4e3i9ErVljBBQfRR6baCNvxNiN/Wnb4rn+HTfUFcyQT
	eztQ2wqDJmXDGpsS4Ft21kNkwsxGtXMheMvcYhANT20uTX6Zta6EhIds/F9jwtTt
	5FGLy/UUs8F7aL1wgKqDHLXAObSPS/5/MbdHM5nbbnQyrb0KfSwvK1LzMbd+iXlq
	sjj+P4MGWopl1dqFdwZr/H1GUHXbCH9Y6n4Dtvbw60fcFmeLv7Q2D96rm6/57p2n
	X38FIUsZVrLIKez70IcsTA4uo1e3okPa+pgx0Xokqjmzo3PU0h5npd3bz2hfgzkC
	0q4r4Q==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf2fpy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:25:33 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94ca150e6f0so2321685a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 03:25:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797333932; x=1797938732; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cJpebk8NNg45hexmlwKGKDrYRGUA6G+oU91tn6wBnMk=;
        b=ABZt6W7dw3hIljLpxoSEDwBh6ZmQv3eqNoQLYwaHFXoqVeVpBFWXoh7xO0rbV6ARTp
         KGKYzm6loOAPfGBufhGrKEi2zUheiVT9S+r4VlQ+0D0sCjlM5OZKlALTR3ISrKQf7jrW
         frcapGD/CWz2QUCUjxt7CS3/5QjBFFgaHvyDHNWouK+JEkD1ToidlmOsuZh7/SL39WIt
         sREsOIjw6K+bM+h1UDXEvO5a5ihUHNZ4j+SViLk3wEVvNYH14qoWKBvktcMUgg1raNta
         5O9RGCTD5pSbqN4/SNfrHhzUthZwchdRxQd396dianuH3jJzfdjmlsTUkF8XBcamqe8P
         Sw5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333932; x=1797938732;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cJpebk8NNg45hexmlwKGKDrYRGUA6G+oU91tn6wBnMk=;
        b=jtB0CfZGER9rFC6GXVX0Sr5Yp3rvK3pZubniTD7rV9LA+6SN+O7JsF9lxhLTS8y99w
         k54CEYto3dUZyo1wQPxh57WXwBLI+yJYV8Cz61IUaSZXVHF3vjdDdMobUPRZUcaeS8H+
         7EtMp7LXK3uQh5FtqgQEw+W9UKN0E6pDs3eVe63nM6g/UfPSsJbN2+hKabWHYvz72fjW
         8vEKcN8tJBarhlsbVU4kDqbygBeXC+MjPHlpzZiiuMQAwLV6zDeunSxGn3E0C2wdJILZ
         jRVDsQV6wehY6rjola0rqDuz5Sg+CD0XZC/a+xub0AYrJjrwsgAhZQn51k+IQyfHCLFV
         Pp0Q==
X-Forwarded-Encrypted: i=1; AL+hErFp5Tnuvr9qbKmeeSNi9TmiJh2kQeWlP41DzlnSotHed/jg8lmC/5WmX0sZ1z+0KtbPJnwfmtSqoKZphT0b@vger.kernel.org
X-Gm-Message-State: AB4q+uFoFfE1lFRVZ+GJMu1Uf6iXqBvf4jQ6pHtd5C3bpC1kVr0EgLE8
	JI46zN8eZ3a/EVG6TdWe8+H34aEBtQCkafGxO9ukIoG8f+NUmDK4mkHomygXNFBwqsnn5STYPVv
	rPfOt1tj+8WfFZAqicjLmZLLqQmDZ6655eord75EBlra7Nk9oAxN/1ZzGpQVe1F1ZQqcP
X-Gm-Gg: AZFdTZfN3a+OdgF65qd8ObqxPYM3oJPRiByK1B2g2OH7MJW4wZKrcJJ4e2q8/1KIx4t
	COpHxxs7/qBEWvY+UqOmyYR4bQ4/ZfH+e/6RJLtcaDGfjnxnkGYEITxRmBfAF458sZvRPR+a8XS
	v09dqZZZaFXMbgLm+E/D8l+yuWrXpT1/65LvKgCoiacZWEKsNq9+5qOf30qY5CQLoWrwPDlYPSc
	5TQZ2Pe0P6Wp/FYlRH20zTWVNLJ7NMWPj8/uvK8OlJf/rojeVGE4SVXNHk0gULCCqvQbfGVg/zt
	viF7HiooKq4N39epC479gMj/bYmO781RTp1B/vqZ1DGm8XwcZdhDUO4Yzhd47PP/YVlYUpBIKY6
	Rc4CMPMSSQNzIA4xnhp92vNHn6FIQWFNr8ngzYsxEH0ctaX6j6fNbrJm6EghAW1ukryxJ4mg=
X-Received: by 2002:ad4:5c85:0:b0:920:fbaf:9fd7 with SMTP id 6a1803df08f44-924238c2017mr39787196d6.2.1797333931912;
        Tue, 15 Dec 2026 03:25:31 -0800 (PST)
X-Received: by 2002:ad4:5c85:0:b0:920:fbaf:9fd7 with SMTP id 6a1803df08f44-924238c2017mr39786776d6.2.1797333931377;
        Tue, 15 Dec 2026 03:25:31 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783edc5sm46878766b.31.2026.12.15.03.25.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:25:30 -0800 (PST)
Message-ID: <0df2e461-aefb-4847-b96d-532d2a9160a2@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:25:28 +0100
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
Subject: Re: [PATCH] phy: qcom: qmp-combo: tune glymur USB3 PLL bias and PCS
 power state
To: Tapas Rana <tapas.rana@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Wesley Cheng
 <wesley.cheng@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org
References: <20261211060824.538995-1-tapas.rana@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211060824.538995-1-tapas.rana@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b2123ad cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=lrr68znjWR4eJLSb_qsA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: F4lAftqy-cW1Hhz7I5dS4lu0MeRUf1yF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NSBTYWx0ZWRfX+UifwWrI/2by
 WhGEuTQ5TsYrWOdyUfjuffQeVujWUqUqJ+5Nhzw2Fd4hrtRE/po/qNhalYBgj+4ug6NNCqf43nQ
 RQ5O2gnNt/HpAa7Fci3UT1TwWs/ZW7RHAIS72Be6OPbIxFDyAbMpuJznvtcygPGdqC6R5kALoFU
 TiCnOYznLcQKNN2DGjPLIvCMlUHeaXVOh+CbHlKzTCYWARi4Iz+rXwGpgOGOapCTA8TTstFA5PT
 El9KlsoeJ3u6ayKXvEPvpWgLXWBmqMSxHkaAZhWKtYhICc8xock0RCQtz32MgoLVVt59eeRfsl4
 XsOoc9YST5RHdVZHwiGtEEuEOXA6bK0dni76uqcgAxJc0ckyvKxdxKkL4BBVn797CqwEbOREIBe
 LYDcMLKq66hLemn8ONOC1eefJcPUdNOCuubO+WCHq38TMb5RHusq73ZBtPvnXE4b77w6lEgj6Gc
 75a8mh8fMKRBoe2K5ag==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NSBTYWx0ZWRfX39q7OKMnUEV5
 nq2y/zka8HJoy846ck5Tpzy4gtZc/DQtENgR/90Z0StO8TM9FLQsf8yvVShSUFBKAqNxPNlrMRT
 zqTxNlPOotE1IR2WOa2Sdzeh3W+9jD8=
X-Proofpoint-ORIG-GUID: F4lAftqy-cW1Hhz7I5dS4lu0MeRUf1yF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150045

On 12/11/26 7:08 AM, Tapas Rana wrote:
> Two registers in the glymur USB3/DP combo PHY init tables are left at
> their power-on-reset (POR) values, which differ from the characterized
> targets. Program both so the PHY runs at its validated operating point.
> 
> QSERDES_V8_USB43_COM_CMN_IETRIM sets the PLL IE-branch bias-current
> trim. POR is 0x20; the characterized trim is 0x0a. At POR the
> charge-pump/VCO bias runs well above target, shifting Kvco and
> charge-pump balance off the characterized point and degrading PLL lock
> margin and jitter across PVT corners.
> 
> QPHY_V8_PCS_USB_POWER_STATE_CONFIG2 POR is 0x0d; the target 0x3d also
> sets G12S1_EN_VREG_USE and G3S2_EN_VREG_USE, sourcing lane bias from the
> shared lane LDO in the G12S1 and G3S2 low-power sub-states (P1/P2)
> instead of the always-on analog supplies. Without them the PHY forgoes
> the lane-LDO power optimization and loses the margin downstream blocks
> expect in those sub-states.
> 
> Fixes: 5b289913959b ("phy: qualcomm: qmp-combo: Update QMP PHY with Glymur settings")
> Signed-off-by: Tapas Rana <tapas.rana@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
