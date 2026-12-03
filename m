Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302589;
	b=qcgqfEkvUBq6PIt3jDxLPOMuGwp0H/gqOZvAHBEclOkn+bh66et8/+w1+zwOdfxUOkP6
	 a/MjUwa7HIfpgloC4yVLxMC5tmAppmvQguhF27Nvrqab8JhQumkKH03ZsXfu3qnaZZIdo
	 GDsKqs6p1UGzqmUx+6fN5ZPFTY978XdNyDCmEmYdhLGzTgDFkJIU0KdFGRdTuFaHYPX1w
	 k2Q0BjY+7rDxR2mTNlczipuNK416/+XaTuhJsMOApsm3Qt7KYDF4SmJ9H79VlMakqT/+I
	 fsukkTqCi51crsA2YnAya7oR3VnAH8XFgOSwPUwFo9B+Yj/XeRsVhmAuHKlq1sU612g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302589;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zJnyBApGA43GGAZmzXpwbsZZ5uZ5X3BcL1ISLrsXLv8=;
	b=BlBbu9zPkc/cL//lh3HKilNpuPNrqM9H8S+KqyvgCqprxeCLs7yyMhORXkuQd67ftWot
	 1xuvizbcM4DaTkIGaqrfR4u2vwgJFAI2T+TPTkmnHCeFjKmKfaatLsMSm88p1QnLqs0DL
	 fi6PUM+Tx9ezDtHQvK4Xt6b/nO2VyK+zRmKXjv8F6R1d7Pq0fw7+Te/kTe8MZvHePmaxM
	 Uz/Cnw9AeZMcGh/lFvH7fxDTkbOsF6ezo393GHulEhaPli4b8fynJc3ysMlj0ynEixbp4
	 Kq4a8VLzvF8c0JWKQTSowtXhXAyaUwHdWd4VkOftDyEJusNP3FF+TsM4HBzZeui+uDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XkyHF8vm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j93atkQx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9103606A32D
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 12:56:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9103606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XkyHF8vm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j93atkQx
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGODv1684259
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 12:56:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zJnyBApGA43GGAZmzXpwbsZZ5uZ5X3BcL1ISLrsXLv8=; b=XkyHF8vmWaXa4JHI
	X5qevXWDkOsZmKMoD2MB1/1nLCNX3KyxeIy+4d7hiR9aPQC0z3WmegIPvKo1m0fX
	Flkjyy/VZ3fpCRZuCdNUrKXVeS5RI1NjuTpgVr4hv3qx+wVlTrqBjPCi+RE95eGs
	2geY2Vl6iE2hbuQza2Dsuh2lMlzMURDuKTAdEUx6wd4QQafU1gG3+t0OMQlfYAcx
	4NWHkh7muK7oxNq9ncIuYQ+fB17wd/ePsORDeoz9B+/xFTVqC47gdZiORp9V1QuF
	ReAgsnGxNz/wkdtxI46jp0NHf7LLfO8JR933Modx14XRkODnI9QYH+WLGW0PCte8
	MvPi2Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6durnd8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 12:56:27 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9496156f74fso187323385a.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 04:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796302587; x=1796907387; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zJnyBApGA43GGAZmzXpwbsZZ5uZ5X3BcL1ISLrsXLv8=;
        b=j93atkQx6PE473/qdWVKubx+6LovEHh9Vo2+Y6phSL2JmKPsK5n/vXkzu03bVgIg4R
         4nTWfr8ibfs6uBk6Gq572hW4175+pFr6amGL+chVxkPcrqHmMwWrkdmY13LfYmH9AOvG
         axhFeTMsr8sfDRxOdlu2w3ZuzERsRILshQbKuQB14+tINon/N19EAyAT/lFlwnf5kwyv
         Q0P1ZIOLfzA2PmZAZUPXjYMVMJhlNTwWG6OppPrs9qjaqdPhgZyjbUvwszK+j0XT7qMy
         bcRJWlcD/2yqj5NlfJEJpQTx/ymf1HdqOD9BHmLQK5HeY3NFpF1dp57R0qPZRiGF7TW0
         oP8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302587; x=1796907387;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zJnyBApGA43GGAZmzXpwbsZZ5uZ5X3BcL1ISLrsXLv8=;
        b=K4FOo+HoB2xhBxmkknt32ezocFlvJ+0cpHDNknS32rgt4h/IZwGtOOXZssrd6RFI17
         XQSoArbkohHBRAXPlOqTHo4S6u9Jba2S8ZUsel+Yc9SJPmoSWHi5Lm/TLBVyx3hm9A+N
         bhZitUKM7AEm0QbOxm82O3/br6dwYk6gkX4C/9YH75XCRAdA2D6j5Q2BHPKFlbNFF+cp
         3Z//VO4Xb01Q9KTybhr1lknjWk+nzUfNJ4RM4Tjzr8eeomEkt2Wf/i+0Z+HqIV+UBCOA
         Dz4SmsCv2lghhmobxwGdfO/9I94zlg1aM/U59YEskfI/ScDt1N137lDtAV5gAiueIlVw
         /5yA==
X-Forwarded-Encrypted: i=1; AL+hErGu3hksU0PY8j4BQ/doJzU9ufnwQBZHFRGRz1rpZP6NX6AGGkhQxTQvqV62U7UIjI1Vz+ZASGFC2r5FT2wX@vger.kernel.org
X-Gm-Message-State: APuU4Z/EaO/Y4I9XXGRdlsokseVu6MJB3dawsw9Jo3pMTYJy4TGJPDZR
	oEFSaaxYT7OEwTinolit71fD3ZUWQc/MEdBnZQWGCvYXancH8dxg3teMc2FMY9TU0RCVdAPyO++
	BhAwPN+8NlI3ftTGhMqpie5c1poMGMI63p6zQTiVdNOnuwbqkFze5KXqvHzI1PJ1kvQSf
