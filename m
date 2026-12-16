Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415369;
	b=dbINhUdzMTIdJZx9vL1oZ7CqGuWO08WIXg/1lY0OXsF532vFsDpxwiTXo5CfvC+s6zCI
	 ZOxW35ph4BArksnUgPUs1mAhhc/TaJqhREGSG8Cskd+QuORtdencshkRaasjB2nJgG2FY
	 S3NOPHqUDJExuJiQR9geChOZRt7EvLegDX7Ey+yT0xk1vVJ1NTGVHgDnXCI3Bp+u+BtCT
	 iehhgUGnnNZvnVNRTVI3uvZaAIRjZkORcFFyicIXWooyFAA21EC5UqiL1+U0VY7elRKIE
	 7bb7lnBotdDYVljtghc77XDH3q+WaU2VF4hRmr7vIRwSdARN6fvMvWnuDMtacSGQ0lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415369;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NH+WQ1+RVBxa0jN3a2sqUFgvPg2ciPjH1kG0Aqc3zN0=;
	b=oo1UqopVohfaBMzftFar5wp+LY2X96ooL3aF9Jpv60l7IU36xPd7AgZVm5O5IxXcrP/Y
	 pQZyTaFhHyzVk+I7dLxvz0zD/Spu1PYLx0f0XP68AhIrs7VNzm7eav8wUQJBnLy0YZiIg
	 TL30feO7fmXPwrDWR9GeI1eX3bge4x79xEIuJjwzLTJAHz8/aOk+lC21FyXD8kxIYgUpI
	 5anf7S2Ss7W4E6RAUkcG1KYQAvCr9BmNFTk3QemCupLMchU3jzAWSanU1ltwiLXHGcTMN
	 3FAbEmIGfi4bWKkrXu/jilmGolGCh/2mkzN4OiLO8Tfi+7amVy6K1kxyMSDPuns/Rtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eV+kCCze;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AYjcbzlK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6799606A320
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 10:02:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6799606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eV+kCCze;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AYjcbzlK
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BJ7M3828071
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 10:02:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NH+WQ1+RVBxa0jN3a2sqUFgvPg2ciPjH1kG0Aqc3zN0=; b=eV+kCCzeJiY1ASD6
	XnMZ84RBFFgJzALtOWOs45gvpvT2Gbw0GMIVdZV/c29KvoN7HVB39ol+XyAal2S6
	Q+8V0iQ0DKyQy2UwWvLevyeOsV+IU/OPPcTt51u8QQf9ZS/jwm3Otq16BODywK7h
	hnRgcf4Bpoq6NmsETpJsY+CFS9vI9+PDboygCYozO3SYuGaCxWPqwHOnulpQ8xuK
	PjVVZLf0DRowsjNnV+votpc5flGiviXn3T4oa94Zw2UfFw5Iz+DQsIpyGDgqdbS+
	48xi5Yw4j+yFMMp17NuoK9tQcYOnJUSc0HDrlNHuCISIuWTriw9XpWN26XZBVYwS
	hVDDqw==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f3abe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 10:02:47 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d3747ef323so69561137.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 02:02:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797415367; x=1798020167; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NH+WQ1+RVBxa0jN3a2sqUFgvPg2ciPjH1kG0Aqc3zN0=;
        b=AYjcbzlKU3hUDZQiKC/z3udnPYkgoN5pr/cLAhYGHYMk7OsznC3d52hWBakCBnG1KS
         qZ10k+rU5+GvFr8I5RJJw0sJw5KjuI1Sby08vzgdTiBzs8JVW7WnrYTqwa6VO0sLzPl2
         nJtq2Hg+8R9vBjpjDeR65Y4aTPPnxBdxM/k2QjO3oWSLHaTymdDwgvEZf3jBl5Q3H/UL
         lfwhD7vdRGlRqoRqHNC6Tw3Kpim7iX4qlbb+V6GxLeYYp4PebR+O5BFQMI+wNVlhr/eJ
         s2MuD9Kx2IliHvvtGQsjH5yLpNYHmk1jdjgX0h5eyM9uNxnzyN+kW181sGkqSchjHNr5
         CLkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415367; x=1798020167;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NH+WQ1+RVBxa0jN3a2sqUFgvPg2ciPjH1kG0Aqc3zN0=;
        b=VAHTr1B3GM4eOnKucgzAXJeKoSIl78UNFHPhBnmW5wu1UKd3TxFZA/k8mEORQRoGf0
         +R+IL6biuuh+9K6J7ty9aUVG5xEKRSATHApmwnP5777zXSLngwT7jctPalr6F8Jej0vG
         qGAuXyA7OScmEVz3GPX17qRnryUgJnqVe1XhurAklWEYxDJOBNB36jXZP4ytT7PV/bg1
         Wc2QToajFcQWkVi6ZyPHKumzjZYQLsWJlSIyCLKSPr5+COZ77DKXwil5Fln5HOa/8MAw
         KqVFHLu6VbzPHFz6yjHhQQ6rlGSCgXGGjE6aQWCUT91qKxj0gSoDPw08g92LFUp3wDOY
         Vx0A==
