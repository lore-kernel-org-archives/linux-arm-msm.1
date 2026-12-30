Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798591531;
	b=t6kHgzkD2BcJM6G+zpceUHYW/aY7rwAcazPwaNYJbcXydDSWpGDQd6KOXCd5a8O9FYt+
	 wVuGEiqv7RtYYD6xRMm8N9vlmswty4hdet2tdot3SYMXwcrpp5XhOX1EaFUo0k/v5fqEE
	 4y6gaxvxNpYfoU8gEAUWoTsYOUw/NJOWKPVQcv/pzG6Hc7zaOAzahX2zmHlZY7/e8NOH3
	 DTOpoq0kOIU8v09r7TxvhZphgR7woTCTOWuTidXFhQmhpVw1tV+nnQfvwFSZ/6+qqnh6Y
	 EynneFf995OnuBuGKGfVR7jbOSg95laI0eMtqoW0whLPxuztUiCXJ6aYjyj7uiroeXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798591531;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lQ8/KjVGDB46O8fEfIFe5ARUmF8zmBRptwqq4dM8ih4=;
	b=JoF7OjWiMCV5KRU/yJxc+1fQil0i3oxys34IiSjqMvdB3sA8TV8dIHTap9UAwON1ZIlc
	 fu/gGdoupzf+xb5IkSJib1jCGoXg1KSyprP9PJGcCEPe3ditSdlxW3i6jkQXM/OKc6cTl
	 KXtHW6Bg26NkYOTcn1bKLy6ThAxWPAfuvfYUzhMQJX08v2lESqhEznAG2Nc+HVrr4maK2
	 Czbe/KyftUIfdUpNUGcASX44XZ077wiE7ZS7TZC9MK0g9O+Mb2IdutrBoQ27kp5uf4lTO
	 EqZRHwqVmujQoptzDSS7hzVWNzZRzJ+pcDRFtII3GeDTgjAR8bVXlgQ6lHOYE5egYZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bdoATACR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gYI7MIeP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85F49606A68C
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 00:45:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85F49606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bdoATACR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gYI7MIeP
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbGT93092436
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 00:45:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lQ8/KjVGDB46O8fEfIFe5ARUmF8zmBRptwqq4dM8ih4=; b=bdoATACRStb8GMEg
	hicuSRitUYGarahMzV7rx2OltGF2hBpZ/RASwiPHFNDdAztOTGwcK5x8YTDlzz9M
	4nr0Vvy85KJ1vgFlGZusewHUDPkRDG4kQZaHYer+Azi/oRDnENOLX9HIHXbKbG0M
	bA9MYWUWU/Z31hjc2pHrFdDVqs1YAcxxXTftxDsbqCNjGPfwv/c4W03dwTnnJuv9
	de7i9nVcS4STk56s42JVo3IphDOAZPfwZTgTmQsJdeQ1zAnF3S73GGFi0cBIpoMA
	iRgtPG+2A2d2SUnOa84zqfhaPXhccV9eyQm9e8Iv278ChXuxbrT8HlRE3zcx26PU
	R79A7Q==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvmawgdbr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 00:45:29 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f7a4f1caddso35420555ad.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 16:45:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798591528; x=1799196328; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lQ8/KjVGDB46O8fEfIFe5ARUmF8zmBRptwqq4dM8ih4=;
        b=gYI7MIePtr/QiYDrTJ59RIP4zIf9lZGffmLxaRDAEpL59j5b3pQlLvV073e34ZY2+H
         iw6LGjJQO7SEqm7h9E5G3H5DjOSFDOejLxyT3+uw00tkwnW/ckaJ8adMVQTkx1D6hmjs
         Bs/vZyJ2apb+Pm5nKEhhtN+PHjEx0o/1RdaKejPRZfsEH+F2F2nlvoSFkgT87Ivz9ypt
         tAI8ghnsOKChzFE9vCebBitwXPcJS1iQjoVZERi7GYIPdWEYBGXW9KAjlyPgR99ZOAim
         K/489hHQhkOySUshaP50A1isgMPva1omviEFTWAUpEBZXlOw1qUEsGkybizThjGBocJA
         PdOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798591528; x=1799196328;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lQ8/KjVGDB46O8fEfIFe5ARUmF8zmBRptwqq4dM8ih4=;
        b=lw9iBBiOqExJZa2nie4dsXoe8bynbh+ips3lNWdh8lEzZRxxFLozVQJukt0mOOabpL
         C7fwqGL4u2EXiBKCu+hs3nmYECMDJHg8TVkQVm4YHucEt1yxnk1RPkeSHU7tH8jTFokA
         p6gjP9gOZ8neZ7umy/q2/p47GGkdUPROehJOqzOrBDz0TwbhTXNkwBrufjD7AGQ2ZAAI
         AocoKwMflrZkJ3QPjtpH4QRQPpA6VP6GohSJb/XP8P6q+p+o52gY+9lVTtn2nfGvB3Y5
         HmjMMSAnJf/sdVxJVvr2LeWWoaHfanfIWi2MijHz/Mo7xevpdyaKxWmT4wELlvyH401s
         147A==
