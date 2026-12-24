Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798100011;
	b=bPWL01DTFiTbyzJGvUi4J2yfoRwvspk9MvOo3kVrOsY7Qio7KxRAEM5OYb/jspuqjmPp
	 cgSCcpTOOTBiyB8HgSGYm8SquOESp2Nbo1SC/2yEugjiWenOuNcvhsGkl8eMbvnyKcq0j
	 B5ZEL4jA+YLZNuI6QRrgprCwhkFEU8deBi8JTW/a1NF5RmuYX5XzVBSlf6OKvMrb8bGzG
	 RhmZ6i20mcTPywc3knps77sgOXy6DdOTMrejSDqygJ3JcSeQ8mAX+k76ZM8b/oDVr/mp8
	 DbgHPP/RwCRfjy41KyGWiV8JM/Zz8KbKfFxtRg9ji5bO2nzn7aUN2471r8hlH388pFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100011;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=udoicjDKayRJsOUxQcCCwfknkEfZyCDsmYdYGwJeLjg=;
	b=4HTzSdAMKt6ZTYZzFu92YTggYWQjomefrcaN9wFH4gX7LmCIgF7m6j2ipnnVPx6955TE
	 YMEknGI+XjFhayFughxU87fGyCVfCDc1KuA6UI7XLndqZ09Z4A3sig6E74n/3o77qWjNR
	 yY/klUTYV3plwVSg2zev7+R/GbyiN66npYwuCyaayO7jnlqF7eRKfXJyrb1vDlhPayt9W
	 rtcMGfvtwPWYAwaGfV3IMoBc1tl2KcB4/Y6fG3OPHsM84Cdv+spIMcooI1+1MpXZAY33H
	 ab4UMzshh76Jw4edpj1HxTAWv5kYGi89U5ilFeXbgfnsIBvfhXjHsxrGp0L6gkSFDGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mYyR0KqF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VdBGOqrC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F2A0606A31F
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 08:13:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F2A0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mYyR0KqF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VdBGOqrC
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5ShZN742651
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 08:13:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	udoicjDKayRJsOUxQcCCwfknkEfZyCDsmYdYGwJeLjg=; b=mYyR0KqFe1aHcMA0
	NAjivRE8ZwlzW7Y6LNUeCzhVEOjdNyBIcfund1SyNAiqJC9zih+M06DadWz8C70l
	T9ROUa+t8R25Ky/DOE3zvTnu3SxP9tnvzbw1rdWQ+D4yAdLwmwjN9tuOGGaTmitA
	Hn4lWRzI6tjco+yk+ef/ap8tES0pkCjvyaOIFLm/1xgmGQilj8BKrWq3MVl1M3Kq
	4Sg8fQxR9ImQUF87BkoJJlSLDVtpbEzw2FHYgjQBJZ8baC6yCzQ76Sqs+ues6mXF
	G6Cm4eYS/6SeS90sly8R6vGxk6AZCxkCTNQCswAUhYL9niFcV32DleWpvyS0D8Ey
	qCnWFg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfxnjt74-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 08:13:29 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e0e9e61bc9so2132085b3a.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 00:13:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798100009; x=1798704809; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=udoicjDKayRJsOUxQcCCwfknkEfZyCDsmYdYGwJeLjg=;
        b=VdBGOqrCUt7VfKsHpvV7NU2Sk2vqlfymQ408C3v6kTe+HZA/7bV78WUbx/YwDxpb8C
         X4RIqfaragth4yry3adoGznzHrd1hrWgXAyKYtf7PqdU2alZZOfC8NeU6I2IQGQMuCC3
         utUQIj34haRIyPFbK1KCqDKpM6yuBhqQauNz+FAe+KcBME6hBB7yaPze4LvsnOWZ/9St
         kKUmCAMAZi1F6KXsGs9xEbUy3fnZivddgryEky2tsFMkMAV+j1/fUtzjahQ9buD1TV7e
         R198Fw3dDUmCOu99S97xzlPCNJ0ndfhaJqnWxVb4UUSjYtTA6u6lK0PAqkA3USy5lnN2
         oNCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798100009; x=1798704809;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=udoicjDKayRJsOUxQcCCwfknkEfZyCDsmYdYGwJeLjg=;
        b=eK/WXye7M7NrrEu4BmtGU2A4UUq8C2p5n7yOdu1jMkrzA3f7ziAc0dm0QvihxmaXL7
         6hLzUjiLvULQSqnnCWD2y5HB1YKkkpwxGur/GInJEY4O1tmskcpAzoZQAN/jMcFWcxWq
         +ilZhMgeO6cmA/gqkRnT8CxCkYZSFigz47KVJMX9HvNH+jLOgjHvzhSuwLJsqfEd1dTv
         dYztbVIUkwST6/fHQjemcewPoST6MgX+aw/oelkrVu9GFphz/tmppnFjhpVSy4rsrsgp
         Xh6StUFghGUS854G8juH2loviJAVWNc+e1sy6BiesyzGocX0nB7yaWn8ekKy8GKhI79C
         edJw==
