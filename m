Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798872785;
	b=TPCor4/AaADbjVRcfClI0d4kd9NB4fFHEHswNu9hQmhVAnCQ8c2+S2qvb9pfJQ6uRYe2
	 sklSFmLZf+MbURLZeyM1JfhAZmJRR+ZDAR7V5TK/KAF1FlU/whJ0sp/Q4MlhdeYLcwEaw
	 u6AWViIpJsZ4N3vST7RA8nM8VXOE1tcCvcz9KvomKounGBtjBM5n/JQFIMPvCXFLfnULP
	 LmiboMlWXiaecTn+MkdDFZ1MMX9CMf32xA8KHqfmLC4uaRTceFUgSeRsqc2tSPJtZ4A0u
	 EiDKLX6u11LSm0Ud0p8APM8NQvN1LTXzQWm+9NqVEg0Ka0dQwhwthcxf9c7om5ft0uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798872785;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kRTA9/0f7PXsXvnAPgMStHgNXfpysMS2w6pOi2LI8+4=;
	b=rVi97UQuTNrW0z2+31h1Y2w51hrzh5Z9IFjHc2QSJHLgzrr4JoDVEan6egk7ZL0Gf8bq
	 kYbLspLsK9zFKTCIrdc6o73MMF9T9m04ZI4SUSfCQ15Bp8bTQfIWQ0FlIxM/Gvp0ZkH9g
	 OD45Rh73/EoMgDHTBiNOamHu8ckjFUjJcgwIQTc2jeIrEEMn5OvPEiiCzqgzVaGlkaINe
	 Svyf7OxSr92oGtlTlsbXuqIaaWXfzGpj9jxvhZNQQkAQhLfkbY+k7O46kMfWIfXOeXQyv
	 MR8ecByPLSaz6OOXNtCIfByHNAc5trVVCwRwvvtE0gPd3unYswmNcRpMsW7dI/fcYYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jCQMqvRX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ajGHUB9Z;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E66A606A31F
	for <linux-arm-msm@vger.kernel.org>; Sat,  2 Jan 2027 06:53:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E66A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jCQMqvRX;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ajGHUB9Z
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 7026me4G1111456
	for <linux-arm-msm@vger.kernel.org>; Sat, 2 Jan 2027 06:53:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kRTA9/0f7PXsXvnAPgMStHgNXfpysMS2w6pOi2LI8+4=; b=jCQMqvRXMcEG201Y
	z9sGHElUyjj7xHwImgA3//O7/dMZTYZDFBHkI5TojC9bpObfgXYVG9zsZzQ8HAAf
	x8U+GhZsKvex1fauJnlqimg3sUlT4+1qkY9SYyRt7av93RN/7mG1vahTzw0PdVww
	6j8FsuLkF9FKOWEHmy4Wy/cEup9N87jUGPTrKBLXiOVS9oeRau4sIH8FOAjuUV5Q
	GFX4NzIpgPOjhR+5EL3fM6wAsvtd6DPMnNUrrLSMry0jzLe9fvAOvrqfA9P8FOIb
	rQy7tW11FmJ4rpYU258pb6PtmUpqsGQqGNGGH5ldCxonlSvLpqASZfdekickHrnt
	uEouzA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jxsf308hu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 02 Jan 2027 06:53:04 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38d06971444so9462353eec.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 01 Jan 2027 22:53:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798872784; x=1799477584; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kRTA9/0f7PXsXvnAPgMStHgNXfpysMS2w6pOi2LI8+4=;
        b=ajGHUB9ZJsqij/gevZhnTEbA+uBTpoTA4hmgVKjTuhMft1SSWq2Gf0ihFcGR8zwOlC
         AAAuae6CpT8O2cDbdJ8kIkhDGA+J7drExsytQW9yDTGfFJOgGtm1kMIzgqKkWDioz6FK
         jw6Y40H0Sadc//BGLHvSdWhM6odblhEmHAek/1gKoYPM4m+WVeppYTw+gHYZk8Nqk5t5
         UcTy/qp1LQz+tPxf59YAPX4lSct98DHxQMikrPNtc+abuOwqwdRfeiUuIOEaNPeigx51
         xNKUC2XP6xFo0PtOxi3kHj44CUrZCMywmOW0Z67kmcjc+JMaq51wF1oQsKjK8y9lSoIb
         tUYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798872784; x=1799477584;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kRTA9/0f7PXsXvnAPgMStHgNXfpysMS2w6pOi2LI8+4=;
        b=o11uV9YoLOJ1i6zxavCAzkRiisXIccyCuQP3cW1IB5kd1fgP3LLTFAIKkqNxdTZyEj
         5yHZOFjZKN0KQRl9nxSRha+S91IwZZTzRYdXUcOnnDaDgnF9Yl0Uw3xuRFwve0U1Lpqp
         N6MhNd1JUnwz0NykYbw8qUBUbIUA1HNid0Sx+7kpM6JhjVY4eBog7NsPqTqmFscl5gIY
         bpVE8rthGYHzcVjk1uVlCqlPbmotkK7QuQ3c0ToxNQcj8eitRbP3aITCJuhFbLVxc1+/
         jQutKhiifil7xygl2+PBssQtFadA65NDZVu/VOqrCKcCK050NzXSOVLKni87VFEXW29g
         Yp8w==
