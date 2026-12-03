Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299733;
	b=S8IcGFy1tlmdzheBxm7mE42Evl/UoARRxoKFcd1Rr06CFZiWyGjLiklDObiRgbAHM2hX
	 RM6GtlEXAtW0nQDWX/gZn6dOllFMNSDXJBkqMkSdPPScH5d3e20fAZljHh1aU1zTdQrW0
	 90GfaOcQgmG77kXSMwFSkbojlJwGVpXIZoTpL67DybHQTKNorCmIdmhKXRqODS4cqKZbE
	 Bdlif2IlS10HEUKsu8EmuDfBbIrLtGKq12DcMyGpJy6rlpR0jFkGtE+HpGyORBDHn7rav
	 6q72iq28HPxdXOZCyxizgEsVeyvEzgkWjsDmq0BFSVoAR4D/YTr+vZbzWdSF7PEHYpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299733;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sPM4tLRr3HwMA+oF1YDIC62l3xl3fTBQ4SxXWmAnu3c=;
	b=jQIgQLjeyuFGq0SEcURsMeqPpMPnqOEScWk3ZLhDBTj1OjOQfytPI+iDRfc0uvgcv6nE
	 r7ANoEjLrum9ottIYmseF/qsuRWYY4q9qFHcEDXi180lccEYdktZz9ObN/OXLm2f71RjP
	 BNgEl/UdYV8ri4wehh/dVenIHS9sfEz4NhXR3tRxslBJEktv6tcXhBN4XnlL1cPIY5dfu
	 7VyF4vXuvlFVDeHt7/30CflaAkeSuUUblPCzPNjYGpO1MnyFRBhCp3ih0izIe++VctXZB
	 onfc1Q/mZsJHq9dTfXJJIcQcTfPq9abHhWlZz+3vV+LS8pH7590vOyCEXYvKwNis5ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GUCQER6s;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KecMfr4X;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B15D606AA73
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 12:08:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B15D606AA73
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GUCQER6s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KecMfr4X
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGAmQ1683692
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 12:08:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sPM4tLRr3HwMA+oF1YDIC62l3xl3fTBQ4SxXWmAnu3c=; b=GUCQER6smnjFmHPj
	uCuicqqoXFJGJXHXu+P1AyxjWPZeet9edamoUkLmt4SsbQ7j9l4UUTg0JiNQ6eA1
	X9JwktTOZa1NDiQtl9kdOaJlqFiqRUj+J9SWmmKfHhRVCcaTyQXniICOW/XMJdS/
	H3GqLeaaEfIhhXf6xhrGJtlLTu1aSBlCdCoASZzlsnV5aSfuASFCfk6N7a18VYSH
	9hYaw5AO7TOK3Msbk0guF3qRXO8o6D6J1i9toTviOd4ZZTYF3gFkLp5Fqdj1s+4l
	pHPU8+wwEuf8npijgV8Bkw2PqcHkiurSp4HbsnY4cpDMct4nEUla1azFNHgEsXam
	0OKBIg==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6durfyp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 12:08:52 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5ecba171914so778637e0c.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 04:08:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796299731; x=1796904531; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sPM4tLRr3HwMA+oF1YDIC62l3xl3fTBQ4SxXWmAnu3c=;
        b=KecMfr4XnBJJF0wG/EDcXitgsHdTnE7mcoUPslSembMxGeb27A7KiGEK0Aq/ERE4+/
         loqtH63eSdH4QMcu9f1bigQWogvgygiWHQ9F6tWGouf9AFkOo2kDzQ7POXRSOb8Ge9qg
         N6QfVO1B1Az0ePIuulL4x27z8+j38qkcetNTLKYYEA0aepGwoOhG5c0xqRMTxVWD+irA
         CePCBtdKQ1u3v/h5+wmpavgletEzWeEBYZIpsDxzkZR+HrIDcEjZQzKhP5vegzM3kYMV
         BzX0ExhTKhprNcO1q8I0ku9KT8yS816vb/3r2pl92j01PnD2iynY4UnUckgAwu16ktam
         HEhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299731; x=1796904531;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sPM4tLRr3HwMA+oF1YDIC62l3xl3fTBQ4SxXWmAnu3c=;
        b=eeLXcPvgeFRokOZVeRg+j1e+ZLEtCcaI0BPan8vJGWAtgAqtFpJfwNFjLHVshsEE13
         MbFv+FT1ImnDs3TMC3gwgRkptG44gsEL90JaU/0oOvqpSG5GeUn0GLR1CyOQqfSnDbib
         0STt0twvPeMzXsjpKrJyZwZyf6OMkZhr0KLkKGXj2wQsb52/fm86pn4LV88lLqgWVJ6S
         ztubf2KSDU42H0QiclyLj4gs/HXT1MnIOyBIBfjz5aBaMA68gZYxXJ14EPZj6njeC0pU
         JSxVIKHFhCIex5g8iZ3GbzMctURlupewoWDgrk4+k1uDPED3pS9+ph+0ffM7aJJDty/V
         PC2g==
X-Forwarded-Encrypted: i=1; AL+hErHi0bFMmlFqZ7li5BP2SMNvyYjhWu/iZlZv7T6kpldJKhSerEWNBLTcI42ioftLqpd5Wz3P8fM4wEv5GjzR@vger.kernel.org
X-Gm-Message-State: APuU4Z8tH3dZZ+lT1RmXM2SJgse+FA056cs9tYm6tj/O3MTdvLuL/MKo
	7+UeAFc9Y2X/GWqEDphhpBQq9BMLPLZRflFj5ddb2a7+96Th79JX75UDZjyt/Sv9F8qjs+MA3k3
	i9IQFIpfQkK6fFbRGTD2jne5HYdCs8dhMVUlWRR3Cs2qJRByCQmmaMFyqoF7sNGERl3Ts
