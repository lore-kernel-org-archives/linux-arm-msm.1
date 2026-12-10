Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946158;
	b=pTWHWw+Ad/hOeWI0J+hqt2VW8BNwH0i/MWb+0gX/SjRlGhZ/2d6MWoqk1wKSp1xIfPVB
	 aJLxJ+NccCSDPPe9rbToxfDAZLyCu3sT8eayVjoYOH5nRAtWjk241ZgfvETr+tkwK7HfT
	 CvPLX2jN34LUsMf4IzsxkLbdEWYlgYkl0vQq5XiqLfVKokahiSiZPaPMXX6Sni6gdL10S
	 zbtDUm4RerqTDO4eT4qIKlcLOyyesNQoecqgIz/VfyZMRUjAz/uv7niKgHl3P2n2sSHqk
	 haR+jDVaKAsClx2ZwcSq0wo1489vPHPV6sHgo/z3MZRmC+TNvRYJKQdF4zV1CUmA+YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946158;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+CWInvRHDFbJILsGwwDcUZJTuEu6K5wDCkNf40LmXiE=;
	b=eo0JHbDNJEu1WYvkL2zV7XUOX5DzxbOu+DdGtoPMlJeDZHc29D/wMaiRYtXCXAh4TEkL
	 aLDXv1e/ISWocIxQ2q9JpUasuKsgQuO6N29xsyi+fEdwf41AlfxgpJCC8kqSdyXhZ0YR3
	 hZGpwoEM+xlfPhtTjuZNKUQrfkGtJ0Icr9/XzfxkqVmkRsC+RqfnelkAGXPJrPfz89QXh
	 2nwup0IEFRp87WQczja0VoMSqiQFazx4BmS050TUCdikv4AWYGI9A4vJxPqq5wHMs+jJx
	 GsRHI0n01bIMA6QPZisHYYSUV8pGZ32YuuR/Aq4xXsbS4Ad+3uAZkmJKVnUXqysW5tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K5rVWsSr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kp3YbB3L;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DFD0606A331
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 23:42:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DFD0606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K5rVWsSr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kp3YbB3L
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BALnO7W2669097
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 23:42:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=+CWInvRHDFb
	JILsGwwDcUZJTuEu6K5wDCkNf40LmXiE=; b=K5rVWsSrJ+eTrxKADLUgGGoms/O
	9J1US10C1wZytiaEaeUcM6rwibisGrjFXOIVNPnWjPeWHT7b+jmPW8qFP1wNX3HN
	9umR+X6csiLPOBerFyg6fK9cgHLYxGg71TgUgF56icE2eAMa4MbAnLz7pvjLZd48
	swu3MBsvdZaE0x588KTL8ui4uSqhszRv9QOPt+Fm00wcYSptSaGnXXXG0JZ3woPO
	PKLKuteXKH97gIR8EPSR0Vvj+pucmhwwjfNuKspgTVfwRfu1iclbhZAj1FfpChhY
	TQ7shR2sLGQBRbfdeygnryQkftAt9t7mhcMiNkL1VVe4hXTO0CP17qdHCAg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s3gn2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 23:42:37 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so253540a91.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:42:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796946157; x=1797550957; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+CWInvRHDFbJILsGwwDcUZJTuEu6K5wDCkNf40LmXiE=;
        b=kp3YbB3LM+VUOKEZieFkCYODeeHHzHUMFkNieV3NHlXTKdoAerHdE4ecJ44TRzPeZU
         PhfANv5wczHcH6dg/L76cgCrKDmVSqbo/Mdyo1xQazQsuDlKR4IS1RB/1SQrCIMCs1sO
         AIoetOKUhkvFdjBoxC1U6DR+hVvVmUxMJa7I0DMhh/gRyq6+zxglGkTvft4hFrwUfIfD
         fL/tAF31C3JjAWTXBKplXgqkP2BY4GvxEFd2OAxza9+dTo/YeiKwtXy7xhNcp1teTy/G
         wE5mEwY6FaFBLCGJHsVBDfAA6TEmOzcNg7XB6tYS52nNzaR6iRkEBl3gm4817WNAC5/4
         8/jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946157; x=1797550957;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+CWInvRHDFbJILsGwwDcUZJTuEu6K5wDCkNf40LmXiE=;
        b=c1gD+jqhJVU3MMofn3KeGZk3Sq1NZCqirqwV+jC8Wnq5t9Tfsw8tZpiBKiBe257/9V
         GmTix8igUb6xJszV5W9bla5XXmLReGKbAvwUL9Vs8Ht3euh3ubtdJHFsuTz+C9Sn5Oqf
         6U3uOceWFJinUgMl6g5xAYALgEJlZg+bqPASc4QB4dLU8HWhvccPQVvtFBYfZbcGCnlt
         3hA9uLpzr7nzEV/oNNUDYuaB/Os3nmTlqmOLf2HOglBLlty/Pkf3Uo4cKZcgsTG1BWQP
         MG+XyNQ2GXC7RUwLE0MtdGzdCTDy7FxcHV3qcEKduwlLGk8nCsKyw9QylExnXDV7Q55K
         X2AQ==
