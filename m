Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841625;
	b=ScxPEwC+iKgQXot6jaFua8/dWgEdxlSKT3ZnGlaPf7aRB+PQeCYhZ1JozFCf9lJ0nNCh
	 CjL82FA3SIbYhQXYPEXGCCwBf4stVR+h8gsr/YZJ+gnAinGzvGua7NBBNYpI3JMKwUUqt
	 wqhard5Na6Ouyx97ylNwCBBvjpfvblpv4fzWEYlzSp0xSID98q29HixjMeQs+HqO7ZhFo
	 g7VMBUK/WzXM7v8Xn/sqjBghG5tPqdb/NY/Sf/i/da6e7xMGoM+ZP6qONPEHnA6qcNEK9
	 ScTzHs20ltbtJYb50ee8wpwdJ6denXU+G7AuOL/lw+b4ptDdbejyZKB5QENwHx+W8Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841625;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AscS5wooezQoCmsuOMVq1e5XdsMeYLDTHy8hhxU9qhg=;
	b=WCELLyOybSVb5lu5sLUsmKz8mdn+jh6wIi5msKM58CJtIXSm+5z0SMEWigz9vmtnrMve
	 WKLQwtwQ0rs35EnZ4l672PhLPvFu+ubKF4qsgpogXZkvKv9taVroPWe1TknPzeGQrgRIA
	 EixiyVIPWHhLQCfnZmAyw/jvyVHDBNiuuHoLF8toPfZ178RW1HnV+lvL0lLJ/QJVUJWcS
	 KLunvPGNHswPZYE49LRa0idau6yRuXfX+WaBnDnZfQMYumn2W99ilNfhrUQX27npHEub5
	 /n2us2i8CwSCB8kyFU/fqZIXHulj5P3erWutswXH3tSAaxNzkzT3UyKMjBhKkjnHzHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nFmFgskr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N5FdWrhU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC80A606A33F
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 18:40:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC80A606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nFmFgskr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N5FdWrhU
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Fs6L83041205
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 18:40:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AscS5wooezQoCmsuOMVq1e5XdsMeYLDTHy8hhxU9qhg=; b=nFmFgskr58tPb6lG
	zv8V8qwZt+N1uhrYBg8sbfPMbpeGZHmu43ZuCO+/86wg1k0DzTXiLFHlVI5R+mw5
	bHPVXt4neZaIKFpagTme6/UZhdGnhoJFtiQi2p7xn0Yy2sCxK7JUsXKZK331It8H
	1qHQUHBRVCfcWuSl/JPrL+XtFT1gDQrUnSb11ZemVj+eS18SI3dFdHoTEh9sM9OP
	eO1icQGptQgH0R7vPNqodJDP8/DeQeXmUC/ISNrVv8KyHFtGUgjKe40XnAg7jZzE
	qIOPAEmO5aYl75d4mHXtY/GduYsps4WCipA/I04ZAi1y13q9QoxwlMm8v+5bIThx
	6Y9MLQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amk046-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 18:40:23 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b60de2726bso526850a91.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 10:40:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796841623; x=1797446423; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AscS5wooezQoCmsuOMVq1e5XdsMeYLDTHy8hhxU9qhg=;
        b=N5FdWrhUY420em60H52LbWc49B5Fpr9l7HgW/Hk44oSoZ+z9Wb+iUpvbmuDhUI8PVU
         bg6Xrd4pa9paLooGddjjMED74wCE1/HOjuvRwdYt2BaKRj67jCEOxQD2+4NB2wSDHHDU
         YlI3tAhNvgf5CeCPk527KBDAVxkMPv8jtB63eIG3UmsBN258QCg8F+FP3ZJSTBptMDrQ
         p5ndRutJI9FtCHPl6YOQ5tHD5p9AUmKslWZXy3xR57F9AtB5y/VFWE8121RjlSoP19tV
         8EuSFrybwp2tODvPgTQgLUTyc0PzMtK7ZKie2BLSJsxp51jKo4aVIxTcrviOSJ6lI5fw
         bVjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841623; x=1797446423;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AscS5wooezQoCmsuOMVq1e5XdsMeYLDTHy8hhxU9qhg=;
        b=PyQHu9YlumN7GJkRs5/QMec2p4heoZTi8AtLpuD/a0WEe9cl1HTBCQ/m0gFHfovC09
         h2qhA1UJ5T0FB+bnP7RiE5Jwau/mmUZB+TO/zQZ484q+uN6hhWQJ/zYSbRoZk3MqIE+P
         iJTkPBN1f+NPkGVBTKuY1umXrDFwdXV0eDo7nYAnIPJV5oRAVF3OpfsoTBPyLgR9EeOY
         k4qBd6NJTLk4DZHuDdpRz+lbZA58HkwpZVh/Wa8xWW0zPF+PZSkTR2vXEn2J3uH1fCRS
         UlnrCxqVsRWCCEyOvSlOfS9MzGX53AQ1jld8UiATP5F+IpeiTW5AEwyjiinnXMmt+9hM
         MUYA==
