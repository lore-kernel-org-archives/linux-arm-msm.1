Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413932;
	b=iaEq+xHOOB8EV4L16+n118xp9lQgjpdXUVw+1fckPqSjplqRfcTnchm0ikdG/iNsUsdg
	 n6VdhSOO/6wZ16QIn/ekNGEqQvERtH+C6jhL9w72211/pbzr7/2da+uEtcDeqMoV6/tHN
	 DiZl3fKhsMx4Y3XE4uUdFGi/mE7V9sMe7RDbgnm7dFoF1v2+lV4qKnCAwiHU37NH0CYJ2
	 cpPr53jar4A53nAROHXNQIM4eDN+dq1fWgn0c2szWMQyrMdpmk3SLh7J7AJfRJqLB+1q5
	 LIL0qo6tAb45lZ1PM5OlRhNXitNL6fR6dMPpkLE5OeyLrww1MWXE+iNFeiTm1bFylHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413932;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=g8aAfeiIlXJrqsVJ9H5ukBWkhixyqQncCvVwDjynelk=;
	b=DqlznNSZ7ABnrHmEAM6ShOjEwgCSDXdqmTmc6MWuQvhFWMFPjMjGms9crXYDOowE91zJ
	 7LHTQk8/ZC/wwMR7zxdr5IcniwWJT6QIlE3hQM0BVSL04m5AHBYQFkP0gflZ7bNmX1DPn
	 1FM5HKuspCyNkXytw8rTSaOIiGYNcszI+m6VFSjFThNoHO//pd0cXRoGUji4H/k8COedM
	 IV9YBwwvcC/a44wS14E0uVvVa+vZKNFCHlXu4MJH4RhzlLRSnoWa7Hapq7bW110vs0vS2
	 RjQ20nvbMeNb5nyA6D7Ag/awq0GZ6/Tbmb/gGVVtZRIHgZ+Y8J0mPUuEnnum7ddUBhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BA7Xs6T3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NLVlT55E;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A425606A320
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:38:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A425606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BA7Xs6T3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NLVlT55E
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8AwKh3435782
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:38:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	g8aAfeiIlXJrqsVJ9H5ukBWkhixyqQncCvVwDjynelk=; b=BA7Xs6T3UddVE/uh
	YGcwNt6t1splsfCQi1hwwCRzM2yDArGXbgBrSwpMQ7U7zUattLT2Lr3SGaSvKo0w
	QK8ztm7A70UPQFCqXcmwuemOZocpSxAbD6owL0ak/efdbppX4Y/RmVLZDZkOE4+0
	J8v1rFo3nYaVChUEQzZOId4OqIXZxB9WM8oJFH9EXqaCmQe5JI1/yNtNCfNLPB/H
	Jbx+QFl6FJcZlLpyjIC9uHJBa/7pU8XR54ta7yjo5Y87KTrXGv0KKrPUJy/KrXhM
	SOl/vfO054YgoXPMLCVNkd0888OJ6cpa0hs9SD7lfL+4x4ethO37vu+ceb5J/rzW
	eddh2w==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh1x2v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:38:51 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55ea8072fc6so1225761cf.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 01:38:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797413930; x=1798018730; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g8aAfeiIlXJrqsVJ9H5ukBWkhixyqQncCvVwDjynelk=;
        b=NLVlT55EsMmsMuvoldVBYdoGhs2h9xFTlTcf3LMtpsROIAKJXCzjOz5U+Gx9NIgelV
         M8dBY4JbZosT9DKVnCXwLJrReiNazTJQDptELUvJPkTkTnnHAf+FqPssZAnFYqv5pGW+
         rMQk3Tfpzz8WnmGX68z6OuhQICydngn6WaDcIkitZ2qjXWOlM69fFKOutfGCI39gMVqe
         D3Lp8aBISkzz+7IvHxzgS+gUvVnnygEDrODB/3dsmugd6f9Jo1u96qiTayzjwcIWquUR
         EU8VeRNM9YXcYu4Ah8gSfl06Gdm6zi77s+xuKevLThD/bNpk0bCPexxMw5NsS13N8WZd
         kMPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413930; x=1798018730;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g8aAfeiIlXJrqsVJ9H5ukBWkhixyqQncCvVwDjynelk=;
        b=jzhHxRX/qDKruI5wU6exed/nIsgqq6aSghY5OJR8XedQYt3lUv+NOpx5Thx4f/i0+G
         MdG1G23S+wB4lEXVH4vKtk8/I0Uys0uGuogMvFK+Vme0BOa8pTCiSh3zoVwwHvymZIby
         XHmACzl+Qwu6aqm+WLwHMWzcYgELjmqHaJYaQlL3WWMoq9cfvUXunngV5sctJxtCYNGm
         OgrECnvRI4nyJ3DSo5Ezaw9IDsVra14QD6TY8+jvRvOaBJwlQlbFCiF4vQ2ouoWz5WbG
         inxe0CDMzB0p9gupykE+j0dSqzusCs1XJdj5GU9H/ylFJYJAim+D+lD5zZY32PfuDl9Z
         2Brg==
