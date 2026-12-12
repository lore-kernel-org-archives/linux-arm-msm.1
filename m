Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117508;
	b=Ph9okIIorEFHFL7ttT5E3hLxsIbYNfU4ac5EeUwRjSkqRGyGDK6mqCrmJl6hm+eNLzUY
	 qUb9/CzqgdsSO8X1eANiMmiBxldiMqWDarFcGRyA3fiqeKcCKL7z3+gw9LI7XJnTz3mIU
	 o4rxb8Srm71pPMj78A0vuG70V7OT/T3mYm/d91U4l1qpJH/XB2LYrw4KmxgZCjVF2QGya
	 28aALD00Zps/v1ipsZ7CKdU0QOjz1Ln2NIPEoOp9vwSlUYZ4qGxc8yDzlc84oa4cs4NsF
	 TKAijgOrMCG3uzRv+5jywtPoIOyW0BT1YGmvP6oPgDxBL0PzEQSYRPP5IlESvPTmD7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117508;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=J5D/zhn1mJ+rDcAwBrllxzb00JTzu7rZc0ff2L+pPj4=;
	b=MEKR1Ygg8xiyIhglN97L72M/bswFCWIRGLalqWNf3RVJI18otZKFsYJSWIGspV5xIiFH
	 dQxgEAvwF6HXXhRUIEwmJ1+WJ5/N1ooYxG++j2dAF70rHrKpbvkpqj9w8NiamV3BCgt8h
	 7SRM+yPPoQp7qZ6jZZhnRx38kYT2/tjLZvfSQBmdDRJOdB/gk0hKkoWiXMRCHIqzxTShg
	 AmHKQZiyOnYZmYo/SNqjoJMHasvBt91UfDxmvZyeHbKwsC56/ixrboPNUVkLRtnZTNMxB
	 5pYKgpH6RhV6O2sOEZpknyKXLGXcEA6/ThpiCymD0YqrL/yLgwCD4y9KAuIMXUmjFug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eqqdA2EE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NHOli9BR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F13A1606A327
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F13A1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eqqdA2EE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NHOli9BR
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaTZ0826195
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	J5D/zhn1mJ+rDcAwBrllxzb00JTzu7rZc0ff2L+pPj4=; b=eqqdA2EEUWeGR0Uc
	7hfthwfBHOYTuZ3zgoS5x+w9bccX3KY7CV9k7YNNcAuSOmbd0iqiF3zyG/LB7LQ8
	oRHtkXCYduveobrwdKeGF6ggoluPTAi9mQ+e9YhEAIM534J8SXnkmTJ+CaX2KYvK
	HuMzyZATfwS3YqX04T2qdVTWLMjQsv2xCH5uL65cn7iAXrsPVjAyzR1k4ETHRX9h
	OaIyvFWrndf4oMZCio0+j7KiEyqw70O4jcnMh/Y0D892SAd2sNx553K17GPL5Cmp
	akz4mWK3L7i6JS4ZYmEheYj94okTuK5fk9DB+csuP+n5Cq0qvSP7ISzF9aBSH2LE
	Pqr7SA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfh9nr9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:26 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d846fd50aso60743361cf.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 15:18:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117506; x=1797722306; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J5D/zhn1mJ+rDcAwBrllxzb00JTzu7rZc0ff2L+pPj4=;
        b=NHOli9BRvu34LB6TgSAedlZK+yw6OUORDt6FXcukbMIDu8xifqXpFzLvdMpP+WiyHH
         WQrLi1b907jluoPjV8ecmg+dKbgz0X91lAZqH5JuTD59+n9+e89ucTClODKOfIt6TXfy
         g2GZ9zSs5GOWhqBcSVHcFjRzQQCH76OFqG6L5v0jsA0pk3fNDfciqtx+NgBjm5dQT1au
         uqcBOao7eObjaGmc8vJ4JwXJkC5Lk98kKxqi9LRicajDGPC7QjxXiFxjtbb+cNyoNoRG
         Bq08Hs+SyrjW1D1gslnLxncKqdDgTu2b7rbkTDS14PgBEqAfL6wVzvLbInM8qyl7kb8X
         WYkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117506; x=1797722306;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J5D/zhn1mJ+rDcAwBrllxzb00JTzu7rZc0ff2L+pPj4=;
        b=m0Sp5QMnKC/J1fwBhDZQ/rq2EKCbjlq3IHSmkfVDvmAP+xKzcv0vBO+DZ/GaMbx+6+
         Ue1wH4nGFZvEMqtsSF7uYYXFuqvMp7yBvgFzGdQY9KZW7syL1MB0Wfq28vPrI5QIWc+f
         /jH3egOwCNSiX1vkj+msAPXhESg+HWbcmzLfR82e3Pv9cXPOz4lalq5qo9dSHPid/n60
         Npas07V+yeRqy0fIPrMWqdtbSWTJrR/O3zPsBi3RL3VvIl+5E/MsaGrpk/yOyW3ksq8e
         p6HWG68sQck9mjOdjk6HQGq90ABrxEig2JtuMYoZKNAVskewHD0GKcc8EB928aUxGNWo
         +qrQ==
X-Forwarded-Encrypted: i=1; AL+hErHL+g+0pAXAizD9SjdACbBeI65HRoxISgN1wBN3dSG2MQYqxIFy6xNCpJoIdk2SIXIXlZK3SYiFqPWS2Z8i@vger.kernel.org
X-Gm-Message-State: APuU4Z96qaXtx+Q8Zjfwz2gwfGuSb0JtVDBtmS2MpO77F2lYG4eRce+r
	cRVOD3g5K4Nulbwwyt0KFy+zL4lF9QvvMapcSzOcoF48Q4Qy1cDjBKt49e53kc6US6r3SHrmio9
	RdqgSxxzBP9DSJBDtUzGbulDvRbGv+tMqUxEF+rbnqE1d+T+vlLOR9mjm2UA7+DFJXeB5
