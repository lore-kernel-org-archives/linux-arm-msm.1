Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999804;
	b=RkWLSwrg0rYE5Ef6u2I+SimOy9JzEdhIivqqJcUOgVA+9N3I5jc71xAtnyDboq+KD5Tj
	 2Oi8ZFH7zzDfy07KGtfAwQPNx8ySMFxdtbTBg0YVGDaw6rCqnm4imv8CWfFDOmT7qGFyN
	 eFpS9VuIJlXXq8uSRZeW+1yVH6H5ZNwtS4TuQGK3B2u3z7e8noYOHxnPzIU2aXUqEdMuH
	 yM6CZ5h5toFxkPU4vSe0Pr5oqAurw4fEDTgXeKQ4tAP2P26gc2eLTLcg8ujEEDTi5uuzh
	 Ir/I4tPrY7ph8PzAdg88QtTCU79ozKd4B4Qv2Ewub0rR2ormRPMZQoF29NNJwAZFpRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999804;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bPTmIpBcA1lwYKt+OnqqQuh/DAZq8JpvYd8NKFIPf0Y=;
	b=jaUWh1QiADo87PkExi557vxotbL8tboVN0muUJTI4aBR8eMY+i2m88y4BziPw3L7ZIgG
	 AskWmHwbQTk1STNx/K9HiRPw1iF8ID/HTc2Ycf08fNB1hsUD49TZwZRXW2xJHQv/ALR74
	 JpF5OFNUCOIGN4pJLDEi1ABRhV8Ir2JrLggH+sFFBF4B6zSwSb3t0GxtZPLWgf9KTGoTX
	 LR8LL9mBBNfy9kaQyx1q3e/AuMScvF7okwwFCx97w1bteSoeXvHoLxJsEXmQuFTbXnsKm
	 0pbEGXZXLU+ARfUwlRRm2sBYfnqqNCnaFTz7t61SECowsjqAI/nY46BKADkqpMwV5NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="V/cGKTKT";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RZDK1Y3o;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54EFE606A682
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:36:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54EFE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V/cGKTKT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RZDK1Y3o
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pDU82380360
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:36:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bPTmIpBcA1lwYKt+OnqqQuh/DAZq8JpvYd8NKFIPf0Y=; b=V/cGKTKTR31JyF9/
	kqopv33wdH71oDwZNk7jryE0WGxQPgIZccLVMekQ4qwOML8q2mpGvi/l8qkbpOMb
	3og3BiYOc9B5XMhCBtgnucsl40VyP57liMhMm59gEaPXo3WUxhleTyGOT85HqKT7
	2Yqmbkhc0Xx3HJ6ML4e4H/yxP55c7ZhHFq37Gn89kzTmhhieVVVKa2FoQnWPygMz
	UGq4l9F4GNotX/FeXgsa0G4VjJXms1YUZTZYUS4cIl8+IZK/aSMhkXtsf8g4dMrX
	o/p9MFEqqz5I1DVrZC3DgXJ5g+AAHlJsi1PcXkic/fPLLSol8zzt8ANgFCAY273n
	9cMdKA==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fbasju-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:36:42 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f01662579cso61524e0c.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:36:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796999802; x=1797604602; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bPTmIpBcA1lwYKt+OnqqQuh/DAZq8JpvYd8NKFIPf0Y=;
        b=RZDK1Y3oovka0zX0vl9DJD4icAsk4PtIDocLlDAa0bxoDjdhvlxEh2JkuT9nHPqDyb
         VIk3RT5w/bl4sfehEG+rLCA6x7iCrCPdOyWjoQIVGj552jJCLA+0jvzfChlBD2RXGdEt
         Xw0nxLWYr3S85DmzQb94tqq9GLPZO2y7a5ZOFBgSh+2XNeML3q2NmXtw/nQ0oxPrCH6o
         CwewBiGqlq1nXde1P1ML6q7qx13BMnGVBqUtOfcI6cVnwL0YQ6/6Z8GZL93YQnoO/rQh
         VNu8SyI5SgupXpxi9RME9eU+UCeYStuSmucQlRSMrHHQpVtvyxO+oQLUykIU4SXFfZyQ
         WQSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999802; x=1797604602;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bPTmIpBcA1lwYKt+OnqqQuh/DAZq8JpvYd8NKFIPf0Y=;
        b=ctB1qkQ2W26nlnoGpAg8X9hqkca7vXBcnuFxktbfxGsXK6+QTDc2Xx7hfJ5RnKJXTg
         f3DKbMZsNI+eBqSYkBhEheEhQ3UxTdYfInCK1lVPv4ibvenqZHH65/bTWdUAniCwzrEc
         upznhEM3GEfTcExaLuNMjeKAeDWd9F34P+6dk1CP0qMfaxRf0X80r5CmGgr5oss4Y50s
         NKfJg+TjRPgEB7F7BGUCJRXyXxIpqG+XgsnkZgyu6b+A5sBkGGzEEb2eXVcN3P0Sg/0C
         Zf3CFQD1D+MWIjLyl5Ho5e/PDzKu1V1u1qz+XW5bW5AON/6ucp+yVMKoGMWiIwnYm7a2
         YJiA==
