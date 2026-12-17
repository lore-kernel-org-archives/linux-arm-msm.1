Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515175;
	b=es0/xCW4vAYgicOy+Ue/LR0kyT+dXTkWhO2BlUCxcA857opV0V76ew/wv3te19hQRdAt
	 40Dlm65qp615TBgYc7L1LqJu879YlGtGdN7PvNJLt2KfNMBP/kdyNpeqc5kQdluCKt4I1
	 Nwyjht88UkCBLrPdbAAKuIP1Lx4NXHyobJmiRC1Bhwk6DTcXTBuqXF3AGmQvovovcdY0f
	 0IdkKTM15l8XCoKjvEI5Jq8ainXV7bsPUCDuDHuaahYzuu7LEqyIfFNoBnu6utLptX0Gm
	 ZLFormNjmQGCIGxIcRhddAvz4Vl71ZYB3tWjiQR+tjeJVu/v1mICmd5ieb+o/TjdBtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515175;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=J7AbIdEfh/OW1tLa30hB3V6aWPHXwROIpXt5FnTk2MA=;
	b=QijIQ+rm57bXCHbuG3dySQTMNXxMrSUUOUO7q5RpXugY+HpvsrNI5b4hTRk0ChN9x0/R
	 3RRuaXaajXWCeCEM9KNtA77YyWZ8myc9yUsI4rgVoA2HWgB9kK6lZP5IEKNjrSYMy9LYy
	 HdhGxuOmASwKEiWvbGOuCflVLW4LZ4BVfd20PZUlp/o59jlryxpXM3wuL76H06/Ns6eyu
	 LXDwnRU+ZsCU72ZKkjOYGikEzWgN2XJgZsyX7pDX72emd2qnzIxM9v6D3wY1XOjX/0NUL
	 uT9Q5B39+OWa82gHm4ROIvOKhrBA2MkZNn8hdh5OD8xThLJwnQmBFVR98FM0dFKqxhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n3gC8syz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ep5nHc5r;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80D6B606A32C
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:46:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80D6B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n3gC8syz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ep5nHc5r
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQOZI3289012
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:46:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=J7AbIdEfh/OW1tLa30hB3V6a
	WPHXwROIpXt5FnTk2MA=; b=n3gC8syzIWHFxI+7ETJFYE+GzCR4MCnOvxIieyJZ
	0i4XwsxRBRdRH4veEVqqspO1Cn9Ti5iViLqwnJC5Zf+GNVbtGRvDnK2gA1jQ2cal
	H1eks58qIdolX9MHoNiujMfXk+djjXl7ANpqp4UVp7mDYS03xaJ31haGtrgiRkxf
	es9LDYhqHgP4TayuRTKrN9q6es3/PCgDUM9w8dWTmvET9C0CNJKxy35wDbvN3T3e
	froVKcUomM0+aAbpPqvdH3j6SH/YJopWXRG0VGIBKYfm569kgFktyJDptQ/Lvxh1
	26kxMwjcogCAsblQlWO/q9r0TaLvg4tbAqrG5JnNIeruUw==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0yhex6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:46:13 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f042b48870so514792e0c.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 05:46:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797515173; x=1798119973; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J7AbIdEfh/OW1tLa30hB3V6aWPHXwROIpXt5FnTk2MA=;
        b=Ep5nHc5rjHdIPCZmoOJpuCZsB6qVoD1etzEMtpIF4bKO9lR4upY8QfQVrfHxqy7cEx
         wI7ra26PRq2b0e6y2WPla7r5IWFooT1g+iW8aNHFejAhEwcFY1I49KCoYBoQl8VhtU1X
         M2b580FxQTNo+hfsLVhX/YO6dTwa1k1kWO91vRqn8E+6oPI+PUv/FsgBDitVde8Up77u
         AE95oyuaPUOsXtZpfyhTMQvq4kvIwzo6PDgR2TZjXeRL2xNTbYAq+xQuk7ZNujGsRDD2
         CYLgsihfZ7Yq3j1scvhmvJoQI5Ckj0Fj1Z/RiPRWXDqVoYsFugKWwztG5Rave6vP2Wm1
         TbKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515173; x=1798119973;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J7AbIdEfh/OW1tLa30hB3V6aWPHXwROIpXt5FnTk2MA=;
        b=kZGRw+IKd0TPUdrNFEB4Oj97dG+374zMYVKzTLJS7lQwfqqL5BpdWbGNnqiQcCK8Mf
         MvyoYfzw7QAoTArHpITkshxqEnkJGzfllaNufi57jSbNrNdbQPGAW/GE4SIMmi7npCRf
         abO6oR1i764yB3BvkU8XLsN2cIfw+lKdN1KRmVg0HKhj6v1nM44lDdxfA+4lTnhpSNER
         TEwY/ZYq9/liiQg8oRSJaK3scL8HTZsqtyhR1UzKtnNksYam8PHv+sUBwdAz490LBwuD
         f9iWm2Tn5mtUgTZMbFw+8Fn0AnxYpGcSDWqvM+EK+IipWcZs5BLb5SKOu5r4Za2VfF8+
         8NQw==
