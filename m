Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854826;
	b=zOenFaVyqXLFfz4VzSojFAr+sywyRy4ZSUO/6rAHmccgd7jw16V+/X0ErsOMU9WrMMUF
	 BJLGJj2EENgXerq/Rn6E8RWcdOqFHHAIXbtCmCNyXewywFk5/AODWnMNP7TCZNe6GC9P0
	 02zy0qUC7zm7Hjzs9UUD5yfVAuKNyWVKKEVl3/vlUN9kctPdyXtox39pObGsuIuc2LLHF
	 vTgGR5dIZAIXIZlbkLDspu3QBefAtpgYycPPE77z+DM7Qjh3XvEamFMigWxB6/qyRfTeC
	 xGhWBGAJXqYWUdvcOm6ctq9gGEgQtSFQMklkyzR3lTv5gtEF8nSuF8fsuZ7k3ZFQ9Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854826;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=USu/9F0LLIdaNnzc5RZ1a6UtwUndWC/otvqEaR+4Nhc=;
	b=rZyEZQaupvVq/NufyrW/Qn7ryWfsNyUri4/4xkcFxKro/XZ43Qn/uOUPVzVsIuOmKCK2
	 OAinvE0NviT9A5vlijtquJk9CUpd7PUuH9CKOJKdvz1annfa+FOMKif/g/hyb4AXEZ2+p
	 nTl45ROyDQt3rSXUmGZ4YOAT9tCpaF4iRBMBHKutcEGAHNwMjk9kEiQ22Mn5iKjf7nhP4
	 E81hqmU2lLMsLXXp6nSOmLNI4OtljD9e9A1YiS7dUOTzA9zXf4kB+TXP0tiHzje5IaBwr
	 x/VE2lfxAK5DvigE/0j7RrfcliMYNitrZaQCCxVYkAvJiOr80zWIGHqCjc69MMWQQSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="PQvBY/2z";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gpFj+MuS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E13ED606A335
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 12:07:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E13ED606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PQvBY/2z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gpFj+MuS
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVA8f2349932
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 12:07:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	USu/9F0LLIdaNnzc5RZ1a6UtwUndWC/otvqEaR+4Nhc=; b=PQvBY/2zRJ08ogf/
	1U0iEDJ27YrFvcjX1X252vR/5Nn91ncCwy7EcF6rJyrxyZMWyPvMcQW6cex7R/Ol
	76qc/6nRdaL8Tqq9LMmZhfd4YWVhzK7MAnuaWywCpjyHmiQiZT99H3yzy1LoDIiR
	79x8o4dC6tKWv6TTxGNa6WukteZlMC+4HXNLyLNppFKH7SRgH57kWJ+QsKNFpF3v
	laNegf6pLre4gd6UDGR1NUwuaFMI4pRRI7+pwmiiBu/K8WrFwcZ+lZFASMEJgmgn
	JnNPDPabnxcfMbEekLttUfvP0Te7jEfDZprOZnZ5rt54ErFRrfPa3fSRkj1zhUGB
	ujjXzg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j93v4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 12:07:04 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f71af31576so11295965ad.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 04:07:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797854824; x=1798459624; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=USu/9F0LLIdaNnzc5RZ1a6UtwUndWC/otvqEaR+4Nhc=;
        b=gpFj+MuSTQk/80Vku7ZkJm3Z6dfoA85k0bioLxqFR3rMfYZjzCOGjnI0cU7ENkHRZs
         D2hcfuJWSwAYvFsKjWQ07id4o0NBKyogdtGenR14XMr3qF2fGBztcTOpF60w6kXBpopy
         k/Uqj1YsbQo9AQ/dJBUAKb9q4rxeS1OU6/g3z1N4u7z3EhNcmcClRPiqx+/IHxXC6SMO
         SHLdZP6PhACc6Gsc3cPpUAMfY6LDf0ipZyh0KfBWfVyrwxBIJthPDIGu1pkvV60TQFRT
         d5Cr4PIG/a4edNi8g2dlcZvHgfmST0//G0wRIGQZusMM2pbP29BsRkWFVByuIAm5tbrG
         H7cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854824; x=1798459624;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=USu/9F0LLIdaNnzc5RZ1a6UtwUndWC/otvqEaR+4Nhc=;
        b=dn0Ny9w7utxBZLHIiOsRWB/afxRWZ/37BmWV1UjIq7Bsbci1rSA+v0qfxXfvhOOJc1
         GfH9O6uiQGT1lMXL5BIoPO3tktmfJRHm/IKakRIvROApTRurg9roD0E4GUi+Rn3jwbwM
         TJMiv1wxmJcCxemo0mJUFnsZD2+RKafXdFLiedOrOy1DP9p2IUlDCMQsZ8cO3gONKB/d
         VaKiJ1NJv+l/h4CBeXjyzxGU80onOAeUAuDwmW1wYy1+jyr5qYJk5WI0BaECGHsKev3T
         ik+1aD5HOJbt/a0rbOBggcZdpJyvnCdG5Ok1rOSrbQBijusK/ZucdH5iaR9uULlj7Z0c
         UKaQ==
