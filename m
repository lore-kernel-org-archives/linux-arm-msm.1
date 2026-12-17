Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514840;
	b=auNd7KWf3LBUpUkIAyxok7c34o1lQyRX7rq3BAYAddYwH/Yye9Vpu2cryDCIHfPYQYnz
	 +YlpnC+9jFhSny3zs+xg6V2BCtuSbwFpMKjQn+lgtPQcrZe0zsPSlCL2KdaCOgq4s7UdQ
	 mX/wbp29Hru+EFw48nPeCDtTB1BpkHWrLbosqb1Ormo5wvI+ICU0Suhos/4ku8MW3d4sX
	 SmB4gVZwpk/jB8VcNfre6rRfPtcbXJxCxTkrK9jbxXcs51oROc+xfvvZarB2V2BB+LmY8
	 Zg67LADnwwbnwrvH+48JO+dhJW9J38WRaxwpbWiupTYOF13YriRTvyu7NCrKrg+rDTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514840;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=h/66+UfcePxScfzkMqFYYymBN71XZk424DskERTgNxo=;
	b=AObW+S6jjRBwaUMn2Hbsui5lDEIgHNDfWl2CWVY1rOeNkjd0iX4KUXxr16rS0CgE9HI6
	 1g6GygYbhVhAY6EhIzgFagdRc46s+GJPyfiGP0dQHE8vyt0jRjme5X++s/Djnh5BhcHJF
	 H+aaPiXoLirAzjgDsIJeUVFR4m1psgiBI395RnIJpjY1sIsB3ANZUHHU2f6qGJ/hZOmQt
	 zG/0GHO6/+oAafFv4q0ukXhy+gcMOI6twVUQVPBm035U0iTqKskSicg59L8GlOxIg3/+4
	 vyGtrrV+a6oAMH2mKoUh7veDKB72SMjEm0ldY54oVVn3mA+qqyFNOq7fBs3OokgqF+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bp8yISjC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E9St5rud;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DCF8606A32C
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:40:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DCF8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bp8yISjC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E9St5rud
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQXe13295426
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:40:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	h/66+UfcePxScfzkMqFYYymBN71XZk424DskERTgNxo=; b=bp8yISjCyMDfUqIm
	jtRKh4oeXz5KlhsD6ySTHs6b5wPzODEUvu6sPglHul97OERmK6DTJrF1RPQ1twEU
	hNjdILsHzTBKSXepr9nsHNBnDw2R5AXXSsaGLX3/h0+nj8eS6U6apd9FRb1j2ZiH
	3D8OXe6QWfcjGGcmvu3GduLG/ULqXPfEMCcq6kZcspDlWAHDQ76MluplXlUAb72c
	3jPrvN/6FGHMuWT4/srEO7ZvR6beTpZBzazBVKImBzVflIH7VoX+4YKfDfsoiBs4
	fokMQTiTGFFXnj4v91Vk0i4ytzT9plQyjzjoI/Aor2n1qKCAnW5Tc5O5SHy5NPMH
	83Rf4Q==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e44w4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:40:38 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7db0636d859so24500137.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 05:40:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514838; x=1798119638; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h/66+UfcePxScfzkMqFYYymBN71XZk424DskERTgNxo=;
        b=E9St5rudikbgBnlo+QsK6axfEqqJ59rlVFHIZMkw6iGkoL1fLd99RIoVU5kuAqxw9/
         nknyydaTW+wfX9pjDNWCCdsqBAPwa5SvAreKXZC2Za8DBJ05C4Wsapgf4DCKj4xz4B+8
         oU3kL0SFYkA3Jfn7uFLizutwq53MTlkLRn8NGyLzcueeRDsXqZ7TieFbCTP8mtT0XO1r
         zAKftLtkxfZix5l/jkwq91iDnFm3OXYuTGotC6Kk8/CqLW0oW/UhOG5ADLpHiptNGtgU
         ZNtvD8gwlzbjTpdOAQsZpI8mxYlEMV8aOlZjzv8NaC5KsrKMt9KVB8QH/wRtd0MGGMdH
         qOjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514838; x=1798119638;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h/66+UfcePxScfzkMqFYYymBN71XZk424DskERTgNxo=;
        b=Hs0WH8wYYruqCWkkmDodEoXYT758V1bkrWaj7HfNUn9u4UJmpNTU407Ym2ycv2bUsF
         tvJd+moL86+GoPFEkb9PLJYOgiZ+5tGwzz9JK6aI1mah02b5AsIYWQzVgy+7A+HREY4l
         sgL0vDJ5/sb1/qRFPAzgJyOMTb4bPQc2tHOy5i+TDVfBBf83+uqoWlK3dPbfIrklHkZM
         saUxwadx4js4Moy+RrBrt+7MIkErTK/G4GXHKqSDdxcDufr77fELl28tK7UMKYoWCxkm
         gtYj3ixB97ThVVxhkzeGpICzbvizSvz5bjtaQxRQEN1hIYOMdX5VgjaWL9KFqfX7ZvgZ
         618A==
X-Gm-Message-State: AB4q+uHOvlct13LqVNk3z7TpKze08/IY7d0TuA5wSby4khjjLCrkvUci
	KwPIurfF+7+5W2IygZHuMZQGDMYbsDSB7USNzXFVHiXqXpRIIROmuseS3tUgm+AJAgCMH8/Ohjh
	x1vvIlovnKLgpAbu0Gq5rljIk6Waa+AWWtd9shHtPiGxDHQ7Fr5I79i4YMmY3gUkrkd7d
