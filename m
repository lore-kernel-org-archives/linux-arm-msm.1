Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894926;
	b=lj/eVq4yxNYcBMqgEMw9BzmnyPpTkU34Us7hINVo5VDkvkxk0p0uim0+jzZYSuFk51Fz
	 G4wCPy1d/6jBjdD58ZyQAJpxcv+rfwQ4Cn9+vSR3JqJzQ9OE9lhXuZTNb550eZhdAZxMH
	 uNTdOt6NV0MuFsQeLAU5q98h2OijLw03LKwqiFUpTm+N2iLF+T0WXCOxwIBKzT/vYFiff
	 B0PC9LG7VMnk5SwwSFSnUwMcA27v9rf2Fob875K9aEI8LftO+r+u5UwO1EFhnwS0Z12Da
	 u8RPHzS1gAMW4ibK18pDpa69Q198cOXTNcFMNGQ27z42v9LNEn+K0cWSyemcNmVLa+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894926;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ARQlQ02FaMHOaTFD1N6F/jJyMG8Go1eZZH1KK+76TtY=;
	b=Tl65LouAhmNfVFSMTuZKMJ+rhGgAUdGY6+BsfOJX+6Gx7qOsq692r6PBGxuhinwD9ce/
	 rVV6z04UGtEC4XWnKUDmAv73NVLmwtNzMzraTkfOGRsHsEfG5bljo+Tx8nUYLAIZxfKpC
	 Zignz5UzdPvbEWVuXnYo2XxwIorPFVpiMSu307wYYeB7nWqp+SV0S4sI4rRaWXajj9zZE
	 WqePHAzAVsIT+ti0O9SN0lKFrs1YPU52caAw40OwIrrTP28mh0xcVUVdoAD7BbFL0xjvh
	 zq4B+SNeZbSEu/3XK68hV8iNpqVtneLsmC6KMFau0L0CtK3GV1g46PRFh4Irk9wGBqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="G2R/ruIH";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H3mATUaJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C2D606A325
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 09:28:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73C2D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G2R/ruIH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H3mATUaJ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6W4lF3135467
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 09:28:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ARQlQ02FaMHOaTFD1N6F/jJyMG8Go1eZZH1KK+76TtY=; b=G2R/ruIH0+dmkjKw
	iePbB7osz1NwTeoMsRgucQbLj+5Aw/ClguRsEZlB2n3BEeRBGDfDVjSDAe3ngv7A
	w/Qj3VkpFz6nC4s6r7l4y5qZ1iPqwRd1vrb8eeHe7fZa/Ja1HSccIKUNrxRCSk3m
	2QhKi8CuIQDTktib++72XzfiWxKLHd1reVeHJ1TGbKpDxOzBHWl1NqhZBn2FC6fj
	+Fl8nh3Yf0m40bpWJoOu9vLopN35jxZPi/t02DpZPMoSsDZFSpZuqs38Qixirf7u
	mXFti16+rBYipxajDqnDqh/Ft6RkV4ya2q1Hw3c7i98lbFGfmI7Q8OFimF07oCHF
	KbMZaw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb523fe8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 09:28:44 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9495a4540f2so25466685a.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 01:28:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796894923; x=1797499723; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ARQlQ02FaMHOaTFD1N6F/jJyMG8Go1eZZH1KK+76TtY=;
        b=H3mATUaJQbNLzxR5skhF7IYeVB9iZdYcLIETZxM1UDkKjPThlWnFOtIFnKAq08p2rr
         IGNLIRDl1lTdVGopZN6WSXLO/8VZzddko+bl/W1YH/sgQgQSmdJLfzjH1hhyC3sRZatM
         J+tgc9l9/Jy6TAUAVkO5KZP9iUG6dmOIG2oImoz3KiZS0nqp6QJxQQmCFxrYnZMgZT4t
         e9TP8ulvu92Zos2OvSFn5lJoAxmZObg7M5CycZCi65Tj3BhZmiYbJ4+yRpW9dLlJ61gy
         HxDzxTa+bo3/WzEVE1p0rmSIDbnhsX60TL+x9VA2fIhUKUP5FMjvaFDhRN0exnuH/6ul
         bxcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894923; x=1797499723;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ARQlQ02FaMHOaTFD1N6F/jJyMG8Go1eZZH1KK+76TtY=;
        b=BPO9dmdvma9CJMlwMmAxMRHRbBLaAY0fJZvZFk8pxvWa64GQ/vesedmOBq9QaBfPZw
         /F7QgS+h6IAIzrkHwJGAE2pKghF4T7R/Vz3o5ZFdfp1JS2zb8Cxs4x0xTGl3bIlzISTs
         yO10QvgFU6PRFEe2JZOShG7hekbHNGy7623hW87JfdLDyIh1YVpW0XbJQhre5JTke7to
         vrbY1czJyH5mAInsuItnzXGyBQsP9Dgm1iIm/UyMxJGNvk7aC1KrFWLwSy9FFNVFLoJR
         IkE/ZI0iKL57ArRFc+HVA+s1WmZKCoddkYbowHI2IlJPu5TsoQ1EaKidZVHSmHRIMiGu
         6pWQ==
X-Forwarded-Encrypted: i=1; AL+hErEQRmUeoeFm0CxvZwJBDzf5WiwiDrTwICv+d6s7jO+wRjm7ns4ThZjD1JzKDeZ620GY3shoqmaUQtYW7DFB@vger.kernel.org
X-Gm-Message-State: AB4q+uG6wdAxI2GXakGE9PKP55yakDMKsWEQ7W3WrxsgFbZrCGd7XvgU
	i6pPDF4vghKoBF8NvvamD2h7FWCJD19UwVg6l0VQrGDEMrzXeRKoO7wA8nVjSrbTNISuEWUCGM3
	m2HwWzkMXzPEqJI6e1+XFCO8YETZin7cr7N4JZ3F8IX2gry8zpM94FpstoRjlUb0Ns3AV
