Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796371201;
	b=1GWa9WlLOFlDWK1NQtBte4Fc0CigB/VLkJ+slSHp1yti2U6hN1mGOIt+c8jFz38trGOH
	 5YuG9GxPnFw4MzHcVUQwHgxzbxQDJlYWT/ByPEA1WsG9sDGOSOjgvb3V4F3gZreXaRlcO
	 k9VFe+qujRZHEtYEw6r/SaHFHqWRIIzN57G82qmHVI4e27Wk0KH/fsonTUF4zvW1+YyXN
	 DXfl289Coa7q60j/F4uD8IPk8Y62ZfHAEmEk2kRjwXbULMm2j+GyJ19fIazG3yWVttWNY
	 oQ7d/2GuNV8KbF1SY9Be5F7YUi2L9f4rnCDrz8ZWiOWxqzax/pC+T/RVyAPAej5eyYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796371201;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sa5M36zDX8lfOcTYkiHczaZCj7weNqWpsfpuC/WGyh0=;
	b=nlzW7FEpvPd0V/f93AZMiVd5lcHrQpJi0MUlxKeel1NPcI6s4COx7KHtHaRiv7qFTiFg
	 8sm8og/N+Dme1xQK1qG+6LYHgEXYOZ+x7lYuyQlsMb0vEhCPdd2qvI61/7fNJPMmHgAKZ
	 ez3ov18j7oZlfA0Cow76MBDdLOrq8hKGp9E3ulxUe0ZIMKngBt3FkBqLXhN7LG+Ptq4ng
	 S4/+MKgHrcU3dHU6C3liKPTTvGdAclcN1uIO05fA5RHw6p7uoCQgARgkTNnpQkk+YBNQ3
	 CxNWWY6HCqI8MKH6c8pe5jfwxoLZfOmnXujdFiv55qAVeDqZGLgK0piCAUqsSQu05Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DELQNx0i;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DIYXPsr4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F9A8606A336
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 08:00:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F9A8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DELQNx0i;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DIYXPsr4
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45MMT71698871
	for <linux-arm-msm@vger.kernel.org>; Fri, 4 Dec 2026 07:59:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sa5M36zDX8lfOcTYkiHczaZCj7weNqWpsfpuC/WGyh0=; b=DELQNx0iRU03me0p
	6LJxE2SWefGdigEPGbRTjhFIZlEVIv+I8ghug6qiY19QMB6WniuyrOBT1mggJNBW
	N+QVAEw4YpWND8X9LAB6v81VCSJA9Zdgo8kqpC4udFHtTbcDT8ws65AkLyT+xPCQ
	/KGp1/oJMSPP2GXe5HL2GLz6HtaWuF2qxkWXSTd51g+7ChvwxeCuTbCFuNW9yQRq
	AVjp7V1pEcQnl/4btfAQyHW9Kxl1CuwypZh474oFdKevYDbLBiX1UQXHVVp27cYr
	7qdQT+74uT4D3xeaY86YWWe9clGjs20WO+wjmz4MQDazfvKIHTUiPqNmSreufrvW
	LBFEaQ==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7xrf9m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 07:59:59 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7cc01d48a1bso1394892137.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 23:59:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796371196; x=1796975996; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sa5M36zDX8lfOcTYkiHczaZCj7weNqWpsfpuC/WGyh0=;
        b=DIYXPsr4cDaMMlONzCfpK+QwCTxNhCn/BjdH0PeLPRgglUTH8bMsZsnCiF8a6fTrZ0
         QdaPL3G5Ivavr4M/Y13fAy6AcJodlWttBdBhMzTlTRJ4ELrjHBEc5yftm3oWmeQnbVnr
         wL41Q62wu+vDPB+nJ5lC539NuQz/yhkDhoUOi1BSk9Edrb/uDDmQ9RWe0FG2siajK/dB
         uKfLhuI+jgmj9nAJr98yYDOKBrM06Sp5OBOnOhVL2EqH8yrT/HT5Blt079bHj6cWFTxa
         bxvQr0K7m1uBYzSyCrUUEPn1isBiQkCUD2sVma8ph/Wg3mbSnVUgGbSA12XSoSQJhpFp
         5nvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796371196; x=1796975996;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sa5M36zDX8lfOcTYkiHczaZCj7weNqWpsfpuC/WGyh0=;
        b=f7nX4u4s3qTj60N+j8y0dAlcC5MnvJAi4sRUqOQAIk7CdEsYcRjsiMwUnTHRUaxtk2
         MDXtd7gID09p2dQ8Syy/bhRvF33zaEhUCI5zjZy5EmH56eHYXeJaYqbzoLftUB0c8tw2
         28gSWJLTD2kF2+rIERmdtSTx5lWitRY56GuQAF+198mZ9xcqf8TkKgnzDFukmcCst/t6
         q6hBKKFn6TvLZy7bYC4ocQAbzpHR4ne7tpUAJkdvyJngu4EhbsjBOMThTH92ihV2Jpc1
         JlDvsG8o4VRIj+DdImEQIThLeqbqNIO3n5WvGn3z8PmiGK2XDiZXPLYjMdYk99VwXhlj
         EGCg==
