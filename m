Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141945;
	b=1qnYq6ZHOSSV9nDTMidM3F43RdcLsg/5l0ibGj2vPCqVnJn3jQudyQp16HmGeJ17oTr3
	 RO80IL4om4cNHeqjjw0VqQD7WfV6Ahdx7UcvErMF0KInanYNHrc+Vg+b4NnUnuCpjf2bD
	 l0Hzd5fvMNASW8XtByjizQvxsP6LrW3r4hqfPMyU3UCuHXJ+nq8CTS2khA0JLTcSFm73c
	 kxHz78ifFvFslnz7HpkZYY4h/pvkHSLNPXK/H2OkrroRxQaZkr+OEET1xl9UbDVUGCGFO
	 gbr5eedc7iqLZNvG4vq4QznPWCWNfm7vvgx+ly1Wtq40CYfL8oUroEzzxVKnWWZ/2aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141945;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ILSgVDIZKmDzvW0LBYOn6EZVj3YEH4UDZ5Vm0P7G1MM=;
	b=izOoiJIjPEB5QALjRwFqd/hk0MpQSxPmTJza92vucO5daHXrwgNTNxCtUw+OyN8m0fKM
	 XERrK+UMxmtzcmzdN+K6Xb3xOPArEbwkiDgWhpWoxP/mabVr40+uX1m/snhOImmhBWReO
	 UjDhjY/RfIoMU0sZI0EreLQzyEdd0K9NtihkpSWDsgg86mtAkowfPceDjxJgdb6O7HFKo
	 UEfVTg7cRMeNpcUP8rn6jXyeybFweYAc2zSuD9YReT7OTSVW9UDnOx1f3Cf6zo1tatzKe
	 IKvtk6a+e7QtGp2yHsfV7NI77EIBZMxqr4Rrl37mx8hxN/ZjxFF30oG8P6zSBgPc9lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m55fQqOd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cIh+8mou;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE6F3606A330
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 16:19:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE6F3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m55fQqOd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cIh+8mou
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6mab1575206
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 16:19:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ILSgVDIZKmDzvW0LBYOn6EZVj3YEH4UDZ5Vm0P7G1MM=; b=m55fQqOdALcyKCmT
	8pAmQzDronwmREfxwFUIC6//Stp7QTQptYElqXD/is/1vR7lsxQ8b+vRx8V//v0C
	m7m2h+5WToobQvNBAy+6YXKNkB961zuJzIOopS0qTtA3iGpBeivgk3eQsrfxPDPY
	nTpn5KXu9FOXqTIso6t9JGLuQPsyigMXbJ2GaO0VSS9R5PHgQRTukd2c+huT+yR6
	ydEBGr0mUxoesKESOvH3R6tAugQA+BJKJzfa117NQN7EFoDNMSH24dczLn2wNW2V
	eC06ONvM0Bzq2EfvJT7ZIHw8aUiajM38vZbKG4S884YiVad71nX3OAwVAgfSbsDj
	3ci5wA==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa22c40-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 16:19:03 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-920fb8b9859so172244016d6.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 08:19:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796141943; x=1796746743; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ILSgVDIZKmDzvW0LBYOn6EZVj3YEH4UDZ5Vm0P7G1MM=;
        b=cIh+8mouiUtOQ33+pmjiT4h6KT0g7LBzEN1esOQc9iaQikuyfs6JRcFAWhI/QrKo1n
         N0cR0KGG+M6XLFowTOOd67F8yniMrQCg3RlOCbfqXj8o7mRFjiT93xXHzwmipG28IA3L
         HbB9y3ycBeX6pRICeRIHoJf0PA9FG5tRvn2jjZwwKFezIPlCe9nQrl7hW7osrhwrMSuQ
         QdbAr5rxjWlHsjLDjyep6OaZfe8mcpdxyvT3ObbuaIMkz9qe+DY0Joy1d+wUVwbpHArJ
         N/d7Uy/VXz/jUiDNJzyC+3qFdDbT/j0b9omavlulhtnNV0qoi7Al84+VYQIjoFYZ7Knx
         DwBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141943; x=1796746743;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ILSgVDIZKmDzvW0LBYOn6EZVj3YEH4UDZ5Vm0P7G1MM=;
        b=fWd50I1tQRBnRrRhkQXoPOa9WV8zbOdxDoL9qHOi7MCa7ybr60xi8t5NCY4Hll61PU
         C3UMZbXluYkB+WCfR/AIx7FBoT6iH4Hg3yspZ56QQDLO/ztC+U+2WQaeyFSuyzbk2b2i
         ptPOkmiJGmLycDxp7cs+FGspgwPIgtMIzUIpDEg0Q5xI0562wmdtZhD2cNS0FQi9+b8V
         kACCF4bTORycZHM1m0X0dyPo9uP1Fi1tRr4ktbTvU98aoTVxs4rr5ucKEz4ZnT0l7UFw
         gsroiwPp5bJ4KB+XhdwtBnvz/1s4W5WMnmVR9QbaWNkIJUij6bhd8wZb6jIfQkk1ZEJ7
         PoVQ==