X-Forwarded-Encrypted: i=1; AL+hErG9/srkhuMkpcSKPkL1W/Suo6bCCWeTXHjjeZj/NNvQ9MfA2BnCZia45L09nygro9Dt3fP0g4v51fnYn1bn@vger.kernel.org
X-Gm-Message-State: AB4q+uFXGvDd1E52TJ8Vo6c/Lu4ha1H6mn+7NsSNprSMFf2KvLWGW+7R
	JZJGjeesXLb6IHPV0OQRTCuIjz8KoPmnw6KNG9HQWQXnfCHomUr1TshFuB1Y1HvKy9lN3VkLy6O
	oM79IIe8UO9pmQOOdagROGTfFb8DaWbD1sB9tPTH5EqiuIubeLrwd1bCW7GnV5jdvOgzN
X-Gm-Gg: AZFdTZdNPEkmA1wLbehA81hdOCrsZsKwaaJNd8p4FP8XMwGipdvyea5rOqTOrW3DInA
	j2j77Va8DX9ub9ShxIVbnQFnT0vMGGi4HkwwPErLbWrTfjNlQS3rkk2hns9/+TnUVjikSH6Xss6
	ebR5O3bi/1y4/oXMstcUVkoKPU9e4hnYlq6LzXmdJmQda9zFu8J1gb7MdQVuhU73XEC5LnpRT3M
	NgvFJUrq//uQe7tDOYiLSwpMjxdx2qolYVoXHhiQTH5wIOu4QwZZGkbh4TTB1obT+fyLcTcGEL8
	rC5LvoFYopXoRzWlIpEpQUlYCykoGD3IslKNS6O6RiK/BP9BHnFqeQP1nNXmyNtH6KvXfsvSpgG
	srnB75P7CKsLHLP40fRejeM6dcZbGX5PWG+hqTAD+jTqsDPi3B/ST7Zyv0+R3uXZwKddxVodBQS
	r8MzNWMhjlJ0NT9GasHNRU4BwQ1m8EV3p3MHfxYln0O+JgVw==
X-Received: by 2002:a17:90b:4f91:b0:3b4:fd89:5f99 with SMTP id 98e67ed59e1d1-3b86f3614c3mr4095818a91.17.1796841623096;
        Wed, 09 Dec 2026 10:40:23 -0800 (PST)
X-Received: by 2002:a17:90b:4f91:b0:3b4:fd89:5f99 with SMTP id 98e67ed59e1d1-3b86f3614c3mr4095791a91.17.1796841622546;
        Wed, 09 Dec 2026 10:40:22 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fcd79224sm2299191b3a.56.2026.12.09.10.40.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:40:22 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 02:39:32 +0800
