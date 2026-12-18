Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599478;
	b=xtTJ5DvZycItrBKhmYMockg4lVuSooTJHkj0nRLT4vZrWy1sU9lT2soOJd5EsGl0xuh3
	 N/nYUhqwZFDWzmKSgnBF9Fr0vaejZ8iyhyI4pKaocuDT9N+zLuAJcbHc5crBCz7s/xpRG
	 SR6KO3IsAn42tN5jNXHU7C30sTtwNGaJUG+YpGOnLAb3Cp5W2uFF9WV/8DgupMCVtwNLa
	 5fa+NTuocrOPecLfBzlFM/sGmOkNvtS88Y3ec58EKl62MKjnk1+a5i4CZ/Dacer5J6r3L
	 L1MX1kru5udhoDPZ34+t1eGjhDWXV61AMheD1i68dAmbw3IdW7hdbM0FCSOhrwlSrpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599478;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9IvMfQZpvvuFwwpkp1sLQ5KnAWnb9w9oajo6wI7Pn3M=;
	b=RUGuPqB4QGV/7QY53lWwhjMJIXqr3FegMASemo6d82dTc9WhogYLTPCBN7jHbHh0G/mM
	 sk3/7R5yTD3GuDs2T6qwCZNrOR3YeUes6D3hbh+MHv9Cz0A32+Pjkeve4E3m9CKUPJpic
	 1TXLlcS1DXjUb+vj2qBtLuVZm8SiHUYJbd+1mrk8zKW4mCggB+6AAsUWUmAymv/X/HuTP
	 eym121NSIj59bmZbcmycmmQheOUilkEYcfmsaMdf6LPpJIUlvu3zwCTjRHsQ9uC1cMzxP
	 9Zj65IwEUOvqtP5yjVae0BqSz2NGCdYv/6RaxaS7aq95lWvnZ2PDc8hc3KritADYmxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GiwWWFHr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XY3BJ6oU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 273BC606A692
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:11:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 273BC606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GiwWWFHr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XY3BJ6oU
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfdlD471304
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:11:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9IvMfQZpvvuFwwpkp1sLQ5KnAWnb9w9oajo6wI7Pn3M=; b=GiwWWFHr343/W5ab
	4B7X00RKtLOBPTyaQ4Bm+c7K0fsoGns2YyDs1E3q4uq+YeCWUq1Grr4PIJ2RW+88
	S7AsXJNxGzy1ar+2a3Ueg3aRq8u/AptAdCAiuhfjrRKZi3agwdBIV9hQlL4Of+zI
	qZNidstEIqtt2bJaa677wvUJTzIEp8mTrWuVnAtexqlRBKIpY6rhkWyIIQa/37fJ
	Ps1mnWVE68EDWMGge/NtfVRbhEFK7nePiSD63j/CkEeNjTDzPhaK4wQ+dUB5sMMd
	bNw8fOmQbqM5x5TZMRn4312e59No7s851/oMG9dazB2DpaYxVuGahHruBSwCKptG
	wuxe4Q==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjpa41r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:11:14 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7cc2c798d76so37825137.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 05:11:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797599473; x=1798204273; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9IvMfQZpvvuFwwpkp1sLQ5KnAWnb9w9oajo6wI7Pn3M=;
        b=XY3BJ6oUNqQkN46lTQaB1TvWKHHdw8dLopLI739/pyQrtzNh7nRl63WWr9POsO7RoO
         wzVOZjbGpMLSzSR48YF6djV8zs/0lUZaZ3RTP7TNZ84a05LYpCZIywrjy5tc8rMwGWQE
         QVQPPQHURPawIMZJdOBV1cmZS5tyAamnMTouz4w2RTTSxt5vLtw9TtxTS+K9goy6pPFk
         00Ekr502+wUQLlTHgOTSzqDL3MfJ64SxuXBXE5+/lSaLlKwo/zkYbEOZOFWuTyV/Vzcl
         NWQ6/2Xtly/IZRpfTfC2y+izA/hXIh9EEgmse/G18bL7CondimRpOiO9BwLxI3Pn7l0Y
         Z8iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599473; x=1798204273;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9IvMfQZpvvuFwwpkp1sLQ5KnAWnb9w9oajo6wI7Pn3M=;
        b=KCkOsk+ajJIxyjl0JyDbPp47mnX9Z4OtU1cTKdA67+OJYfBoTeYavnzeYDe6Pe8k/x
         nCv6lTP79zqtrtHRVvYZBCUohZUPUMgS5eDGKZuK2hCMYaaCsgR/n9Vzbf6d5GQUDcD4
         IUt3U0qhO4Nsh/N9EIKbIS0Ow3oTt692VQJnIeaxpue8IMxhZ5XPKFQTkD3TTPk6IpRl
         yd1IOw7W2+Gykx2CKa92R3VQTkDtlrZNeF4CPQLD9EdS+sDKeqlyxBLuMJal6YI+GzmW
         L5q54m/wHGt/XoYP8f2gHlb/pciuAbsIB8WVOb1TXkVB5251VokQs+XdwrNjqiPK14mb
         NO6g==
X-Forwarded-Encrypted: i=1; AL+hErFuhrFhV0H5sP8+me6WS+7ShygTrkI4UWDGvtr7Qk+ltUOZJXrGvBkY+UKQtCjydigguGSpbJYsuKXft+IC@vger.kernel.org
X-Gm-Message-State: AB4q+uFqUQZ9l5G2//6+WlTG08IZg9mmn30jLEVxvtrwc9ij/6h6swLo
	UPM/O/AT4NG+NmQIhfz3GYHyuj/AB7MfIwjHaML/JZQZsHWmETNVFsMtu10cAmMZfAI8Qb8kUmI
	bP5DA5cEgC+4zdI7pXIjSrbVwSgnbqRCYFuXiC2i8zb1w/Nn7WrxWa4co/IR/FHB0SgS3
