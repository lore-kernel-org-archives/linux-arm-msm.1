Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797296519;
	b=gpWmjVmxu67XONaU5URL65l8zOKRBSPtYyiMgwkGRzpQW7FbQBC6A/bXFaFSvmd06jSN
	 IBhuZjNEIhO3yrywjqycQ79ibKT71SPxtBZ+9Ln7IVeL9ZIw5gtAZr3fgAELy5UgbpXKi
	 75k1oWUW8wKhvh9uaOdDwryKMmvL8i7eL1p3Obxm/m3P4y4Cq49v8GRrHoMBv4Ar55L6C
	 mnMP1wmusSX6ZUGzZeVleOaM0QOGlp8+dTKloL1zS52YGNSSGm4zAsgxhSWCZ0E1E7pLu
	 IcYuE0wTHAoYiz82iJLY4ODqJBBk5pAiCNsQoxkSq0gsQS0QTVwF2HcvhcVcRZxwFxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797296519;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6OenXco37sQNOw/obOOAmWGRZU2OGaQHNlbOPyZnOPo=;
	b=OyVyGrDf2lUfI+tXHT6Tqsi/HIQ/5scePmQCDre0SialCfDQKc5DzpZfkiGtuznMA3cb
	 iGIUFVipPO7iQKdI3ZNt8XI+fs6u16565x1wbd5G1qs8SRYYbI9QUMSK5ZhcD2HbbAq15
	 RG7n5rDVRCeKr+c+gnh1m8YBYHjtNl8JKOOtWKM2J9b6YF1QvIM85dqUYi6dwux88dCHX
	 KHYBhBTDcjbqFaf5OkA7erQApz7ETLr+J5LxFvDKthvq8CDT1Wlt3foTjNEE1I/dRoCMP
	 yh2Qashi/7pyFCDFq3JfBNtVlN6/ZyGQzeYFVQ0HgxBri9B51sPLTiniGfzjJNSvsEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cCU9Gzju;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gi4N3gtX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA2D1606A321
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 01:01:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA2D1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cCU9Gzju;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gi4N3gtX
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEN6QnQ2386598
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 01:01:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6OenXco37sQNOw/obOOAmWGRZU2OGaQHNlbOPyZnOPo=; b=cCU9GzjucrXlIy0K
	KUsRPPomse2VQsaj0UwnyEg1W8ORIGAcRCaeRWBSdwJIvZova0zPtPllJg15wjmb
	7eONr+t1dDHtq10Uel6hDCvieOa36Ig3+jNGU8MTbaVw+824OC+HKXJ0N34Us6/s
	oTSS0BFzZ1YloQxqKLlB07fx6Rwx1rOHlwWpQFgKXcWQrRcIGPxbxsSd2P+4EMP0
	VFPVV7FdChPoeKMg9IuQipM87bg1ZHZefzdg7dO3thQy8QUftNwVpgts1O0ogL6S
	7q1mJTBxZLbyO92Z4hj68x9DTAAkVNEsjNNrHw9nwUS5mmAa9uEsYaPFeBBF4dAD
	O+to3w==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxpknsq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 01:01:57 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e3d18c5d8bso251058b3a.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 17:01:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797296516; x=1797901316; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6OenXco37sQNOw/obOOAmWGRZU2OGaQHNlbOPyZnOPo=;
        b=gi4N3gtXPONuXsoURvJBGfZfinw9B6P1vLeVwA8LSb9zEzQLP8qMVHSWMYdEpeKJEX
         28/Qffr27tUg2u3JlpSouooyOY7jOZBV2M4HyUWDleG/pVUdg5z6+0tVJJ+KhwLI3PUA
         bu+SfXUCbSUn/TAas117yCLKooPhgrTaGhBIv92GsajNTtj2bJHPv9gn1HoE/VqBoC6J
         npISkaU7Hj5UGhxI5903rjVNxtNN4CxkzWe14qBTZbkLmI6JIwA27OnpVEDUF15/TiG2
         rXcQOXsianhXMWxXit6n3+rejY9PnC65UpO6PO4EdYxaIZCAbgnW5INndJWZe2ViuUxG
         wgpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797296516; x=1797901316;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6OenXco37sQNOw/obOOAmWGRZU2OGaQHNlbOPyZnOPo=;
        b=WCcq6TzcT9/YvVm9F8bSOa4wRu19suyfYQbNoTj5oeyUQKhr0/V1nSxOOnv8sRf336
         ybd0ZS/EnqFYRQb03O7A94J2S+5MaqTLiror5NflqQwX3yDCgZnmbPEiXTj3NPqENcgj
         sd05480rR6z3eb1+MzRmrR0KEtL3JJULHOinwJ/vKSc3THJNwBidOLyxv6ivEAaKR1g6
         CMOWvhVDriEmDX7KeoJLlZkDJQ+nTlxDpGS4pkaW5P/ZyujPPW3uC5isvOM/UUAki0+h
         eaUWb0egZGR3cvsnclmkro8F4XiZZSBiGQbgeKKVTaIHCb8sfyqgu1DgA85nTyiKPGdc
         wnNg==
