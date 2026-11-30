Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796025004;
	b=gxlAw/Hgl7fjWC41CSSnZNt0H+BEkuNqN5Z6wY6Q9QgcOR9IS0HCNSKstGBZDt5Fx1/E
	 dlkOw8L9pr38k7Ryt2JKdk9QCqGsIrUFVRSXW1oHZspH0AEdlsHQWAN9d7HduSgeFGGmf
	 qmWogspjvzcaSq8RqWYExxS5ocePzyUSgkWqlL2TurEdWtGMBE7vccpmfSMkq30T1dy4B
	 SqpQDcKMyTx+R9gUtFAoYFstCECgZvE5o91P4jOs6xLsHr22mPEERO8e0qENXnmQBVu5r
	 Wn0U80syAoIVrhUOx5dkOCMUXgZHtIyhIUXJOEWZSK7DtEa495RR3I8uKOQN0SkxfJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025004;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8ILjpbxk/B2l36li+QMV9lsaHwqdEuJAaANNf5J67f8=;
	b=gfhx8BOkIIDHBy0m0Qq1lhHvQtrHXN+oGkJ84WvNPlTIys1NchMagdjBk0cQpSkxz0Q9
	 77kJ/OPIWFyNJ1m2jFA9nxHQ51NJ9558RNCa7HcMghMuF8AzBeCwsn5AqBPpCVE0D+gOK
	 3LywvUquYpLSsrXi9hQK4/THTSL7K3KLV/7dbO94O2HTDDH1VQCo5liDQ+ek7kAr5jM1l
	 MPZ26IhqRDonydYGyfmnAXM/FH/RcCQlOF3eeUFer/YrKrlBKCTrztc0NeDHrfpVqX0Sa
	 /YizQYRQL8Pknue9/10+gEdC8wtZ7tK7a5U1yLERWCW3WUEVhNthctUbybWPSpt2qxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QFwiFVw2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YGcmxeB6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56EF1606A31C
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:50:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56EF1606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QFwiFVw2;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YGcmxeB6
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GUDL1298859
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:50:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8ILjpbxk/B2l36li+QMV9lsaHwqdEuJAaANNf5J67f8=; b=QFwiFVw27RgxfbIi
	9LxU+y8TfgRazcv5Dh30I0x5AqnlJPiCWcvj6vV1R/x32li8rut9AvBpD53tOjiF
	SfQrboOQ6O5gVoGleSnGX/+21SWYsI+JLZ85KHBWoc7vxfpxgI0dFTP0/CUxaaie
	LXtzy1hGGmMuJQo6ryEUn1R8ONKTarRy7OIJb3ddGR0xWnHJQ24EYo4b5ZgZ3TJL
	QCzbuI20JS3pTDG2/iABHv5QOY5AwL9jU5Aw2hpB6W6iw/JpvkN8xGbwy1CDioKq
	hIHKTkyvs9wICfhcPirM4w7IWh0JkbmCG7l2JVzfVJqwOjc1fZV1ri31fhDwoEQV
	YOY+DA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qb7d71y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:50:03 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949d87937d8so44586385a.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 23:50:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796025002; x=1796629802; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8ILjpbxk/B2l36li+QMV9lsaHwqdEuJAaANNf5J67f8=;
        b=YGcmxeB64nCOwvliKUHjfRIq/8g5gOZ26+uJpluu7vyT/0Qkw9HyDJzc3UXDZ26AtR
         j6cTG0lMxNJKQtdsU7HiKHA7AngzYEegMKa3VE/DY8/Fg3Q11lUgf4E0u+/qfh2pE9d6
         GDVv/2SEyVYhULpePx8rAQKvdnLuWsntw53IKS3FUAyIXtHUmDH2jXYIAEoed0idXwJg
         2W3l8/VyY4DcwV5vTER01pkc05XiiLXMCvlT8EdBVz+lFTASpcNjLzzd1sSwrgYK5diM
         2HuxP0L9usTV3qX2xm4H2h5TeAevC+gYzx7lXEWzg5H3C8p7rJ+020jQC49ZMfrEgtPJ
         YFlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796025002; x=1796629802;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8ILjpbxk/B2l36li+QMV9lsaHwqdEuJAaANNf5J67f8=;
        b=EQ6JLUiFVqpEKqBKR99iqGOml5/v8urO5rSKB2Hc3+zfPg6TMYPwxuqEsjXxZ+F7ZE
         BpuPiCEgyCzKkTO1szr3kuoZrAaJFA2XHFrUEHj4QOi67qju3k1Lc9Unf6jFx1SdYZxH
         zBRc2o4HwcVBbY1MXSxhPeL+xdbiOeUcG3Mr22FGFrG6SNOiWhaDYw11NKR49kt79E2A
         pRc/m9v5UF60UB4mTT4dwFY22m2Ewp4a4WfKsd0NmHRiJ8Q6oQfcDW01pgx9cU1ez8Ib
         ZC7x5MRVqUMeaChOulZvjRfeDHPU+xaU5+b6uju0SmMhsNgDlPxTJtWe7st5Egmianvz
         M6Kw==
