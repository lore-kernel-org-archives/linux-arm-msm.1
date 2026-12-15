Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374279;
	b=FPbhKbwetpKHwypxjiUWwJECZI26ew4IZOYG2tnZ+mEQYmrxWznmCuA/cOobGT4GT3Ri
	 BhB7256hKYChKa1w/kMu9O/8JpwQXAzPsIsDf7LtaQ7Ca084pFxKwgfnuIQHLmKassSvW
	 z2g+4ttEZ0rD2wV5ixHwEbAVTHeMURfKybr6xkrrahsUaNn4F5cwVHKA9A9H61zAkc07n
	 EytQHY7ukE7BzpJkfj3TPQ/LhcKu28Yd+1+laBhH6jJIlvhXWicH1dV2gHjy4IQQNrW0p
	 +CAEl8XUiF2joMd3cMW76NucAhAo5VvLkqor1WJJHI3+QPZCjZoCga32M00+ED42M3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374279;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=b6kV5a2Qu1LQen0hVdT64F70urqjMjP0Q+1AOCQfbmc=;
	b=n9EIzS/PLdj+lSX+QuZjquj7pkgYAkLAoMfEi76pEQ3uXnLsTmxlMu14fEL/S9vbaKQD
	 Il6qgDMaPmPJosmuWC81knPe6E4yDYQAkTEwAdvXxYTvdNmRAaVWJqNT9v34H6xQkCPYc
	 YJACLRKtzYp+4tBiIjr0Dy9hgXCVC0UD9tOlW2yFWhHrOgiViH7Yth4l5aJCnI5/xpyl8
	 UxUiMZf5FGWTak4XZRQfNqh8jNEHZOSO75y9KHz7HgW1cf2p2RI4PUoPRp7zUSmEBEfSb
	 d5ymnAfxI20V8zFzMU0zf9mITW5w0XbpapCbPEatyRAEbBSV+6XPSi1ruqEp9IfetUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MX0Y8VRV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="gY/pzJlD";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBB31606A324
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 22:37:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBB31606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MX0Y8VRV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gY/pzJlD
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLHQBE2377294
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 22:37:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=b6kV5a2Qu1L
	Qen0hVdT64F70urqjMjP0Q+1AOCQfbmc=; b=MX0Y8VRVcwlbp25fDr9gp/bEgPf
	Z2AYdngePGyHOKQuQsrsYAajJuSW5+dXbPvxZ6Cse7UkOTPBK8YAkTPRktp+s4hL
	mtJgn9OJsa2pSlanMVGfwEixlPqxblfUl57qZ6ibi8dxE4ubRBnaozkdhi3XLJHV
	H7g/TzR/eFjrgUvcIuxNFFpONC/6oHBARkAhYW9KNi8vnohETTewuP/xlJdkyo6N
	RUN6ghBAghmzcRujUNlzZfhihRCU8JhO7zd5uxzQGlq0BgXXfUXs2BX1ydGDz7bn
	y1BmDfa6jnDAXFZ48zvpHi3jHKPW0BK3RK/VgiUuwmmAIu+IJfkeizOAMGw==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f0s59-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 22:37:58 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce13c91257dso784605a12.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:37:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797374277; x=1797979077; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b6kV5a2Qu1LQen0hVdT64F70urqjMjP0Q+1AOCQfbmc=;
        b=gY/pzJlD3G9cJb/ZJyEOiwOjtG4hEZUzF8PEbLIpDtW0sQ7nMYQlFVaNC2eGQ7bVX1
         Np4CRRUBnYID/5T+pGhNhGjG27WwbPtsxsDTApj9ZFbcmwZ8Xge+zS/FwEOBcPsno5Fk
         uPAeE0AJLXgd4w51HTrvvZPR8RaVz7cXNNvUOR3go6mxTVyi/ERDkzl4frn3RBWDmjjY
         IsMrOvSI+N4siU6umc9TIad2Yujnq9ZJcVA+/jDMhgAgM8Lih+Q6Tvuhv6G384XaSFyM
         aWee1ktIfjQTedl1CfeZMehvPnCP/rFTyEgWugnOXNKrcuS4hqigBAbzOzP0i+Bmh/2P
         Q1ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374277; x=1797979077;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b6kV5a2Qu1LQen0hVdT64F70urqjMjP0Q+1AOCQfbmc=;
        b=pew71idjmG2MtqykxJCr6+PyD8uoR9BPju7HD5PK4UDJtod3DOta6VBtP3npKdG3z2
         WscwprLn4xoo8fvNwlzsvlUyVkfOqVQJjvplOwhOrWBGJ7DEnql8fsdrn+ZH5tC3LfUX
         Hc+gYasTe7+/SAdcEytmjIgIJyv6TPQm+gp0Mok2B6NiN8Uo+/d+iRG5A8ZdnWLDBvi+
         9ZKgOdurtl7DISYAyxslxdb1P+TzIElOZ1mVar98AoCyzAKvOCqpSD6gsaxxIb+dJLYg
         XsciXjVDT5feVdbandqvRjOKCZjWMXVUyeWUQrSBk9P1cWddTvZtdJA797Dvj30mDeac
         v15Q==
