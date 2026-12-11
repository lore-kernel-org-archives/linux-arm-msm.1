Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981389;
	b=NG1X2udjUPB9Hy43xMOasZZddaf6Y1ajXlzOp+SbWlDsKBPLGMxhDNBXF93Kj/tFx0/I
	 5gNfOEkM1MErDrsozdVGr90nzwwR/N5kTfvHI40+9IMWcaSQivJQgQNzvaCPwT46mwRKN
	 uBO2e3OBndQKUWlvBxXfPJRJYRjPuH5m5bauRBI3RVUslmwGuaYZ4ZPPu3qDVxsb1GnsG
	 bTtsqQLa8lE/e9C5OFk8N+ssEgtC+UtetB/RJRmAfhrgIYtQDcII2WG0XLcKEpe2WJski
	 +DA1kTf9CPlDX8zbpJSEgW1LtKsVIb9QgC+Uzx2Au8csO/ipgkmd2mAOB2s9ib9s/Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tCk47kcgMGYuoKTko0aSB21jHJAjwTwS+g//5gH/S2c=;
	b=ulveHfD/NsSiBQNcvXQt1a0RluNVGHy/Kbh5L4wDuE4ACeKuuV0D6NeMpkXCnSkHhXsb
	 8g6/o+4HgyXBEZ9KCdL91qyMety8/joC3kWfVIpedChhW1EY2bdKHRUNBf6YxNBzfRRjj
	 rKvW7+icU3HIn+sSxSjZ2kVHAfOeqOieKrMM2zBw+yFwOk25DHj8F9xp2VEk+BrnvFzrG
	 zBa0mtx4v5fLr2MGTVeg4U9Cr8OrlroWO8oyjoo8Ifl8CiAYXSd5+qpMK2XWxrQMF2TDz
	 XPQf6M2REfPsP2DQRLIRJrrKPGW2iaq6YS1QKmjK6aBIgIEZkVmcax6TmfrYanGAsHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PyYXmBqn;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49B2F606A325
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:29:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49B2F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PyYXmBqn
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b3ae17c535so42251c88.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 01:29:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796981388; x=1797586188; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tCk47kcgMGYuoKTko0aSB21jHJAjwTwS+g//5gH/S2c=;
        b=PyYXmBqnLjC614cRSzmGHPpV1tt5JsGs/ja/b1iHmDzxxoOY8T6s4rhPPiPJqq4oUK
         2KWCnJ22o4ktzikTQONpdGCGTtwZw12b0hID8UxBpcGXv4NdXFCY3g7bDzDGjgHevcBr
         6/NFph28qhdBhvTDyp07lxR0RX9kLa8oQoEtOTGE1uZh2Ed9gOirmnoxgdrw7bZXRwlf
         fapfXoXsZjnB03GLNbLyeL+MHcVoIYrQ8Vz7dgSnsqc+6IahbO79kJj5A+jAs5RY5Bav
         OLMMnYgxCcXPbzxrX8IMuRafCe73EhF8Lxw1rSmY7gaHzE9qWg96yS27HH5SeAZaxBm0
         6Dqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981388; x=1797586188;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tCk47kcgMGYuoKTko0aSB21jHJAjwTwS+g//5gH/S2c=;
        b=dCjeSYsn2otOVO25sRQDkJ/qtrIvrLfPXexMIBYPzen78t1bUXG54Nq0/oz1GIW4+U
         +PQYIGwg+O15L77cCzBqno9pXU6s6YJAzlCIJsT95s7AQ7MPVQxyyOGOnXvgJci550M5
         KeUQGIy43bqteosML5FeSlYRAnj3+iRlwJxB+GP4K8UvPa7jfPG/MhPXqNjwBE2lpOTO
         4avrtaCN2vvIhKCwxmJ+CAIy8URwhL9NLLDzX3k6myNCENESYXXMQdv12JEYZEWtwYa+
         OmN11JysO/1JUDPtHQYOquBsw+uKhXzpZ160twQWXW8qH3ei8c61DKYoaGTkSdX3WogN
         YBww==
