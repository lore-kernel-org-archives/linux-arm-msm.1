Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854831;
	b=AeYgz4TGODOHTyTrKSDIyuTzDZKLdZVgjjY0E2aDuB3Klv/QXvmz87iJaGAtTkxZWYay
	 Y72Ll+HcdeLnbMIftI1HrqVXWbIMTwCQZfx7RdJowmF/rvMr9YSNoxH1yTWRYXsaLVGSN
	 baP+Hs6tMQqB6Gy16TqaV4PY4saLDpRiUY4d+VOOCizKD+ENxYz9Qhs6Uutr6AD95bdqO
	 kKD0IcH4byR2SjVvG0IKZtWkXdU0DSMNHJBJ38PakRADJnWC+pJ7tzC7YdPG1DRGOWdAN
	 Y+FcAn9NHJyV17uGyRWPveJDFffaRPwiL3YrKGKBlQ7nId0S24DNqJkORw8i6TLochg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854831;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Um/OSw2Xm+paX9i/rYTuVBy7VGv2k5TYgfwXVmDtMDI=;
	b=KlTGokeTdpaHq7Mvk/ZeCP9DEiNhil7ZStXntygUoR4JtHXQhY4p9L4APa2T9+LjjlTr
	 w4oZBt5sI1LwRP5FGg8PXKJOiC8xHoT89vgDYM+ucu03kEdGJ7ZtSnrr263//8NnKFVwW
	 /PfBqriSkvNQGlPMics0KP5xB/ivMm+hJ3Ub8anHlLmhchU5zwNWWimP0hxUzV97ENDGx
	 M3W/cXT69ZRHjdqmSL5iXXPwkEK6mdEeqOoUBgkv4R5OwjXJyn9cLU54JxWLCSp65oxTX
	 u/y9295xgjIN9u90MFFtsZl9YybQlYVkE/1vTid/bkBuSpAGE2VOcKlKmqHOpPxF33Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JS6ALvwY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dmEjSXou;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16F5F606A332
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 12:07:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16F5F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JS6ALvwY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dmEjSXou
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVHda1886818
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 12:07:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Um/OSw2Xm+paX9i/rYTuVBy7VGv2k5TYgfwXVmDtMDI=; b=JS6ALvwYDtTESU/A
	HsvfbXWKCIF7QbXqpoe2FK8OKFchRDi094J5FAMMDxREqZEGdd6KtiIdERw3LRnZ
	V0VMgZYkM9MmoEpCefzvhbz7FAlSre/sq057MFm/zo9mTuN7n8tUh648THAKuNaS
	cLj3RM2ZFtJx996CWdcihPimg8bYPJE176X3QXnoDqckqedle1tU7Vj8XYAfsKdF
	LaMIBumkZXGAmIlood86Ejt/6rKOBy2uZsDucvvfzGnAdY+r1H/L/bgi445I/0cz
	dBEnpjpUAiZg4gocOzFW0BvJJthoNpAD9d0nhrQzoUxfpZbOlvo+B3zH5l2gt82S
	Ym73dw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq16xgkb1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 12:07:08 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f71af31576so11296285ad.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 04:07:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797854828; x=1798459628; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Um/OSw2Xm+paX9i/rYTuVBy7VGv2k5TYgfwXVmDtMDI=;
        b=dmEjSXou3eP9YTXMPINQnKw7qF932jeGQh7lErJdrP/vwCm8dkHE/7YvV2lZvP9vXq
         ygDy5b0SZT5RDmx6dpTdC0QPAeTXIFN46a1ssMhQZk8JZX9Kt1izKs8UqWGJr87IlYPK
         QhtgskFGfONHmY82YFZuqXNC3AaYBjlX3AVeB79m1q4OMiW+FuJE5LUQd41TrP8EFbLt
         LxzbdPIvmgCyKUdvNbx0rHHZSI+/90cOEI4cq7+r2cvYT0ByTLA8Csb/WnUuNU7gKzCs
         /uudRjoeTpSJRLe1OFBTd1Po1gFM9Kr7zUFGEu9HTMB2pMrJfqk3hvKoaUHHCI3ir1ie
         UYxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854828; x=1798459628;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Um/OSw2Xm+paX9i/rYTuVBy7VGv2k5TYgfwXVmDtMDI=;
        b=qH1UWsIo/6sCJGfckXWKd5EMXioMZoStN1os+5vLe+aKQmX6Yp+CjHweWVsQ198rRl
         4oJhLpRuFV++rQUZYNZ9IJ5MZeqXdjNZtaaEXPGd9lv7C25tsH69yM7h5AHZ+sntDtjh
         KH69/nMV36VBJlio/l+GmP4vP0EaD4bU4wjRrPlY1PDwgC95qjKcj9rENmPScur14Yvm
         /FDeVXjVViMLkllB6cjlUMsSiWL+ldzHKz0kEUjBYCrHG26vpUpCJXMSrSB61UwzI9II
         8T9lToNTVbs40yieaSveHOS2W7nkv3LuGMTven0sZ6ltLGxX7uVm7ooPMM7oGP62njwE
         cnLw==