X-Gm-Message-State: AB4q+uFPMUUIe1S/R5Ip30CHqeqozcu8qLXVcmhvxai46qiu74G7GABU
	bn0eOG2S2g0beZ+sq1Au4/4pX0iDu95mya4mtVjgSnlR0PUiBSYRsreQICHdE/OXt8BR2y3LDoi
	7zGafC1NB4QP0EqknCg11E1X/9CdA5ZwcutdDfy81DAbTBiddLVrdN5d5hLJBO458Ebk=
X-Gm-Gg: AZFdTZcmKfQorjv6v2wBWOQavhTwxhqdeEdcn+OtXaW65oPVb3p8mKIeO+1W5nzqlnx
	uPUMV6UgPGlAzJLp70Apc0u62g5TDPofUmxC21IZv05BUCkEDji4nc+BuplmUcEFGvIGdVxvRuq
	0eFitIq9PTaaIGn5O8VcGLgdDiQjDa9wHvSVQKpJQ8I9MSyj3piRjMiNVWx0a/GYEPHe9ih9Bie
	bBu6ERNtas9AhHOn3zbBPzMGCswqIlEAgiSQqLb9TFe3He4lD68auLtjitztMr8drhu8cWDhAQ4
	1/+B3QgeCuDfz7MdqyQIsTPl45MkmT/soSATPb6PMRkIYqKDeZsYf7kebMqrAg9eGVTZR4KV7IM
	6tpgaCdanqHT7yjINl65o0Ax7Bzqflh9vPZRs5oHbic+wdJchivUE0DqswgCLH7Oq9N+f3l364l
	jYZTJg9XSD6XiYv+tq
X-Received: by 2002:a05:7300:7312:b0:38a:bdf8:e70b with SMTP id 5a478bee46e88-38b278c53e8mr45403161eec.24.1798872783726;
        Fri, 01 Jan 2027 22:53:03 -0800 (PST)
X-Received: by 2002:a05:7300:7312:b0:38a:bdf8:e70b with SMTP id 5a478bee46e88-38b278c53e8mr45403114eec.24.1798872783006;
        Fri, 01 Jan 2027 22:53:03 -0800 (PST)
Received: from [10.43.110.76] ([152.56.8.218])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38da5a22b2csm14497235eec.24.2027.01.01.22.52.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 01 Jan 2027 22:53:02 -0800 (PST)
Message-ID: <ca1b0b9c-39b1-471a-ac73-8d83ca281dc3@oss.qualcomm.com>
Date: Sat, 2 Jan 2027 12:23:09 +0530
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
Subject: Re: [PATCH v3 3/3] arm64: dts: qcom: add Monaco Draco EVK board
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Vishnu Saini <vishnu.saini@oss.qualcomm.com>,
        Khalid Faisal Ansari <khalid.ansari@oss.qualcomm.com>,
        Dipa Mantre <dipa.mantre@oss.qualcomm.com>,
        Sravani Tella <tella@hu-tella-hyd.qualcomm.com>,
        Monish Chunara <monish.chunara@oss.qualcomm.com>,
        Ajinkya Inchure <ainchure@qti.qualcomm.com>,
        Karthik S <karthik.s@oss.qualcomm.com>
