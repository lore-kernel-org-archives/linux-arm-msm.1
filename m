Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.249
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798625850;
	b=YrvHnmpp5+9eNRm0PVa320/OUF/2rfo1Ybi9zHRvKKoYVjKmmTsMDsOjcQbbY0klxm9e
	 AoBV7EeSrupweYvIfvJ4rMyO4nQLOLUt5dXfb4hzVYbdgh1gUfsXCl/1rSIC4mV09etRx
	 vuuxR2nbYyBQ4T73pu/UnUEYi9J8e1CLkXhBbG2Fha+/GlnnkxcrV3YTCjCQ+6KB/gD6R
	 1FpVoK1Oh8J99whQbzyAURj3zXtBnqj+8xxou20wT5ZlGtCEOGGuiegKhLjZh3H0M8Lt2
	 5M2p1m8a/fvYOh/N2qwuxnWitJkigGy3IsC7GyPZHx9CXKUBRNsklQeHT8LE7KYzyiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625850;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-USESPAMBG:From:To:Cc:Subject:Date:
	 X-OQ-MSGID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=OhrJSKDvr4tzggPgIQOKZ90TBJKAnjfV/Akm1QaCIGM=;
	b=mpb/K4fG/fF6D4zYASB4P2esjfPtI59NUxS+ik8MBcNFm4+eSXTfzZ8/Wv0bNfdK35NZ
	 kTnbjGWClMxYy0qqlbJIP9dXjpoevPommG33hhF5+MJIW4lenicRKsWdeqgH7Wf3798ve
	 e3I1/okP2CQj3eLoFOa354Utx5xXiU7a5uqB1X9XUCFBF3OIeAbbicaUdY3zJUAcdqSJK
	 4ojcmEdui7sYLCoXRlw7zS9bFe/pPFRnvRrB3pSPxUy7cGBjDBEbpHO9RJCDh8xFKsih6
	 o9sFhAzcC37pgePFHZN4xNq8gh2aLl2f0oG7Jnzx3iGZMJESCHoKH/zjyDwFtqd61Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=lPGPfo9Y;
	arc=none smtp.remote-ip=203.205.221.249
Received: from out203-205-221-249.mail.qq.com (out203-205-221-249.mail.qq.com [203.205.221.249])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63A7A606A335
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 10:17:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63A7A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=lPGPfo9Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798625841; bh=OhrJSKDvr4tzggPgIQOKZ90TBJKAnjfV/Akm1QaCIGM=;
	h=From:To:Cc:Subject:Date;
	b=lPGPfo9Y9EnZpEc1ntcGb2OPS0gdFOQLKgbnJAZ0lizeT1XaUEe0CkpglqODV2cS4
	 hUf6UuhwuPXlMRjqYDWZXh2dIrZCg16PTcNjR7WERrU8kXluY1XPgaNdy3+2tsYU4n
	 +6SsJAODeHZnyqjYFHqzEELErLSxwSO8VgX+9iI8=
Received: from asop.lan ([240e:383:7e52:e920::29b])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id 40A00609; Wed, 30 Dec 2026 18:16:10 +0800
X-QQ-mid: xmsmtpt1798625770t7sg5wo8k
Message-ID: <tencent_05D26A6B6EA666C612E56CD92A024ABCFD05@qq.com>
X-QQ-XMAILINFO: MllZffuBkEb5IvKQrojCDl/MM5S9WkLQ86I9GdRbnykJg2/fThaQojDhnwRLNm
	 r4wLS1XiMYz3WzPt57Y/YD4Q82Q/Jni6k2iJJdevA18qlgtapsoE/aRpNjVr8N4ozFcSxqy/hqch
	 7d/l6y4O8At9iyY62zqBBTBa8rmlzK1paMJVIWlrUUaK1OMna8IYW3F+dgUP86x1PazldxOB/a/b
	 Yul7IZAC4dru8jq/V8bxnyJM232yvbhIAYlgbZa2baTTOCTm4AUsHAGj3VAeJA6lWU8a49T6U45d
	 oT2hkuqZiJBTMjzv9HcjB4yLwvYsR1UHKcMfDuoAybyAmZp0TJKPCPaES4EFICSE0QL4DKyRjgZt
	 rAth++11lJoJLgvKW996VdvhOojoXynvDiEi69PsfqCu7KbAXstiSeGdyoSp+rLsMfmJ2u9Il5Fm
	 XdmoPpUcAkWUyeYdJbjgdDqpNpHk4Z7WDHNqEtz1zqWEe5THhwZJuFV1oQAXWShqa+T6RXSwEOaY
	 ViMGjlNFB33XtHKCdTEkd/s4z7fSWaYgTRsO4Obfhy0hSwzgnc+dH+DvbuA5EM+AH9ARZbMSfK1r
	 MVa4d5mnxR7Cbq2W91nKatyeQnRqGfC93l5DCDknC48N3HmjU7uXcPU1cX9GF/T/FmYnYwo17bbn
	 bHbboJ8qs1vv0ZJSZvqcG+dWk2Sx8FduLGNrqmTvciAE08eSGS6Y0xNKmw4niKgCLUJVl1xR7LcN
	 NUzTQ0itdDT1i9Nv8rJlPK8jzAr0sdCGShJmP5rbfQVVXGoST3GiWUrWOP+t0JJwmlst1Rhp12Dy
	 AHG9sZZbxFEzbojB3Zdl6VKPbw0cgff35PBCCE7vmt8AFl988Ia5+5srTysdN0sCwZgGiDG3jFoC
	 +rG3zNdaCL+u8y30NiZJehUdtcCi/ZgEQ2ENd8NwKXmdGOQ7IS65h08puzhFu41vF+vC6ly8dhbM
	 OhEZZmBjyQQeqVOHLKaUKmNuLCkMmUdLCcpEp0dsGOUaFpkrGZYy6jmwx8BQiFU7my4JhgL5Z40V
	 m16qHeEBJSwkESTvtY/Lw7DTGV+Zpi3Yg5RNknwZYPNDUrmDzo+PkK33ddSsx7TZBL5sHUDIY3oK
	 cl7cPGIXB+enOXHUr/5rUJtRWvdF9VrB+oRgs0GPEgKNoalb8vgPxd55bxGkpPYvEFRSUgXIqWaP
	 MEiA4=
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-USESPAMBG: true
From: Zhenghong Liu <2393963330@qq.com>
To: robin.clark@oss.qualcomm.com,
	lumag@kernel.org
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] drm/msm: Honor the caller's time namespace for absolute timeouts
Date: Wed, 30 Dec 2026 18:16:06 +0800
X-OQ-MSGID: <20261230101607.465479-1-2393963330@qq.com>
X-Mailer: git-send-email 2.47.3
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

