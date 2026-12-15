Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304280;
	b=fJRsadt7gvPwpkZGqm7NjSBPKhiEEyJP6CwHgOBYgXCczq/AarEqePIccPRQxZLWvDsm
	 GPgFuVqvKlipWISJXfEW/1g0D0EfCg0JcbJBKAFSEVtB6ksLPvzsCnIEhhZ1WW4Mb9tBy
	 6VWhODS50Szl4kSQxp3ci4IL3/92J4oA7z2eXTzPBjX+4O239VzW3lFeUYV4TNL09y1s+
	 +Eyzb/eutz6KRozZ11CsCHwP3zaPoJSCc+BmwVKymGmfAqxW3vcn6YeHiiqXhN8rbvCMp
	 /Yl8F3liAewqtcez8x6M6wO6mwL2nkibAT2yKk6qOaiI126k2Fxr2BljQ5SauubL4Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304280;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SPu2nvoCELo3RJy1pFZHiqalqsW3oUInC60dIqGVOqE=;
	b=SLcbBi9ytEGVNjpCEQ4sRykRVLG15S59LZn5JvQFfOD0Sp3pQ7zCsEnTA0MYEzmkUmVm
	 EVDDpYH5ntuQyAqFnEpgpID+FFqTb+y9RWPf5hUwSEK5JxXtploAbpMbthEbw8x4KzR4C
	 exBpruXTy364KoHUse0ah9eU3/sBcZ2bgl2IDUqULiBaO8Wul/614Cu56xoxA2uwrNCnK
	 ajJA+JRQ8SQn06l1PKU3EkaVs4BV/9fpuKFjHzI5ANFl9+Q/PhvcK8J6+l0vqL8heJWZm
	 mlOP8+lqr5asUXGC57oSOZzIDCoUdE/oDTZxG1Xix17DZ0wQ3tj1+Q9EbMIliyejczw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="fhiXPDp/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AQTcpUSw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBE7B606A322
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 03:11:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBE7B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fhiXPDp/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AQTcpUSw
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEN6xCb733403
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 03:11:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SPu2nvoCELo3RJy1pFZHiqalqsW3oUInC60dIqGVOqE=; b=fhiXPDp/9YN6omfK
	vSq7xtF6wRmxHwHyDdiZ6yljKi8mtHqyXYh8igH95D3g2zW/EDVQcQS4UJYzaLYl
	pGnAWtny81d8PNlW3kru1NcEMqJIY4CoHQfYiWJNPSgyTMbgd2qUhytgUfQK0NiJ
	r2gtEIo9xJBx8lRqEuYw9HTbpZIfZSI+LSEfSC7xTAOEneBSHxdvarmXC3bUnsXo
	MC7LAf5bE9MyDDpbqqamnw1Hab+ZqVvUaBNGj/S1cj14QmJuFhXxSR18ZRkw+M2T
	Aa6i/2QI4jwbpopRY+LCAj1JDfJkXxpilL0XO8T62npVGKT0zXs7QuWuZZKiPLVL
	pbOgmA==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1kuhyx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 03:11:18 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d6036854so638334c88.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 19:11:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797304277; x=1797909077; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SPu2nvoCELo3RJy1pFZHiqalqsW3oUInC60dIqGVOqE=;
        b=AQTcpUSwyoPGGnqatA/gl9C87v0N7b7J+esNj0PtFcNePWL/UNXajJ4YF5vatUInbJ
         uEYgopr3A2J2l9LFCs8HQwPrlf2lpewyXMBt1UqCe9fy6gCQj9WiD/0PM+rVN2TP/Cwx
         XUWpEwj9syuizJ0biWZNR8Ix7eUnYS3LUnUMAmm4Vh+yTgiZt2xsUnPNdSR7V//EoEdI
         1qB2LN9Ord5s9ZznHtH9Yk8dGuNClGxxW8tRBxmL9lGgUDi3lr9LX/yTCWyUbiXEPgDL
         noudJU/9igY1T281lJAwQhgTF4DvlCwqqIZPlzkoMOLh/eI7w613K40gqIfmZtcD4jSi
         mJfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797304277; x=1797909077;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SPu2nvoCELo3RJy1pFZHiqalqsW3oUInC60dIqGVOqE=;
        b=xt4/kx/fNU0FuUY3axfPhYDmFEUAyKcJyfjvSyLs0mL+hYGKkKgTvKo7pUmiQlkcqe
         Vr1rLflgUjGlCQHo2ux67dcdt9T3cXYHZAS4WeTgkFN5hM0jrEkKzw+rEztY6PdnAYzP
         5vxJVfuafHo/4594NuYtYQBb/BdVq8/YQvKjRaGMO48yZ6WSQDLnMMWbBk+6yYqKSkZg
         KGyKmrb3ycib+fkyYroG0u+cA9Vlx9rpXXLa8/+Kf6PsaTlvpC95pZ3XPpETbFPBzP/l
         7omgn406udIdK4pqcYilE2I5WqCOHrI1i+z4CZCmwPzwz6J9dALyOXzVLDoI02A1G461
         PSiA==
