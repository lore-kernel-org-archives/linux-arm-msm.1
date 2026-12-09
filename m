Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841623;
	b=Fv83++pfcDEGdq3AeqVQkU1S9njnXnQpBVBPearGIua3JN+BkKyPiCkxOrURanWzztC3
	 p/OJXM3hmmTJ+rWhHsqgtPAWmODnfjLCOAdw37dl7vZxXPf2QSScFG8EN9b+m2IJPRKHs
	 aMnQ9PraB1oTkNgpRlyB3sKa1vvWweECfk1G/+c3Ze61IE9ut8m2J9PB1RSgNe6On3tlt
	 Bhx7ZT6RRGsuDXoZi6TeeU8SNsvAQeaUNUcMcC8Q5fjYflunOcidNY0GuBGEvzNx7zcnr
	 HBCF2B3cWAqck9svqy885h9X6vVhNKtUt1dHjj8G+qIVaID3qGdg5Xs5Ccsk1GRTMww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841623;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5/kBbC/R7DKn7CbPLtGEC7BU+CJMb/TXvW2G1E30Fs4=;
	b=QLKfMt5RHNIdmeTTEa8i7feSd60Af0sR/C/jlVQFFBygefgVNm5Erx9xR1qev9c6rxWd
	 hq1+SrkceC5OpXI6Om4QXMm/vtKFqe1PR5tU1SVFkLxu6t3irTGEnPbpD24T+RifMXzqy
	 3tKIrQ1MLZu8tindQhaFhVcogvnklcdpRO7nW/eH9BTX5NGqRwELXmyZ5q1bxdOK9Dy1+
	 +ImnGn0eXaB9hZyqny/rDoHGBI9FDUOiyj5MiAnkyx9JztVN1W5thR7meruWMf4YYO++c
	 FFGVthG0g2skz7ToGAn0QtS+M12H6C81gkHV7mEIsFBau+bh/Bh9WzALVs49nHLVonQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ISPQSAOq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B4gTMfPi;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18E99606A681
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 18:40:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18E99606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ISPQSAOq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B4gTMfPi
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9GcUWH1062884
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 18:40:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5/kBbC/R7DKn7CbPLtGEC7BU+CJMb/TXvW2G1E30Fs4=; b=ISPQSAOqElsHB7rN
	NrjMhVA5NTTgPp9oONnM1Af79ufl1/4DtQ887pqL6fTu6htKZtkgFOKss3OZAK5s
	luBNUPPM08KeJNYVeluBdg+x2fNnwYfJOOYd/H5Ud6TeIbwui5Yyop+wiGw7TYw7
	JClOOUlmfv//3NiciixhkgwOEEBIEg8EfzrgKUA9omK6TuWcCZD5uPtmVRzL1uzB
	F2NPu2WQ0GgRvi2ER+WC8DtC8dH0b4K5G1FLATlcNLQO6UCh7c36yVAl8cJ5KsjW
	DDtiBkExpU7sYDx+7UU7NJf2/ZTZSXkqK3F29Ng5A47NymA6w+WRkd6gfiK7sYyf
	t3ke0A==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqt7yx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 18:40:21 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e2f8d587a0so1028608b3a.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 10:40:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796841620; x=1797446420; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5/kBbC/R7DKn7CbPLtGEC7BU+CJMb/TXvW2G1E30Fs4=;
        b=B4gTMfPiafKlC4GxF5HgNVhSFYvtWRxgONZ+k1vmW+sh7zGRacct6XpCtqEXPpZfVr
         /zeWSoUVcxPQuMwDcL9HAX0UQUFY+y/lhdJSW5fBwTBjITMW0C9Q55JyvGq9MusFOtXx
         x9VWZ5hGuxVaprWYlLtJESkmqj9UzWaMdW485iCCkzQr8r5WQK9nLXZLIIHHh82I254d
         kKBIYH42C5C1Z2ALNxmKvorNMj3ktjf+E8lphYhQqnffpBaXO6A7TvU3gOWtd/O/A5R/
         2L7f0hwjB4kYMJxtcauB29VUAcyuRzkrWcw9qp6fMs91bq6KZnz1LE6NGnEKcf3Lr4WJ
         9fEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841620; x=1797446420;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5/kBbC/R7DKn7CbPLtGEC7BU+CJMb/TXvW2G1E30Fs4=;
        b=esIHyroV4mX7QqUR+UmEuG0XvKiCLDXSA2vfJUts1326gEJTSo1Hf/mTrJW/v9UPdj
         FzHa7SxbHM25h5CQ4dBUVIUdpyePr9Qf3jCYac+sOFIVO5uttAl2/ivOyNxp75ai7MsJ
         aWqIe0IoNIG2+gTv4rLv53mI+Cn0h5Hjl3nV5hkAoOgtPDxYsByf/HeD8rHors+JdD9O
         7rD1PQhnauhtfgYTr715oJq/QFNO31y7/hbsvtyimxlbs4J9R4y0FLqeNOkJ0zC/jmdw
         tIiXZKbdXFQCZjBD4v8BZfKMpLTtipSYJUEwsI1HkOY8g8+jWNfgN8T6TnGtk6IW19JN
         Rkfg==
