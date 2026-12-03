Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299324;
	b=zTICB7DRsKqCoHqV58kpx18XBRspxMdkF1fJ9EM17WPQkjVLauVApsk+V9hN7DORU2pU
	 bhkYYjGCn4dO87l1n9IGc1FjogZdvGMwyTb0hQMomtCs0MNFFKX1d7OIusWgEQl+SybZe
	 pWABHlffut3glreq9tDUU6aa7jFNqyFUfiV145SajAcQe367XwWe5vVOVr4O8soQOY1Cz
	 +ggrKK7Hjj8qXW4TmpAJIp+Gurun9D8zeN/M+wCLtlxInre3qff9E6oWAe62jmxURgh8G
	 qUollGkV1AHAjiYlJzKRlpuRtcO+8WRFfL+R72pq6azM2XOkIV8/iPD3U393vP9JCmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299324;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=H9f0s/mi3GH07v5rmaQkjA+v1cxpFsb+T0JYbSGMlHA=;
	b=WnGVXczxbHxHQ91sqgkH4PHUZuH+9YyBlTx+aBld09jVWhJ9e6OwYbsUDiriPXXUq7Ry
	 DzNpXSBOeKhwD/uoNEJV22uytOKCnXXnE3xyuQWn6xxn/Wyh+zMsUh4C/flR23teC52Jn
	 Ah01PNm26M+NzB4rPGCHYQF86y88mv5ilOwQcTM4HihyYg6nGVgTazA5quI74hM1cuU50
	 z/raZg0//MlnAQvPMxVkL6GQa8whF3lTSda5IcztvuWg42stbctVzQp1IwzYiI/R9+epX
	 7FlVfdaZ/9zy1vmOb4hmTAa54poo4oVsWUEaHYbFfa5G2HVCZy5rhD8edenkoyTuJ9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QTK03Tjb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QiyvIrcj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 846A1606A681
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 12:02:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 846A1606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QTK03Tjb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QiyvIrcj
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AHFR41091161
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 12:02:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	H9f0s/mi3GH07v5rmaQkjA+v1cxpFsb+T0JYbSGMlHA=; b=QTK03TjbCZ4kyboP
	A/tJFXzV36EVWCQOZ5avAISduKHVplXsJTzh/pjFPdW3AoAPTBqvgEqLmvGATWHF
	RjnqjBvNok7UUwIUIAY5ZKuAyhCzGh7avuQuPG8cNXpx6H2o+MpHDBFzcelpMSCR
	fzsh+d9i6MRCPZfJ5J/X7qd8kWGYcqU/s8Pa2Tsk+dUOOGQRCCFaRrUDEt7iv0cE
	F5qarmEwd6ujgnflyvQkBNTDwD7W4jIw/iRl9U9lKuZF9Uvt4nECHQeE5GAB60fA
	fS3UKGGHYCsNoqm4tI3TE4MaQR8p9R2aGYx18NeeRPPjdvZiRIfcTSZH+sJ40CWZ
	XYqmAg==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jayjdtcxv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 12:02:00 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99e2ae86687so295326241.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 04:02:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796299320; x=1796904120; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H9f0s/mi3GH07v5rmaQkjA+v1cxpFsb+T0JYbSGMlHA=;
        b=QiyvIrcjFSUUJd2ZyqbUY90H0qMUCwOYw6o1M9g5sS7VH/BR9zSvCOrEPTfzcL9LS2
         tmsRtUNe7QgDH7Ckfg9SHk+KlaOPLEq1ki2hx7ZiIU62PyNbxZWG8M9McJwbRXEYI28j
         oY+6FNYHpB1re5qYbsaN1kk4H6M993wkXavTrbBNJ80/3DYdAM2IdJg0NPdmCeDqiuYk
         OhpimgDhG+CVF5c3kriiWUR5wceM6sEglXYGp4eY8mpenRYAoXMKmGUxUrQIPAcBrKXx
         Hz0Zgi/gHDRA4WhJSC1GidZaEsh+teAMMLod3hq7DzIPxVKf+HBXqi+oC7rqdqTw8+jq
         eyJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299320; x=1796904120;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H9f0s/mi3GH07v5rmaQkjA+v1cxpFsb+T0JYbSGMlHA=;
        b=NXRH+BV6mg4Ee5PiS74vCHeVZWpYUO3BLQBEp7pnIDpwaeCUt+6K0UjhxilOzTfYve
         6/bz5Fvv5ylmbZSQrvXxoBMOoBtG8R5OWW9jdG077GkIlpUB//gGEV1wFztC3LRFpxKt
         P+BAZ2L4CByNKyKPsQadFfOa6wlbvOsPgActjdqw1HOsRuf0TqmTcWIJiA6T+wqzPyrw
         fyPhaM0FO072UFDc084Gq97YJbuqhiG5uKBXoAMjSCVLbDvcUKIeMqQ6W0MDlxSoc4rE
         l/rMJHLIm5rVjYppPj+rDxKUHy9Dl3uPrRn4CUCFA6XJ5ic/BXlPFgmE0O+ggYUL6Tda
         VQjg==
X-Gm-Message-State: APuU4Z+LRllPAwKJN8vq6mManODryid38QPhQ037XTNeeACurRI9a9+i
	fXP6Npncwv0+cTTtberlemlvVxIZrU8ihaZu5sytQVlz5XDh3rGEHuLDekzgvbnfbVX1n36OmMn
	izFDoEojnUNRiXAgyM5YZKQDShAXnCKNA+p0ozCgmEdSnCD7fT8/d0QGNrRWlda0MF0Xv