X-Forwarded-Encrypted: i=1; AL+hErGL0JF+T7NODi3GKedAUoON7xvJrsNLvfzOlURcKhn2O8TuUr4NMO63HbjlZag97QHuQmuD+06TiXHy0uRq@vger.kernel.org
X-Gm-Message-State: APuU4Z8RLwgol0d4B0zJaW3BWKG5Zub6yvJsEtpUOZUkZyCkF93oU/G5
	ajcXPWVljmryo9S/r2QtVsCxkkXNswmjt2SZKkB9+edJUKjvEAzcY+8zJBJ/lpLw2d3yUFSosAj
	XN9TWlv+saC4FnfWIhQoNpoanuFyzWkKA5KCkHkTYGTzzPyqkJjlDFCKJLibEm9dPxfSj
X-Gm-Gg: AZFdTZeys5J32E4rhnGs5o1oeRLzQDVCzvkiNXOYQEJTR2B+684Ure8zzahJ+3lhakB
	RnGefQ8smqAajijdT8KGVv7GuQpPgYGVXkjvPgB8aN36pkrzYqKQpYJ1xM4DtnLFbTEFnJq3C2u
	EY54SfVy8uH7VnXml0+uFkw0UQ+88/dktZhiq2qyCYMD54Dw0UZOsilt+/X8pgqA5OmsKI9PgRz
	GWFV0ousKetw5qA5ZG1STbS7LromFFVl5y6i/9Tu6MwFtw3FmHbDkzN66s1CpozUHu4IaTdIo+t
	Q39QLXJyG8KPJmWK5F+iEFZiqRYP7Fy8s/0hglXZBqO/GmwbfJS389PO5rtAH3mdIGFHVwXaK5l
	KZ8dwUlndj9bf3imAFsU+NvvSMJidDr7/3dr+OCqlBWBDykZJEhZzbztakBpKdXWX4aNHTq4UOV
	Tk7cULbt2/nC5LAItmCTVNv5M16187
X-Received: by 2002:a05:7023:a47:10b0:184:5f2e:aa52 with SMTP id a92af1059eb24-1b62530b755mr6167144c88.16.1797304277359;
        Mon, 14 Dec 2026 19:11:17 -0800 (PST)
X-Received: by 2002:a05:7023:a47:10b0:184:5f2e:aa52 with SMTP id a92af1059eb24-1b62530b755mr6167120c88.16.1797304276775;
        Mon, 14 Dec 2026 19:11:16 -0800 (PST)
Received: from [10.62.37.63] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841f8cb3sm1156185c88.15.2026.12.14.19.11.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 19:11:16 -0800 (PST)
Message-ID: <2390bf61-4e0a-4316-b147-18beac2b87b3@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 19:11:15 -0800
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
Subject: Re: [PATCH v2 2/2] media: camss: video: factor pipeline stream on/off
 into a helper
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        linux-media@vger.kernel.org
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261029123107.28705-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261031041154.308030-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261031041154.308030-3-xiaqinghuan@mail.ustc.edu.cn>
Content-Language: en-US
From: Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>
In-Reply-To: <20261031041154.308030-3-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAxMiBTYWx0ZWRfX6zz7wLzfFTdT
 x3fVeyUBtv0THVtquqrkoLCViD5c6q9+po2eq3dWSYfszd5cMXjcoY2rsSCmH5/YuoZPZseGFnW
 D7pBErLEYYkSpbfnec98s6+ijAn1a72QrY27IJYzxjX7FBEZDngKfH3C0thKmkP6CSyeRXPDy0k
 W3qnR7fo5vGfb6p8AYEDBGboFQGYn583oJIrFn0Xho0uxm1FjRMwna3/QrZPqyKaJ/d4nCb4+Bf
 YpIYyrdnVMJOk/xZFcgdnFWz1WlcJrErFkbfg5aCQUHurqMualHJeBxvCJmkpJaiOS4efSyWsoy
 5z3BkWtEJUUoLGXCz1atPsdbHpARuSz59Cn74mO/PBygxxMqgQ8FBtTiEkmL0ka3Xgz4yAK1wny
 2muYyeb86QjqcC7Gpl1Q5+Di4b8gVwxR604lmTOlh0b+Hp3/nWiASeGxLjH48Xv6FhAH+Z2bPic
 iUzwZ69YZz68jNm9vFA==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b20afd6 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=vgOGGkMBKo6xZOJMdgMA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-GUID: p6iKIh0Kw_CIvAiFgyBnQSKAV_Dkk_g0
