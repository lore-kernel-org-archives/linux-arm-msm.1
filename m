Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341189;
	b=lbdLUSceG1C6PAOfjF1HaDXBa7R9XcDX+1/zb2yjq8CLjdaVt8ukwboErh2dvjh3gpUP
	 AXz2Cn7pDEDsj0UgxhIgsJZwBT6EwziKiU/sRcQBKz43zKAy7POZSTI8rzfFQQBJiXYyl
	 Qg3B+l4knLOq1VGAEJ7zMWVpjrCcYXDJQLGkg4j2LAHc2MuR15/+m94AcKT5G06CZQ2If
	 iBfUstvS8H1ifaw53hhyPL7J9e2Htgn5epczfHYcl4XxxPLKZIwHZ2gYSSVE5eYt02BpJ
	 m5MgsReHNUhfMVosl7dJBs6WLDkbugl4S1nmG6qZO35K5PWZOvMSgJ4vlBocK1gGfiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341189;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iFKuYrlnjo1R7ga8DZzb61n2zx6UvGJV+eqggRj1axw=;
	b=JrLzcYZCjZie/MXA//mmMVuJsb8IopEsM7kvxZnaZKE6rqtspRdVpDRXMefIQ6F5AmOJ
	 NrX7VfTuwRrGJE8Ghrujc6JmCYElDlBr2VYVSXV6qeOnjHvPjY4d9nwbikr3d6pfsEgYD
	 WqMCU1zpga6AsFbwQ0lSY9h5JKQcxZwJ4BmZ3KlepVxgrNtVRmdF+vI9gBbnqaBt2oIcm
	 c+b+zUkqkkilNcj0R2pkn8dNEsVrc5kXkXuJAgIqtHucRnEO7Ie8/53f7djXoQKEFz1aL
	 lm0sO1lXiTrtYpWP2h10kn8HyPgfkS1jNM19iflqrQW4KlxYuhNc1CqNInj7ZIcObsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="fU/DXDJe";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RpIeNjZ4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF399606A327
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:26:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF399606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fU/DXDJe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RpIeNjZ4
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1D3u3191778
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:26:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iFKuYrlnjo1R7ga8DZzb61n2zx6UvGJV+eqggRj1axw=; b=fU/DXDJewHqlBgKp
	2PKtFUxd1xY2TCxCS+nklexC+mTvjy1y44jXA5zesn/QSGzrwrFhCioAdwTF7a59
	POfLxnz0QhYofQBx8Rw/iB5uml6dvPWDv4jBLgzZUrPea2H5lKmYK61RIkJy5sXM
	OE9ny171vOevOHize+ExDzzY2JZh1oHrxCQtj3mAXD/D0T2SITd3BfiewpIcWvhL
	4+af+oe9v5qCOdv7iZOzpluztXrVJLkw8TWD0IPHVr8cF7kMheQrB0yG5r6YqkAn
	BujlSVjMoJ6Zw2kxXB2gMDV5D/FT6BUyHPVxih3OEWey+Elh5PkzWAc+f1uUyZ/1
	rtaNHA==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e1jp4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:26:28 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99f15942731so20302241.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 05:26:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341187; x=1797945987; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iFKuYrlnjo1R7ga8DZzb61n2zx6UvGJV+eqggRj1axw=;
        b=RpIeNjZ4FxgDVTp8dPbZFk0rZb2GwUIrexgh7slZhYuG2AzTx/j2uRMAP9n8e8TBxc
         GCbn7mfih+x5ptxM8+7PxnW6YygBCLqrnFn+pPAFrObddrGeyWtyKsa9iuhhqKAR82Ct
         NX2mhfLSeJIhMILVhNXKjAfjHR/Iupk5cBKJsm+jylqFsC1yXJzvCvVlA0u9I92VDsrh
         NQNksXHIWYopELaEPfIpKG9RIu0RPET6cE1ksgTupDLjy1Ml1FuBpu0HNArmL/qBg/O2
         vkWAT5KOWJPqnQUPBXtLlve/CO5J4qqhuye3hOm8QW8vQfdIJ9AtMZDzvSROQ8K/bxVb
         wSDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341187; x=1797945987;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iFKuYrlnjo1R7ga8DZzb61n2zx6UvGJV+eqggRj1axw=;
        b=OHHutG98XGxCeDynQOxYtipoapVIi0J84PLlXPCDaqhNwF+fvzrhK7r/j4k0m0YW9Z
         0wQkC+TMz/WpTlHVllZAbOJ3e9i78hMKQHsXAMKD/g9arn212lbfrzB1Cq9YGEBaYBom
         WxHflSEK1uxoAMvoJUQFsiQsrDJPn606/noYV0kwkRCTI80o8NyMi8yZEe4YLmkZYiKU
         xRGrilPHqWRrmIKsia/65To27736UWgQpGsmIa+CwTXlBc28Rth2/ClYrYhuFBDVOlyW
         LGHjc/Q60DCNz6fD+HI9cLGMjaEDsgjdaNPyYaf4t6gs1vvUS0jPK/Qka3wIgCDbGDL4
         M8/A==