X-Gm-Message-State: AB4q+uGAp0BQ/DHiqFSi/SDYUhE/DVVSGV1NzBK3j/JGQO1+WBu/DP90
	jRaTZQLxhkiJIhMqq5YP1t9zBmxdiq43DyhPY1cw+IQiUY8ZNArxUQAftmaF/rPmUQx8fE5XQc2
	+LcECBQqYVyAj6RoLfDFxRCggfGdTIhpFXS22+Qj1frMfhgFbSyTRQZwC0NJTp567MBVv
X-Gm-Gg: AZFdTZfhkXfuC2TNsGgoKLKWnV+1g8L8jt5+4dMewViteVZp86C4g8QGyB/fx1j7YYt
	q4/Hsh/eZdGGi56A38GL8i42zry78d6wcwk7Bzj9zbSVPZzagLEd+bshFtNYs2srC5IFKNq/YIZ
	LNTYX534GrOgSoXMdX+tTT0Oo6es/c3EZbcLbQZnc64/x1tO+cWnfjxpoFUR6wuWGeE2fEyJ2tt
	vOd+vcUCdLDbUAgzjDfo1rvlec0CrjewNAjcIIV8PVGnHjVQnFiK3czkCGG9rLfHRSPMmQeFKE4
	6A4i5QxTRKtpdLqZxb26hPIQEYV9Zm0/HUJX6COPW5hexoA2l4qQ544w1LD7NNN11Ell8+VyVoh
	sZTJNRFTpNyb7kJw1df4OSLqV2xbzZ9IBh+vkYgj+6t7G7aXUeRRqUm/uIwmq017FEhHRuEEFOq
	x8lE7+vQ==
X-Received: by 2002:a05:622a:8595:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5603dae6231mr41121361cf.0.1797413930312;
        Wed, 16 Dec 2026 01:38:50 -0800 (PST)
X-Received: by 2002:a05:622a:8595:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5603dae6231mr41121141cf.0.1797413929888;
        Wed, 16 Dec 2026 01:38:49 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf205sm61356366b.55.2026.12.16.01.38.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:38:49 -0800 (PST)
Message-ID: <ca701b98-be23-40fe-a9ae-0c99bf927561@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:38:45 +0100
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
Subject: Re: [PATCH v3 13/18] phy: qcom-ipq806x-usb: add MSM8974 HS PHY
 support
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
        devicetree@vger.kernel.org
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
 <20261216-msm8974-usb3-v3-13-22f424155c58@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-13-22f424155c58@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: hr6Fp_bzyE3U-RHhgegeunP9YhetEiGe
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b225c2b cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=1gjhk-CyetM8BLKiU90A:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: hr6Fp_bzyE3U-RHhgegeunP9YhetEiGe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfX8gPNWujS1qxp
 zF1vbPHD84Y/QI/xWiudewqLz2nyzA9rmcgvpIEBwAeeqg9+scff0mEkM6SxNXw7yTxoSSDIr+1
 jHJ8j2O6xFOuEIxfATZtzT6R0oDeYOA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfXzsR1bdoZyCkQ
 OZ4u+M04o4VEA6HCWX9+8t00QMcZLb4lCaJjyLxXGU53Y5wnVdskeY+nr2W3P/jCaZk5x6yOTkJ
 JNggEkJq0RLUyvaNBQ14GiAxNSItzXcMbazWpZ1d6ypJATe3EjQ2SEaWA2jQ1toYYJgT1knDKgV
 3bCy1K7K3klBSW+RFNc6ZzI/Rx1Sx/bi4CIBMTJ7FVb/erjn0OXRxBORMTQu5shFd1EIeGsdhPF
 iTNKxUkD79bu6QLQob5V8OmGI5q6m1TzWtHcpsF4c7S5tSS7aVX3BK6wk20gMpdB2WpfIp/3CJ5
 n9YPLFLWHpVA+0tEXM++D6YOe4sTNkcndnIW+MjFjLyqB3b3use+v9BUk77H6V1SJFIQnGpsBMx
 ICRARtopafmVfc7V0idd6FmTGvNmmcge7M8DoivPz4WzxnNmnHkf//BfnrvuFLLCdrXxt6t4tPE
 vOz1K7zu5pFmt+OLg+w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160038

On 12/16/26 1:26 AM, Dmitry Baryshkov wrote:
> The MSM8974 DWC3 wrapper embeds the same generation of QSCRATCH
> controlled Synopsys 28nm HS PHY as IPQ806x, but the driver only knows
> the IPQ806x variants, so on MSM8974 the controller runs on whatever
> PHY state the bootloader left behind.
> 
> Add the qcom,msm8974-usb-phy-hs compatible with its own init sequence,
> following the vendor kernel. Unlike the IPQ806x one, it must not
> overwrite the whole PHY_CTRL register, as the power-on values of the
> reference frequency selection straps have to be preserved. Only enable
> the UTMI clock, release the active-low DP/DM MPM clamp, signal VBUS
> valid towards the link and disable retention, then program the
> SoC-specific PHY tuning parameters.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
