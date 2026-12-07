Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638482;
	b=RDGEBGcbNv1HGsOzS+T8ta540xpDHKgytRuHIpV0t8Bg9HNcAxBuxiePLXmcOBhp9y3B
	 oiXFXWBb0cXt6DPdzx3j7pX17vVuwwmFvfdihv51aptCJY+ANHUZg1Kb+W9Mjsbx8rCNS
	 cj4MVBPbZRkkiZw2h+OPOE0hUhS7C2RorQAgcUMmlqscjJlEEEjYG4Hz1L3/YSzeNC9SW
	 d0mVNI3cWNXLRXFuU3TTDwrrV5IxixjTgbnp+HVEp07JY4ogoIfr0da07nxqRqZFxAG+B
	 pHHAovqs0ElOwowRjmvF6pI2xpLny+zb+7fJyAwPxw+w5ehS9+GqBBcme9PIjRZct3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638482;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lQqzcD7GRlcdH3Ga15mdW9HWJHWVNEoVblyOPfedvVQ=;
	b=0uD+wXbhQaVQ2D8CYpGvGwGM0JBY1ACFAVRfO0gpjFVc/5bPQj/N54TEzQufvF8+Qfz5
	 BCOQaGNatCC6TC22ynmKysdqBUdkNj7pHO10ZHx7cQTdr98T5kd7lqeeyWiNxaFz4duhk
	 NBfRbNraY59lVTsyyM1Wp2258UtJ0owbTxIMQDbsFGE4GKM58+1d3+9aeOkGOm0QC7Vs6
	 sAzYUNfZp9Gb0WsLY6//iDDH/+2P+fgD2gE/l6gVCHq63ObxoIRNiQfXhlFNtOGoTiY4q
	 h34/gWex2acQsaWl1Ja9XgZIf5qJQbaek045JxCUkG/r8VDyOtqrQ1wqX2WgQjFD+0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WaguVyIJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PHY4iMI7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C3E606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 10:14:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64C3E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WaguVyIJ;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PHY4iMI7
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7A4PDk1477922
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 10:14:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lQqzcD7GRlcdH3Ga15mdW9HWJHWVNEoVblyOPfedvVQ=; b=WaguVyIJT+zsKB0+
	GQdDNtwl150fJ4l29jojJ4x6c754cyEa+2JgKIMWXvB5iigz+LxAtoXvH+lAgBRN
	49y40Ljyl80U/fxF5u8zuvHm9nWqjgfu1M915xOY85J+HrZ/npy4Oxb7TA8BJ5TQ
	Wl58RpBJxQb9P2kYSjLYO9QwWzYKGsi7UfdrS7JJY6ygJmb5aG72VbXUkejQK5Kj
	qWJa44c8ig4hQUoAlvPQCo+7PWFbLcOn0ZrUwy91SdZWyG528o3w28IdNixWh6Gd
	pHX6pMVr/RRT24TVsynFllF84/ifUHhehSaLbLuYg1i1uQHeiTB9MuJPXrju1UyL
	bz0+MQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqsg1da-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 10:14:41 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-530cd3dff25so5070081cf.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 02:14:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796638480; x=1797243280; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lQqzcD7GRlcdH3Ga15mdW9HWJHWVNEoVblyOPfedvVQ=;
        b=PHY4iMI7rSy1ozEG4/z+w46sARifDJE0W79wXJC308XbPJbxHcMoJYLBHIFqok8z+y
         FYPicu7F3FtlkM7zaHIlosI39z5V0hUMKnvK4EJnTZk70YO/GlX26P1kgjatG3UNZPNH
         bkKX1mGygprgQi2jHptUV9P01QpQn32DVCmAlUWj3ITyGAtRDsROw8ny1WdLlNorF4qV
         NW0ZjDBsSdo29mBaFhsOI1AYj68s0pI7hHyU+QWUIm7MNHdz6C+Pax4OXfzdxXLoWs6I
         ayQ5O4cZ4v/9SIm3u2fgyvvjMQ5X1BtRqtpCorr88PvXREzRnZJ2FkY5XH4z8C2CqbfL
         76dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796638481; x=1797243281;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lQqzcD7GRlcdH3Ga15mdW9HWJHWVNEoVblyOPfedvVQ=;
        b=ZH0Lqh6i2QB0tA99193eQZQNWjWTbF8odCBb9pCvOlc4boRBE0T14kdL6j0qQnmWnn
         9kM1D33tRsJQLmZ0jQ7HLr3qvV5iY0hvVqpdFHyoe7trITRbB5BVA53vA2iD8biyxuJO
         GIWKTHPZhVx5mpde9A35Cz+W4KnTUGAyh3VcQAdw+TcgGooAFbhZaBkLZelR78rYpog4
         bjKMM1mLYwbdDcf5pGAOib4eV/RzowoC92Y+rPTLt5yhO6mqWSw0kCgqmwcfjIKSU+ic
         26mIo5J0gwQhSGD7+OgNzsUbikz7bsBApbF6pgQBvtv2J9GPe0ryNAxbh3eLXfuLOzfq
         gk1Q==
X-Forwarded-Encrypted: i=1; AL+hErGIy7gZ+kTSiASwIalsZ1FA/il2nDbxb+46bqQDNJ8brx82et9Q524cMhpkfgeFhRYWPNhsP42eLQSvElzj@vger.kernel.org
X-Gm-Message-State: APuU4Z8eztbH60nB5Oa57L7/gqkVcpzMgXrrnijO1iTOab/4J6nB/GhA
	8dPuO98ghzXxU+IusnZwgnW7H7NlqXEw+CU0qW5jOWXWrHRhJvpOB0kgpmUyK7zTlvirEwqicfY
	gql0vz8m6lc94yCISNZD2P3iD2hWY/dW2qGzD2uPRxlQVMKEBceIQEazoPFHO2wRjJyuY