X-Forwarded-Encrypted: i=1; AL+hErGVBQ0ib/qpOQngUfvejqrQlk9l7pEJ4flFgyymu5Cs2EppL6lyE8KEimTeyQbOTs4TtFimniJq00Kk+/Ff@vger.kernel.org
X-Gm-Message-State: AB4q+uHlTw+nI2yG2TyB3OKl/jNZMImlWoLl8S7npFkOMVEtHo2zlZo9
	MtKp9PLnKG899lq+KAbozE+brp8mnV/tAsRR9sR2g4GciRqpRI26Tht6GjZBFgaxzmspwgFVlsB
	c3reUbI0SwTLMihD7oubfTev8YaFO/ypbheQYFeRRTyeC282xFuuEtAfMYGC3X/BYOi/O
X-Gm-Gg: AZFdTZc9r/sJAbdNyuO5s91EckC95o+x5HaOKJlh6uFVR/OltAYwd8Zuj2SpD83hkfi
	VQk7q+XzovWliG6akiTHIQh5cKxukut+rKzQifi4KYwJPlxalXOUGEORGQMmgc+oXlUXFw0ody2
	ie4ZMd4bxWNuRA2dmdp0NRLp2QSpGBZTj0rld9l5gaAi0ovMBT2Lz/YVhWS+5MlsWoUJ//eHElL
	Zx8U1+n9MkNZ6duq8MkQ3tEwbIBcEa/daIILrguyOqIuFqn8GnPHq5Qfeeu1PqRK6ig88URLUTe
	rUV6pLGho47UveRNGO+Y109XFbnR4RRddG3W7D7qGcRkx+3g0md90WaUWQmdoDEa7O+SnwbYZaz
	lvq3erZ2afUCTK7e7MAjmjQWuAbkaLaQenJkf4nSaMgD+4sQ6ffWSyKgi1HIgVR6vHMVUDX3Ahx
	Ut8FBPke0Ri1Tmr0Bh585SSlNtovzmDvuVD4gWEqm4jPccJVRUWGwtoFhM
X-Received: by 2002:a17:903:983:b0:2f7:2a25:633a with SMTP id d9443c01a7336-2f72a256606mr24777105ad.60.1797854824064;
        Mon, 21 Dec 2026 04:07:04 -0800 (PST)
X-Received: by 2002:a17:903:983:b0:2f7:2a25:633a with SMTP id d9443c01a7336-2f72a256606mr24776575ad.60.1797854823384;
        Mon, 21 Dec 2026 04:07:03 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52a056sm44711935ad.69.2026.12.21.04.06.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:07:03 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 20:06:28 +0800