X-Forwarded-Encrypted: i=1; AL+hErHklhto7hCZ/SWrJez30oWjvN57a4QoVDpcjfHPDyMin9Dch7nPosP0LY/O34/98Y9OKyvjqfZdXq1sZYhk@vger.kernel.org
X-Gm-Message-State: AB4q+uGVn9ezsY61YsBkbmCV2AghUNcraIrsTJTVhWgXsxu7x9AatjAk
	l9bYtnbgmzBRqpJvsvFeVdLsCtWG3lze221G1orRFaqHNpRXLopr3zSNUhvqwe+kAGuPBQJKFAp
	UpcM5jkH1sFRu22UWWmIhAuorY/D6r0PoHfJzcNzpXY98om6K0Lve8a9wFPsJkXWJkMgr
X-Gm-Gg: AZFdTZd7bBtc3CMKogBYGjw6fXKa51B9xyxbOKIki6fp8pAxYqSGKGooCOxainKZoy4
	R2Hl/7BmRC+e6a36OKQhuH2Wi6gu/AkWEfuBCuVYuwqEEp/+nZO0in6gWnS4nxx5Qlm3jfWg16N
	Ig1gzyiobrp6X+lHbivf3SsSa5Rp/2bj6rXbFZfj4NBQ9K51r9U+tEmrLAW/AJ/AsAAHk/qwXLF
	ikBUSjo8/thM0W9skUJ/nArzWAkGF1UUamecLjpaZXF6yfssbtlIUcBHHevIfAkt/oCl1KMRxBt
	Fb4XzDIvALo8UfupM4Jm9Vh00qE2JwFD7eetqm1zoXLCnQ94I8CqS8bQWdCfy9EiLNi7MtJwSe6
	VeWpImtfBKpnvdlqzUjqiTOaM8tqgBhhHw/1VSYEU3E5RYZZGluLiXxPzeE0UjnLbUyznALT6Nq
	3dQnjaTyc6uP2G112PNLYeS1KxhMf6FnMqYZFdnM69NUF0Ni+YyHAgTnx/
X-Received: by 2002:a17:903:1a6f:b0:2f5:6ab8:dd46 with SMTP id d9443c01a7336-2f590d90cd6mr61162305ad.19.1797854827871;
        Mon, 21 Dec 2026 04:07:07 -0800 (PST)
X-Received: by 2002:a17:903:1a6f:b0:2f5:6ab8:dd46 with SMTP id d9443c01a7336-2f590d90cd6mr61161955ad.19.1797854827339;
        Mon, 21 Dec 2026 04:07:07 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52a056sm44711935ad.69.2026.12.21.04.07.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:07:06 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 20:06:29 +0800
