Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463157;
	b=NwTsMAxLNLzqN6FKdTv9MJm/4rZpnOmTUX0XthMXpKyHTd7Zi0LMQXB6lC5Na9cZQR52
	 JSRpocVZYLdh5ff0K+CjhHeLFlW+q/YEUevS4Da31+RARNX1I5KeaXXf+r/eqKphqao84
	 OoEUSeeJrskTvK/lOCariOK9QqcDMHEhfxa8N/28QZRHCehNev5xIkgj0641yeP5iOhzz
	 KQFxhjr0ntCg21FH/nhyiBrXOVUdx3MLPzQd65/RGgv+2ROD/hFjlpj3uWbsuhxc77yzN
	 PXnSeTewlBKE1rwxI2i3C+DdhFZcWxzufS0XWviQozxsF49b+j6vddWzY3Ziawyr14A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463157;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=b6kV5a2Qu1LQen0hVdT64F70urqjMjP0Q+1AOCQfbmc=;
	b=xvdsQq5qGr2gqI3FU9ii2GmZJANt3gWaK1hDf6TrZO7QgP7y251pK2+JfuU0QlL8KDCe
	 /DDTuX7Pq0RIXi/UbISY2st38EdzYBNzmoBYzWLj+cOUacCxFi01n4rMTrHT/YVAgyrIi
	 2MP6pKMhft6EsiBwVGNtsWZXAD06a+ap/E/Q3gsUnCvguDrgGhk1OxDlg5x6BuJ8xDrGW
	 oYRazQzfP9c+rxRCFAlHTGEkt+KSSXrYajL+GOujSjDHDjVUfcrWdFBx6ge0cUeAGZGQz
	 xr6DgtFLXYGWOFw2VMIstUAf3UayzQK6az8Y90UaMlHeA/E1D6La8ttv4t+18nTH5hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S1NdoOw2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DnILkoTW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69461606A338
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:19:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69461606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S1NdoOw2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DnILkoTW
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6qlo3467624
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:19:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=b6kV5a2Qu1L
	Qen0hVdT64F70urqjMjP0Q+1AOCQfbmc=; b=S1NdoOw2UUh6R5e5DmP5D2LFIpM
	XNZ0temBywGsTu1vjkezRrkW1A0/2L12+FZ1FMDIuODd01ind303YVD40trIr9AW
	X3fjLAQC2/tF+5+xRfsMFahAm0eR+yHgKMoiek2x16quugQN4Dd/qpt8cG3uDguO
	iOEachQv7Qc6r5GtuKx2+HX8ZA/4GEEvMU0HfMGnLdumqklfHUz4CidHithPQyS7
	hazg5s5IwegKvfS4dWTEFDMUQSclpBjJq2jbEGgjyjidrDqmwtlVFVlo2KWYMkV/
	lJ5nTAMUUtXVBdBJpfhzgOotPrcK6X7c/yLgmLvG6SulaPi/hzESS4VrVjw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9ct6h1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:19:16 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e0f756c8d0so93256b3a.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 15:19:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797463156; x=1798067956; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b6kV5a2Qu1LQen0hVdT64F70urqjMjP0Q+1AOCQfbmc=;
        b=DnILkoTW7BuLL98iH9Ctk7AsjI3PvZvT2rb81Qt9DOZH9YWZg8aPJF4rHH5Te3gPue
         5A12vQlsFP5VHbQkQP4O+NZeBGHWguxRcpQFlaLQYLSPCpmfuguEcGlAvB+cg4MU89j3
         HlZ1i/8U9TY8ZVHiJ5Lbxqs/xP/l5p/MFbZ7jMHsUQEHlCib+L1lUGOMglYflu8500oS
         ahxXab/s1oJ983Zy9QAWav/47Yv8bpTkK4ywwXOiGqZFi+H/QLsqakHCsMVRSA0IFeGV
         MAdg98ksF+HVH1IeL4vRgHbesCd3DAZzIpx/cw2GjLbdM+2Uw+HUc0zkLfh9DqZZNZpg
         D3Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463156; x=1798067956;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b6kV5a2Qu1LQen0hVdT64F70urqjMjP0Q+1AOCQfbmc=;
        b=0e5mY8fN0e0iG1nnYsnfQ8tLhQQ078VjXuduwpoFK1LFzDPpXpau71UPO2AGI8efTD
         tEOR23uY9h9Z+oV6m2KsmYdn8FMneAqJcsYxOfxKDeJVM7Pe7qRnRg8FAhgn3AGVPAGA
         FTnMuRZQQlXEOAII/UVJq4qMwWFB9RuV227tJL8c8zzQPstWSmekwrhBuVSkQqm1qjfk
         ToJSUzTByPqZTWkhMn8U8xO9WNt1jTUtlOlUITc+bMFKpduSTHFnN2sBP0KvvHaop8Rn
         cM15PWOUZQkBKnPxjW+igambVkSnJsiP7t22FzQyxgYxV0h6u8Sag3Gmyx7M4/evShj3
         NoWw==
