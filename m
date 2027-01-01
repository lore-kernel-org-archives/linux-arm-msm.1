Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798768718;
	b=C9vhECOqEbNDqqtKHw5l0kk5+yxbKdf2Vebcr8eCOVn1FhHjPtuZWTDti2Px8liC5fnF
	 n367gpuVygLsQPmnt0xrtxf3gVGAAEvoa38TG3iud0Dl+Y7EFx2eEJz20QGWEd6s+cXR1
	 xzAUjSFdpMQB5aYGoYHKTrh6Q2SoKy3BzKODzRCseik4/8oBLl3eduSLD2xo2GYi65q9S
	 wCCZ8ZVnfwgAvdtn1llrgFsknCHA2RA9P5L9nu10bMMuQLOrD+vzrFB0g1dr7wnbGKr7a
	 z9vfOhhyWrbRz+8bm1U5gg8MqLCWw7w4tAT2xZsKNvaph5vG6nSiGhkdFnH13oXelGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798768718;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=Q4cjWFngHbAvSzM6yqvxafjU42EKiyPd1BzkLMYwSwk=;
	b=alFrRIQGJKKyoqbFd2pawR4f6XcchNrVyKdCnyJ/U2+eOc942mlt66Uo9zSUGEkpETnE
	 IsgVT53Z3ztqZ2rC+Y3YnvRcB5b/BNCq2TsxnjwA8zIK69Jduk7xD22lSHE8ykvAofitA
	 0E+cZryp9zfE2VX/p/CT/cN4kZC9R8SekoivrQ5cf909RErQJuyJspInOdClfPgs7xtVp
	 aeNvoScQHnQF5LNtCNVlPm+4gPi51NDh1w/aCtSfG0OUYlUs5MG8kGn54jxGNR2lmgxPA
	 0GpkfLTfzAu84gBQzPFiFhaTtoy1xlrz8bZUp4lNdQnhXSVzfmdEQQgb2pKKs2EW3cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WphY9Qn5;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F627606A31F
	for <linux-arm-msm@vger.kernel.org>; Fri,  1 Jan 2027 01:58:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F627606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WphY9Qn5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=Q4cjWFngHbAvSzM6yqvxafjU42EKiyPd1BzkLMYwSwk=;
	b=WphY9Qn5FStuczTkHT+f/RoCre0dsrMnbG3fHcwUDiVPkvQOeuWurO+Rzq/ZR4
	2E6kZ1uX6/nmPdvuTmIZ1QykDADqksnKUvsomXUJqxd2VlgNjsEWzBpJPq39sj8X
	4dPWEg5xCby9E1ks79lZTqKRr+bWWFh9YvjGegotqJN0A=
From: 15515732093@163.com
To: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
Cc: Carl Vanderlip <carl.vanderlip@oss.qualcomm.com>,
 dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org
Subject: [PATCH] accel/qaic: record BO metadata only after prepare succeeds
Date: Fri, 01 Jan 2027 01:58:08 +0000
Message-ID:
 <179876868887.6329.422235625523487865.prepare.e2622a1b9161740f@163.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:_____wD3v+kyCDdro757SA--.60549S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ww13Ar43CF1UJr45uw17ZFb_yoW8Gr48pr
	ZayFs3Crs5t3yDZayDZ3y8Xa4Yk3WFka42gFyfJa43u3WYgryYvay5Kr9avr1a9ry5CryD
	Xan7uFyvvF17GaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j0mhrUUUUU=
X-CM-SenderInfo: zprvkiavxtjimztbiqqrwthudrp/xtbC5hW3r2s3CDUj2wAA3y

From Hao Liu <15515732093@163.com> Fri Jan  1 00:00:00 2027
From: Hao Liu <15515732093@163.com>
Date: Fri, 1 Jan 2027 00:00:00 +0000
Subject: [PATCH] accel/qaic: record BO metadata only after prepare succeeds

If qaic_prepare_bo() fails, it still records the BO direction, DBC, and
slice count. The attach ioctl returns before setting bo->sliced, so
the metadata does not match the BO state. Consumers reject unsliced
BOs. Record the metadata only after the BO mapping succeeds.

Fixes: 76d42aa951ae ("accel/qaic: Update BO metadata in a central location")
Signed-off-by: Hao Liu <15515732093@163.com>
---
 drivers/accel/qaic/qaic_data.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/accel/qaic/qaic_data.c b/drivers/accel/qaic/qaic_data.c
index 9ae0a82..f36af9e 100644
--- a/drivers/accel/qaic/qaic_data.c
+++ b/drivers/accel/qaic/qaic_data.c
@@ -927,9 +927,11 @@ static int qaic_prepare_bo(struct qaic_device *qdev, struct qaic_bo *bo,
 		ret = qaic_prepare_import_bo(bo, hdr);
 	else
 		ret = qaic_prepare_export_bo(qdev, bo, hdr);
-	bo->dir = hdr->dir;
-	bo->dbc = &qdev->dbc[hdr->dbc_id];
-	bo->nr_slice = hdr->count;
+	if (!ret) {
+		bo->dir = hdr->dir;
+		bo->dbc = &qdev->dbc[hdr->dbc_id];
+		bo->nr_slice = hdr->count;
+	}
 
 	return ret;
 }
-- 
2.39.2

