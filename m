Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595081;
	b=LJuJ3Oi6+kjklhIVr0XHPmNNTJCkuRypJkToRK/EzMni+5nQ79wUP7WRBnTZwr3kZMfH
	 oYmLdMYmO8UAH+EyblnDZDPyLMvczArh4+Vp8WSK8RZ2G85dJIEhV/89RfHP8jZ5/mY2t
	 UU+ZBjcRTI1Uzjg48u49UrrUrZZ/AJtpDX0Cc8TPwghKKKBSJTos4nKBRu0yRBqwrKc3Z
	 vXihXSwHa8JR5y3bidfmWNj0hZUWMbGOCPiPTqttEizMTCje+AX3UV3vqZ/x0bVgq67J+
	 TZgiO0JORY1ZWlGgIYBz/w/T9tj6kO7JuTE1YTXq1l2ZkJsF0RHtZklKHmHpkFUnyoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595081;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HOT16iJZPig4be6FfIRu+jxi1ZOEWn7E+ZqG0shjJz8=;
	b=NPLoV5DC4qKZ78icm5hiy2C9Kghy0I50MrA1wInHZyITP1Vmna5yUbyysbO1MN4LAQUa
	 RFaxcSkMga5N5DDpX0fgkKosgkeIzGIHUDUZAhTM23S3gqNXXriSeZ+d0wWbU7e/9Tnj7
	 WwCFOC7QEUOALkTrlCbPDPFJ1vY9FIpnSZXg9g5VvlK7+fW9/ecginTb8YgVNec7+NzVz
	 egKIbDNbw62gTRTnvBdEJv3DBShxPcCSrmNBhqnTkUFnSkB3Ofg+xxSF54xT1ZK4c6V/B
	 W4bU6sjIrnKAWOFVPPA7H2Oega/wX0XW7hD2EnWpHsyaTxvAubGLz/4UzVwlM7ZylGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I5z9yqTf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S68ZhXyj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39DC6606A336
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:58:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39DC6606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I5z9yqTf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S68ZhXyj
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfdFi471305
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:58:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=HOT16iJZPig4be6FfIRu+jxi
	1ZOEWn7E+ZqG0shjJz8=; b=I5z9yqTfD1EfB/1imVAeEu4x8Gr/xmUEojGM7vh5
	RfNqqOfY0aeqek7av4cWHcXbW0hBlBKi5rVETNU/9pKsEdThC+4/QEfUBx9RR18H
	eltybPD7U00rp+nUKSdMwFSn+/1A4AH+Kauw5Fz6bxIo65hpMQxUvbG7hcNFXcD4
	aksRDUb43Ey5gOczS5IhPk2+f1g2HzaS7BYrAe+KzuJZE8f9EcyZOi03y/Gk5pHz
	oa+Ao4kHPJbM++FgBh/BDPY5c2ePdub+qkijD9wJe6/4UCij8+9l5smRMA7Fdzhk
	Jn7DOvLjG+xhrGl/HgUJH7rVkp03atMXlGZDD7GYuP/4VQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp9ttr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:58:00 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b075c37d7so445826885a.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:58:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797595079; x=1798199879; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HOT16iJZPig4be6FfIRu+jxi1ZOEWn7E+ZqG0shjJz8=;
        b=S68ZhXyj9W1ZPpoIlxK1tMfF4mbtcbcVsPgOW2Ng6jYdLYbyKi6nwGwWx1haAnFypf
         CYYiWrg9af/7kiAykGMMm2+Ni8ggOblGx9pmI7TVY1RTHtegEt7mQng7qANF3B/nPOVN
         7qI9z8Mme5+yqLu275OlJZC86dAfpZUFG5UeOuKheSsuSk4ZyurMQZDP+S++z4O9BCJ2
         BxWCgC3klPO9IVLswPbZiZZWOYZRp806HMafHQ6ckOKGWG27oGkng53j4cQ7jHk0n5TL
         AUZ+oX8YzI6aPCmBpuETJFj3eXN1NxipJOibcagd1i7IOyXC/4Lyhxr2GUa6prcErwr+
         R2Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595079; x=1798199879;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HOT16iJZPig4be6FfIRu+jxi1ZOEWn7E+ZqG0shjJz8=;
        b=PCal8Ge9rPPSNb6MSGLB/Hh0tyTVXqBZP9AjrjKUX8lV3Y5zn5Hb8e82BlSdC/Gf/H
         z8tWp1t3Lq0Iyi7WZw164NCh1ZDzNtLf3POitm8vmIA7AXpPptVvPRGlnVENLdiZYZaF
         4yNEG+mYTheiWPefxufAevG4fAQlhHPxhp7bBt2S6bnCzPj0M/K9AM6teTfKHh/wq2Vc
         XCFtB88kyXf1T0e5ds76IvRuFt6KmTfLeebG3na95vMJ7tLuG6xXBHJHSYIwU9FT4rKG
         JW+6FUsNNZ1fg3qwUkwRB5QrD9QiG2771+3HeIwSkwypFrqNg3UIF8Hj/h/GbeujCBXw
         ULRw==