X-Gm-Gg: AZFdTZcupyPrqEwhr3Rqek2RZEK8qlUQ97RkAWqmNVgQJ0nHL7Riz689vCLjVsoGw/P
	jKZTMUaFOahI4s8utJfHiX8L3wJUvALyHsbqQtUThzSO5dYEXl32Gdcg7i8921OepHpC/zCKyBt
	hV6UG8MhR7q7KyfIDlsN8SfZbpU9oM1oh2kK/SnqjIFy7RIZz0fhG1jsgc4xEc0Ch18Uh7XNRy3
	1kL9FvOnxjm5z31mLWyNUB4eFbin+MmK2YY9/nt5Q7+0+7rbt0ChdHlDbSwC1I8NAfUnbHVDYYc
	8xPGJEXCc6eI+8NAgXjkK9yuVd3O4aOWUkCGMMF3kTIVyY1fPeqj5UjzCfFuuIHps4+ls40XC1Y
	PjcTMd7hiFCFLok3cePAldOXPXf8TVq8hRb0mrbYPtxGuIE19z5wkybudqHzyDbxFkeMXBw==
X-Received: by 2002:ac8:6891:0:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e460abd90mr112507761cf.3.1796638480580;
        Mon, 07 Dec 2026 02:14:40 -0800 (PST)
X-Received: by 2002:ac8:6891:0:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e460abd90mr112507461cf.3.1796638479912;
        Mon, 07 Dec 2026 02:14:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b64dfe3sm410480966b.84.2026.12.07.02.14.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:14:39 -0800 (PST)
Message-ID: <b5afb78d-3b17-4cbc-887f-1cb85726885b@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:14:37 +0100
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
Subject: Re: [PATCH] pinctrl: qcom: sm8750: add the I2C strong pull-up bit
To: yzddmr6@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>
Cc: Melody Olvera <melody.olvera@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski
 <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261205-upstream3-pinctrl-sm8750-i2c-pull-v1-1-38077e9a2d42@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205-upstream3-pinctrl-sm8750-i2c-pull-v1-1-38077e9a2d42@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfX0gOGLYG7tuNV
 J/baiq/A/jK4BRS0PGgGBd5A3MovM5svE7EfO28OOOMaMcDEKCUpxfd+/LYvcoVgHRhm9Evhn4t
 Okw/Vqk2/hxAfbKQtBlkXxtUIwyjepI=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b168711 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=6iOp1MbQIkTC1Dj65WIA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: Aj9GCDDiwJqqv8GzEtLkaD6LiQY7To65
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfXw4oOEvsl+BSh
 OhEoEP7qmReXGXTnB9cWTStXEKyxOVW7R61aRDM+2SJz1/DFJIvMq2J5U/zxamj3SrRw4Pe4282
 oQX0+W0XV222ne/uW6Tt77jcMIxuD3lhDdjQdVcVH+yjICXLlRszCJHr4VWXL08ct0lhVPWDfTr
 fLNCjdejyJ2tfFzPrfx14SqnU57A+uRnptU0ttk6AcOrbP8q6T4sCtXkr1g5eVNegB1jZetqgBB
 KCg3a9cruWjDTkxsD3r7AK1gAgmLLK0osg/DW0ZfvPvPFzXok6TtlcDbJf9942MYe5TDJNmgrd8
 hOALHB9FGGee2oSmiS6VuUZW16rnhQrUFpatbulXIcjXatUUe9Z99DDxsWm707VudMiLA7kRp/M
 tLCM0/JvdOCiyUbUIyOnzJyEkPxFboLtbbnqov3q10S6CttgJAjJL8+bEY4/mQG8cATq+zgL2O5
 Zm8s78OhviKZzaIChNA==
X-Proofpoint-GUID: Aj9GCDDiwJqqv8GzEtLkaD6LiQY7To65
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070029

On 12/5/26 11:56 AM, Zhendong Liu via B4 Relay wrote:
> From: Zhendong Liu <yzddmr6@gmail.com>
> 
> The SM8750 TLMM has the I2C strong pull-up control in bit 13 of the pin
> config register, like SM8550, SM8650, X1E80100, Milos and Kaanapali,
> but the driver does not describe it, so "bias-pull-up = <2200>" silently
> falls back to the normal pull-up. sm8750-mtp.dts already asks for it on
> the QUP1 SE3 pins (gpio44/45).
> 
> The downstream SM8750 kernel writes the same bit for its "qcom,i2c_pull"
> pin property, and sets it on the SDA/SCL pins of the I2C-capable serial
> engines, gpio44/45 included.
> 
> With the bit described, a plain "bias-pull-up" also clears bit 13
> instead of leaving it as the boot firmware set it, as on the SoCs above.
> 
> Tested on a Xiaomi Pad 8 Pro with "bias-pull-up = <2200>" on gpio0/1
> (QUP2 SE0): pinconf-groups reads back "input bias pull up (2200 ohms)",
> so the bit is implemented and holds its value, and the devices on that
> bus and on two other buses set up the same way work. The electrical
> effect of the bit was not measured.
> 
> The missing field was found with the help of an AI coding assistant.
> 
> Fixes: afe9803e3b82 ("pinctrl: qcom: Add sm8750 pinctrl driver")
> Signed-off-by: Zhendong Liu <yzddmr6@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