MSM_WAIT_FENCE and MSM_GEM_CPU_PREP take absolute CLOCK_MONOTONIC
deadlines. Userspace reads this clock with the time namespace offset
applied, but timeout_to_jiffies() compares the supplied deadline
directly with the host clock returned by ktime_get().

For example, with an unsignaled fence and a deadline 100 ms in the
future, a -1 s offset makes WAIT_FENCE time out immediately and
GEM_CPU_PREP return -EBUSY. A +1 s offset extends both waits to
about 1.1 s.

Convert the deadline to host time with timens_ktime_to_host() in
to_ktime(), which both ioctls share. The helper returns the original
deadline in the initial time namespace and when CONFIG_TIME_NS is
disabled.

Fixes: 5a590f35add9 ("posix-clocks: Wire up clock_gettime() with timens offsets")
Signed-off-by: Zhenghong Liu <2393963330@qq.com>
---

Notes:
    Built the arm64 msm-next driver objects with CONFIG_TIME_NS both
    on and off, and the MSM module for an arm64 6.18.67 kernel.
    
    An external test module ran the two wait functions with software
    fences under arm64 QEMU on 6.18.67. With a 100 ms deadline and a
    -1 s offset, both waits returned within 2 ms before the fix.
    With a +1 s offset they took 1.10-1.15 s. With the fix both timed
    out in 102-107 ms for either offset. Zero-offset, polling, NOSYNC,
    BOOST and signaled or retired fence checks also passed.
    
    These tests did not exercise the ioctls on Adreno hardware or
    inject signals. The standalone ioctl reproducer needs CONFIG_SW_SYNC,
    which was disabled in the test kernel.
    
    An LLM generated the patch and the test harness. It also helped
    diagnose the clock mismatch, run the tests, analyze the results,
    and draft this message.

 drivers/gpu/drm/msm/msm_drv.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.c
index 42cf102e9fd5b4124663de929d4a56a03cf9b174..1f0db9ac2b73003777a10d0cd6ba166e88c4d5cb 100644
--- a/drivers/gpu/drm/msm/msm_drv.c
+++ b/drivers/gpu/drm/msm/msm_drv.c
@@ -10,6 +10,7 @@
 #include <linux/fault-inject.h>
 #include <linux/debugfs.h>
 #include <linux/of_address.h>
+#include <linux/time_namespace.h>
 #include <linux/uaccess.h>
 
 #include <drm/drm_drv.h>
@@ -468,7 +469,9 @@ static int msm_ioctl_gem_new(struct drm_device *dev, void *data,
 
 static inline ktime_t to_ktime(struct drm_msm_timespec timeout)
 {
-	return ktime_set(timeout.tv_sec, timeout.tv_nsec);
+	ktime_t deadline = ktime_set(timeout.tv_sec, timeout.tv_nsec);
+
+	return timens_ktime_to_host(CLOCK_MONOTONIC, deadline);
 }
 
 static int msm_ioctl_gem_cpu_prep(struct drm_device *dev, void *data,

base-commit: b1aa8624ea18f29fee8ce2f343071d7f7563c54f

