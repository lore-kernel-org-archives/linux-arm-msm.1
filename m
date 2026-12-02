Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209658;
	b=YQZH7UnGfLAkI/KPUy0VKtY8Q1JvTwGt4u7cHpdDKB0asC05URex7msxJak69MWS7eZX
	 Jf7nBoTU4YwyjY+TPMi/OWh2D9qIfrbZn7Pqq8DvULChJeeqpHgYQVHjWQYB0Q8lJfDLQ
	 mxQrjyEchiis4m8i+Ytv8f+M1+3jz8V4JcofCAOyFJoVJ1lOuYISX7qOYSE3BLweG+dD5
	 FUQBIrwYzobidBJ/6IYIMMiUy1tSZwdNU9JqLCN5XJmW9oegW8Zno6WQpNyX0zqKe93Ym
	 l0NsAcVnFC7J1e2p7LVZ8lG/I/H41sraNpsnnRlAdnhEgjHYdR1+5fhAzDwSfprTQ4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209658;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TpTr/jOu+Q43uolkJdVs3OZqh0iBW77i0XzYlEiWFiE=;
	b=nW93i0yHDsk4T6HmBqSCOfeksdUpJ/ykYT8qHw4YslgPnu5UmQZe5NNoeCzbZW+ylMbP
	 SqD0mOnTEO0oTWUzhH/E1wBTvaRbIOAtMDFmfvXgvM6NTfony0loSlRZVndA/e8EWn29J
	 Oo2xSBOuFfZPDgEJ34GaSf8JAhkhjjXOeZP/lFY8B9rh54nMW5rTWKCaiPxViOqXk8UFz
	 pcyOW0/22MoNFlXfHNR+k6wyc4OvkmgVdbfRA7n8DtG/LpIUx/cUUDZ6i+d8zRWRRcHe0
	 q0WdI16XsjuYsAdrb3ikQ+SZmWgG8GUNVlIeyI7I7Whyr9CQszii5AUIzQVkHccpQkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oBx15SaW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qu3KUzjA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8203606A322
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 11:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8203606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oBx15SaW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qu3KUzjA
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p7rY2382969
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 11:07:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TpTr/jOu+Q43uolkJdVs3OZqh0iBW77i0XzYlEiWFiE=; b=oBx15SaWDdABfNZJ
	HO9sWzXk2nC0PQNGBzDpM1n0r0UWl4lkMHwRDeLdOCNcOoL1cAeOTRWfTBmi3He+
	Kht3WQGqOrIFg1enrXWkOM16P4JDLlaAEYwpkGlB5040dk0+ZAY+A0k+kv1rfhIG
	mwGy38KP49E/MS0D6VGCfZ+y9GLZC1+NGiSOZJoZsfLaoesAIF1U/TqyOFYHbrXN
	fYwCcF+is3/LoLBGC+7QNi30I9jOukPOVHYyEvLM2Fjp1Z/+zyJHeWqz38eLTvki
	zj98eNut0r8Uh/lMLY3QkYqhAxMZxjHh+GcB6mxyO1W5PeSQOVSHR0bhxqJ9weAJ
	FpaIuw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9k17x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 11:07:36 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-536720195ebso202898831cf.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 03:07:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796209656; x=1796814456; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TpTr/jOu+Q43uolkJdVs3OZqh0iBW77i0XzYlEiWFiE=;
        b=Qu3KUzjAcMYc8Hlz8drwQa3/yzqO7gLFqiBXUC3Mk9+7Euij/6i/hjHdOr2Nye4PZ8
         MZKflZay+m9mr9eoQablqxeneTaksSkb2rDAb38PgmeMOBIpLFLEtTjEf2ItM+AgRNO3
         xsSDmbnjymEc2BKmnOxIkiL5C5HyVIKfOOYlKP55SxTI2fDMHHFWRXrl0IC44KaqDAti
         iQODDHcY0GpANNUjWUq38V9ytENx9S7yjHgpOfsQiYoEqZEFfweHTrXTqcyf3UPjc7De
         F0UT5YAuGhJhV+Pod9lpAkEsJeZmIPmcZYAfOmNGroSmvdv343j52tLYf6xkJPeUeaDp
         eyhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209656; x=1796814456;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TpTr/jOu+Q43uolkJdVs3OZqh0iBW77i0XzYlEiWFiE=;
        b=t6pOIhJ2RCNO46CuYHCzJwrwOhawg+elDKsHccCvUB3cllnbF9jkYe638YptOGH3gf
         WxSz408oqMDzr9yf5eQtnEDGwOkZtSf7WeBHWy8ntr03Mx1S5nWKE/a4EjxFBmpnrfIE
         R4hRlcn/7/ljUUs5MmDk0NeqKMFpVTVlHNjlY5Cb3qsdiF2LF6qFQ9yidiKwCnp5lyhw
         HzTX6CL1gTfR6cxgLrDqkmqWJobQJEw0jeiX32RhzO9OMxl+cn3EMkfUQOZYuyBNgHcc
         q0q9Hu2zXutGjLMDgBFR04qp6219iVapUp8QsMUPLzu5At9p+JfsxSHhgVc79yYj36pw
         FKOw==
