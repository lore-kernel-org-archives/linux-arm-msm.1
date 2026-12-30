Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798605651;
	b=qCEmTLw8BF8TUXemnvApyb1LGDBcBFLP1Yr9K4R1jMecBJRIfImfzZN7GckLOokCzSjX
	 128R7AGsntza+zoaWuIbcPn4qJY9esscqTeNXDOrvyAvbkT5f4IIf9G7gl6HrAfzaHfS0
	 zIKvC07ElyKM3ztCrJ+q5QMC864VPjCaMqvqA3G0E14hecJ1w9XAfdvbBzd4vEd60WrG1
	 7SYxX3ECFJJyGOTJwhKBj+UVUJURe3VbYHjA8VBkfqK+T4fj5jeZCrQzwx8svwuL1KZZq
	 I/oasDzYL3XuR+pcQ0gF/kCI/HZsaHnLLWUNbDjaR5h6tICDfGSCraGgJy+bqe2i00w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798605651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V5KdwDfIju4hLZFgCvzwJC/geb10sGvbNoYjYpt6zk8=;
	b=ERmawYTvf8ZhkbUwl1rkEaZPhKCXOTtrhm8cHWTGZsIN2hGV8YeUJd3BDc5D1Vn54CQu
	 auHtRu6VL37mQMcgs3qUiGz2EcNXJGxJglLemm8KxNmZLN7ampkUh++vEp4o2a38RVTDx
	 HU+jP3J39TS+Y7hfcsvmSlG4rnWMbXoIlRHdFdfSwAQavUJx7LCvGtMEenUAq2n0rtVuz
	 4kjM145JIs8DNfaUvJ83g1M8IWFqSfr/f/F0sJZNkApiiYX3kYCK7w16eckqgmZyJGE3P
	 p96fi4Mt0dctHJv7p+zMbLca60fz8Gr5dj7Kvj3rsCDlSzL8ZNHrOUNVOtClIegUy0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a+fku8Zw;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D4AE606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 04:40:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D4AE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a+fku8Zw
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8f2384e6587so2646778b3a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 20:40:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798605650; x=1799210450; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=V5KdwDfIju4hLZFgCvzwJC/geb10sGvbNoYjYpt6zk8=;
        b=a+fku8Zw1dXcnNBzLonUEyqst55qMqdGQQzMHYbEUVqqPCgBRd5CBH4LMiKET1E3Vg
         YO7/9d0S6QypWQX3003n4BrqBpAs/vGe/qcQ4o5oQ2SVPbPB2P3lK1KIc3lRVGhgbtKn
         pOF09SxIJrkEuA4BEMeqxjDiewEeDLwDcL6ScfOD5E/vZGohbuJFsRrV2snV5TJ0LlqK
         KVqetAMCyuBWD+PWCvzdi1soiHK+dseczvTTVnqAFTAf0DEsfVyKjyXGYKnPBi9r1w+c
         ObNYACyr6cGCDRC4peemdNIxWJ0xLFQOCpCqv3r0DcfaHNsNf4+B8YBkei1Uh27R5sui
         qhaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798605650; x=1799210450;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V5KdwDfIju4hLZFgCvzwJC/geb10sGvbNoYjYpt6zk8=;
        b=sFa8/KAOK80K72D1GbtqHkKpvo/fP4euUrVu+7w+32Ijp8M666k6U4wNiEAsmvOR6w
         Nyk0KVj+qIAcPbo9UFnmOmllVCjkfhg0oDIJL4SVg8CTOxIqqxtGGPlVtm3fAqr3jC6c
         XvvUXNhtYvmL11YYrAVphedNFhFawrL24Y4DviXlDmYceMQMC0ni1JJgzvY60EFfwoD+
         fNBABsHYo/cTPwN5FPdDywMe7eShe3vs1vubVmmDKoxSzQ5bpkk6JCsmlpaWPmt97XQH
         zMwWmMcwBq07FtFWhTTG6Mbjc/oIAHSOZNwcdQqHYJxYQ0+BrJ2h3gVIxdVxKrGOLaYM
         5Urg==
X-Forwarded-Encrypted: i=1; AL+hErHAISPgViBhN0K5LzXkx0cKjTTIxkob5k11NM7NwUZbAiQkpfFq9JXM8v+nd84e/yIXhO3KC4qWAFI8a2b3@vger.kernel.org
X-Gm-Message-State: AB4q+uE7ET5VX7nbwpqLzXA9ZouISqBSc1GHAJkzTY8izaxkBknzMNIt
	omTQDd4sb13HLEqJderQKvHEEAV2sit01J3Ao0fWXr+3cX94k6yQJ/Ph