X-Forwarded-Encrypted: i=1; AL+hErEww74zNVGKKahAPkci+ttBk8+NwaBL4awMCB2704/3sglTxrd8rXbr/1GFxzMRICUvfXXW/ODzdDbZ8saU@vger.kernel.org
X-Gm-Message-State: AB4q+uH2fWUxFBPA5hmNdoL2hAGd/G2sigjmD46taZ1dX3Oq8KkqB9lO
	pTug+XiRm7YLOfxArDFjLQVAVlZT9QgGaX+y4axVCu0KoHa2niV7MxdmhXJR20xk+MlzsK4kAnm
	qN0va5S17K2t3Y9+3tL6gxZ2Tw5BkMasMR5aW4NI32DesMBKKAtut5RbataK/hObI6ko=
X-Gm-Gg: AZFdTZdfGtnivaVP41te1awQ1U2Ecl6QzS0alydzudoYCqonGDofA1KPYGUGBzDxkwI
	wKS7gZrLh/0t9laTGs+ltsIyrfWmEIGh+r8yii/7P6zYwAhgck1xRO31ihZoR8F5N+sefwomKZB
	3Al0wJefTdGu/2eztbATTvQC8CylCcg2GViTJfVXIcQGn0kADGuG/zMxz7u/8OitSSWC5SX1V56
	IBmuY8EuiEGIWnFDffIxA/z2BbWPOwBMHZGZWZ8rjVW0G605GBX3A+yb6cLb8fTQmD4vxyuQiOw
	FQcNgx/mGrRE3UWyPFGJv+q3CnWjUGK0UQbC3MlL77JhVyKJwoGCIONWcG1Iu/Xp+HkLxfiKB7V
	3dHKG1zdGpI2/iMPblWvx0lv5V41TwWopCz/jiESj2y83H8nE1wrvHdUgyDdyBJw4I+uQZ4Edim
	cpeC+8xwkuc1a0R+U9l/4P2OPqxmzyxAQiC4H8xCzUnAqLmjqicD0ji1w=
X-Received: by 2002:a17:90b:4d84:b0:3bb:c3bb:ce02 with SMTP id 98e67ed59e1d1-3bbc3bbd4famr19114527a91.8.1798591528081;
        Tue, 29 Dec 2026 16:45:28 -0800 (PST)
X-Received: by 2002:a17:90b:4d84:b0:3bb:c3bb:ce02 with SMTP id 98e67ed59e1d1-3bbc3bbd4famr19114506a91.8.1798591527435;
        Tue, 29 Dec 2026 16:45:27 -0800 (PST)
Received: from ?IPV6:2406:2d40:1b46:8208:1ee8:14fd:283e:2e64? ([2406:2d40:1b46:8208:1ee8:14fd:283e:2e64])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm50843561a91.5.2026.12.29.16.45.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 16:45:27 -0800 (PST)
Message-ID: <47444205-b5e4-4843-a007-ff755c0ce134@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:45:21 +1100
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
Subject: Re: [PATCH] tee: qcomtee: user: reject a response to a release
 request
To: Hungyu Lin <dennylin0707@gmail.com>, Jens Wiklander <jenswi@kernel.org>
Cc: Sumit Garg <sumit.garg@kernel.org>, linux-arm-msm@vger.kernel.org,
        op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org
References: <20261226000750.58504-1-dennylin0707@gmail.com>
Content-Language: en-US
From: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
In-Reply-To: <20261226000750.58504-1-dennylin0707@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: KfAJGkvCnmDB8JW4AaiLy1K7rdNpiMHD
X-Proofpoint-ORIG-GUID: KfAJGkvCnmDB8JW4AaiLy1K7rdNpiMHD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAwMSBTYWx0ZWRfX9CXK2MlZKm8F
 EzgcebwMVEat7E7j/rg6eDE7PhdCngH7a2pKpIkD3FpWD4DQGpG+xY6U2zdRah1rcqaJEeI2p6H
 FEemgsIBR6wnDse9+2nfG/50sssxM6I=
