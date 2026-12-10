Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899053;
	b=a8JRHxsI9N/Vl7VArw+zabJqobL+fhUF9FLi3x5j9mbqOHMAzspPFulBYB/FneFBpZhj
	 Pz9tveeWh4KOsABlO4w70CW6URhM5gjBhXS2FEbbDJFp6ic9k+AHn5da8LGgLm0TbMDqP
	 mkQLZeHWDmq+0dxTkTxXgGEgMMhDqhWGMJGrxduHTLzKGG3hyaGUoKjBy0iAt6hbG0Eyy
	 tMyT3lECzsL+Rxkdvh9vWtDjO4lPQApgkwsbZrfqe/OEwgs6yE9pargS8iGqhQKiqu7C5
	 j+nbkqUosOaN1ty9Ug3j1kKi4vDVl5zQEZ6ktsvzzmfmzr72LRTEZZ/vyg/8nZA5dYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899053;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zmf9qqjFgp5UZ2AtjY+2AKW6YH8ZKsz+YoQd64bGypo=;
	b=Ssq7iQ8FGeBu/u6Co07QDKygthva7ufw/d7K/IvwHkJBPAx9GPif3KGO8gHDG4pK40Mo
	 Qm07key26/DAkN/ugfVPQSXR0iH5ukpQ4BXoslEUEshWL93A4ERJljOBSPOlt31OjtTCv
	 rmCf627h5kn54Q37LTxaCrFel/HS49ju/xHvIyLMQzlCU48zjgE7xJQRge7ET9vPi9P2/
	 55eftElavRiNRGkYBug3jqurhv02bzX74DeazYLCORRwse8bKRSLGhloRhup+zXT3ymgn
	 uHdVGBH6pUs+8lEuvkEM3iyHjcRxeS5a0SDD14Q/jNAOHHNILYsIgnFW4bkp4XMFLDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pqmvz8hP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HV6VPn0A;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E52BD606A696
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 10:37:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E52BD606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pqmvz8hP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HV6VPn0A
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6nS1G2749072
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 10:37:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=zmf9qqjFgp5UZ2AtjY+2AKW6
	YH8ZKsz+YoQd64bGypo=; b=Pqmvz8hPEE5z6JQ9Ym4MEmmzUQnM9y/ZxEmOMlVN
	ttpmFsU3hEhltkMr2txS0BWLgYcmt7DGHN6Ukxgp5e0iaE6fBN0fGX2y4dgkfRbL
	pjwl3wxvUpGRVhv/+PDYMxWumkZV0iRB/Eosfgs4dGA18yDOOHdhvv9kxPC8HOr6
	saZsAgybEAvlCHXoA1lJlKHdDLqF4PHYFeI6f+bIHGCcoEAzgw0S4R6qGhGPusIZ
	sbbkToYNIMy9cZNXnKfa2+UG6+sprrHEYNneCpnUiN4siGRhJ0cyoSzdIXVA0/gB
	3GPwp6WZLomG6K2LVc8xEEZizLndpH/Z84ocs6vfgqjR5A==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3bbsat-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 10:37:31 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-990835cec5aso572005241.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 02:37:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796899050; x=1797503850; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zmf9qqjFgp5UZ2AtjY+2AKW6YH8ZKsz+YoQd64bGypo=;
        b=HV6VPn0AhepvZAA81/G7Ga3S/PnCTESQNTkFPII/glyozfhOSJeUZeRoJkU/8rw3/c
         EdFYHNJvnoJ6MgX21HziUwyYRYKoA4YdNRzS9SEbvuCbwp1HZdppC1g785jkWpaSJvUX
         TFbwJOwYYNg2pcYzH3seHqo7LBlsYYpH3QZj0k94tY+6WLNKTBQ+wDjJXOcN1bNuUYig
         aGjsUbv0sunXacAum8GVLv+hYMRnCYMbPjb7W2Vat72z0+z1uyX9NTQ060EpakApSHil
         qYcEc/U4wbmeaEeS2ZXefko1VhtF9nZJMv5+Q/63jeSpn9VksB/lDAJ7w2bIpLM2LzN1
         BRSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899050; x=1797503850;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zmf9qqjFgp5UZ2AtjY+2AKW6YH8ZKsz+YoQd64bGypo=;
        b=NqLrXnGImOtaguqMpu24TMmCeWFjJ7tpssaLNV3cGLGvXJz3E99axktgSRskMwNFG1
         dr6i4sTCAGrREFM/PdZb0AbIhZ0ZmsjMnJx6oetaWNh/J8SeSXdyQC44Ks6TneXwm4k8
         mtrAwkc+9WGZVcrDGTQrNYerjDFRQertYISO/IjIlCf7lX9WVQaFK2etc9cbzzQ81Djy
         tq9SmcLD+BgzxyxDhFTYz67oCTN5C7cakbvWsEzVouTAc7UQrRStwHQIwDCIS2n9MMg3
         488DeyOBDCDu4IBzL+gPPaLe174Sr+I1RYp52C7x23+0OhnEpppCwtElL95zCwrxFEit
         8kHw==
