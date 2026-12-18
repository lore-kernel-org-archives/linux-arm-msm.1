Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589800;
	b=nEIQ8tvDtrFpIVkeA6fjCjK6mxCP9BaA0J42qWebvSExGS8WEj4XWwuDQEt8RLwSHGqC
	 tagdUUSNd6VjiWnLCGkIAbmG2NpYBb+pYfj7MNiOENm7sYDdP7MFmml2i5PTYVIZmWbP1
	 wHF3dijmRVxsLgk6tMlV/fzQaQ5Sec+QrUTxws/2xSdMQTx5Us+hY28ZVvESn4CncQei9
	 L8eWI2tM/wGXlxq/sAS7C1NidbiqNAXjOfO6sXqhkF1Hz7JqieBlASAPGvjAuuBMSWk25
	 /yYNhXtgjZ0GGxYa/QgsPeJ16uBZq4iLXsibEY6kim8qyjLbgJicFtuL7qTfNpwVL2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589800;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FtwWa3KQQxeT5Udm0nRF6g7DyUg91oUGyzTPzoiOLgQ=;
	b=yegilZ8shfqGPWIXkDAAHxA2NfusCW6ZeTaHSx5fiM+xEVT3Ni3TH7YJqMuonUMgo/5h
	 fPdRHb2L5gE1WAJNEdMIYlX1pZpRzxkxt0fdJ4dEgefc8uyUvP52/hxrX60eC0MMiZ4jT
	 ufYkNvbFs6ZjVHsbrfJrn6tN+tCfOsE0wiLW+i2Pu3TOI6XB7cyMYEXaGMoVHu27OpB2K
	 az1G9gooWRRKj3T3FNWhvsnV6X7Ol3bH9M66FEK+rOlH6SASPQ6X0PCp2mVgBp+HjedDC
	 DAdGzr5QuDo/iirKSPdztH9w+rV0LuEeKloJs8Axyou2whFUzRX9lzvvvjc7B4+Jx5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="jtbg/nIH";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ilsrB3S7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A216D606A32F
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A216D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jtbg/nIH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ilsrB3S7
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QDKp2853080
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:29:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FtwWa3KQQxeT5Udm0nRF6g7DyUg91oUGyzTPzoiOLgQ=; b=jtbg/nIHmsMyIPpC
	DN1rGikNXuSNQAeWS54uFAfiV5M4TpVC8fvR8cbtjWrf/6u0ouNqAwPHZAo6XRrF
	MazzsXfsNJCozpjlNhthyaFOABvq6LGlBWYyeWWzOjkkdzLhVnphRRbuJM64QFk2
	PjCuTLjJfAN6Xhm22b1mM+dMWWlsRp1YfshTaJq6+p39fDbHLc0H/6VJw327OXNt
	PWK4jd79QBYZ7WY+ztcOfvOEJc0+uuLaVDZdjZbN+CVATFQyt73tDT85uCBfP4PO
	IZw7IHicl6TpWIHpJyNVSD3bxxS9lyZpS9nSS7jYlO4/B9IWSqjtAx4ZWVviKExy
	uXp6gg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb8yu7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:29:58 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-943fffbc5dbso40484285a.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:29:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797589798; x=1798194598; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FtwWa3KQQxeT5Udm0nRF6g7DyUg91oUGyzTPzoiOLgQ=;
        b=ilsrB3S7iRa8Jqumpyy4S0WnyOvplMDpbtuRSNBXqNZPBlPs0VFeHU+hwWVNsVdEZO
         vdY6/cYu+vHDuiY/RtU+vtk1XaDAIbV/vw/etw2XOFwWUZfsROzABZ36E3jk3pHDSxb4
         xQ/+91Fp/ggPl+QNE8igxG/udHRejBdui4mvy3lcB7nUFRXVHWNWv86uPEQ76SBlagWC
         ceIDQRkjShapnEJ3AXEUX0oXm0AaHmy+AuXY6FoP6nYvClgzvmhnMsfOL8OypuQDaNed
         2Oh4Q9aK6OUw0u7Sxyn1JFinUUPMVV82wXOpPt7KUOcMIWPXSIOrsqheGsxCXttJV5Zg
         j0Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589798; x=1798194598;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FtwWa3KQQxeT5Udm0nRF6g7DyUg91oUGyzTPzoiOLgQ=;
        b=nn9NIoXFOcRFuU7VQX7KgRIAn1jKs0XvILWE9nYzu2QpKFWLQSUlMclIewo/0o/AT5
         nS851qooEXa9T9zgrXB/gpkpjhBxEZNaovVYnjxYAJIW3+Npu+fA+D2oO0zwyfwMbhW3
         Ssfe6BfuxvATdgJi2d3akAjzh+SXuuvSL7CfRG5DRvT4pZrD91aqdd2+wAvL/PvxNIke
         7LS1IEedbHZAThXeSpJHUNpCXFGEjPiQg/mbO0X6mB1rVEWA/w2y+LmAUMJLsv7Am9Or
         RwITayLTeZk+DXLHoU5omtWLk52seTwawS4W0T9iDNYC8pSqdqWtOGc7EEsZUoqa4I2E
         bE2g==