X-Forwarded-Encrypted: i=1; AL+hErGgGojzBQKS5r0Liq56LyMdFWSRzOZ0jxheVSXvsePPSaVidenzBlr0Je0HaB5gVdOY4ivfxApCNvxfHuj2@vger.kernel.org
X-Gm-Message-State: AB4q+uEk8nOw1fi+29YAQShxMMKCPlbIGaP1n0JifKaC+vgvQUwS+zq1
	Ach3GDdxUNkkkA/gLtn3hidtc/ScTE7mPmKmo9soDMaWF7dzw82MnuX3JvRTInPrCeRAo5zAqFy
	Phd++Ku1mWhYY1fgZ1AWc7TO8nPx3seU5F2Rj3DJqR/uTwMMT4NdhcclYv6NwBkOiheqx
X-Gm-Gg: AZFdTZf3EUYVb3vfTnzZP2q2RVZPa3VJ5Zg1m/tEyA1RjMVHrV1c1tOZaE1VK1fkCjK
	2QFETfgutU6Pr1SROaqhH+XmxFxXDG/Y5vcXTybNtc+acoI9NLEyEF0i1J1mH6i4s/bvCzv++re
	jaQalyYNSHAiOBNOiDnjYP/7b9LOMr7GhM35p0dm2jE1+5w4nH7pu3Rg81Ko8zD1hNomfFvmHyL
	8/cZHntz66QTj9f1bBOM95E+i/FA850yF5TASlqdB29cAj6xILxVBjHvzS8idpzb5hfp2a9Xf8y
	cG5Qx3QpQaKOgNgrtO7e+xlL5wDZ0iac3oLiVPNEPFscnNdg9C9mN3NEPEYBmdvCxILvqGkaNO4
	rGgKJzykk+hoXGvmqaX7zVn3VrMQrIeeDWV+4HPiecDbPM6ZKWhVXSoKh7gUcrtudL8qLhFrjwf
	9/3Qb47vslfnDa
X-Received: by 2002:a17:902:d58b:b0:2f7:653a:5d28 with SMTP id d9443c01a7336-2f7723261fbmr73786425ad.42.1798100008987;
        Thu, 24 Dec 2026 00:13:28 -0800 (PST)
X-Received: by 2002:a17:902:d58b:b0:2f7:653a:5d28 with SMTP id d9443c01a7336-2f7723261fbmr73786235ad.42.1798100008544;
        Thu, 24 Dec 2026 00:13:28 -0800 (PST)
