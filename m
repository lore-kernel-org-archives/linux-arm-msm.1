Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336362;
	b=V4VmEcDSaPkJiC9/BjN2TOyIFA4GnzpJCPLfWtcvT6gg0vyjehasTWE2mqbYgcpctx7C
	 I8UCU2yOdrG8yg2w6wTcwzoEPwyeHtTeMZ7pilA+aHE7AYH2kWBlg6+s5HN3DcfgACA8x
	 qDeLMuhGTLK+6tlsM1ZjayVALlc2lJGvpRXzqEiLOug6CV+5CzDdRsAA6PVKr9TUYPqtZ
	 pkHcUGjC8kd9RIJ8TVjDw2uHsemLQMAR21YNXTjYKoYv2ILmvQRJs4CC0oqcaFyFX8oSD
	 B5fSfJFHpQfL2LSKqGbC/+vv/AJd6jAKmUmcLVCABJnG8rMyel3rOZnAQv169vfPRcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336362;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=feAonxzkxyJZqikU0rBPFzKaMEuzDyQSxCM/NTHVZQ0=;
	b=JhmsplhBOeQV0VbG4oPkhKSCTvpycgEwn/sHT/xb9w7U4n5u1ioD1Ra3hpGPH/EkOHax
	 dlbtTIJKUn32lJUjym/Yr5bw11mwEQGucs7NrlPuXVRrUPLHBCDHgND/K+3VqsLmi5w/D
	 g+WbSkOMqCzW5LLMPVNuZjlRF7cKBzxCWP4U0SPQRfjf82ztYfZEVkRibUMLf/Dneo4mz
	 Q307PeL6bKw1KxDe8B6y5X3ZeUsoFpPJLKu4M7d96fCxKQjsg5+Den1ETMyRGiA+VeEtT
	 jt1gmkFBukmph7xFo6rAPeLQa6qpijAyhuG4RUIboevHGytQX1cJ6x52B4rogLraQgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Ln/9jRSx";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GM+arEt7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C14F6606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:06:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C14F6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ln/9jRSx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GM+arEt7
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8t0Gj2763027
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:06:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	feAonxzkxyJZqikU0rBPFzKaMEuzDyQSxCM/NTHVZQ0=; b=Ln/9jRSx8Z/bVfMK
	56q9XjgbuuGxVc6l9ZOmT/vP9/N8RykkZeSTzRYZ0FW5KTzX5D1FPREs6ZVDhtCg
	ei9Jr4tZFQWDhPXEgFvvduvj50MlPx6z8ecdkYrZMG0sfv4mEcmLhK3i3MNjAoHt
	7ZctB5KJI/o67ENrPwkAfeoy+9ATPwsR3teGQyB4q+WyQT43HrMipSk3d6Gu71ob
	Z3/ENRfUscljFz6SVM9A/5PgxWJb0jTxtdH4C1YHqxFwnjivrJbu+a0FWpArRxfG
	Nim9+/Z2ChIeAVbDvVLfgxymnKFuEr6cUiTywR+7fSdy0wCc/n06BOdJYWWftXcJ
	qIrMwg==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sb8vt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:06:00 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f1a4053a0eso9031e0c.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 04:06:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797336360; x=1797941160; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=feAonxzkxyJZqikU0rBPFzKaMEuzDyQSxCM/NTHVZQ0=;
        b=GM+arEt77637x8N2KtB+yDRKNBevRGPqxvXigG06yUSZS6xNDm0KIPGjEvsy3cbPky
         AWNhVKbnsqFXk26hbszX/oU2zTEH4Akox7SINShO01q0dKana13LMHV1Atrnh0Cq8ZV7
         eTKWXv0+szGJt5Pk4+OonMk0c+KsW6MC/deykTw8twwsQGMLQqyrGdIMRq+FJ3jRBi/Z
         MtAMZWlgQkOF/OY75eJwuWtkWwGub1vfIe5FyYvOhroFDMLpo27xR0oCY+qVJs60Y52i
         4y/xmvhFmWECmpJFKMZvjWDVXsv3K5CKP5cjbwcAuT+U4Y8wXTu8fQ2Y9JB0QIIpf1tO
         xwTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336360; x=1797941160;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=feAonxzkxyJZqikU0rBPFzKaMEuzDyQSxCM/NTHVZQ0=;
        b=km8Qw67ul5zVpn8LTuootZbeTs5mBblWNGTWMbMdW9LJTnLYKpR8n56b0fS0+3S8de
         3ak3ZlTsWQCKgho7GOubIinANJ7/R8gtuDvYihh5SPb2qqZKFVVrYIXoFhL2sOCLHOHj
         de/oTRyUHX+HXjJHZ4OfHV4cMvQ49iMh4aIcoSqBpDatWJ9OeCDyBtUJDFfkGAxu86tD
         0P7o0L189LxIBQ84Ef+v8Hm5HXQnlU2p35mRZnR26vx4alp6xdc7n7UjU9Ki2qx1adls
         4AfP1+SrLAS8CHzsqgxUZo4ePxm2n8ha8y6RjRm6j9pWtCGjSKX978QfDavhMEsg8tfy
         +eIw==
X-Gm-Message-State: AB4q+uH9Q8clYzOzuP6mYarARYuFtmg2oU+yiE+5hLdLMuyJ30+aeqZU
	01JkZi3CCEzC7EtJAJd1xeEhegLs35DEA6sIESMqAXGAhNsfsIQhIduy5gq4M8IuHbSxyrhqIth
	ddOrbS/9cZoUAeqIejnkJzJT5b+XO33YpOp6m/v1HN5/QMub5aTa+RRnxfvD/2fjp+L7k
