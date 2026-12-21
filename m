Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854156;
	b=c/5ozJ8o4W+CEq9kXvMDHwWldqQ1Lkvz9O/Rw6ZugwXwJhEI8UbGw2wOU1UplLyVh+aW
	 EWRd7arhzgzwT+j/jc30B5kwLJdSMyGl9xH8nUgD3JP1glTDFMC5YntgR7HzOPnsanzTb
	 F/aSeXQ+WW/IUIltMsDyvnoH3z1OCAf70OvgXrYkVNZO0fMgIShv/lo1yiAGNXzUoanCC
	 F0bkHgTutjNS9Pny34gwkXpLlnwWTeQcT/paELmsmJ97HJjMw+Rckf13OCqEXTuGrL8yj
	 upYjgOMLW29/kC/9naV2XVjj/4Z/9UJ4s8/RzuDpDqYCaQCBc0iP8Ns1nyEtGDnn4uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854156;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DV2q27Ts5WOR4/bNQqvsmJ9Wial90Gq2X8EmXZe9f0o=;
	b=2vbvFvax3Eb4gcUbxDuo+0kZJukOqavvXDtSnYFb0z52CFRzWydBHjbjl599m+lHF4Dk
	 B20x2zzvirh6C1pw3ObBd8NlrjuzxkSLkwVoXaql4aYBaXv+GWIi+TPB+VAKCFO+kDT1w
	 FhbBAiifKYUWWoGgubN/OOT3IGS25ZeNAiJ/rLAAkIfcAAf58/J838CpqRrJH2aAkzMZJ
	 gzt6lgq2M9gy4m2Sa1j7IkmVFwie3mAPNuJpZmXowcskyXVRvzp6jYJH+Ym6yRr5e4Fv9
	 ysCzyZfbdI2jMbaoIyl9oiDAKBejL9Mw9hSoXBoit1qSXRj8eLwaaymo1+QbCIPg2FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T3dyOxfb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fW0sYTxw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3704606A335
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 11:55:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3704606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T3dyOxfb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fW0sYTxw
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBi0HG435916
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 11:55:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DV2q27Ts5WOR4/bNQqvsmJ9Wial90Gq2X8EmXZe9f0o=; b=T3dyOxfbP38mEu+b
	+Vj2BAh1e7I51egvuLwlcEnVnhH48vgj7XEjUAhuz0gs1cYBa8kL0McXJIyTAJ8C
	jZj0TVK42hRLL+lpIIt8jhL9n83VwxWT/8Ws0enXmRo8B5R6YvmjMXyhi8/vHu74
	r6KEQhFn2186SkJnKgn9nZnSJadipbdvqCSkxgKxiag31XtGjnPjOqEStVwsDBGp
	Lz4P4lLIfCbg/K+5S7iDNZGLMYAxmPEWc9CnVjdlQCndz1k56VGZeA292WqRZWnx
	37vQHodXAATHWDZ87WsTPM68KPXK2lTK9i8vbOh7Uk05YF6z7kmvR2Y4+Ffaaex3
	M2TAeA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq3ge812e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 11:55:54 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b5dd3ea77eso3424141a91.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 03:55:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797854154; x=1798458954; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DV2q27Ts5WOR4/bNQqvsmJ9Wial90Gq2X8EmXZe9f0o=;
        b=fW0sYTxwMERqLPvOB7vwohz0MJoZjdCLL+W7xon4E7L79lzNdFbuRzrhPkT1Wci3LV
         /hs7c3lTA3nlV9N2WccPaQfFyIGsp+LyGoYC8NE3JQDqWlvCIvEtJ/5SPyMqV8CYwZoZ
         3KsRHkuKbGBHXGoEc7Mn54uveDT/ZCbBkK7dPIFn1Jk4s8Vn1O2d3f5RijCU5zWWqJL2
         CVuTTHYvRqWxZE+/kqMFwEP4sT9qXUyDeUGVjrVYL5iGcCTVbN26X042WH019s7gdHDR
         Ihonf8lOpylxUwgEoBt+C6qDhNld9QJWfgzxijIgCbf6D84FuMZEVTowwADd9EpLEcH6
         /bHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854154; x=1798458954;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DV2q27Ts5WOR4/bNQqvsmJ9Wial90Gq2X8EmXZe9f0o=;
        b=v7zyVhOMqpxo4DHur8MQ2eS+1dY4BxO+IaGaTcz7WhzPyLMmB7QVHKjBzKnWN+L2oO
         ISLZGlnQTdZth6Y1n7GSx90Qr37PLVrOO2uBrJEoSOnkcOjcjXTNEeIma9vpn0rc6fbx
         RqmEAeRumYLLgPdoMOrYCmwvYNFj+1QP7Qqpua7qPr+QQ45kCh8k2Pa81MmgLmspB11g
         EjEQ8bqSjrGL8xwsCrT0nyjdhY7uM2eByJ4JgZZFzo1U8jFBCviCVWyic9TKRc9auoGk
         KroleIB0o6BvuNjsh7QFnoVvS0W+vESUPbsHm8jAk6PA6LkKW0VU00+cngNv4bpk5k0L
         dF0Q==
