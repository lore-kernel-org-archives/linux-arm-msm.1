Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374278;
	b=B4O5/ds4e2Bo/6VokcQfn9lgs2wWuuIl6ZUYE4bT/JwWQZyFFKbPntLMsOxmcUI8U3qH
	 Z23+8yVLuPlGW3OUYRMGmS6H6tnSIymewCYMrimaI9WD2bLcmoLMQIs/sxBROV3UCFsmf
	 npYbGeOyK4As+mQmnJKrnhuKmqSNk+cUVUln+GzCbwdtxZKfgo46TrYL92b5M/albymBS
	 0e+oJQz6PJXQ5Kr59u2Ljrjto2stdEOQbejkqWLos8g67JL5JPfMzd3L1sB5Z6PcDr/IA
	 +Ddzt/c8ygLsGPQPZVFND02ozKG59ieoTW28vi7reDuglvQO0TadrKe8oUA0scS9qzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374278;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rlUcDrmQMyGzh6R3xI/cO7zNfdA02Sj8pp2+6rZMNmc=;
	b=Q9G7SasPOtxZfOtCqk42mFONjM+BdauSoOGSe3hi849DLgdonRIpBMZLVJbUB+46es08
	 enQOGD0lwp2FnnlzwF0cAu6C9sDPQigjAgWRaJNjGUo9RgzVW6KQXAendJsEtreXkpKWw
	 02oPZiFybMx5dRQMGptOp6uiEMjzh9ddhhzahE9na64zfg6pSRN9o017qmpjQ3rYec5MV
	 aY7XH/hdo7cATmuoB0drl86zt1FG9eoBUNgH8SrffyWo24YmCmx1NMf9y88YxV9QsGfNH
	 8FM7l1VHngWgRGDMz7unKA9DeJNemG0jCY/+1FALkxRnC+Rk1qtsXH6Sy8s+5Ux//Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pZpxh8VU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NrRNRfGz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F9CD606A334
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 22:37:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F9CD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pZpxh8VU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NrRNRfGz
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLHTxx2377306
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 22:37:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=rlUcDrmQMyG
	zh6R3xI/cO7zNfdA02Sj8pp2+6rZMNmc=; b=pZpxh8VUcZqnzZF3uaIOtwhum/l
	bPkWR81PPI3YS/PXWff8L5smqSI7AHlJBYnlpaeAT32D/as1wuxTgeLNM5a8E0dW
	ste4AqDuYI6FOt+kMwoKCKBOrlvbpFL5HNurmlNPUsheJYV43Yb2XUZT1Yqy158D
	S9aujglOqYW1FDh7gAodsV8tO8/DxS9dAO+qL/qMsRuLIkHrWXR6zlZBJZverbHj
	k7G8kuofou34yR8fWXKf7v4O+LVxCKK5dGBTbn3tMgqbNtf80CcIM/2MLVDG2of1
	t1knluqxBjLSL0c7FzjXtGHl9++JC410EH5A5suxo9DcbZiPfe12a5WOvSA==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f0s52-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 22:37:56 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e0bd3dbdd1so805616b3a.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:37:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797374276; x=1797979076; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rlUcDrmQMyGzh6R3xI/cO7zNfdA02Sj8pp2+6rZMNmc=;
        b=NrRNRfGzOAb3kp87QZWLnka0WK7FRcJ9ECuIw2zwi5dICn3rLQgMBavVvYNfCX7jFZ
         qf4YgtUVqM9CSBUXamv5RXNBC9t85NcbD2K/QTe27pybZ8kGCZElJuS2XCxa2JgwlUm8
         EsIQ03UjhCt9ZwKAYGkVDqrNg7X6AL15Ulsyvj2CdgISOy3EHXXcwS0z9ciR+knMxKEF
         u/Z06JxGDtfS9YRlHs7Cg3fEuwVXQCVcaKmUAQBdaL7vXvtyARIChCedsW8L8xBn2TAk
         WQcl24d7qQoBRwSlrSpqAmFulT5WsTSFPQWLtq2XC0GWjY3Rs0b24YkEizJD6jyIwXFg
         Bwig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374276; x=1797979076;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rlUcDrmQMyGzh6R3xI/cO7zNfdA02Sj8pp2+6rZMNmc=;
        b=V4ihjTjNkvCSz4bNtuBl1GQjHqykIEUpzxViW/dQSqJuaW3zFIUQ+5rND2SbXcvLl6
         CtgliSDpwTf0gBkkIz/mrIofdiPRsdGUeqcRmdUpKeSqoT07rc3oElE5qQwBGe0s2FOG
         KVLBBKzWGYKM4k/xD/I4k5SO3RELUhzUzoQwfZSJqhcF2et//YVQaPh9+NtE0r4HXne2
         dnN1dr9sB7S4H/O9klARBtBf/oF1LdccpsQKrZL/Qu7LgLPMC24/fUdesMiXYcMsDMWr
         eBsd+e5CEjQ1+vYq3H08mu8TIbfQ9FcSYiZZ1EMKyEUJdyszz0uKREontfquG+W3whLY
         t0iw==
X-Gm-Message-State: AB4q+uHnL4EV0FdeopS69Sjb1IJQqINMB5EbORGGOtNhTtCZf7/g9bX9
	oZU2Y21Mal8AHHrRLHUJ7WSvSz9jUdGNnD4x/EPtYcg+Xzo9i6XsCFWCJg2l5iR1KgLYb/JLZWz
	V5jZ4IWF0BYYEwKgbJf285cuOIwnGmHcXuhIwIYUmQO2pAFhG5Q5C3roGX0QRR57BYkxD