X-Gm-Message-State: AB4q+uEUaPWIkxVjZeIfLZQahYJzWJEzR0dJ5eSsWk+ooXJkHur/HnBM
	d0PlGP5QzR2QdVdhpkSJ6/6A0dM+IL3mu3HqD6KAHrZGR3dKuHT93GXzPZQ3zz5gWfI0jlTpJtE
	yNwsF2KR1zHudGulc+C5JxciRvpA92aBMoOti57RP25q1VLIiNyAk7HN1B588NV11GWO0
X-Gm-Gg: AZFdTZfuGrsE5BdV1xT4BzJ+tEZQs7G5c3butLb6TTj2I68W5NyH+8Raq5GeMRAPeFw
	AIlHAgREdP5fSX8ROpkYGWQr+/bpwB0iKfU8w+rMlpBpBzk47xivjjcHDxssAFktWltEHaOdhMu
	S5vaMM3dXi7nVl4thg+MXB+jTGotzRvRd/Ma0pUzuaHF6ip20sX099BUNjD+7EQ6nYekrfN+IF7
	5psnQwpKCqsmL/n8qGhAWiEbNyHWuMCBF2AB5BfY8+5z4Zuw+VsD9vLxwJZInuSOP43JJ085hRT
	7GV39hBMfBSVb4AjzCEzEAJKBUnswU5/xiAXyJt52oj13vGYWf05Gu9GM8pDdT7BA+A8gT32Gaf
	DFfdZgx/8JaDGtOPV/m8MlH3MTBlXDdel5WPpamp2h80bKSLo54F6dP0Vr7knKoZrAzHBSg8O7G
	ZOChZLlpm90CwGnDRYKwI68WcdIT5dlsX61Dz/T+4KyCP7UBsSzouTnu60Tgh8vw==
X-Received: by 2002:a05:6a20:3d10:b0:41c:d7d9:fd6a with SMTP id adf61e73a8af0-428613b912amr239041637.64.1797374277369;
        Tue, 15 Dec 2026 14:37:57 -0800 (PST)
X-Received: by 2002:a05:6a20:3d10:b0:41c:d7d9:fd6a with SMTP id adf61e73a8af0-428613b912amr239032637.64.1797374276918;
        Tue, 15 Dec 2026 14:37:56 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8c3e9sm418506a12.24.2026.12.15.14.37.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:37:56 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
        Jiwoo Kim <arpe1618@gmail.com>, Connor Abbott <cwabbott0@gmail.com>,
        stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH 4/7] drm/msm/gem: Reject VM_BIND of _NO_SHARE objects of other VMs
Date: Tue, 15 Dec 2026 14:37:35 -0800
Message-ID: <20261215223743.233144-5-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: ds1VW3i3JkGYDW7Kflsfav46ewZBofE7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfXwIgYpkXhOG5c
 ylSEOaw9/a7EyA9J6Z+l8ewx5ttFUl2SOGYZE/7W1uL8L7nHBdjr6Tj2bKInLiTOzQog+LwczgS
 8YlsNdvejlb2RuWusgsLdlJW74xeHdA78xog5DAGoX8fsyEujg8dv0Qb+IMkkjfvpzutbwxcjzM
 Cr2k5L5aMQqdUg95M9ZDWPBXf9GbzJwC818LUQ/LJm+1tmn+CPkmEOys36OvJUgVU07LINesC2B
 Q0tgO7cSqdJiDlPlPqjeEytorH4qrzwTcEI2LHpMn5A1KTEERUpDfj/8K+bFbwO78i87/LGeXC2
 /msA8Ib+DxDdnoBNQ6ai95YScRyvRL+GwRbthcqTfA5HnvnZSvtXHa7n3nSwIXib6hWn6mwCUZx
 NDcMstcvIOYuo36HmPGOALE5FXxsxuAZd+ahqShofV5jLsLia8sSXfGscB3Wb7u/1sDYyYV4fNU
 mb4dHEnRcjhWvWaJFLg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfX7ycut3XdwOaM
 LX6khXsD81JHA1z1S0M3ocv7+LY+GMXOkbWeFd/uO9UC3cHG7b/DEVVl8guQlVpwX8D+29y8bX5
 xA9NNUumsD3d7QQi6h4ap+aDQNaRANo=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b21c146 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=dcu7mqQG04rUZ0y91VgA:9
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-GUID: ds1VW3i3JkGYDW7Kflsfav46ewZBofE7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150090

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