Subject: [PATCH v4 4/9] crypto: qce: Configure Crypto6 before issuing data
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
Message-Id: <20261221-codex-qce-dma-bounds-upstream-20261201-v4-4-86b03b18ed33@oss.qualcomm.com>
References: <20261221-codex-qce-dma-bounds-upstream-20261201-v4-0-86b03b18ed33@oss.qualcomm.com>
In-Reply-To: <20261221-codex-qce-dma-bounds-upstream-20261201-v4-0-86b03b18ed33@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Frank Li <Frank.li@oss.nxp.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Thara Gopinath <thara.gopinath@linaro.org>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        dmaengine@vger.kernel.org,
        Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797854806; l=8272;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=edOweavVFrk1bVdz39t6oGWBkOvookJvMasKfhLWzzw=;
 b=ISdR0gvL1OKfWT+HogV9jyMmUyQo3jlwcwIgViIOLqaMcqO9PjFhGNU935O1yeP1GnMdcloeq
 Q9ZgobM9WT2CmkxFMzqntOHiiWtxcI5OzESgXncn87si3+2zP5KqdG7
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Authority-Analysis: v=2.4 cv=NZ5zRGD4 c=1 sm=1 tr=0 ts=6b29166d cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=5J-WzVlAbYulC0kIQPMA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: sNEnuXrBvv1Vt49OY3nYstvj71y7TUwN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfX7+St9gN+JkLP
 z1gHGfqTNDrwBTmggQ+LR4P3sSyhqhFNhFARCOdaPe3k2pVY8QrSL7nJ/HMB+mACdDY6oSXVlCZ
 zUtgpGy48gX4VX+3RmmyCovVXw4IYv+svH9z1hV9VS+IvG74dhUqv+0FLc77LQhWprBhE7zWvhG
 AzBkALh2NMxfPZQUYlU9c9kwp31s9HXsiKQzdFSBlu5rQPyEGEl7umQe9/He9Y1qxy6wxBBMIvP
 bj3Rs86hi1YnRuGC95aAj6rVlA+g4Kf9uP1IHXeeQFu3ilT9UWtBllsi8LhGfY/+0Vc9k75lqrS
 AJQNJYoF4B60PimGW7jU+j3wyXogQSjjhemlvU4kza8hZ+LGPaH/OzmXWcGTNlAzcIstx9xsDbA
 2AYAQrNrjiB268sHbaE5yPeTxweQFTIT4FdiULD6wTaPQMuIYloyVW1pOP/4rxbhTcmVT8g0InC
 /MqcJYysajGY9ohuF2Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfX3YCM0vuqnWVc
 lSR1GghP+f3dmmJLfpwgSqxPT1HgZN0YeJaXYsAfnLMvAXo+PcMidGmgIdPV092Y2lt0WI7ecTP
 eJVu2qGq+t818yBhc+wGOqc0ja+jaFU=
X-Proofpoint-GUID: sNEnuXrBvv1Vt49OY3nYstvj71y7TUwN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0 spamscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210030

Crypto6 needs initialized BAM pipes and programmed crypto registers
before the BAM data event. The existing path issues descriptors before
qce_start() programs the engine. Reordering those calls alone still
initializes the first BAM pipe after programming QCE.

Initialize Crypto6 pipes during powered probe, after version and FIFO
configuration and before registering algorithms. Configure and start
QCE before issuing data, and read back the read-only version register
to complete the QCE writes before accessing BAM.

Share the start sequence across skcipher, hash and AEAD. Keep the
existing Crypto5 ordering in this series.

On QCS9100 Ride SX (QCE 5.6.3), a local patch selected the Crypto6
startup sequence for Crypto5. The boot log confirmed
config_before_dma=1, and all eight automatic full QCE selftests
passed.

On SM8850 revision 2, the preceding combined initialization and ordering
candidate completed the full selftests. An ordering-only experiment
left all eight pending for 600 seconds; an initialization-only
experiment did not reach normal startup.

