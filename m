Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829952;
	b=1Ds8jLdACjdwahRvYnRpRE1OBBD6Er2qA33/uQwfW5le9gzVqTf0lKExCOxRjs+/rL1T
	 BY4BmCxtijgB2Pq4k+gAXO6sG16zlQS2OqTU4P7dFnljZ2FmGo1TI0oDC6PB9Ds2vR2JX
	 wekeMqg8656oUFBGcNVV1nH1IxOxbb17E+hvVRcerDVOPGx9Zfk2rVtUr3W24FsDDlrHM
	 OCmQMjkxYl2se3MJDRZwgDQ237Q/YWA23mIYEKygTxxTLskodfYEDsyaPsKHDwiw5q5uE
	 tkBvjULQmjFZ2lbC4V27uzF12vuYm9GKV/R+3lJzHSjnMblv/JwZfgeqxVx2Iq2P/1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829952;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=FDcrNzciwnA9TjpGJSFQ7k8xB0L4x/q/EqSxKEn5mSs=;
	b=CpAW5pvjOaGbCoRuTSAeQrnArrem746R8fwxCvPG5JTo8WVlQKvF2IQyHRbBdRRE+3rt
	 r2/hFkXaVYaq4gkTyZOJsfYglvdu9PkdXJ3m5AXouHOUN0POa8VWK/k93ROwgo3IZ6m/Z
	 nUJCdzlUlxU9ockyjIWWWFme5XTveM+Ypp/mH/ZuZBQO4xIXtIYVMGUQDdoSpvUUQ+kbs
	 20nh1bL1YsSEKjZe4CMYf41A1hd9tBNXV8dLqVJ92KOh0j+yvTFRK/CBizS/z5W86+Sx8
	 PgGKYWBD8y4l4pdMQhXZmdTUUxAcDCiV487O9utkC+HyxriN/nkQ/2EWYJoEMRquhrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF64606A31A
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 05:12:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBF64606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowAAHLUYmtShr6Z6BAA--.2313S10;
	Mon, 21 Dec 2026 13:12:27 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Rob Clark <robin.clark@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-arm-msm@vger.kernel.org
Subject: [PATCH] drm/msm/adreno: replace smp_mb__{before,after}_atomic() with
 smp_mb() in set_preempt_state()
Date: Mon, 21 Dec 2026 05:12:06 -0000
Message-ID: <179782992658.3852368.11965616434980953511@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:zQCowAAHLUYmtShr6Z6BAA--.2313S10
X-Coremail-Antispam: 1UD129KBjvJXoW7WF4UGrWUJr1UJw47KFW3Jrb_yoW8tr4UpF
	4kGrW0yws7Aay3twn3J3WrZa43Xa15taykW348WFn8W3W3Kry5KF1UZ3y7Jr98WFnFvr4S
	v3WkGw4UGF95ArJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPCb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vE
	x4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52
	x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWU
	AwAv7VC2z280aVAFwI0_Cr0_Gr1UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrw
	CY02Avz4vE14v_GrWl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2Iq
	xVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r
	126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Ar0_tr1lIxAIcVC0I7IYx2IY
	6xkF7I0E14v26r4UJVWxJr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2js
	IE14v26F4j6r4UJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI
	43ZEXa7IU5-vKUUUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Replace `smp_mb__before_atomic()` and `smp_mb__after_atomic()` around `atomic_set(&gpu->preempt_state, new)` with `smp_mb()` in both `a5xx_preempt.c` and `a6xx_preempt.h`.

Affected Location:
- Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
- File: `drivers/gpu/drm/msm/adreno/a5xx_preempt.c:33`

```c
{
	/*
	 * preempt_state may be read by other cores trying to trigger a
	 * preemption or in the interrupt handler so barriers are needed
	 * before...
	 */
	smp_mb__before_atomic();
	atomic_set(&gpu->preempt_state, new);
	/* ... and after*/
	smp_mb__after_atomic();
}

/* Write the most recent wptr for the given ring into the hardware */
```

Analysis:
LKMM combinator misbinding in `drivers/gpu/drm/msm/adreno/{a5xx_preempt.c,a6xx_preempt.h}` (`set_preempt_state` wraps `atomic_set` with `smp_mb__{before,after}_atomic()`).

Verification:
Verified directly against the target source tree; full project build and hardware test were not executed in this environment.

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/drivers/gpu/drm/msm/adreno/a5xx_preempt.c b/drivers/gpu/drm/msm/adreno/a5xx_preempt.c
--- a/drivers/gpu/drm/msm/adreno/a5xx_preempt.c
+++ b/drivers/gpu/drm/msm/adreno/a5xx_preempt.c
@@ -30,10 +30,10 @@
 	 * preemption or in the interrupt handler so barriers are needed
 	 * before...
 	 */
-	smp_mb__before_atomic();
+	smp_mb();
 	atomic_set(&gpu->preempt_state, new);
 	/* ... and after*/
-	smp_mb__after_atomic();
+	smp_mb();
 }
 
 /* Write the most recent wptr for the given ring into the hardware */
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_preempt.h b/drivers/gpu/drm/msm/adreno/a6xx_preempt.h
--- a/drivers/gpu/drm/msm/adreno/a6xx_preempt.h
+++ b/drivers/gpu/drm/msm/adreno/a6xx_preempt.h
@@ -29,10 +29,10 @@
 	 * preemption or in the interrupt handler so barriers are needed
 	 * before...
 	 */
-	smp_mb__before_atomic();
+	smp_mb();
 	atomic_set(&gpu->preempt_state, new);
 	/* ... and after */
-	smp_mb__after_atomic();
+	smp_mb();
 }
 
 /* Write the most recent wptr for the given ring into the hardware */

