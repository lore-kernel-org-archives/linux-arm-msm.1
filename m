Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985537;
	b=Qhe0KQD88I9e7CfSq1IDLnIzqEG2sBBCyYFCEunMNdJD367YHhwrhdol+5+TJy3vW53O
	 VoHnt2stw/lWxfn9ALlN+T7nB6vsqM29TyPOKuHvtCqFKU09tLo3JWTqTtNBrdtAtmF4S
	 X2LDOR5CYYiNHolqF5ocLBtWJjB4qxjRBu7ZUfh1ANLV60UMaGssyjtOJepJns0ZkgR2i
	 FfCR9QKiqPJiUNUyY8lAN+Oemrthue+a+82FCEyR9j37QRhlRnHUl1UNTV9Y2hW+xQRgd
	 IRX535k3/nxebZW44HM6B8lqrKiDpJAhUnV6qS87bDcclmUhqVz5U7qBuv44zixT6ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985537;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SePS8bf06Sbe7du7XFDGw8LC/6KGBqeH/EuZz+Dk4bY=;
	b=Ef/g9lMHNEcqYOrznqoNYcIQ+p04qVM50NGxuNfMBKS1ZPjZzQ21wdoBSQsH5ROiZ0Ah
	 LCSVvms/NOy1nL2IhVTntTscxBPvMJDRAQfWXT8Nxy1FY1FKjZI+5l50fn5gk3YA8X8Po
	 hVG40427NP5RkhH20FWTp4V7NmDe7vLqy2XSJXEaOJM23EKjUioPZvf72sq4V+rByIh54
	 5PcDV8uPiO8qNTta2SZhd6KLHjxH0d+4t99dTRKhV1mTjMakCW005PvFVyRcwdi0xCEwO
	 7px1f4N24zlk5WHLA81bY/oQDio2IrNH/2JLeKTyujIQOy5w4nxZl/FwggxGzzTcXWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iLYf98JV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eR0Ssm71;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29811606A338
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:38:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29811606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iLYf98JV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eR0Ssm71
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8poor904609
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:38:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SePS8bf06Sbe7du7XFDGw8LC/6KGBqeH/EuZz+Dk4bY=; b=iLYf98JVDyM6pa9p
	RUB78/AWwfSlAZoQuQHg0Yfe57fIqZ7qa0qyxWZZCfPBD2qyo4wbQF8cDJ9rUvg2
	sARzJHzWqqpoEeFmT3pmNsYBz77lKNYKPTpOQXx7r5SzgdkSVvjDdMvx8ZX5dQiU
	f5rn/SEZOmxkqoWYbaI7sZVyFQ3wOQKLHNzATCdN/+JErd/Oyn9PkT2APS+Q79t5
	UcTym91Y0riCzJU2CELMlDjKrG1ooDTYXVZqy+90rsHtv8jLMUt0d73FqD4WCOY4
	he5Ovq3rzHwShyyBfpu5dJbHJ7rz7Lpg+Q4JyOXwtzzenR2bxPBm5Mj8iN+yzJC5
	NPVhzA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpa1xj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:38:55 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55cbd8c22b1so1986891cf.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 02:38:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796985534; x=1797590334; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SePS8bf06Sbe7du7XFDGw8LC/6KGBqeH/EuZz+Dk4bY=;
        b=eR0Ssm71iqpJwaA76mFpPzeJpxnuP9cLpUTWjnErp59iklQQTP9+V70/r/jlIv6tIH
         +r4hdlx1Q9qbVLpcfnzfThDSprgjgfBfjdCUinks1JIJuJhuVaalbBA7kWc9Bm2X9ZuP
         1vbq4mhWdcBCdBNjHrxoe/x6ceIE/kxLZYtyhLyFvwIfpkRsREbcHRhTov2cPB4OnNQf
         ItCJ51c6XJ92uueBuZwo3QdwFbosWfVgeokDeHlkE/tVfzpVpLMmQ5lBmGtgQxOLr6GP
         3kV0cFD6Vab7m9vrjUUajT6lTe2XnnxqnLCUgDDnnHmDIIgM0n4wgxOgmAVNAoTOYjxB
         odwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985534; x=1797590334;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SePS8bf06Sbe7du7XFDGw8LC/6KGBqeH/EuZz+Dk4bY=;
        b=ky+OWLVIbPjfLG3GJD6BQ5CrHLM+Xaco8O5xuuWAwvYk4yamwsQd15qsKkO3wnstyS
         FTrS2HJpw41j/mY7vRob+T4pEiSc098zUjJBzH4X+wuDcGqXkmWFV1OJXorzbCCqOXSR
         KX4K9h2ead70k5z4H5HaMRriS6FQRchUuM3WE0Q9o2+0FduatCLtxcOSc9IBkMJIAkTA
         PjKCAfF3Lqo/JQxu2M5ArfnQSV9evv8CWswYlTmWC4yRY+iQba/j+aW6zs1knAztP5eL
         UZWCiTytKsskEJNFfJXocOzv6aI7OVNTtQAofeotjxu4ZV8eTHcmiyz/MV4bu4MlIjfK
         WMxw==