X-Forwarded-Encrypted: i=1; AL+hErGC6g0hp9E8VF97aPYdWPmvdI4ssjII7VgUFrwhf3Jjd9LikZasdCTwxiwV6ZQznPMSOflMBVc740WbfhnS@vger.kernel.org
X-Gm-Message-State: APuU4Z84hRbDYedTpMN7qzLoPhXfMkkixxkDghAdkzSosxHu8xdJhl7f
	dMmIdNX9w7Fj42dJigL8fKUngLisTW6PlMoCuY/9FmEPM+F5C0JjLFoKMyuNAjxNRnEEnHrF2bx
	I/poesf+ZWe+FNqy2a65/HID1NNuDg11OfeR6+jQ0AuPtfqa+jKKk4AbEcnbIUuvYlxmg
X-Gm-Gg: AZFdTZffWkpdBMQwTCEewA9/f7yuLWS7BoGDKJM+E2ot7ShBUXE1L5s3cCkQ3q8UkH1
	AcoS8LEYglwI1CJpTMJH/cblUunhVCXCTu3yulCWfDy/mvbSCoG+MlkM2vdb1KadkpZ8Q4l+YSG
	7taQpjGctbGgi5jtUw76dyenDE4nmULbFtDL3s3krgA2ZiJwOK+gVEwkRI0fI4wH1Vj2y0jgkkC
	9MjMQBwCMFVI1yWnrNDQLedf3VKpj1qfgUGBklJIFR/fxtAvI0bUvzWXG2piXgLXgRQVKbEH1d/
	X2sl2udAq4ARUQ+dNOVZ4Ry1wGCA9drjQSY40OrpWAyAoyLf6eRy8Hyk7toNGpkLHv02CDrScEn
	qJBN+TNjjZnf8vLDrr9l3XqBDsmhv9LsSt2wRVdkMgT/t0lk8sAmyv9d4luSFI+uyzvj23TJUkI
	RhFiQ4Tss2Vj6H/KjBE9X5ZiLMYKDtsO6kbP3T
X-Received: by 2002:a05:622a:4d93:b0:55d:32ed:38c0 with SMTP id d75a77b69052e-55d76ac6dc1mr784257071cf.67.1796209655829;
        Wed, 02 Dec 2026 03:07:35 -0800 (PST)
X-Received: by 2002:a05:622a:4d93:b0:55d:32ed:38c0 with SMTP id d75a77b69052e-55d76ac6dc1mr784256571cf.67.1796209655330;
        Wed, 02 Dec 2026 03:07:35 -0800 (PST)