X-Gm-Gg: AZFdTZctTljoYfh2LQozAKKqJyFxExqqmlZL8/kcdn6wkQj4bqxBdD5GimfN1gXPoQR
	w/MHbsN24mBzQrrVtpO83IJ82d+hpNRcFJEM9uYS7aWBJALNHynDRnrRz+N7aUPviLU12YFIgzo
	EisJI/aXBjdz4fFqHiywELRD8s5VbseN9ulfimGLwQAwG/NlQQPE2AWqxAMH8k5igsVQDlXHGy/
	LaWzXKLVQ3LskuGxoA5OaxfnElAHtRG/8fdVnesWivGmS7hXs7IboKcYsDDTYd9Pj2vRrhjB4ZY
	oHr7c5hcF1pNqjE20FPHmMOk+XiqLI3fs5B5EMmam6jDRaJD3Q3MNvm7ZEiOkNTyBMeLVvq1ehJ
	5wQgbFSbtrAqSFLQiPAENFROaMQuDTAioRFlfTM1gc7xzFEE8PvSXh2uGFxXG04yi54PzzPA=
X-Received: by 2002:a05:6122:4a52:10b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5f1a16bf2ebmr547286e0c.1.1797336359972;
        Tue, 15 Dec 2026 04:05:59 -0800 (PST)
X-Received: by 2002:a05:6122:4a52:10b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5f1a16bf2ebmr547246e0c.1.1797336359508;
        Tue, 15 Dec 2026 04:05:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56577f85d0sm51471166b.25.2026.12.15.04.05.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:05:58 -0800 (PST)
Message-ID: <7c6305d0-9018-43d4-a290-e81ca944352b@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:05:55 +0100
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
Subject: Re: [PATCH v2 1/6] drm/msm/dp: don't depopulate the eDP AUX bus on
 component unbind
To: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Antonino Maniscalco <antomani103@gmail.com>,
        Sharat Masetty <smasetty@codeaurora.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, tingwei.zhang@oss.qualcomm.com,
        stable@vger.kernel.org
References: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
 <20261215-dpu_unbind_rebind_display-v2-1-c54133fdf882@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-dpu_unbind_rebind_display-v2-1-c54133fdf882@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfX1l/xpz2v29RX
 n9Hf9xNWFt6L52eAVSCbUc1aUsVeVS3AmNB6bDloaNK9/QgXMZ43+BQe1TM/N5D1c1nxVv9E1pH
 5KLV3lM+3BbPgn73FMuteUkRiuFvcE4=
X-Proofpoint-GUID: 2j_E4gj3qsOhyRCP1TF8LTbHFE0qkwcV
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b212d28 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=OF2pVuE9MXJa06HEay4A:9
 a=QEXdDO2ut3YA:10 a=tNoRWFLymzeba-QzToBc:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: 2j_E4gj3qsOhyRCP1TF8LTbHFE0qkwcV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfX0qxhCR8sZJWp
 vMQOjnruhU0It/KlUEogxrHaIhf2ST5WT7PMRsv/toxalJbcYtexB7RlXRyw9ORG+hmWnGbVtdP
 69+fwGHJxUqLDnyVHv5GV1KfwUc+278Oe/d9MQoFeBX3lPabdk/PNhQF3ou3amsXmzaTtzXJrrE
 SCy1iYMGmUpnac8KOv1/OdObY59/FasXqw62LYTH0mWnH3x2UsUrnILay9YHrULDbSl+KItnvBS
 apQry6zGgnWpORobbfg/x58zPsA3z9lkGYgoMVmcwCepj2BRsWVohvwYQRCukVK2xUNN4MTA4vl
 p/vu9GJl2mZnHp99yWk6VHHHutZEv52AtqEKMWe6H1OPrAUuX7blzTWQiVCgTszUvAlu11xpRBZ
 EFFGorn6czgfO34LZNa0hEXnDLM55z2VDgc52F4Yxzk2dSuAIjTJ9uYKMrqPb5K5NZbo5ZGjeQL
 fFQ8LF4fJICR/YcWh4g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150048

On 12/15/26 9:19 AM, Yuanjie Yang wrote:
> Since commit e2969ee30252 ("drm/msm/dp: move of_dp_aux_populate_bus() to
> eDP probe()") the eDP AUX bus is populated at probe time with
> devm_of_dp_aux_populate_bus(), but msm_dp_display_unbind() still
> depopulates it. This frees the panel while dp->next_bridge keeps
> pointing at it, and the first connector probe after a rebind crashes:
> 
>   Unable to handle kernel paging request at virtual address
>   0000000800000000
>   Workqueue: events output_poll_execute
>    panel_edp_get_modes+0x1b8/0x480 [panel_edp]
> 
> Drop the depopulate and leave it to the devm action registered at probe
> time.
> 
> Fixes: e2969ee30252 ("drm/msm/dp: move of_dp_aux_populate_bus() to eDP probe()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> ---
>  drivers/gpu/drm/msm/dp/dp_display.c | 2 --
>  1 file changed, 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
> index 3493cffb989a..bcbcb1aa013f 100644
> --- a/drivers/gpu/drm/msm/dp/dp_display.c
> +++ b/drivers/gpu/drm/msm/dp/dp_display.c
> @@ -239,8 +239,6 @@ static void msm_dp_display_unbind(struct device *dev, struct device *master,
>  	struct msm_dp_display_private *dp = dev_get_dp_display_private(dev);
>  	struct msm_drm_private *priv = msm_drm_get_priv(master);
>  
> -	of_dp_aux_depopulate_bus(dp->aux);

Sashiko has major concerns:

https://sashiko.dev/#/patchset/20261215-dpu_unbind_rebind_display-v2-1-c54133fdf882@oss.qualcomm.com

Konrad