X-Forwarded-Encrypted: i=1; AL+hErFJ9Ya56S6+GNBzCG9cPf4rAWzhf7H2ZHw6Pa6GMtziO2K+xLKLVVhzNwbCs7NohvIpJW8JTgirNSzGqpv3@vger.kernel.org
X-Gm-Message-State: AB4q+uEIl64FEuiIIJ6Ef52wxg+j2LCUCOt8ZygZPujSJav9tQ5RIYrh
	1DmgNepvb1IdextJZjBh+YPTYPNNGDMP2I4sUKNvhsxtV1AV1SWnsYFPvDNsTdlRT61C3MUTias
	znXgdtuq3PY9nTc2tP8vHZiXAZkr/0hGqJmDnuPPHGc6Aev1IIyFlnYNh2lLGcy27wWJ6
X-Gm-Gg: AZFdTZdmubDmm+5vo+u46513YZYvTzQYJObbd3ngD67JuoN8Zsln2v2kwN1p+ADkuez
	NgmVs+w+Y00hZ1QqVqcgwOwS4YSb++t5QEl87iD0Wz6L+G9QaMkrw8S4VGBRnbMKwfM4qId47k5
	6rao2nxfED/tiBqmAdG/MFRZR6s+M8HjwlbC4rCuoG/T6Cvvma43PmEPhR3coxYolRUVPekD72s
	XOBpJ5+/ElZV5N7lqOv9gGkT1Dw6xKu8d0My6zq4WVrDtZTNGV8+daWFqYPbeVpBrSpGYQFCGFF
	2UdujRae5VTqW9x+oDKxhXjgnX3ns0vXlV93t6Rd7h8K1IPFCpb1dbbrSNERQTrCbgjATsix0rv
	c6J9lEQhbybpPyu5qfkGH2/PH6ctjzap0GvlBN+i0+hPDuPyOmWuUTNQzdhkGPuOLn/Ge2yo0ra
	lp9smeOg==
X-Received: by 2002:a05:6102:3252:20b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7dbcfb81c8emr928770137.0.1797415366875;
        Wed, 16 Dec 2026 02:02:46 -0800 (PST)
X-Received: by 2002:a05:6102:3252:20b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7dbcfb81c8emr928764137.0.1797415366340;
        Wed, 16 Dec 2026 02:02:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d7cbasm1698465a12.32.2026.12.16.02.02.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:02:45 -0800 (PST)
Message-ID: <1c9b6855-f054-4c6a-bada-4fe44920701d@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:02:40 +0100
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
Subject: Re: [PATCH v2 6/8] ARM: dts: qcom: msm8974: attach the CX power
 domain to the GCC
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
 <20261215-msm8974-usb-hsic-v2-6-f0ecf46d43bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb-hsic-v2-6-f0ecf46d43bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Qev3xc7JAuAUxHJcyLHENRurK30LWZ6R
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfX5u5tzMm4fq1D
 vJfxmFg94WTEg367y6P1hAdlXhwbYUyvMba+4POVjcYFG6bWbGGA6UHaU0yYDeD89gpdHwMBKfP
 jtxZ9oDLfIA+EQaNGluQCDf7HCmWcKa9FPPDSipFReAGKheRPupdgH8HKK3EBHTpZXH7V567U0A
 6ULtf5GXmnc8D7nOFq3lz3i5nfIbEqPv5bOIi84Cy2e0IV/oposJ3OPr9lR1ZD8v7NzqY4ktdiI
 Jg2aBqZr+LhRvwdPuUbX6Hu4mlTrAtz2UXdSKaMiP3804AVuQ39FSW8R3pOcWtK5gflTkZPxuul
 Hk3D1Kny2aKJ82IQ1xOMRr8cj3CqUeC9Kf4z7oekUI+X5rU8CrcKUq5ZbBI5JXlgg52L7GThbJI
 TmWUvLXmSgTOUj059zm477Zln1svfyLfqXXWGRgL9hqoEprnlsbJxdulOqDxc+164RTRPxiHZwa
 EJiZpvWBifK7uowsMHA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfX4MPRVMjcsHAV
 m7Igu7byXIA+m+qa+STg/ZQ/0AuODiNVQGffOk9TZqoijNrJ0cbmyj/r6pFitK7JLrjLXPNQUSy
 6/jji5pSsaV4fEBL25yaQb97+ywiOD8=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b2261c8 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=-fDpiLDfHT6FIZDXnaYA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-GUID: Qev3xc7JAuAUxHJcyLHENRurK30LWZ6R
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160039

On 12/15/26 7:51 PM, Dmitry Baryshkov wrote:
> The GCC power domains (GDSCs) are supplied from the VDDCX rail, but
> the GCC node carries no power-domain link, so consumer votes on the
> GDSCs cannot be translated into VDDCX corner requests towards the RPM.
> 
> Attach the RPM VDDCX power domain to the GCC: the genpd hierarchy then
> propagates the required performance state of any GDSC consumer up to
> the rail.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> index f427c92eebb0..4c7a46e92d13 100644
> --- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> +++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> @@ -1193,6 +1193,7 @@ gcc: clock-controller@fc400000 {
>  			#reset-cells = <1>;
>  			#power-domain-cells = <1>;
>  			reg = <0xfc400000 0x4000>;
> +			power-domains = <&rpmpd MSM8974_VDDCX>;

made sure to put it in the weirdest spot in the node not to
match any other file ;)

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