X-Forwarded-Encrypted: i=1; AL+hErHOJkGXR3fA1SB0wePQcdqHVe2iVyvjmHCWv/F619eFlXhNhjD4iVHlG9I5B17q+YaEvNVkJiMa/TixicU0@vger.kernel.org
X-Gm-Message-State: APuU4Z8cEyzT0kirglz/HiNhTOPjHv5yph2D0N2xpJu6OreN2Vpz/DeC
	Ux+x6AuDwUtB+mrB5OdQ4/T0dq2uH4FLPKOIVGWyOZ69ORMIgVps/O4Fgxk3YWZXskkTMsNk+qG
	APrT755ROuCOivJN7sCsbk+igb35Y5d1oUyHmkYRjB+Xtokebr4TFm0t/FyyJ3zPRVxyV
X-Gm-Gg: AZFdTZeAYQlTjJg4XKJUKso7iZD8A5jcNFy9l0pcQItB4red28yJl/g7Fn7zJGmtUaX
	H2fBfrKhEUNtwPxV16MgCUzGZvgfQqFZ478L0Epl1dzVkA3nSPkQ4Oe1kQLEKos9bhOc7c8fAqu
	wUwEMTaRWpmkB+MxMtnjcEAJIfongxRPsEMGkZ5K9Aj+iWd7KQMY+0PlbFBsdKr83WEcDy4AVjj
	oSlz6Us0vmOlORLjQ2Gd+6j5Z1eQn1P/D3nReQqGPpJYfGfxG6NhpzFkwXT5cEczUNfTg0S8jsk
	CUCBiToZjo7vD+xCDFXbD/bPlbP4UCotCyWEibA9nG6mjE+eyJ0Sq0gQhInkguDR1oMsuP3ziWX
	wggkjpsCSaT+r+Gfg1+Yp44Cbq535KGzXyTVn5Azl4lkxYYnfRfYuoYUqVUfubYfsYJdPn1E=
X-Received: by 2002:a05:622a:e702:b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55e98fcaa3dmr42495491cf.1.1796985534181;
        Fri, 11 Dec 2026 02:38:54 -0800 (PST)
X-Received: by 2002:a05:622a:e702:b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55e98fcaa3dmr42495281cf.1.1796985533774;
        Fri, 11 Dec 2026 02:38:53 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aae9e9sm63896666b.57.2026.12.11.02.38.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:38:53 -0800 (PST)
Message-ID: <101fe98a-c1fd-4b58-a3aa-3f5a7eed3306@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:38:50 +0100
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
Subject: Re: [PATCH] thermal: qcom: lmh: Remove the IRQ domain on teardown
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>, amitk@kernel.org
Cc: thara.gopinath@gmail.com, rafael@kernel.org, daniel.lezcano@kernel.org,
        rui.zhang@intel.com, lukasz.luba@arm.com, linux-pm@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261211092010.1139446-1-202300460064@mail.sdu.edu.cn>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211092010.1139446-1-202300460064@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfXyS3xDjYDBV5k
 xT3oYOaGESukZi+5TaiwetX3ii8l/CkxgaTEpoCeIfHTRM8CMPrPpjcm2R2uT9q7ajX4MmJMw3h
 xB4AVNEhLkuDiWCHN485TjGXSDxrIxI=
X-Proofpoint-GUID: NcWH3GO-1hTwJdVENmggxewAvuZWVtMa
X-Proofpoint-ORIG-GUID: NcWH3GO-1hTwJdVENmggxewAvuZWVtMa
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bd2bf cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=AeF1tYT3GGSeK1XXhyEA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfX9L1zJVo2c49l
 cq5NK3OGQZr4Gcjw1UV1ukRZxYJ0Dh1HSNJ10udfviYdkhK+ZVk1Q6oFpBR+/9+OSkhJy102nmX
 NDQzUGPjWa1PMea5yDBgXIDNLePTWdzGhr6BhkrRM2sKV15dR7du86GB0uB6nrB+fXp2Oajd9AM
 XSODnbX1Repl4+Nn3m2bZ8xESnM1lXfyh8Cglb+EiXsaAN20O4ciKqtIqT4g39syQVl8bD/3/WM
 k0GWJ1qP260EvGN7/2hOKQ52o/xvAq/gzQBD4Xppr0kYNWK5k+HxWbfF16233ea3LZj4EQHrcpo
 zM3KFsi+LD7iKKnMSvhYJRb36BgOESuBEGFPJ5EfCq3YH+6HEFsijOwP9XHexNE0fTKfO4Gl8bY
 oc1Wqmtlw85j6AGI5fjbyQKmnppbMWZrgIVNjfSWlbNCoF5FkRmeONIOSyxFtf/TvZXZ5EivEHz
 OVTNFKQ/VhywPwg6H6A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110042

On 12/11/26 10:20 AM, Tian Xuechen wrote:
> The LMh IRQ domain keeps a pointer to the device state after unbind.
> Register its cleanup before requesting the interrupt so the handler
> is released first.
> 
> We found this issue with a static analyzer we are developing to track
> memory objects that escape to kernel frameworks.
> 
> Fixes: 53bca371cdf7 ("thermal/drivers/qcom: Add support for LMh driver")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> ---

Can we use devm_irq_domain_create_linear() instead?

Konrad
