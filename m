Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798769890;
	b=scozKSq3S0grWh5vXKl3R5PkHYx+nm79epj2764mzpJmGaafNNKCAaeyB4zy8/lyRhus
	 4mw5ZeYnTdVEstTJtzCEhPBtuTt/81YI9qvQ/xCwx62r01lYkh+23VB7iJi5kuGOFadVK
	 fmACFtMP4LpcxN2Fxbr/+5xFIW7Qk7cDal+GeqlViRUNtnYkN8pbENgyhn72sdfSAU5Ed
	 FPZKV9gD+bao8CTZyamdlvTaU2JUQn4g6TxFVFIMcAenjXAMAxp1Z4ab7LPN4PW5HfPbI
	 KpvjECCglsP9IjxWIJQj+arjWywDYY5Aj8GUOVKPNDXqRrEO7nMzA/X3YEPFoXd6uQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798769890;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=CaSlFV9LO6aM+Onsk6o7j6A4sZbHGhO22iMm7oW4a/E=;
	b=uFGGm8ARpiHPiqNbCXTo5BwrrNKfcZOGmhScydDgt4vaNQg2ACCUhcgaaFPcXI8kqLf8
	 vrN7Q91liBRonhxjI67ddNI2RLtrskQ7iRMwHWEhslHjJTBSXA8W1Bph52VSCBVZJ+NX0
	 kSN7H1Y72qmbaJHzVUbsev8nihj4iIVy0wA5XbITb3O5flslvC9JJqGM54D3XZpV9bSTo
	 9iagAoV21YUxy/lF41gKEiR7q+ijQbZHDcVsF4qIij0c89fU8+Jy3L2NKngM5XfSDS2CJ
	 6i19NgMfEcwGoansOs2qQHRhcH1EXQ+umRWqc8B2R2HQ1wN3xSVRComxFOz3rQwxEuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=R5R+h8GQ;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A29A606A31F
	for <linux-arm-msm@vger.kernel.org>; Fri,  1 Jan 2027 02:18:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A29A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=R5R+h8GQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=CaSlFV9LO6aM+Onsk6o7j6A4sZbHGhO22iMm7oW4a/E=;
	b=R5R+h8GQnuD68NxAqfqXrF7nFZyWMQLdOzVN0tN0hQOSZY344zelyvPiDzv8MQ
	UKMvWKspOXfKjz+TP9ShLelTHWSzB15OmnL0ZdjLauiySJtEl6aoTEeVWHHEigep
	kTql5jLg0vBM7ZpTvP7tm3NRZK3mJZ+J+N/D7c6MrwYCY=
From: Hao Liu <15515732093@163.com>
To: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
Cc: Carl Vanderlip <carl.vanderlip@oss.qualcomm.com>,
 dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org
Subject: [PATCH v2] accel/qaic: record BO metadata only after prepare succeeds
Date: Fri, 01 Jan 2027 02:17:44 +0000
Message-ID: <bdb02c2a79d2411898b6468a02ab6954.v2.15515732093@163.com>
Content-Type: text/plain; charset="us-ascii"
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
X-CM-TRANSID:_____wD3v8_JDDdrIiLYSQ--.52394S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrKFWxGw1rKr45WF1DGr18Grg_yoWkZwb_Wa
	9rC3yxW34UW34a9r1agr1Yvr9ayFZ2qFnYvr4jqFySyr95Zr909rykXa9xJas3Xr1xXw13
	Cay3Zw4ayF18ujkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU1W8BUUUUUU==
X-CM-SenderInfo: zprvkiavxtjimztbiqqrwthudrp/xtbC5Qze1ms3DMx9cwAA3z

If qaic_prepare_bo() fails, it still records the BO direction, DBC, and
slice count. The attach ioctl returns before setting bo->sliced, so
the metadata does not match the BO state. Consumers reject unsliced
BOs. Record the metadata only after the BO mapping succeeds.

Fixes: 76d42aa951ae ("accel/qaic: Update BO metadata in a central location")
Signed-off-by: Hao Liu <15515732093@163.com>
---
v2: Fix mail format only; no code changes.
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

