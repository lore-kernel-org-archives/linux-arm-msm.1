Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800090;
	b=uqq7gS7NuadWt+uisCvr38HAjRKiDFTcTHfR8jvDf02vRiNMUq1FpUYAqmxSZkU8ksR2
	 W+YEpYePUwcbHgX8cymwTGDhWf+YaMvXi07QWMzQnNDNXBkAbzMbsji+B9sd2Z/DNZGzs
	 dOYLxzcd1yiTqhUmbJJ2jaV4WveBM9B9vGxQmAlDQm02j16CDv5QOvyGB5WvNHQQJf3tJ
	 XgxqZmD57lyVjuKlpKTa8wCf/dBoMtNOz1NMs1UjmMUHY3vZb/YMAf47mLfMrWbKN8rqZ
	 +R0+OkYuJw3BHgVaFNApsZUAz/IwklsWw9uGqy7450cb6CUYw5t67VtSATC+lMkwhzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800090;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4etF3YAN425Yl/uR5aq4YTyYCRhE5mthJyUDnQto0/k=;
	b=EtWh8vhppCINGmSSuCfc8xKggygS/B2eu9spb1gnTakowhkI9sV6vaHDlB3w3etArXxt
	 +mc1uC8VOP3Hpi3bmKZAzHzthr1AuKZ6ZdkHjf/Y5FCaZpFxB5YISa1Nr7KaTKFuR4vlP
	 R9JSD8s7s341Vy+Z/6mVutOb605eNzrvmeJHb71iiE5IfL42tCKzXtXcx2YDnmtp4Zif5
	 M+eLM0ajRB7ai8mddypctiIYP99xD9/qK+8zEx1W8ScREs/CSqT/s9Cs0fnim47T7f4BS
	 /lG3AkmjHvJaeiFU/Wthqal0l8Gs5jFKzoO2orB9r3LTSMFcxA1MDiCy2iPhEdpsylA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gWLwL42n;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JHoDObak;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13F49606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 07:08:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13F49606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gWLwL42n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JHoDObak
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94KuZR3324602
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 07:08:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4etF3YAN425Yl/uR5aq4YTyYCRhE5mthJyUDnQto0/k=; b=gWLwL42nR+WIuFFo
	s5AdiAOPJaArJi8yY3clXqlFbczBwljknGXJvu1LOKaEBPWM7IxcZRpSMNyIDvYO
	fBxC11+mTRkT4goj3YbgAYevoxRFVIjH/dNsCFUgz8JpaJCZr6eTD7MQG2WzDuP3
	kZSGx0EkLfafhne9CCpIgvmbHV8ymkaQE/IlZKbIuw+rHUAtl1aMmKmXbbUBaM+0
	gQqlkqISSc5wDMhb3SBIReW5eKh6O9+dzhlB4eBCOklHHwGpYUo0OrQvvPUn2EnU
	nLRhi9sEhdE1wZwVAsO00vVdRrLpe7cc2M/dkuPvn3G5o3LFwQZEJ24V5hZViT/8
	FtBMrg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerfh259y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 07:08:07 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b44bcdb096so580510a91.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 23:08:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796800087; x=1797404887; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4etF3YAN425Yl/uR5aq4YTyYCRhE5mthJyUDnQto0/k=;
        b=JHoDObak3isJxzVz46YVEH+sMWwCpZ659epzV2qM9Qmf90kIQT9Hu9f/F/mDZGKqvJ
         OkO7hNwTxKDmSNb7DhuAx2es7g+wKhcvxL3lNhXBtFm8jHqUue90SqTADZ6UJ8V+Imuy
         T3EETw1d0qUArfS4quY7OzAbioE+VwTsulGGUkquFq1d7VwQyiUHeyDjrhuWO0z63ucM
         aqF6UgayhvycYCkgNujXOov6rLept8qTan89fpMYGRzhC6fPBdrW0RBB5TODeOMPhHUD
         JZdBnA+1pBzRgMB8JvMfx7i4cU0a3gfAW5wRkg2/kyD+/ZLYs5Ra1t+3NA9T5+j4Dw09
         tL7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796800087; x=1797404887;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4etF3YAN425Yl/uR5aq4YTyYCRhE5mthJyUDnQto0/k=;
        b=ih5Zx/Ib7oH647EXPoxxMGnGtwdKEzuZWCjV3jVNQB9XVSflRY9UPOqRYUv4p+p+xT
         OUG/sqrtP0eV8ssLODvoPh9SBSyxSzEBQSbdF6tgxd6/YKlK0EZelnj0kxZ9BLem1zih
         IesnHgPXECX8TgUUOtWwhUzV7fMx0HKwDk19TbxUw56ewSKBVZrUucLlC2/VgEeWUxvE
         rVbcZyatftsOlqhtV4DHwFR/8GixxQQA3IkbawXJH7lr9ooe1gid1FVVr96AyZzxZuBs
         4twxez+aclD0FR56ugUHiqpDQvAfhq0JGvzf1KGSp2EAX9UrVBur5TiGYSYYViDgJjOB
         Jpww==