X-Authority-Analysis: v=2.4 cv=I+/w19gg c=1 sm=1 tr=0 ts=6b345429 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=BjNYZ6Cqun6gM-RNZHgA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAwMSBTYWx0ZWRfX0OXkxCZUes5D
 Uvo4/Wqi5ouzuATvjSImDfEsnyLX7VRq/yqG0wHmQR+1/2aOZuDT9iwFH0XLyF6T8ai0XrdYuvz
 EzkwER1vf6QZZeUXFsvQu2jg+5SU76KeQqb9ls/H6woXgBbMIPTb5LHyfKrp8Xd10JLEP12Ht/s
 /ioYuFS2N72f/xKXfFwiBJBWbI1jVsouRnirJ6ot+F0Mm/xW1RQdAF04rIwV+QOpCEcJ1l+dLVz
 GWmVwgfuQh6+Cgn1td3g62WpHyVFVFKHB9Mx9RUoSH2tTVP4crTfca531u+WxQAvnXQgkueyGdt
 rstZuWPXozdnuIJ6orEALkwUMwvZ/rWVy6MAjv4a0P9Vp7JYNIpRTHbn1/vBnlq2vOkfWF6LowB
 2ZowOzt3rXiIKCio3yu5LSft/rX6Eiu+GT+EPpgcxIECHOvhwm5qpswHcUwV7xYspzwFMyS5GSh
 7MJ8OVGp/MYhbJVA+AA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 phishscore=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300001

Hi Hungyu,

On 12/26/2026 11:07 AM, Hungyu Lin wrote:
> qcomtee_user_object_release() queues a request to tell the supplicant that
> an object has been released. No one waits for the response, so the
> completion in this request is never initialized. However,
> qcomtee_user_object_submit() only looks up the request by its ID and then
> calls complete() on it. A supplicant that answers a release request with
> TEE_IOC_SUPPL_SEND while it is still queued makes complete() use the
> uninitialized completion, which crashes the kernel.
> 
> To fix this, return -EINVAL for a release request and leave it in the
> queue, so that the supplicant can still receive it.
> 
> Fixes: d6e290837e50 ("tee: add Qualcomm TEE driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
> ---
>  drivers/tee/qcomtee/user_obj.c | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/drivers/tee/qcomtee/user_obj.c b/drivers/tee/qcomtee/user_obj.c
> index ff424fc364b5..e5efd8a6afb6 100644
> --- a/drivers/tee/qcomtee/user_obj.c
> +++ b/drivers/tee/qcomtee/user_obj.c
> @@ -671,6 +671,11 @@ int qcomtee_user_object_submit(struct tee_context *ctx,
>  	/* See comments for reqs_lock in qcomtee_user_object_select(). */
>  	guard(mutex)(&ctxdata->reqs_lock);
>  
> +	/* RELEASE does not require any response. */
> +	ureq = idr_find(&ctxdata->reqs_idr, req_id);
> +	if (ureq && ureq->op == QCOMTEE_MSG_OBJECT_OP_RELEASE)
> +		return -EINVAL;
> +
>  	ureq = ureq_dequeue(ctxdata, req_id);
>  	if (!ureq)
>  		return -EINVAL;

Thanks for the fix.

I think it would be more consistent with the request state machine to
check for `QCOMTEE_REQ_PROCESSING` in `qcomtee_user_object_submit()`:

	ureq = idr_find(&ctxdata->reqs_idr, req_id);
	if (!ureq || ureq->state != QCOMTEE_REQ_PROCESSING)
		return -EINVAL;

This would also prevent the supplicant from submitting a response to a
request it has not yet picked up.

For this to work, we need to dequeue the RELEASE request before dropping
`reqs_lock` in `qcomtee_user_object_select()`. How about moving the RELEASE
handling into the successful path of `qcomtee_cb_params_from_args()`?

	if (ret >= 0) {
		/* No one is waiting for the response. */
		if (data->op == QCOMTEE_MSG_OBJECT_OP_RELEASE) {
			ureq_dequeue(ctxdata, data->id);
			kfree(ureq);
		}

		data->np = ret;
		return 0;
	}

This way, a RELEASE request in `QCOMTEE_REQ_PROCESSING` state is never
visible to `qcomtee_user_object_submit()`. It also avoids reacquiring
reqs_lock and gets rid of the goto done_request across the scoped_guard()
boundary.

What do you think?

Thanks,
Amir

