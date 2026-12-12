Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070336;
	b=veM0XxBUEoJXVFSSzJ7oHx8/h6rjX+/IgN5Ck5YI8OvVwoId/YR9dG29NI4NEI1TVBf0
	 qCsOXFtpuwa3U8LNm61+zqS5+khSvcqB9TmcJ49ECtOJquQnRkX32BqmzmNyjQov3lUuX
	 MhYktGopfBqsGMXP+vTLesl9qr4gyRkzrXYxr+qnp0JTUx8tpyFuKgApe4mfwswsp1Ac9
	 SupflAWuFfZnps2t05g9IGu4pnCH207ieSAsgrq/qkmk8i7A/x1BdeDAcktG6PbEuGjy5
	 NDm0GmZhluzYU0MM6I8R7aH5x61sW3AsnK1thhmOV0lxwNMhwL/wXkFZPF637L8EicA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8n/5OWcP6rOqMHjAkL8WWS2tLRgZIAuCZvVye/DAIeQ=;
	b=E+VuogtgIkOCWtcBPNpcKQjbV+PmQAUrkALajIjvrXqlyuj/ViAbab/ETb5BbCgo7w77
	 Hv6JSHweMT4tmz8hoN5+i/G+ml+AZl6yaJWHzndd51EF49yjxkzY+pJoPBHYGtaSrI6k3
	 PJ60X/bEuPBoF6TCq9MhrGuyOPcbNhMDt5xC7Rb896LiAn/Ryhj2YQyx4TFpH91/Vmxj4
	 HoWychH2mP+96xoHNtv7GQrI0J72IX0Pk8lBN5kBeer+VQpyhB+g/mLrGo444Ly0uzD6U
	 HK2dOIig5bdoseNkO3wPuCsSnykDfgrbtRySVXkoUIOLvvUiuZ/odct5MbItyoAcSaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GCGTLeqH;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D03060A260A
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 10:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D03060A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GCGTLeqH
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3874781f6easo100166eec.3
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 02:12:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797070336; x=1797675136; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8n/5OWcP6rOqMHjAkL8WWS2tLRgZIAuCZvVye/DAIeQ=;
        b=GCGTLeqHV1ap7lL4Ex7db9m5gmkc/degRlEpxZrCT2uxO4q6lldMlAV00Fw8xzWbMt
         u+u4vZ353fZACiPv0nenhgZtrfasGCXQlzoooJpgoHl8L4Loznu4LNnjg37ZHjxbqLWu
         8LwVx/Gn1hWQq4i+MN8mDN514/PNjgQsJPfD1m1OJ6+vC4bZJeD2W1Ja6a9NtpQPilWh
         SjGhQlml/vXOzIplhI8dj2Qoyhs2aqxVcoBHuWd3ucjLthBg0VI84e+f0kgcanhkR1Xl
         A2als0Eq4ilJjKlsoMXpgazOyGuqLTUF63rr57Ec0cC0bAZz3SVL7IBaPdF1XeyVRCoK
         Y3QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070336; x=1797675136;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8n/5OWcP6rOqMHjAkL8WWS2tLRgZIAuCZvVye/DAIeQ=;
        b=J/cFxrItZNxYwjmF7JY8lCTV5L1enDr1XK0GPLVyHouLH0JNCGqvXSZdPTaX4RqS4h
         eefzHUWHd+nM72SQPnxBO90Y6lRjA8i+pp8ATy6tIAkrBxBa3SOVWw8ystDhykqx3Wda
         MuNBOXmNQ7RIErvGTQWZ2CzSbVovENi0cLSl/scjgo6Vk037USqlvBLAZq0TcxeSkGsn
         cRV/NYnewZPPeaZ4H9EM9GbgZpQ9mO9cBUUHuIFKx4pB4h4ak6hxdT42DM1icLsT3BlM
         cWb2MoV2aGjAC9su3jB5lrnEQXQ/riZa7UW++s+2Bby0+MZAvC2KM2UL2wFR13sy5Jok
         Z3AA==