X-Gm-Gg: AZFdTZddKqwxF2Gi58zSw4S5HPLa4LDH141tchi+a5XtzbSzyNYo5xK+F6RESqcdRRm
	IuQR6wqoNzPU4DSahHwplDaWsPcz0pm8RRbDIxhHXT3zFPTedG2imXMi69vSMSJOkhLSrrgooIw
	1dTPeK7STWaxr9ouLGdRlGrnOPGKwikjJUcIs30ldoM3fzrwZQeLick3zH7ray6//Gqa9MJKWtA
	FFhvF/ShV++z4VwlwOjuIO6MDZzYZ0H2eUMj+oMOxAf/h+c8/5lnLIvgi1CjSdDv3NT4kOncJAC
	lDHd7o5pEiy1xBqPMCzqPWq6BBd3OoucYkz7NYIXV3L4h4Mf+ZgIuw348EVKojow5gmbu1yQXYO
	iF4B9dWGmVNQjMRkyj+Q+NoJzv+p4BM0dE/4dr4xXdiV2p3jnJFa/wrel8spVUMipCSCfHiU=
X-Received: by 2002:a05:620a:a7d5:20b0:949:afe9:5539 with SMTP id af79cd13be357-94ac9346b2bmr603427685a.2.1796894923575;
        Thu, 10 Dec 2026 01:28:43 -0800 (PST)
X-Received: by 2002:a05:620a:a7d5:20b0:949:afe9:5539 with SMTP id af79cd13be357-94ac9346b2bmr603425485a.2.1796894923159;
        Thu, 10 Dec 2026 01:28:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66640960sm1551009a12.16.2026.12.10.01.28.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 01:28:41 -0800 (PST)
Message-ID: <994349f7-a759-49b3-9095-2faea7d1415d@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 10:28:37 +0100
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
Subject: Re: [PATCH v4 03/12] arm64: dts: qcom: hamoa-pmic: Enable BCL sensor
 node
To: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-hwmon@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261005-qcom-bcl-hwmon-v4-0-50b9a8c730b7@oss.qualcomm.com>
 <20261005-qcom-bcl-hwmon-v4-3-50b9a8c730b7@oss.qualcomm.com>
 <43a57f69-caa2-4943-90a5-729e0f378b21@oss.qualcomm.com>
 <3463f5b6-e498-4d06-89e7-8b0fb873f3da@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <3463f5b6-e498-4d06-89e7-8b0fb873f3da@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: p0Lq7xBa9XWUY2ym_DChWf8aABUp9F8W
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzNyBTYWx0ZWRfXx4AG8EdUtFzI
 xwCTXIzPnbL0oIQH0VVwnM3toZyZ76KdfUC6svf1gSo4MAtv4Y7wX8jRthjIKIz+nt7ZdKU2Fj5
 qt5EwYKepchZTMBFnv9z/vmPgw3TQgQu7eL4dIvlE4pUgNilz9K57SYH3TXbxFKSW4BGkutvXgJ
 eVSNG7sZnoag/oJP25zjPSWgqcFOPccjUbTON2gujvKGZDFcDswuFcmHzf2AYnL3ptC++QvLT+1
 tCJEfeGpmJccPRqP1xeetH81ExC4Cr3XZnHIrBZCBm9o1ylhf1N1E87oinqK+Yu5W3jO6f4Kaf1
 5r85lEDjU9q319agRmvfP2ZP5HwiTtfrwGPl1daygBYdCn8xsB56all+RWmRqJWASfJ30rwIg3+
 X/XiUdJzvc7W/Z7sKE7TF4XYDgQioTNgueash5DP313aq9n5IOqK2HcZ+akhc5rNCGH5s3huymc
 /ZjKp4RRNUz9C1Cydiw==
X-Proofpoint-ORIG-GUID: p0Lq7xBa9XWUY2ym_DChWf8aABUp9F8W
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b1a70cc cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=AW15i_MncHusRlzj4UIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzNyBTYWx0ZWRfX4ktfdhP/Q5kO
 GBm4XYgFZ+Y10swzSSB95/y0U6BVwZ/clJ3zNTj62L/IhljZqIPz+5WxPhpfW+SJaRL4n5TER8N
 K46EnJNIzxbSZFgHJp9zvLvfM8FEM4Q=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100037

On 11/4/26 1:40 PM, Manaf Meethalavalappu Pallikunhi wrote:
> Hi Konrad,
> 
> On 10/19/2026 8:21 PM, Konrad Dybcio wrote:
>> On 10/5/26 2:24 PM, Manaf Meethalavalappu Pallikunhi wrote:
>>> Add Battery Current Limiting (BCL) hardware monitor node for
>>> hamoa-pmic. The BCL monitors battery voltage and current, providing
>>> hardware interrupts when configurable thresholds are violated.
>>>
>>> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
>>> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
>>> ---
>>
>> [...]
>>
>>> @@ -674,6 +685,17 @@ smb2360_0: pmic@7 {
>>>             status = "disabled";
>>>   +        sensor@4700 {
>>
>> Is it not there on the 4 other SMB2360s?
> 
> No. The BCL peripheral is enabled only on the first SMB2360. AFAIK, the other four are used only for USB functionality.

But the hardware is surely there?

What decides that? The hardware topology? Please extend the
commit message

Konrad