X-Gm-Gg: AZFdTZeEHQmKp8J33lmS1Y+sIE7NOo2XRUHOpNs7O6qnwVcyllS8MdEcJ7+E2B+LEub
	T+zgC+NkNg+BQOqsxikaTCQO73Emb/YxjJKT/11LKZT2gG2LA8i7nx7ZSqWBtBwMFRWloPI9s8l
	yQt8naSTnM6J+G6iGDiRqr3Dy3+RtLchuytp0Wg/xcsXmoLBvrRIutUzyonduD/to6sc+JmdOcb
	tlSa4bVvxSN64OihVSblPIm9yJFXQGMdqkp3DAYfNyzPvu2IpXu8wBkxe13dmYDwWU9O+czhSgy
	OnG6VehUQSgnmzNgPU6BmqfTD/3SmFf3euyczdKomSSQ3w7643zXGd3RFWw7aqH9MwYuZFeJN04
	GQ8tIOEnJ+uWAncT9SFYowvaPM1FAdO6Gx/5fIh8QkkN5HPtMCvx2dfZjgoXwWRRiUl/Afl7iGg
	QCNlAXng==
X-Received: by 2002:a05:6102:912:b0:7dc:1ea7:73ac with SMTP id ada2fe7eead31-7dd6bd4e181mr487616137.0.1797514837570;
        Thu, 17 Dec 2026 05:40:37 -0800 (PST)
X-Received: by 2002:a05:6102:912:b0:7dc:1ea7:73ac with SMTP id ada2fe7eead31-7dd6bd4e181mr487587137.0.1797514837035;
        Thu, 17 Dec 2026 05:40:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb4305f290sm625472a12.28.2026.12.17.05.40.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:40:36 -0800 (PST)
Message-ID: <c2dced84-49e1-413e-974c-395250d2d1ef@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:40:32 +0100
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
Subject: Re: [PATCH 7/7] arm64: dts: qcom: msm8996: run MMPLL3 at 1040 MHz
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab
 <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
References: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
 <20261217-fix-8996-venus-v1-7-f84dc98cad59@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-fix-8996-venus-v1-7-f84dc98cad59@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23e656 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=9RjiKY80woZDA-fvT_oA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-GUID: m3gSW0Vl2mJ0NSF5vSotD2964hr_keJA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX2KiPrPOW9g9B
 Uct+EkvwyuTsFzfYY2pAP3n6V2SvVezgRzHiNa3hgsK1o8llvW3jW589acK1Pzrrm2h4tN0LOYI
 UHxRn8BgnCm8lBtDtQTIKCUSR0psd1s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfXyVtZTXXl+Ld0
 Bcjqdusvlld8fepKoqev5pwDItC81nXvkmwgiVxERoDZ8BG2lhEteZj06rI4G+PhVqCclBajBlZ
 /OwDnc5corYgrjyM9c2ak1l3pY+31wQZ+G0YRkNRtLUjU/PYWXLYNvo3WaJdJH9gyfdAU3ihwN/
 JA7Os7j2qa6zOk4CynCwcI4al6VdT+1dPZGeoHVUIdvod/faG3/dPxBM/Ndj8PKj3IMT8rcwkCQ
 Go7NmzmFRwNvI0KoPiPMTQd1YQ4IOhRcCf1q5QjgWrRK4KlRy85dGtcOcc+x5aI5DGLhaGd7Dnd
 rVq2FjuTmel6AvkdMRZH5fdLU49vaOZNmkhE+Iqj9czuGMm4KbfnZgklVp0PXT0X+rH47L/H7Qn
 kJvJfHbYzJkwc/p57c1+/X0eM4tbfXrukmAC/KR+dPwrCr+DHBm2eRBSLCn8lFGQJICPlUI+h5w
 1bBLycshVjNzb11mL0A==
X-Proofpoint-ORIG-GUID: m3gSW0Vl2mJ0NSF5vSotD2964hr_keJA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054

On 12/17/26 2:35 PM, Dmitry Baryshkov wrote:
> The video core clock tops out at 490 MHz instead of 520 MHz while
> decoding 4K streams: the mmcc node assigns 980 MHz to MMPLL3, the rate
> used on early (v2) MSM8996 silicon which was never used in the
> commercial products. Both the video clock frequency table of the MMCC
> driver and the venus OPP table assume the 1040 MHz the PLL runs at on v3
> and MSM8996 Pro silicon. The 520 MHz and 346.67 MHz video rates are
> MMPLL3 divided by 2 and 3, so both come out lower than the rates the
> voltage corners are voted for.
> 
> Assign 1040 MHz to MMPLL3. Its only consumers are the video core and
> subcore clocks.
> 
> Fixes: 4558e9b31909 ("arm64: dts: Add msm8996 SoC and MTP board support")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/msm8996.dtsi | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/msm8996.dtsi b/arch/arm64/boot/dts/qcom/msm8996.dtsi
> index f1050d528957..6c5acce82a7b 100644
> --- a/arch/arm64/boot/dts/qcom/msm8996.dtsi
> +++ b/arch/arm64/boot/dts/qcom/msm8996.dtsi
> @@ -962,7 +962,7 @@ mmcc: clock-controller@8c0000 {
>  					  <&mmcc MMPLL5_PLL>;
>  			assigned-clock-rates = <624000000>,
>  					       <810000000>,
> -					       <980000000>,
> +					       <1040000000>,
>  					       <960000000>,
>  					       <825000000>;

Do we need this in the first place? Shouldn't we have a
clk_alpha_pll_configure() (or similar, with the new driver desc
stuff) do it at probe time?

Konrad
