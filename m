Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736131;
	b=krXAzyGPADf7uu1r7ModXe1d21C1xbG3hUq87mToVJe/h0gYDLL8xETcpg4FJ+dKZVux
	 f6eEPYklzZfbxw+2nywnNZ+aPlKyqQTV6gcgiKg0IYE7Ibo2PkrvmyMGXuxdLUCLrHl5t
	 dwWfVDIZwE6PYSCQWdN9ODlkjWCKRvQR7kjUYjbqhiberLN7JuqwwmwyuScDckhgcCH2A
	 fml+KjVJby0fXSA5CYADudcBPtxqY5lXYBp+nx+WNpn8E6x0hMVHD4hVsjxpRJfNhsIIR
	 +HGPuSQrXUHNKW9C5Kp9Adbgu0+LpzViwFTg0W8KeEgOZJ0x7NpQrImdW7013r+3CGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736131;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SXcwEbwxRGK1cmz5g0DiLzNISCC8DUc1j4MZchpUDv8=;
	b=j+Q755KJYe/zDh1IG2GnJezc8NUuy/kyElYpvlMLicossS7youfaGJJAcCionPaQ/O5I
	 6Q72QD1RIPh9vMQAgMjljcHnPz2ArkpZ6X/gS3B/UsUPeOxgGSHJ7Rdl7Z6WelXzmVX/a
	 xVTfZ0+aHmUq6YHVbM95o8kDRgCwWwYaZmNCbwRVja88WVgApxfqjLBY5vSayJ3GfBaww
	 jUX9yJDKjk7zNdYuNGo/We15KgjWDxPmWunLFyC6j9tHzxShjPaEfcJp8iarX1BLUfGxs
	 VkfHwVagFfa3eBTlZ3Mox+sNN7E4k1BCuDPekHYzYk63baVtpDdKYYplFQhOWGmZE2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VYaljjXh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RqVZI3Cr;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BEEE606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 13:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BEEE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VYaljjXh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RqVZI3Cr
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8DAsLn3649990
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 13:22:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SXcwEbwxRGK1cmz5g0DiLzNISCC8DUc1j4MZchpUDv8=; b=VYaljjXhbbEgT/tn
	pmYS3rRVp+qeOFMuoGR52+4ZmAgzpuxvriDHrQfPmhBymcCzkB7QwBg45taZgpFR
	Ls5gmG5oHI3qIKhwvmfPEMy2q1SABjkvZJAzeEmlYhvwvSUbo1zeH2e4qjuZDqpG
	3xB/fpW3s0Jxr0MYDm9irynD1lMXUcHmA4Z0efxAlAjf68QbhkBPFZ1PFk3uXZg7
	lCYZFTwOQ9uQNa9UUhwuKkCFKOja3eIoeu3Nq85GBlgLZOI8n3jUy15gqsMYC6jQ
	eKRZK6LVWFPU0E3kikI53Ll+K0HTWeHXGNRRdeXNERsv58UTK2MGEYNMBgUjNcYC
	aUaN4A==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jej2j04yv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 13:22:10 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-91c6c1e082bso15138636d6.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 05:22:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796736129; x=1797340929; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SXcwEbwxRGK1cmz5g0DiLzNISCC8DUc1j4MZchpUDv8=;
        b=RqVZI3Crep42ALmFqQmUcWHlzpqKi9uaxJfOrj2c9tNYVQ0wcDHfNf9UGOLVB6twFA
         miy7d/r1xWJ1Scgk9wWWMNl4CI/m7+ykolEn6jGVH/CtFrfLkFuGAgXkhdJ+gnHxrzW2
         pbaJ49OMgzkNeI5gHGmuR8zfl/QRAto2nle76cdGGXQjKMpSSdmBmhpkDFk/UWAByF0L
         nJ0XK7n4zDNkwtRJDWZMu5oeMhbqY5uXKF0uWLabqsyRCBKrDaIzC1D9ga5wEDIZFuLh
         yFTk79Lii7yWZR9WIaRApQYiOYfmqOYFdHPKItPJ0VTxu+3k+FMQ3piFIm32t2NEvAhd
         tHcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736129; x=1797340929;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SXcwEbwxRGK1cmz5g0DiLzNISCC8DUc1j4MZchpUDv8=;
        b=i0uYsN4DzFf7PjCYuwYvBBeEx76NXx7pGUQ73i4Rsua78lJ97hK/xAP35Ik37aVZ3m
         vY+KRfof/Jk3FuoBtJrmqVaOMFWeMltk8fpAnc7ZAlGgSIQlHM2Bgc/WiVE3Hhw0sdxA
         qMfcEiJhZHNAvS9LmEVHVoj9x4+tdfsbo+OldbtaNzva3bDgbCykX8hzbU2y/cZxCiQd
         Zjlh6ZzudGMG0H7AMf/K+BQg5Hp1zWrbcH+0z9+/3+iwSXBmfxP5VoeiSNnlirRmW7oi
         7vxjfa0039MOvf7jHRrtkNjlFbAGdhBtqi87vp05R+TlcRaXgM5yvlMtzVBAS1nS6UM+
         LSmA==
