Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247116;
	b=ylEvOLNGS0Nj3kNuA3hxbu3yHh39q/Nyvwh+prdeCKYMt6/itJ2yCdLTjHHgc2QpJJuJ
	 cMtZdn93S1PJH0dnvRiH2L7TDttlCw6PTEVNT40cMY2miuyn+MZSNwlasqDYkPWeavsw5
	 J69aLsLXZnpfLBRFhm3zt626HK5zXx1LoitQIpawcKYyBGVHAh9NeYiHwWilddFREds4c
	 zBeWz3wiVPHDU8gUrPOeyxa211aIFLyVzc9aXTFF7LXYvW/gpnudHK3OnysGEn3G2TM/s
	 66ZZJqQWK1O1LkGJlE6Nb4VUmiMWPQTbaBiW6H7i2sOAb7kVWN4jyFfWAuDht6xqcoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247116;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ef8bXvTR9EZYVr4erU3ft2k3EKwrlp7mgagdudqRVMk=;
	b=kfzRRMtLv7Wc/NsF8nN/R2w6eQOgJ5oTiPl7zYtXgGx6RpOTqkXHmB67QOPvdvQI/Wiy
	 6vI00azA4QC06LrCY5JNRwGxCs5AXCsRgUjhFKmoiN1KUZAcdFsjZ7eKTR8ze7rQhY6EG
	 1rjlLSJaNHFijF0gjBGtd510bEvpalxgCzCVqeaW2DW2HzAWu13tYho3+Xj8yFDFl6Gzx
	 3wlnU2UmVXmM9KHXI9DiacdWVaBxIEoLz4P61bZI4vHRxQgavPYRsYKPxavfx30BiZla7
	 z/PyfYTdB/rVTp9isSbG2DdhdoIwQbGC9pDdfy/l3nXSH93l3w+t2BlV1/ao6S76yBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LtESam9c;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FCKOJpGW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68A0F60A380E
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:18:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68A0F60A380E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LtESam9c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FCKOJpGW
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHPJb1995204
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:18:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ef8bXvTR9EZYVr4erU3ft2k3EKwrlp7mgagdudqRVMk=; b=LtESam9cf6APeiy8
	UFfil6Icdii4ZHl/yfzpGkOKSYqW+Lr6qzDoqlND8S0/KLlv4SnVGq61DQvQ50rF
	kVDNYYAOIQqoH6dT2cq6UpiNE99FI2Wu4vAPc3jqoFnph8DH8mI93DZnU9+MhRoi
	P4IV+Pm0WenEtiiu5/tgwIyRuz4KfIP+xAYDsvewvdX59OFzWyvUqgf4BwjtGAdP
	yBmLfV6Ph3/l2+2r26UaJCJ8jRWunWtTmtph9WCjmPkHIc6R8OhRd0foD3JYiqMx
	asF3I/W8koqc+LIo1hQwcvP0/Bac9fr/OMztD1gjFTURYLnOwga3ILXhJiqzmQgO
	SstT3w==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw0qrv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:18:35 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-98a9c848bf0so256245241.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 03:18:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797247115; x=1797851915; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ef8bXvTR9EZYVr4erU3ft2k3EKwrlp7mgagdudqRVMk=;
        b=FCKOJpGWMQdVLg6Q9joSd3P3MO+DZcu7uO43JY7moSq/XcOIfpc3fm5ISagRgRHzKV
         C3h2FNQMIW6YPmvhHBxoewdRWT00MjGamlNg1YtatFITGpKOlvfQM+SKfWS+4ULOZn42
         czRJI7+SYM9Y6raL/jlSMId+rv2h6L3eypyIjwMzn/FfaQ4w0sBvPBpcq9IOHkDXuScP
         mczjA0piSMlacASYrokDey+VLsZghu0R7SFaHVdnpNqAB/seSdeI3NSbzj6gkMt2dbmU
         MIR7XCbYBRrZdknqzrus0pJaXVaVPN2V9OYZiwwgHA+eZT/Wc5AVz0z8gREQ9HHhwRLF
         MOfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247115; x=1797851915;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ef8bXvTR9EZYVr4erU3ft2k3EKwrlp7mgagdudqRVMk=;
        b=tutqh8JEIKgBAF+AzTYP2jZW0i4KwKdqB0hbKI+x3m3bAWWZmoP9wBwpBtlXHNDw2p
         hx3GNCy+gcbiJ/uULBPjupPN93ehi5YZ1Sp2L6pEmIVOi2EbN24y47w7yXjHH6aqbI/v
         yf96o2cGpentK4tBWa062FzCXnYTWjTB8ItQNayd2HR60eYL7+KpWAB8hk2cgQjJzKOT
         qfUEWo8/kjqd7Krwme8fb9S1tVT05O+Z+d9vgVNAEAEVS63kgYBnuVMb+8CjO8QipTm/
         IVs1UCZSwGIHoFzh6IXAuSu1/zOBzDPNijHYZepE1QKyjRZ5cTJHlufoRMLrMCwuUBCh
         8dZw==