X-Gm-Gg: AZFdTZcSaBwMERzepikELzQq6zTz3Ca4+xsBeKGY66/OZOvLJOlEKuman9eY2zn5SN1
	flLO/YiQxy4335h6QCLao6utWXvxdvHgMQ3L8JwBeMjpt7yFSd2uKHdoTlrV1xBgbzy0dvGm2k9
	hgbDjSA/g2M0rAlcZZOzZi3NsMw+bHSkwvmTlBdMEv2wFj0oPvwnjf0t6BOrOpfzdusifJUlNfQ
	CvZFESnn1eT6qYIMrVJVCFz6r1ytQf1g+k0sjhpWQ75ykj2fE6OJDe1ND6Sq1Hg01WUcR7+UOeQ
	bmYdAqZP4HBWdJR7HDsTlg2x+VQ4cdcFPuLTPTbhoY3NVPqZpTetejIp5q8+uAXLClztpAcmwQJ
	LD8dqa9RtGudgYFZCmcK5oYCSeCh/E4XHi1//44I6rabE64KvIxCeHjkz6lc21wKF/SNU2UGigj
	Sh6dHX3A==
X-Received: by 2002:a05:6123:420f:10b0:5f0:2e48:e418 with SMTP id 71dfb90a1353d-5f1bf8f6b7dmr2724153e0c.0.1797599473284;
        Fri, 18 Dec 2026 05:11:13 -0800 (PST)
X-Received: by 2002:a05:6123:420f:10b0:5f0:2e48:e418 with SMTP id 71dfb90a1353d-5f1bf8f6b7dmr2724121e0c.0.1797599472838;
        Fri, 18 Dec 2026 05:11:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c569682a870sm160134366b.23.2026.12.18.05.11.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:11:12 -0800 (PST)
Message-ID: <f1d45e77-cdd0-4136-b77c-b7e7e8fc31a6@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:11:10 +0100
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
Subject: Re: [PATCH v2] arm64: dts: qcom: Add PMIC thermal support for Agatti
 QRB2210-RB1 platform
To: Raj Aryan <raj.aryan@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261029-pm4125-adc-thermal-v2-1-8f405d9dac96@oss.qualcomm.com>
 <8ddb1fcb-5d16-4a58-8279-a8f574021626@oss.qualcomm.com>
 <au2aS7m7DrpA6B9R@hu-raryan-hyd.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <au2aS7m7DrpA6B9R@hu-raryan-hyd.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX3w7jM9kVn7vK
 Yz4U2e97/i301HJv3NqcFWotb0ycdVlaH40M/BobMKwcX0IlRjfup47CesQUyI8G4MWalu7d4CJ
 OPB4Hq42e2goDkyK3BtpP5WQARVdjA4=
X-Proofpoint-GUID: NIyb5w8ygjo1yk3Kh3Pbk-lx9lRC9xRc
X-Proofpoint-ORIG-GUID: NIyb5w8ygjo1yk3Kh3Pbk-lx9lRC9xRc
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b2530f2 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=fnr9FNEcw7MFidiveuQA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX/sk03PcIcCVl
 RigOh3ulTH82qnzryeGLbm23SGS7yE6+oQZhxyGlVXZ3YsN0+XTzJeVEQ0gJbikGIWIzp3imArJ
 23zjHLHISXAXs9tuGcuKir5RiT3dJ5w79hBwFAXnY8glyDcfRsbRMJLFE0wbgIuyv8SyFX6MxNm
 cNVBXZKSoW8wWSGZTYuWZZQf5iKOAKrpgGFA4IgtXMGwvI01whMsoIzd4sQWyqbN6JgTRgA8eeK
 LzmoGz7lAd37xwyLOGZPHFKorkOkICtydHbwIrI7jl2zd1gOExdkqR3EcUG4xzfbRTfC/5+9s32
 WOL4QsNx9lltv/XW29K2eh4+d8/0RFhg+Sc3AF00gGnLs31h0At2DrtsnaJY2tk/XBjpa0VrQ9a
 6FmHLoaR99+R8bPdsbheyYHUGRKojgVIGH9KaK7hxUvbqilXo2R/cqymoyJ1LLsQwTpBjynpirD
 2ekpDBgd3U9/gMbDewQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180052

On 11/6/26 10:13 AM, Raj Aryan wrote:
> On Mon, Nov 02, 2026 at 02:06:27PM +0100, Konrad Dybcio wrote:
>> On 10/29/26 2:47 PM, Raj Aryan wrote:
>>> Add ADC channels for msm, quiet and xo thermistors along with
>>> their ADC thermal bridge nodes and thermal zones for PMIC
>>> thermal mitigation.
>>>
>>> Signed-off-by: Raj Aryan <raj.aryan@oss.qualcomm.com>
>>> ---
>>> Changes in v2:
>>> - Moved XO channel into pmic DTSI file. 
>>
>> You only moved the channel, not the associated nodes, please
>> complete that.
>>
>> Konrad
> 
> This change is specific to agatti QRB2210-RBI board, if we move the
> associated nodes in pmic DTSI file, then it might get included by 
> other board files which might not be exposing them.

But that's the point, the XO channel will always be there, no?

Konrad
