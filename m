Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413461;
	b=bW07nma5LLqcIOR4s9ixPmv1yMOKufVS58BMANGpbFboXKwsDp8RAcSQJdatoN9yfOkN
	 8iVEOBeHOnp7SsBVz9gRA7/QG90X8IjSXrOkJ0eEHEl3Wdl02mTozeNSDrkalX363mSeQ
	 Dka7XMGIgq6XAPi/8ife5DhQB3FnJZe9aSCpJU80/Yfwqj+/IuLewsxnOQPvjwTtSO2TZ
	 zsvpuxHOva2yCM1Pvf1/ce07kdj1nKMkIiHtJeZTXS8v7sdGN/k6h8hm76vulijr59b6r
	 l+8dZ1JK4TC1R+WTeRgUTvVO+yLN4/wReOKb94XiAjpZ41yqlN165iK5ewj5Tg6VFig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413461;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kBYVr7sUeqKiWKaRUmPYRFpL0jSk5VPlhI+tDUqBXwA=;
	b=GKFKwYexXXBXDVGfAMoGUeyk6KLVArPO5snFem3R8LPjvhze6nNghWw0Vt+6GR+cCGeB
	 /okB0uGao6qNr7m+j1FVUrV3qto4Zdi0pyYU27pmo6HvI45SOIeU+d9tdmoS6ETxmM2oL
	 oydZWTMdu+FDcnJiD8LQpL/8yUdsTwpNjm0EL6d/xKvnNHoIzljT9XAcEBhaGtHphy2wv
	 6VZ7ktYYy00bSM1LU7L6VLsMsXR520FOJiLScJCCvQ53hh2oOrZFFrb/iSgFWUmeP3Y7g
	 OxkU+0LTtn6SVyxOmCBPHHBxKwgXyNu3KK9prcie0TwZFfJTjqbqDDMyIfKrtDAWWSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="mTfqVdl/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="g/eRkVVU";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0F33606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:31:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0F33606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mTfqVdl/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g/eRkVVU
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BD1X3806033
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:30:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kBYVr7sUeqKiWKaRUmPYRFpL0jSk5VPlhI+tDUqBXwA=; b=mTfqVdl/qn587lQq
	RPUnfLTvyQ1KpmDVKxu6L7USPwa/ybKGMT55IMmIqspTNqZl5mJrndPuQFxUkWvF
	fyHQbgf2qE3Mo+wDDogDsn+ZZjZ2NtADR707WxohRKtcqD/ekEuUQ6NvYjGqIiUr
	nF9Rm9DFaW2u5g2ppqORycAkZ1+mnrsQmw2CwEmDzcxZ8HHi6EXGpXwXqZrHRMGC
	E60OCVUhPwwl0wlTlEJThI82P/lgtqyQmaxJkchzvFNVS2Ll/upouObBamOrboSG
	FMnmBTZygj+lIjsXrUFoEOe/2LO3sc5iYya6K5IAStlBeEmZQQ6NU+7vFgFj2P+m
	O5uVag==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs1t94-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:30:37 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-550b1b21674so2990571cf.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 01:30:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797413437; x=1798018237; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kBYVr7sUeqKiWKaRUmPYRFpL0jSk5VPlhI+tDUqBXwA=;
        b=g/eRkVVU8xrml2U2JNHUdmdrb46kz7haiR285yzP1U+KlKRbhhhPE1G/zUOk4dIkDX
         0ISjunp0bs11JHE6MnuBpocDz+Hs2lE9wqeTXcf00yXRZ/61HQg4rLmnF1RutMFzx2y7
         RoPJjcoyRyPh3xI3Q8CpFJjgcCJT76DGFOyOjbNrOhkk1vxfrIBIJ5r+MMNjhlNKnLMD
         s6e74rCH4rbOej/Ru6l9jkpdmJ7oYvQBeoEZPFpxSTpkKlaXtArnQjJJagNftvpVsPKi
         qzzvkzIv5C8lyzJ7YXrSeeDIscuP+w1QIOEO5Gxm+WD+o53sex7x46Q87106+SRNf4GF
         AsEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413437; x=1798018237;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kBYVr7sUeqKiWKaRUmPYRFpL0jSk5VPlhI+tDUqBXwA=;
        b=xbE2GWDN3VflZA9okGpjLrhi8aZG+aQ2JdISREIZYS0Vg3BZKzBcFuplNHBckuzwNE
         cxUg1KJgRMBkDafrgGtW0mOmjU+2+6xNs4mISqmU/YgCjbxW6eG0TSONySoJfemI4O0F
         ljcIoC+0rcfIv9Efs6pYBdXa7vTUfF3KdlU58OsjatQBE6WsrGOtbMpZI8dWgDMdO2N4
         puQBKQcNBvlUUx4JczMuNgN/oDT/4mLssw/ARO3z4NIAYH/5RlWaYgr4/RdMSYxE6geL
         SBqA2RRb7qBmaDVVbGiJ1oe82lolB/SnKDWE/nPeFjv5MNGk2ftsAlOhK0SgcxSbmP+J
         m8oA==
