Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595953;
	b=W5pL95UA0D8/dzlgySLuK4N141SEngoZQ8i+mYXOJEUQZCNHLFDI5tVqW2Ki7esMwERT
	 r3/VOwUd1cFR8Mqi/Vx67+Xs35K1RwEV+0GfrZ7viRj5a9Z1j1bSyugVm70QRz6qlCU++
	 Yd3ujRDA8gkRWXAKCQfRi8sSEtWRifB6JOa7qgwx73Pe6HfXFTu8HCeR6fquOO/flNdW6
	 WFWVV+rmqngKCOuPKGDt519LufvsXLTgwlV+Tf63hEOuoMntau7WDRRvkqIeQuBKHrtbT
	 CieodaLmTbe+duAlkXOkkKAdYDqO0SZnKU5r/rXJO8gjf9pcfjIjgLtfAFzrC1E1Q4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595953;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BY6ViNaNqfhX84zNdNYzcM41g7FkP7ARjyaY0TcLpdA=;
	b=j6qNNkYJxgGjkGGzsf4iv3HdCWrn0MK9ywcmKsLI9yj6NW0TFIqF2v4nRnBTE7rfkHG8
	 wGdS76s0nclhGR+KouEuReFs4WTsTJwkduIu7+lwD+jrrffKvWet0gOoncVQpsv2XQIxw
	 es8UzViAoFGj1Z4eh0ZxnRXNtm9PeIxuZjUjQOnVEGPVZhQ475bXsjbhuDpjyddjuyHx7
	 LH+k7gUfPP4I+Gn7bdg1rFhZXZIH+SSIi8yaih0/cKtZpxlmR1bUopHkYI87Et51YSs4A
	 mqgzby40B6/pABHqfRs1AfsKTy8VMqpSjfDUhGFJ5WVPMcA7fJs3RcYuI85MG8F9CFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XojyBbPF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h1Ngg1XZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A73A2606A331
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:12:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A73A2606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XojyBbPF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h1Ngg1XZ
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg67e2620393
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:12:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BY6ViNaNqfhX84zNdNYzcM41g7FkP7ARjyaY0TcLpdA=; b=XojyBbPFOk3naXtx
	rTepFGRcigd1pIIhnv2C7zP4wJVm5FtMbq4K27Ra41ERS4eqpQDFGYCVGSe/ujWN
	6FsFEMFNatCa+MJJfisaODNZ4Fx3tKHOctzl3SEPqcFcq/1bsXbZ3uW/GPhEoSyn
	y8H11CjQwJfRJIAGUO4NSJXlDUqn26z5cVM0eYyMDXLxnkKpIuLHKDWYAJXQqHch
	5OqWpOo23q/f6QCtGXuirZrwpdX9KK0+NpWE5GckasvoZV7zWqA/jxzMiFV7ijQY
	SzO9+aaxyhqfC90J/Q/zk4m3M/OnLbHuF/9a4Q6bnJ5g900btrbGG7fAubXWfqDl
	E8lWMQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7abm9u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:12:31 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94fb7740639so24939285a.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 04:12:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797595951; x=1798200751; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BY6ViNaNqfhX84zNdNYzcM41g7FkP7ARjyaY0TcLpdA=;
        b=h1Ngg1XZvMG8MvntgoyCF9WMerhMSmv6LQW/6i4vnaTm/0sWSSvprjYBDBL4uILPih
         XiWWOHCMSGVXJBlFPuR+dFJyUtwI0CQuNic+55Jf5c5y3kKNRY5+ESNYG5IJOhKINyLK
         VB0XQWvRhPGzWKsb+Cwt5jo7/Z/Zp7HnB20IorAy8USCyDXzINzmlnKhzb16SAC+1ssp
         rH3WEiaA1S64ohhSW6buY4lDlZcKZrKaBWo4OExL/odI8AQpqgSNAoAcU+RXYfeOUbwf
         e9WjFTP/1oRdSetctd7EBMOhG//2Dh3RFl+mcvP+ZMtiw6AfO5oGD/j6kNJdFiedUTly
         /+yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595951; x=1798200751;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BY6ViNaNqfhX84zNdNYzcM41g7FkP7ARjyaY0TcLpdA=;
        b=AR8fZy5JvwoCekBUuNltN0iRotnSLvxHGtpt4Nww1EQlmghyGWuXgpzwQpplZR7Q/7
         XThuGRr93XyzkpIDGv6WXhs6A2HlN6gkOHM4sxITBYHiDwNcH4vxXk1ZkyVNk16f9+Q8
         IWz37y2hGcKEEueofv83AInoxsR/Lv5z67IU8CXLJkza7yqCriau1jtenVmxsBs7EXMy
         wb3NQfRcDvHz1iHjfIR+LJuBZbOSSDSPCeRhz3hrjqsSp/DV1eKyPdYRR8P2bMqdhCeB
         DBMAQE1toIbM3xzxP7TSv4Wxti2OA5I5hzhxyaApHDZUpqRiTqxhLTS9cwqBBw9OCSfj
         cVvA==