X-Forwarded-Encrypted: i=1; AL+hErE6Mk8pw+0SGM8ofkX+O0kg9IelO/WW4Rpshh9sKxpBnBb2H4UgPxtHx2wx07MRaDiMcKiYjDAcjqvApcKx@vger.kernel.org
X-Gm-Message-State: AB4q+uGhj5nYeplUOvrBP8eNZQIAd0fGEU9I5WZeDOf6KIFOlDwKWCbV
	je3VMAUIY11ekgr7eGSNSYSoP7duObIRTF1xo8qc+JNPzsPwSasZI1Nc6OSISFsKbiSb0yJIRos
	JPvamal79zTXwlQvB7KdIrAr4TVpHwM0PI2QOnQNsncb6ldyhcj0wuLWbHZWanphtQinX
X-Gm-Gg: AZFdTZelY1/AaVNK0LBhz5M5hZLaUuL+ORGQOVJzC/wgy4h++Mt8/HGWdxr95OpqbCu
	H1E0vUG2slho85V6o3Xugr5L8wX7dmUn4cE4E9f1yryKL7Wh5ADGfHnwCRr+Rc9a74TdMiQVbOG
	dTWCvgx6i07o92aey8c6J0+a82JTusqQEY8InUOIxHc2OEG1ZX+P9ImrkD6AWgpcD88xg+Yc7Za
	2B4GMnk2/uNlXLqMyBU2MiDmhGN/nzHy03m7XYOR8YoKNACXZtFCBW0/30jxoS3H2XFpN+94Oay
	EjipUK9BteFYGqY68QDcrzU+I4KOlD0jS87epV6oI1aagYT+IijUxLQrkk77g+QxJ6/Grj8Kx/u
	keq68pxFvkx0Od4P1HMTl2juuJ95FwsTFBvRDV4asfD31E5zTG3R2dw6rAbeAYrkjAt7XNoknaK
	k2qpleQQ0//Bix
X-Received: by 2002:a17:90b:4f:b0:3bb:a7c0:662 with SMTP id 98e67ed59e1d1-3bba7c0078bmr328827a91.38.1797854153596;
        Mon, 21 Dec 2026 03:55:53 -0800 (PST)
X-Received: by 2002:a17:90b:4f:b0:3bb:a7c0:662 with SMTP id 98e67ed59e1d1-3bba7c0078bmr328808a91.38.1797854153076;
        Mon, 21 Dec 2026 03:55:53 -0800 (PST)
Received: from [10.206.111.19] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9edd7ac03sm4967216a91.1.2026.12.21.03.55.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:55:52 -0800 (PST)
Message-ID: <12b050fe-5b7b-4910-9ccd-1dcfd99ccb5f@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 17:25:46 +0530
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
Subject: Re: [PATCH 4/9] arm64: dts: qcom: hawi-mtp: Enable camera subsystem
 for Hawi MTP
To: Tyler Baker <tyler.baker@oss.qualcomm.com>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Tony Jose <tjose@qti.qualcomm.com>
References: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
 <20261215-hawi-maili-camss-dts-v1-4-7ab989575adb@oss.qualcomm.com>
 <20261219011611.77696-1-tyler.baker@oss.qualcomm.com>