X-Forwarded-Encrypted: i=1; AL+hErGwmqVGPWnH/51Gajm6I0VwAstifb+OcLlSTHu8ikwJsrRt9+iPWuvfF42l4Zjp94hA76Oa6yN0F9xnffBM@vger.kernel.org
X-Gm-Message-State: AB4q+uGZOfBeuPZ0FZa3bhaUZVv+sQ0EUav3WrTA/g2mVjB35pjSVdhL
	djSjUCoG8+Mk0DMqbm0OXyBinGwU3Qvs8CVT2yEbUisTKP/0X7zC6g35g6N6/NyBjWLyMKcz2Pc
	AOSGJVhnSbrPWkKjsYgxv8rgg1+m6EzY9Y0UCwFMSGQVg3Ja7f5WKEffZbnMKRpFKimGN
X-Gm-Gg: AZFdTZdKUjWAJkm7hRA5mESbXBW9gQWxeMA/fH4Kmd+C7GkBoQ1TV61hSVPv1k7FNND
	IUExQrI1546O2t7OpQIsHBqhQNy5OHdLuY0Y2V/tBzaXGv83RL1F0Oscrh1aUYhUnMv2HrprAhg
	xWj5hY7pwt5jV6D0ZniPhdLtwLV6iec4b8z8kJ91QAndCjrTWi3bjHe9s7FGpvKYQTJzFATCASu
	+wUxZVH+cmpX8+4adF1uazPH0BTWDiPkfuqjpvg8xkrILbQen70JYivKNqFPcNagPs1rCPxaBEV
	UEIUkpK6G9F1MFBz0Cov1wRGevHUVOw9MxaZc9ARyySg1Dt+eWWnxXM2Zb9pQpcaBsmKBTOOKOn
	//xaAydFSHn0qm3yp1ZwReuXAVycwlIbJcnBlH6R31QXrDr5+Oh5tYo0qsTrenMD0w04vaJY=
X-Received: by 2002:a05:6122:a5c4:10b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5f1a1773127mr779213e0c.3.1797341186876;
        Tue, 15 Dec 2026 05:26:26 -0800 (PST)
X-Received: by 2002:a05:6122:a5c4:10b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5f1a1773127mr779186e0c.3.1797341186426;
        Tue, 15 Dec 2026 05:26:26 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578d48e5sm57907266b.74.2026.12.15.05.26.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:26:25 -0800 (PST)
Message-ID: <0c59dbf7-7762-4557-9c95-77be6c909b92@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:26:22 +0100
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
Subject: Re: [PATCH v3 3/4] arm64: dts: qcom: nord-rrd: Enable USB ports
To: Bartosz Golaszewski <brgl@kernel.org>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Sridhar Kovuri <skovuri@qti.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
References: <20261013-nord-usb-dwc-dts-v3-0-bcaaf3faae24@oss.qualcomm.com>
 <20261013-nord-usb-dwc-dts-v3-3-bcaaf3faae24@oss.qualcomm.com>
 <ayEwQDyMEHBOSlkZ@QCOM-aGQu4IUr3Y>
 <4aa62555-cc45-4d64-a494-f8dd8053fc2f@oss.qualcomm.com>
 <ayEzBAA7oAjBbyXG@QCOM-aGQu4IUr3Y>
 <nlmvpgdzup4tny6c4rjyrewpp4kxt2fpqww4mnq7v3t4fqaw5o@4viomfzrlol7>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <nlmvpgdzup4tny6c4rjyrewpp4kxt2fpqww4mnq7v3t4fqaw5o@4viomfzrlol7>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX+fqExPZwhVjI
 w4me6tBSq8onxO9JATRNOhw0809koL2X8pVbf9xlhmlLKSfmOEcDrfJ6eSt8rrHhCzixxlo5xwo
 TAa4kqszLiLqXVIfREBtzsHtu1wHimo=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b214004 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=Oc0SUC3R9g7Pyr7gsVUA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-ORIG-GUID: 347vsZ4TYHULOZNbx5aOETb3iyEA7oeo
