Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631092;
	b=UIobztiDdhgkub3kw03VPOJcrFZTseHOeD6mh42C1z73BxreX5YT4zhHGhx8wzlZXpv1
	 XTeyj/x74GnxGRXX17PaYcUYJxqmlNhWuKDm98XlPKtiL2vvKl+RO+AUN4RglcqnsdnOh
	 tjBRL8fZJAxdQD1RqcpMqiVjYw8+XljLtPEGPByxr5GmeUKMNNIvF+Af32klCwAAKOIxn
	 rxUEzuNtN+t42qQWdO/iVA9yqNKgB9lczQtz8qkhf9dL+bhJaUv2FTqbJngbCo6mMlW1l
	 /DjKOm6IiuOcWZvnHT65fpYbuXI5YoBgUW2UqppfHboWmbATkPGrDxpYaOlyX+UmM8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631092;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Kbth4l1rGtWk4+kxikxZEHM6ZlOn7N2njaipHd3rmcE=;
	b=Bkqbbbe9JqPywlKsnE7cU3aLlGdc2TO1XjDroj+Ot0um52D717N84WUGF6FQ0CQeRbs4
	 9X5a3/DlOJ88IixiY3HzZe6ehaNEaXwz7JuYFr1MqMi/YDQcJeKZDT+FqjlJVyvnbvFH5
	 PgMRvZp88kdLUQUd0fYLei+5bJd9ArVTbS3XeD3TnmPVVabKQ5G+oddoAeBazBvbYCnnk
	 WwjZ4lhX68OhONi14V37OR5qATB47Lo7uWhTWuv7fcEbXfTgNag7R/6ylnHFjKUP+XArD
	 OI/vUAxt97+2gnOIxb0rZ/j3/h9eE5+wi+noLqBh2h88PJNVyOLYjyEWwgqUjiOZSww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZB133yyL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SgFjZ6tY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05A63606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 08:11:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05A63606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZB133yyL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SgFjZ6tY
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k2Mi2322102
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 08:11:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Kbth4l1rGtWk4+kxikxZEHM6ZlOn7N2njaipHd3rmcE=; b=ZB133yyLBoi+P8LK
	0kx07U4NLmnmK3DRIUUBlxPRtq4+AkpFuTuxi9C2/PRP0WyYrgcVkcwsrsjV7M8T
	dE29+BRN2q6fBL5xq4ugfXHEEsNq8nJ8ZqFZhLR4SwiJrXh6OugyDuElhl5CCCor
	BCoDvMyZ9JQKIxBVa9+B2VC6KU4ZC05NdRhE5NMLZkfS3BGOXXa7uOcEADyQqs/x
	hgdba1vrhawVLfCrcmapSuEWwKPxtJLZEF4h+cIcImqTDqGWQTeb5UF9dDxwilwX
	yDT78QvLUrVue6bUTZcovA8wPc8TrNoIeuXLxwpcdMpUETRq/RTqPIn+H2MCKMiO
	RNcBHA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjs6e9n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 08:11:31 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0f5721453so31959935ad.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 00:11:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796631090; x=1797235890; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kbth4l1rGtWk4+kxikxZEHM6ZlOn7N2njaipHd3rmcE=;
        b=SgFjZ6tY91fDzZ/h04eoZCF4KBVxeWTn2Y2ZTYNi1GDpjwJmFzlXTx5ieS6Cl19NyB
         x/AGRvbZroShhmGsofyPlTawWH19dKnckPOb0ekbGd+xorrtzXTJssZqBMlC2dkYfwsi
         F2Ks93DtWcYrb8Ce8op62Dg2QGycr7ec3q+qWZKbua1i1GLMp4KRMMRUfLl9RW1a4VF3
         +Pm01eT4TpjFMDOCpolpSck0OoG8kUz1EmoyTJGT6Da+2FiZBZLfjkWL7RWYP85OukLe
         UEYG6n/YzJd4VKbdGELuwB0HfRTHpxnld/kQFf/NBnwcwsT3OcISStEtNA43uF8xZ/DT
         2KUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796631090; x=1797235890;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kbth4l1rGtWk4+kxikxZEHM6ZlOn7N2njaipHd3rmcE=;
        b=K1k3LqRDrn2lBg0s6FdtwHqhNK/AUBrCzIpzOjhCQ6m9l1T4piRGLdmYQv3C8KefO5
         nmhHAVlgUNqcya0HMw5oUlIBNelB1svk+vuDmNglsFjpmAjk3JtmXmkvEZ0I7D7Tz03w
         lNla8e2Na/QFVttE9A6Msf01G3kqPGWt8q3yoaz5RAz98S5MXy7+wSdZxzUoc6D2LcbC
         CuRvxx88fyGPeim05AsStdFfN0++fWansuOuoy5GG6DtddabDeQqZEyukc2hZItPL7Yl
         /kdf+O9ocFhzk3cfwLk1wznrOIszIeuwY73kHZ4NB2JYj/76/UdNAanlDWQgIYCqWduo
         LWig==