Subject: [PATCH v4 3/9] dmaengine: qcom: bam: Initialize idle pipes from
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
Message-Id: <20261221-codex-qce-dma-bounds-upstream-20261201-v4-3-86b03b18ed33@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797854806; l=11547;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=Ve2W3OP1MCxYIhYYh7UDCYPsPX84JAFrPpOCPix4Mhw=;
 b=QHVqiUO3akYkRUV9boIQikQlD41rhmosaXlkABNibTUdsioaZ1QXSJpcoYMTvGOHBOuxd3WqW
 PSwoKpJa9ZpDhHZ0E1BheBRDaKBjL2oplOsxKFU3BUmeMSyk/d38f9K
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfX3D05/aCgqCLj
 ABlpmyo36nuJ70ZEry5dGqKNRpWSi/ieY4oK/vwdSzWNGsEy+wdrIIO6IJ3nipGfxVjMCXkADRT
 KOwZyN6ZzOmRw0/AdSIMzE60V5vGdts=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfX2uyQ+/hrl8lA
 5EZCkWNlivJJwUyiIGByfYO9ok8FZaZ6AfoMZtNYrv5rJ/EXa+ARp/r56yk17W961mnx2QJ5Gc5
 THh7YeymGvclkY9D8kXx55ywE5y7JXzld5n2e8wNfuqDZBDZsuQcEBia7SS+tPtVlXOvDCQmlUV
 vQV5aTcKWbGxMz1bMJpdhpwzaIKP+I9XDecynaBDB2y350+ZN1RDanzIkaCUEyQCi+CF/JhNWAc
 VeovB/88fkRLkOjjRWIwlj1+j994nX7L0cG+n8fd/2Rksdny16DHfMdaxBPVv9NnImzIbbPyXON
 X5nYe06CUUIOClzqx3PAk8uYKLCEie6mfUv6bQWxaCzbBGZT1BxOA6gLSvl8vzijuKDafxlkuMs
 dfC/clXGbWVXVBD6xZpEC/I9SxhZRBjq9x4T5cqpuDEIF7406Fq2gYMYAize/XqpNosMTgKOGy8
 7lW4LkolGdHfwSQvp2g==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b291668 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Tjp9F6KAytEq2yQ_odMA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: ll_x6VUg3CJQnxa5hniFncIrgX08j9z0
X-Proofpoint-GUID: ll_x6VUg3CJQnxa5hniFncIrgX08j9z0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210030

BAM initializes a pipe when issue_pending() starts the first transfer.
Crypto6 needs an enabled pipe before programming the crypto engine,
but data descriptors must not be advertised until that programming is
complete. Preparing and submitting a software descriptor does not
initialize the pipe.

Allow an optional peripheral configuration to initialize an allocated,
idle pipe without issuing a data event. Take the runtime PM reference
outside the channel lock and read back the pipe-enable write before
returning to the client.

This peripheral-only configuration preserves ordinary slave settings,
including when it only requests a FIFO size. Clients configure those
settings separately without peripheral_config; that ordinary path keeps
its existing behavior.

Validate the fixed direction and publish the descriptor under one
channel-lock acquisition. Use a locked virtual-DMA preparation helper
so a rejected descriptor is never visible to termination, and free it
outside the lock. Reset the paused state with the hardware pipe.

Link: https://lore.kernel.org/all/sashiko-outbox-269748@kernel.org/

Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

---
Changes in v4:
- Validate and publish under one lock using vchan_tx_prep_locked().
- Remove post-publication descriptor access and the second lock cycle.
- Clear paused when resetting the pipe.
- Explain the peripheral-only contract in the permanent description.
Changes in v3:
- Add BAM readback and direction validation; preserve slave parameters.
---
 drivers/dma/qcom/bam_dma.c       | 109 +++++++++++++++++++++++++++++++--------
 drivers/dma/virt-dma.h           |  34 +++++++++---
 include/linux/dma/qcom_bam_dma.h |  12 +++++
 3 files changed, 128 insertions(+), 27 deletions(-)

diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index d8d99797c898cbdf052e29189249987e941c787d..b52ee3b49dae6fe45f520dbedcaf5db6bbc59c24 100644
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
@@ -519,6 +521,7 @@ static void bam_reset_channel(struct bam_chan *bchan)
 
 	/* make sure hw is initialized when channel is used the first time  */
 	bchan->initialized = 0;
+	bchan->paused = 0;
 }
 
 /**
@@ -564,6 +567,8 @@ static void bam_chan_init_hw(struct bam_chan *bchan,
 		val |= P_DIRECTION;
 
 	writel_relaxed(val, bam_addr(bdev, bchan->id, BAM_P_CTRL));
+	/* Complete pipe enable before the client programs another device. */
+	readl(bam_addr(bdev, bchan->id, BAM_P_CTRL));
 
 	bchan->initialized = 1;
 
