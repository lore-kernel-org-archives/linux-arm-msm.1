Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135657;
	b=Y2nI9AvAAdbfqQDlg6PlTILRaube3V8jSxaAb0WG7BrDbY06H+FLADLV1ZGu0nAfahbl
	 elhl4Te+bfdSp1G/tlrMZRgTqgb4HGeVeB4OlxrPPtUjyISafVC0yA3vB4wkE/FZ8JUKA
	 Bg2AmwkdunpHrE95guLK8Hmmyo7kUAh8NhvTL4buAvtOE0Q+iKJSy7gFfkBXP+Nn16rfb
	 yc+kDNDjJkfxNohdPoPwZhFhdYUzJEC6j8ct8O11MWabM80HwaR9Ej9pWngHzOc28ccOA
	 kQZ6IBH+uAhwrpJkxRMrLvzCda59Xtieip0LtEEhS8yysgwiCdlkdcnQy60rxRQSmfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135657;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mizKIY3IVZyiA1bx8m4MaG4GvB4BwvyQPix6CEmjAQg=;
	b=uWEQSJU71qIomMgdeIhzTLr7VXO/tJ1+A5sMs5IJeZvcCCM1lyIiuxtkCi82kyrdw9ay
	 +tKXjQXdRqB1/Y5PZcIbQNga8Yg+y3KxWVpfqhW8GcPcKOUZWvHUtdHZKrEB6bED/xgg0
	 6y5y2Uup6M3k8gJUWj9ragrOd1XGWKKmSI/a+5nwBnT32jWh83OQLxUGeaHFduSy2+3nQ
	 4AqbNbFDTRQ4e1rFM47RZHNTgsssYCAvWyjLLoPR/4lMC08Cs/jQ76Y+IW5aO8eSV+geO
	 4g523Qxpv5Sel0MncF30khT8D7A9tAr+IlWZf4HjZ1XhsYzjQNfSwiLgUlYyu4PfA5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="EZUMe/sI";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sus9FGED;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1180606A32D
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 14:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1180606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EZUMe/sI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sus9FGED
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1m5D1172645
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 14:34:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mizKIY3IVZyiA1bx8m4MaG4GvB4BwvyQPix6CEmjAQg=; b=EZUMe/sIMnawo+Qy
	0OLSer9gwJ8CDabGRIj66nFXL+8sgg8OtOUCD3UOHwIk2QbCZycnAVOIe7kHNFJ7
	5KYGiKKlysrGN/joxpk5z86UqroJ8RnunHImqx/pAfUarvNaUYLn8EpMFEDu+K1k
	PsTFj41K5otK8SVyVIr4A9NXI2TU95foXZzJvlz0Z0wCEMG9UREH9q3bG7/bxKZZ
	4O/sc+8Pbt2loowvMSR3Mn0pVy9IvUu2HUAiAJG3HnxGKTZ31Wri2thav/SkLGUc
	oiVNH2EAL/Qr1Zg2HOf7XBiBjF4fUxYpkZptLzATM05vT50PFeY/FRupU3jmKEF2
	ed1Kog==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts2fky-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 14:34:16 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5ee002e05f9so471927e0c.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 06:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796135655; x=1796740455; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mizKIY3IVZyiA1bx8m4MaG4GvB4BwvyQPix6CEmjAQg=;
        b=Sus9FGEDVmxKcaQ0TXj9WGwHz00cucxRAs8ww1v/tRFJjHM3r5VviqNQnH0s94wmeM
         eXQUqvh9ZZ+5TREnQ9bg2GkyBcpqp044IA/KYQ0Lj6nUEW8RgxqcO6nM4tu2ZKVSY4Y0
         N83ZyiiqJvlIs03n/YAhEot5paeNlSjdpSbrwkKXynUoUD+UyUI/GneCxc+Jf0mNJmSF
         hNN4cYUabsQV7utTeSz1sIMXZ9rnKvOb5MnMZKT2oLBoYh/voPpRtaRWE+tbpCTzK9+6
         v9kLugUOtIOq3sTZcxT/Q2K+pcMyjG0caWYFo+aYTgQeMQOyO1wUu1jCHSNIENi4W6AU
         80Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796135655; x=1796740455;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mizKIY3IVZyiA1bx8m4MaG4GvB4BwvyQPix6CEmjAQg=;
        b=fKtxbjGLPdyG9vfZlgRFiSjTChR8VCGvsCAF/LRBYKNsmBlmuT42xRHupNBX005fTo
         8ucwoOyaNaea92WFrUZrJsabmZjMGQwEUJYlHv9fFQHdSz2sN5/HfCSRpD7jnQQvIKNq
         EoS5vMkd/Y3C+76i+980DuickpDz7haCtjTYgLqwO8rswd1y3GUjnY/FGOJjQpc2wm7x
         Zfv/QEp66VD4p9FEx+y6K92s+PW7UEAH/h1GCn858YkU382CYbUpkiFf5gNb9JQPpO0s
         7S2/Z54IL8kTca7e5bokRppo/Ln4rP10DOAHLDxZvQE446NuDSm4xMlllUE4sXq501lL
         0vCA==