X-Forwarded-Encrypted: i=1; AL+hErE3IDSx6JLbuTyBNG7bLQNjpWi0TmH/tvv5ZNSZLt1NkFUd74U4/chie6kUE1lVAu2hcriDYsBM3vwGn/hW@vger.kernel.org
X-Gm-Message-State: AB4q+uF84L5PMwX/C2l2+N/rn+UgnTencywm1Jv3iHAe2oz22iAbQLuK
	jxhamNIrRahKUvt6dWvQdZQqiQ+KXnQKyfSRf7HcLt4qhk5j5GiZdCfWbe000sC1K65sMbWjRLh
	m41RRDB0fCSyKI4zos9P2y6DhNhq7MAGJfUfQh+0JLef38YGqE5MwwMFVoc7onzfkD/il
X-Gm-Gg: AZFdTZdelRKPpeLXy/vyANIS+L20ojJp3KNGEKBZlowULpi2ftb8ZTHdV4v984JyxnJ
	/cx+S4ySxvlbVTzqv7fUT8L8LgRUV9AL7scRYw27pvDOmY5q04U/fu7yWtYdAiqv1jBGn+Iq2YJ
	8tGRxLYtPfDnk6xPRbvSSG4ob/Uh1OkOR6Jktfc0k4+xhKWPeRgBt3ApmCYD92wFtEQ5BSkWMlf
	3ZS8/ySemW7fusj3LsVTHGUUhr25LsUvKoWB9qCqMNxksnp26ehx8+V8rPe0m97GIkf8PX9F15J
	240MGriYkh90O4z1AnCYbmTBMMYNaLe6wtyzhTeJC6AJ4LqW1PSH9Pty3n8moxOHCEhGHVJbyI9
	49fxNoMrkqvjZzoc3ZP0B1fnphB498bk18JOBcWdZe++T2UhTLlN9VxfGffNzJlYNQ7+0mhs5xv
	+kMUc=
X-Received: by 2002:a17:902:da90:b0:2ed:21fb:e764 with SMTP id d9443c01a7336-2f1ba13c22dmr97789505ad.16.1796631090322;
        Mon, 07 Dec 2026 00:11:30 -0800 (PST)
X-Received: by 2002:a17:902:da90:b0:2ed:21fb:e764 with SMTP id d9443c01a7336-2f1ba13c22dmr97789315ad.16.1796631089829;
        Mon, 07 Dec 2026 00:11:29 -0800 (PST)