X-Forwarded-Encrypted: i=1; AL+hErESoPmYylcylp8AwBuSggKsoxjzKv4jTW2vJKRaF5bGXUBYiq3JaaNftx7KecGI0CW5csn+jhGDDbpGAt6X@vger.kernel.org
X-Gm-Message-State: AB4q+uGaghWeCa3tVJbKEwGZJax2O7YhFfaThCWUaKRtve63Ww2sA/la
	nG6K739meby0VcGcHg59BaeR7vIaQTIp0IMJOc/zlB9Fgk52W9+8H1Wr
X-Gm-Gg: AZFdTZf7isgl5myGn/k9nIIcdb0FTuaHClrbwsczcg5osHY0VjNWd7sirjr/U+TySfv
	FfIF505KnZXXQiani/Pjm1cIbCo9wKHr3cBZ8O9jPeYtfJMp/UKxsv3lzOs3zlCXSpA8H3MTx8m
	kX6VJuntch5WiwCUnCyhBFl0H4CNpF0szNeQgIh9HpRF+n96cHddPWp8NqStOhX1BCH8gdkvTMc
	ZJvvgcKvNT/flTmwVd/xMj4Sa/zj2kpWEg6qvmd4++7kglI8h/8zRLnYKyJcA9Q8TaeiUs6mbJu
	Fo/+O+Edib0wGSJMmuN/U7itiqADlKooPHtf/dRckVZYIduFgvsh78/WCqQzXNQNGjAlm7UA4on
	G8miVyJRoqxQfbH5PHN14hRCXo7+RCsW9mA4z8ruofvDSr+Je2+tZfMedjSiIzSl8LG9ciDRxbZ
	8L2L/B2LdnsZEQBrltYwb+vKRQ58dWesNhXOHInjasTQyOm53cG+LKtfDa6jYxMKoiboRWYaJfE
	UitMXZYyyROhVg+2s28LCcCVdfLnhxbM0i1Ssj+F0fa1egi/Vttum0ZB8YBG1ZFoKPYfmPrJrc4
	PfEFv8NOxYW3hrAWND3UT1zcw9gwPlEIHHiQKkh0UOXJtiEkAKPwHyBLG2YSuSqNxU2ljrPWW8x
	8RKUVec4juQchAKdWwn3icPBj
X-Received: by 2002:a05:7301:144c:b0:385:1a45:47b3 with SMTP id 5a478bee46e88-389e35d0af1mr2614514eec.1.1796981388259;
        Fri, 11 Dec 2026 01:29:48 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e773cf81sm3862109eec.7.2026.12.11.01.29.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:29:47 -0800 (PST)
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
Subject: [PATCH v5 0/3] drm/msm: Fix VM_BIND job, queue and entity lifetimes
Date: Fri, 11 Dec 2026 18:29:36 +0900
Message-ID: <20261211092939.789-1-arpe1618@gmail.com>
X-Mailer: git-send-email 2.43.0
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

These fix what happens to VM_BIND jobs, queues and entities when the
file or a VM_BIND queue is closed while jobs are still pending, and
make the VM unusable when a VM_BIND unmap finds part of its range not
mapped, e.g. because VM_BIND jobs of different queues ran out of order.

Rob applied patches 1 and 5 of v4 to msm-next, so this is based on
msm-next and carries the remaining three.

Patch 1 handles an unmap error like a failed map, and checks and sets
vm->unusable under mmu_lock, so that the maps of all the jobs that run
after the VM was marked unusable are skipped. Patch 2 makes a VM_BIND
job that the scheduler kills before it runs apply its queued unmaps
before it drops its references to the unmapped objects, release its BO
pins, and mark the VM unusable. Patch 3 destroys the VM_BIND entity
when its queue is closed, instead of on the final put, which can come
after the VM's scheduler has been torn down.

Changes in v5:
- Rebased on msm-next, which has v4 patches 1 and 5.
- Patch 1 (v4 patch 2) reworked as Rob suggested [1]: the tracking of
  whether the map that an unmap undoes has been applied is gone. An
  unmap error now marks the VM unusable, and vm->unusable is checked
  and set under mmu_lock, also in msm_gem_vm_unusable(), which Sashiko
  pointed out in its review of v4 [2]. The ioctl error path is left as
  it is in msm-next.
- Patch 2 (v4 patch 3): rebased on patch 1.
- Patch 3 (v4 patch 4): unchanged.