Subject: [PATCH v2 4/8] crypto: qce: Configure Crypto6 before issuing data
 DMA
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-codex-qce-dma-bounds-upstream-20261201-v2-4-0031e63a95bc@oss.qualcomm.com>
References: <20261210-codex-qce-dma-bounds-upstream-20261201-v2-0-0031e63a95bc@oss.qualcomm.com>
In-Reply-To: <20261210-codex-qce-dma-bounds-upstream-20261201-v2-0-0031e63a95bc@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>,
        Stanimir Varbanov <svarbanov@mm-sol.com>,
        Thara Gopinath <thara.gopinath@linaro.org>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        dmaengine@vger.kernel.org,
        Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796841603; l=6740;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=KFbFabYBlXieAoHqh4vYv2SdYu01FVjnBcskp1TWQP4=;
 b=2SV1sjZXKR1mjAhQ9ynZiGAfrYV/aZzX6cQ6QnXNK5PU2gpZBLLRk7z6sNge01sHshpJP8awU
 LVSvvccIVelDPY5vpVGk01wZfHDSKgzGq/IeoLL5rNWjPVXde3CCAOD
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Proofpoint-ORIG-GUID: Y2YCvQVVLYDFLgTPHBOtkokio2dJVAQH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MCBTYWx0ZWRfX7MI83Qf8gRs0
 arzS/ncJY/bA9S0YgiZ9kWF+O0sHSAsyNkQL5slDYe4MCkvIdcwtxwibB8gPdvXFo44M+uuGegf
 LTBRXo+DnAAphvpub0YLWfyWq5Ge9N2NbzKTfD8JdPSer1i3OSlxKzep543btTZLOv8oz84OOxa
 Br9w9DndmQUTKNxRF/HNlnHIeebcxnzXmtDHvpoMD4sW8LR/DYjFnC2nm9ERkl4mIZZfppqA7dy
 thcH7hrJXPRSFbmpTyBsotj4bqqdRpghO6Km6djSbTdXymFExgK0NW9THASI4NkmAWF+r5/I9+X
 Yp08yIwJRvUniBR9XGp4Ng9xjZTw5HLwa+mPFv/MMu71Joqb6ae2vto7ZRnpd5i0yInRlAGydrA
 84PGPkTvSrFAu3DA0pNZMoNw1flzjXnBrcbS8x3M8GtygkMesPs/q290Tk6tjG1qKISCbNlC4YM
 EbmA8/GpSYCg9+aY2IQ==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b19a098 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=KbmtitTdSrwBaLbM1HYA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: Y2YCvQVVLYDFLgTPHBOtkokio2dJVAQH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MCBTYWx0ZWRfX9ixDLdQKN5ao
 ngEJODoZIQJILpburZBv88pq6U4TaWsH3pHduCjvN4xAp1PGSAsoiziQ5Ma2xNi5EUXCGvg/K4i
 PHUinNRgy3/hi/HnAUgpt7KmKVNwZ+k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090070

Crypto6 requires initialized BAM pipes and programmed crypto registers
before data DMA is advertised. The existing request path advertises the
input and output descriptors before qce_start() programs the engine.
Changing only the data/configuration order still leaves the first pipe
initialization after the peripheral configuration.

Initialize idle BAM pipes after taking the QCE runtime PM reference and
before preparing the request descriptors. For Crypto6, configure and
start the engine before issuing input and output DMA. Apply this order
to skcipher, hash and AEAD requests; Crypto5 keeps its existing order.

On SM8850 revision 2, the combined initialization and ordering changes
allow the full automatic selftests to complete. An ordering-only build
boots but leaves all eight selftests pending for 600 seconds; an
initialization-only build does not reach normal startup.

