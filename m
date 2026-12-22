Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933558;
	b=2jnv+m0HJgd9wiRWwHaZqYX5Ovm08lheZhijN4wulTeU//WBZvQUQ7/BhrrZQnqQ7ljS
	 Ym2zXjka+D7Deph73ld6msM0+SjcXjqizbuFbFxMemwpEjBqEiON+wqloPYi4SC1MoVFU
	 5UKXwlT4BjQ0JAL0hBhjGWm621ZAD1JKzVzG/qb9AKWFmAoIswsuhfY3dSVfq6IXUnhee
	 SD/SDVyggGecoyTVEQ4aGJ5xVR5jeTpRI1QRQGCvbDM7sbmgZLfKJjxRwju8EtawM8hZz
	 0+bsEcKkfbJFYapFJzhgqzmThsTxHc0vci2nr3MAXTxUi7aIIg6GZ6znLLPFEdKIfoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933558;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=QeWdJ+umtoVe9MnglHnSIu/xXOQ/cL994X4kPbHMKzQ=;
	b=T33t5ekuedsI6TQUVJBq/HbHxEIVFpml9HPdj8ORuOYafQP72g9lcZuHFTElGicK5LSf
	 e6PwmqH+5Vy8dDNaABjd4defSVjarsdoiYcdtjlfkgwdTUoGQBjCgtxjtJQwTN18z/n3P
	 9XtXbb/0rQYSNapZGHzG7QNunOJj3+U/Qp8uloNqdroKbSYJohdo3h5fixBvcA8WRAjM5
	 jIWwZQcQntxnsoiC55X6XOkQgCg+17GFqrQs/LYs0tDhrZtSApKzVYuUXM5VN+vZXYk1H
	 /ODHr/gXgm3m0OjzgEu6Rra8JCY5OeI5vnaUL5QccXd++shvPjzy2iLtQiCIAHWe2Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CMdqZ17r;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YauNXTbd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 579D7606A68B
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 09:59:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 579D7606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CMdqZ17r;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YauNXTbd
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BO3D010772
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 09:59:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QeWdJ+umtoVe9MnglHnSIu/xXOQ/cL994X4kPbHMKzQ=; b=CMdqZ17rRRsHVpah
	PE4QrtafyVv3EEtR0k90h6xHSo7yucbXXuMRhj1cYGR7350yC+J/KjxQXn9577uq
	Hy9WqjYCzUZrUU/10qEwNo2IOABEz5pn4yr+Q4luMF41+6VYjnFoUT3BqvzOhhid
	pjo84/D5XCsKbk8njSzXuhFRIBQ0/fVJEd846vIVXPJjPqO2m9uv/7kZdORcK5Nq
	iVZ1ipBew0/q7olxZR6JwGKY4Mls4MsbLnGqjBOCKbNmD2pqTUaRsbsrsJQvqtFq
	UhPtLwzVnyeUO702yHtx7vUDl+EsaIZEDDmUoUByttfjd/rkLhgLSo/U08seDNm/
	oAwfJA==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq63pktya-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 09:59:17 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5ffcf15feso411964c88.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 01:59:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797933557; x=1798538357; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QeWdJ+umtoVe9MnglHnSIu/xXOQ/cL994X4kPbHMKzQ=;
        b=YauNXTbdznApa+zyF+SNzucD4fTQ96qV63VTfZD10/WRqokF3sGS6zoOZrGnUIZ4hi
         2WvEXDddqpluJrcV13kaZwf2vEHkqSTD0s0wuU9NkEX/WgEadwTpqiP2hOa8XnXi7PVS
         CqyHGs/905Lcw0DK+BZZCoB5+o1uWlIZjSMRnRf0W8NU8WTxxOwylY0bYVDDRCFgEfth
         +JaBf9Hrz1fKgNUeEVBZSThXflO8mGXaqELGsqPJmfpCDX8kSC7HFSjB0Hz6dh82ax43
         IKloK4/mXJowpXfdYSA4BrdwJCSymlJj2KrVfBZAJXRyUfcQPaymVSPQIRRscfnS1Mck
         /c+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797933557; x=1798538357;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QeWdJ+umtoVe9MnglHnSIu/xXOQ/cL994X4kPbHMKzQ=;
        b=Oz1e6xHuQKHSfkXodvUQpkwIp1aW6PXOEZ2BteDxy5640ETXIXvYXwcuLT9UC5+ikA
         e0R3yfFFYIkAnmGz/yKdGAZdUyJL+dDKbrwiWMVtsHfdDeacaDZ9v2BuzHDDgL1nKSSl
         EiW+QcEFnl4ho8NkvaikTKfKIzP7xqFIZaO2QehdXTXBENfQ/Zjqng3u2ajRJWuf7V5/
         ttg0RAY41RASrGHLNfZ9TK27HzBXHKbRcAMQr397PjEu7HpoCvZ2QtoWtujNMISml8H+
         xmnSon7iDzMxgwWzc6e+aP3jvafqrqRgbqLxN1PAmRsb0ZiAoD8SF66+H0nXPmADx7+l
         D+PQ==
