Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602890;
	b=uZRgXsWx7c1slcAzGnLmLzf3A7bXYsjb2yTyP8fbgiobPS9+73A65Y+k4stWaJItx2TU
	 1FThlT0DOW3caXg2bI8/p+IxwS99v2U5MXrrHxIPLB+Ya5CO6PKww5S+Fz4KJlN4Y4D+r
	 13MpEiXOnIw9resqXPPuLKiEYnOtBt9ER1dJJTjdcyDv8mEYmqcMDSRmZhU9wz71VaS2Y
	 lIrXbbXcprPTAepPnMnXRqaYU5zgxRWHNMU4MP+W2kO5d2rkzFM/DfJfU0jttPPmKvn+F
	 l6h/oQLbWhNrHmVqbh5RtHuEQOHAe+Z13ed8mt3N6GwEpfjzox133dMzaDU/tG0jjzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602890;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zIg1z99IK3L/c1HH28GpgayZ110Dr2UP04q67OWXn4k=;
	b=KhlU5JT+OlCy2xe8aEU9F9u4BvLxWHVAu+LnwSZqFKypUUhgaT65CBMZcy1Rgm7Mmhcm
	 QSXhG7vGQPsdiFR7xPgqu2a1DyKb+a55h67ukM6KiWccP6mE+719R5WnBLS2yXfpzHk89
	 U292XerjWDWxijAuihRYnz/1OlCf32bSd3cJTGWX/CrgucdVPKZQWTwLua8LziRy1hmB3
	 KB6b/0Hy5RTqltu0f/0uO8sJGiA5CxJPwHP0N6p0nH90PS1SKHMuDhjN37gr4I52qP1Tq
	 /TAo3h06UWOEQAqH5+xHOWakVd1UoKaMXwhBYE501geVZWH9NbRnE/VJ3SoqZGqpjHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YmWEpsDy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UxqyOJxh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7964606A336
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 14:08:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7964606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YmWEpsDy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UxqyOJxh
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfo2N3235510
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 14:08:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zIg1z99IK3L/c1HH28GpgayZ110Dr2UP04q67OWXn4k=; b=YmWEpsDy1ktUDgEh
	T8OpxfAPgTi9DBhIwYG4p72ivln7/BIl/ZUbfh5M5aumrkU8yvAVaHHF2gyTzIeL
	sQXo+r2dH72WSyEzigiz+UK/Al/YOBQuZ45clbbugYCAbXzcXbODCNX+iGbsw3oh
	SsUgJ7KeA7E8RjDTl/v9DeMPR3UfBjlWelH94s1VDT+ovkArgsjxYeYxJ0jXvCj2
	UZk19HrufL268mWqE6OrgP6yl6oWs+lx2pMgpy/zpcsSkNUMiaUXZc+CPuO+MMX3
	8bARkKcFaVXqtGV7/KYBsGZl5+tDmOAsDLuib0EQ5Hqy629L5r0g44/Q3xQ8uPJQ
	AYryfA==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2rygx1b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 14:08:08 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f1d145a68cso3273e0c.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:08:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797602888; x=1798207688; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zIg1z99IK3L/c1HH28GpgayZ110Dr2UP04q67OWXn4k=;
        b=UxqyOJxhcJT15vjyX7mJDLwqb/W1x36Hf4lj8OzrEqq0X7ocUx6oeSYLgyEO63/rD9
         IPn1W1dDEOl+0JINJsk8LQufQtWB3KSiwCd0EMnXFol8FLjW6t8sgu98OfbM8Fw+D7qc
         PCcQBaAS4F6+l4zMrHkR6Cs4Xhp63fsY1vpQ5ygwXEY/AITAqcwIXIW5jjy7KM/V/whA
         kMOVgHtY3X7IEQ+RS5Fj3ZC7HyomwtsSSIY8ftTx6V8ReyHaLGXutW/vzthmwNDmpBWw
         vC5XWiZBJAw5CBwtDUcb0UMDDPA6DzcVWNzVQXDLsnrdPgOpW/4UFtJBxhnprS1bA2qH
         xArg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602888; x=1798207688;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zIg1z99IK3L/c1HH28GpgayZ110Dr2UP04q67OWXn4k=;
        b=edE/yRUMT09ld8TuZ3UAYAyFZpW+UD7JnQ0zXZ/9ZFfDo3JPT3iDmt9d1jVxpCC6MX
         slou+GzSvyrGzPARHlCzNhDy+icNYzguQri7RKrNxctsf5lLph1QAJI6qYjFdedxTaKT
         Ki+sSMp0kffqeZcZeBoiciTZqeBLe3nOkLbySCjUcyK0u/fUJAWcOt01iFY64cEHbM5L
         U8cvgKW042eDyThytfpL23rrljx7msFnufxLfzLzLskC8sLg4aLxM/ClWwaA1MCmYFYi
         i9uRGW6nNZ6GR0vtzvcGqZvSK6x+feQfMZ6wbShCZ1irES4Jk5+FtK2ySKPwYX/XmcrZ
         EbMw==
X-Forwarded-Encrypted: i=1; AL+hErFWGuqFXcGCxFBwZW72kTTpp727V4hq9VN8nAUXL8duy5fEf8lnMISh5o++Rj6VQx3ctCTYDW2RxIIhiEg4@vger.kernel.org
X-Gm-Message-State: AB4q+uHQToVt6choU6Ll8Ln/i6Cg37u/BjpGsH/Vme4zNUg6cyS665S0
	Aobq9VQRq0I/Vnw3uPIHDXoJsLuNg8KtqBmc2/bFHyOpqOLjFL5GganRQbx/zUF+RE7GVS+IIg8
	IjOokbipLZCkHQCOARXRVoV31Pgsny57eLCxKFuxyTEbZf6EtSvUpp92WWiWpGLZA+1yM
