Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827987;
	b=wHBSC/tx5DgG6ik6yx+/sTAm9qU7cJLQXTF+nyCZjjpOxEgwQbeJH+YK5x6GzdUbN/cj
	 KwOqeqEDFGMaj/KohB/sjmyfuHz4mREODVcPqZJfZg7cQKLufvkmg1hXilpHpEB6oiJwX
	 7OX65D5P8bJtboejWIfMzXnl0kbiVKhYRTvNNScs7O/U4oBUk2YsbtPHBxJRuGSSrUuiY
	 ddKw+IpKeL/mHhUr0jjOTE3fXxvU1yotg096qB05AMCQXYUhDqn/cHYzCUlS5wPLijhIv
	 hZdOpo6DOJw9xuawllTTYX+7NaVBUiP6/JBlYR1uV7DXgsr6l53P4Xc93kQwtVqsO2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827987;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ikvIKE8IJRVNmr+gNIYB1c1rptkEb7T0heOtRqRseZQ=;
	b=OSORuNP8PpoVwN37yr1dW+L5fCR25wYNEkQa35otLHZiidrA12ROYg5rsMmK+WuscSN6
	 XwiIudbXErRxF7wos1wCzskM5+Gfkq+MS/i+v1zzcat5xsszzDxe38ymBDEgyQ5ptyT0Z
	 Jk02qkaY6niP5v615FFM/Fei7MLXVhPAgj9zOydF0PBaEs0z8yS4w8NTg6+7yo/+WAFMi
	 mwgOZ3Jb7RwdDm8eeR8Jm+hliN/PRj9T3KXSRldvoKrGBgpms/BG+D5aswOvtPnD3DuxG
	 J5ttpsYfqmFvD9QqcsV+iHwZM74Rw0i9lulz4Rup8jvxu+WGsSZYfI6RhVUB9wLdA9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OYPzQs7G;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g7XrysON;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68F5E606A6B5
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 14:53:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68F5E606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OYPzQs7G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g7XrysON
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASmgd2234455
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 14:53:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ikvIKE8IJRVNmr+gNIYB1c1rptkEb7T0heOtRqRseZQ=; b=OYPzQs7GmHhzG1qU
	feBZlBFH8HQu5eaWiCHw8C/pUSmp0mnB2F1fEYi0f5ILnG4JNhluKiFdd3TM998e
	0urLFahKAyPNi0xyE8YjeRggSRnPlhFL/acLPjEn6kdBTHG631GTY4GWd26SUeAQ
	Pucn4EKUTjEuRg6ATufmhFMitMeU2Sji55fFe8lyIeuCP4MvNEflv1hX1IwDNkjC
	UQ68KjqI1lQdaMLvDq3tEQFh/BYX69knpvk2BRY36pTjIoRIujmZCEqqf7HQKbOM
	JsyxEkx0iUaCjbcI9QOb9CAUrbXd81ZGD7aty+cPLnwU2va6mlTSe1Dstqm5FIrN
	Ba7X/g==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtcjv5q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 14:53:06 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99f22dec700so14027241.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 06:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796827985; x=1797432785; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ikvIKE8IJRVNmr+gNIYB1c1rptkEb7T0heOtRqRseZQ=;
        b=g7XrysONCd9DFAHli9H/bNofbCsXJs+fJSeu4Spbc+5IFkxLyOm0F3+naVoJRz13ee
         v+ixe+GZToLfQKNQFR4/vXmuQQejF+IdC0b0gcgZNrkJ2tBA61KrkoQxu27dDc2Ez4zr
         2BUaJv0sruPoOS+mB3eInLEUiuChTFFVD3ftJzuXjAVIrAeJlObFQ86qiKnpHh6peP1G
         HEuIRkTD0fM8ZFVdjLUg6iWBYMfYVP3zOePw+udmFXdLcwz/t4xPLiQiPtN73ihDDr7E
         9+B/p+wGvmDHb30YS6mlDcm+gIrhKY8GramhWI603P2bfVi5iuXE6JpTqR93x3o6APBp
         XEuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827985; x=1797432785;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ikvIKE8IJRVNmr+gNIYB1c1rptkEb7T0heOtRqRseZQ=;
        b=ZDyGE9PhvIUjV04DRD2cDFu8g4T325y4fJ+frszSbdDwFSb5kJBbInJ/gERMPYBWwL
         a7TfqoAiHKqUakZCZRsNGDnYY09dqhAeUdCmo+veFd+AGzOt9P7s0E7yeNCRCs49v5S/
         uRsFuOFGyshKNMF36x/UNM8z8Ngj1D6oQ/ZPmdVAU7cqNN9OdgDtQAAjQQ0jbW35oq8j
         hxyly/eL84EcCkfR4LF998fmO8v0y2oDBm2IPDjObgLSI8ygx6MqVr5/S3m5NUgthVWQ
         bx3hcbMyOazkUwfxo8QeWBsytFlwLjnCfk/K6eLgNPYsP87Qs9LX8L2TSzKTOkJJlkmK
         eFzA==