X-Forwarded-Encrypted: i=1; AL+hErGStY27yn1eMBzWpIEsJp3TmRJGjx6WFnN65H+IzmayyUmZrV8x8EjeUNJHfv5R5HmkaZWvA2ZuInycNY71@vger.kernel.org
X-Gm-Message-State: AB4q+uFwwlPsLeFYDkXOQb63a9JSF9R1HAyHwGiu0JdSRpoXhack0w7u
	PnMbQMoAGW3e7DaEuHoveGA4TMWrlAEM4gCToejGv1JETbjb6hHv+qp9yB+2MO1HTz4df56B/SC
	AZpUXxU6UilDnHpQor7/TMEFzq1Gh3iXDwNGOmrAhykwSUJ1yearCLt5VVuhZy5Od0YPX
X-Gm-Gg: AZFdTZd7WS6FDRfH4RvppaD6WBaiHhiOD6cPh0p52qRkJ380aeab0Hd7B44cXyIY4/G
	5PWZCn5/telSP8MksyBzky+QAg1yo1F42uinFCwl93nvYGvfmsGMbhi6BjZlj0cPybc0HyRBSdG
	44sMfHd4AHEaz46aEoBecdnMpVZ5QxtMNPS2eagV1086/p4/kS0o8toM0QJKooFwpL7f+o/OSZ8
	5J/xYJmVgvhDWF//ZsiX2RzELJogODbZUFYVW6orf4Dms6mZlUorbRK8CwCkFRbC1q7/Dk6BgLf
	aodV47IIdfjAE7QHmaEc2RjuZakV+qX03mehlSMr22iH5qysHcMjLeVgMY20PI0H2dX01NieUfO
	+7l8ziHiEx2SmqWFtAdOUkkCr8ESHV2BEzRpt5UcSi7E8Mw+u15XSniPkFFBTdob98tX6DYOLx4
	O62B/angt+2SH7U2qjRexwVrnmZuE1+smD2QE2fraUIxcJUA==
X-Received: by 2002:a05:6a00:140b:b0:8e1:4377:87ec with SMTP id d2e1a72fcca58-8e4ff5dee31mr4176359b3a.27.1796841619562;
        Wed, 09 Dec 2026 10:40:19 -0800 (PST)
X-Received: by 2002:a05:6a00:140b:b0:8e1:4377:87ec with SMTP id d2e1a72fcca58-8e4ff5dee31mr4176326b3a.27.1796841618938;
        Wed, 09 Dec 2026 10:40:18 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fcd79224sm2299191b3a.56.2026.12.09.10.40.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:40:18 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 02:39:31 +0800
Subject: [PATCH v2 3/8] dmaengine: qcom: bam: Initialize idle pipes from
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
Message-Id: <20261210-codex-qce-dma-bounds-upstream-20261201-v2-3-0031e63a95bc@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796841602; l=7291;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=IEm3XAr7has+r3CcKTJGavsG8GhT9sQTDf98AE9h3O0=;
 b=g0caE6vgeECyH2XNiNbCM07pVOwxanBIANLln1oXGGL6DOiCNsLSoMNmH1qLTucf+pJqq3Mhp
 caTsGKcihnhCvySsnWReGQPLKVXCwHB0qHYbKQCIHjTL2fVpde4bnsy
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b19a095 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=gFbwwxaJVrQrICySZmcA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MCBTYWx0ZWRfX4miMCTaRvEU/
 4lKzZJJObgN3DtrGKF9Hl/FjqIv/CFNcUG+Nt2DWEfhGLRaHgOzKYVA2ROHMux1Tnt4ZaIvm1p3
 I5m7m6hQUf5cxr2alhEzQRRU9NwgSNw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MCBTYWx0ZWRfX0/pB6L6ETiwZ
 YnMnItXl5qJYBPzJMJTlodcSqFqmOTyq1gqraK3DxyM8npvNAwjhqS6DrNxNhsFaKbL5kEC6Xqb
 wYsl2Zilyk/ubwxh2fB1JqWU4ssA0iG0xTAN0nJMtVVg7+Ne9vl6WbEsP8hHuOefHaRd2OnA6yW
 qEISBPE93TOM95atd6EiXSrqpc+9MJvqZFQApvDdkHXxCYOWRhnYu1SBqbPXMigOXdhYXJjJHSJ
 mkOS2gGvZSVJgLRpsx03RWUcEDO64BWBLgOp3fQBEWCSdVxaby3yuWHom1O5KiLGHSChPh0fR2Y
 DhtoTwOBjuruzZ1ZfqtBKin2bvb1XpSHqqVH9SyrmWuIsGHZQi63IG9OG7y6Qp8TLKv9db2G+si
 jOK7nRw4ykbR6B8qRtyXJJNzGjbFCINtjEYTEQakANEy0VMj098I7c9MGWmSWtT2uwX0iFOpRtu
 S4pe53+A7Wd4duClS7A==