X-Gm-Gg: AZFdTZd9hHbPFK357o9RS1V4mkahDe/LR/+HyFo7AD7gCcVH46UE2SHdtTmNz4v14JJ
	y32ZVdkUwEx+eCjzyWZ1f7CCS37SxA9xkc0cQbXMlrAD/qxrOEDDSZEbBaPL5MbA2ak6dGJON3v
	bVp9MWMZSYq4wR7J0OHlVk7v1G+aq2MZlQ683Ly4JmcllcwEMFF1NpJgany3l32787/8rprlvvk
	U8LTUk1Ys03gxZ9A3WL1it1lSuFH/sZSEe9Lo4X6KTjS95gXF+hQaSoSRQ10wV3iAmgJosTJx1Z
	IaBMxyfmb3UQArKN+F9LExWxZWKv5jE82mulus/nIPUhTzc/3RHPGeuOOznoeWbzR4GLBySLofR
	vCAYp5EGKg9Cu+nq0f6UpZHGHIv9+nPIlPBHReqITA5ik24xXMkTY/sfQxKaKASL7zYUXXy6SyK
	WkPfFVLA==
X-Received: by 2002:a05:6122:4a1c:20b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f1bf8f8afamr2931116e0c.0.1797602887956;
        Fri, 18 Dec 2026 06:08:07 -0800 (PST)
X-Received: by 2002:a05:6122:4a1c:20b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f1bf8f8afamr2931051e0c.0.1797602887394;
        Fri, 18 Dec 2026 06:08:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf0absm264028666b.57.2026.12.18.06.08.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:08:06 -0800 (PST)
Message-ID: <98a78821-4403-438f-8d03-afc70033b3a7@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:08:04 +0100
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
Subject: Re: [PATCH 4/4] arm64: dts: qcom: sm8250-elish: describe the board
 keyboard MCU
To: Jianfeng Liu <liujianfeng1994@gmail.com>, linux-input@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
Cc: lujianhua000@gmail.com, Abel Vesa <abelvesa@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Rob Herring <robh@kernel.org>
References: <20261210025628.3190701-1-liujianfeng1994@gmail.com>
 <20261210025628.3190701-5-liujianfeng1994@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210025628.3190701-5-liujianfeng1994@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 60vAHPMghsYDCMPChNktSihhVbLyWbxM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX0S+EJX1XO1i0
 tDLMWz0Q4jYHKG217zB6U4kEPpC/8ePWBHp+X29SjFl9Kxua7hJd34Df/oIP0IJUsXPnEpgiQbX
 beNJqSqS3XulMRw/pcoeYeNlo9NnidzWz/JCeMFFScFMo4vzo5C2wkGfXI3F9QktebzwAWTTCXj
 CpMFhqnVDTDETMfnoBbMvykr6KWkUS22pK82Ui+t231YHGam82nQu9thcZDx3TCS2OQlbeMg+S3
 HnZl1bpWk9gYVE0nqS0pqp699bfqMArU5fzMz08AZ8zkfaGc7JBLvMVvzCMMIYi055NAgjtW/h9
 uRM3HRIMVxQ+KUL6Gp5jn8DaJ4i8WmsqwdmFn2Pe7ehUl6pLycP7iYY65ZfcN4RPbv2TExvgY7W
 f0mJ7q9PjfjgnK6cVkkWDUrSAPQgVHWilIfRClh8/5piGSm0AaCAUcTDAX1095V9Q/1ANri+sIt
 72aB4MWIy7YZXDnOXyw==
X-Proofpoint-ORIG-GUID: 60vAHPMghsYDCMPChNktSihhVbLyWbxM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX6v38NBQ5dFYZ
 knHVTcO2CEROx8gn1EozfjEcvJr/ZJoONJiVDwYzrXVGjelALTATUld4nipSmykbdOTNU4nIy6W
 CQ4730a5eDYKsYItDOgDVJYe2AfNj14=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b253e48 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=iW9w0Dh6Rr2iKeqXR0IA:9 a=QEXdDO2ut3YA:10 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180056

On 12/10/26 3:56 AM, Jianfeng Liu wrote:
> Enable the second USB controller in USB 2.0 host mode for the onboard
> keyboard MCU, and describe that MCU on port 1.

[...]

> +	/* Both MCU supplies use the same KB_3P3_EN signal. */
> +	vreg_kb_3p3: regulator-kb-3p3 {
> +		compatible = "regulator-fixed";
> +		regulator-name = "vreg_kb_3p3";
> +		regulator-min-microvolt = <3300000>;
> +		regulator-max-microvolt = <3300000>;
> +		enable-active-high;
> +		gpios = <&tlmm 127 GPIO_ACTIVE_HIGH>;
> +		pinctrl-0 = <&keyboard_mcu_supply_en>;
> +		pinctrl-names = "default";
> +		vin-supply = <&vph_pwr>;
> +	};
> +
> +	vreg_s4a_1p8_mcu: regulator-s4a-1p8-mcu {

This is odd.. please find a better name for this one, perhaps
including the load switch you mentioned in the commit message

[...]

>  
> +	keyboard_mcu_default: keyboard-mcu-default-state {
> +		pins = "gpio155";

The pin nodes are roughly almost sorted by their pin index, please
keep that

[...]


> +&usb_2 {
> +	/* USB 2.0 only */
> +	qcom,select-utmi-as-pipe-clk;
> +	status = "okay";

Let's keep a uniform \n before 'status'

> +};
> +
> +&usb_2_dwc3 {

Please replicate

5b3529401d8f ("arm64: dts: qcom: sm8350: Flatten USB controller nodes")

and see if the board survives a suspend/resume

Konrad