X-Proofpoint-ORIG-GUID: p6iKIh0Kw_CIvAiFgyBnQSKAV_Dkk_g0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAxMiBTYWx0ZWRfX+J9BZcyxGJE4
 cywASEuxQNXfu2uO3sLpKs1f1Y6M62W/WE+EgKi6VKI+vxH98PXAAgmwU6oNKEEqroa8ZhYy9Ro
 ZHJ35XmCaFfFpC9OBQXIACzMZKqGhew=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150012

Hi Qianhui,


On 10/30/2026 9:11 PM, Qianhui Xu wrote:
> When one subdevice fails to start, the ones already started further up the
> pipeline were left streaming, and the next start would try to start them
> again.  video_stop_streaming() returned early on the first subdevice that
> failed to stop, leaving the rest running while the pipeline was torn down.
> 
> Factor the walk into camss_video_subdevs_set_stream(video, bool), used by
> both start and stop.  A start error now unwinds the partial start by
> disabling the pipeline again; streams already in the requested state report
> -EALREADY, so the subdevice that failed to start (never marked enabled) and
> the ones above it (never started) are left untouched.
Does this cover multi RDI concurrency on one CSID, where the sensor
and CSIPHY are shared? Say VFE0 RDI0 is already streaming and enabling
VFE0 RDI1 then fails. Does the error path walks all the way back up, and
since the CSIPHY and sensor were marked enabled by RDI0's start,
will v4l2_subdev_disable_streams() call .s_stream(0) on them and
stop RDI0 as well?

