Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.43.8.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731256;
	b=Z2Tqb7LREqvA4/WsARQ9k9zD8JpjuGrySEZwFdrogVPHJ6FUhw6dTqTTLaue3G4zxSE/
	 eT2l5LKE/0IGNpMmIoQIWQdtFsCbXacGT6UsnUegc+1/B9iKfoSwvkK3VI0gggeL8sX7I
	 gg44ggmqZG0Akg4xpjugEDeyHH4GgBHiuWlINd/Gmps2M651skytd0s8DCO4am+r052n2
	 WoyEPYn2KHvpntMZTIPhsaoso6w/9yRxhCpfonj+SQXD0/UaRFtO625axufQee/EwCgY3
	 iqFa7V0xmPLVGhY91PKNXXfT+zW2q1iEW/tNpqamz+4ZG5ZPdVyCA//WyP4QphUK7pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731256;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=UX0m6g2qxUqtv/OBMT530gQrYoA8pSPIXL8Ei+UniLw=;
	b=gpwsQYN6buZQ9E6Q6FfrxBn7DHd+0ZEw9yk37I0FfLNbBBNukNeIKOy1M536iCV7GpkR
	 hC/4gXrWpPlZ1d/PDjKPL8x/JJ1aQPIFj3swD7kaPWiQbCa1FmrCazH0/sU5/xac3tFZr
	 QY2YGCBHy3ZTtj0VsTVC5gXVwofaSL4dcbvzS+Xf+MFRE9qNfHlWYtDZeIG73IzGgSEK1
	 C2Y7YL78lmZN2HH9LrQM4Ij99jrcXQ1n6UqlJEgy8U5ShDl2qIChfSaJlAMc5RYrWoT/T
	 FNVES9OixtCZ20iwwTXHO+jgeGCobChWO6WZQtOFEI+PqGgQ/s2EZsZEitQ05s9lT5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=altlinux.org;
	spf=pass smtp.mailfrom=basealt.ru;
	arc=none smtp.remote-ip=193.43.8.18
Received: from air.basealt.ru (air.basealt.ru [193.43.8.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A39BE606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 12:00:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A39BE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=altlinux.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=basealt.ru
Received: from localhost (broadband-46-242-4-129.ip.moscow.rt.ru [46.242.4.129])
	(Authenticated sender: gremlin)
	by air.basealt.ru (Postfix) with ESMTPSA id E89E223381;
	Tue,  8 Dec 2026 15:00:45 +0300 (MSK)
Date: Tue, 8 Dec 2026 15:00:45 +0300
From: "Alexey V. Vissarionov" <gremlin@altlinux.org>
To: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
Cc: Carl Vanderlip <carl.vanderlip@oss.qualcomm.com>,
	Oded Gabbay <ogabbay@kernel.org>, Lizhi Hou <lizhi.hou@amd.com>,
	Youssef Samir <youssef.abdulrahman@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
	lvc-project@linuxtesting.org
Subject: [PATCH] accel/qaic: check user_msg before dereferencing
Message-ID: <20261208120045.GA5393@altlinux.org>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=koi8-r
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

user_msg is dereferenced at least in decode_status() later

Fixes: ab243f74ab40 ("accel/qaic: Address potential out-of-bounds read in resp_worker()")
Signed-off-by: Alexey V. Vissarionov <gremlin@altlinux.org>
---
 drivers/accel/qaic/qaic_control.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/accel/qaic/qaic_control.c b/drivers/accel/qaic/qaic_control.c
index 2ccc55486aac0794..b40c047ec165d1f3 100644
--- a/drivers/accel/qaic/qaic_control.c
+++ b/drivers/accel/qaic/qaic_control.c
@@ -977,10 +977,11 @@ static int decode_message(struct qaic_device *qdev, struct manage_msg *user_msg,
 	    msg_hdr_len > QAIC_MANAGE_MAX_MSG_LENGTH)
 		return -EINVAL;
 
-	if (user_msg) {
-		user_msg->len = 0;
-		user_msg->count = msg_hdr_count;
-	}
+	if (!user_msg)
+		return -EINVAL;
+
+	user_msg->len = 0;
+	user_msg->count = msg_hdr_count;
 
 	for (i = 0; i < msg_hdr_count; ++i) {
 		u32 hdr_len;


-- 
Alexey V. Vissarionov
gremlin נעי altlinux פ‏כ org; +vii-cmiii-ccxxix-lxxix-xlii
GPG: 0D92F19E1C0DC36E27F61A29CD17E2B43D879005 @ hkp://keys.gnupg.net
