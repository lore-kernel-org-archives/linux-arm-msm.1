Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463156;
	b=XxcSZ5wzsf3vvNqgk+s9BD5BaYQZVyx2w1Km8LlS6Ymxk8Od1r9XQ+OjTy9l0IJQQsgI
	 ydnVih3dw7PZ8q1+dlQ6ZlTS7fZVa6BH8uI6coj8WRFIcEwpgI74taadm8GOOh7cxXBaB
	 wFuKd2ST3FKqKIIonl8A7aRGdCMxWlX/tRA5XvwLgDW5bWOpck93jA4h8Z0l1MIK8oZus
	 HxeEHHo4cPt//U35dki5DQXnaCXyxm3ZwRVzNNpZoV7ykg0EyYZ7oGGPJeAiFRIIfRPvA
	 Zn8YNVQ7sLgd/PUjnvXjY6TNpSyTJTXmq8B6NypnLYJ/A2Vl2DAPLQtiqAslzPdxL6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463156;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rlUcDrmQMyGzh6R3xI/cO7zNfdA02Sj8pp2+6rZMNmc=;
	b=cVnvFpq1c0+ibs8R2kwLXyyOtbUW9tJsSMbpnyQk0RgzkPX8BHIYIdJYVYTl4w8sCZto
	 DhQD5lY1vXO/u1fNsa0ckDLuEieUueWVG0TS/OI4MRz+0LdEm/m0xZpE5BXYKgaCOi2nP
	 ixQyFbu75UZSzHJpPcittkp0mHtkigZZeP1eCO/0OoDnatUuJadYYeYMn9pVGaxK8qFGv
	 Nm1DBa4XyWuh11VKl1QBr93kW/Kw2tQjhRy+FRATZvJMOX7OKFryYdEiarQ7jRyMO+mOb
	 saH16N9P47B3y/Kit5UJptBWeKCDv7G7/q6apoBRLu1p0ncaZAG+tRXnisoRXLigiow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R30qHhVk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T7GxGqBI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DE0A606A336
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:19:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DE0A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R30qHhVk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T7GxGqBI
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6gvb1238314
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:19:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=rlUcDrmQMyG
	zh6R3xI/cO7zNfdA02Sj8pp2+6rZMNmc=; b=R30qHhVkRlpSjr9NoYx+6XEbY0o
	YMKbt4R/5V/UONt6xSo8dc7LemYp2Qhoa+pWP5gaGkhGnhHVp2+omJxhz/UUf05n
	Kqo1sIvpVpgW545g3gs5jHcoZgH806b/5JfNpELy6qDu9pHoB62D8lBt6l9ZYd6R
	NlTEwJQZzaByiyevwI2VOP+PGtse51aw98IsUCqaHEdyuSkiQG4rBQdK23atrizO
	xOseF/gfJwJugnwRb+Ap7nd20k4NyxsboD1rX+RB/eBrEppInCx5ffrzjmWAeKKZ
	rHhlhNXI7ywvggXvoKsD1jgFpcFIK07dLGVQdLJYqExuK+p6iQemsDU5RAw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e12fk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:19:15 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so91359a91.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 15:19:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797463154; x=1798067954; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rlUcDrmQMyGzh6R3xI/cO7zNfdA02Sj8pp2+6rZMNmc=;
        b=T7GxGqBItEHX7lAUatF4kyh2xBY0fYzzN8oDG7c8ttgj5MN10BsqIb5R+K8U3FMwL2
         aQeh8tXz6b7RuXAYtMQG7j+Qiog9/48yQbj3VB5YPqTgyo1SRfgN70viKeEul+0wgUG/
         OZBFl2kanqvScpU7LVlRxGluQu7DP2o5vv/pWlaDcIvYUvh321jsEmkcrC4FP0ahFhWC
         +Eb1YR8QYsS2dpV6Urxcq7MS9UB0o6Rh5IV2RuHxMZ7Zivc2/xM2+Jyr8/MvqY/79MPk
         HLdweu6fWm+kwAPb6VO/BBb/t4Pbo1uyVE9XaIkhJfmuua629d0o9k4+UkZOw0TwFis7
         XWwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463154; x=1798067954;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rlUcDrmQMyGzh6R3xI/cO7zNfdA02Sj8pp2+6rZMNmc=;
        b=S+kyuDUPh8YJBP0L1diM4qt4CzfUQ9nIWgBevMytiBoHzpVwqxCRo6AJ+UKndu0uEl
         DB1drJRoOUhd97ROtIZIHYgRWHVAU2l9K68stwNyVI+G9LDDPkNNBzEV5UoifjVA4jL5
         prOtljnegb0aK2Iy3qVm9CIN2RtFOC2VCoMHEb4/DLawtyBw43qA9RJGvYUIfW+0JlZI
         0iPKqhPuP04W/rsuWDZuiLMp5jW/gnVUyrWPFdZMjt0kg6A4wYN0HYACnzomLTuHvY+j
         fv1e5oKtELjhlU9YtC67Ew15ohTAazW+Bqi8egkczNcUyrwutuUoSyyNqH+q1vzXVv4J
         EiaQ==