X-Forwarded-Encrypted: i=1; AL+hErF4A01akWxMRl5FjZuV85PY2xyzmuIwLywxnkA/+MiK8LK/pKmuLSjmDzvr3V3aB1ivQeT41QWe0zPQevGe@vger.kernel.org
X-Gm-Message-State: APuU4Z/gXJqo37Np1Z7bhX+NWZCpDlTh9zf/NGRu+hAwLVLkAh/IukNA
	/ptr2oaEuldydqX59Hghac8yeC8S6FWUMEce02WMjuq0XodTWOnj84UYL6+/djuucb70SU5saV4
	EvorGscCX876Va7aHRcQYsbExqCw2IurT3zxF/E7lgfdJoPDxTaz2BlXwbf7CgvIlqIY3
X-Gm-Gg: AZFdTZcE9gRP+bGdYgGFTVbC8TbOYA7c7wGuXVLUGOo8QPknYeqiCM6UFQkTatA8psv
	eC1mrbv/MAWazKOR3uJ0Ag+DxiqxBQyK5eR3cvwVD6frfU3aJ/2mhnNhlKq6hVQvwEC62XIIQtA
	jsd/T6zgCQFrEh1OVxwVbRJoGFxe9fbaL1VGRRKd/ZmDjTPiZ5p5o11ryxzsqoanB6qOC3OWY8s
	xUz93W3kklwkfSM9wQ1aAxANEBPJgq2wigS6/UIRooL7+EO+8BTFuDmWutEpYif2NwLLxsR7Fc7
	dRIJvSWca1sEh0sXi8tNshTxritkeQlYjrGUOob63chhbJEXJBvie/xtu/PU3hYNCSgvaZxZo2k
	v/AsVNa89XgwHBd45sIq2e5Rv2mRgutQzjMzKb0+iQqMeKQH7SdL+Js1mMkosS+/V3aKUu8E=
X-Received: by 2002:a05:620a:8cd:b0:949:821d:98 with SMTP id af79cd13be357-949baa042abmr5962259585a.4.1796025002487;
        Sun, 29 Nov 2026 23:50:02 -0800 (PST)
X-Received: by 2002:a05:620a:8cd:b0:949:821d:98 with SMTP id af79cd13be357-949baa042abmr5962256885a.4.1796025001984;
        Sun, 29 Nov 2026 23:50:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc6fb3sm1116011166b.62.2026.11.29.23.49.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 23:50:01 -0800 (PST)
Message-ID: <161e50e1-64f2-4af4-a24a-32df539e0908@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 08:49:59 +0100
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
Subject: Re: [PATCH v3 0/2] ASoC: qcom: qdsp6: handle SMD FIFO -EAGAIN in
 q6asm playback