X-Gm-Message-State: AB4q+uHbmY3BgeiYC6IhcxSJIuTHwkMY7oTFDZ3NtP3AHjAv0UPcyM+8
	NN4yMgYWC242E9GropM3caNLLMdnMETmfQCP4X/ERjZ71slUaZb8u2V7wpc0SN+OylSdkYNUY2e
	8b9tfl4V/cKfUM5Ge6MqBGyVGlG617CmlfjZWV5oBhoKWFXfGytIwTzpIQcAw3hAq8FYY4Pd7tf
	l1
X-Gm-Gg: AZFdTZfOVT/WEHBVqlcn8MJNJKTWflW+Kq7oDgOtghzQ9gwQ+RA3gCZ9Ia0neoLBNUn
	KszytsyOy43VPGG7Ahky8dwiDWePkZoQcVJUoc/PfHx02DeyNLGdegoCPdH4Vl+cylwG/DAhnqG
	PkcT2ScOs5oXbzV3GdhC+C2PwM4j6I+RnN0piovvGTrDTdI16LFtGFnji1G9A+fXr0RkcR4+Do3
	9fOpMa5l0PpAs7pXY4Kj1ViHpQdTZZOf37E+D03Wfe7RfYU31RA9p0IyBZ/fsRRGCfSFh6GFQml
	18eWXF9aHr96hVzCFCI2sKJB4uH3tda9exrp9PoPI5s8TtHmLJQMTopI0HgNbzdeXMH/pINJZqu
	n0UCLvSLXyRM11EaIYBkUx4tXXjmteE9KMBLN4vAs1S4R6cAK7cfpBImtJFoY38mbpDgzbTW+c3
	7X
X-Received: by 2002:a17:90b:2588:b0:3b4:1359:45e8 with SMTP id 98e67ed59e1d1-3b86f35b92emr2496832a91.44.1796800086689;
        Tue, 08 Dec 2026 23:08:06 -0800 (PST)
X-Received: by 2002:a17:90b:2588:b0:3b4:1359:45e8 with SMTP id 98e67ed59e1d1-3b86f35b92emr2496797a91.44.1796800086171;
        Tue, 08 Dec 2026 23:08:06 -0800 (PST)
