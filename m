Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428306;
	b=gP+5B0mHcDT+nM79eouefdcbKog21CvzxSDvO/zsDzEZhUV5Dbv8a+xCENOOzYfcL+6N
	 5FWFBp55YU2AMclW2dE70RfIELS1eYPCjulSNlBGOTRfc5ZrnsxncYRP3eRA3nqXoe1G6
	 PqDC8TnYMrZ1POIfh0tYWDgcisO4phaSR/kZgSsvSjbM+PzFTyzG9sVdrBbtBjoUTcBGy
	 nxz+eFfRLFcMWcCRQa+NvC9TIk0YKjL/XeB0gw0Rj5wNaegN7ZzDkcWQ6JGYo+8dKUbGz
	 1ZVV5Poz0KbLKA7T3ogCsHCgvCHX2aJZwCwn+ROoB1Jy/vXP46cM5llyssqREhtf4Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428306;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=G3Oj95qL0KD/VPRINvx86gQjhTisne+jopuobn9B/N4=;
	b=2dmoaM45G+QQ+rlLqE+p9I4rPy+42h5UHjmEcxnqsojeUSxa3T6YM0TwKisv6I5zfIB6
	 L/QLA1NkdBqkEuSTC1oWq77E4F/SqovA/mak5HAvTllY9N954TinKJ2evuCTh/lILDcSK
	 1kFzGWa+/F216NQqHJ7h7vTohJHad2Vv9PEFSCOQZTbvfaLxwZRvZAUnqP/Zh8iMMHrrP
	 dNHxU4zuDlHtHzvbyM2KF6ELjNuMxWBcZ9sXrKKsb20Qo0DTh2LNbg6hG0JdQHaBE4Mdq
	 qyv0Fzl6i42tFJpfljEPBckLzdadJf1FYQpcA0kfzuH7/JOIo0ZwUYgsWhZNP9phB/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NMdiLPvU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pv4PqsLH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F114D606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:38:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F114D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NMdiLPvU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pv4PqsLH
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbF2G3506341
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:38:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	G3Oj95qL0KD/VPRINvx86gQjhTisne+jopuobn9B/N4=; b=NMdiLPvUZvGbRdMj
	MRPqJ3RhCnCh8IdV8DW4Jz6mF4N8e7m0/2YBRcyv/iBt10Dm0YFaCh/7/6AfO83k
	4Hbqt144ATVyhAcu40pf8QCvYh5y66kpOpaLRE6xK0suXU/xZxcGmHP+mZkmfJ87
	HPZbXdnmAG6N1IKA6hFEVrGtrZZO5chQLQWadX+zVjcsOdEvf3WST4d+/l89wl5P
	kcmUjVs+px2+TM/Osl6QyD8jbs5ed6SLD9UZ8kxLhzvBwww9jCGjqOvUQVyCeVNh
	UGYrRGBHYMNYNBEO9tHBqTWlvOYsFjwULf5ttmQ3ko1USSIQIDuGEQtxlUW0yDnZ
	smJT3Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7u6jj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:38:24 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b036d5778so53099885a.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 05:38:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797428304; x=1798033104; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G3Oj95qL0KD/VPRINvx86gQjhTisne+jopuobn9B/N4=;
        b=Pv4PqsLHcYifYrDoXaN4HjVZfGmBuZh7QGm9s4Uk7I/69/YfnNkH+Uvj/UZkTagPxR
         MlvWGnKSl6nuQHK+JNwXza7wf+tO8iwt13adXBEaP3TIOTmd7bL6meLzfqRY0r8tYOnp
         pIgIV/IZZGOAhrLCqHYfAt3xmIRJ1jBrolws2aQkuiAeFD3ObNffZ4+YQK+trZibivtV
         vc2xTlzw9KZVnHP4qqD9T8L4S7osrXXdb9WG9WD4KeIA5zFOQuo53SSAgV9KDjeam2Xm
         pPd72J3uKHvOy8N0uWeUZ66ETifhPu61vCI1Fv088iABGquuu+NrCgUIdcV8bsCBY5P6
         pgPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428304; x=1798033104;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G3Oj95qL0KD/VPRINvx86gQjhTisne+jopuobn9B/N4=;
        b=jBQ+LjBTwTj21RHAF7f4ASWJBAN8UQBpL5ZtjBXnbkMPiEUnpU3FZoO7ToT+E7Fg4Q
         ZS+aHWqYuiXCAZKSLFF8ybV/BBUHM2SayeTyQgnPmAkUdxwq1QZi1/t1uULJ4BnsRYIU
         8P25x3+yxhgomtrFSF8tSizAzLjwKFRUAqAvaObCoUwO+1eYG5wcLc7a0P40AbqLIz9x
         QfFaQQ8kIxYY9dtNfA/3get5KY5mMqsd+C+I8WKAXEbCM8LBPWGqaNJE0EpYRO5ewQfk
         o4rcaobCslGfl28CuWWMxBNeN4URUOlfJkwurdy9z4aEOpPYiIkwFlLHFxxabm9N5bFx
         NB3w==