X-Gm-Message-State: AB4q+uFAAD+NjvVMZ0m11hvViabDODWNv5vDTd6/CUbW9Ld1Js17LMn/
	AY6EQUZWodrW2yKXKMEPGuegWXsb4WpRYO8Q+V3DXRWD5I93tWFvDqiMkp7usTlT3fXrHu2/Kk5
	VjDMDNfQ1icTZkkuETwOyYW+J21T2JhKHFNJ4/WGB81LAK9ACC4ewzvW1EE4I8D3L7mA6wB/rYm
	pQ
X-Gm-Gg: AZFdTZfOZzvsahSeqtLGt5x1YxXmW36fwE0aDXJcrzDuUmDsyoOWhCbd94cdvKPavNI
	ZN+a0U8YwLgrIpLGHKv+HuKt88//4g9rfXNzhNdzj9j1OwnF8YpLo8V1bfO1kvPbKQYAcnyMRYu
	U09hXRVzbOnDFsSgBM2OoSIIjcp8dOXQeDMv5m/XzTyh9aC+BNCBzEGOt54CFdMaaIpVcCPQ7lG
	O4n2lJTot9Mmc4BeIofwuKgSCzJZDLq2Emvj6efrquTd5drtJ/mZP8MFFvl20azjV63N3C/iB+b
	AnE6SHoxvM4ZrsKfACVI6AmllDzuTic0fnr8CDedXV2KYsHxPuoXhibxMDyjoaKuKAWNnEeQ/EL
	SQd1dAf3xeNlwi5rAQ5GSHFZcGDZtA7eDAtKz7Qjo6km9KrYNnsDR2FSlIAy01hB1bD91djDhgx
	v2gkzhYo1X
X-Received: by 2002:a05:6102:358d:b0:7db:341e:8da8 with SMTP id ada2fe7eead31-7db8e14cb4dmr2733605137.21.1797247114638;
        Mon, 14 Dec 2026 03:18:34 -0800 (PST)
X-Received: by 2002:a05:6102:358d:b0:7db:341e:8da8 with SMTP id ada2fe7eead31-7db8e14cb4dmr2733587137.21.1797247113970;
        Mon, 14 Dec 2026 03:18:33 -0800 (PST)
Received: from hackbox.tail37bb1b.ts.net ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a15289dsm9895417f8f.2.2026.12.14.03.18.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:18:33 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] spmi: pmic-arb: Set the interrupts up again when restoring from hibernation
Date: Mon, 14 Dec 2026 13:18:18 +0200
Message-ID: <179724681407.601956.5193226743276137146.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210-b4-spmi-pmic-arb-restore-hibernation-v2-1-3ab6baab6d3e@oss.qualcomm.com>
References: <20261210-b4-spmi-pmic-arb-restore-hibernation-v2-1-3ab6baab6d3e@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 7CrmZ1tgnidEVKYUhExmj2ThskiMr126
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1fd08b cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=s4KH-N0nZzJVHsez3lsA:9 a=QEXdDO2ut3YA:10 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-ORIG-GUID: 7CrmZ1tgnidEVKYUhExmj2ThskiMr126
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX1zH410em3cPx
 mKSXsnJAoRoQy987Otuqpch337vFnikrZQWmosGjJzAYiiPFKOQtc7W7pgdlD0XsQYVOhMMnA8S
 6WUxt5g6nQIesTfaKnju3hxe6d5phiwq8ApnL157MTzRQdWDsbwedShQBQfn6NzJ37htP/L6+Jx
 BTgP+5JFxK6RaSVaLKl0D8lRCQ92axaxHcEvOpdVNapEqNEXQPxyAHvFNGisTyl0QZFiGNg7gZZ
 cyBprIHZMAtaGHGZ9lLbg+3B7i5ginR8sV3HmsJQVyc5QqET5A2mdzRJswZqtTVksF3zWaCu3+d
 f1TanTlpgce8FMbXCOyp6T8caJjW7q46otw6sSRtPMH+amgbsOdoxhIkbYRW6IQ/2ErtpoHoj+5
 CNhwSapDYwmhZWA5ijeXkc2VpZohoTZw3cX9fBphtttu+RsAOeqXl1IPtgSszoCmdWgHFYmB2ZR
 l5Lg1yoL7ViEY8Dqt4Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX8gSuwHSCcSx7
 G1ozWClrmE9yhLwBEL6URWvO7fqRJTc3enp2+ZQntC250ggohDtN/Eg0QeS9UJqRxovEBgiAfTH
 zemTpUO4YYmh2kO7Uv1rYGOZIS+N8K0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140044


On Thu, 10 Dec 2026 15:13:08 +0200, Abel Vesa wrote:
> A hibernation image is restored after a power cycle, and after the
> kernel that loaded the image has set the PMIC interrupts up for itself.
> Neither matches what the restored kernel remembers: an interrupt it
> uses may be disabled, have another type, or be latched in the PMIC from
> a state nobody acknowledges. On a Qualcomm Glymur CRD the temperature
> alarm interrupt then fires forever once the restored kernel runs:
> 
> [...]

Applied, thanks!

[1/1] spmi: pmic-arb: Set the interrupts up again when restoring from hibernation
      commit: 2551c8abb488bd037285b4678399914a4ad1566f

Best regards,
-- 

Abel