Link: https://lore.kernel.org/all/sashiko-outbox-269745@kernel.org/

Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

---
Changes in v4:
- Read back QCE REG_VERSION before issuing Crypto6 data DMA.
- Record the QCS9100 result for the Crypto6 sequence on QCE 5.6.3.
- Keep the existing Crypto5 ordering in v4. A common startup path
  remains a follow-up for review, including which other Crypto5
  revisions to test before switching.
Changes in v3:
- Initialize Crypto6 pipes during probe and share the start sequence.
---
 drivers/crypto/qce/aead.c     |  4 +---
 drivers/crypto/qce/core.c     | 30 ++++++++++++++++++++++++++++++
 drivers/crypto/qce/core.h     |  5 +++++
 drivers/crypto/qce/dma.c      | 19 +++++++++++++++++++
 drivers/crypto/qce/dma.h      |  1 +
 drivers/crypto/qce/sha.c      |  4 +---
 drivers/crypto/qce/skcipher.c |  4 +---
 7 files changed, 58 insertions(+), 9 deletions(-)

diff --git a/drivers/crypto/qce/aead.c b/drivers/crypto/qce/aead.c
index 2065c46162c217484016021bbe3ee2f2db082e65..4a724c3d45f3cae653b4e1bcc37852265e6a5eb2 100644
--- a/drivers/crypto/qce/aead.c
+++ b/drivers/crypto/qce/aead.c
@@ -466,9 +466,7 @@ qce_aead_async_req_handle(struct crypto_async_request *async_req)
 	if (ret)
 		goto error_unmap_src;
 
-	qce_dma_issue_pending(&qce->dma);
-
-	ret = qce_start(async_req, tmpl->crypto_alg_type);
+	ret = qce_start_dma(qce, async_req, tmpl->crypto_alg_type);
 	if (ret)
 		goto error_terminate;
 
diff --git a/drivers/crypto/qce/core.c b/drivers/crypto/qce/core.c
index cff96487a372cda594105394480a4c9f6ca4a71f..f0c917827c2d0e7638da045d10efd75e81c8c5bb 100644
--- a/drivers/crypto/qce/core.c
+++ b/drivers/crypto/qce/core.c
@@ -10,6 +10,7 @@
 #include <linux/device-id/auxiliary.h>
 #include <linux/dma-mapping.h>
 #include <linux/interrupt.h>
+#include <linux/io.h>
 #include <linux/module.h>
 #include <linux/moduleparam.h>
 #include <linux/of_address.h>
@@ -23,6 +24,7 @@
 #include "cipher.h"
 #include "sha.h"
 #include "aead.h"
+#include "regs-v5.h"
 
 static bool do_register_algos;
 module_param(do_register_algos, bool, 0444);
@@ -72,6 +74,27 @@ static int devm_qce_register_algs(struct qce_device *qce)
 	return devm_add_action_or_reset(qce->dev, qce_unregister_algs, qce);
 }
 
+int qce_start_dma(struct qce_device *qce, struct crypto_async_request *req,
+		  unsigned int type)
+{
+	int ret;
+
+	if (!qce->config_before_dma)
+		qce_dma_issue_pending(&qce->dma);
+
+	ret = qce_start(req, type);
+	if (ret)
+		return ret;
+
+	if (qce->config_before_dma) {
+		/* Flush QCE register writes before advertising BAM descriptors. */
+		readl(qce->base + REG_VERSION);
+		qce_dma_issue_pending(&qce->dma);
+	}
+
+	return 0;
+}
+
 static int qce_handle_request(struct crypto_async_request *async_req)
 {
 	int i;
@@ -188,6 +211,7 @@ static int qce_check_version(struct qce_device *qce)
 			return ret;
 	}
 