X-Forwarded-Encrypted: i=1; AL+hErGDpqKq86F39Vkscjy+4Q9wI/ZRt8PbxpX9jt8guYiFi2u4xNeZHSOZHNQLByXarq7UCkx4TzQHLxH95HKX@vger.kernel.org
X-Gm-Message-State: APuU4Z9zNzps/mn9ZOS0+7vz+Y0jStjufAc9ENFYP992mLUB9OtDyvYb
	jSWqS6MoMDWQWiYDb5VS8FgGXcmT40rhGcBarJ1VV3i5Owj2rUGJw89Zg65uoQDXsLbyFSdnsBh
	OtRjoPj6r/setI0WLYgKZUYD58YVkaboMUcOGI6iTRN8JPlUJqfVEWygLHc8KqvY2xdpHmZIawq
	fu
X-Gm-Gg: AZFdTZcqRXhX0EfV3e6tcBKhV+XkVvk5P7iNj39pkhgx2by+Fq/kM0kBMyq+2PU/Res
	CN68Z7ruAvRTB0qF8AnLZgW1eX2S+tibvEcequ2nyWzVsoL7LdhmqYVDNoEZguqSCMw555DeCdp
	9HkJhnSo480eLKuTjovx8EOq7ohWSPyrRwrNSyhvIYDXOfU+BJsGel+o4COJy3ybZS8yEUNhFma
	ehCnLivaKtN06SBzLd8GEZkGMBIOeNFMRPm9NlTXL898yXAEknKk+QUieruZqATflZg4FKcGHnN
	sHR8TcW4vU+eyxYsXB1RUdlHf+k16WHYKtyDAPDv+PAXnuVFJso7E3eDbnMydGIToCYr6MC1pgD
	Dg2R3V+2Z+hXLZs6eaeah/SilQxELX5f79G7TGbLsSX9t5LWkEiV7LbFOLvgw1yEvB25LkFEgCB
	XhzQt+E2ZCapE8
X-Received: by 2002:a05:6102:84d1:b0:7b4:9eba:69dd with SMTP id ada2fe7eead31-7dad6b641fdmr2467446137.45.1796371195663;
        Thu, 03 Dec 2026 23:59:55 -0800 (PST)
X-Received: by 2002:a05:6102:84d1:b0:7b4:9eba:69dd with SMTP id ada2fe7eead31-7dad6b641fdmr2467442137.45.1796371195252;
        Thu, 03 Dec 2026 23:59:55 -0800 (PST)