X-Gm-Message-State: AB4q+uEwRZwY6yOoiZOUCZMtWHRBIbnIjp9fPtDzTb0wYoOVtoYpyKBd
	nqW+dIxhCwtJAcyWQldluY+qHZzYDbi1LFzz2eG8hsdxLByZ16HmwJaZWSPKuqIufVO/rTBLRzP
	Nm035618/4guub0ZbCSotB9Ep58HY8+e+5LjJCq0mgB97cG2groC4nnCNXxQrL8N5bh5n
X-Gm-Gg: AZFdTZcWrkwXDgMY062TURihtZrssKSrX8tEYce41xBHyNKPtLXXkzGXgNlSyQoHDhH
	BSDNxqrNDdjuJF7uZO9EbjigDLnI971ldHA2W7GKaMo1OFFflgeV9nM633XDtphNmuc0SaeFgkv
	rkoNyEctiJVxkg2XADKG3eT8NdYC2mwf0u1EFRo/P257gssnzFLPe2CNc8K+MqORe2m9hTFlTIf
	cihLA27CFe6mjdTVShSY3Cy1MAhY/206mHqnPRcGfyg7FXPi2taViXKfnjHPAiWVkftX9fK1cS8
	WJ4A/r5OEHLGmrUkhwqOwMXXaeyBlbXhfHq73PMQAyK85WzsKHqGukTuXMpCdLr/N1xgMO39Lav
	C68eStBZ0AdowGHhMky5WMyS7SefclY9oOEeZ0hiT8t9MOa3yqA02M2DJHw72RKIkC2WO7fkxlz
	iLEyfL+g==
X-Received: by 2002:a05:622a:6f03:20b0:560:369c:1a62 with SMTP id d75a77b69052e-5603dcd7f59mr35465691cf.1.1797413436589;
        Wed, 16 Dec 2026 01:30:36 -0800 (PST)
X-Received: by 2002:a05:622a:6f03:20b0:560:369c:1a62 with SMTP id d75a77b69052e-5603dcd7f59mr35465001cf.1.1797413435810;
        Wed, 16 Dec 2026 01:30:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f17920sm60826566b.84.2026.12.16.01.30.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:30:34 -0800 (PST)
Message-ID: <6cf497ea-11ad-4c9e-93cc-c8971033545a@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:30:32 +0100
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
Subject: Re: [PATCH v3 07/18] phy: qcom-ipq806x-usb: fix the PHY_PARAM_CTRL1
 field masks
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
 <20261216-msm8974-usb3-v3-7-22f424155c58@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-7-22f424155c58@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b225a3d cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=p8nYo3Dtr568GL8E-tQA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: 5OkQ7Q5G4ZEGc2JfsoWaaWr1T0jo1QUt
X-Proofpoint-GUID: 5OkQ7Q5G4ZEGc2JfsoWaaWr1T0jo1QUt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfX6OzAtpIufdsW
 J5QU7dFIJ6BlYiy/0lET7nQwDj1WWN/7z/auO3/SP2yWpvgdjZphtCt8Sjl8z28o38rjYgkQO2f
 KmpqjrsCwja/5KwTaNTKBrSJNDSqCJI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfXzCcLxyeWVI8N
 uWLVjSKZEONj1NobvJiF4V9o01u/EWFRfJQg80Bdj/Nlv2ix9cvx3hS/Te/KMjryqglH541vMu1
 f06eGxplEsgi7bWI2VMabtN86rHK4wSl0swedGkGIyrRRcwoFb/R7bwKHIttU98NMoWzchaKscH
 mn1pufF8+myoZy+hnhHIGcGgVLlZmPXxMqRxsG5DoKR37ebTE7BjyTP/MR3a5Xy9rzWGAevuqk+
 +cq1LF1p+IK5gfit/pAvM9ypGI3UARvVgsrIqbltX9Ev8kJ9a9s71roOrjIpWjRwRzaDBmKkyPL
 TP7cqf9D/2VCCDinorRbGrEFYs9P+vwxICqiRgSOJjgBvZFYcQkRAi82RIJtJfD8oft2IVAxDho
 2QI5IAGhSk4RrkJ6oo1UZAF2rwIDtUEZX+hH/dh9/9b9sT6rJ1s9qiUDeqv9NHWzN7T+QM2zv9w
 OAz1HzbY7pe6zb68qMQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160037

On 12/16/26 1:26 AM, Dmitry Baryshkov wrote:
> Each of the PHY_PARAM_CTRL1 field masks extends one bit below its
> documented field: TX_FULL_SWING [26:20] is coded as GENMASK(26, 19),
> TX_DEEMPH_6DB [19:14] as GENMASK(19, 13), TX_DEEMPH_3_5DB [13:8] as
> GENMASK(13, 7) and the [7:3] field as GENMASK(7, 2). Since the switch
> to FIELD_PREP() every value lands one bit below its field and corrupts
> its neighbour, so the masked write-readback in the SS PHY init reports
> 'write: ... to QSCRATCH: 4 FAILED'. The readback check is also handed
> the whole register value instead of the masked fields, so any bit set
> outside the mask fails it too.
> 
> The field at [7:3] is LOS_LEVEL rather than LOS_BIAS, which sits at
> [2:0]. Align the masks with the documented field positions, rename the
> LOS field, and pass only the field values to the write-readback.
> 
> Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
> Fixes: 260f99591c8c ("drivers: phy: qcom: ipq806x-usb: convert to BITFIELD macro")
> Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