Prepared with assistance from OpenAI Codex.

Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
---
 drivers/crypto/qce/aead.c     |  6 +++++-
 drivers/crypto/qce/core.c     |  7 ++++++-
 drivers/crypto/qce/core.h     |  2 ++
 drivers/crypto/qce/dma.c      | 19 +++++++++++++++++++
 drivers/crypto/qce/dma.h      |  1 +
 drivers/crypto/qce/sha.c      |  6 +++++-
 drivers/crypto/qce/skcipher.c |  6 +++++-
 7 files changed, 43 insertions(+), 4 deletions(-)

diff --git a/drivers/crypto/qce/aead.c b/drivers/crypto/qce/aead.c
index 2065c46162c217484016021bbe3ee2f2db082e65..101d39f26e1fc054ab1e9be418bbcc128bb87153 100644
--- a/drivers/crypto/qce/aead.c
+++ b/drivers/crypto/qce/aead.c
@@ -466,12 +466,16 @@ qce_aead_async_req_handle(struct crypto_async_request *async_req)
 	if (ret)
 		goto error_unmap_src;
 
-	qce_dma_issue_pending(&qce->dma);
+	if (!qce->config_before_dma)
+		qce_dma_issue_pending(&qce->dma);
 
 	ret = qce_start(async_req, tmpl->crypto_alg_type);
 	if (ret)
 		goto error_terminate;
 
+	if (qce->config_before_dma)
+		qce_dma_issue_pending(&qce->dma);
+
 	return 0;
 
 error_terminate:
diff --git a/drivers/crypto/qce/core.c b/drivers/crypto/qce/core.c
index 5f17974be28f689ff5e779fb0bdc87ba1c910859..51eefdb96593e4fd03c290fb67af25025e654c32 100644
--- a/drivers/crypto/qce/core.c
+++ b/drivers/crypto/qce/core.c
@@ -127,7 +127,11 @@ static int qce_handle_queue(struct qce_device *qce,
 		return ret;
 	}
 