X-Gm-Gg: AZFdTZdIhCEjwKEUD/vwgZCgl4wDbBCdIDcjbs1b5N1ucCkQ44n9yX43jVfgCebRhum
	lAuJbGJMZhq0/ray7F7NpzwtywB+1FFs5jxvrUuMzQpO1q0CGhdrBRkloMy49aJa36Q+C7yqtL3
	KUJEDsSaB+Kb+v9rtBE/vdZH8NkkIa/ByAq38oox9k6rDuKsHr6ZHNzRMtrEop7/zJBS+4gTmKN
	Tvx8oie50waIqrO5+2/aOMBxVbjG+xQzkqSvRf1yTitiMkbeF7d46Qe74OMLA8CoW009bJYp0YV
	Pq0bZFP8q7CtLVmK91zSUlrNnh1DMWToJoMpRhL0z5HALClY2kbV8py6vKcyQtP1O1dKBLA01CN
	Bu5NxEd/yudiTbwTO1wCzrzKLNnORhI9F86G/3/GNkRHvnheYlGfmtHbUf2psVpN58vz4fa8Ig5
	mRVWDyhXueuEne2yW1iOGU9tSTpJxPkGHmFu87eTXYI6A7ltJ0ff0Dj0C5C5X3dw==
X-Received: by 2002:a05:6a00:4215:b0:8df:c787:506 with SMTP id d2e1a72fcca58-8f0a3705e3fmr204817b3a.32.1797374276097;
        Tue, 15 Dec 2026 14:37:56 -0800 (PST)
X-Received: by 2002:a05:6a00:4215:b0:8df:c787:506 with SMTP id d2e1a72fcca58-8f0a3705e3fmr204799b3a.32.1797374275581;
        Tue, 15 Dec 2026 14:37:55 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9a42sm3105083b3a.34.2026.12.15.14.37.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:37:55 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
        Jiwoo Kim <arpe1618@gmail.com>, Connor Abbott <cwabbott0@gmail.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH 3/7] drm/msm/gem: Split sync_file alloc/init
Date: Tue, 15 Dec 2026 14:37:34 -0800
Message-ID: <20261215223743.233144-4-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
References: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: KNuQkg8y5Tej7wnlDfoqaQRwGaMGyef9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfX3AjMcoktHzNR
 On/0kR9HTQ1ECfSyB2HUKcKx6hlnTOzCHkJXklM+uvYpah4CavaPuB4BUwQgr25VDoYKKWIB1K9
 QOSKY9cxbO8SSKJK80WhOQZgyGqRHK7ROykN5TbNU1DfQ/ZtBqJlSz6w0xzF9g4H4TMhRhD3gyl
 b5x4+OkKYMBNOmTWsgR3gVdvAdXRvmhY4nidbHvM0QJHhlqGnN+sO7K6ZkU702HmNPiNs1Nu8kP
 IRsDZ8rYfQCaZ9Xp3YIcsCkIRpgvDiJVZ1U6e4rexYybfNF103tYQ1SESXZeIpW1Qm6r8h41mhq
 WEGwv5oFDP9yWZwQWPseWtAODW/llR3X2QhDgivQY9U3HncEfSymqQgHQFDNIFuc3scJ+jZEOKp
 OQ5IlPemhTklKOjk2SQK789l3tiJCthUekSP4h3sn1ELG3A3G4CpLzmgoPx1ky67t6hsabaSeUC
 031XQzEaPrgrB1xOabA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfX1IKrNNqKcK35
 J9dwF9yezcWMwV8zu4rIOxZxMN8vz5ThZEVERMYwfn1/hjQk7FX8ZQ8+LkzJHmd500ooeS+6P28
 9XEGwkEm0t9GWW0AKyVCmtOHGDQfxEw=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b21c144 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=j0mKlIp9UV_0UZumASYA:9 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: KNuQkg8y5Tej7wnlDfoqaQRwGaMGyef9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150090

Use the newly exposed/added sync_file_alloc()/_init() to move the
allocation ahead of arming the job fence.  This removes the remaining
point of failure after drm_sched_job_arm().

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_gem_vma.c | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index 69e362b8231b..289c6f34d45a 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -1493,6 +1493,11 @@ msm_ioctl_vm_bind(struct drm_device *dev, void *data, struct drm_file *file)
 			ret = out_fence_fd;
 			goto out_post_unlock;
 		}
+		sync_file = sync_file_alloc();
+		if (!sync_file) {
+			ret = -ENOMEM;
+			goto out_post_unlock;
+		}
 	}
 
 	job = vm_bind_job_create(dev, file, vm, queue, args->nr_ops);
@@ -1570,17 +1575,11 @@ msm_ioctl_vm_bind(struct drm_device *dev, void *data, struct drm_file *file)
 
 	job->fence = dma_fence_get(&job->base.s_fence->finished);
 
-	if (args->flags & MSM_VM_BIND_FENCE_FD_OUT) {
-		sync_file = sync_file_create(job->fence);
-		if (!sync_file)
-			ret = -ENOMEM;
-	}
-
-	if (ret)
-		goto out;
-
 	vm_bind_job_attach_fences(job);
 
+	if (sync_file)
+		sync_file_init(sync_file, job->fence);
+
 	/*
 	 * The job can be free'd (and fence unref'd) at any point after
 	 * drm_sched_entity_push_job(), so we need to hold our own ref
-- 
2.56.1