X-Forwarded-Encrypted: i=1; AL+hErEXkmOC4PP/I7F+hk393QXDqfP4R+R1BtMCLdM4CD7uUi4UUBkJUo721aNaBf0UuXi64y72BhwM+jcQVb8/@vger.kernel.org
X-Gm-Message-State: APuU4Z8trHkX/Vl5eNu/MYYs6dUGeSkKHV6rhd4+hLEfBRa6IWQssA4S
	jJRZlj98tV4uLG8Zu1s3w6XGA79EKbYk/NyDxg0IwumVw/GjUI28hI9EvZd8xknnTpa6k4qYKnO
	NDmDCu+sanvD3XtyUrQ6AywxWoTWnII54R6S+sSf5VXUdkNJ8VVkitPee++jSM4kSe+nR
X-Gm-Gg: AZFdTZcSYWaTFx1yBC1lmcoLQelr8Q78VvYfWVC7+120G1P5Yg8v6kQYVQjzquLpE0R
	SeN1TaByNo8hHurqcVcxz/RyQN7wl25NkiQstVJcylkdJvOFtbtMEA2wOZIWWWMW6ehUc48hV2c
	no4Phzj1eGRww+19ROfv3sSPjfnAT997pihkFmuC01oeN62P4wZ+9bCCnLSM/H0P7n3Z5usK233
	qfGzp1oi54BlcYVAWzsQZ7aP1aJ4+8689lozzU6T68x79trvqsBNWyItLulwoSrM9MCCVDE/UJu
	/cdVBqU1RNfmiUWjGZ5YBqnMbkb84MscDi2Jf6jD3+5mpKAkpbpuzeCkoGkd0Vad1fo3blsQsWG
	MKee6RAy+5RjwVmksDPeIPEDubi5NfA9aj3YQ+0rmSgvmUj5cRABA9MIsFQ2SM6IRjcfBJFWsRP
	5cueQv+PnDYMpltlPwlW4D82edE52Qb8WuFQ==
X-Received: by 2002:a05:620a:6013:b0:93c:c96c:a5a8 with SMTP id af79cd13be357-949bab3f274mr6755467885a.53.1796141943097;
        Tue, 01 Dec 2026 08:19:03 -0800 (PST)
X-Received: by 2002:a05:620a:6013:b0:93c:c96c:a5a8 with SMTP id af79cd13be357-949bab3f274mr6755459885a.53.1796141942421;
        Tue, 01 Dec 2026 08:19:02 -0800 (PST)
Received: from [192.168.10.120] (146725694.box.freepro.com. [130.180.211.218])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb38319asm2867169085a.16.2026.12.01.08.18.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 08:19:02 -0800 (PST)
Message-ID: <001f1f92-df18-4cd8-a08a-00ecb91482e8@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 17:18:57 +0100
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
Subject: Re: [PATCH 1/4] thermal/of: Add thermal_zone_get_zone_by_node() API
To: manivannan.sadhasivam@oss.qualcomm.com,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261125-glymur-thermal-fix-v1-0-b93a9feae156@oss.qualcomm.com>
 <20261125-glymur-thermal-fix-v1-1-b93a9feae156@oss.qualcomm.com>