X-Forwarded-Encrypted: i=1; AL+hErFa7RqbG9PHx5OUf5AI3R1NW3b2qveMjXIMqD+v6GLZQMHoai0TFWrVJfRQb23oJQGgFaxgxaftWQeitew6@vger.kernel.org
X-Gm-Message-State: AB4q+uHiW3NFn6BRj5XNvUfUIp2mAw7KNBVfPQSrFCxwYj5YPzaJfMTW
	1kORT+yXjFDtz5xOYNlqGiE2C4T52+yeFNwjeCNi+TfbVCeJoucIrnDgO7a4Zni6xopuag1xBfe
	XTfm+hXaxu++8MnqQsRQRNJklFXtvxsGJTXKVp3y96HBk+txANWpCM2JtiDpkz1uLMBqI
X-Gm-Gg: AZFdTZfJ+52rSIIq1RKZx4gSCOzkI/qmmckNSuaG14zukRbPBDFBLEregrODFRBon2W
	SaNu8VpDRWJOv8S09R1fhUG1BMXwf5/82ytYbx9uO8EwZKDdczorBUGVqddyhFzmmtD6cXEtNG0
	96Sxd2w4eDsK+rvcuxPul5DCVr9T8o+8pvlsTjI12OlxtDMvO5Hl1ax0AYk6RtT4ojfIpztEefK
	3e7xmkCTyrimiXDJn+wmRrO4s5FULKgkyqT9WoaL3wZk0HZUNrRg/l67AEQ5bn1JQrl+Q/gvN39
	Wo1jQ9bJ0EHVFhhIrS/wl9x98nCeipd9MzxDGI9QxaWbBu1ffb76b/q9Is6LMX8qTBaFQspsS1l
	f97w7dMIovtU3fKdfD43KCcPL5S1wfW60GhyxXJhUS4CiLvoFZ1ZGlamB49gplSYssOe5gBBYLD
	CAMtGrjbKhLcbME/yt9OrAPGjrrOSJAcVwOj0YUveJTSOQrtwn+10LzL4+1bUG2d+HzVbUnbm+
X-Received: by 2002:a05:6a00:2381:b0:8df:d313:9f44 with SMTP id d2e1a72fcca58-8f188dcbdb3mr936711b3a.34.1797463156101;
        Wed, 16 Dec 2026 15:19:16 -0800 (PST)
X-Received: by 2002:a05:6a00:2381:b0:8df:d313:9f44 with SMTP id d2e1a72fcca58-8f188dcbdb3mr936698b3a.34.1797463155598;
        Wed, 16 Dec 2026 15:19:15 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9176sm6220420b3a.33.2026.12.16.15.19.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:19:14 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        Jiwoo Kim <arpe1618@gmail.com>,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v2 4/7] drm/msm/gem: Reject VM_BIND of _NO_SHARE objects of other VMs
