Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798132822;
	b=Wp20ckurZFUapQMy4YSQrkPH0T4ehWjT0Sx9rAnKJ/wY/MzP/0pPjR6UH6cjSeWtHFUZ
	 2d58get0SaFVUyUWLSrxd/zM6nXtNkpLt8NsPqavP1/m5r1G3xyEB543b3Xj21MYT59o2
	 llF+h9/RNLS6qtcURHXZDHwu/lr8NjcEYmLWlj9p3iAJPEMlS1gGtFl1AxHqGLrXKEGDP
	 6DekXrhdd/l9tqRHIiAmWyqpvTcyPPQS43D7DtQtKu49o758k4ncQYs9OIshf13bO7NDK
	 BHVrlLlFlddaTYD+fmnAcnLHR7KVgIDPZqXT3nbruCKSQmJAeGbgH6xqePpNHNnmWTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798132822;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0vIzLZzqYACvCuiFA/7YndOKiKOvXh3TR9vlHhVcueY=;
	b=GVBKsqyDI8loxHM+OnpbMXU8nX1fmmBu+Lw920zUKOw+8oyDjVh2U823JFWdkovO+LqM
	 XQ/HYqz75pGzTpbgemMZLD++cYQtFXwwx3KH5wlyR+gLB47v2+OBcP8D7FdeU7C8Vxf7v
	 xJv2GqX+9yurXhXv3CsjKxym44KE/nwScdwRMGtuMXurOYAyBqJXjzebtWT3ypSYfeH84
	 kDH3Ybfr8O2s45UL4IJWJiHzWpY4Yvy+uZ16ebIq4ul3I+IUTSQYmRPGbF5eidZ+8i+gr
	 1EEvGLA+P00/1357xk/AQaVimY0dSoSId6GMvrlLp/thtUZXbC51wcm2Hxb0onp7l3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E1caJ06g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eCReGXKp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50890606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 17:20:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50890606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E1caJ06g;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eCReGXKp
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOGQA8x018013
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 17:20:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:date:from:in-reply-to:message-id:references:subject:to; s=
	qcppdkim1; bh=0vIzLZzqYACvCuiFA/7YndOKiKOvXh3TR9vlHhVcueY=; b=E1
	caJ06gZZ0AcCmFz7nMDoOCozFeV1mSvqqCnNvqXoVXtcJ6aLpGXqM8fapq2pbquD
	/cEilR+3xxTVIaFh8/TVULHgHPW7vJUwuNULeKEhcgfIvOHx4LSuprRxqlraFGkT
	ze3Pm9q7SOd7vdU2JXtaf7ct8ZMlOzAjMMD/OW0HjGVdnBzTbvV0071vf1y/tzd+
	/QCn/0GlPAjx348QLr38qOrptG3krAzBPJOBwbbUTMaMuy113fpqIQTpVhPIpLIM
	XaZ2w8+MkYAbShRGuJYq/EZEhIrm0TTL32WFFSOVIn6lLj3XJceepT2SfNpnqmen
	LAJJ7KpdsdWTrr8sQRjQ==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrd4bw2s1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 17:20:21 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b903310cddso41468297b3.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 09:20:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798132820; x=1798737620; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0vIzLZzqYACvCuiFA/7YndOKiKOvXh3TR9vlHhVcueY=;
        b=eCReGXKpjla55JOcHbwSlFXnB7DpxRE383kuUGVjYHOjwxXHoa4HrnSq0phb2jC0Ev
         DoGC8i1dCFqYxN3Nu3Du02uYoW0RjwOSzjxmiCCesGYCZk0BFyxxL25D0FxZiK18SqSj
         nVcDwjB9fXrQyDQyl+E5QUqD5wuanoE0WcZqNEoQ6Ya1v4WcKtWdEGgo6LlnEGEu6cHL
         gF4vnMqTEL/6TiUedgmSkwEbHE/Qzw0eqkgCietMcThes0i1hHSFvY6yAuJIWn5eR/Fa
         jTXpeDQEvbQeZAqcoaLFy//mL8XzXlZd4+/SEXsbcegkYvhgsXzlXAxxf+ss0gZUKv0i
         p/yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798132820; x=1798737620;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0vIzLZzqYACvCuiFA/7YndOKiKOvXh3TR9vlHhVcueY=;
        b=UJfKTjsttR0xC2HWQMfacQuun6hTCk3v2LNvSkXpdFt2ZPyDFQgc3o4fNbFmkkiwvh
         ynohFZagewYfGbS5HSz95K1u9WCZgC4vFXphsU6zKN5uzXTye0ziwLrm+36kJAqugwB8
         ds2BEAEEWnR6jPMS6e+T6BwIjoOW8ZCmDiF+xpcT6ccPzluQrqWTLgvCuj3BzsDeNKSs
         X2/72WavIY5hvur1uBr/8f/9jJFSjqg7MO3yt6Um4iRjd+HlR0XthGolAoHSKIQnj3Di
         m1cmCdWC8FgPtxuoPXb/aemb7bertONmXXn16q7nMvboaGONQYs6H7JTLdDkRusMcd0Z
         xcsQ==