X-Gm-Message-State: AB4q+uF0tS8j5k7ewdokJN/S5EV23QEanmyBHbmblb2ZEJjx7mVkTULM
	U+POSpZncFZzV1+4FLfWqZBzExa7aVJbahp0BzeAZ+Zqz8gbw0pXK7kXIvpoUm3jBeTsFa/b5y1
	EJZEniRyi6LRZqLN/drG3oPBnrm7dYzoC8+uqS8Fd7hAH3w7Fcy42oNXk5yucJI1CJpg=
X-Gm-Gg: AZFdTZejh/sqYKbAa4iOSsJ7bivWdS2aq81yDoUdZj2Jx1YRBQO72rtkZgwGNp8+HeN
	b/YTiRBNwOZVRxmC11/zCaJ+kh33yqNDyZrk4NoGMvjD/amGPC3wIDz460M8ttV+xRrF6NuJVKO
	lVsZimyDf0POIUo6aN4I7go3nDKbGjfEDYNArGRRmAcM7pCQd506fCg93F3CB2iYBw0/E60Y5Un
	VnjwyWDHwoQoifuhyF3gWOfEJqcU1WD8TzvNBKr+tFgNr98vGzpRVMtDq7cy3eFJ+9kDK/5jshx
	xo27ggNuP0Ec8Ni0LGGdAjzwPjHZcizkG06mqhrgMy9A3gOhdmxvaBJqHXhhgOPSWOB5W9/N+DH
	7EDeM5NkV1BjhKf/mKo3gQTgaTNd3aqFxZIrpRIEVWum3x6T5QO9dFwxNNF1+eruRddTynBpSUQ
	rku0KRs0CfLjat
X-Received: by 2002:a05:7023:e53:20b0:1c4:6b9b:82fc with SMTP id a92af1059eb24-1c9b96cd61fmr1394869c88.32.1797933556779;
        Tue, 22 Dec 2026 01:59:16 -0800 (PST)
X-Received: by 2002:a05:7023:e53:20b0:1c4:6b9b:82fc with SMTP id a92af1059eb24-1c9b96cd61fmr1394833c88.32.1797933556155;
        Tue, 22 Dec 2026 01:59:16 -0800 (PST)
Received: from [192.168.1.9] ([183.83.141.68])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm31537634c88.14.2026.12.22.01.59.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 01:59:15 -0800 (PST)
Message-ID: <52a31537-4625-4f75-bf7a-676873dee95e@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 15:29:08 +0530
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
From: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
Subject: Re: [PATCH v3 2/3] arm64: dts: qcom: add Monaco Draco AC SoM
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
        Kishor Buchi <kbuchi@qti.qualcomm.com>