Received: from [10.111.164.109] (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a2806dsm342719056d6.45.2026.12.02.03.07.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:07:34 -0800 (PST)
Message-ID: <6b9d0449-102c-4373-81eb-68abc87122d1@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 19:07:25 +0800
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
Subject: Re: [PATCH v8 16/23] arm64: dts: qcom: sm8750-qrd: Enable S5KJN1
 camera sensor
To: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss
 <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-16-a07210023c55@oss.qualcomm.com>
 <bdcb6846-bda9-4993-ae2a-a70da669ffff@linaro.org>
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
In-Reply-To: <bdcb6846-bda9-4993-ae2a-a70da669ffff@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b0ffbf8 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=Gt2iTHt2idzIfhRJ4fgA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NCBTYWx0ZWRfXxUIJmvyJ7Xq3
 fQKFCYvvAf3NMjJ7csI4uj75cH3JsYRVoMK81aUWAQ5XfLUsVJshhrRKqQHCv0AerfUqlo7p84b
 EMZmq0PHEYxgyVVne2J904H+BY5Y6iw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NCBTYWx0ZWRfX07CSeJk2H06s
 tIrsz0PL5rGyR523NxMxjYoWG9hC1pVWVmVMsnrKDAnSu8fEvlXahO8p9Di4pSpTkWqr/bAKPPY
 UwgR5NdFqlzAQLAjdr64Y3Gscwki18tk9c8S6KXUyDMQJBmMSTSgHdsZ2ZcD4E9LNBOli3ClglF
 xYmTy3WGRfnFfh6dgfzw9rMRh/DNpnJj+cw57XvylbUndVHZdOORXct5yDxLGgMafkJYykyKK+n
 /qMqB9tFYiGP1cmi5OnsOFssAbrbIaOw5vSuBVpoF+9J7F8Jzqc9WPAraeC3bs1uEpsoXuoDLnP
 XMGSJrGmSkW+nsC2wRu15EYUuzGdWwBJDkiWBlRgVwNSRnbX66qoeyIQFATEZL9CBbu8GiAAnzO
 VXXmPCZ11zUYvLlwf1USFICs03WpSZSVc22Z1/sogUfzNwAJo70J5793kxpvX8pGa/OZtH+y9W7
 qDZIFDJQ4ZKLv7NX8Rg==
X-Proofpoint-ORIG-GUID: V5ZBRDdagzhlktWfjmjcexp_2FF_X-UL
X-Proofpoint-GUID: V5ZBRDdagzhlktWfjmjcexp_2FF_X-UL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020044

Hi Vladimir,

On 12/2/2026 6:56 PM, Vladimir Zapolskiy wrote:
> On 12/2/26 11:59, Wenmeng Liu wrote:
>> Enable CAMSS, CCI1 and CSIPHY3 on the SM8750 QRD board. The S5KJN1
>> camera sensor is connected to CCI1 I2C bus 0, uses MCLK3 at 24 MHz and
>> connects to CSIPHY3 over a 4-lane D-PHY link.
>>
>> Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
>> Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
>> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
>> ---
>>   arch/arm64/boot/dts/qcom/sm8750-qrd.dts | 71 +++++++++++++++++++++++ 
>> ++++++++++
>>   1 file changed, 71 insertions(+)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/sm8750-qrd.dts b/arch/arm64/ 
>> boot/dts/qcom/sm8750-qrd.dts
>> index 
>> 75927e1f7b9ab0316781c64dbcc82d3394c414f6..020652e2b892e5dffaf79bffa139c1f997256f7d 100644
>> --- a/arch/arm64/boot/dts/qcom/sm8750-qrd.dts
>> +++ b/arch/arm64/boot/dts/qcom/sm8750-qrd.dts
>> @@ -7,6 +7,7 @@
>>   #include <dt-bindings/gpio/gpio.h>
>>   #include <dt-bindings/leds/common.h>
>> +#include <dt-bindings/media/video-interfaces.h>
>>   #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
>>   #include "sm8750.dtsi"
>>   #include "pm8010.dtsi"
>> @@ -858,6 +859,69 @@ vreg_l7n_3p3: ldo7 {
>>       };
>>   };
>> +&camss {
>> +    status = "okay";
>> +};
>> +
>> +&camss_csiphy3_in_port {
>> +    camss_csiphy3_in_ep: endpoint {
>> +        data-lanes = <1 2 3 4>;
>> +        remote-endpoint = <&csiphy3_out_ep>;
>> +    };
>> +};
>> +
>> +&cci1 {
>> +    status = "okay";
>> +};
>> +
>> +&cci1_i2c0 {
>> +    camera@56 {
>> +        compatible = "samsung,s5kjn1";
>> +        reg = <0x56>;
>> +
>> +        reset-gpios = <&tlmm 109 GPIO_ACTIVE_LOW>;
>> +        pinctrl-0 = <&cam_mclk3_default &cam3_reset_default>;
>> +        pinctrl-names = "default";
>> +
>> +        clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK3_CLK>;
>> +        assigned-clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK3_CLK>;
>> +        assigned-clock-rates = <24000000>;
>> +
>> +        vdda-supply = <&vreg_l4m_2p8>;
>> +        vddd-supply = <&vreg_l2m_1p056>;
>> +        vddio-supply = <&vreg_l5m_1p8>;
>> +
>> +        port {
>> +            s5kjn1_out_ep: endpoint {
>> +                data-lanes = <1 2 3 4>;
> 
> Drop 'data-lanes' property, the sensor does not support any other 
> configuration.
> 
I wanted to keep it for better extensibility, but for now, I think it's 
better to remove it. Will do it.

Thanks,
Wenmeng
>> +                link-frequencies = /bits/ 64 <700000000>;
>> +                remote-endpoint = <&csiphy3_in_ep>;
>> +            };
>> +        };
>> +    };
>> +};
>> +
>> +&csiphy3 {
>> +    vdda-0p9-supply = <&vreg_l1f_0p88>;
>> +    vdda-1p2-supply = <&vreg_l3g_1p2>;
>> +
>> +    status = "okay";
>> +};
>> +
>> +&csiphy3_in_port {
>> +    csiphy3_in_ep: endpoint {
>> +        bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
>> +        data-lanes = <1 2 3 4>;
>> +        remote-endpoint = <&s5kjn1_out_ep>;
>> +    };
>> +};
>> +
>> +&csiphy3_out_port {
>> +    csiphy3_out_ep: endpoint {
>> +        remote-endpoint = <&camss_csiphy3_in_ep>;
>> +    };
>> +};
>> +
>>   &gpu {
>>       status = "okay";
>>   };
>> @@ -1081,6 +1145,13 @@ &tlmm {
>>       /* reserved for secure world */
>>       gpio-reserved-ranges = <36 4>, <74 1>;
>> +    cam3_reset_default: cam3-reset-default-state {
>> +        pins = "gpio109";
>> +        function = "gpio";
>> +        drive-strength = <2>;
>> +        bias-disable;
>> +    };
>> +
>>       sdc2_card_det_n: sd-card-det-n-state {
>>           pins = "gpio55";
>>           function = "gpio";
>>
> 