X-Forwarded-Encrypted: i=1; AL+hErEaSKtuX0/UG5w2TC2a774RLJvr6xyQ8garixEw/QIHtQAlp3loTgjmjNdCcVvlG4JEFXtIru9KBl9YtDGB@vger.kernel.org
X-Gm-Message-State: AB4q+uGuBXAgpGdWoJ2gxfyzBD6REbEHsx7uVeLRozxwez5cE3aWR7qg
	EJnbq9O5rOGo1YzmR1aZztgwJHx+6+WKNpE4p6eRfILOn5xVDSJsz67TruBVo3Q0uGbkbx049u3
	DVkDxhf/inkMTA1oMYU6x/jaGAQCMdQ9fGgZtorDPTmcJpaLG166xW+GVuJr+j3um0Re5
X-Gm-Gg: AZFdTZeJdAvsCO+KtmGdv1le9VdoLMwqlCnayC3e141HVaTH39mch1Bq5NlZ71YaAwp
	VFhTdRqbZzxsRXyxvciWn344mTDrJIY0kroBwahb2RZWoQ7eA6bdkDko0d6+Q8/kXpkTQk7kCQ/
	+MjvR+8BNGkTA2GuHaMVPQE4amrnColaXRRapzKdlBICJR/iQU+pnxyIi0bsRhfjKEag0z6tkRR
	wSUru1Bnwnjr4oJGPZlzUY3luRb4t8hbm9S+mBLSVo7MbV7Exx9Q5+hWbEBSFoMZN1JqDjZAkdm
	gZPT7ys84fjfWMKuWmu922n75+oJV78EZYy6LT2lfm5mqq7HaHYEdILxVlFS3fIzAsTMFDtgaz5
	DYTgZ+c6JLJlup37GHOcw1w87+268N4XZ+XpxzlwPre7Re26DFg4Y9OA477tdsLkRs/9t0K8Dnh
	QltXkqwdDaS29kbVLoLnHwjWZcO28rrQKTf5Ko/mWupFpKk9SxPg8+ccw=
X-Received: by 2002:a05:690c:3509:b0:8b7:bff0:32d3 with SMTP id 00721157ae682-8b919378fdamr29518907b3.66.1798132820318;
        Thu, 24 Dec 2026 09:20:20 -0800 (PST)
X-Received: by 2002:a05:690c:3509:b0:8b7:bff0:32d3 with SMTP id 00721157ae682-8b919378fdamr29518717b3.66.1798132819603;
        Thu, 24 Dec 2026 09:20:19 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2e5c50csm78379737b3.10.2026.12.24.09.20.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:20:19 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Beat M. Liechti <beat@softbase.tech>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Zhongyuan Zhang <zhongyuan026@gmail.com>,
        Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org