X-Gm-Gg: AZFdTZdUYde6SSJTcMWssk02WIKB7xQdeBtY611zRO73KV64QeY+S4nIkJIge5GjR/a
	4chKpceilzfgAbXbxm1O/iYbvmFH9/wmSV4Fj+fLBEyyCF7mm3HYASi4BK9R6Y/0sXwKguqBKPC
	o9FCjJ0EKTIInhKvJyzVEgPttACeTUtiQP+Bgd3hafyb8owJrKQgxb1FGY12E2EbMb9iXcssBA1
	ZUt52QKr6GpIDganD+SZSe5tteNBbjXfPcGwTzv3fcL3MQVh3BJhcShvVddllJkLGKZ4Con7K6N
	fgbiNOZvhv34BgmdQHD3NmXo37Xz/hhIghW3U56UcxOdYeh1+f8Pp0kvhzqzkhNQPBJnM3fMFSV
	kx6xO9VjxqK7vuC7GyC6rUjZMXj75jeKDRr4qYcq4FxMc5qutqntHn8qCxtVOwoYqME7ajcOfxs
	1MvSqMu9cVw6RhKdBOjkKtl0dPxne5l3mXIG4D1O/UJiFbIPbnLBLYSYzYxLThEGrmUnt3tJ/18
	PGf669Wi73eRrkw8fNVZiMx7RF1QyqAgvBQPoOgs8gpaGS6SP8qm8jbgtn2gNx0gVRZtlmghBNt
	c3zaH5WmJOEQsp0TeFu22Zo0xrOvi8pSBjrwXUyxFtqfZCMQ5d5Opis=
X-Received: by 2002:a05:6a00:1704:b0:8e4:dc51:fbe6 with SMTP id d2e1a72fcca58-8f274e081f5mr18974839b3a.37.1798605650500;
        Tue, 29 Dec 2026 20:40:50 -0800 (PST)
Received: from cqian-s3.. ([175.159.214.250])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246287a43sm24092666b3a.43.2026.12.29.20.40.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 20:40:50 -0800 (PST)
From: Ginger Li <ginger.jzllee@gmail.com>
To: Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: Carl Vanderlip <carl.vanderlip@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org
Subject: [PATCH] accel/qaic: Read usr->qddev inside the SRCU section
Date: Wed, 30 Dec 2026 12:40:45 +0800
Message-Id: <20261230044045.444714-1-ginger.jzllee@gmail.com>
X-Mailer: git-send-email 2.34.1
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

qaic_destroy_drm_device() sets usr->qddev to NULL and calls
synchronize_srcu(), so that no user still works with the device when it is
freed. qaic_postclose() reads the pointer before it enters the SRCU read
section, so that synchronize_srcu() does not wait for it:

  CPU0 qaic_postclose()             CPU1 qaic_destroy_drm_device()
  qddev = usr->qddev
                                    usr->qddev = NULL
                                    synchronize_srcu(&usr->qddev_lock)
                                    <the read-section is not started yet>
  srcu_read_lock(&usr->qddev_lock)
  qdev = qddev->qdev
  <null pointer dereference>

Enter the SRCU read section first so that the reads of usr->qddev are
consistent throughout the srcu read section.

Found by an experimental static analyzer for concurrency bugs. The patch
is manually written, with partial textual assistance from Claude. The
bug was examined through source-code inspection.

Fixes: c501ca23a6a3 ("accel/qaic: Add uapi and core driver file")
Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>
---
 drivers/accel/qaic/qaic_drv.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/accel/qaic/qaic_drv.c b/drivers/accel/qaic/qaic_drv.c
--- a/drivers/accel/qaic/qaic_drv.c
+++ b/drivers/accel/qaic/qaic_drv.c
@@ -209,8 +209,8 @@ static void qaic_postclose(struct drm_device *dev, struct drm_file *file)
 	int usr_rcu_id;
 	int i;

-	qddev = usr->qddev;
 	usr_rcu_id = srcu_read_lock(&usr->qddev_lock);
+	qddev = usr->qddev;
 	if (qddev) {
 		qdev = qddev->qdev;
 		qdev_rcu_id = srcu_read_lock(&qdev->dev_lock);
--
2.46.0