Received: from [192.168.0.6] ([183.82.187.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f72cf31eaesm85477545ad.17.2026.12.24.00.13.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 00:13:28 -0800 (PST)
Message-ID: <8a1a0056-a433-4f69-b305-093805f396f5@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 13:43:21 +0530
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
Subject: Re: [PATCH v4 3/3] media: iris: Use firmware reported count for
 output buffers
To: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>,
        Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>, stable@vger.kernel.org,
        Shigeaki Asai <asai.6265@gmail.com>
References: <20261218-fix_dec_seek-v4-0-e05542fc5440@oss.qualcomm.com>
 <20261218-fix_dec_seek-v4-3-e05542fc5440@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261218-fix_dec_seek-v4-3-e05542fc5440@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: g4Yjh_srkt0b-RHME1GlEqV4qc5gYztv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzMiBTYWx0ZWRfX7lCB4SGNcLah
 nz4ExtJOoF0dQS54Zf2ZFeOdVKJhXqPxWaFwx6NsKcbuQxCbTzHqYzKWefKpUNI2eoMrg1YRWyh
 w21vAOHTw3LxPYZ2SluZDECbwkWEY2hXMvsDEhp36dN4W7Ow6jGmkoaWxG42UKPTC+hq4oSNEk2
 ybEiGP0xsrVbL6Cr9Ime3fXXC4ikSdVEyPwPJJhlPWyCofkgH9giBlVg8II0TWYj/UyOsagoZh/
 LdQ7nS8S7QguZ2RODxtehN3yzdHjDBFb+UENbAE7z4sel9Yx8S88gyvcHjWzMflpvKkgVZn57nl
 lcEcbq6iJtImfmVhcOAUaTKlVdgB7zjiUE8ML8qhWK0fvpKPqmb9+ozr6KliplNQqpD4gYdKC/G
 BrR4taLkKn6delG+OkKoa0YVylJlKLK7bqsByDF0aEKglSwG1/0jQ1+A8fVv4Qm76f/xBjKt7dn
 nEbUHmgMHBSeEt0wRJQ==
X-Proofpoint-ORIG-GUID: g4Yjh_srkt0b-RHME1GlEqV4qc5gYztv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzMiBTYWx0ZWRfX84eW3Ku9Irv0
 Nok4i5lG3DIUhBRnBJEBYvsJ0OFiFH06rPZebsuzdv2cLMYz30N2Ya6XH+3K52zo24sceP9iXcF
 vwqo+sFJMjwEU1WfW4Rw8+UfCQR4Vf0=
X-Authority-Analysis: v=2.4 cv=J4U/fwnS c=1 sm=1 tr=0 ts=6b2cd429 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Kw8OHdQ2vmpEK0yXMDyT3g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=9EQrpMpjZpN_LU763MwA:9
 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240032

On 12/18/2026 3:27 PM, Vishnu Reddy wrote:
> Once the firmware reports its minimum output buffer count, the driver
> caps it at 4 for VP9 and AV1. The firmware reported count can be
> greater than 4 after a seek. The driver then reports a lower minimum
> output buffer count than the firmware needs, the firmware reports
> insufficient output buffers and the seek fails.
> 
> Use the firmware reported minimum count without capping it.
> 
> Fixes: e1f5d32608ec ("media: iris: Add internal buffer calculation for HEVC and VP9 decoders")
> Cc: stable@vger.kernel.org
> Tested-by: Shigeaki Asai <asai.6265@gmail.com>
> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_vpu_buffer.c | 10 ++--------
>  1 file changed, 2 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> index 574df1b8e62c..9845d18978c4 100644
> --- a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> +++ b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> @@ -2374,14 +2374,8 @@ static int output_min_count(struct iris_inst *inst)
>  	int output_min_count = 4;
>  
>  	/* fw_min_count > 0 indicates reconfig event has already arrived */
> -	if (inst->fw_min_count) {
> -		if (iris_split_mode_enabled(inst) &&
> -		    (inst->codec == V4L2_PIX_FMT_VP9 ||
> -		     inst->codec == V4L2_PIX_FMT_AV1))
> -			return min_t(u32, 4, inst->fw_min_count);
> -		else
> -			return inst->fw_min_count;
> -	}
> +	if (inst->fw_min_count)
> +		return inst->fw_min_count;
>  
>  	if (inst->codec == V4L2_PIX_FMT_VP9)
>  		output_min_count = 9;
> 

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