X-Forwarded-Encrypted: i=1; AL+hErFB1tfHqtlfMx8idBzGHLUmI50nai4jTeT+vxEJ+jW3apuAqgPQcJBem/DdF/LAI/ccy0iIbXCsotV7hHc7@vger.kernel.org
X-Gm-Message-State: APuU4Z/Dz02rtIdyjVYuI5rsUjZicEfEUTObj+FBjktOLtpzjijQZMpS
	1uvu/AaSv42kqu4lmxj1M6GBMdo5wt+277cP2F3UMrfAbG556BvkJjPI+iqjHJVB8myicDxPxM4
	LO+yiM98yzWJYI28CLvXdIrllR7zhuYMLW47WnkUSfN5IAv9YkwA4wu767RHpThhgmohvFtyZNi
	eX
X-Gm-Gg: AZFdTZcWlgvgPXz4wdBHvUjhJNBZXLEjmMuAJ3Mfbk3vuBLtnn7lTWx0gJiI5TeKeY1
	sJo/Rj3OXjJnaEQDrXamqEm20AqJNQVgysLWA7p1LvINW+jPj0Sh+Mqx8VWSOOHnEr6dCli5fgY
	pwx9tD16hu7cHNJplmvbzEfkiSB9CpP4VQYKVNmpGvIhP+xyfhszz23cT2lqIotLPMFlRiIwuNq
	GFYAjZBwoDQ8fB4RXRhlPn/SwegnbE/KVFlqCxbqV7fqAcay+MU09K9PUXD4J3PaQHVBko4FW+x
	O+Eoq3BqjJWWTmHehLn+mYd8X+9YNUzSTNuiIj12Myo2bzgxkZHgdPfkFf0ZW93JMQ2E4/GpVuK
	dUj/9M0Pih8mlTVPxLeytsduRq2GJsyzn5tq6QxsAdVGJUQUh80dmzkKFtKLQEgAzUF9qtw==
X-Received: by 2002:a05:6122:680f:20b0:5ec:b145:889a with SMTP id 71dfb90a1353d-5ee8aebba7amr29373623e0c.3.1796135654493;
        Tue, 01 Dec 2026 06:34:14 -0800 (PST)
X-Received: by 2002:a05:6122:680f:20b0:5ec:b145:889a with SMTP id 71dfb90a1353d-5ee8aebba7amr29373573e0c.3.1796135654027;
        Tue, 01 Dec 2026 06:34:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc42bbsm1239139766b.61.2026.12.01.06.34.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 06:34:13 -0800 (PST)
Message-ID: <f5e8a881-d9c9-463c-932d-1160a4942934@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 15:34:11 +0100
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
Subject: Re: [PATCH] soc: qcom: geni-se: Silence firmware load warnings during
 probe