X-Forwarded-Encrypted: i=1; AL+hErFZEvzTELuR+n26tivH2UNbvhxf4XZdBssp3ctO9YADTUdkR7whWQtj0IX3ApPd4AYvAi7NB0JYuV+25SRd@vger.kernel.org
X-Gm-Message-State: AB4q+uGtWqNuPFFk+LMHv0zPNLy77Ef7YbNiq/JCkQb+64ZoNT2asx2i
	nNbP7cWQuQnYf4OivtVBHeZmuEPxfLsdBrUlDCtIWPpLChsS7chFPpeo3DWYkViWLkaKEHyt2ek
	r7IYXxeYi+cUlvpQOykGQ49nXmn8ChjWU0WsInpNuwky0w/kohai9xaeZ8q1ZtXnNPhFJ
X-Gm-Gg: AZFdTZc8lBFwPGI8zdqVZqfbF91dJd5Ihfq/WAqFiYhgIltDyWk9cpp582aRVG7t5ut
	zOp15xMOLSXEKkc659N94cWCemlKseKBapTwJGYsR3ZIF4edHYNszQAxOQ2cO3lZgskkdyIWb3k
	tEohBLhABZ5z8xctnNbiptjjVYyLtv5Kg81XnydUObm3ArDVyaOy7ZUJ/JIw6ZekIi82PuejPb3
	bKJ/DeUMEuZKyxNwx+YNDkNOqnr6ri512LhWhgFOgrZ5UFC6uk/CAEcdoihoAFX2boajR0g5j11
	5HOcRMMij+ArscBC4LWih7TWdwy5/h96c8ha3Om+q7prIlMCu1H/zRUz9WJicsMqiGyCzr88bew
	ACFxAIWM0tx4UuUE3K9rYzrn52brWU/w6y74vXnEVmSyJw8S4tMlw9ZAK4wJvt82ogp//QsI89K
	8sKd9FyfvSXMof6rS+9Rt7isbTyIjw5vzfbGwUQ6wtRKkYhspGEQ==
X-Received: by 2002:a05:6a00:9a7:b0:8e3:beab:f56e with SMTP id d2e1a72fcca58-8e9eb09533bmr6311662b3a.37.1797296515952;
        Mon, 14 Dec 2026 17:01:55 -0800 (PST)
X-Received: by 2002:a05:6a00:9a7:b0:8e3:beab:f56e with SMTP id d2e1a72fcca58-8e9eb09533bmr6311614b3a.37.1797296515251;
        Mon, 14 Dec 2026 17:01:55 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703c94sm89409b3a.15.2026.12.14.17.01.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 17:01:54 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:01:19 +0800