Received: from [10.206.111.19] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884c7a8efsm754724a91.10.2026.12.08.23.08.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 23:08:05 -0800 (PST)
Message-ID: <5cdc8f7c-47b4-491e-ac4c-937619588e0d@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 12:38:01 +0530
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
Subject: Re: [PATCH] arm64: dts: qcom: kaanapali-mtp: Add S5KJN5 camera
 enablement to base dts
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Tony Jose <tjose@qti.qualcomm.com>
References: <20261209-knp-camss-v1-1-7b7eef66e77f@oss.qualcomm.com>
 <34c67dc0-597a-46ff-a323-f5e3c4399916@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <34c67dc0-597a-46ff-a323-f5e3c4399916@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyNSBTYWx0ZWRfX/D/dYfiR1RCU
 7TggsBLPfsa5kRgq132oiBjenJneYBzQ7rQUbnJi69UEFddhmNWoN8HMcKjtBsyCSyLZyBLgebs
 bskPh7HZutTd94uliiyfDBzxiFvx7/JdlVDbYBHW7AWpl7qjiVoPSlXR4Gf1YanefhDMnv80eJ+
 R3dwFpsewRAGS//MpR7W1FPVhSxAoQAyVNm2HVbTIfqc76gROtNKLMD42SIfxIekx+l1iRojbyT
 kWLpnLqzt7JO8vzeOAA5uPzgDD81KnpAlXiaaUSLxjWJmoxpZ9wrWfpJZiaqbXzDJbSTZW3xBOe
 qCpXD222PuBnXnRH8yktMRjL28xVjmnREj13O9TjcvxlLxza/bykz6YGnPNvlWEAq/dal7meeSh
 2qxFvx/z9q0vmZXbfWwG8KARRYrBq4d/TT07QC++hnzLtTDuMdhOc5e3bpjeMeWhLhLQL+H/P1Y
 PLyGrRTMfT1ohKrpGTQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyNSBTYWx0ZWRfX+Umk78u0yMaq
 UDuF0zmQjtEDGTgbmDLi/Fj6fl16mnweLGyKajHPHw6LEBnIeUUDdTlGh/bPkOwisx+MLIwaeFq
 B1pTqsig1bVNlKclRjW9hYcnrzaCywU=
X-Proofpoint-GUID: C6r8i35XFstF-2_1mJSUKyAGCCnzAFaB
X-Proofpoint-ORIG-GUID: C6r8i35XFstF-2_1mJSUKyAGCCnzAFaB
X-Authority-Analysis: v=2.4 cv=Wv++otfv c=1 sm=1 tr=0 ts=6b18fe57 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=pBOB_wy6Vd_qXb6QJFQA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015 impostorscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090025



On 09-12-2026 12:15, Nihal Kumar Gupta wrote:
> On 09-12-2026 11:22, Wenmeng Liu wrote:
>> Add the S5KJN5 image sensor enablement nodes directly to
>> kaanapali-mtp.dts. The sensor is controlled over the QUP I2C bus
>> (i2c9, QUPv3 SE9) as wired by default on the Kaanapali MTP board,
>> and connected to CSIPHY2 in four lane mode.
>>
>> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
>> ---
> I agree. We should have enabled default QuP I2C in the first place instead of overlay.
> 

If JN5 must be enabled in the base MTP DTS over QUP I2C, should the
CCI overlay be removed instead? Why would users rework the board for
CCI when the sensor already works over the default QUP I2C wiring?