X-Forwarded-Encrypted: i=1; AL+hErFy48fYw1qUeTVwBF6Ms5z80rcE7C7MPwSCGzFhJOr6kHVVzhxnDRZsc8As1vadD3VEC9Mi+cZucDP4uNd8@vger.kernel.org
X-Gm-Message-State: AB4q+uGFikunLCghKd06AFdyRKeM1pNic+xhWRORMDBNsoVBlv7SscJV
	MDms/2a+/jDI/MruRr1i1URA6szih6yM1+51QMLPPM29L7zR9onE/JjmQIbsE2XsBtNh7EshqoH
	LMjGC4yD/xRTR8ayjxjUBxE97M7bHQOHBALuRIgZwZWup5/VYUkt7jetAXPf2NOzi0ztS
X-Gm-Gg: AZFdTZfsjB2orGgswRI9NHJq1GcxqYms1pCPHGL9av7TarFF3m9DY5w5FU/xJ4ZIxPp
	EZveiqE8c7167ddd5mIaTHa6xYNMaUxZQhJ0+l1Yl9NKcYFpR5JuoQQO0rUcjJndK1n7NgjjBJW
	7qPlux63GpWRkHJB1pcR5LwBYEtiUwKKKLjEkOfSi9vta5u0NTrpNZ/febwe6PkYgIozpDdQqfY
	nwf5DnxowjXE3CtDTfoxbiKIEhpStnZyS/h83tlekks3eDt9FMMIP8t9kAZZQHwHFFGABCuLe7j
	8DiPuAPh4KvxAIrpXIqzZxfg3FuW40IiuduQkXaLJSz0oCtRiaCJkIJzHv4GLp31Om2P9KX9fO5
	fckfvPJYKKeS0s/FFnIkrXRx5HwuGd30orCp94Vo4Y8zzRvcGavEX4gKEpXbM0xICWGvy7g==
X-Received: by 2002:a05:6102:14aa:b0:7d2:ed1c:da62 with SMTP id ada2fe7eead31-7db5ba3bc65mr1093722137.28.1796899050208;
        Thu, 10 Dec 2026 02:37:30 -0800 (PST)
X-Received: by 2002:a05:6102:14aa:b0:7d2:ed1c:da62 with SMTP id ada2fe7eead31-7db5ba3bc65mr1093702137.28.1796899049752;
        Thu, 10 Dec 2026 02:37:29 -0800 (PST)