References: <20261126-monaco-draco-v3-0-0b603afa1328@oss.qualcomm.com>
 <20261126-monaco-draco-v3-3-0b603afa1328@oss.qualcomm.com>
 <5826e50d-d1ce-486f-a3ea-9310ea660b4e@oss.qualcomm.com>
Content-Language: en-US
From: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
In-Reply-To: <5826e50d-d1ce-486f-a3ea-9310ea660b4e@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: XCFKs-6VsI0ZB4FORI-4FAEA6ay_Rq3u
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAyMDAyNyBTYWx0ZWRfX5ZTtdBB9F6/j
 naRRVW/d50ifrL4WIl+kmZORLAzznpZxbUOT8hY6KBH/v/12k99N30fJ3wkQFQQtNK0XO3rt5d8
 K+lwHfelSVWUWY1iX80O/rhw7MQKrcuv0hEvTUnKAtUFajLy0jz9p2RFnVfbMpsj5x26irYl/W4
 0r8sKtDX9Co9OhBNc9C1lAjLhBLZv+scmMDmN7vsp5l8fSDFmIc6xnQcw6/+/ZUVwQlaekY/8p2
 /13elYd5htqjzZ5pEIBH/0jvGP4UMvrOzpkhMWj2inGepejbNFApTZo8SFVtGAGEa5Pv+GjNEXC
 PicQBbZyitN+l/9EUAwBFMyXvfrfKk+09K9hY6eOqveHSLc+vBHUUj9KOVySNwjZc3PuT/UTF9u
 JiTNrj0DjO/kl76tZvtpGhK5ABtmfX6J4wE5txYaOGdJxadEVKPExoHyqwGvGxp/mBdDioWIwoU
 1ZkrQmWtO5KqXOt3PFQ==
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAyMDAyNyBTYWx0ZWRfX64xU44m7bpwH
 6n6tolrq1wOGLyIzwYe2f2uM5Fr8usJVaSkVMHW4xIROPEyDKFGNwg54U/U69WpTH6WUATacz3N
 k8c5lxnA70FIL6QX9BK/9beMuCEUdE4=
X-Authority-Analysis: v=2.4 cv=INSXmQvG c=1 sm=1 tr=0 ts=6b389ed0 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=psM2usBM91ZymK12HFX84g==:17
 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10 a=s4-Qcg_JpJYA:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=jYvjVvsVEHYKiAl2ZLMA:9 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-GUID: XCFKs-6VsI0ZB4FORI-4FAEA6ay_Rq3u
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-02_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701020027


Hi Konrad,
On 03-12-2026 05:57 pm, Konrad Dybcio wrote:
> On 11/26/26 11:34 AM, Faruque Ansari wrote:
>> The Monaco Draco EVK pairs the Monaco Draco AC SoM with the Draco
>> carrier board. Add its device tree, describing the board-specific
>> peripherals layered on top of the SoM:
> 
> [...]
> 
>> +	sound {
>> +		compatible = "qcom,qcs8300-draco-sndcard";
>> +		model = "MONACO_DRACO_EVK";
>> +		pinctrl-names = "default";
>> +		pinctrl-0 = <&mi2s_mclk_a>, <&mi2s2_data0>, <&mi2s2_data1>,
>> +			    <&mi2s2_sck>, <&mi2s2_ws>;
> 
> property-n
> property-names
> 
> in this order, file-wide, please
> 
> [...]
> 
>> +	expander3: gpio@23 {
>> +		compatible = "kinetic,kts1622", "ti,tcal6416";
>> +		reg = <0x23>;
>> +		#gpio-cells = <2>;
>> +		gpio-controller;
>> +
>> +		keye-pwr-en1-hog {
>> +			gpio-hog;
>> +			gpios = <9 GPIO_ACTIVE_HIGH>;
>> +			output-high;
>> +			line-name = "keye_pwr_en1";
>> +		};
> 
> What is happening here?? Why do we need the hogs?

Thanks for pointing this out.
I'll drop it in the next revision.

Thanks,
Faruque Ansari

> 
> [...]
> 
>> +&soc {
>> +	lpass_va_macro: codec@33F0000 {
>> +		compatible = "qcom,sc7280-lpass-va-macro";
>> +		reg = <0 0x33F0000 0 0x1000>;
> 
> I am not reviewing this further.
> 
> Konrad