X-Forwarded-Encrypted: i=1; AL+hErEtPzY5p9Z/nMiY3Q+448XVBkz1lsGZRXDk1BRq2IakiGibqLxIuJRHEZfqHsgypZb5pmumr87hLT0VfVPT@vger.kernel.org
X-Gm-Message-State: AB4q+uFjbstbxp5MHPFlMCg+/mIxaJ6U8zXSGKk1oAwxpKC5kfNSUTin
	BjZB9yGgcbAmo2grh7TmSeIw3sh13zchZuogZX/f3T6WxdLWqWr+8n6E9jsUMpxK5LKlxx1gNWH
	RrQrQmrJMsUWj0t/vrhhzJJpXJJ3mcbEMgB61I9DDqvtwSfxN+7DiyxqK97AYZM6e4e3p
X-Gm-Gg: AZFdTZd6s0pB9QmpI/02J8/36PjZYRs8PpctbxFcWI5VD2zUh6FHY15t50xwvgU1VCm
	zC3bm66GtXUI453QrVwP4AEsOxm9WrqolstnksvANa3FDAm2O2fWH7FuRf69q5SLIT7zt3oWNf3
	kx3IWm3P0ZAvuLhtxU9qGz4ebQB8GYM10cbawo+Ih1iHyIwkgrLtoQNMBUfrxiNMkqL5iti4k8P
	4TwOn5En2GQv6xwJ7sMUagvMOHK0JD7UkCiIJFv5fhydIojv6IRtvHWY8sFJSF3ERalcDpbJR6A
	cnWbyxcXVw/hO8WRdxFsDLarCLYloQu7qpDL4BQ4YVgDohvOlSQQ/SBHibYwF7ckgcjxjJp/8r5
	5vdsl8RK7cgQM5SWlGsiN5pC3Xx0uj+ibJDWIfDS02foeoKSxNduam22E53GYI/qZmVhgipqqem
	kylG6/Y8q088efVkkWGXpSXQdkYyjO0Aq3x0Yzg9rji2PEZZ+YnQoWL4HoJrtx
X-Received: by 2002:a17:90b:37c5:b0:3ac:9c37:942e with SMTP id 98e67ed59e1d1-3b8ba83887emr554722a91.49.1796946156628;
        Thu, 10 Dec 2026 15:42:36 -0800 (PST)
X-Received: by 2002:a17:90b:37c5:b0:3ac:9c37:942e with SMTP id 98e67ed59e1d1-3b8ba83887emr554690a91.49.1796946156006;
        Thu, 10 Dec 2026 15:42:36 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0c58d9sm249507a91.15.2026.12.10.15.42.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:42:35 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v3 4/7] drm/client: Use cleanup helpers