X-Gm-Message-State: AB4q+uElVBdLSLbhSjZ9t7tG0rIqzt02LU3/U1j7yU1H/5lAW1ayYAiE
	F0OvR8rTRbbeuTB7oEBTlMUFJVpNea2G7d1xwbB76tngZO9yKUn768G2gJB2wgxTWUR8hNC0rw2
	EL5RWBZbGMyhXTB0IJ8s4Qbiu1xQESyxwzrVKkyYwZ9WGV+PfFfc4uzun19RXp8vNdvQG
X-Gm-Gg: AZFdTZeVptNXGDtcul8Jw0r0J43B5/5/TOwNGiD8jXR12IxOJyPd/vo5zhGKp+rLc/Z
	jejwRMZvET8bzM2VJXPceFuGdTv7HBNwHv59JG5bhxKvhCFXCua22jciwTkxkYAJchL0Je1zVtX
	CITtgHSGZa+MsrPo3I3+fIwNYDgqwmUxJbSWSWH6E4qF7D6SJe7cSk4uhDMr4CH7B8BDak97OL1
	ddV/YDQuvvbMRC5CFocwRwjGt/N2NpxlwqT8rCBk/XYu2gnMoJRqARIu3mWcsRtNXwrVEYXjMG6
	ln+PfW7VeMdL0c3nhvYMholARpAQ7cOj0LEs0spVy3jTFOa8LWAeW0kFqY6SqmZ57ddlHFA+VgN
	SzOYdD8V3/Kd47qPvcMosG5tpt75/bX6GRghdHyi6MLnd6SvAvNgCbozMsVuvUxl8dLw6Iic=
X-Received: by 2002:a05:6102:a1d2:10b0:7db:38e3:e019 with SMTP id ada2fe7eead31-7db7c20a60fmr717384137.1.1796999801741;
        Fri, 11 Dec 2026 06:36:41 -0800 (PST)
X-Received: by 2002:a05:6102:a1d2:10b0:7db:38e3:e019 with SMTP id ada2fe7eead31-7db7c20a60fmr717343137.1.1796999801276;
        Fri, 11 Dec 2026 06:36:41 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a3c0a3sm560708e87.53.2026.12.11.06.36.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:36:40 -0800 (PST)
Message-ID: <7a1f3961-4e7a-48cd-b94c-bee632a084d0@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:36:36 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: mahua-lenovo-thinkpad-t14s-gen7:
 Describe WiFi/BT M.2 connector
To: Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261211-mahua-t14s-m2-e-connector-v1-1-396cd072727f@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-mahua-t14s-m2-e-connector-v1-1-396cd072727f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfX4BXHW9XpCuvN
 F2VJ0qYeK+djRujfy0xBa6kd42/5F9t60zX+Uz392ki1rKODdcmnR0QIYHGZQ0d/z37zCYla3w2
 ZiY21qnuazDdfL+fPA7gXnIZmLdVXeA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfX/nXMN/YsvCcM
 F/NnTPEQ7fnJQiEDI/GGevAFo63UOwvg2T/tNvw4iS2Nw/zheDvUTZk+Qv2VlEZEKFEWd98Q/dX
 oICdwqQtxeAD6Zx01eNwR4gdo1W7Zu4JANGzDO9mneobNlryq0lDbgje72jlm9JwJ+rabx4Sv20
 0Hb975SK4ZLBff2UlfdTboBe3oA1NaJ49CeFSy8eTghBRPbEfd0JZxpUiSn3vKJSDK+e2bfl2K0
 XkwEP3lbreBHWeql1LPVKWxEXjoLi7ctNXeP8A8btqhA3sy4k+IHVRWFNDEAnGj+qI687rhOeZg
 rvshz2tMzaXt+DogC4TBjZpvVnZ9HRpLM2+hiYm65ovy0IzL1YlqwVskv91HG259qOgvnaLY57S
 gyp+Hm+hLhd9nInVsYQNainE/S4YTjmgzcgOJcFMdnf7xlDszFJ5lkfcBcUpnqXLpuYUUPlg45b
 cQYSlh6pvHU6uQnclEw==
X-Proofpoint-ORIG-GUID: Aqkl7H9ZR8W9T9mjyX5wWb4y6IW9yRFt
X-Proofpoint-GUID: Aqkl7H9ZR8W9T9mjyX5wWb4y6IW9yRFt
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1c0a7a cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=a_TiOLde5Z6pRBcrM_UA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110058

On 12/11/26 3:02 PM, Abel Vesa wrote:
> Like its X1E predecessor, the Lenovo ThinkPad T14s Gen 7 attaches its
> WiFi/BT through a soldered-down M.2 1620 LGA module, wired to PCIe4 and
> UART14. There is no M.2 Key E socket on the board: the module is a
> shielded ~16x20 mm can soldered directly to the mainboard.
> 
> Describe it the same way as on the X1E T14s, with a
> "qcom,pcie-m2-1620-lga-connector" node falling back to
> "pcie-m2-e-connector", instead of modelling the WCN7850 PMU-internal
> LDOs as board regulators through the "qcom,wcn7850-pmu" power
> sequencer. The pcie-m2 power sequencing driver now drives the
> W_DISABLE1#/W_DISABLE2# lines and instantiates the Bluetooth serdev
> device based on the PCI ID of the WiFi function.
> 
> The PMU-internal LDO regulators and the VREG_WCN_0P95 supply are no
> longer referenced, so drop them as well. As on the other boards using
> the connector, the UART Bluetooth now runs at the hci_qca default
> operating speed instead of the explicit 3.2 Mbaud max-speed.
> 
> Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