X-Forwarded-Encrypted: i=1; AL+hErGcFAiUQMnLfwHf+3K6dmGRQrQm3J3Al2XNtnRbFkEKjZSwDK+4WUv0JFQlQEXvvuR73eV/TqcMCCYhmNEQ@vger.kernel.org
X-Gm-Message-State: AB4q+uEWHE12f/BIYH+0xK0i4llRYHB+pTytpj3w9gYAIyiuI8zmVMTP
	+4Lr7sgHmfaXumvCZ4CovE9vme8VO29Zk1839ZMT/ocuN8XVKMXvoyIICVkjpkG6yWFAkZPzDCq
	6JE/VZ1eJI9OD163n/Fu9H3R20RZ48i/+O9oz9hRCj8GioaxF5Dj5tezgjhi2aeMuoTeA
X-Gm-Gg: AZFdTZcLCKM0kLLeWYzjyi035NnxLF82S+MDaAda2oz4r1sx5vMR9TdQ+jnwhgcB20o
	S/+nUpptP7nZdseeuw0QCWvkhGd620uE3mhpUCEZi2E47CJmrzzJLY9mkgdC0G09UWlPLVMyqUX
	79Gw7bKjruSVF6m4UeUFxk9RBvMXyF9LoamPIcsFFwzLYYRUIq7UFrN2fKD69RwduIv8uXu5KRV
	OX6Uh+A1xoCdSYwMOutbuWQ7s3aA6nTKzLCgbG8WIfm2mfqUja9hoO7hSsZ4x7lEKHY3X+izgxA
	rcElX3Df/QR6L7W47MemhjmNz0cTfusvRq24/gu8wRhnXEZbV8OdZZgRqS7EfOBCAA227O76rSD
	YsE6vP7qq5c+zLlMlKU4k0S/q5jvXVsSY0eoHC9paJVNr/rR5kZeQMlz0RrstShZmgF/89z8kFr
	MU0B6n+C6ddbIRuu+XlqWab/y9n34CgSZ8MpxjkZlhReyd4K9Jn9XyHvqgGnJ5MGd1hn4KiPgM
X-Received: by 2002:a05:620a:40c6:b0:94a:7cd6:a0cf with SMTP id af79cd13be357-94f1346392bmr953038785a.81.1797595079426;
        Fri, 18 Dec 2026 03:57:59 -0800 (PST)
X-Received: by 2002:a05:620a:40c6:b0:94a:7cd6:a0cf with SMTP id af79cd13be357-94f1346392bmr953034985a.81.1797595078854;
        Fri, 18 Dec 2026 03:57:58 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043e122sm2396755e87.76.2026.12.18.03.57.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:57:57 -0800 (PST)