X-Forwarded-Encrypted: i=1; AL+hErE2a10GAHnNlvhpAb1ZpqGwX4zBh7vrJ14naQ2hf0C5eNDJWqqAUI/uixxp6a86lv7y4btPML0gWMp1+4ZL@vger.kernel.org
X-Gm-Message-State: AB4q+uGKb6r23tPFmFlX6JSH4cnOYQv8gyyrBvpEPfGy9XLUDu3ULj9V
	PWW7J7seSmLeDPbiGD50K5R7eOmPAzn9peKKipuWF1MazClgzL8+y0eiLLG8rHK8tSWQaQ8dhrw
	Va0OySaRe3jKw6MrvqjQP65v6ICd0oHD675l/QeoqLowv2fayqJ3EGupZhMbz3tG7XxJS
X-Gm-Gg: AZFdTZeFQlNbwkz23lx2NCrPsyfL8sj4kJY+PcVeQ5UdVs9aWo9cSj5+CfwKz1Dg5W1
	A57bN1dFHiBirk710jmY5yxBtG6A0R3WeJa7vaPYshD3NRGgAShtr6EFyDprBokZ/THuH0u60Jc
	ALS6TtsZ04WfB4JuEV2CqKq3PsdsLOaMZh/I885ydK3ofIHIx6YEtElE5iiiN8LAkItAEGouWjS
	zx/Ff/S6aG70ljyMzouwr2bj1RJWfagkCpDkdyNR1bnNVnHaWJX4PTiDTwDTooSzyISD5chHrkY
	DZxrf4+52PvXgU3K0Je4hI0StQ5fAvvfxNCfeCxDylOdId41oHYXxG5iM8+s+BRstV+NQ+RfCXq
	TVtAgCqfB1qoxPH16PefnlU3QFRDwHRWVD2qtHLibONhzSqMr4QTBjHZbV1+Y3J8bl5TOsuR80J
	q7dmX4BQ==
X-Received: by 2002:a05:620a:2403:20b0:94b:7909:b201 with SMTP id af79cd13be357-94d49c05617mr413503285a.4.1797428304163;
        Wed, 16 Dec 2026 05:38:24 -0800 (PST)
X-Received: by 2002:a05:620a:2403:20b0:94b:7909:b201 with SMTP id af79cd13be357-94d49c05617mr413497885a.4.1797428303622;
        Wed, 16 Dec 2026 05:38:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8fe53b4e6sm1083537a12.22.2026.12.16.05.38.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:38:22 -0800 (PST)
Message-ID: <58ab300a-e5fd-425f-97b5-9ca26cfe56b5@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:38:19 +0100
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
Subject: Re: [PATCH v3 05/11] drm/msm/dp: avoid synchronous runtime PM put
 from HPD IRQ thread
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
        Xiangxu Yin <xiangxu.yin@oss.qualcomm.com>,
        Dale Whinham <daleyo@gmail.com>, Stephen Boyd <swboyd@chromium.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261202234640.9379-1-gianfranco.mariotti94@gmail.com>
 <20261202234640.9379-6-gianfranco.mariotti94@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202234640.9379-6-gianfranco.mariotti94@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfX/TUIgh5ZFRro
 h/OBxhIobli4WgfZOZLojrSLG58tpEiE3KyE6qJvNJOidIDRcjWhuZlmvJtVozMwp7BF1xq1NoU
 WSTcRzjpkkT/M4yMYelm++UR4lh0zYkKdCgf+rpOJNTNrRmSS5AsOMWpLjr0xPHznjtmAEeHpsP
 HNDuwzSKAbTq05a8caospVI2j8j9kCU2LuEv40c1veNSY6IlrJAPZ5L7Ph0wHpNApQguc2RAP05
 BeRJxi05HoHfM3GHh6r6/MtazTw5psw+wPnlNMzDbYHtryq1TaPMzl+fj9RhekWdmdNJlbVBtL6
 p4Htba2Yi1LVZbZjB+zvAmCe65vccwlwgxLW9M2X8UCmaaA2k1FcqlNrFbCf5/xdj8srNSyUSU5
 1IT0Baqdt+AvvWIgDc/6xNwY2bBM1/hOEhDQihPpz4L7o2oprnI6VNWcTq/gTWvasF7U60OzO+Q
 JQa4XhMe7Ex5E4jK6iA==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b229451 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=gxl3bz0cAAAA:8 a=pGLkceISAAAA:8 a=fS2nM5CqOGkhJeq0KvQA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=kiRiLd-pWN9FGgpmzFdl:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfX48IkY3B1AH6g
 Nq5lDCJjJVOyYKqIKG/++EYTwf7AFlncoiofRVMDotUR9JEBzsVQSGsQaabmhtokFSvOYiId2bS
 wuIn2nsfStlsDZ5nCquivip+C0Yd/k0=