Received: from [10.204.101.118] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c626sm43216475ad.35.2026.12.07.00.11.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:11:29 -0800 (PST)
Message-ID: <f183e2e3-5c9b-40da-a235-764049ef5927@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:41:25 +0530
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
Subject: Re: [PATCH v2 12/13] media: iris: accept gen1 encoder output at a
 non-zero offset
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261204-iris-vp8-v2-0-462f9b48d246@oss.qualcomm.com>
 <20261204-iris-vp8-v2-12-462f9b48d246@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261204-iris-vp8-v2-12-462f9b48d246@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMiBTYWx0ZWRfX5ZFIA+eXCMVn
 dUJGqVdOdjfJ3bT1IDNnK3M9wVqO0Jvpx/qYnfg3qEyh+VOojmtjgM06mqWbzVloU5WJrpMHTOt
 tFLtnv8UZk/+LcAVC9iUtQbPbVngfJdm0aN1M5r3upthAso6Z3iIl0h6UrJY1EkaQLPNL8222iA
 HzjVU7MFmT+dPJuhaX2Eop9w8Dh1m9H/y97bGeQRHmw3JSSBa6t575PgBIEY4CMA8/I+nMpRH/q
 Nec/mXgWmkqteHAhxAfNkAbMjsYR1MopbHa/lKMK2X8FDH9Vav9MncKFDgIFEQfPbXAhN5QLbyp
 Ma/pQwHoNrpe6PblpR68vEjpaxVrBKcAoVXvaEMIC3IhvmSPsU8L6bGExISorfuFMRSViPU4egG
 /+5+EX/O6PPHbGXORAwIJ6OfP33aWNCgRkq4wWNJZsfjRGLlXMKleGnV/9iP1gxXjstiiy0nubc
 SwJg2WHgaC0uVXEaWeg==
X-Authority-Analysis: v=2.4 cv=OqzaWC/t c=1 sm=1 tr=0 ts=6b166a33 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=FQIZhgJsgb4uwbOiQGUA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMiBTYWx0ZWRfX7UnJRrfl/cAT
 JusTOtIG/Mp3GGzfJl9ZOjOmv0GHpNugToh5oS6cOMrczrtqNDzD+CtVHKGpSeKbn3r8nxHcQEE
 dR2yO1TAn54HBzKGsh0TwtxrA3VibOE=
X-Proofpoint-ORIG-GUID: d0EEQvkatMxTM7nlpnS7QE_WS3-ecOj2
X-Proofpoint-GUID: d0EEQvkatMxTM7nlpnS7QE_WS3-ecOj2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 spamscore=0 clxscore=1015 bulkscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070022

On 12/4/2026 11:54 PM, Dmitry Baryshkov wrote:
> FILL_BUFFER_DONE handling looks an encoder output buffer up by its tag
> and by the offset it was queued with, which is always zero, and reports
> the payload from the start of the buffer. Firmware that returns the
> bitstream at a non-zero offset, as the Gen1 firmware does for VP8, has
> every frame dropped with "error in ftb done", and the leading bytes would
> be reported as payload even if the buffer were found.
> 
> Match encoder output buffers by tag alone and report the offset through
> the plane's data_offset, with bytesused covering it as V4L2 requires.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_buffer.c            | 3 ++-
>  drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 4 ++--
>  2 files changed, 4 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
> index b5588fd8997e..da8f3bd37f76 100644
> --- a/drivers/media/platform/qcom/iris/iris_buffer.c
> +++ b/drivers/media/platform/qcom/iris/iris_buffer.c
> @@ -920,7 +920,8 @@ int iris_vb2_buffer_done(struct iris_inst *inst, struct iris_buffer *buf)
>  	}
>  
>  	if (V4L2_TYPE_IS_CAPTURE(type)) {
> -		vb2_set_plane_payload(vb2, 0, buf->data_size);
> +		vb2->planes[0].data_offset = buf->data_offset;

After this, data_offset stays set in capture buffer. When userspace
queues same buffer again, I don't see it being reset to 0, so old
offset is sent to firmware in next FILL_BUFFER, together with
full buffer size.
Could you reset data_offset to 0 when capture buffer is queued?

> +		vb2_set_plane_payload(vb2, 0, buf->data_offset + buf->data_size);
>  		vbuf->sequence = inst->sequence_cap++;
>  		iris_get_ts_metadata(inst, buf->timestamp, vbuf);
>  	} else {
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> index 8de6d86e7c66..4d4bd5fa92d0 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> @@ -533,8 +533,8 @@ static void iris_hfi_gen1_session_ftb_done(struct iris_inst *inst, void *packet)
>  			if (!(buf->attr & BUF_ATTR_QUEUED))
>  				continue;
>  
> -			found = (buf->index == output_tag &&
> -				 buf->data_offset == offset);
> +			found = buf->index == output_tag &&
> +				(inst->domain == ENCODER || buf->data_offset == offset);
>  
>  			if (found)
>  				break;
> 

