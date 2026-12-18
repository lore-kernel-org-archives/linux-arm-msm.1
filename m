Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587884;
	b=MMtIy8ud+zQJZtx3+gLgZYxVaOTVr8vX1IwnEiHME9GzwPGYoTVCXkKflAVKi6hqdvQK
	 neRONnqSi9EupZ0saB75qNJpwjBb1ia/YDyFkkJm6FU6X2XbAIqEQAqgf0f72hvOqtCWQ
	 zPooLr3muUQtvkn9rvM2sZIjGVFOYuQ0O2kbdxfz9RN8DqNYlxRHR1bAHPFhZkylxYeKZ
	 /IXKxNZpMhBrZukoPrc5roTqpkvuMSjiECZW+56HEa3iqvYu93MFXTJLFxByS42hVgtQJ
	 OPCrpu1fVnjWsjPKqXFsPLRN/oSC+sqvoNPTsrqT8JcHjkgKBw6ZRBdajvp1vOkE8AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587884;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DqI1xBh9UMGOxfm0rRuyoRlwkthYrGlM1Y1CZYzKKNQ=;
	b=HEdvomtPGCIj8pIfhN7is66LBe7OIhg6+wQSXj5ggTjQXbmmZyeHuc5aIEqWZlFBtBW+
	 4ZOZlhAz4yx+imjNy93VdPeS41VFEWD4sRKIU/4Lh8iHwSBQu29AFOTCA7fCykUmO9rA7
	 L5M4mzbgm972wH9dOBt3EMXU6r7J/4DPm4A9QA+0DfZchM69O3zhQffaB0sVJfjkIcMjB
	 bZN6Ybuw/ybVIG9o5iuz48hVaZ2CuBcu1UB2SgYjYUX4GK2YivUmMDihT8dCUWZiMYnbr
	 CFxbCmk3oBk8OVdzifmmFxsdUP+mUf6btUIJ9fGPCFSeOx+kDgh1bXlm6oJIxCiGDDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GLQHKTZv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c1ak3MEZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC7F7606A333
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:58:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC7F7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GLQHKTZv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c1ak3MEZ
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q7qc479506
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:58:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DqI1xBh9UMGOxfm0rRuyoRlwkthYrGlM1Y1CZYzKKNQ=; b=GLQHKTZvU2u4rwni
	T4TFWvSvyxoh2DgsZlCiLuJ2p69Z7AWbMBhcQcQdPJUGf9mNeyb7eBagYI4ZZ4fa
	vf/U/G5iWSvTfZGmG0XOT3/3MHLTsZC2y4d6wkEXPOtxrhV8w+bNM5agd3QX5R1r
	4YDH63Rs1vBWokS+0d1Tgf5bpsdhU/r7XDbLml58DfFGfUUSBMsq1ibOTE1Oc3SM
	VuaIDbixgTM8j8xXzBR01ajUiw/g/B55oVVYhZtJJ98OndTTPhNsK21ZlFxu9N40
	hcpTquynVe8++9dXpwdaERaIi+XTS7ERhcfDQ8YXSvkZjofMoRENsHCGcdu5j2sR
	c1I2qg==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hb33j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:58:02 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921de0e4f44so4622966d6.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 01:58:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587882; x=1798192682; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DqI1xBh9UMGOxfm0rRuyoRlwkthYrGlM1Y1CZYzKKNQ=;
        b=c1ak3MEZIcHpinTlfyRVY/mvTc1sCtw+12XA0vPJsy9/wZe05+72t1/FasoRMXuFJT
         HMTs9ohbqRk3WUeW64Mn22cBYijeTAcXNTytC4t6g0/qY6mYQN7WjWXFfOcxiz/w5Al7
         7gGF+DQSSnelxEFFDALuapwdSwlkSVzQTqETYMBLkXSGmdsQSMR60Q7dFJRPpFIW/MhN
         +Ler5CXLb7eOK8RwKHmoEsvLO1EvpIqefQ9VDnDQvvvf5Qqfsjy13xFz4YYS+hiyqBjF
         5iUc64yv4zucTk2ygk45NbORMlFvvivH0EmYTMjjTsnYaoT07Dboh9hwIFOu1Lj+6lbh
         2qqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587882; x=1798192682;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DqI1xBh9UMGOxfm0rRuyoRlwkthYrGlM1Y1CZYzKKNQ=;
        b=hvYyI5fH7adjhqMkmxCznU8DotVmH9grGW63cxdL8B5VgrBpx0avOPRca+UngIoYWk
         CqYPj6n7HCofsHT4wrWxOpJkuXo812Rfei7Xtxqr/PJ6iUJAbE67Y08VAJrxcx2yE4GL
         9DbvKUDKU0uJqBGA+36UYM4F7i0tH4VPpjtjtj1U4lyaMblw2jQwkcaZoOt8p+qYj7P5
         QGnBoIwbBNOAvpYdU6qcdnPKOs7b5AE516ZT+FtLZHFv9ft7DG1nBArm5L6V3CUc5jnH
         Qo4dY7FPVT4z25bGRVGTnyikPP59GVa4C28NOOUU7IhHqBMa/4KSd5VKz3ma3sXHUoGT
         xkFA==