X-Gm-Gg: AZFdTZfzFI0K+MzmLFNLdfvlR8rvMswUMslIth5tRhG9/Npn6ilB3Nx6kUDXG9cRMal
	NvfxsovH0fXT6KYBXJ3+XtGCqqQmzw0cOkYBcOQi3TXQNf/ZumTcSV7PLykF7ehh76zi9p7uPQu
	ibipJ7GHIAT6nyJV5WUEQu/4ME2HirCYRT9xPRg5FS8t0JEu/+mBMG0Xorq/r2og5zByMOLPhxy
	vbSJhIrCznLXjqN8IXPOoT72HliFH+szoFWGdw8u5e9yCyVeKVTp53pTk4fXTm0Vs18u+EaeUht
	DZHdKR9hhtwrCUOMGExemrPcWYqli7PoN6Uz9pOc+UIA20W87ZVeVL5jvNex8zPrnc/I0nMu6pg
	w5QzuMl0dDRQHo8mChkSlrsC1++6TGVf87aZiXJ5jxuB6pGlbYEXN32GdRei4pp54rEkHRg==
X-Received: by 2002:a05:6123:4247:10b0:5ea:a8cc:e6fa with SMTP id 71dfb90a1353d-5f00f8d8989mr701562e0c.4.1796299731400;
        Thu, 03 Dec 2026 04:08:51 -0800 (PST)
X-Received: by 2002:a05:6123:4247:10b0:5ea:a8cc:e6fa with SMTP id 71dfb90a1353d-5f00f8d8989mr701535e0c.4.1796299730870;
        Thu, 03 Dec 2026 04:08:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b001172sm1468003866b.79.2026.12.03.04.08.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:08:50 -0800 (PST)
Message-ID: <0b0cf9b3-4c6c-4b98-b62b-2c28072d8bdb@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:08:46 +0100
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
Subject: Re: [PATCH RFC 05/16] pmdomain: core: Support subdomains without
 pstate propagation
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Pavel Machek <pavel@kernel.org>, Len Brown <lenb@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Ulf Hansson <ulfh@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Mike Tipton <mike.tipton@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        driver-core@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261014-topic-qc_clk_dvfs-v1-0-3041b788e9f7@oss.qualcomm.com>
 <20261014-topic-qc_clk_dvfs-v1-5-3041b788e9f7@oss.qualcomm.com>
 <CAPx+jO8RgKnZEH=H5vD2PkXU=q6n3iApgQSgDyN8YcG=rvQ1WA@mail.gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <CAPx+jO8RgKnZEH=H5vD2PkXU=q6n3iApgQSgDyN8YcG=rvQ1WA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: pFpJt-h874N9SGTAxNcZRO-KIGPaeyTo
X-Proofpoint-ORIG-GUID: pFpJt-h874N9SGTAxNcZRO-KIGPaeyTo
X-Authority-Analysis: v=2.4 cv=ZsJ4uN7G c=1 sm=1 tr=0 ts=6b115bd4 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=MMziP-9YtKDh5qupjgYA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfX+DDZ+h1ipCcB
 yjCnT0McMUs6BtMTgRnRBq57FVkjj1uq/z5SeJSGe4TOn7FjFDYp359ut7z85x/CAW5Wd4ij/bX
 QG0yctYu22J7vkusxp2QvIuG2SNcNkuTttbK7We2ai8Mi0APyNHekUsOPVlTo0gFV+BLfUNNfaE
 98LA/z3YPXavKDVkNVrWhdVe+63N9L3GO1113nUGHAHgB6CxX+4GbbJaR3VBb6K8tcX75UFrrXw
 Ldz5D7m6wNkmam/MTxsluLnXDzQ1bPgM9pVjjiZWSM/pZTh+1aEgIh0jcDkOw7WTwNdKLcTdKy4
 lwtbQ/4EBqUVH3zYKhzivmhToeAD1aIb/F/dYYEl+Bc11kttenz+UL56lFLYJc/WL+rQ182LQf3
 kdtUunx6JJ3GxQCoP1Ah6QpXxFDFuo3B8BywKzzQjHh+AXIpGeoiqH3y1RDT12RQd+FVZ5UpSLv
 XsT9DxTvCnEwDQtZjTg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfXxP+Qt2xOcKDn
 vvn4Ua6sbMJxIsg0c2R16hJQy2TXhXbvnWWSt2YWfTs76X1WMoVAHx7czc26W8D2j7/P56t6dXZ
 Un1GJjAXVbk6M7qip8mEZiW3B/EAdEY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 spamscore=0 adultscore=0 malwarescore=0 bulkscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030048

On 11/12/26 3:28 PM, Ulf Hansson wrote:
> On Wed, Oct 14, 2026 at 2:21 PM Konrad Dybcio <konradybcio@kernel.org> wrote:
>>
>> From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>>
>> A subdomain may need its parent to be powered on without requiring its
>> performance state to follow the child's. GenPD currently couples these
>> requirements, so increasing the child's performance state can also
>> raise the parent even when it only needs to remain on.
>>
>> Allow subdomain links to opt out of performance-state propagation while
>> preserving power ordering and active-child accounting.
> 
> I assume it's intentional to do this on a per subdomain link? A per
> genpd flag/bit is not going to be sufficient - or is it?

Right, we have the following topology:

--------          ----------
| PD_A |=========>| device |
--------          ----------
  |     -------------------------     ----------
  |_____| non-propagating child |===> | device |
        -------------------------     ----------

> That said, I guess we may need a corresponding DT property as well, at
> least at some point, right?

I would assume this would be handled in pmdomain provider drivers
as they carry platform specifics anyway

Konrad