X-Gm-Gg: AZFdTZfPAUun/5LP2SDCE8DAmV6EQm6TUvH3yntAT/SEx0cy530kydt+DhINE9Kk2Tw
	Wyx3bg2/CJ2mffwaImyBfuiF/BKc8L//18zUbDzfw/RgcCmsNdfpZpGs1abMvfvzHDVEnWKH08e
	06pU/FMpUGG/Vh4siQGhkYP6OZr02WTleTnetMVW980XHm/mXTJg1btGAazFCN1vbbyc6ft+DDl
	Non9dQBgOKRaSLDySB4jKLBSY2Xl60HzUkm0PYnEgxqb4Qi4JOjj/Q8gQxPzUxatlPvQVmQI0u3
	SHiC8lAF0SyraN2oH40AFVs8r2JwmzCDfDQvyu4pc1cUhB0guZrL1dmZSwnAy08EGVFpmrpNsWy
	0dIvO9kAbDW0zJhTAyZIFcybeqAheaeU7QwnHGQuXMCaJ2NTHZ75A6VyFV3az48Dzo011FQ==
X-Received: by 2002:a05:620a:4728:b0:949:436e:45f1 with SMTP id af79cd13be357-94a74197409mr362855685a.0.1796302586944;
        Thu, 03 Dec 2026 04:56:26 -0800 (PST)
X-Received: by 2002:a05:620a:4728:b0:949:436e:45f1 with SMTP id af79cd13be357-94a74197409mr362849885a.0.1796302586429;
        Thu, 03 Dec 2026 04:56:26 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8d0dbsm1464941766b.31.2026.12.03.04.56.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:56:25 -0800 (PST)
Message-ID: <40596762-0304-488f-b7bd-8efccdab527d@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:56:23 +0100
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
Subject: Re: [PATCH v3 1/3] soc: qcom: Add pmic-gio GIO framework driver
To: Fenglin Wu <fenglin.wu@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-rtc@vger.kernel.org
References: <20261118-gio-framework-rtc-driver-2026-10-12-v3-0-52d78a8f43ee@oss.qualcomm.com>
 <20261118-gio-framework-rtc-driver-2026-10-12-v3-1-52d78a8f43ee@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261118-gio-framework-rtc-driver-2026-10-12-v3-1-52d78a8f43ee@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: UUuFN_Sqh46CKoYD-ALopdOgNEcCqsZU
X-Proofpoint-ORIG-GUID: UUuFN_Sqh46CKoYD-ALopdOgNEcCqsZU
X-Authority-Analysis: v=2.4 cv=ZsJ4uN7G c=1 sm=1 tr=0 ts=6b1166fb cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=HUBsdQqwCrYbS5pXLCAA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MSBTYWx0ZWRfX13zj62QXLKy/
 rYWHLhkBRLYIu+Emy83tDcmPReM2T7naZ4X+v+M/m3pNiYm1X1MQCbHCjzmpUukwcg+AUbtp+2q
 noiZnjZ6HnQ5+YAoE0Bho4SBluc8tEhHacqTC0gLvaIAV7WRNIB5qFP2KHtPRDRjFBmAPgYDTsd
 vzJa3jaFn7ol7unfENWyqaP7MuaaqASVBBoZEomMbqXSzErTOVU4ro92sIfQ+jnAnc3jEm6OptN
 oY4KgHm9RsP7YtcB0ytKyD1K5yPSTGBrvSC/SEY9WHPcXeGAaNZp7Xw6FOj7VnN1vMK0Rq/tsd5
 +4+nZR6dntc0xmWpjVoEuoIY72LppQChWyPhaFi3WIh0UUxWXTOcaqjLuY8KihYbPlhE5XkR6D6
 sc3mVFLIKukpudAyOzhh9jCc+ikNtUsVgpuy7BBwx3/T9Xag4Hw7K3uI+tdI9358BpLtv9/IZ4i
 g4dWMhjX59rgxXozyfg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MSBTYWx0ZWRfXz7vnr70ey/Vt
 5QNhPD/+3CgmK6p9iqs7cpYw9kxz2jj2yaYUqADfI91XJIH6Ajt5k/2xqZTB1RnWP6fW9gCJ2Nj
 gseb1NDnkG5j5B8nLNbXgf/BDIHua8s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 spamscore=0 adultscore=0 malwarescore=0 bulkscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030051

On 11/19/26 7:55 AM, Fenglin Wu wrote:
> Qualcomm SoCCP battery-management firmware on Glymur platform
> introduces a new interface which is called General I/O (GIO).
> It exposes functions through fixed-size register blocks grouped
> into virtual peripherals such as core, battery, USB-C, service,
> settings, debug, and OEM, etc. The data blocks must be accessed
> using block-aligned transactions. It also generates alert
> notifications which could be identified by a pair of peripheral
> and alert ID.
> 
> Add a transport-agnostic PMIC GIO framework that validates register
> accesses against the common GIO register definitions, and exposes the
> firmware register space through regmap using transport-provided read
> and write operations. The framework tracks transport availability
> and notify consumers when its state changes, and route alerts through
> a virtual IRQ domain while retaining their payload data. It also
> provides a group of managed helpers for registering GIO transports,
> state notifiers, IRQ mappings, and auxiliary consumer devices required
> by the transport and the consumer drivers.
> 
> Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
> ---
[...]


> +struct pmic_gio_irq_chip_data {
> +	const struct pmic_gio_irq_chip	*chip;

Nit: odd tab


Konrad