Content-Language: en-US
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
In-Reply-To: <20261219011611.77696-1-tyler.baker@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: mN4UDoNUMOyU6lDTNQH3NILyZ9HGstKf
X-Proofpoint-GUID: mN4UDoNUMOyU6lDTNQH3NILyZ9HGstKf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfX95L61bSsE7w4
 /s1nRT+NvS1NLHZ9IZ2ZztJhkuo7PyJtUIMfOD0oBF9mlwp5iWK2/dvL2HuFke6wuLv+GQurXFo
 aEU8WY4+5VbS2TBtlU3PNCX8m79TpEDbQEDDvwaZsjMJV/DPNGR/19EiLaTyj2LXOToVTOSz9QG
 p2XVHpwImQgUc8zJMi00NPcaLW4I8l3LrlMMSN5dOjrjx0FVzf6B6uY5L/4W2ZDLJ1CHE5gDiwS
 n87c2l+aGWN7NNvxX3spxSry1G2M7wtF+JQWmeD8RY3hs0Oc2hTwNBW2VyR102hsTTCXtmjkjPn
 AvifPi4e6h9iQabnWWMTEC2eM638YK3mWKnjbnDEtF4a+b69mJvmtNydWBvok5lu6sGomfpVONk
 VhCKABQlRNGHGGfSD3/P50/Jx4SmyWBw3dc6ow0FL9B6TpdGiW3upYRb3mucx79nVWU4DD/yg0C
 BUTUq613FBuVxcIwr5w==
X-Authority-Analysis: v=2.4 cv=RecFmFtv c=1 sm=1 tr=0 ts=6b2913ca cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=cHuVoQywFmDqXmExK7AA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfXws9cFN2lO87n
 /5Fawz7+nxPVUWzZUFYcZqo75DixOWADVQYqkhkzuSJMp5a5TBNbb4xEHK2KBy5P+xJiY3Al6Z8
 Do2khXBpq2SY8Erdn/RyzytfhsepDEI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015
 phishscore=0 impostorscore=0 priorityscore=1501 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210030

Hi Tyler,

On 19-12-2026 06:46, Tyler Baker wrote:
>> Enable the camera subsystem on the Hawi MTP along with the S5KJN5 sensor
>> connected to CSIPHY2 through I2C0 CCI1. Add the camera master clock and
> The S5KJN5 on the Hawi MTP is not on CCI, so it fails to probe here.
> It sits on QUP i2c9 (gpio4/gpio5).
> 

Yes, agreed.

Hawi MTP has S5KJN5 on QUP i2c9 by default, not CCI. As mentioned in
cover letter, Hawi needs rework w.r.t. to CCI.
I will move the sensor node under &i2c9 and also keep CCI use as an 
overlay path, similar to Kaanapali.

>> +&cci0_i2c1 {
>> +	camera@10 {
> This wants to move under &i2c9. At 1 MHz the bus also needs the TLMM
> strong pull-up, "bias-pull-up = <2200>" on the i2c9 data pins, which
> pinctrl-hawi does not describe yet:
> 
> https://lore.kernel.org/r/20261219011332.67049-1-tyler.baker@oss.qualcomm.com
> 

We did not hit the strong-pull issue in our testing. Could you share how
you reproduced it?

For the 1 MHz QUP i2c9 bus, I will add bias-pull-up = <2200> on the
i2c9 pins in the next revision.

> With both, the sensor probes and streams RAW10 4096x3072 on
> next-20261218.
> 
>> +		clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
> Outside streaming, runtime resume of the sensor fails with MCLK2
> stuck off. The MCLK branches need TITAN_TOP powered, but the
> cambistmclkcc node only votes for MMCX and MX. Should it also take
> the camcc TITAN_TOP GDSC as a power domain?

w.r.t. MCLK2, this will be handled as part of the QUP i2c9 patch.
The issue is that CAM_BIST_MCLK_CC only votes MMCX/MX today, but it also
needs the CAMCC/TITAN_TOP vote, similar to Maili.

This is not needed for the CCI use case, where the CCI path already
has its own TITAN_TOP GDSC vote.

-- 
Regards,
Nihal Kumar Gupta