Subject: [PATCH v3 3/9] dmaengine: qcom: bam: Initialize idle pipes from
 slave config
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
Message-Id: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-3-fba1486dbf2c@oss.qualcomm.com>
References: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-0-fba1486dbf2c@oss.qualcomm.com>
In-Reply-To: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-0-fba1486dbf2c@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797296499; l=8582;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=yhvRmSpfIzRb04kCB7c22eA9QNDoCBsYDaCEcDiSCgk=;
 b=VUx75A9OvgeAy02OUfDHDfbDfXynMiaA8T9EDs7egGRG0QNqmrmNMSuWYDeNF3Tm/oWvY605j
 m7XG5uKvuyGDoo0ZP7VEwmpAgEuUO2dBLY42oZIQQzs89jd/55uzJTf
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAwMyBTYWx0ZWRfXwU1Zd0uxXDAR
 s8bxxqWzVtO+TPbwW3Vh3VunhfqyjCj4BeP2Cp5WiotiPHEzdKM4k4n8JbcDtV+YkGuZT0O4/2B
 nl43GZA2/kz3PoSw+UtJjNjd1UgRAqZ2fb9D9NDmRpe4KZtgFfAavM3Lb85GSN8nivVJAFMvhe/
 Fxw2+CXXlz8YUsJVa+GaInBmsDVYgEUKhFNxZjHkK/V4dYILGtXbON4j4W8fqRPdsaAZmjLEqqI
 ldIxd/y/wg4KRChWQdP613QPionLlIbu5PYa5D/Uks/7fIzv3tBxqBevch8ZTF+12ZFLJ/If4qQ
 mKdeeb+58YkrVvaNaw9JhbrdsUB4Ebbz00nKQqLfI6hpPCg1PPmQKgXFP4xKGY69VzoYL2Y0n5l
 oEJlhbrqDzmO1jsXSwWar2SbGJ32NnnHrltMGfkT2kUf57lIwdtDe9IgGVL6PM5Wd+B2kNDOdVI
 9utwH7kSQHhxTmxw9zg==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b209185 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=7UpZ7diwYCC_BLAxjgwA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: Z1W6NctfQpOjS5AWSn3rpPGMzvz5ojKk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAwMyBTYWx0ZWRfX/tFSo6VI0miH
 Exjx/DM0fjx4wcIyjwV0Cn8B2lIqXpSX+zFF8JAJht1mGvvOs5a5YzePifwMhN2mccN7wgRSWO8
 gBgFNDPj9xXajcGSkMh0m99zBR6YJsc=
X-Proofpoint-GUID: Z1W6NctfQpOjS5AWSn3rpPGMzvz5ojKk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150003

The first issue_pending() call initializes a BAM pipe before advertising
its descriptors. Crypto6 needs pipe initialization before peripheral
configuration, while data descriptors must only be advertised after that
configuration. A client cannot satisfy both requirements through
issue_pending() alone.

Add an optional peripheral configuration that initializes an allocated,
idle pipe without advertising data. Require sleepable context, validate
the requested direction and reject busy or incompatible pipe state. Take
the runtime PM reference outside the channel spinlock and release it
after configuration. Consume the optional configuration synchronously
rather than retaining the caller's storage.

Clients that do not request early initialization retain the existing
behavior. The following QCE change uses this option for Crypto6.

Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

---
Changes in v3:
- Add BAM readback and publication-consistent direction validation;
  preserve ordinary slave parameters.
---
 drivers/dma/qcom/bam_dma.c       | 111 +++++++++++++++++++++++++++++++--------
 include/linux/dma/qcom_bam_dma.h |  12 +++++
 2 files changed, 102 insertions(+), 21 deletions(-)

diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index d8d99797c898cbdf052e29189249987e941c787d..6676df845bf971e308a18c6badae69f48452edf7 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -394,6 +394,8 @@ struct bam_chan {
 	unsigned short head;		/* start of active descriptor entries */
 	unsigned short tail;		/* end of active descriptor entries */
 
+	bool config_initialized;		/* direction fixed by slave config */
+	enum dma_transfer_direction config_direction;
 	unsigned int initialized;	/* is the channel hw initialized? */
 	unsigned int paused;		/* is the channel paused? */
 	unsigned int reconfigure;	/* new slave config? */
@@ -564,6 +566,8 @@ static void bam_chan_init_hw(struct bam_chan *bchan,
 		val |= P_DIRECTION;
 
 	writel_relaxed(val, bam_addr(bdev, bchan->id, BAM_P_CTRL));
+	/* Complete pipe enable before the client programs another device. */
+	readl(bam_addr(bdev, bchan->id, BAM_P_CTRL));
 
 	bchan->initialized = 1;
 
@@ -629,6 +633,7 @@ static void bam_free_chan(struct dma_chan *chan)
 	scoped_guard(spinlock_irqsave, &bchan->vc.lock) {
 		bam_reset_channel(bchan);
 		bchan->fifo_size = BAM_FIFO_SIZE;
+		bchan->config_initialized = false;
 	}
 
 	dma_free_wc(bdev->dev, BAM_DESC_FIFO_SIZE, bchan->fifo_virt,
@@ -655,45 +660,93 @@ static void bam_free_chan(struct dma_chan *chan)
 	pm_runtime_put_autosuspend(bdev->dev);
 }
 
+static int bam_configure_channel(struct bam_chan *bchan,
+				 struct dma_slave_config *cfg,
+				 const struct bam_fifo_config *fifo)
+{
+	unsigned int size = fifo && fifo->desc_fifo_size ?
+			    fifo->desc_fifo_size : bchan->fifo_size;
+	bool initialize = fifo && fifo->initialize;
+
+	lockdep_assert_held(&bchan->vc.lock);
+
+	if (size != bchan->fifo_size &&
+	    (bchan->initialized || !list_empty(&bchan->desc_list) ||
+	     !list_empty(&bchan->vc.desc_issued) ||
+	     !list_empty(&bchan->vc.desc_submitted)))
+		return -EBUSY;
+	if (initialize) {
+		if (!bchan->fifo_virt)
+			return -ENXIO;
+		if (bchan->paused || bchan->head != bchan->tail ||
+		    !list_empty(&bchan->desc_list) ||
+		    !list_empty(&bchan->vc.desc_allocated) ||
+		    !list_empty(&bchan->vc.desc_issued) ||
+		    !list_empty(&bchan->vc.desc_submitted))
+			return -EBUSY;
+		if (bchan->initialized &&
+		    (!bchan->config_initialized ||
+		     bchan->config_direction != fifo->direction))
+			return -EBUSY;
+	}
+
+	/* FIFO and initialization requests do not replace slave parameters. */
+	if (!fifo) {
+		memcpy(&bchan->slave, cfg, sizeof(*cfg));
+		bchan->reconfigure = 1;
+	}
+	bchan->fifo_size = size;
+	if (initialize) {
+		if (!bchan->initialized)
+			bam_chan_init_hw(bchan, fifo->direction);
+		bchan->config_direction = fifo->direction;
+		bchan->config_initialized = true;
+	}
+
+	return 0;
+}
+
 /**
  * bam_slave_config - set slave configuration for channel
  * @chan: dma channel
  * @cfg: slave configuration
  *
- * Sets slave configuration for channel
- *
+ * An optional peripheral configuration can initialize an idle pipe before
+ * the peripheral is programmed. No descriptor is advertised to hardware.
  */
 static int bam_slave_config(struct dma_chan *chan,
 			    struct dma_slave_config *cfg)
 {
 	const struct bam_fifo_config *fifo = cfg->peripheral_config;
 	struct bam_chan *bchan = to_bam_chan(chan);
-	unsigned int fifo_size;
+	bool initialize;
+	int ret;
 
 	if (fifo && cfg->peripheral_size != sizeof(*fifo))
 		return -EINVAL;
+	initialize = fifo && fifo->initialize;
 	if (fifo && fifo->desc_fifo_size &&
 	    fifo->desc_fifo_size != SZ_512 && fifo->desc_fifo_size != SZ_4K)
 		return -EINVAL;
+	if (initialize && fifo->direction != DMA_MEM_TO_DEV &&
+	    fifo->direction != DMA_DEV_TO_MEM)
+		return -EINVAL;
 
-	guard(spinlock_irqsave)(&bchan->vc.lock);
-
-	fifo_size = fifo && fifo->desc_fifo_size ? fifo->desc_fifo_size :
-		    bchan->fifo_size;
-	if (fifo_size != bchan->fifo_size &&
-	    (bchan->initialized || !list_empty(&bchan->desc_list) ||
-	     !list_empty(&bchan->vc.desc_issued) ||
-	     !list_empty(&bchan->vc.desc_submitted)))
-		return -EBUSY;
-
-	memcpy(&bchan->slave, cfg, sizeof(*cfg));
-	/* Do not retain the caller's peripheral configuration storage. */
-	bchan->slave.peripheral_config = NULL;
-	bchan->slave.peripheral_size = 0;
-	bchan->fifo_size = fifo_size;
-	bchan->reconfigure = 1;
+	if (initialize) {
+		ret = pm_runtime_resume_and_get(bchan->bdev->dev);
+		if (ret < 0)
+			return ret;
+	}
+	{
+		guard(spinlock_irqsave)(&bchan->vc.lock);
+		ret = bam_configure_channel(bchan, cfg, fifo);
+	}
+	if (initialize) {
+		pm_runtime_mark_last_busy(bchan->bdev->dev);
+		pm_runtime_put_autosuspend(bchan->bdev->dev);
+	}
 
-	return 0;
+	return ret;
 }
 
 /**
@@ -714,6 +767,7 @@ static struct dma_async_tx_descriptor *bam_prep_slave_sg(struct dma_chan *chan,
 	struct bam_chan *bchan = to_bam_chan(chan);
 	struct bam_device *bdev = bchan->bdev;
 	struct bam_async_desc *async_desc;
+	struct dma_async_tx_descriptor *tx;
 	struct scatterlist *sg;
 	u32 i;
 	struct bam_desc_hw *desc;
@@ -767,7 +821,22 @@ static struct dma_async_tx_descriptor *bam_prep_slave_sg(struct dma_chan *chan,
 		} while (remainder > 0);
 	}
 
-	return vchan_tx_prep(&bchan->vc, &async_desc->vd, flags);
+	tx = vchan_tx_prep(&bchan->vc, &async_desc->vd, flags);
+	/*
+	 * Once published, desc_allocated prevents an idle initialization.
+	 * Recheck under the same lock to catch configuration before publish.
+	 */
+	scoped_guard(spinlock_irqsave, &bchan->vc.lock) {
+		if (bchan->config_initialized &&
+		    direction != bchan->config_direction) {
+			list_del(&async_desc->vd.node);
+			tx = NULL;
+		}
+	}
+	if (!tx)
+		kfree(async_desc);
+
+	return tx;
 }
 
 /**
diff --git a/include/linux/dma/qcom_bam_dma.h b/include/linux/dma/qcom_bam_dma.h
index 32a321ca0043e3914aae625113bdcacade3f3f82..9760c20a3a8d6aa8ac84c881811c1aa9045fa6e9 100644
--- a/include/linux/dma/qcom_bam_dma.h
+++ b/include/linux/dma/qcom_bam_dma.h
@@ -6,6 +6,8 @@
 #ifndef _QCOM_BAM_DMA_H
 #define _QCOM_BAM_DMA_H
 
+#include <linux/dmaengine.h>
+
 #include <asm/byteorder.h>
 
 /*
@@ -41,12 +43,22 @@ enum bam_command_type {
  * struct bam_fifo_config - Per-channel descriptor FIFO configuration
  * @desc_fifo_size: FIFO size in bytes, either 512 or 4096. Zero keeps the
  *                 current size. Configure before initializing the channel.
+ * @initialize: enable an idle pipe during configuration, without a data event
+ * @direction: pipe direction when initialize is set; DMA_MEM_TO_DEV or
+ *             DMA_DEV_TO_MEM
+ *
+ * Early initialization requires an allocated, idle channel and sleepable
+ * context. Reconfiguring a pipe for another direction requires releasing it.
  *
  * Pass through dma_slave_config.peripheral_config with peripheral_size set
  * to sizeof(struct bam_fifo_config). The provider consumes it synchronously.
+ * This peripheral-only configuration preserves ordinary slave parameters;
+ * configure those separately without peripheral_config.
  */
 struct bam_fifo_config {
 	u32 desc_fifo_size;
+	bool initialize;
+	enum dma_transfer_direction direction;
 };
 
 /*

-- 
2.43.0