X-Forwarded-Encrypted: i=1; AL+hErEqTHveIBICBa8+fecM1h0R4FAco0E0jKIGZ54DdVHy2g+0tH4h1aOrfmP1vov2TMIsEBS+zhXdjvaADvTU@vger.kernel.org
X-Gm-Message-State: AB4q+uHXfk4r+yelJK063awGdmjEl4SQvsuQT0R5P4074efLpViQPuPy
	nD0pDsUWy/l+N/CKUBF3V2AgSRuw1MjdQXPoicOSjOKL4rKqqyrG1nXEB3oeh6IrFahMGGww0wr
	nTvYPwhZ0lH2X6mw25oplmIgnZUI54ANTZNDNrNMyzDXnyJA3J3iO8vsIHXjqUAXSFlP7
X-Gm-Gg: AZFdTZez/dH672ZBxvHMrgtCQfmH/GmfMJYx/7JkTEMui/PMclHV42rUhcxphXuIis1
	qo0S4LU93newGXJCPzTKBWe7Z7UheU1km4Az4VC4GpUeAFKFOSQ6TAS1UkahHT7IhFQvlxVVyi0
	PPTP0v0WdZLxt3cqOamVmmUc1gMBVfwm0RZzk8xlwGhMfZJsPLbrafVTUT8bk9Wkg3xMmWte0nY
	Ed/Rj0vaHgxjQW/MPtewgODsVNWOEVHRrvDneZXeOViZ8i7xnrFgDqxtnxrrUpIidAaiswwpJWx
	cBdxXlGiAJ5G4e0MsXmxP9MVNN2TFN4XPlZI5x8wxNpascK8u3R7LNTT59273+zvCM9CXxoKx8Q
	LN4qp9GqPrFRKLpqcKESoxCAJNl1Mb71HwN0aUZjUh4joiU9aNAhvSfreckMeBiPKAnaG0/G7x8
	dm/0c/Y66cWhqftPw656p1oQp0V1YXjP9DuNn8kwYH2LHIa09JeUJje+dEjG5H2H4NZ+nGYDcb
X-Received: by 2002:a17:90b:390c:b0:3b9:4809:894f with SMTP id 98e67ed59e1d1-3b94c904cfdmr3385116a91.19.1797463154251;
        Wed, 16 Dec 2026 15:19:14 -0800 (PST)
X-Received: by 2002:a17:90b:390c:b0:3b9:4809:894f with SMTP id 98e67ed59e1d1-3b94c904cfdmr3385096a91.19.1797463153762;
        Wed, 16 Dec 2026 15:19:13 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78dfsm12495141a91.5.2026.12.16.15.19.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:19:13 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        Jiwoo Kim <arpe1618@gmail.com>,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v2 3/7] drm/msm/gem: Split sync_file alloc/init
Date: Wed, 16 Dec 2026 15:18:48 -0800
Message-ID: <20261216231856.42175-4-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216231856.42175-1-robin.clark@oss.qualcomm.com>
References: <20261216231856.42175-1-robin.clark@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b231c73 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=j0mKlIp9UV_0UZumASYA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: y23mcjh8OrFaf9LDzSepT-6e0Ns0h0Lh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX4mFjv5hk7LCq
 in1pmEzdpeIAPaiW4gXwxQfLiwJpy5lzkv3uOP4dhJuqQBYd3AsbDmGljowxflGSRdHlnz+R7nG
 HwvFIoCuez3eYDuFG4FZwjjFavvOTjo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX9RCBbfmDh5U1
 lBs1ZhJy7dHh0ZLgmGY1Ci53c+zlE90OfNxc0YhOpB9M3m7f2KYXrVK1teoaM9d9uHu5+HtpzCY
 hE8rr0JB60BZasUvO8sO05TRNqR+KclAPGODYfPJ2eKO2cazM/5uvoBvXhesUZDHVeh+ybZbCqR
 mzVPKeo699dVABBpUAmU0PIB2u70IU/2wSSiciS+ETnrm2Ju2/rToTadYqRr156BDtA6PQkKABf
 SuboKkESkofws7epN1BJGHtVU/MiZC6mNXVSMVDcgmGgQVeevQtekriFkA74ZUPDXzudgZwbpZR
 U9Uy0bQ4RuOO5giS8IdX7LMkppJzh/Nk9boovm69Cgafua1zlWvl9sqzqDnvt72iOZSHsmeToLP
 Gnob8YxbQdFIhIkbhTbeGJs1WPrHtfiUPSLGxtrUdqXQe1KLfE5bnTZ1g+Xvfz//TB9MZavAXBA
 uXCoVFS5bRzLAecTtfQ==
X-Proofpoint-ORIG-GUID: y23mcjh8OrFaf9LDzSepT-6e0Ns0h0Lh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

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