X-Forwarded-Encrypted: i=1; AL+hErFR8PDoWasJ/GOnKCcx58/Fh4Qu8Ti2/V1oWTisrLq9Oy3KV+85BMOzDSsXhvR5l28wQQ/ATog8d/MZy1h+@vger.kernel.org
X-Gm-Message-State: AB4q+uEiD8cTzLCyqpvPSVnjZFQiBPgrC27ZjdV/NY7lUYDaDS92MLX/
	YEIQOCf2/Wiln33HEawcsCu+xRmJeoMX0CxzdpXfbbYCbBytwMDgCMWsdaoezWexcAJHvcMItjm
	k49ysXrBt8ey/F/dXjiB6Bc6lY9hF9LhfEgSK2mlcA3RtqksLtPSrYyyhqHIUAsNomLCj
X-Gm-Gg: AZFdTZcZ8WuBsp+n6lX6OYSyDNB+fRVoZs7bEoxzsXiTolcJgEt5nSDiwjMmdRzJ53U
	tQLdbg2nQvV1ju9MnhGwicnHnftHmdLfxs+wj3GhRJIRcteP8UlwyJ5wl3ngxtpUK9LcCDVaRCv
	R5M+xHGmHJAW+r29fRwYpenTc69KHeM59UZei23Up6H9DvX+THX/hnykMxldxzMq+5W+BCEpOkm
	F3Rd7Nm/O60d0Xe/8ZwS10XOTN2sKEk9703HGx6Fqp9Ye+uEYLm8VqEDwugAqNYkl3HrvsOrjgA
	UGasTuI42kXB712l4+Xx1CjEWaZchkR/ebjZ8voYKeinDJctiN7LjOYKpTTBJTx3dbzeEx+qFeh
	H8o1qnYHOc1mu6o/fMxL3hT4d+VELPaHd0okih3IhN292glL7mGaMOQe2QvCkhpAglmcQJA==
X-Received: by 2002:a05:6122:3b16:b0:5e9:397d:b197 with SMTP id 71dfb90a1353d-5f056693277mr663152e0c.3.1796827985450;
        Wed, 09 Dec 2026 06:53:05 -0800 (PST)
X-Received: by 2002:a05:6122:3b16:b0:5e9:397d:b197 with SMTP id 71dfb90a1353d-5f056693277mr663113e0c.3.1796827984998;
        Wed, 09 Dec 2026 06:53:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c559798102csm87064766b.3.2026.12.09.06.53.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:53:04 -0800 (PST)
Message-ID: <1adc096d-9735-4929-a3b2-90929e8f9bc1@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:53:00 +0100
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
Subject: Re: [PATCH v4 5/5] arm64: dts: qcom: sm7225-fairphone-fp4: Add
 battery temperature node
To: Luca Weiss <luca.weiss@fairphone.com>,
        Jonathan Cameron
 <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Laxman Dewangan <ldewangan@nvidia.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Hans de Goede <hansg@kernel.org>, Jens Reidel <adrian@mainlining.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Val Packett <val@packett.cool>,
        Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-iio@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261117-bat-temp-adc-v4-0-14d5d309ebfa@fairphone.com>
 <20261117-bat-temp-adc-v4-5-14d5d309ebfa@fairphone.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261117-bat-temp-adc-v4-5-14d5d309ebfa@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: LbkD1s2svJd7cFOsI_37k6gWqL8ipEGU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX7im8QbjPCjY0
 z0UXCB0K/ltWeTqXX+S70nNRYB9p/G+gRKphV3SzVopVDjRDIxk9awjjXdy9faWgnPJYrYwNS4m
 +PoomQewQBPOTMnDkOTlYmwHJ2p+v9s=
X-Proofpoint-GUID: LbkD1s2svJd7cFOsI_37k6gWqL8ipEGU
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b196b52 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=SXzkmgPmAAAA:8 a=6H0WHjuAAAAA:8 a=EUspDBNiAAAA:8 a=n0UiGyqFXKWOzHnssRgA:9
 a=QEXdDO2ut3YA:10 a=TOPH6uDL9cOC6tEoww4z:22 a=EWLf6cg6Bh5aS0AxDgDu:22
 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX/eML8UsaNqlS
 u2VLZkosdKKEh9qJBk+X0WbEHnfORF/wdu1eq08iXPFgemm7GJY25pkoywtgcqn/+QASbYzq+Vv
 x2YmT7bLJnrZlCcIxkUkWF5SVd6Aqr0URE+Nq0ARrUug7KnNS3G+gwTxm7kG61bjW4Ps16uPi6X
 izkQD0dZIQg3jYnMHRaqUaIrfYnwpdjv7JF6o5OmTLnyqi99hilZ98cUnDl0t1HODFtcwGPFOuU
 pnvS+ROgM11eXNChAGQCBI4Zi2v9eJ1FLbJOOzPuYbr+o49+UJ+24mqKERL9GSS2LgYh4IZC8Xt
 vF0Kq345BPNMMYoU5XLYpx0+8EVZBGoXswbPVL0pNQXUjqJIn+6UGM+khlzYjqltIORs8tsM5tr
 p/VXFviXTxhDXn/xbZAbcdFNSEwKTRPRCOIeFv4R6lGSbu2Pnsn0wvOOSg7O7sFVz8CbCAIh5PF
 DGZl39FjW5+nwqVe90w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090056

On 11/17/26 9:23 AM, Luca Weiss wrote:
> Add a generic-adc-thermal node to convert the voltage (in millivolt)
> read by the battery temperature ADC into degree Celsius (in
> millicelsius) using the provided lookup table.
> 
> This will later be used as input for the fuel gauge node (QGauge on the
> PM7250B).
> 
> The lookup table is generated using a Python script:
> https://codeberg.org/lucaweiss/batt-ntc-calc
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