I'm not an expert in the media framework and may be missing
something, and I'm not sure how widely this use case is used or 
supported with CAMSS today, but it looks allowed by the link setup, so 
I'm trying to understand the change in that context.
> 
> Locate each subdevice source pad with
> media_entity_remote_source_pad_unique() instead of assuming pads[0], and
> toggle it with v4l2_subdev_enable_streams() and
> v4l2_subdev_disable_streams() instead of the legacy .s_stream() call; the
> camss subdevices only implement .s_stream() so the helpers fall back to it.
> 
> Suggested-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---
>   .../media/platform/qcom/camss/camss-video.c   | 109 +++++++++++-------
>   1 file changed, 65 insertions(+), 44 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/camss/camss-video.c b/drivers/media/platform/qcom/camss/camss-video.c
> index 0852eb6f13..9a633ca066 100644
> --- a/drivers/media/platform/qcom/camss/camss-video.c
> +++ b/drivers/media/platform/qcom/camss/camss-video.c
> @@ -249,13 +249,66 @@ static int video_prepare_streaming(struct vb2_queue *q)
>   	return ret;
>   }
>   
> +/*
> + * camss_video_subdevs_set_stream() - Enable or disable a video pipeline
> + * @video: The video node whose pipeline is toggled
> + * @enable: true to start the subdevices, false to stop them
> + *
> + * Walk the media pipeline upstream from the video node and toggle the stream on
> + * each subdevice.  Each subdevice source pad is located with
> + * media_entity_remote_source_pad_unique() instead of assuming pads[0], and the
> + * stream is toggled with v4l2_subdev_enable_streams()/
> + * v4l2_subdev_disable_streams() rather than the legacy .s_stream() call.  The
> + * camss subdevices only implement .s_stream(), so the helpers fall back to it.
> + *
> + * A stream that is already in the requested state reports -EALREADY.  On the
> + * teardown path this simply skips subdevices that were never started, so a
> + * partially started pipeline is unwound by disabling it again: the subdevice
> + * that failed to start was not marked enabled and is left untouched.  A
> + * subdevice without a streaming operation reports -ENOIOCTLCMD, which is
> + * ignored here to match the previous .s_stream() call sites.
> + *
> + * Return: 0 on success, or the error code of the first subdevice that failed.
> + */
> +static int camss_video_subdevs_set_stream(struct camss_video *video,
> +					  bool enable)
> +{
> +	struct media_entity *entity = &video->vdev.entity;
> +
> +	while (1) {
> +		struct media_pad *pad;
> +		struct v4l2_subdev *subdev;
> +		int ret;
> +
> +		pad = media_entity_remote_source_pad_unique(entity);
> +		if (IS_ERR(pad))
> +			break;
> +
> +		if (!is_media_entity_v4l2_subdev(pad->entity))
> +			break;
> +
> +		subdev = media_entity_to_v4l2_subdev(pad->entity);
> +
> +		if (enable)
> +			ret = v4l2_subdev_enable_streams(subdev, pad->index,
> +							 BIT_ULL(0));
> +		else
> +			ret = v4l2_subdev_disable_streams(subdev, pad->index,
> +							  BIT_ULL(0));
> +
> +		if (ret && ret != -EALREADY && ret != -ENOIOCTLCMD)
> +			return ret;
> +
> +		entity = pad->entity;
> +	}
> +
> +	return 0;
> +}
> +
>   static int video_start_streaming(struct vb2_queue *q, unsigned int count)
>   {
>   	struct camss_video *video = vb2_get_drv_priv(q);
>   	struct video_device *vdev = &video->vdev;
> -	struct media_entity *entity;
> -	struct media_pad *pad;
> -	struct v4l2_subdev *subdev;
>   	int ret;
>   
>   	ret = video_device_pipeline_alloc_start(vdev);
> @@ -268,22 +321,11 @@ static int video_start_streaming(struct vb2_queue *q, unsigned int count)
>   	if (ret < 0)
>   		goto error;
>   
> -	entity = &vdev->entity;
> -	while (1) {
> -		pad = &entity->pads[0];
> -		if (!(pad->flags & MEDIA_PAD_FL_SINK))
> -			break;
> -
> -		pad = media_pad_remote_pad_first(pad);
> -		if (!pad || !is_media_entity_v4l2_subdev(pad->entity))
> -			break;
> -
> -		entity = pad->entity;
> -		subdev = media_entity_to_v4l2_subdev(entity);
> -
> -		ret = v4l2_subdev_call(subdev, video, s_stream, 1);
> -		if (ret < 0 && ret != -ENOIOCTLCMD)
> -			goto error;
> +	ret = camss_video_subdevs_set_stream(video, true);
> +	if (ret < 0) {
> +		camss_video_subdevs_set_stream(video, false);
> +		dev_err(video->camss->dev, "Video pipeline start failed: %d\n", ret);
> +		goto error;
>   	}
>   
>   	return 0;
> @@ -300,34 +342,13 @@ static int video_start_streaming(struct vb2_queue *q, unsigned int count)
>   static void video_stop_streaming(struct vb2_queue *q)
>   {
>   	struct camss_video *video = vb2_get_drv_priv(q);
> -	struct video_device *vdev = &video->vdev;
> -	struct media_entity *entity;
> -	struct media_pad *pad;
> -	struct v4l2_subdev *subdev;
>   	int ret;
>   
> -	entity = &vdev->entity;
> -	while (1) {
> -		pad = &entity->pads[0];
> -		if (!(pad->flags & MEDIA_PAD_FL_SINK))
> -			break;
> -
> -		pad = media_pad_remote_pad_first(pad);
> -		if (!pad || !is_media_entity_v4l2_subdev(pad->entity))
> -			break;
> -
> -		entity = pad->entity;
> -		subdev = media_entity_to_v4l2_subdev(entity);
> -
> -		ret = v4l2_subdev_call(subdev, video, s_stream, 0);
> -
> -		if (ret) {
> -			dev_err(video->camss->dev, "Video pipeline stop failed: %d\n", ret);
> -			return;
> -		}
> -	}
> +	ret = camss_video_subdevs_set_stream(video, false);
> +	if (ret < 0)
> +		dev_err(video->camss->dev, "Video pipeline stop failed: %d\n", ret);
>   
> -	video_device_pipeline_stop(vdev);
> +	video_device_pipeline_stop(&video->vdev);
>   
>   	video->ops->flush_buffers(video, VB2_BUF_STATE_ERROR);
>   }

Also, Nit: other camss patches use the "media: qcom: camss:" prefix.

Thanks,
Vijay.