X-Proofpoint-ORIG-GUID: GClMeclozuT5ejLy8v8oCSrB2FzPbnMD
X-Proofpoint-GUID: GClMeclozuT5ejLy8v8oCSrB2FzPbnMD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160054

On 12/3/26 12:46 AM, Gianfranco Mariotti wrote:
> msm_dp_pm_runtime_suspend() calls disable_irq(dp->irq). When
> msm_dp_hpd_unplug_handle() or msm_dp_bridge_hpd_notify() executes from
> msm_dp_display_irq_thread() (i.e. inside dp->irq's own threaded IRQ
> handler) and drops the last runtime PM reference via
> pm_runtime_put_sync(), runtime suspend runs synchronously on the IRQ
> thread and deadlocks in disable_irq(dp->irq) waiting for the currently
> executing IRQ thread to finish.
> 
> Use asynchronous pm_runtime_put() in msm_dp_hpd_unplug_handle() and
> msm_dp_bridge_hpd_notify().
> 
> Fixes: 3ea2d1c3d154 ("drm/msm/dp: turn link_ready into plugged")
> Fixes: 5043357e75ba ("drm/msm/dp: rework HPD handling")
> Tested-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz> # x1p42100-lenovo-ideacentre-mini
> Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
> ---
>  drivers/gpu/drm/msm/dp/dp_display.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
> index d522b7d254b4..1b179596d796 100644
> --- a/drivers/gpu/drm/msm/dp/dp_display.c
> +++ b/drivers/gpu/drm/msm/dp/dp_display.c
> @@ -495,7 +495,7 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
>  			dp->link->sink_count);
>  
>  	if (dp->plugged) {
> -		pm_runtime_put_sync(&pdev->dev);
> +		pm_runtime_put(&pdev->dev);
>  		dp->plugged = false;
>  	}
>  
> @@ -1633,5 +1633,5 @@ void msm_dp_bridge_hpd_notify(struct drm_bridge *bridge,
>  		msm_dp_hpd_unplug_handle(dp);
>  	}

My LLM has the following comments:

The unplug_handle() hunk does nothing. From hpd_notify() the caller
holds its own PM ref, so that put is never the last one. The only
other caller is eDP post_disable, which is process context. Drop it.

The hpd_notify() hunk fixes only half of the problem. The hpd_disable
callback runs before drm_bridge_hpd_disable() takes hpd_mutex, so it
races with the IRQ thread:

 a) The thread is already in hpd_notify() and holds a ref.
    hpd_disable()'s put_sync isn't the last, the thread's final
    put_sync is, so suspend runs in the thread and disable_irq() waits
    on itself. Your patch fixes this one.

 b) hpd_disable() drops the last ref first. Suspend runs and
    disable_irq() waits for the thread. The thread is blocked in
    pm_runtime_resume_and_get() at the top of hpd_notify(), waiting for
    that suspend to finish. ABBA. Your patch doesn't touch this one.

Making the put async papers over (a) and leaves (b). The thing to fix
is the ordering in msm_dp_bridge_hpd_disable(): mask the interrupt,
synchronize_irq() so the thread has finished, and only then drop the
ref. Something like:

	msm_dp_aux_hpd_intr_disable(dp->aux);
	synchronize_irq(dp->irq);
	msm_dp_aux_hpd_disable(dp->aux);
	pm_runtime_put_sync(&msm_dp_display->pdev->dev);

With that, the thread can't be running when suspend starts, and the
async put in hpd_notify() is no longer needed. Check what locks callers
of drm_bridge_hpd_disable() hold. The thread takes connector locks via
the hpd callback, so synchronize_irq() mustn't be called under any of
them.

Konrad
