Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798686941;
	b=MOwOGTTioQWrMyF51MHGH+6ZSkdsC8LsnW4DE3T8EPljJdNPXrWtwHqssd9e06OoBt8z
	 3LAXhzak9itZEzr198oUAbPQrWOjpxBZM+GtrPMXOk+g/KMQQM5NwsfSL59DRUiK9GQLT
	 979MKOlMO36tH4SXh5k16LBEGxdfFl5OLPgDriW50jscK6lFNHlyHQxj2ihq/jwNIgp7T
	 03ErTutFTNipVZNRQxlyqllLMdjo7U/F8Jo1ZbCx9+47+8IyETDYklCU/Hb/95nJgCeIG
	 2mhdFN+sg5/wcSpfkZUPrpi5hRhHQRIHRY1QUwrOvY5heznxuOU908fO52aYhiZipWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798686941;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:
	 X-CM-SenderInfo;
	bh=yquBi7WzvnfvD2AbOZowx7uoKlfuF9C8KaLKdE5JFD8=;
	b=w+JOciFMu3Y5G3REESgS+hTva6+JtDo8QZQB89Z44iBllML1wnqsrtJvL3vROe9qv3GI
	 wp1zh9ai9EVVF5zuU8tfiDjHoWt6bQWz3qsi8aC4qr7H3Gq1iPJJepy+rSyPElJKUnq0y
	 TQmx9FYl7zWv546jOvs8rsn/RQu0t8zvHOoHfqkB/xOsZghPASDgd34jT4wmcmBcZ5ejv
	 NoUJZeYjNha9Y6jEmDKIFEZtbFfdkdhKb0oTHkmb2v6KyLf5nPA1sGm3voQkH/3ISR9gq
	 pnTPLs86bhBLVUiudYOsF5m8f6EFPP/vtxKtYcT9xiWhYYGkFzA8/xUEEIdMlXMKkAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="FBUl4b/P";
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E927606A690
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 03:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E927606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FBUl4b/P
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=yquBi7WzvnfvD2AbOZowx7uoKlfuF9C8KaLKdE5JFD8=;
	b=FBUl4b/PBweBdl45s3b/QFF4JrB3Ike0l4muYETn6a/uqOdrIXmo4/K9YtCpFm
	1L0sVfjVw6dujAHUHGNjW1d8mmy9CpGGkg+5R+ajleNBIPGSKwGI/HDu7j+bLtv2
	YIr0Q5CbsrAMiYC8H7J9NwLepyWcubBFq9EBloQKE+8ac=
From: Hao Liu <15515732093@163.com>
To: Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
 Rob Herring (Arm) <robh@kernel.org>, Tomeu Vizoso <tomeu@tomeuvizoso.net>,
 Oded Gabbay <ogabbay@kernel.org>
Cc: Carl Vanderlip <carl.vanderlip@oss.qualcomm.com>,
 dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org
Subject: [PATCH 2/2] accel/ethosu: cap the number of jobs in a submit ioctl
Date: Thu, 31 Dec 2026 03:15:00 +0000
Message-ID: <419db16a-a0ab-40b0-a482-8ae0a850b2b6@163.com>
In-Reply-To: <6d55d8bf-d528-49c1-b357-2be9b204b528@163.com>
References: <6d55d8bf-d528-49c1-b357-2be9b204b528@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:PygvCgCX1pC2yDVrbx75Ow--.61192S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7tFyrAw13Ww4xtw43Gry5twb_yoW8trWfpa
	1qvFW3Gr4rAF4xKasrZwsrKF1rWa17Gr4UKFZ7W3yjv3Wagryak3ZYkry5XFyDXFWxGF17
	JFyjkas8Ga1jyw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jzdgAUUUUU=
X-CM-SenderInfo: zprvkiavxtjimztbiqqrwthudrp/xtbC5RyJgWs1yLyoWwAA3o

ethosu_ioctl_submit() takes a user-controlled job_count and uses it,
unbounded, to size a kvmalloc_objs() allocation, a copy_from_user()
of job_count * sizeof(*jobs), and the loop that creates and submits
one job per entry. kvmalloc() requests above INT_MAX bytes trigger
the allocator's WARN, so a local user with access to the accel
device can splat the kernel log at will (e.g. job_count =3D
0xffffffff); below that, a merely huge count still forces a
multi-hundred-MB allocation and copy before any job is validated.

Cap job_count at 1M, the same bound drm/syncobj applies to its user
handle arrays. That keeps the copied array at 40 MB worst case and
far above any real submission batch -- jobs run sequentially on one
NPU, so batches anywhere near the cap are not useful. Counts above
the cap are rejected with -EINVAL before any allocation.

Signed-off-by: Hao Liu <15515732093@163.com>

---
 drivers/accel/ethosu/ethosu_job.c | 11 +++++++++++
 1 file changed, 11 insertions(+), 0 deletions(-)

diff --git a/drivers/accel/ethosu/ethosu_job.c b/drivers/accel/ethosu/ethosu_=
job.c
index d656b3e..d46ab6b 100644
--- a/drivers/accel/ethosu/ethosu_job.c
+++ b/drivers/accel/ethosu/ethosu_job.c
@@ -8,6 +8,7 @@
 #include <linux/iopoll.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
+#include <linux/sizes.h>
=20
 #include <drm/drm_file.h>
 #include <drm/drm_gem.h>
@@ -20,6 +21,13 @@
 #include "ethosu_gem.h"
 #include "ethosu_job.h"
=20
+/*
+ * Upper bound on the number of jobs a single submit ioctl may carry.
+ * Matches the 1M cap drm/syncobj applies to its user handle arrays;
+ * keeps the copied job array allocation bounded.
+ */
+#define ETHOSU_MAX_JOBS_PER_SUBMIT	SZ_1M
+
 #define JOB_TIMEOUT_MS 500
=20
 static struct ethosu_job *to_ethosu_job(struct drm_sched_job *sched_job)
@@ -516,6 +524,9 @@ int ethosu_ioctl_submit(struct drm_device *dev, void *dat=
a, struct drm_file *fil
 	int ret =3D 0;
 	unsigned int i =3D 0;
=20
+	if (args->job_count > ETHOSU_MAX_JOBS_PER_SUBMIT)
+		return -EINVAL;
+
 	struct drm_ethosu_job __free(kvfree) *jobs =3D
 		kvmalloc_objs(*jobs, args->job_count);
 	if (!jobs)
--=20
2.47.0