>> The existing kaanapali-mtp-camera-s5kjn5 overlay is kept for the CCI
>> configuration. It now disables i2c9, so the sensor is controlled only
>> over CCI when the overlay is applied.
>> ---
>>  .../boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtso |  4 ++
>>  arch/arm64/boot/dts/qcom/kaanapali-mtp.dts         | 70 ++++++++++++++++++++++
>>  2 files changed, 74 insertions(+)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtso b/arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtso
>> index d0e39855e0e62ac9a7863bef122d5a595504aed4..6daad8df5b5f3800eaaccc61f9e8319092a8d6a2 100644
>> --- a/arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtso
>> +++ b/arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtso
>> @@ -79,3 +79,7 @@ csiphy2_out_ep: endpoint {
>>  		remote-endpoint = <&camss_csiphy2_inep>;
>>  	};
>>  };
>> +
>> +&i2c9 {
>> +	status = "disabled";
>> +};
>> diff --git a/arch/arm64/boot/dts/qcom/kaanapali-mtp.dts b/arch/arm64/boot/dts/qcom/kaanapali-mtp.dts
>> index c70cd39bcb75dbb7a9aa652ee4abdebec2c1991f..b57ef0fce31d51f0a5cac8d0d2e8ac85b23545ef 100644
>> --- a/arch/arm64/boot/dts/qcom/kaanapali-mtp.dts
>> +++ b/arch/arm64/boot/dts/qcom/kaanapali-mtp.dts
>> @@ -5,9 +5,12 @@
>>  
>>  /dts-v1/;
>>  
>> +#include <dt-bindings/clock/qcom,kaanapali-cambistmclkcc.h>
>> +#include <dt-bindings/clock/qcom,kaanapali-camcc.h>
>>  #include <dt-bindings/gpio/gpio.h>
>>  #include <dt-bindings/input/linux-event-codes.h>
>>  #include <dt-bindings/leds/common.h>
>> +#include <dt-bindings/media/video-interfaces.h>
>>  #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
>>  #include "kaanapali.dtsi"
>>  
>> @@ -908,6 +911,39 @@ vreg_l7n_3p3: ldo7 {
>>  	};
>>  };
>>  
>> +&camss {
>> +	status = "okay";
>> +};
>> +
>> +&camss_csiphy2_in_port {
>> +	camss_csiphy2_inep: endpoint {
>> +		data-lanes = <1 2 3 4>;
>> +		remote-endpoint = <&csiphy2_out_ep>;
>> +	};
>> +};
>> +
>> +&csiphy2 {
>> +	vdda-0p9-supply = <&vreg_l3d_0p8>;
>> +	vdda-1p2-supply = <&vreg_l1d_1p2>;
>> +
>> +	status = "okay";
>> +};
>> +
>> +&csiphy2_in_port {
>> +	csiphy2_in_ep: endpoint {
>> +		bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
>> +		clock-lanes = <0>;
> Here 'clock-lanes' should be dropped?
> 
>> +		data-lanes = <1 2 3 4>;
>> +		remote-endpoint = <&s5kjn5_out_ep>;
>> +	};
>> +};
>> +
>> +&csiphy2_out_port {
>> +	csiphy2_out_ep: endpoint {
>> +		remote-endpoint = <&camss_csiphy2_inep>;
>> +	};
>> +};
>> +
>>  &gpu {
>>  	status = "okay";
>>  };
>> @@ -916,6 +952,40 @@ &gpu_zap_shader {
>>  	firmware-name = "qcom/kaanapali/gen80200_zap.mbn";
>>  };
>>  
>> +&i2c9 {
>> +	clock-frequency = <100000>;
>> +	power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>;
>> +
>> +	status = "okay";
>> +
>> +	camera@10 {
>> +		compatible = "samsung,s5kjn5";
>> +		reg = <0x10>;
>> +
>> +		reset-gpios = <&tlmm 3 GPIO_ACTIVE_LOW>;
>> +		pinctrl-names = "default";
>> +		pinctrl-0 = <&cam_mclk2_default &cam_reset2_default>;
>> +
>> +		clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
>> +		assigned-clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
>> +		assigned-clock-rates = <19200000>;
>> +
>> +		vddio-supply = <&vreg_l4n_1p8>;
>> +		vddd-supply = <&vreg_l1m_1p0>;
>> +		vdda-supply = <&vreg_l4m_2p2>;
>> +		vddio1p2-supply = <&vreg_l2n_1p2>;
>> +		afvdd-supply = <&vreg_l7m_2p8>;
>> +
>> +		port {
>> +			s5kjn5_out_ep: endpoint {
>> +				data-lanes = <1 2 3 4>;
>> +				link-frequencies = /bits/ 64 <1248000000>;
>> +				remote-endpoint = <&csiphy2_in_ep>;
>> +			};
>> +		};
>> +	};
>> +};
>> +
>>  &lpass_vamacro {
>>  	pinctrl-0 = <&dmic01_default>, <&dmic23_default>;
>>  	pinctrl-names = "default";

-- 
Regards,
Nihal Kumar Gupta