X-Gm-Gg: AZFdTZf9H6qwgLwYJZUSWZa/iVqS9+VklwX3hAPoVnECx+E8PW2/rys2gBhyOSlyFXe
	0auqpCvWdDM9lssfs30RJL+fWnGGAvo+c3vbEd3b1pa8ECcuxRy/YM3aLAl8YW6+tk79YZ9pGGd
	YyGLO8IOywh5xMBRpQmTYpAQ2CFswq9EHMeDrLA5zfuqA0RFJij4PQwaGarxNTH+oGyUwn/30At
	/x70Vm1lYKICCpIgEBvZOfrawtY1A8+arYBdp1LlY1diXV8McR4ge+15cAmD9r4FErsiOKxav4t
	IJYKIz3CCdlRwFQfUQHe8QQg0Eph7BFmv0hxII6L/DM5BSGQHyxhRS+RaIYnYsoZ8AZ9W0f7mdF
	2h7UE7FkW/KKH7mteeGSBsVRrMcUuzGIDIQraEL0vM6aRsY9tpybOY1A+ikiYJT5k770vSQXMLB
	tFyBlRe6Y8P/f43neSmQ/NmblAlHRCZp5Tbn318MFa49y2MKJzqlrxJJs99UHhsQ==
X-Received: by 2002:ac8:598b:0:b0:55d:385e:2817 with SMTP id d75a77b69052e-55ea9d8b9demr43403531cf.37.1797117506164;
        Sat, 12 Dec 2026 15:18:26 -0800 (PST)
X-Received: by 2002:ac8:598b:0:b0:55d:385e:2817 with SMTP id d75a77b69052e-55ea9d8b9demr43403241cf.37.1797117505730;
        Sat, 12 Dec 2026 15:18:25 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:18:23 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        Vladimir Zapolskiy <vz@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org
Subject: Re: [PATCH 0/2] drm/msm: fbdev: Fix the framebuffer pin leak on destroy
Date: Sun, 13 Dec 2026 01:17:43 +0200
Message-ID: <179711279316.3092400.1977189902409850872.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126170535.361985-1-vz@kernel.org>
References: <20261126170535.361985-1-vz@kernel.org>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX9lWkn5W3Ph/W
 jFhBNNkwCJ5rE0PjvOj/kQ6He2tUu0Z4LJS5rkXLk3Mknue3ZCuDYs8mAgNvfiNBQvht5dufbwm
 FP8GSTMq9HMWVYHoC8kIvPA9dGjSImbrYeBC9+FVZl6bydsMgdrnienRJJGMdu4V+aXFThqz2zQ
 7amqJm9U3iBT9vahAjboJSKeEZtLtv+DDndRQzVgiyBN3H12rCtm1yaRivY5mx+W8FzrvRIaGxm
 XROdL4fQgXh1ZXKhxu+w6OrtnPUAdWWvSr8EJ2UmIPUh8+UlmvV8uNTXtHhI981I1IhPJCvkEMm
 HSKKbaa27RpS/mEnHurzCMQF246qFGon7QfK7dyPTKAQAoq4kkwz5Vp1LZbqwIqwXflkGjZmhDo
 cJak/0Ut5W4rob58uUhEuaRmXgjDAUkpsAs7SVF5lx4o9GTnOSRliVrc5dLhB13iwyLDHjpjft1
 M9UKOnWL1MShegjLfBw==
X-Proofpoint-GUID: WNkxZxfOkZJIqnkm0e0E0B54FMMklSi9
X-Proofpoint-ORIG-GUID: WNkxZxfOkZJIqnkm0e0E0B54FMMklSi9
X-Authority-Analysis: v=2.4 cv=M6nYuCws c=1 sm=1 tr=0 ts=6b1dd642 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=e5mUnYsNAAAA:8
 a=_vSSoAPlqSd2t0FhW2oA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfXyNonZhUTi46U
 KlMyKMzwM3WkNhKfveIw5l5qE6aW5DcECsUh9B8xaIxConD1NHHfC2YNDoMWnkO0AL/TokQJdud
 bSE0TAV6pG1V41Nq2oC1o9mjK9zr6to=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Thu, 26 Nov 2026 19:05:33 +0200, Vladimir Zapolskiy wrote:
> The fbdev emulation pins the framebuffer buffer object in the KMS address
> space on probe, but never unpins it, and the buffer object is freed while
> still pinned, which triggers a pin_count warning on unbind of the MSM DRM
> device, for instance on removal of a DSI panel driver module.
> 
> Vladimir Zapolskiy (2):
>   drm/msm: fbdev: Unpin the framebuffer buffer object on destroy
>   drm/msm: fbdev: Add the missing VMA reference of the framebuffer
> 
> [...]

Applied to msm-next, thanks!

[1/2] drm/msm: fbdev: Unpin the framebuffer buffer object on destroy
      https://gitlab.freedesktop.org/lumag/msm/-/commit/c08e61684c8f
[2/2] drm/msm: fbdev: Add the missing VMA reference of the framebuffer
      https://gitlab.freedesktop.org/lumag/msm/-/commit/8b928c37949a

Best regards,
-- 
With best wishes
Dmitry