Subject: Re: [PATCH v4 1/3] drm/msm/dpu: clear stale mixer state when reassigning CRTC resources
In-Reply-To: <20261224165507.17702-1-beat@softbase.tech>
References: <20261219-dpu-no-resource-swap-v3-v4-0-bc2ca86ca387@softbase.tech> <20261219-dpu-no-resource-swap-v3-v4-1-bc2ca86ca387@softbase.tech> <sashiko-outbox-279606@kernel.org> <20261219154003.33024-1-beat@softbase.tech> <179812256487.2039800.15463528572196046351@oss.qualcomm.com> <20261224165507.17702-1-beat@softbase.tech>
Date: Thu, 24 Dec 2026 12:20:17 -0500
Message-ID: <179813281734.3790443.12955561586567685657@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: iSZNwJd24CXlLiIRrSompKS8Oh3W70n3
X-Proofpoint-GUID: iSZNwJd24CXlLiIRrSompKS8Oh3W70n3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA2OCBTYWx0ZWRfX5aZQj1bXBMvj
 qpQMnbx25/6RVMGulYpguRvFDFXvUpPLlcpvS20PZWIcMLZOks7m4ydGMac9QjGVDmtaTRPsBwv
 dxdryybUXO+DOgDhrh/rlT1qaymMQTc=
X-Authority-Analysis: v=2.4 cv=ANQlMPdo c=1 sm=1 tr=0 ts=6b2d5455 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=6jbKIeu7AAAA:8
 a=EUspDBNiAAAA:8 a=dscvWBlgtspDXjuWGysA:9 a=WgItmB6HBUc_1uVUp3mg:22
 a=-0VUF4iAjVmhXKmeMUOz:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA2OCBTYWx0ZWRfXwksEP7xXIUIE
 +sDxlQMgneWFNbhh1GiFNCWWvhJt/sds7Y/dPqBk668+1Jq9n7qPepEVRsunOR/7IVX1o5kN1pn
 viUge1zWvV9UE5aIrHIwTxppkvQh6GUjyzrRUJWxJyGkdD80LZE/Tmytwxz5bmj5mD3RcwmzQft
 ku9QH0xuFporWYKV5iWUg88f/DTQ21sv6RkjJo1kRwI8796YK41TQqlXo+5h+Wp38r6hve9gF1x
 Ixbnnfpg1vsKrluLdeQm7rBTPTryldGHP/tB7nM7nUXLY29YruWTpHIg0JztejgrezoCA9YtsNl
 cUyI8GafXLxbulRLrVqnwdKRA6ihLNydSSqhWQqQWsZnzl6naf7fZnzGaUgbBuu2Nfgjg1Flx24
 VFtqL+CCOWQgkB2CsWq6RZVoNb8V+HhkNLRG4+KctY7203RkBx+zjQ+X52bonlO8OaxEgq2l3+D
 mL3hf1vZlQ4e6ELTE1w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 malwarescore=0 phishscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240068
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list

On Thu, Dec 24, 2026 at 05:55:07PM +0100, Beat M. Liechti wrote:
> [...]
> I have folded it into v5, including the check of all mixers in
> dpu_crtc_check_mode_changed(). It passes my tests on the T14s Gen 6
> (X1E78100), including the leftover color case that failed with v4.

Thanks for picking it up. One correction: my test kernel had other
display patches on top of v4. With only v4 on next-20261221, the same
CRTC still keeps the old gamma if it stays on [1]. If MDSS stays
powered, another CRTC gets it on plain next too [2], so v4 did not
introduce that. The gap in dpu_rm.c dates back to e47616df008b, in case
you want a Fixes tag for it.

> Is Suggested-by fine for you, or would you prefer Co-developed-by with
> your Signed-off-by? I will send v5 once I know.

Co-developed-by works for me:

Co-developed-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>

> It would be great if you could test it on Eliza then.

Will do once it is out.

[1] https://lava.infra.foundries.io/scheduler/job/748590#L7571
[2] https://lava.infra.foundries.io/scheduler/job/748793#L4052

Tyler