To: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: mukesh.savaliya@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org
References: <20261201-silence-firmware-load-warnings-during-probe-v1-1-4b6df2408f4e@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-silence-firmware-load-warnings-during-probe-v1-1-4b6df2408f4e@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1NyBTYWx0ZWRfXysITdeSAqIDZ
 9mhZBzZ+6dYUvZ9Pzqc/N8ybJwD0WTMd0E1K8dE+T3ajeMuvSVCJMGulprT8yf96xQBM7iVZoEW
 2X/yARhtFerngArHlgNhh3136ZpYqAkNZUjeBJ7QjE26lSyZkaWyRnjs0MbXWzatnhxaoHE4U+k
 rYfoVAW5mWjsecfyxxv2JF8fXrtt4J6DZJF5mv0I6TSelAAerRg8hZXPIFvf/NOI6degOQL9gFo
 e3SohVG/UPxlFo6Lbw9faHsziC6iLL/r3FXpFHXHkGXQfc96JCF8O58kC0tTkZPFhUyGaYkOjZg
 Qzp8cBxbTKUPJu5lmwJ7nEdqphIqOsKtd4E1BadMEW+sCVe8ykq8FBAbNzqkh1kKa0ohQ7h0NYi
 mDHhaMEuwptdpL+Wbzx/Dr4bCud5EXbTMT2yxat+eRv7QmC8Um7n9SbiwnxTvsZGjRYqwpFnBq9
 1O7SODymPSX/QM3Xkzw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1NyBTYWx0ZWRfX83oUx3MHRREy
 zpUjqSKFv6WrFwPZNhGTpUKCnNkQHl1GNskF0iKdT/zCS6TBGXAZ29WHWzC6Kp3HmK2ZvLnH4Np
 kVGkO/ELff8tpW8JOzy8VWPCyx3VgfE=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0edae8 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Chi0RHJ5SAk5zInioeAA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-ORIG-GUID: KsBIwCTGK3FUoWG5N3HogqLA2js8WWSm
X-Proofpoint-GUID: KsBIwCTGK3FUoWG5N3HogqLA2js8WWSm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010057

On 12/1/26 3:11 PM, Viken Dadhaniya wrote:
> GENI serial engines are deferred when their firmware is not yet available.
> Each probe attempt currently emits a firmware-loader warning for the
> expected -ENOENT result, resulting in repeated messages while the
> firmware becomes available.
> 
> Use firmware_request_nowarn() to suppress those loader warnings. A
> missing firmware image still returns -EPROBE_DEFER and deferred probing
> retries the device.
> 
> Fixes: d4bf06592ad6 ("soc: qcom: geni-se: Add support to load QUP SE Firmware via Linux subsystem")
> Cc: stable@vger.kernel.org
> Signed-off-by: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
> ---
>  drivers/soc/qcom/qcom-geni-se.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/soc/qcom/qcom-geni-se.c b/drivers/soc/qcom/qcom-geni-se.c
> index ee519108c107..5257ff7d7918 100644
> --- a/drivers/soc/qcom/qcom-geni-se.c
> +++ b/drivers/soc/qcom/qcom-geni-se.c
> @@ -1599,10 +1599,11 @@ int geni_load_se_firmware(struct geni_se *se, enum geni_se_protocol_type protoco
>  	if (protocol == GENI_SE_UART)
>  		mode = GENI_SE_FIFO;
>  
> -	ret = request_firmware(&fw, fw_name, se->dev);
> +	ret = firmware_request_nowarn(&fw, fw_name, se->dev);
>  	if (ret) {
>  		if (ret == -ENOENT)
> -			return -EPROBE_DEFER;
> +			return dev_err_probe(se->dev, -EPROBE_DEFER,
> +					     "Firmware '%s' is not available\n", fw_name);

Sashiko has concerns

Konrad