X-Gm-Message-State: AB4q+uH/d2md2aFcAF9plELro8rS9gVk+YeO8kAxK4uVsEUpU8wDLJDu
	hf0uZUwyUXhLF+fc72cYVpiX/c1v4BXtd86Yx8cIp+47MFwzK548p8MyjQNvPZtV/TOFShSEVD/
	RRMLVIR3KWMY363oHpLUxTVtuQFW8PLiaDUTEcVR4bWDh8eA6UYn65HpebGaHANqLfjo8
X-Gm-Gg: AZFdTZecm8phZR4kTUkqAJ1QmLVFDKlgEGCiV/jb7AMWzEb53Pf8LjJ0pBnKvhonxhr
	7lb5Asf97fSYb8MS0NRvmEbeaTc7CBCgo89tm1CR+lLVSbxQq0YxhQEhDcG7ZjhxJPXYE+65C/b
	vuHAlWaRDQ3fhl4nV43o7ToOY6sa5MjUE4jDlfLSqfVdkcRrgXiQLbEdorD62Agm05Ye5IYJLyL
	/ImMWyW4FK6manOOjCBxWm7hDTJP7sjFgDGBeWqFEYF7VBdQHqVonn74XHj0UJD5nwJ6eqlXUmf
	b+H/Em+Lcd1LWHd+EbL+nf+flGk+JHIAg/w0QIojre7rGO0bAJSU+VftBsw+7BBBqtCrmwPorWM
	DubN8v6ibCw8P2g5ACSj92XYh7h6gKdrUeHdjkGsl/QaU0HUy2/cPGuvMXkyDsPEA9V0vhzTZBU
	PlDMR/VQ==
X-Received: by 2002:a05:620a:a52:b0:94c:8ecd:ae17 with SMTP id af79cd13be357-94f0c3d282emr885681685a.0.1797595950815;
        Fri, 18 Dec 2026 04:12:30 -0800 (PST)
X-Received: by 2002:a05:620a:a52:b0:94c:8ecd:ae17 with SMTP id af79cd13be357-94f0c3d282emr885677685a.0.1797595950253;
        Fri, 18 Dec 2026 04:12:30 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed0c13sm259184366b.63.2026.12.18.04.12.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 04:12:29 -0800 (PST)
Message-ID: <ee88a3aa-f6b3-41a5-8f8d-8690f7f8a28c@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:12:27 +0100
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
Subject: Re: [PATCH v4 2/2] pinctrl: qcom: Add Camano pinctrl driver
To: Aditya Choudhury <mail@inferno0230.in>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261218-camano-pinctrl-v4-0-11a73b40a6b7@inferno0230.in>
 <20261218-camano-pinctrl-v4-2-11a73b40a6b7@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-camano-pinctrl-v4-2-11a73b40a6b7@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b25232f cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=xnrgZaW6P_KsM2KU5EUA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0OCBTYWx0ZWRfX5xP1BojVcryv
 HLPYnCd4Z0ETZeXU9acK0zCt3yD/R+wEnp4mjIKlKQqq8C+N0yyyZl2o8At1Nxr7IEyULIJx+iI
 iwhQrq11B9HzKyWBTS4KKzGIGNVxsmw=
X-Proofpoint-GUID: 2xTWhynCG_Kt4xkbm3ahFR6RsfdBBPnS
X-Proofpoint-ORIG-GUID: 2xTWhynCG_Kt4xkbm3ahFR6RsfdBBPnS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0OCBTYWx0ZWRfX+aT2m1Sr89hE
 4UA3FDWLSXzsl5L2xB+4SCHYVV9+kcaWSzZY4vCmCMdZDItQXDR+u0/5PfS9naSBWf/d6rCVXQw
 lvF58ZYGlmWlL2+mIwV7nytxaGDs/ZYUzTiR9tXZIHjBTWqDLgifxR27pOLuDmrVntmIBjAAu+z
 SequxMPDXK+I5OmOFNjcEDeHfad1s6K1MFt6bOCizEW6Pv08fdwSny958qT1TPpcFB9sa4svjzH
 iy0n51xBpYIIM2YXxTollLrdjxR+RQXnO6X0PL5LtfhNXkeKd6TFlSQb7+avbS+Cipums5qL2P8
 QZnSmAivuEekwk7xHCy0lm7XU5i3UIwnTYugooKbLj4pn/IrB5ZFypeQ72vT1UdJl9gQsc8kPSS
 paBnVDmT3iueXLNrdKybhPyCHwDS56AJajLgLMcSG62ILHwCkzuCGFFD5QabI2gBMEhr8oTfF8Z
 Fx6s4rG2XZ1NwIfmZlw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180048

On 12/18/26 1:01 PM, Aditya Choudhury wrote:
> Add pinctrl driver for TLMM block found in the Camano SoC.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