Not addressed here, and older than this series:
- With three queues, an unmap can run while its range still holds the
  pages of an older mapping whose own unmap is queued on the third
  queue. For example, with R mapped by V0: J1 on queue 1 unmaps V0 and
  waits for a fence, J2 on queue 2 then maps V2 at R, and J3 on queue 3
  unmaps V2. If J3, J2 and J1 run in that order, J3 removes the pages
  of V0 and J2 maps those of V2, both without error, so the pages of V2
  stay mapped with no VMA until J1 runs, and nothing keeps them busy
  after J2 has run. v4 caught this by tracking whether a map had been
  applied. Attaching the job fence to the VMA, as Rob mentioned, would
  let J3 catch it. I can send that as a follow-up if you want it
  covered.
- From Sashiko's review of v4 [2]: when msm_ioctl_vm_bind() fails after
  queuing an unmap, the job is freed without applying it while its VMA
  is already closed, and nothing keeps the object busy, so the shrinker
  can free the pages while they are still mapped. When it fails after
  changing job->vm with nothing queued, e.g. when vm_op_enqueue() fails
  for the first op, the VM stays usable. v4 marked the VM unusable when
  the ioctl failed after queuing updates; that went with the tracking.
- A signal during the throttle wait in vm_bind_prealloc_count() makes
  it return before job->prealloc.count is added to
  prealloc_throttle.in_flight, but freeing the job still subtracts it.
I can follow up on these separately.

[1] https://lore.kernel.org/r/CACSVV02UtgTT_rySN+pHMF9-U_d2cgD6q-WkUxxGsLJBkwkmNA@mail.gmail.com
[2] https://lore.kernel.org/r/sashiko-outbox-219981@kernel.org

Changes in v4:
- New patch 1, as Rob suggested: VM_BIND jobs add their fences to
  vm->last_fence, keeping the previous fence if the merge fails. Patch
  4 is still needed for killed jobs, which the scheduler frees only
  after it has signalled their fences.
- New patch 2, for the ordering problem across VM_BIND queues that
  Sashiko found in v3 patch 2, and that v3 patch 1 also made reachable
  through killed jobs. Unmap errors are now handled like map errors, as
  Rob suggested, and so is an unmap that comes before the map it undoes.
  A job that fails in the ioctl after updating the VMAs now marks the
  VM unusable as well.
- Patch 3 (v3 patch 1): uses the checks of patch 2, and describes the
  window that Sashiko pointed out in v3, where a job that waits for a
  killed job applies its updates before the killed job's unmaps.
- Patch 4 (v3 patch 2): changelog updated for patch 1, and a second
  Fixes tag, for the commit that added VM_BIND jobs.

Changes in v3:
- Patch 1: only apply the queued ops of a job that the scheduler frees
  after killing it, once its dependencies and the previous job of its
  entity are done. The error path of msm_ioctl_vm_bind() frees the job
  right away, so v2 could apply its unmaps too early and out of order
  (Sashiko). That path is left as it is in mainline, and the title now
  says which jobs the patch is about.
- Patch 3: rebased on patch 1, title adjusted.

Changes in v2:
- New patch 1, for an issue that Sashiko reported on v1 patch 1, which
  that patch makes easier to hit.
- Patch 2: changelog refers to patch 1.

v4: https://lore.kernel.org/r/20261118020716.1698-1-arpe1618@gmail.com
v3: https://lore.kernel.org/r/20261114141851.134290-1-arpe1618@gmail.com
v2: https://lore.kernel.org/r/20261114081902.1669-1-arpe1618@gmail.com
v1: https://lore.kernel.org/r/20261114062541.2001-1-arpe1618@gmail.com

Jiwoo Kim (3):
  drm/msm: Mark the VM unusable on VM_BIND unmap errors
  drm/msm: Release the pins and ops of a killed VM_BIND job
  drm/msm: Destroy the VM_BIND entity when its queue is closed

 drivers/gpu/drm/msm/msm_gem_vma.c     | 146 ++++++++++++++++++++++----
 drivers/gpu/drm/msm/msm_gpu.h         |   6 ++
 drivers/gpu/drm/msm/msm_submitqueue.c |  50 ++++++---
 3 files changed, 165 insertions(+), 37 deletions(-)


base-commit: b1aa8624ea18f29fee8ce2f343071d7f7563c54f
-- 
2.43.0