X-Forwarded-Encrypted: i=1; AL+hErG4a/FkDeoleEvKFYPDmwHP4eonsKvEQ2QR1JvMXcO50L26wottxOOEI+MCBinqxlEl+U+91LxUaWiwc/IZ@vger.kernel.org
X-Gm-Message-State: AB4q+uFQzaHGgBf/XzyurTWnuFjUAlRjl8wlPAwMbL7wSyRg1bwXu6EV
	eA7n08q+g6lK62Jymrp1XnOkySgEwfBE6woAxfP5n29/k+8fY0can2k+3gGeaoyBdYYr5Cfe/sy
	zoUJld6vNHhhtWHw2kIYdZ+ypOvAS4aeYht1EDHz0oeV2/J7RSp22CMjie2b9U4AFEZxy
X-Gm-Gg: AZFdTZdcmmXDmxIiQHi/L2ogFudmeNNSqLKbOa6JkxZWdsScV3CBqaRvr5blPdEgKe8
	LGm13CeWeakr+F+ZpeTBKdfGl0wiZBG203DmYmnFXqSe6SJYCUY0vTab/mpZtIslUT+v6BH4E4I
	Zg2+wojZXok2dz/XrNC8ciT7NuWl/9klDaCjnvZ3iNeAmD9NtgQa5NehWjEsXzR7RIPLLy8zhf4
	NDEyN+AJ+pXNvvxuuYtHh8Jml0qJjgAbTRxELyW57fpLo1cDDBJTexXqGq+cu3fFMvpKbnDkhOB
	MB1pzWe72t8P8lS3jz7oT5QevUJkQhZpWtXYY4kBxLeqElThk51l56NmvVlkIBZBY3yjQytU9Tr
	yYcSo6lKgF4B30dEqmCab1Ysv3DvXqkeh9L71ttsqxWKuYDf9ks1g6+/gT+i4CRYam8JvihZ8jn
	0G
X-Received: by 2002:a05:6122:e46e:b0:5f0:875:15fe with SMTP id 71dfb90a1353d-5f1bfb7d0dcmr714539e0c.18.1797515172596;
        Thu, 17 Dec 2026 05:46:12 -0800 (PST)
X-Received: by 2002:a05:6122:e46e:b0:5f0:875:15fe with SMTP id 71dfb90a1353d-5f1bfb7d0dcmr714478e0c.18.1797515171984;
        Thu, 17 Dec 2026 05:46:11 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5d4cdsm12569109f8f.31.2026.12.17.05.46.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:46:11 -0800 (PST)