Received: from [192.168.25.64] ([94.155.124.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm4026777f8f.41.2026.12.03.23.59.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 23:59:54 -0800 (PST)
Message-ID: <a709655a-4cca-4478-9c79-ec4acf836c2a@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 09:59:53 +0200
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
Subject: Re: [PATCH v4 08/14] media: qcom: camss: Timestamp buffers at start
 of frame
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
 <20261203-camss-hw-ts-v4-8-c271022b4b0d@oss.qualcomm.com>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-8-c271022b4b0d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Jv1kP84C c=1 sm=1 tr=0 ts=6b1272ff cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=eGCDHFSXubCXFTSSGhjuOA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=C1iuyIOyw383eEmvdYgA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-ORIG-GUID: VK2U-TX-HfAGDF_s9gt_QrBjyixm_lN8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX93MYyJK7vs3u
 uUbCqVp1YejV+WXmW2A5AZUuBeBl5Za6rLWm07dnBjU9mreByMSd5pYljC8RzvcedQl70Zl6UZe
 ZzCLZgC37UwBtDreIUa90InP/t8TDaJ+psPsxMhVWUR4FvDDaZbWqo94MHHt6GBmXCx/FVp7U0v
 XEhqpUxTkgFq1mmRleKfCmdKbklzKdSVY3lgqal3IDpW6yvgJQQ01TSB5ZnlEbntpFci++Zq6zL
 Gwvu46nUO72qXLzaEamvxxTohgb2JzegmAmd7+XAK9tHAJOdVczqTcSvuwKXRxgCpeaSc0HipXv
 wQpKz9vYxrJk6hmQ9c2NGyY2XO+DOB0nXdVnIBLP5aMYg/tQsE0P5xhFYjcfQ71H3GVVqtnGiNq
 40V2nH+rsn0wpuRIwag9h2h5aQWUFj5aKBsQcTX0H1lqwLqJvm5TkLg7cyFvpzLySGi0gSzqlsJ
 hwcyDM156xUxzBjJGSw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX00B71lzwb9KA
 dYm4LMlZNiQq74tU7eIvy4mX9nfy7Yh35Hbwdz61LuwoOdG1pBuib8ZRN66oku1T8D0eMT1iBtX
 akzSn6Ww3+m8pM71vNCuNcK4oyiFVv8=
X-Proofpoint-GUID: VK2U-TX-HfAGDF_s9gt_QrBjyixm_lN8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040031

Hi Loic,

On 12/3/2026 6:53 PM, Loic Poulain wrote:
> Buffers are stamped from the write master done interrupt, once the frame
> has been written out to memory, while V4L2 defines vb2_buf.timestamp as
> the time the first data byte was captured. Use the SOF time the CSID
> already computes instead, handed to the VFE the same way as the SOF
> sequence number. Hardware without SOF tracking keeps using the buf done
> time.
> 
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/camss/camss-vfe-17x.c | 9 +++++----
>  drivers/media/platform/qcom/camss/camss-vfe.c     | 9 +++++----
>  2 files changed, 10 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/camss/camss-vfe-17x.c b/drivers/media/platform/qcom/camss/camss-vfe-17x.c
> index 75f83601da8ef671d8a9f63e8df264729bf256f2..25840100a6565aef25140c7c472cd302573c9477 100644
> --- a/drivers/media/platform/qcom/camss/camss-vfe-17x.c
> +++ b/drivers/media/platform/qcom/camss/camss-vfe-17x.c
> @@ -472,7 +472,6 @@ static void vfe_isr_wm_done(struct vfe_device *vfe, u8 wm)
>  	struct vfe_output *output;
>  	unsigned long flags;
>  	u32 index;
> -	u64 ts = ktime_get_ns();
>  
>  	spin_lock_irqsave(&vfe->output_lock, flags);
>  
> @@ -490,11 +489,13 @@ static void vfe_isr_wm_done(struct vfe_device *vfe, u8 wm)
>  		goto out_unlock;
>  	}
>  
> -	ready_buf->vb.vb2_buf.timestamp = ts;
> -	if (line->sof)
> +	if (line->sof) {
> +		ready_buf->vb.vb2_buf.timestamp = atomic64_read(&line->sof->ts);
>  		ready_buf->vb.sequence = atomic_read(&line->sof->seq);
> -	else
> +	} else {
> +		ready_buf->vb.vb2_buf.timestamp = ktime_get_ns();
>  		ready_buf->vb.sequence = output->sequence++;
> +	}
>  
>  	index = 0;
>  	output->buf[0] = output->buf[1];
> diff --git a/drivers/media/platform/qcom/camss/camss-vfe.c b/drivers/media/platform/qcom/camss/camss-vfe.c
> index 73320bffcd48936372a2b2c4f79b09d3575bdcec..87fc09f7849c6e147d2a3a8fc85233c2e1f52ebb 100644
> --- a/drivers/media/platform/qcom/camss/camss-vfe.c
> +++ b/drivers/media/platform/qcom/camss/camss-vfe.c
> @@ -456,7 +456,6 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
>  	struct vfe_output *output;
>  	unsigned long flags;
>  	u32 index;
> -	u64 ts = ktime_get_ns();
>  
>  	spin_lock_irqsave(&vfe->output_lock, flags);
>  
> @@ -474,11 +473,13 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
>  		goto out_unlock;
>  	}
>  
> -	ready_buf->vb.vb2_buf.timestamp = ts;
> -	if (line->sof)
> +	if (line->sof) {
> +		ready_buf->vb.vb2_buf.timestamp = atomic64_read(&line->sof->ts);
>  		ready_buf->vb.sequence = atomic_read(&line->sof->seq);
> -	else
> +	} else {
> +		ready_buf->vb.vb2_buf.timestamp = ktime_get_ns();
>  		ready_buf->vb.sequence = output->sequence++;
> +	}
>  
>  	index = 0;
>  	output->buf[0] = output->buf[1];

Looks good to me.

Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>

~Gjorgji

> 