Received: from mai.linaro.org ([2a05:6e02:1041:c10:7d20:e20f:a77f:4ef7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5a66sm12751186f8f.10.2026.12.10.02.37.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:37:29 -0800 (PST)
Date: Thu, 10 Dec 2026 11:37:27 +0100
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>
Cc: Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>, Eduardo Valentin <edubezval@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH 05/10] thermal/drivers/qcom/tsens: Bound sensor
 initialisation by num_sensors
Message-ID: <axqA5yT2ik7M4qk-@mai.linaro.org>
References: <20261203195529.3063246-1-lee@kernel.org>
 <20261203195529.3063246-6-lee@kernel.org>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203195529.3063246-6-lee@kernel.org>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MiBTYWx0ZWRfX5ZkkR/Est20W
 ofxcv2IjbRXihTxxzeOThW8iz1RgOr8ZzC4UZTSHkQ5YUiyPf3jDqG4zrKqay1caRLT8YH60+2H
 0iSKTdLcXfbvmKK5Z8LtSmx8/pMqgW4=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b1a80eb cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=c92rfblmAAAA:8
 a=VwQbUJbxAAAA:8 a=kNgu-x6N-_1K-_LttJUA:9 a=CjuIK1q_8ugA:10
 a=TD8TdBvy0hsOASGTdmB-:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: LuICVo7xeW9xUZA863VTzTiuQAOzzZ2j
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MiBTYWx0ZWRfX8OZAKnyTQSWN
 3VCR7sXM2Go3kxlXMJsCaWeO9KyQGMIaBlhpp1lf8xC+mcKlbq5GGOCe2u8NYStvBZJuP63dzUO
 R5iLQrSfZDtcejA598M52mTMk16gWrpuddLN3MIhgKib6iKSvAi72qc3vw6Ry6e8Hghj2hqpxj3
 Sx/dbE8Hyt3BoDbzl8vw6LdDSeRQFjXi3PWw1hz6o6baJv9eOK7yweaWksbHUqAT4lIyq/tNPAr
 Ke+5asvEPW6rK/v8+zW7rcNA2HLafSt71j33BFEWiM2tnC1g9F2NtSBQ2JpiIWdOyW1qfBr4wS1
 axjw61C17HCiTi1JHjHWkM+OysBiX8Q3v9g+v+ZLlGw5/DLZT03Dym+ZhplWWggJrI26XSLSnk9
 YuEkkg4cUIYfaDnRla0aqC3Z6ei5a83m8hjNfzo5KegRX2k7dVo2I1zIFoECmxNKmybU76YF1kt
 3o6M6eNVY1KyHlZDEyw==
X-Proofpoint-ORIG-GUID: LuICVo7xeW9xUZA863VTzTiuQAOzzZ2j
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100042

On Thu, Dec 03, 2026 at 07:54:16PM +0000, Lee Jones wrote:
> tsens_probe() allocates priv->sensor[] with priv->num_sensors entries,
> which may be smaller than the SoC default when #qcom,sensors is set in
> Device Tree.  The per-SoC init helpers for 8226, 8909, 8939, 9607,
> 8952, and 8956 index priv->sensor[] with hardcoded constants up to the
> SoC maximum, writing past the end of the heap allocation when fewer
> sensors are configured.
> 
> Replace the hardcoded assignments with static lookup tables and bound
> each loop by priv->num_sensors.
> 
> Fixes: 6d7c70d1cd65 ("thermal: qcom: tsens: Allow number of sensors to come from DT")
> Closes: https://sashiko.dev/#/bug/linux-f4750172-f8d0-40d4-94de-1c800cb4cc51
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/thermal/qcom/tsens-v0_1.c | 67 ++++++++++++-------------------
>  drivers/thermal/qcom/tsens-v1.c   | 49 +++++++---------------
>  2 files changed, 41 insertions(+), 75 deletions(-)
> 
> diff --git a/drivers/thermal/qcom/tsens-v0_1.c b/drivers/thermal/qcom/tsens-v0_1.c
> index 32d2d3e33287..468da9e513e2 100644
> --- a/drivers/thermal/qcom/tsens-v0_1.c
> +++ b/drivers/thermal/qcom/tsens-v0_1.c
> @@ -209,69 +209,54 @@ static int calibrate_8974(struct tsens_priv *priv)
>  
>  static int __init init_8226(struct tsens_priv *priv)
>  {
> -	priv->sensor[0].slope = 2901;
> -	priv->sensor[1].slope = 2846;
> -	priv->sensor[2].slope = 3038;
> -	priv->sensor[3].slope = 2955;
> -	priv->sensor[4].slope = 2901;
> -	priv->sensor[5].slope = 2846;
> +	static const u32 slopes[] = { 2901, 2846, 3038, 2955, 2901, 2846 };

Why static ?

