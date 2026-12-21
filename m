Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848294;
	b=3XcAkmh8bazTIvpcTtTvwW/vi8fRKinl78IaMgpuMQAdwFDa2J+9H9SSJiKxfOUgWA40
	 rh0Zrs8/mo98iQJhR411Bc8NNCCIXmYwFDcfAek6LCmArTmFfHiy413LAvbADTMyp7r3G
	 s7eETNMNwpUqnbgA0NCFl254wKCy/b4Ww38cXbpK/lUNqKk66zErhOtI3hLqaAaOj3Q/t
	 BJXzqfq1UvvpgootnZk1yPJ+ahxst0uDmAEXv0vuewEc19AD12sruRvxvGUBE06/Uz3rm
	 RT00JgKguEIR7SSWa2SpVXAHuQIUC3NJn4Mnm75EjOozelRnQGjq75ujOtHwRRFyGVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848294;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tU+qpIEmdthNP4ExBVx/B6h0PJ0QkGCGVBCAQQRXLkw=;
	b=RHQEdHK4R330Jxp0QVLn0jlWZ/CzMyZ6JYeUGq2TroC8OqcC6pan8Ox5oRKvcp/ScuwD
	 j9+4tb3SsumGFbhKvaSAFWzHt6Z2548jVpD6XDpMjB0/sb+zYrhf01B/O6x6R7liB5CPJ
	 8IFvgGEc2dE/m1lB9BI4KrCSeYRnk40dFBStWOQhrrxJhzyLTcGlEJwYJ3eUVpx0hz8Wz
	 tdeaPf5zdKYVthmtrwkaXfwypo+8J9tXScufey5+idhe/VUdofyyulKpyEbm/LvlPg7EF
	 yxzyhJUNi/LBDSURvODz3aDsg/FSTq62PhTY2JTN3TVtCwxHYl0SYPD4+htrwFNvbyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kfVb43tW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a7nGVQkb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7610A606A332
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 10:18:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7610A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kfVb43tW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a7nGVQkb
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9nbog178579
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 10:18:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tU+qpIEmdthNP4ExBVx/B6h0PJ0QkGCGVBCAQQRXLkw=; b=kfVb43tW6/41qmHU
	J73xYrlou8np01sAmG8/gpgBmwlopO+OPIe39VkBvA/xZbjDeJHj0OuDNocrRu1d
	9tDSKqI+wINOC/LrZy15qH3Z7ks50n6uMt3J9H/88aYACcG+7h5jG+r31fH0ViKL
	XgJw7d71J6zQcasIAspkBToZ6nN4Z7mrPbkFuqwvhs9yz9ZpK2qPxoMYN33ByrwW
	NXdyr1P/9ZcvOS91i8OX3W9dm68AGpIuL7iOMjCLtN7ZgboN9GTfHteMZgQ3qPv2
	T9muWSmgEmYxVQmPpsX5DQ3EndMSo+c8RLB4lqu3ljwPnp1HuAMtSCmUjOPxcL/k
	7dNneg==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpyuj0m5y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 10:18:13 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9241fd76469so2817656d6.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 02:18:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797848292; x=1798453092; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tU+qpIEmdthNP4ExBVx/B6h0PJ0QkGCGVBCAQQRXLkw=;
        b=a7nGVQkbN2c6Pi+C2G70wp6Op6RAj9QkUC+gV35OxA8MB3EW2SB0GLBIGSkH2YvZA/
         EnF1L6AWHldQkDwgReHUhXWeAl2b8awDo3ctrHV8NYTjNUpCQEhhOShvyN4quxHZDsra
         kSqQcLYgzmg034+0hs/5IyRi8KXiJFK55deQu1kKkmemriBT5e2L7u8L19zKwhzhGKN6
         LPPvMtO3AkYe+ZlpU2G751zvTtvd7dZwWoLAG3d5sFS+AOOZWtNyrX+JEegf2ZfXrWoX
         rf17Odiu8K+cTIeraUmXOd+IC8iqElGafyIk6fr8g7G9AkFxtwG4XrPI9gOyFiAbq2GX
         oAUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848292; x=1798453092;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tU+qpIEmdthNP4ExBVx/B6h0PJ0QkGCGVBCAQQRXLkw=;
        b=pQQaWHPMIZc9mxkxpidaFWjddJB7TD8QWgyVD9bUZ0ZjK2moJBA1ox8op8u2i3t2/n
         IuI9um2xZJADj9ZUv+/x1Ri0mtuRnDxVIAU/QSrlldFHE7NnUG6yg6OW1mD8RHpwpIMT
         y8bFNJvs/IV3iHgGTt2k+ClO0b2K0epANjFsov3FQ7yOjnzh9vAzeOsx0VxCk0mYO750
         +54keAPlo8sZNVNBMiNrxaErRaY25T6JpV/ynaklKGu2EAHQ+/uuPSgBA53YJ0J6JCrP
         nLkKnpzIfyGPtPs7nr/+bllUsYQvr9RBA9y33XjN8Vd5babekDz+Cba+vZRX+RkNRM22
         X+aw==