+	qce->config_before_dma = major == 6;
 	qce->burst_size = QCE_BAM_BURST_SIZE;
 
 	/*
@@ -275,6 +299,12 @@ static int qce_crypto_probe(struct auxiliary_device *auxdev,
 	if (ret)
 		return ret;
 
+	if (qce->config_before_dma) {
+		ret = qce_dma_initialize(&qce->dma);
+		if (ret)
+			return ret;
+	}
+
 	ret = devm_mutex_init(qce->dev, &qce->lock);
 	if (ret)
 		return ret;
diff --git a/drivers/crypto/qce/core.h b/drivers/crypto/qce/core.h
index 6eda6e617b811420c0c3cc53988cb15a23abafe2..74aaaa8ed2fb4f2ef4c833f970e3a4f2927278cd 100644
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
@@ -64,4 +66,7 @@ struct qce_algo_ops {
 	int (*async_req_handle)(struct crypto_async_request *async_req);
 };
 
+int qce_start_dma(struct qce_device *qce, struct crypto_async_request *req,
+		  unsigned int type);
+
 #endif /* _CORE_H_ */
diff --git a/drivers/crypto/qce/dma.c b/drivers/crypto/qce/dma.c
index 90051d4b72016526e130e9fd168dbfb91924b862..866e84a4ca5823142ffc0187b4b3eb7a415a80a1 100644
--- a/drivers/crypto/qce/dma.c
+++ b/drivers/crypto/qce/dma.c
@@ -147,6 +147,25 @@ int qce_dma_prep_sgs(struct qce_dma_data *dma, struct scatterlist *rx_sg,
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
index 74cc38f3a4eac9bca556a7ee8d7f50a56fadc7c0..e488c68a4cf7b9b1120dc29828e0eaa5934b2a89 100644
--- a/drivers/crypto/qce/dma.h
+++ b/drivers/crypto/qce/dma.h
@@ -39,6 +39,7 @@ int devm_qce_dma_request(struct device *dev, struct qce_dma_data *dma);
 int qce_dma_prep_sgs(struct qce_dma_data *dma, struct scatterlist *sg_in,
 		     int in_ents, struct scatterlist *sg_out, int out_ents,
 		     dma_async_tx_callback cb, void *cb_param);
+int qce_dma_initialize(struct qce_dma_data *dma);
 void qce_dma_issue_pending(struct qce_dma_data *dma);
 int qce_dma_terminate_all(struct qce_dma_data *dma);
 struct scatterlist *
diff --git a/drivers/crypto/qce/sha.c b/drivers/crypto/qce/sha.c
index 4bad4d4cec7b1b90a53f695c561b21607aa6f0f7..945f1f2e23a7bb10c8ef88f1f23596c57e607717 100644
--- a/drivers/crypto/qce/sha.c
+++ b/drivers/crypto/qce/sha.c
@@ -155,9 +155,7 @@ static int qce_ahash_async_req_handle(struct crypto_async_request *async_req)
 	if (ret)
 		goto error_terminate;
 
-	qce_dma_issue_pending(&qce->dma);
-
-	ret = qce_start(async_req, tmpl->crypto_alg_type);
+	ret = qce_start_dma(qce, async_req, tmpl->crypto_alg_type);
 	if (ret)
 		goto error_terminate;
 
diff --git a/drivers/crypto/qce/skcipher.c b/drivers/crypto/qce/skcipher.c
index 7067c4c20c1e7f8d55c2112dd91a9acdafcb9b60..14c56f082a0db177075be0402ea6ae7537e1b956 100644
--- a/drivers/crypto/qce/skcipher.c
+++ b/drivers/crypto/qce/skcipher.c
@@ -148,9 +148,7 @@ qce_skcipher_async_req_handle(struct crypto_async_request *async_req)
 	if (ret)
 		goto error_unmap_src;
 
-	qce_dma_issue_pending(&qce->dma);
-
-	ret = qce_start(async_req, tmpl->crypto_alg_type);
+	ret = qce_start_dma(qce, async_req, tmpl->crypto_alg_type);
 	if (ret)
 		goto error_terminate;
 

-- 
2.43.0