X-Proofpoint-ORIG-GUID: iJMeDJVu8eAaxSqQbBz5IJMRNAQjqTp_
X-Proofpoint-GUID: iJMeDJVu8eAaxSqQbBz5IJMRNAQjqTp_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090070

The first issue_pending() call initializes a BAM pipe before advertising
its descriptors. Crypto6 needs pipe initialization before peripheral
configuration, while data descriptors must only be advertised after
that configuration. A client cannot satisfy both requirements through
issue_pending() alone.

Add an optional peripheral configuration that initializes an allocated,
idle pipe without advertising data. Require sleepable context, validate
the requested direction and reject busy or incompatible pipe state.
Take the runtime PM reference outside the channel spinlock and release
it after configuration. Consume the optional configuration synchronously
rather than retaining the caller's storage.

Clients that do not request early initialization retain the existing
behavior. The following QCE change uses this option for Crypto6.

Prepared with assistance from OpenAI Codex.

Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
---
 drivers/dma/qcom/bam_dma.c       | 94 +++++++++++++++++++++++++++++++---------
 include/linux/dma/qcom_bam_dma.h |  8 ++++
 2 files changed, 82 insertions(+), 20 deletions(-)

diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index d8d99797c898cbdf052e29189249987e941c787d..b0f0b6135a06a4afd37ae0793ac5ca6e1355191d 100644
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
@@ -629,6 +631,7 @@ static void bam_free_chan(struct dma_chan *chan)
 	scoped_guard(spinlock_irqsave, &bchan->vc.lock) {
 		bam_reset_channel(bchan);
 		bchan->fifo_size = BAM_FIFO_SIZE;
+		bchan->config_initialized = false;
 	}
 
 	dma_free_wc(bdev->dev, BAM_DESC_FIFO_SIZE, bchan->fifo_virt,
@@ -655,45 +658,92 @@ static void bam_free_chan(struct dma_chan *chan)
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
+	memcpy(&bchan->slave, cfg, sizeof(*cfg));
+	bchan->slave.peripheral_config = NULL;
+	bchan->slave.peripheral_size = 0;
+	bchan->fifo_size = size;
+	bchan->reconfigure = 1;
+	if (initialize) {
+		if (!bchan->initialized)
+			bam_chan_init_hw(bchan, fifo->direction);
+		bchan->config_initialized = true;
+		bchan->config_direction = fifo->direction;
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
@@ -724,6 +774,10 @@ static struct dma_async_tx_descriptor *bam_prep_slave_sg(struct dma_chan *chan,
 		return NULL;
 	}
 
+	if (bchan->config_initialized &&
+	    direction != bchan->config_direction)
+		return NULL;
+
 	/* allocate enough room to accommodate the number of entries */
 	num_alloc = sg_nents_for_dma(sgl, sg_len, BAM_FIFO_SIZE);
 	async_desc = kzalloc_flex(*async_desc, desc, num_alloc, GFP_NOWAIT);
diff --git a/include/linux/dma/qcom_bam_dma.h b/include/linux/dma/qcom_bam_dma.h
index 32a321ca0043e3914aae625113bdcacade3f3f82..7614320b3cf6276d67f36f308a9388258cf33771 100644
--- a/include/linux/dma/qcom_bam_dma.h
+++ b/include/linux/dma/qcom_bam_dma.h
@@ -41,12 +41,20 @@ enum bam_command_type {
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
  */
 struct bam_fifo_config {
 	u32 desc_fifo_size;
+	bool initialize;
+	enum dma_transfer_direction direction;
 };
 
 /*

-- 
2.43.0