X-Gm-Gg: AZFdTZcBK4/W3HwK77uhQQg8S5cHzMuLBZKL5CwFZRmFrK6PjIw0U9ai5rFroycFUD+
	b/+woPkLMIQDEbFzfV75CiuPTmOgiobYwa+0QpJyb7WZ7VoEfJsAbW5+Wcej3hicJRgEvUrTH1f
	Jhq384tBnXiyi7wykL785q7a6qjtYBqqpaoOMvNMjaKnjFNk1YO9hNhDsn0mpVJLuv2bGJ60fSL
	mCmBbjTRn1S0bW9Cgcvnb/VmWvHB7ja9L4WS/qCaituIxa+/kt9pTRvrKtA8JIdDHQWOMk9ORSs
	Ih/Mk6PfNQe30zVtOb6d/M61+HBbH7yFN+4e9rC/dOHoMtZb5BErq/J9oMtbbhCkyYk+pUGHy9S
	zN7pmCgCLImAZftB4B+Slnq3XE0TZkeWjTZZG1L+opPjSqrQNs/Bv26gP4pWqVfe8gkz3Fg==
X-Received: by 2002:a05:6122:3b09:b0:5ce:23fe:84d8 with SMTP id 71dfb90a1353d-5f00f057448mr925356e0c.0.1796299319986;
        Thu, 03 Dec 2026 04:01:59 -0800 (PST)
X-Received: by 2002:a05:6122:3b09:b0:5ce:23fe:84d8 with SMTP id 71dfb90a1353d-5f00f057448mr925295e0c.0.1796299319524;
        Thu, 03 Dec 2026 04:01:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea31e4sm1462064266b.39.2026.12.03.04.01.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:01:58 -0800 (PST)
Message-ID: <a929366e-f755-451a-ad55-0287932682af@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:01:57 +0100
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
Subject: Re: [PATCH] soc: qcom: geni-se: skip the program RAM on minicore
 engines
To: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Neil Armstrong <neil.armstrong@linaro.org>, stable@vger.kernel.org
References: <20261114-geni-minicore-v1-1-a825dd549664@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261114-geni-minicore-v1-1-a825dd549664@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: ozcL48dLeeog-EKmTeCJ7Z6eLUcN73ZD
X-Proofpoint-GUID: ozcL48dLeeog-EKmTeCJ7Z6eLUcN73ZD
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b115a38 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=p-5x9ksfg77sQSD2epcA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NyBTYWx0ZWRfXz4UKN0LZDY7I
 FReOwXkTt6qOU5K+M621Q1a5j3wxpfMK/ih4HwnN6qQrkNl9SFAJ3s0THaQt75iICM3nDFgT92I
 A8wayf6pWSb0IAoJZnl8iBHBbZWm/IA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NyBTYWx0ZWRfX3FSlFON6yboV
 vTPYEb+mcljsPGf0U0fR9oBXJ75l933GiDKaXzNOCcug+oP/Nnlmmg88QYSSCU1e3vUu2pFJePY
 1EY7aII7ksZfRpMKlGqSAUNvP96xKf5P6v7i6B5F/oXTiC5+G78k9uArzF2TRb7rqPIC9jLK4Jb
 nEXijGHfcxbDquBscgfQf9KN7D0x8CDmXhDsXXQ2xw92paqIbsIlzM0dDOGC96NSweKfu5ggucI
 TzcQMRvLlRKT+xpbGBnxt/Da+HLXQEjHIbCDS607t6ncGzhiXhzAT4vEbtUvtZiMaTbiR/qgkzY
 ajIBTsDoBiX8UfcXxnbQJ960VI3y1ihRU0Ecjz8cRDrG26dRZ6pN4IlJocgVNQ9t5SPiEqzz/E0
 d+OH5kQmA9FCH0OSTXlgfG5ixrJGkInpp/npyhvSDeEkX3VAnXLJY9oHMQXB9LBTR0CVufeE3w5
 7gIKfQIwYEP7iWJIiPw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030047

On 11/14/26 2:33 PM, Igor Opaniuk wrote:
> Four of the six serial engines of the QCM2290 QUPv3 (SE2 to SE5) are
> minicores: they implement SPI, UART and I2C in hardware state machines
> and have no program RAM. Their SE_HW_PARAM_2 reads 0xf000, i.e.
> GEN_USE_MINICORES and the GEN_HW_FSM_* bits set and a PROG_RAM_DEPTH of
> 0 (SE0 and SE1 report 0x3fc and 0x1c8 and do have one). The loader
> refuses every protocol firmware on them:
> 
>   qcom_geni_serial 4a8c000.serial: Firmware size (444) exceeds RAM size (0)
>   geni_spi 4a94000.spi: Firmware size (442) exceeds RAM size (0)
> 
> On such an engine only the register configuration part of the image
> applies, and GENI_FW_REVISION and GENI_S_FW_REVISION still have to
> carry the protocol; U-Boot's "misc: qcom_geni: Add minicore support"
> handles such engines the same way. Detect the minicore bits, skip the
> depth check and the program RAM copy for them and keep the rest of the
> sequence.
> 
> On the Arduino UNO Q this brings up the Bluetooth UART and the SPI
> engine, which were the only engines the boot firmware had not set up.
> 
> Fixes: 522bfb4f33c0 ("soc: qcom: geni-se: Use HW PROG_RAM_DEPTH to validate firmware size")
> Cc: stable@vger.kernel.org
> Signed-off-by: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