X-Gm-Message-State: AB4q+uGdXbrDBsSSM1ak9p0/vXkh2z4xMTZqFBBp2eTQsF6vq/P9BMG8
	GJy97CZpbw+3gObgCsrCy2zmxiitHD4uarAPt/0FpfSyhl7fwblhRh5HekoIKNh21gcb30dn7Jp
	c++0RIFYcWqMyzgrNYZXWeQtp8iOuhDHC7WM/GL4OlpcnYLfwnKj8eou2NCISFUAVntXw
X-Gm-Gg: AZFdTZe/hV6Rpp+VYV1XwaYU92DsUEdrurV0BPn2128Jb7UBVxHRUv/JRYIuj9iuSjr
	Qup5o5MK2G3Wjen9KFJkYbvPZYMHrFUlVilBAbzxJmpzvCOcjGb/DL1KR1Xwmcccug3LSe1k8iv
	oVDBRSxt4wJz6Jp1GZLykfF2P6/5HPWRHPSbpUCRjSO9NndtKNw799B3EmqNEL1pbm6/39u0nTr
	vo9Fa5u28Uv9Z/VKciNDgYZMvEOfbXP4r8TuUhOGMZtCdqToiEfwh0/WBcvQozqmdhdnhkYD2JV
	PyQM0jKNlQHlpXRvj1CxVMwVcp8GWsDclUe15tUWS2HqI27ZTLEW1vKUx57PBBGqIj30QRJOx0g
	IYDE5fR7bP9YGewlOv1X3cyQxNMvZodJNG6u4eyYFgTnE8z47dt7WduM6UvNfIk3po0r6PszZyk
	AcaoOvvA==
X-Received: by 2002:a05:620a:2409:20b0:94b:d007:1d15 with SMTP id af79cd13be357-94f0f040c9emr804486385a.2.1797587882043;
        Fri, 18 Dec 2026 01:58:02 -0800 (PST)
X-Received: by 2002:a05:620a:2409:20b0:94b:d007:1d15 with SMTP id af79cd13be357-94f0f040c9emr804482985a.2.1797587881623;
        Fri, 18 Dec 2026 01:58:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb4a3a7e36sm1563898a12.8.2026.12.18.01.57.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:58:00 -0800 (PST)
Message-ID: <6661697e-1d91-4644-8317-73547e37f198@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:57:58 +0100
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
Subject: Re: [PATCH v3 3/4] arm64: dts: qcom: shikra: Add the uart2 sleep
 state
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Xueyao An <xueyao.an@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261217-rb2-bt-fix-v3-0-e7cffd2cbdb8@oss.qualcomm.com>
 <20261217-rb2-bt-fix-v3-3-e7cffd2cbdb8@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-rb2-bt-fix-v3-3-e7cffd2cbdb8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX4hBXheeSlU6H
 uF2XpbpJJmXAFSfqhv+JGDiCB2k47BnPTDiONYeXepeG1G0OrYs0sVWXlZD5bsBaw6VBaCNvlLw
 LQaTyYM68nPJqg/OZE+Lb9B6PDeUx1LPWau84lGDY1c+wCS79HZevTk6k/QLznCVTeIDHvta2v6
 ydZAGztUWBCpNEE7Bso7ySijW6fovI+VKFa7sT3n1/ZNJB4lYUTxVIRpxhptF2kqtkeaO+QB6tS
 23lzCg8TnGnt00dbixWK124w0rjzPXgDvxNmCCgNA7opAbKN51hkriU8WZofgY1aqO57ddxXlEf
 X2YVPhdlWVCM9+jrxzBNIxSwn1J4jgDZ9xVo+6I3mGPNDGe0HfcN1gKkXwyYWh/YQdEnfK29Hvj
 vZ1OqRgOjJYLUk1Tv06kprAN4o6oDfd+op8FViRhndla4I8GOIMw3OcMmpjFvsVbUmoTegyRlU9
 Xv6fFgo6x8ZgdPaXqPA==
X-Proofpoint-ORIG-GUID: sfjzPCZ2npgcQLrWvl3QDrL27iURCOq7
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b2503aa cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=79uk6wlpNP8uZgNYfaYA:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX2fALJEwE9VQe
 Tw9G+2z52+HP1qTPDcFc/bdOsOya3Py2Rx+0q0vsCnvyIGfN0dqt/TXAhJA5zE4EgmVdi4HhXRw
 nOlM8UXjy52mVupqNbF0Nsvx1VP4Hu0=
X-Proofpoint-GUID: sfjzPCZ2npgcQLrWvl3QDrL27iURCOq7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039

On 12/17/26 6:30 PM, Dmitry Baryshkov wrote:
> uart2 has a wakeup IRQ on its RX pin, but no sleep pinctrl state.
> Requesting the wakeup IRQ muxes RX to GPIO behind pinctrl's back, so once
> the port is enabled it would stop receiving, as happened on RB2. The GENI
> driver now skips the wakeup IRQ in this case instead.
> 
> Add a sleep state with all the UART pins muxed to GPIO, matching the
> Agatti and SM6115 boards, so that the GENI driver can switch RX between
> the UART and the wakeup IRQ.
> 
> Fixes: 3e6a70436d36 ("arm64: dts: qcom: shikra: Add QUPv3 configuration")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