X-Gm-Message-State: AB4q+uEVRxj0DTHtqegrgEIvkQi+dVkXrkJYyVacEIZzlzphaKN/rhY3
	cBAoyjf6XGusBCK0KGFuJaqlGMfrFiuAfZDY6B6Fi16ItrGUTZG18tMOrFCI2Tv1zEN155okqtM
	Dd+Tlh+xaCY2cZvsPgmqkguhRZl+MihUNaoexLVyLDvUCE0qIXid7iXjy8GPDQ2tiso+3
X-Gm-Gg: AZFdTZcX1s5xxl8ZHbeeigXOY8iIO1aaR/JaOY2LU907E1pIQ20l2oNRnko/K/umA1W
	gqlPT/FKRxYfVIqDfV7BsLz+F03DSapHrim5M6Avx55XiYAU9k64kCuGRj6ZxLuW3hkvMr5Fn9t
	c6bBrxAwIcFWzoh00fmWFxbv7m8d2suumGr/UvpvomGHotnuF7wzEoaM1/3QTOi2RZJ52khqRmN
	AJmOZtMyyqJUXBhiVEj3mSRpqZumN5fDRDM/mVLwLY4astsfEC+ZTAum8vUQtybfU7GO7y745qS
	L8Sn5rZP/rGDDoV6Hd0WsScjOaLpoe/PjyjeQzGgqPPEEo/VWClnK1TMutI0yZn9g91zKznnPmS
	ihinCvJau5JaByHF/ZziLdjR2jAcVJ+V0rHsS4fyXdDD7goH6apMDFgV9DjAz4CFeRFvf1D7WfT
	8mG5CJkNOHDPz2Tfe3cWbO2pNXunVZqtbXkNk=
X-Received: by 2002:a05:6214:f24:b0:921:ded6:d1f5 with SMTP id 6a1803df08f44-923b4880e95mr36446596d6.12.1796736129241;
        Tue, 08 Dec 2026 05:22:09 -0800 (PST)
X-Received: by 2002:a05:6214:f24:b0:921:ded6:d1f5 with SMTP id 6a1803df08f44-923b4880e95mr36445996d6.12.1796736128578;
        Tue, 08 Dec 2026 05:22:08 -0800 (PST)