@@ -629,6 +634,7 @@ static void bam_free_chan(struct dma_chan *chan)
 	scoped_guard(spinlock_irqsave, &bchan->vc.lock) {
 		bam_reset_channel(bchan);
 		bchan->fifo_size = BAM_FIFO_SIZE;
+		bchan->config_initialized = false;
 	}
 
 	dma_free_wc(bdev->dev, BAM_DESC_FIFO_SIZE, bchan->fifo_virt,
@@ -655,45 +661,93 @@ static void bam_free_chan(struct dma_chan *chan)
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
@@ -714,6 +768,7 @@ static struct dma_async_tx_descriptor *bam_prep_slave_sg(struct dma_chan *chan,
 	struct bam_chan *bchan = to_bam_chan(chan);
 	struct bam_device *bdev = bchan->bdev;
 	struct bam_async_desc *async_desc;
+	struct dma_async_tx_descriptor *tx;
 	struct scatterlist *sg;
 	u32 i;
 	struct bam_desc_hw *desc;
@@ -767,7 +822,19 @@ static struct dma_async_tx_descriptor *bam_prep_slave_sg(struct dma_chan *chan,
 		} while (remainder > 0);
 	}
 
-	return vchan_tx_prep(&bchan->vc, &async_desc->vd, flags);
+	/* Validate the fixed direction before publishing the descriptor. */
+	scoped_guard(spinlock_irqsave, &bchan->vc.lock) {
+		if (bchan->config_initialized &&
+		    direction != bchan->config_direction)
+			tx = NULL;
+		else
+			tx = vchan_tx_prep_locked(&bchan->vc, &async_desc->vd,
+						  flags);
+	}
+	if (!tx)
+		kfree(async_desc);
+
+	return tx;
 }
 
 /**
diff --git a/drivers/dma/virt-dma.h b/drivers/dma/virt-dma.h
index abf2ae737c30cb3ef4485cb246868b3dfc305cdf..1423b02c53e37fe4d8099c9bce945c80c7edd70b 100644
--- a/drivers/dma/virt-dma.h
+++ b/drivers/dma/virt-dma.h
@@ -53,15 +53,19 @@ extern dma_cookie_t vchan_tx_submit(struct dma_async_tx_descriptor *);
 extern int vchan_tx_desc_free(struct dma_async_tx_descriptor *);
 
 /**
- * vchan_tx_prep - prepare a descriptor
+ * vchan_tx_prep_locked - prepare a descriptor with the channel lock held
  * @vc: virtual channel allocating this descriptor
  * @vd: virtual descriptor to prepare
  * @tx_flags: flags argument passed in to prepare function
+ *
+ * vc.lock must be held by the caller, allowing state validation and
+ * descriptor publication to share the same critical section.
  */
-static inline struct dma_async_tx_descriptor *vchan_tx_prep(struct virt_dma_chan *vc,
-	struct virt_dma_desc *vd, unsigned long tx_flags)
+static inline struct dma_async_tx_descriptor *
+vchan_tx_prep_locked(struct virt_dma_chan *vc, struct virt_dma_desc *vd,
+		     unsigned long tx_flags)
 {
-	unsigned long flags;
+	lockdep_assert_held(&vc->lock);
 
 	dma_async_tx_descriptor_init(&vd->tx, &vc->chan);
 	vd->tx.flags = tx_flags;
@@ -71,13 +75,31 @@ static inline struct dma_async_tx_descriptor *vchan_tx_prep(struct virt_dma_chan
 	vd->tx_result.result = DMA_TRANS_NOERROR;
 	vd->tx_result.residue = 0;
 
-	spin_lock_irqsave(&vc->lock, flags);
 	list_add_tail(&vd->node, &vc->desc_allocated);
-	spin_unlock_irqrestore(&vc->lock, flags);
 
 	return &vd->tx;
 }
 
+/**
+ * vchan_tx_prep - prepare a descriptor
+ * @vc: virtual channel allocating this descriptor
+ * @vd: virtual descriptor to prepare
+ * @tx_flags: flags argument passed in to prepare function
+ */
+static inline struct dma_async_tx_descriptor *
+vchan_tx_prep(struct virt_dma_chan *vc, struct virt_dma_desc *vd,
+	      unsigned long tx_flags)
+{
+	struct dma_async_tx_descriptor *tx;
+	unsigned long flags;
+
+	spin_lock_irqsave(&vc->lock, flags);
+	tx = vchan_tx_prep_locked(vc, vd, tx_flags);
+	spin_unlock_irqrestore(&vc->lock, flags);
+
+	return tx;
+}
+
 /**
  * vchan_issue_pending - move submitted descriptors to issued list
  * @vc: virtual channel to update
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