Date: Thu, 10 Dec 2026 15:42:11 -0800
Message-ID: <20261210234218.19900-5-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
References: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfXw5jYSxJMgfds
 awa6Slx0SmORxxEG7lToJxqs9buqKb8Hu5skFQWjHt9oo/gObDGaCzGjO+lT/2WidhRnT7E/i2S
 atflUPmcSS64J7VL/T9jYiUCp8rOMz594M0TqBh20dD1qGfxikiHwdsSPBqE22YHVRi0JQ1tsQ0
 EV1p49s4xpf5+EUPXUryjzDHgKgh+2CkFKjh1uxXYlWzUbx66Fhx0cV8eJRruAbgH9zdBx4m8GB
 PckbO8ZJf9xrzU+KwElGQNt/SXfaIAGNDDA35hukSRjd8VkyEqJoTByUCNNIz7Q1UBzyZlzJyDn
 j34iMg8YY0eoJnpFxXgXy4MvMbhK8GcZYAGRXUB/SXZ6Q7v4vlc6o4hDWsMI8cYYIY2TrkEB5Y0
 hf7mWkIhIM4aE5FYlxvuSN9WHjLRsx7p/wJPLgDKUplsH3bGSn1uFI3mR+AVbTftgpWTr6dJ7Sj
 RsVNCbvlqgqkNdJv4uw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfXx4f3efKYgwDx
 9dUTmbRLqhT/XjrqzrlkSsAS4+x7Tv9yeWumECzlSJCRuVZrcdR82j20887Tay4wqe7Vmg4tlk5
 znYTcEaf7DhbNRzkissH7zy6F8kyOys=
X-Proofpoint-ORIG-GUID: alQCCN7WI6K1JqpBe4DfKDsidYEJUcdt
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1b38ed cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=wSc1eUmyZM4tkEfhCooA:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: alQCCN7WI6K1JqpBe4DfKDsidYEJUcdt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100094

Use cleanup helpers to simplify the error paths in
drm_client_buffer_create()

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 drivers/gpu/drm/drm_client.c | 20 +++++++-------------
 1 file changed, 7 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/drm_client.c b/drivers/gpu/drm/drm_client.c
index 46c465bce98c..268566ee339d 100644
--- a/drivers/gpu/drm/drm_client.c
+++ b/drivers/gpu/drm/drm_client.c
@@ -220,8 +220,8 @@ drm_client_buffer_create(struct drm_client_dev *client, u32 width, u32 height,
 		},
 	};
 	struct drm_device *dev = client->dev;
-	struct drm_client_buffer *buffer;
-	struct drm_gem_object *obj;
+	struct drm_client_buffer *buffer __free(kfree) = NULL;
+	struct drm_gem_object *obj __free(drm_gem_put) = NULL;
 	struct drm_framebuffer *fb;
 	int ret;
 
@@ -232,14 +232,12 @@ drm_client_buffer_create(struct drm_client_dev *client, u32 width, u32 height,
 	buffer->client = client;
 
 	obj = drm_gem_object_lookup(client->file, handle);
-	if (!obj)  {
-		ret = -ENOENT;
-		goto err_delete;
-	}
+	if (!obj)
+		return ERR_PTR(-ENOENT);
 
 	ret = drm_mode_addfb2(dev, &fb_req, client->file);
 	if (ret)
-		goto err_drm_gem_object_put;
+		return ERR_PTR(ret);
 
 	fb = drm_framebuffer_lookup(dev, client->file, fb_req.fb_id);
 	if (drm_WARN_ON(dev, !fb)) {
@@ -252,17 +250,13 @@ drm_client_buffer_create(struct drm_client_dev *client, u32 width, u32 height,
 
 	strscpy(fb->comm, client->name, TASK_COMM_LEN);
 
-	buffer->gem = obj;
+	buffer->gem = no_free_ptr(obj);
 	buffer->fb = fb;
 
-	return buffer;
+	return no_free_ptr(buffer);
 
 err_drm_mode_rmfb:
 	drm_mode_rmfb(dev, fb_req.fb_id, client->file);
-err_drm_gem_object_put:
-	drm_gem_object_put(obj);
-err_delete:
-	kfree(buffer);
 	return ERR_PTR(ret);
 }
 EXPORT_SYMBOL(drm_client_buffer_create);
-- 
2.56.1