Received: from [10.111.160.67] (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e28c5sm113315706d6.1.2026.12.08.05.22.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 05:22:08 -0800 (PST)
Message-ID: <b4876847-1db0-4677-90ad-8392c3778f16@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 21:22:02 +0800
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
Subject: Re: [PATCH v4 05/10] arm64: dts: qcom: hamoa-iot-evk: Add camera 3.3V
 regulator and CAM1 pinctrl
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-5-dd77cb623734@oss.qualcomm.com>
 <525936a3-60c2-4dc0-acfb-3edfc7820eff@oss.qualcomm.com>
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
In-Reply-To: <525936a3-60c2-4dc0-acfb-3edfc7820eff@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 5Sbh4rl_Y50qazeBIKah0hLNnefQOERe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NiBTYWx0ZWRfX2gkpgqRyvah7
 KDPm9HMvh9b9eAA2OXuzIyi22li6Mjtb3dnpInXe6wcPCuDL9wjhUu0tieSdLG0dbvXyQtMj2/A
 Kd60KAfEj3ofhaxcZSvQ3l941xNxFKpOv54FHyNW6xaFmqMOXYvSbZezLfSLsdlNISthWRkZkHS
 Q/F2FLgcOinAU6mpPMNfqylLdVDUofI1rI9BVECOPERi83sQAV/MsUPVqrU42tXrkamcg7LjLzn
 1tXveNBwL6XzRUMnUbkscpDONzut+Fufaq3C8R0xb1rQR0A71a6eSF+/4XQJkRXgc0N2c9L3WLk
 Z5lIdePapZrmjikEvOzUWAlujR/v5T1F6cRrr+O5AdHHtjbBKh1/wBN9x+f5v96CvUdBcFCcuYZ
 3mFlFWmmOPouZqZoQ4OghRfa38RjBEttQAV2Jf1mgBajld2x6xoGrKgtiEnLihxwUojNkXZF3by
 kvBYno/YXqtEB9SJOdQ==
X-Authority-Analysis: v=2.4 cv=XI+l2ghE c=1 sm=1 tr=0 ts=6b180482 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=5s9V_fkmAsUg-sF0SRkA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-GUID: 5Sbh4rl_Y50qazeBIKah0hLNnefQOERe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NiBTYWx0ZWRfX1IpnmU4nWWET
 Q6of8r5YMqS9UvZyl3SF/r59Xfh+2CQNNGMpqCMtXvq4+YYprikiOuspVjDdLpq9VANxGZKUiqO
 nj+V0Y3mbZ1+crbstclGbee/7oa9sIc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080046



On 12/8/2026 7:42 PM, Nihal Kumar Gupta wrote:
> 
> 
> On 08-12-2026 15:53, Wenmeng Liu wrote:
>> The Hamoa IoT EVK provides a 3.3V supply for the CAM1 connector, switched
>> by TLMM GPIO19. Describe it as a fixed regulator together with its enable
>> pin state, and add the CAM1 reset pin state, so that camera module
>> overlays can reference them.
>>
>> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
>> ---
>>   arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts | 29 +++++++++++++++++++++++++++++
>>   1 file changed, 29 insertions(+)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts b/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts
>> index 561d16b64213e180a375b1f73a7590a827f60909..86f1f86d633b5d9aba1e0638694c0fd8a88ae50d 100644
>> --- a/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts
>> +++ b/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts
>> @@ -221,6 +221,21 @@ pmic_glink_ss2_con_sbu_in: endpoint {
>>   		};
>>   	};
>>   
>> +	vreg_cam1_3p3: regulator-cam1-3p3 {
>> +		compatible = "regulator-fixed";
>> +
>> +		regulator-name = "VREG_CAM1_3P3";
>> +		regulator-min-microvolt = <3300000>;
>> +		regulator-max-microvolt = <3300000>;
>> +		startup-delay-us = <1000>;
>> +
>> +		gpio = <&tlmm 19 GPIO_ACTIVE_HIGH>;
>> +		enable-active-high;
>> +
>> +		pinctrl-0 = <&cam1_reg_en>;
>> +		pinctrl-names = "default";
>> +	};
>> +
>>   	vreg_nvme: regulator-nvme {
>>   		compatible = "regulator-fixed";
>>   
>> @@ -1251,6 +1266,20 @@ right_tweeter: speaker@0,1 {
>>   };
>>   
>>   &tlmm {
>> +	cam_reset1_default: cam-reset1-default-state {
>> +		pins = "gpio110";
>> +		function = "gpio";
>> +		drive-strength = <2>;
>> +		bias-disable;
>> +	};
>> +
>> +	cam1_reg_en: cam1-reg-en-state {
>> +		pins = "gpio19";
>> +		function = "gpio";
>> +		drive-strength = <2>;
>> +		bias-disable;
>> +	};
>> +
> 
> Can we keep the entries sorted by the pin idx?
> 
> Rest looks good.

Agreed, will do.

Thanks,
Wenmeng
>>   	ec_int_n_default: ec-int-n-state {
>>   		pins = "gpio66";
>>   		function = "gpio";
>>
> 
> 