Date: Fri, 18 Dec 2026 13:57:55 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Robert Ijtsma <robertijtsma@gmail.com>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 00/11] media: iris: add SC7180 support
Message-ID: <p55h6upgk5v7sxsjhvpfbvhju6ypzjbfibd4anhndhi3geujer@5u4lwxkp4ok6>
References: <20261218-iris-sc7180-v1-0-2600d5dd35b2@oss.qualcomm.com>
 <d7945d4c-650f-4e99-bd18-86f0dc7b3fe7@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d7945d4c-650f-4e99-bd18-86f0dc7b3fe7@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfXz4QvhUOIkV3e
 VuVltqqPyY0CXCM4L1b5F8q/JzqlIva+sH3dGZDKQDmgZwgZlEi0MMlCYGr/Hph5RsSLOD0d/zT
 3aJG/bmkhIzIebcneIRBiVnpqrHSCAs=
X-Proofpoint-GUID: RCNelXPS15KfarQGZoz6vz3anfyIgeyW
X-Proofpoint-ORIG-GUID: RCNelXPS15KfarQGZoz6vz3anfyIgeyW
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b251fc8 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=kpI_bFNhS16sppGhzYoA:9
 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX3wGXQjTXwXiA
 cnmG41ZR58kgsCG9YUrlEn+45PGwe9zQAaczinORJplYzcfSvO/mU4ZtcBmv5n/ijzxU4Dh+oK0
 Z7k2QyLtV/nm9C/BgHnKWS7ZNUSkzgqZaNvm4Ol0/jJ/jfeLFVnwCMuEGp5dxdOlpuXHgS1FghF
 xldOqJZ2MQRdp7MujsEjNPxV7ZVEwqPCwYalKrth0pyFpX2Gc1Ir55tomjlPHeJBtkD5vqxP7ij
 fsJBBNrgMLispl7SXThbw+Zz7eFWaW0GWr/ORV16KHv2UrLumUKmCYJb5GSUO2zqdfuFAdVMCI3
 4jjFfp4XNM+T8PaZrfSLN9K22zmVc8VevYUn/2vi7ChwPgG8unnVNkGfBT8em97BylV9d7yLukl
 YSaR1ZWepn22aXDwazGJ54g87l3z6IseSI+KOlQM94cvtpqbXTdsbInPh2XM/OJqnqHfFacR32+
 2vWoAJZblGDYiY2Ciaw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047

On Fri, Dec 18, 2026 at 12:31:18PM +0100, Konrad Dybcio wrote:
> On 12/18/26 12:26 PM, Dmitry Baryshkov wrote:
> > The SC7180 (and QCS615, which uses it as a fallback) video core is an
> > AR50, so far handled by the venus driver. Add it to iris: VPU ops for
> > the AR50 register layout, platform data for the HFI 4xx firmware
> > (qcom/venus-5.4/venus.mbn), and booting that firmware without TrustZone,
> > which the trogdor Chromebooks need. Venus stops probing these devices
> > when iris is enabled.
> 
> [...]
> 
> > On SDM845 (RB3, with the DNM patches) the series was tested with both
> > the venus-5.2 firmware (VIDEO.VE.5.2-00023) and a venus-5.4 one
> > (VIDEO.VE.5.4-00064), which the RB3 boots fine. v4l2-compliance passes
> > on both the decoder and the encoder with either firmware:
> 
> If that's any useful, my sdm845 phone uses 5.2:
> 
> QC_IMAGE_VERSION_STRING=VIDEO.VE.5.2-00051-PROD-1

I think only 5.2 is officially supported on SDM845. Using 5.4 was more
of an experiment, mostly because it needs one more quirk
(HFI_PROPERTY_PARAM_VDEC_ENABLE_SUFFICIENT_SEQCHANGE_EVENT).

-- 
With best wishes
Dmitry