X-Forwarded-Encrypted: i=1; AL+hErFpMoBAymb9kjR0V2FQmB1Bo/PhDsZ3Iiju5kv70/FEUDZKHQKjienXovMoz/ICbHovKtrndF6NwK73csr1@vger.kernel.org
X-Gm-Message-State: AB4q+uEJmjBCgdz9eFCmM00AHMbaLa9ZoKy+5sY/uHVt03560Vc/8q+V
	zJrfpmh7gxY51yjO91wQMSc0j1rTOhaJT40ZfteGukogmTOjTlOxIwAA
X-Gm-Gg: AZFdTZcegiizxQb3+pGSLoJpzKgVo8Cl9YO1U7b/w0DaopjJKcpY3DtYh5DeRIcGb0X
	CYwJLNNu5tvOEHAZNTEc3K9EE7Wc5hB4h7yiWRxLt++roT2M/DwpPbySiYZWJyVLo8W58/3yP3l
	w3CEOWxqcJ5x9S/6J2VrkXGJCwGGx58QPHlc661jOCaeja6QVH7OyT+sRB0fO0Y3QgoxsPGud7P
	vHTQBC6RuB0kGL/9tH7LDEklFQGc3p80okPt6CIhik/7oBFz3oknKYHecYWX7DOY57FrbUy/XVF
	ST3m9ZDcmFCi9RaQfDDj+r44nWySL7fB2hfZemEph5sG89v7p3GddGlblitLPSBpouAeOtzgEyq
	S1CBXiNDQEguI7U7Y8IV2X+BlGy6UgLLPorO5bMuv43ZcQfkBgBoUZH5+xVwFaY51HyVDYAP1hT
	+LpoloBO5IUhySTWfnX6JDezSU1WrQDphnbCppVWPthLYJdsuDW8AV1rLW+6+BkgUCsBvHtptBh
	We78tQtCmJPkeqNT3J96EcSA+5Ist7jcyUrZK6+j5mRflk4gc7Fs6Wfh70+sq3i/Kdyap4oygwP
	MXFVDR8Ss5fx40z/hXAJkLdhmbDcfuknzs5X+/z0LcytucZlFeeOOLeq2u43ecE3zUvXeksJHX7
	9qB4=
X-Received: by 2002:a05:7300:828a:b0:36d:cd5d:d809 with SMTP id 5a478bee46e88-389f47d1e9bmr2180342eec.1.1797070335631;
        Sat, 12 Dec 2026 02:12:15 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76dcca8sm5482714eec.20.2026.12.12.02.12.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:12:15 -0800 (PST)
From: Jiwoo Kim <arpe1618@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Anna Maniscalco <anna.maniscalco2000@gmail.com>,
	Julius Bairaktaris <julius@bairaktaris.de>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v8 3/5] drm/msm: Reject VM_BIND maps of _NO_SHARE objects of other VMs early
Date: Sat, 12 Dec 2026 19:11:50 +0900
Message-ID: <20261212101152.1472-4-arpe1618@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212101152.1472-1-arpe1618@gmail.com>
References: <20261212101152.1472-1-arpe1618@gmail.com>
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
---
New in v8, for the first issue in Sashiko's review of v7 patch 3.

msm_gem_vma_new() keeps its GEM_WARN_ON(), which no VM_BIND map should
reach anymore. Outside of VM_BIND, get_and_pin_iova_range_locked()
rejects _NO_SHARE objects altogether.

With this, msm_ioctl_vm_bind() only fails after vm_bind_job_prepare()
has queued unmaps when a memory allocation fails: in msm_gem_vma_new(),
drm_gpuvm_bo_obtain_locked(), vm_op_enqueue() or sync_file_create().

 drivers/gpu/drm/msm/msm_gem_vma.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index 27aaabf8bb83..10464b01a37e 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -1227,6 +1227,18 @@ vm_bind_job_lookup_ops(struct msm_vm_bind_job *job, struct drm_msm_vm_bind *args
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
+			ret = UERR(EINVAL, dev, "_NO_SHARE handle %u of another VM at index %u\n",
+				   op->handle, i);
+			goto out_unlock;
+		}
 	}
 
 	*nr_bos = cnt;
-- 
2.43.0