Date: Thu, 17 Dec 2026 15:46:09 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Taniya Das <taniya.das@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 10/12] clk: qcom: videocc-glymur: Add support for Seca
Message-ID: <jcnaegmnnbq7wjuafhi2fafykpj3ugfjrnbbetklrz62yxmdet@szupchvxner7>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
 <20261217-seca_clocks-v1-10-9ecfc2684fc9@oss.qualcomm.com>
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
In-Reply-To: <20261217-seca_clocks-v1-10-9ecfc2684fc9@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23e7a5 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=uSIwgPZ6QGnc4qaO15YA:9 a=CjuIK1q_8ugA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX919Q7IMrHuM/
 /77futVO5QO40uC0WCGkc01yv0dTHLNnFK6pWm48ESctTeZbjQgF0JCgtidBDRkrAOBC3V35hCr
 bJsIBDY07WLgawR7WGjFn5Ng8ge6Tug=
X-Proofpoint-ORIG-GUID: ValjCo2zyg4pQ9OKgxBwns2RFAOIceea
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX6nOg+Ph+VNjJ
 iKQEbm5ZBXkVl3AbsZN21AinDEHy+RZmykhtH/kZ7O3rMc34Joae14u5pmsiVS0/KpiauSyh8DA
 rMQYJsYaLDEynF7iEgQr4UMmj8NWK6pcqN5og0aAO+iCOwASWx6dV+rE4aQ4mRp+spI1si63Sv2
 lUH4xj1WcKasa4X+DKT43a/jXkcK6ELW2jHEVP/qR/7NZ7JTen9/Q2PSuNlH06S2CQhBFaA5ywF
 69MYso5n46kTvH0W2BrnbrufcjhuDnG/YTZtK2qmqrbiCrYgTepejoEXSEpN7DCk9/GEGycwEk2
 ZCl7NMNXEG3Dzr8I9zpy/sWgn7LJGiRRWfWqpYTyuzRmqtCJ8C8DkYie8fsC7AriCVFgtYrzeh4
 2aXRuYa0XwGFEp/tpewHnc4MOY7lL37bNpySoBsZcmz1MU7YYWO/CS2hRJfswpZlV+sKgzs59sy
 mCw/aSoVdDCJI0QRDRw==
X-Proofpoint-GUID: ValjCo2zyg4pQ9OKgxBwns2RFAOIceea
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054

On 26-12-17 09:26:12, Taniya Das wrote:
> The Qualcomm video clock controller on Seca shares the Glymur video clock
> controller register layout but drops the MVS1 path and drives PLL0 as a
> Lucid OLE PLL. Reuse the Glymur driver and apply the Seca differences at
> probe time, selecting a dedicated descriptor.
> 
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/Kconfig          | 11 -------
>  drivers/clk/qcom/videocc-glymur.c | 60 ++++++++++++++++++++++++++++++++++++++-
>  2 files changed, 59 insertions(+), 12 deletions(-)
> 
> diff --git a/drivers/clk/qcom/Kconfig b/drivers/clk/qcom/Kconfig
> index b728ade0e3edbd65feb42d9c7bdc6a58dabd8c60..0db68115a9ff45f4818be10693f5d53a71363ffb 100644
> --- a/drivers/clk/qcom/Kconfig
> +++ b/drivers/clk/qcom/Kconfig
> @@ -363,17 +363,6 @@ config CLK_SECA_TCSRCC
>  	  eUSB2 PHYs and votes the QREF supplies of each path.
>  	  Say Y or M if you want to use any of these PHYs.
>  
> -config CLK_SECA_VIDEOCC
> -	tristate "Seca VIDEO Clock Controller"
> -	depends on ARM64 || COMPILE_TEST
> -	select CLK_GLYMUR_VIDEOCC
> -	default m if ARCH_QCOM
> -	help
> -	  Support for the video clock controller on Qualcomm Seca
> -	  devices.
> -	  Say Y if you want to support video devices and functionality such as
> -	  video encode/decode.
> -

And then you remove it here. Why?