X-Gm-Message-State: AB4q+uFfa3yHP7Eyja9XSLwjArxfdm+DYFjiQ186/LjD7dJ+skMXg/YD
	LROdW/UBcLv78VV0/d2TB2cuEMhnefj8eqnzIpi7QBa0wCUCauaS+/AGnJWdFifg0NOqdq0GYAJ
	xM4I7KtCComPOyZ+BoVS5CEIAEGjkeRnX1t/Lg45OELo+Q4nfvFTKdgAf90qwelVFEuQS
X-Gm-Gg: AZFdTZfu39tZavtglgalA5ak/TOS8YqvyxWyhEr2iwZbCenK7X9TFEqpRLH8kUIO7w7
	Y/APW8Q9N+anujzRBRuVcRRPD5AlqgGWK6FgJHP7OdOL1RusYpa/IroNDZCetvkP74Zv0kjkOhu
	6iN4dV7iOeCt5GM6YtbjqLYSTcHkT2HdRerhev9TxuCO9JX1M/NS9VERhcjBcOpOMEbYq/ipKeV
	L16++gOTyFacAW+xQOVq9b97S/ZGqoVLfDWSoDB4qgeniOIhJK+huityVVrSLyYcPLze2nQhC8h
	u8LqVJ2zALDMDaFp+r3rPEU/83UVyNALiGTPDCdpFVXyHvETSeW0exfSBE8oBd2j2DaTeSA0/ha
	ImZeMLOCB47qTuolTXt5loEralRoKdc7Pa7Y2NiZq4cZPtLFk9jku88yx1hWEY1oDLN8va39Sj4
	rt9a+wcvUkEnFOVOLpkQ==
X-Received: by 2002:a05:620a:9534:b0:94c:b6e3:da79 with SMTP id af79cd13be357-94f0b74d002mr917541185a.0.1797589798070;
        Fri, 18 Dec 2026 02:29:58 -0800 (PST)
X-Received: by 2002:a05:620a:9534:b0:94c:b6e3:da79 with SMTP id af79cd13be357-94f0b74d002mr917537985a.0.1797589797601;
        Fri, 18 Dec 2026 02:29:57 -0800 (PST)
Received: from [192.168.0.242] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8063e01b8sm3895627a12.29.2026.12.18.02.29.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:29:56 -0800 (PST)
Message-ID: <1b7dedd1-28dc-4479-9eff-aed2723e203d@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:29:54 +0100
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
Subject: Re: [PATCH v3 2/2] pinctrl: qcom: Add Camano pinctrl driver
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
References: <20261218-camano-pinctrl-v3-0-46dcecd71d78@inferno0230.in>
 <20261218-camano-pinctrl-v3-2-46dcecd71d78@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-camano-pinctrl-v3-2-46dcecd71d78@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: U931K54VbkCvgVw3RbmI7xK1LL0B7hLh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX/49XgHceNCnZ
 La5uydMo418ekVSWXxLuIP1/Vue5+cvETWUBjPUv9JxoP839IUvV5jSEWo924C2gu0yVRpns17/
 qUEdvcD58YI3DnKqnm1Zji0ubLvZY7k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX4kILXCU3tkal
 biENNbFt/pN04xq5lHQDC9iIF+1ybX6i3AN/yFd/sLebG5/RKrm+nQBoVmMTQ81O6znOY4Nudqr
 c+SRBAtLrQ+iIWIx5Mxth7JQ/EZPFbH1oc4REYVaLdPuiFKGieVbEqWDnmV3tdd2G3avbBzoCtq
 PQJzF2Z2wTIBMtpOxnMe0RRC7TcYM7iJrQ51ZbSyAERw1vPXxnQyu8GVOMjX6IR0xw628JDZ9qf
 FZa8/cTXb14QetCBiqkbbfVGFUH4tjJzZ5gOhGkqPI7BmoI6YXp7c20/flLmJ1Jt+VpShFrBoR+
 2ZXpXSQasj7dBkz7ytHY4Xy9ymzoJV5okO2+oIT9eyCgcZZx3Jvgt2hFohT73y9ZvzZBqWbiOFj
 xo2CaFDBvis0xGaraaoMBaTFboo65d/Mc8d9ECbFAjWi18fl4ZK8gq6o7D7CPSUhVeo8U0cO8zh
 wxeJEQvofhbbKs+58lg==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b250b26 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=RIGJxbxSR6RGYj41-LIA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: U931K54VbkCvgVw3RbmI7xK1LL0B7hLh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180041



On 18-Dec-26 08:46, Aditya Choudhury wrote:
> Add pinctrl driver for TLMM block found in the Camano SoC.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Please set .i2c_pull_bit = 13 in PINGROUP so the common
pinconf code can program and report the strong-pull
setting.

Konrad