X-Forwarded-Encrypted: i=1; AL+hErHLuLYCcCl7pVWNUSMZAvq8d7OLZdf+P2s5w7xatDb3fMQMCsHPBh4kLWPY8BXcC6YqhKmsTmXn/Jc18AC/@vger.kernel.org
X-Gm-Message-State: AB4q+uFExR+IItnq4oAjhN1xRGcmMMe5wTAEE1oQmyjPNEIt58xU2zUv
	QSFLOFBOFqNfjW+dPenjKl0MOeAmJtnSH95ZIrD2sfvzOxoScKzTbLeUVLFfrxdv/hSGLZHMceX
	71Ev8gr11XtQ/vx1eGa7RTLbLdVTWehx6YrAzMZnMIfwZKMzJanWx0sopeT7l3TqIUTuBh52Aia
	e9
X-Gm-Gg: AZFdTZf9ZGZ48fCb4bV9gBhqygADenoeb13mdkWPYEogdiIO6qiLv+lSaWc2jl+0xm7
	LuCbWJIZT1a4ApyzfYVr5qt/kpWKqiO2rC1ngs9MNh5ilmetp6A6qJvfutlJC+P11AuMq7GlbEg
	35ysGHrVCwQRRYRBhaW3cNAP+u1kMKvH4tdFsHdx+NSK8Qoz3vybFcerQKrS5CZdVElWkXkmkO8
	E1QHWh7JHkIkQn6YqLTV4sJOsC8tInmFdKUCNB3p2UiB2vXtOt6WMzGNtZdWJQ59gqODCPytAQs
	3rxP6GWGx8OVmo3me17QqSh3JCfRxzdQHiV7HzpfxOGOdHVWa7aN4pvXdtLYdGZyyQCO5SdRyNs
	JcqV2ZGlYew+eueE58mWTsZSy9FcgWeBcu+EMq6BGz66AP38RsWEEbHtOfGHlVz9zbimrBLqO/L
	Eo8Gi4Lg==
X-Received: by 2002:a05:6214:8782:10b0:924:8583:b4c2 with SMTP id 6a1803df08f44-9248583b5d1mr63547016d6.5.1797848291844;
        Mon, 21 Dec 2026 02:18:11 -0800 (PST)
X-Received: by 2002:a05:6214:8782:10b0:924:8583:b4c2 with SMTP id 6a1803df08f44-9248583b5d1mr63546786d6.5.1797848291453;
        Mon, 21 Dec 2026 02:18:11 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb48fsm160179766b.16.2026.12.21.02.18.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 02:18:10 -0800 (PST)
Message-ID: <2dda39b4-5484-4208-a72c-c25059193b80@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:18:07 +0100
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: sdm630: Add the SLIMbus
 controller
To: Fabricio Akio <fabricioakio@gmail.com>,
        Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
        Martin Botka <martin.botka@somainline.org>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-sound@vger.kernel.org, devicetree@vger.kernel.org
References: <20261220-sdm630-slimbus-v2-0-66f04d7a98c5@gmail.com>
 <20261220-sdm630-slimbus-v2-2-66f04d7a98c5@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261220-sdm630-slimbus-v2-2-66f04d7a98c5@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=A4/5rKWG c=1 sm=1 tr=0 ts=6b28fce5 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=2ULS8RthMweg63cI0nQA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX1yKmXPBXfuxw
 +Uh3MjFX4vsAufhvXGXjUXP1KNPz/CcAAl5HUQUBGT9o2BbrGnXZCs+hpz7LTEWhNcNIsSjNjGC
 zdiYkxeppD751X97QQXAFiOpPWXOfPH7xBZlFU554YKh71PmwANLW1BRyOHktcqEtIQNBorOMGr
 2H3u38TSPUnt4L4hdiQOfMfdbFWQ+ZLcRwv+9MklRTMtjiPXNo3ZLV3IFiTbpH8Ie42qlJYz9uV
 EzGhmvwi/eznu0spIkkG9XK8pt3yeP7+IC3GSq2sgLYq0IMoY6X24E0g1eTVHU7IQ7WHRdiPQi1
 LNjQwXMhQgDvTs+D6biBQwubAUcOTyl0fK/xLeIXGxZ+LrRsLCOqraL6BfeC3rAX+FpFXTCwEgg
 oIrMo3nwgLD5vEQ0PCYauRVugtyILlEtmMhnUDIlfaW/IrOVwN2NS+TDrVxraWzsuTWukcZam2c
 K+/bG6VOdMekGCjnIJA==
X-Proofpoint-ORIG-GUID: KU8ucxUjFDRkSC7ssvoevphRXBipTUOo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX5fplaSXcGyqS
 zXgohblcILzm6S4nC4hKTR0B7jHIYzxwA26mIAxvMXJKERl47CV7vaiE0AgQ8I8ofI1ql5E0s+Q
 /XtH5sL28R5i/4OUAwg97nyhhgoi/J4=
X-Proofpoint-GUID: KU8ucxUjFDRkSC7ssvoevphRXBipTUOo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 adultscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210026

On 12/20/26 7:08 PM, Fabricio Akio wrote:
> Describe the SLIMbus controller of the audio subsystem, managed by the
> ADSP, and the BAM that carries its messages, both disabled.
> 
> Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