To: Vladimir Bely <vlwwwwww@gmail.com>,
        Srinivas Kandagatla
 <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261129011802.1025539-1-vlwwwwww@gmail.com>
 <20261129092028.239529-1-vlwwwwww@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261129092028.239529-1-vlwwwwww@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 8upVUXvQNSgUxZcUq6SyqOTrhst0k847
X-Proofpoint-GUID: 8upVUXvQNSgUxZcUq6SyqOTrhst0k847
X-Authority-Analysis: v=2.4 cv=VaBir1p9 c=1 sm=1 tr=0 ts=6b0d2aab cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=Lc5amvE8v9ijWei5-IEA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMCBTYWx0ZWRfX42PEPhvIF3E7
 i22resa6Rba6hFE0vCGwGHZ8DEehHup+1Xu7TnWxds1EbUxpv57a+ffd4e7y2dMbF+HBK9OeesP
 uRT8U1r5u0qpvGGnv1JPrx7cCuwMH9E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMCBTYWx0ZWRfX44Ln7rMDbJWj
 4NvJwP/PoV2ookjkktDwquU9EwloR+euqMcGCK4BB8xgm4jd8KJKZJrrI7PUEsBmZrSC+21RLa4
 qcR42zn0Nif7kTHSK9XAXZQbmKQg/44ep38GsB+I/8+xL2vo32yl+U3czKjtSNtXA9DKi2SljH2
 iFZdZAr9kXS76YU5LIbTJs08dTYHjSrr/zd0nY8NN26SuKifbEGu7z5QvMRB7OQD1g0X/NhJWP9
 sZuGwh10IKBcdvT0tOy3Ib7/YceH6obtaydjDD5HvXr9QsJNmk6axElIRcHnSpknO2md4jqMxCS
 7t6gTICvgBNI6NcF+CQ+vGFn6As+dzsTWL8CNdTY3P+6f5RM+gdK5DvOSiPp8z0B+t3scynNjq4
 tSrtFxqXphvTytQK2DhZrXZN7oWnqHIFRq4p0VJvvw+To+j5xcd9BFLTmMxkqPpqYwUfVVgnzGO
 RRbufaeHmdhzUeTHtqg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 bulkscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300030

On 11/29/26 10:20 AM, Vladimir Bely wrote:
> On SoCs with a small SMD FIFO (such as MSM8916), a playback burst in
> q6asm_dai_ack() can fill the FIFO so rpmsg_trysend() returns -EAGAIN.
> Today q6asm_write_async() still advances port->dsp_buf on that failed
> send, and q6asm_dai_ack() fails the write with -EAGAIN.
> 
> Patch 1 keeps port->dsp_buf unchanged when apr_send_pkt() fails and
> protects port->buf teardown under ac->lock.  Patch 2 defers queuing
> until trigger start, stops cleanly on -EAGAIN, and retries on
> CMD_RUN_DONE and DATA_WRITE_DONE under the PCM stream lock while the
> stream is running.
> 
> Changes in v3 (addressing Sashiko AI review):
> - Patch 1: fix Fixes: trailer subjects and add Fixes: fdbb53d318aa.
> - Patch 2:
>   - Defer playback queuing in q6asm_dai_ack() until
>     snd_pcm_running(substream) and queue after q6asm_run_nowait() in
>     q6asm_dai_trigger() (with CMD_RUN_DONE retry) so a full SMD FIFO
>     before start cannot fail SNDRV_PCM_TRIGGER_START with -EAGAIN.
>   - Combine snd_pcm_period_elapsed_under_stream_lock() and
>     q6asm_dai_queue_playback() under a single pcm_stream_lock_irqsave.
>   - Fix the Fixes: trailer subject.

Friendly note: Please don't send new versions of a patchset in reply
to the previous ones, that confuses people and tooling. Please also
limit the frequency (1 a day is a good rule of thumb), as all the
maintainers are under a flurry of emails anyway

Konrad