-	err = qce_handle_request(async_req);
+	/* Keep pipe initialization separate from advertising data to Crypto6. */
+	if (qce->config_before_dma)
+		err = qce_dma_initialize(&qce->dma);
+	if (!err)
+		err = qce_handle_request(async_req);
 	if (err) {
 		pm_runtime_put_autosuspend(qce->dev);
 		qce->result = err;
@@ -180,6 +184,7 @@ static int qce_check_version(struct qce_device *qce)
 	if (major == 5 && minor == 0)
 		return -ENODEV;
 
+	qce->config_before_dma = major == 6;
 	qce->burst_size = QCE_BAM_BURST_SIZE;
 
 	/*
diff --git a/drivers/crypto/qce/core.h b/drivers/crypto/qce/core.h
index 6eda6e617b811420c0c3cc53988cb15a23abafe2..5af67330b2971fc49a74fcee27c6d27f97e9f33c 100644
--- a/drivers/crypto/qce/core.h
+++ b/drivers/crypto/qce/core.h
@@ -27,6 +27,7 @@
  * @iface: interface clock
  * @bus: bus clock
  * @dma: pointer to dma data
+ * @config_before_dma: configure Crypto6 before issuing data descriptors
  * @burst_size: the crypto burst size
  * @pipe_pair_id: which pipe pair id the device using
  * @async_req_enqueue: invoked by every algorithm to enqueue a request
@@ -43,6 +44,7 @@ struct qce_device {
 	struct device *dma_dev;
 	struct clk *core, *iface, *bus;
 	struct qce_dma_data dma;
+	bool config_before_dma;
 	int burst_size;
 	unsigned int pipe_pair_id;
 	int (*async_req_enqueue)(struct qce_device *qce,
diff --git a/drivers/crypto/qce/dma.c b/drivers/crypto/qce/dma.c
index 7ec08218f6f08e069f737295ed12ca68aef0dbbf..d6f2fbdd0713d3dffe5b323ec659b7d48450ba23 100644
--- a/drivers/crypto/qce/dma.c
+++ b/drivers/crypto/qce/dma.c
@@ -160,6 +160,25 @@ int qce_dma_prep_sgs(struct qce_dma_data *dma, struct scatterlist *rx_sg,
 	return ret;
 }
 
+int qce_dma_initialize(struct qce_dma_data *dma)
+{
+	struct bam_fifo_config fifo = {
+		.initialize = true,
+		.direction = DMA_MEM_TO_DEV,
+	};
+	struct dma_slave_config cfg = {
+		.peripheral_config = &fifo,
+		.peripheral_size = sizeof(fifo),
+	};
+	int ret;
+
+	ret = dmaengine_slave_config(dma->rxchan, &cfg);
+	if (ret)
+		return ret;
+	fifo.direction = DMA_DEV_TO_MEM;
+	return dmaengine_slave_config(dma->txchan, &cfg);
+}
+
 void qce_dma_issue_pending(struct qce_dma_data *dma)
 {
 	dma_async_issue_pending(dma->rxchan);
diff --git a/drivers/crypto/qce/dma.h b/drivers/crypto/qce/dma.h
index 31629185000e12242fa07c2cc08b95fcbd5d4b8c..ff2e220a2b914c80e46c4730998685841fd6290e 100644
--- a/drivers/crypto/qce/dma.h
+++ b/drivers/crypto/qce/dma.h
@@ -38,6 +38,7 @@ int devm_qce_dma_request(struct device *dev, struct qce_dma_data *dma);
 int qce_dma_prep_sgs(struct qce_dma_data *dma, struct scatterlist *sg_in,
 		     int in_ents, struct scatterlist *sg_out, int out_ents,
 		     dma_async_tx_callback cb, void *cb_param);
+int qce_dma_initialize(struct qce_dma_data *dma);
 void qce_dma_issue_pending(struct qce_dma_data *dma);
 int qce_dma_terminate_all(struct qce_dma_data *dma);
 struct scatterlist *
diff --git a/drivers/crypto/qce/sha.c b/drivers/crypto/qce/sha.c
index ce2cd316db4cd9216c033c3953ccf87150ee6a27..9eff0c7442bd800c20968a5cf1801ae4b5fc6d0c 100644
--- a/drivers/crypto/qce/sha.c
+++ b/drivers/crypto/qce/sha.c
@@ -159,12 +159,16 @@ static int qce_ahash_async_req_handle(struct crypto_async_request *async_req)
 	if (ret)
 		goto error_terminate;
 
-	qce_dma_issue_pending(&qce->dma);
+	if (!qce->config_before_dma)
+		qce_dma_issue_pending(&qce->dma);
 
 	ret = qce_start(async_req, tmpl->crypto_alg_type);
 	if (ret)
 		goto error_terminate;
 
+	if (qce->config_before_dma)
+		qce_dma_issue_pending(&qce->dma);
+
 	return 0;
 
 error_terminate:
diff --git a/drivers/crypto/qce/skcipher.c b/drivers/crypto/qce/skcipher.c
index 7067c4c20c1e7f8d55c2112dd91a9acdafcb9b60..aecfa2021b384df2d9c727abde665e0d19e8bc8e 100644
--- a/drivers/crypto/qce/skcipher.c
+++ b/drivers/crypto/qce/skcipher.c
@@ -148,12 +148,16 @@ qce_skcipher_async_req_handle(struct crypto_async_request *async_req)
 	if (ret)
 		goto error_unmap_src;
 
-	qce_dma_issue_pending(&qce->dma);
+	if (!qce->config_before_dma)
+		qce_dma_issue_pending(&qce->dma);
 
 	ret = qce_start(async_req, tmpl->crypto_alg_type);
 	if (ret)
 		goto error_terminate;
 
+	if (qce->config_before_dma)
+		qce_dma_issue_pending(&qce->dma);
+
 	return 0;
 
 error_terminate:

-- 
2.43.0