Content-Language: en-US
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
In-Reply-To: <20261125-glymur-thermal-fix-v1-1-b93a9feae156@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0ef377 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=uw/3876vWhRnNVL35W6mqQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=D1S0m3lUjtf2td8vFFAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-GUID: QoCvb_hIywJ2pCDlIjmVEwvDglcXsmqZ
X-Proofpoint-ORIG-GUID: QoCvb_hIywJ2pCDlIjmVEwvDglcXsmqZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2NCBTYWx0ZWRfXwQH9TSDZJSco
 TiqXdztDqVB3hJJjWBjPxbAOI9p6P8rz/i7COYxTGFnjF9bAe18/3jYspjwVyxxhJCUn1ZxPexY
 G8ytkuLlfof54BOW+wWZ6n1mD3Fwodk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2NCBTYWx0ZWRfX0lrFq8PRhVWJ
 VzqYxFoHdxWBynNW3c55yun3pZ3hfrHHBwNdu0SJ9htnXm0zfpVM+dGyCg/9hhOWKC7cPmDyID/
 zKrpp5sueKOrUMaOzz/GbPC/FEmJh265z06Kw4AENe4iJuKPX+sM6hC6EeiCqGosqx69L27nmY0
 Zg5I9F5BQETFw3X4lGnMoIx/2IxRNa/O6Lm/mlRs8Sbl7SHiHYH++X0Z6Q5t9ImwFYTCQ3xmpJJ
 VAgTRlcXETRg0kTz7MksMTUiwFQgaFi4u5Fze16LKQi1pjhSsm8kk+uDSQeq/mCzZQANksnYFzg
 7STmnGRW4DChVrRQQu8NqtQ4Rv+ncKzbxpW/Rzmd7itIusBvlHv7kP5hQL7GY8zlH7EggjUnlxM
 75FdTykHneyCZ4luF92rdFlqauW+37qboPWH4gHJ5CBHMa3qy17MFvMWVxlspl3+VD4Z9Kwnhbx
 dwiHgAbwzwuNtfPBXLw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010064



Le 25/11/2026 à 11:17, Manivannan Sadhasivam via B4 Relay a écrit :
> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> 
> Add an API to allow the drivers to get a registered thermal zone from OF
> node.
> 
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> ---
>   drivers/thermal/thermal_of.c | 21 +++++++++++++++++++++
>   include/linux/thermal.h      |  8 ++++++++
>   2 files changed, 29 insertions(+)
> 
> diff --git a/drivers/thermal/thermal_of.c b/drivers/thermal/thermal_of.c
> index 9e96fb1b033e..e38f67c19c8e 100644
> --- a/drivers/thermal/thermal_of.c
> +++ b/drivers/thermal/thermal_of.c
> @@ -530,6 +530,27 @@ void devm_thermal_of_zone_unregister(struct device *dev, struct thermal_zone_dev
>   }
>   EXPORT_SYMBOL_GPL(devm_thermal_of_zone_unregister);
>   
> +/**
> + * thermal_zone_get_zone_by_node() - get a registered zone from its OF node
> + * @np: device tree node of the thermal zone
> + *
> + * Thermal zones described in the device tree are registered using the name
> + * of their device tree node, so resolve @np to its registered thermal zone
> + * by that name.
> + *
> + * Return: a valid thermal zone on success, an ERR_PTR otherwise (-EINVAL for
> + * an invalid argument, -ENODEV if no zone matches @np and -EEXIST if the name
> + * is not unique).
> + */
> +struct thermal_zone_device *thermal_zone_get_zone_by_node(struct device_node *np)
> +{
> +	if (!np)
> +		return ERR_PTR(-EINVAL);
> +
> +	return thermal_zone_get_zone_by_name(np->name);
> +}
> +EXPORT_SYMBOL_GPL(thermal_zone_get_zone_by_node);

I don't think it is worth to add a new function for that as you can 
directly call thermal_zone_get_zone_by_name()