References: <20261126-monaco-draco-v3-0-0b603afa1328@oss.qualcomm.com>
 <20261126-monaco-draco-v3-2-0b603afa1328@oss.qualcomm.com>
 <48b1e361-abb5-467a-a9d9-1bd70d923c3d@oss.qualcomm.com>
 <3e69ddec-b96f-4c3d-b299-c92bfc1bb645@oss.qualcomm.com>
 <a813a0f9-080b-44f7-b9c6-7d4b5474db76@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <a813a0f9-080b-44f7-b9c6-7d4b5474db76@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Su0Fe/O0 c=1 sm=1 tr=0 ts=6b2a49f5 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=hswsA6fJItMrYz/mdkBbDQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=wyrbVMBTnxhzxqbEHcAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMyBTYWx0ZWRfX0J+eNR9zXC2j
 6WHT0wSH1tmglq4j08JId+jd56KgTrL1tV6X/o+Yz7+OEoyv+ORbzlaDyY0b5eeugqMw0YsAXY6
 0/TZaXGztm9cpjZ+Pkpe6hCnaNm3wzg=
X-Proofpoint-GUID: -E4qzeFuiRjzZESjqCmGscSmQZeD3IpP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMyBTYWx0ZWRfX3JkgLTwE/XCi
 6b3Jo/sNXfu+NuSLQ8hXxuGtYmVK9wUXoA9wjwWzbkEfNFFNhw6o6xr832HP1tL+CDXggoCwi0T
 tapspr4UBmb7i2y+/wW17S1fkWxWjODrU3V13Zs8VkBaGGUBcMpCZvqD7wAwb5jnkzl5SOaegtA
 rifMEBobZgg2ZFpEo1gNMtl9AGVSwFz2ie2UBYYLIDL4eFiD2W9dSeKp6ZSI+u61HzFc8VAynyn
 1g2qwt7OBdKb4xh5y7mjqotlsopYA+gDXUtY1aUad/Nge2l1EbBohEKJTNliedhxJINKe/QqPXC
 vsyARJAKugw+IFrBgrofiTWqowI/vLgnjM9WbkEeFzZwPsGuSm60eC863W3l46HYEU5uiplzzC0
 bNOD4+Ov6qsRIhIPJyfFPlvERWgyFiNy2Fiiqzsbqj4GXueyzbArQfrWcXIEt86zpWEfLLDV4KW
 k9mpin5TLs+U514/ewA==
X-Proofpoint-ORIG-GUID: -E4qzeFuiRjzZESjqCmGscSmQZeD3IpP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 impostorscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220023


Hi Konrad,
On 16-12-2026 05:22 pm, Konrad Dybcio wrote:
> 12/10/26 7:53 AM, Faruque Ansari wrote:
>> Hi Konrad,
>>
>> On 03-12-2026 05:55 pm, Konrad Dybcio wrote:
>>> On 11/26/26 11:34 AM, Faruque Ansari wrote:
>>>> Introduce the device tree for the QCS8300-based Monaco Draco AC
>>>> SoM. The Monaco Draco AC SoM is a compact compute module integrating
>>>> the QCS8300 SoC, two PMM8654AU PMICs, eMMC, UFS storage, an Adreno
>>>> 623 GPU, USB and UART interfaces, designed to mount on carrier
>>>> boards.
>>>>
>>>> The initial SoM device tree includes basic support for:
>>>>
>>>>    - RPMH regulators for two PMM8654AU PMICs
>>>>    - QUP firmware paths (qupv3_id_0/1)
>>>>    - Remoteproc instances (ADSP, CDSP, GPDSP) with firmware paths
>>>>    - Console UART (uart7, serial0) and secondary UART (uart6, serial2)
>>>>    - eMMC storage
>>>>    - UFS storage
>>>>    - USB1 in peripheral mode with HS PHY and QMP SuperSpeed PHY, and USB2
>>>>      with HS PHY
>>> Why does the SoM DTSI limit the mode to peripheral? And what happened
>>> to USB0?
>> Thanks for the review.
>>
>> There's no usb_0 on this SoC. QCS8300 instantiates only two DWC3
>> controllers — usb_1 (usb@a600000, SuperSpeed-capable) and usb_2
>> (usb@a400000, high-speed only) — both defined in the SoC dtsi
>> (monaco.dtsi), with the numbering starting at 1 as on the existing
>> qcs8300 SoC DTSI. "USB1 and USB2" therefore covers both
>> controllers the SoC exposes, nothing was dropped.
> Got it.
> 
> What about the other question?
> 

Port's mode is determined by usb-role-switch (and, on the EVK, the 
CYPD6229 Type-C PD controller).

Thanks,
Faruque Ansari