Date: Wed, 16 Dec 2026 15:18:49 -0800
Message-ID: <20261216231856.42175-5-robin.clark@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b231c74 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=dcu7mqQG04rUZ0y91VgA:9
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX0G1NexdxBVZw
 mB1hqlCwfTRdzJxnMppYAirXezivb3B5zL3He4sTKEyk3+yzQWr/z3PGa1tmYzWyMrl6StPsbHA
 AYnRhysxNSM8JHZeHcMFkjFhBwvpz3I=
X-Proofpoint-ORIG-GUID: PmUER6DPWHqHmgQ6zyHwNNvOgeSqZQBa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX0eLLsrh2QorJ
 MVE8xEaFacEaMdafJPsLx68OFPoiltNeiIFH80sdgaPX7/I5J6c/xG/urwhQnCSu4R3PT3kznRl
 SvOssWsIEhyzD7Bd03+3ydbio+2Em2h7g4nzNa2iQ4urcdQc1g9sRHEsWAaphjJEKvQwOy+Uw7C
 Mc2cvwDfG0mBs5vCQym6qfRaG4OwVq+9z4M2sqHq4Cnm9yTokyiM77SrLTz0FcCSNiogemzjP9T
 PHwZuIKd6GflcttKVNknE8diqprRcHLHOk8vRsuPtiRgdm4kjYl4ZgX3gH2bY4ySWN5eIdSvKnf
 aaZvLeb/h9O3wb7bbUWg4nh9cS9GjYoOAmLFlxziJ5Hz1jEI2cZ55q2dtgwbh5O5B8TgU9SKKdo
 /Ze6+UZ2JMJp+fHjx1TmcIA3SKh1tNEPYdNEBWS+Ip7L4fYIGKmkqeCFUgI9xDctZLRYLxkny7u
 R01Z8X+XiNEw0vt6OPQ==
X-Proofpoint-GUID: PmUER6DPWHqHmgQ6zyHwNNvOgeSqZQBa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160092

From: Jiwoo Kim <arpe1618@gmail.com>

A _NO_SHARE object shares the resv of the VM that it was created for,
and must not be mapped into another VM. It cannot be exported as a
dma-buf, but another file can still open it through a flink name. For
VM_BIND, the only check is the GEM_WARN_ON() in msm_gem_vma_new(), when
vm_bind_job_prepare() creates the VMA of the map. By then, the VMAs
that the map replaces have already been removed from the VM and their
unmaps queued on the job, so the ioctl fails with the pages of those
VMAs still mapped, and frees the job without applying the unmaps or
dropping the references to the unmapped objects. If the map was the
first op, the VM also stays usable.

Check this in vm_bind_job_lookup_ops(), along with the other checks of
the handles, before anything is changed.

The patch and its changelog were drafted with an AI coding assistant.
The issue has not been reproduced, and the change has only been
compile-tested.

Fixes: 2e6a8a1fe2b2 ("drm/msm: Add VM_BIND ioctl")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-264827@kernel.org
Signed-off-by: Jiwoo Kim <arpe1618@gmail.com>
Message-ID: <20261213123131.1149-4-arpe1618@gmail.com>
Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_gem_vma.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index 289c6f34d45a..7f937b37635e 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -1129,6 +1129,17 @@ vm_bind_job_lookup_ops(struct msm_vm_bind_job *job, struct drm_msm_vm_bind *args
 				   op->range, op->obj_offset, obj->size);
 			goto out_unlock;
 		}
+
+		/*
+		 * Check this before anything is changed, see msm_gem_vma_new().
+		 * Another file can open a _NO_SHARE object through its flink
+		 * name.
+		 */
+		if ((to_msm_bo(obj)->flags & MSM_BO_NO_SHARE) &&
+		    obj->resv != drm_gpuvm_resv(job->vm)) {
+			ret = UERR(EINVAL, dev, "_NO_SHARE object of another VM at index %u\n", i);
+			goto out_unlock;
+		}
 	}
 
 	*nr_bos = cnt;
-- 
2.56.1