X-Proofpoint-GUID: 347vsZ4TYHULOZNbx5aOETb3iyEA7oeo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX/CxfbnNy1n5x
 ZzW6+2T+x0DOM1LGuEceCawL+zGkA6NQqK90dgvQ9aEcNZxDyNBQkr4/PfXvWAODwZTxIIE8GWM
 1hNpjuSoKa38a9bympewOQb44RWXmxj/LIhw8z7filsH56D7c7Z3Qb5Cznt/JDoCRo4c6Kd6UX1
 XwwZyIwHJXcaXy5rS3AITOS6GIwSBC+uGuENfGgTgcwW16Y8blfb07/pNzqsK1JDuWbCJ2USSmF
 dq8M0E3UKkU/l5vb159eLgbHRjPsIAj9BuE+5ylGIeQ4cLKSJQ9X15BWJ9T3WvVfK6xIwlUo5vK
 TEIFikyq33ONEmNJE9f5hz9/elFsrVv1eXgj77ikNM8yc9Wv0pRc+j9LxIrADHsWCeIDB87wZek
 AP55fRGiJAOvBhNY6J9V1gp1y2MY5XYD96edyjQ+bEbJjdnjusilyJZxHUisAbWLarL0st4LU2Q
 kQSzZiBQBqZr9SrRmLA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150053

On 12/15/26 2:22 PM, Bartosz Golaszewski wrote:
> On Tue, Dec 15, 2026 at 08:31:00PM +0800, Shawn Guo wrote:
>> On Tue, Dec 15, 2026 at 01:22:52PM +0100, Konrad Dybcio wrote:
>>> On 12/15/26 1:19 PM, Shawn Guo wrote:
>>>> + Sridhar
>>>>
>>>> On Tue, Oct 13, 2026 at 01:34:48PM +0200, Bartosz Golaszewski wrote:
>>>>> From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
>>>>>
>>>>> Describe the RRD USB topology. Enable i2c9 and add the two NXP PTN3222
>>>>> eUSB2 repeaters for USB_0 and USB_1, supplied from vreg_l3l_1p8 and a new
>>>>> fixed 3.3 V pre-regulator, and reset through pmau0102_i GPIOs 9 and 10.
>>>>>
>>>>> Add the onsemi FUSB15201 Type-C controller at 0x50 with its interrupt and
>>>>> pinctrl state on pmau0102_i gpio8. Unlike RIDE, only port A of
>>>>> the controller is wired on this board, to USB_0, so a single
>>>>> usb-c-connector is described and port B is left out. USB_0 is configured
>>>>> for OTG with usb-role-switch and its HS and SS endpoints are linked to
>>>>> the dwc3 HS endpoint and the QMP combo PHY SS output.
>>>>>
>>>>> USB_1 is a fixed host port feeding an on-board Genesys Logic GL3590 USB
>>>>> 3.1 hub. Add the HS and SS hub pair as children of USB_1, linked with
>>>>> peer-hub, with the HS half reset via TLMM GPIO 170 and the SS half
>>>>> additionally supplied by a fixed 1.2 V rail.
>>>>>
>>>>> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
>>>>> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
>>>>> Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
>>>>> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>>>>> Co-developed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
>>>>> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
>>>>
>>>> Hi Bartosz,
>>>>
>>>> We found that only USB-C port 0 works on the new RRD board (v1.1), and
>>>> all other 3 ports behind GL3590 Hub are broken. Sridhar identified a fix
>>>> that is to drive GL3590 VBUS detect pin (GPIO 169) high explicitly.
>>>>
>>>> 	usb1-hub-vbus-det-hog {
>>>> 		gpio-hog;
>>>> 		gpios = <169 GPIO_ACTIVE_HIGH>;
>>>> 		output-high;
>>>> 		line-name = "usb1-hub-vbus-det";
>>>> 	};
>>>>
>>>> Could you fold the fix into v4?
>>>
>>> Make the driver request the GPIO instead, please
>>
>> The level never changes. usb_1 is dr_mode = "host" and the hub is
>> soldered to the board, so the line only stands in for a host that
>> is always connected. No driver has a reason to toggle it. So hog should
>> be a good fit?
>>
> 
> Yes, I think a hog should be enough here unless there are objections.
> Thanks for the report.

Guess we can go that way

Konrad
