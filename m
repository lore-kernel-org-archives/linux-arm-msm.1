Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854842;
	b=MS3yGz+tKYw2S0kb6mS0ZvnPSmWAveuhXbvT3J11dMAN2XZwsr3gkyh6JQ470DwrjaK0
	 Q6d8xfLVu3/v1F3+hyqN8KUjQggvOIscT+3VwnEEFS4xedLmD1FjOEP6qDcnSGiuMDvU/
	 Xbv0DFsdBL68E4Gan7cieA1qRmliAxHaimNtvTA3gnEmSI8BJn+HvGLgbSh4jEmc5T/ZY
	 jMSuXZBZYccdZvDa4LtvRy1guYUcoNRuI4EVWSPwRyUmnltW239ZJytyHTDbDIItJGh5o
	 jjTt6yxF2g11pOHXVvJ4uGIaY3Ci/smvNGCzgLvtnVkG5OePHwmSBBjbTz1bMbQMNAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854842;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9ucYSQv+4GNhLny/bAx7+sbD85ZoJK20hzO0WLkRecw=;
	b=IiIMp+6NfZP5sRJqEJTPNP9lEcdHouTxfn4/FRApHmLNQLE8wvezALLOHaRJFS1UAMFs
	 R9VKxzBrqiUYS1TaxfdgAcgFYDo+TwIf67h9lloAQILH3itfwNsZFrHJ+TmHqeRfcLn/o
	 zdPFIKoMyVXIyrRMYT+zg4pLxOfYx1KJK+v2OXjZR+eYySzb1Wszd/FgMIq+6tzPgZD5L
	 RS2u041FtkkX55c7VA74mUSn0lVmJy9rpCqHceQx0zem76ZTwdNHn7y+6iTSg7ergSPTa
	 kCPi+iZ7N3dSpgghMDr/oZnntxGsQxM07Aqls8xcrqIZvLa0DRSdvjo/a49MVSNLnSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OJtuDdoA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UBluT3GT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51A13606A337
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 12:07:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51A13606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OJtuDdoA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UBluT3GT
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVIxU096376
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 12:07:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9ucYSQv+4GNhLny/bAx7+sbD85ZoJK20hzO0WLkRecw=; b=OJtuDdoAlWw6JusD
	/pyOL8ieEogrKginqYhbgKhwo7akgq3RYNkiGGGqodwF+ZV0Q5fZP1r8i77jPZ1c
	lMI8s92ZwrXzOEkZMlauqmy/K5J26lOThnxGqBZQpgEDhI2JrzBHvXGC05REJB88
	UbEb2KUAQsS7oGwre3iCJ8AICT5CYRZhTG6aHhWvYHMDRq/HL0B1q7hI+IQLhRCH
	QP5nJyQVILYLfmLmNKsFaLVKT5ey5Jd86ljH2xjOJk7BbxXAbbTv/Jo6olbyS9sW
	/0XPXSkv6og5/lrRilgEm/3LJAndfgXYaeQDpzsuzfuGyi6FoBXhgBeoCtmaRC+t
	rUc0hA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2ah4hn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 12:07:21 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e28c8219d9so3014553b3a.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 04:07:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797854840; x=1798459640; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9ucYSQv+4GNhLny/bAx7+sbD85ZoJK20hzO0WLkRecw=;
        b=UBluT3GTI1mPhfBOb0ib+0in+b+7G0Ngr9AFX7xnrqP9X3hNywDu/JhZEQtPjCToyd
         eXakJv4hup4LHgByA+OM0RqCG0ugc4lNULyW8/3x7kioHR1XT/8gQFWAGDp38u9bjWkl
         eQ4+5M/hxDNjyF6wE99S9gWaE4blFXJH9IeS3YPBnfsDHyHmkxURSnJPXwZ/U3W+mLpw
         tv646ExggytpYVzSOEqJNJsfZOwKU/k3eX6zGP7XaOJ8prg5aCLOavAE6V+fSS8UI1LG
         dvjLQdrMbTY4bWwleg0sogn8m9YLzJ9H9QXowOHAsdCqYqgf94fImEMyaOxh02hMJFHa
         qckw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854840; x=1798459640;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9ucYSQv+4GNhLny/bAx7+sbD85ZoJK20hzO0WLkRecw=;
        b=LAuBlvSzs2m8RWMVFTCDOJSKFqB8YPLOkl1mlOrFdG0luESaPWS0oMLRyQO7p3z2k4
         7raZlJdI0II+5hojM/A0IWjce5UoG863XNugJiORm+oxoyD3P3f9iXbLCLCvU34V/EE6
         U6fxkqF50JYaSSudyHaE+09J7cr4S8zrqMQzkWR2z6QxD7tW7X9N4juWw6LL+B4f16WO
         py8VKu3226lIN2F7IUj7DSKFgCpmts8RC88C4Z0DslPaIs1JZkWkNUPv1UztIWyWyW7a
         sVpRGr0KloOxUbMQn1fsZcNbkc+2ThH5o4Ny2ymDZrXD4HvYT702feHJfvEy7PvSTca7
         6q8w==
X-Forwarded-Encrypted: i=1; AL+hErGP/W+fvEZ9hIPNex5vgOqFaPION3KeaFMXjWeRvSSvpfm3p2Hv8ZBLeQ5HAceklrQHdR1uZD8WKmjFTTWL@vger.kernel.org
X-Gm-Message-State: AB4q+uEdlwyfCNfWOILKGGOrNOLYmNqZMhdK01jqnQ8NZZefSPcXv4N9
	PZ08VmXMRmr2EpWr8SQTsM6CaPv3gvENai/khexblFlrrkF4a1WMk2AjKCrzBgnL0OrN+N+sHdk
	Rck+TkDz3SQgtkDw7YeyNJqX9CFlegto5Oqa6giFJ6xYRXIVP4kgjM/DViSRDGuahZq9J
X-Gm-Gg: AZFdTZc4WTh8qB8nMTLh3YDg/PS1cXdGFLZEZ0PB+ze+iQ9fD+MipHk9/pEG8q/Q4u+
	GBkfiWxc+ZZrMOty4wJFtAIAr5NgQIeh31rYw4M30V+S5F6iP5k3BfQ9gpNQXdrdl38aZbmKTUY
	02ccBTrLpAZwMddWLuy3TqJOdm6i0Ed8PaIze/4HZPyFQqVA9/JSPxdL8//qz0G57KdtO3xY9VK
	W4KJsGgh/O++T8/nLVSCuKAUuAj0XRVTAOQdyT2jDarS4zvtqHVU0s5D8aZA5SRvIRAKHvo1i8x
	jZxwFrd2UWQ/DHLlG4NVrf/aEVpXjI5sFIN3KiSOBpcxfneCysJYGuIxWjAkzx0bGqN4jakpB9m
	FrElweog0f+oXemISiANShu3chj56+V7ew+U36iJaNyf5kBDate98R2pgAXvdVoa2ylkhWRmxHM
	JXIsbRAMRWg/TvoL2/cJuOkxD8jH7x7hi6DYRHXXBmHZ9I5RpneeRNWJYs
X-Received: by 2002:a17:903:4586:b0:2f5:3da8:ddc3 with SMTP id d9443c01a7336-2f58cb3c4cemr53142055ad.3.1797854839936;
        Mon, 21 Dec 2026 04:07:19 -0800 (PST)
X-Received: by 2002:a17:903:4586:b0:2f5:3da8:ddc3 with SMTP id d9443c01a7336-2f58cb3c4cemr53141665ad.3.1797854839340;
        Mon, 21 Dec 2026 04:07:19 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52a056sm44711935ad.69.2026.12.21.04.07.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:07:18 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 20:06:32 +0800
Subject: [PATCH v4 7/9] crypto: qce: Bound AEAD input DMA to the programmed
 segment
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
Message-Id: <20261221-codex-qce-dma-bounds-upstream-20261201-v4-7-86b03b18ed33@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797854806; l=11136;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=iixYfzMSzCDUBMBnc2g+Fmg/dMjVUFrd7ubDSd+wVeI=;
 b=4RnOvhCNqHu/7JZ7zbnqmiPr4Giyd49GjzjPjA30/JcHCMNRZr78uANuA7lnNDoe0/rpf2CEp
 ELU0anFxHtGADJR8SxcR5mLTGoww3XpYDoXjihEZwGGC2X/KqitI78s
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfX99D/IRKSam1R
 P5+f9tMZxRJ4yugxusxDKB1ig3mDfKSb/s8/29mHQoc7QTbwfl3RJHx0Q/g8+2Z/ev32k+3r0Pz
 NT+G8XHh/y+cS6pHPgYgRK1KFSMJZF4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfX2agbsVgizy6g
 xtKU9Xdw8wH0PqPkDQEtnlRfTAcSr0VLHF+S/gt3+6NT6o9jD7g6mocnuX8HHjmTGPXwlknWaTu
 9DZxZRgX/DWpGz+hZtG9GWYvX0XVeBPLcs2PBMNRGc8JsTqlYOWn0zPvs4y5ts75jxN626dxODi
 ZAyZaEiluEaR4x2AhRCdYolJcTY90xfjWMQMEhrcXE0IJnYtlFQq27OUfMAyeq8X+KiEnm5xGxF
 gKisE9ko7o/TogQHZU23vL41xYX+sSdPuAjjt3AlEJZmccGI7SEOvAH9p7NfSm98CkxtA0sbgyY
 dcSVWvbRKcyMgDjhaFrv+z6nMqk7MGDRaSclgzPAJa2Rueu1dDmptwdmcQFueh5w4sxo0bwlpvr
 NDRRQh23Zuraiyma4s0TAEzEIXt4BJl/WfZv/ijZ9fj99MbLwiOA1S8r+EEAJITSy9/2ILx04VN
 nD+KBhnNqoOEFl/sgeQ==
X-Authority-Analysis: v=2.4 cv=RLkmjIi+ c=1 sm=1 tr=0 ts=6b291679 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=yo1XiXlaAfUvoAj9aJsA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-GUID: 0kqO-z_c0g6oC653odHJUHs5toUZs-NA
X-Proofpoint-ORIG-GUID: 0kqO-z_c0g6oC653odHJUHs5toUZs-NA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210030

An AEAD source scatterlist can extend beyond the programmed input,
for example into space reserved for an output tag. sg_nents_for_len()
counts entries but does not shorten the last entry. Mapping the list
in full can therefore send excess bytes to BAM and stall the request.

Borrow the source list when its counted entries already cover exactly
the input length. Otherwise build a byte-bounded source table. For a
shared destination mapping, derive a bounded DMA input view. Include
the input tag for CCM decryption, where hardware consumes it, and
exclude it for authenc decryption, where software verifies it.

Keep the input view in a separate owned table: CCM associated-data
preparation can already use src_tbl for the parent mapping. Bound the
zero-AAD in-place CCM decrypt path as well, and reject nonpositive
source counts and failed DMA mappings.

Use nonblocking temporary SG allocations rather than inferring the
dispatch context from a queued request's flags. Keep mapping ownership
and entry counts unchanged, and release owned tables and views on
completion and preparation or submission failure.

Fixes: 9363efb4181c ("crypto: qce - Add support for AEAD algorithms")
Link: https://lore.kernel.org/all/sashiko-outbox-242400@kernel.org/
Link: https://lore.kernel.org/all/sashiko-outbox-269749@kernel.org/

Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

---
Changes in v4:
- Borrow exact-length source lists instead of allocating a table.
- Use nonblocking SG allocation throughout the request preparation.
Changes in v3:
- Initialize SG metadata and keep input views separate from CCM parents.
---
 drivers/crypto/qce/aead.c | 151 ++++++++++++++++++++++++++++++----------------
 drivers/crypto/qce/aead.h |   2 +
 2 files changed, 102 insertions(+), 51 deletions(-)

diff --git a/drivers/crypto/qce/aead.c b/drivers/crypto/qce/aead.c
index 4a724c3d45f3cae653b4e1bcc37852265e6a5eb2..1f6477037029efe0c406f2dbcba0b19231765e09 100644
--- a/drivers/crypto/qce/aead.c
+++ b/drivers/crypto/qce/aead.c
@@ -48,18 +48,9 @@ static void qce_aead_done(void *data)
 
 	dma_unmap_sg(qce->dma_dev, rctx->dst_sg, rctx->dst_nents, dir_dst);
 
-	if (IS_CCM(rctx->flags)) {
-		if (req->assoclen) {
-			sg_free_table(&rctx->src_tbl);
-			if (diff_dst)
-				sg_free_table(&rctx->dst_tbl);
-		} else {
-			if (!(IS_DECRYPT(rctx->flags) && !diff_dst))
-				sg_free_table(&rctx->dst_tbl);
-		}
-	} else {
-		sg_free_table(&rctx->dst_tbl);
-	}
+	sg_free_table(&rctx->src_view_tbl);
+	sg_free_table(&rctx->src_tbl);
+	sg_free_table(&rctx->dst_tbl);
 
 	error = qce_check_status(qce, &status);
 	if (error < 0 && (error != -EBADMSG))
@@ -113,7 +104,6 @@ qce_aead_prepare_dst_buf(struct aead_request *req)
 	struct qce_alg_template *tmpl = to_aead_tmpl(crypto_aead_reqtfm(req));
 	struct qce_device *qce = tmpl->qce;
 	struct scatterlist *sg, *msg_sg, __sg[2];
-	gfp_t gfp;
 	unsigned int assoclen = req->assoclen;
 	unsigned int totallen;
 	int ret;
@@ -129,9 +119,7 @@ qce_aead_prepare_dst_buf(struct aead_request *req)
 	else
 		rctx->dst_nents += 1;
 
-	gfp = (req->base.flags & CRYPTO_TFM_REQ_MAY_SLEEP) ?
-						GFP_KERNEL : GFP_ATOMIC;
-	ret = sg_alloc_table(&rctx->dst_tbl, rctx->dst_nents, gfp);
+	ret = sg_alloc_table(&rctx->dst_tbl, rctx->dst_nents, GFP_ATOMIC);
 	if (ret)
 		return ERR_PTR(ret);
 
@@ -183,7 +171,6 @@ qce_aead_ccm_prepare_buf_assoclen(struct aead_request *req)
 	struct qce_aead_ctx *ctx = crypto_aead_ctx(tfm);
 	unsigned int assoclen = rctx->assoclen;
 	unsigned int adata_header_len, cryptlen, totallen;
-	gfp_t gfp;
 	bool diff_dst;
 	int ret;
 
@@ -233,8 +220,7 @@ qce_aead_ccm_prepare_buf_assoclen(struct aead_request *req)
 	else
 		rctx->src_nents = sg_nents_for_len(req->src, totallen) + 2;
 
-	gfp = (req->base.flags & CRYPTO_TFM_REQ_MAY_SLEEP) ? GFP_KERNEL : GFP_ATOMIC;
-	ret = sg_alloc_table(&rctx->src_tbl, rctx->src_nents, gfp);
+	ret = sg_alloc_table(&rctx->src_tbl, rctx->src_nents, GFP_ATOMIC);
 	if (ret)
 		return ret;
 
@@ -291,11 +277,45 @@ qce_aead_ccm_prepare_buf_assoclen(struct aead_request *req)
 	return ret;
 }
 
+static int qce_aead_prepare_src_buf(struct aead_request *req,
+				    unsigned int len)
+{
+	struct qce_aead_reqctx *rctx = aead_request_ctx_dma(req);
+	struct scatterlist *sg;
+	u64 total = 0;
+	int i, ret;
+
+	rctx->src_nents = sg_nents_for_len(req->src, len);
+	if (rctx->src_nents <= 0)
+		return rctx->src_nents ?: -EINVAL;
+
+	for_each_sg(req->src, sg, rctx->src_nents, i)
+		total += sg->length;
+	if (total == len) {
+		rctx->src_sg = req->src;
+		return 0;
+	}
+
+	ret = sg_alloc_table(&rctx->src_tbl, rctx->src_nents, GFP_ATOMIC);
+	if (ret)
+		return ret;
+
+	/* The last entry may include tag space or unrelated trailing bytes. */
+	sg = qce_sgtable_add(&rctx->src_tbl, req->src, len);
+	if (IS_ERR(sg)) {
+		ret = PTR_ERR(sg);
+		sg_free_table(&rctx->src_tbl);
+		return ret;
+	}
+	sg_mark_end(sg);
+	rctx->src_sg = rctx->src_tbl.sgl;
+
+	return 0;
+}
+
 static int qce_aead_prepare_buf(struct aead_request *req)
 {
 	struct qce_aead_reqctx *rctx = aead_request_ctx_dma(req);
-	struct qce_alg_template *tmpl = to_aead_tmpl(crypto_aead_reqtfm(req));
-	struct qce_device *qce = tmpl->qce;
 	struct scatterlist *sg;
 	bool diff_dst = (req->src != req->dst) ? true : false;
 	unsigned int totallen;
@@ -305,17 +325,11 @@ static int qce_aead_prepare_buf(struct aead_request *req)
 	sg = qce_aead_prepare_dst_buf(req);
 	if (IS_ERR(sg))
 		return PTR_ERR(sg);
-	if (diff_dst) {
-		rctx->src_nents = sg_nents_for_len(req->src, totallen);
-		if (rctx->src_nents < 0) {
-			dev_err(qce->dev, "Invalid numbers of src SG.\n");
-			return -EINVAL;
-		}
-		rctx->src_sg = req->src;
-	} else {
-		rctx->src_nents = rctx->dst_nents - 1;
-		rctx->src_sg = rctx->dst_sg;
-	}
+	if (diff_dst)
+		return qce_aead_prepare_src_buf(req, totallen);
+
+	rctx->src_nents = rctx->dst_nents - 1;
+	rctx->src_sg = rctx->dst_sg;
 	return 0;
 }
 
@@ -327,6 +341,7 @@ static int qce_aead_ccm_prepare_buf(struct aead_request *req)
 	struct scatterlist *sg;
 	bool diff_dst = (req->src != req->dst) ? true : false;
 	unsigned int cryptlen;
+	int ret;
 
 	if (rctx->assoclen)
 		return qce_aead_ccm_prepare_buf_assoclen(req);
@@ -335,15 +350,14 @@ static int qce_aead_ccm_prepare_buf(struct aead_request *req)
 		return qce_aead_prepare_buf(req);
 
 	cryptlen = rctx->cryptlen + ctx->authsize;
+	ret = qce_aead_prepare_src_buf(req, cryptlen);
+	if (ret)
+		return ret;
 	if (diff_dst) {
-		rctx->src_nents = sg_nents_for_len(req->src, cryptlen);
-		rctx->src_sg = req->src;
 		sg = qce_aead_prepare_dst_buf(req);
 		if (IS_ERR(sg))
 			return PTR_ERR(sg);
 	} else {
-		rctx->src_nents = sg_nents_for_len(req->src, cryptlen);
-		rctx->src_sg = req->src;
 		rctx->dst_nents = rctx->src_nents;
 		rctx->dst_sg = rctx->src_sg;
 	}
@@ -397,6 +411,27 @@ static int qce_aead_create_ccm_nonce(struct qce_aead_reqctx *rctx, struct qce_ae
 	return 0;
 }
 
+static int qce_aead_check_input(struct aead_request *req, int mapped_nents)
+{
+	struct qce_aead_reqctx *rctx = aead_request_ctx_dma(req);
+	struct qce_aead_ctx *ctx = crypto_aead_ctx(crypto_aead_reqtfm(req));
+	struct scatterlist *sg;
+	u64 dma_len = 0;
+	unsigned int expected = rctx->cryptlen + rctx->assoclen;
+	int i, ret;
+
+	/* CCM decrypt consumes the tag; authenc verifies it in software. */
+	if (IS_CCM(rctx->flags) && IS_DECRYPT(rctx->flags))
+		expected += ctx->authsize;
+
+	for_each_sg(rctx->src_sg, sg, mapped_nents, i)
+		dma_len += sg_dma_len(sg);
+
+	ret = dma_len == expected ? 0 : -EINVAL;
+
+	return ret;
+}
+
 static int
 qce_aead_async_req_handle(struct crypto_async_request *async_req)
 {
@@ -408,8 +443,14 @@ qce_aead_async_req_handle(struct crypto_async_request *async_req)
 	struct qce_device *qce = tmpl->qce;
 	enum dma_data_direction dir_src, dir_dst;
 	bool diff_dst;
+	unsigned int input_len;
 	int dst_nents, src_nents, ret;
 
+	rctx->src_tbl = (struct sg_table){};
+	rctx->src_view_tbl = (struct sg_table){};
+	rctx->dst_tbl = (struct sg_table){};
+	rctx->src_view = NULL;
+
 	if (IS_CCM_RFC4309(rctx->flags)) {
 		memset(rctx->ccm_rfc4309_iv, 0, QCE_MAX_IV_SIZE);
 		rctx->ccm_rfc4309_iv[0] = 3;
@@ -441,7 +482,7 @@ qce_aead_async_req_handle(struct crypto_async_request *async_req)
 		ret = qce_aead_prepare_buf(req);
 
 	if (ret)
-		return ret;
+		goto error_free;
 	dst_nents = dma_map_sg(qce->dma_dev, rctx->dst_sg, rctx->dst_nents, dir_dst);
 	if (!dst_nents) {
 		ret = -EIO;
@@ -450,21 +491,33 @@ qce_aead_async_req_handle(struct crypto_async_request *async_req)
 
 	if (diff_dst) {
 		src_nents = dma_map_sg(qce->dma_dev, rctx->src_sg, rctx->src_nents, dir_src);
-		if (src_nents < 0) {
-			ret = src_nents;
+		if (!src_nents) {
+			ret = -EIO;
 			goto error_unmap_dst;
 		}
 	} else {
+		input_len = rctx->cryptlen + rctx->assoclen;
+
 		if (IS_CCM(rctx->flags) && IS_DECRYPT(rctx->flags))
-			src_nents = dst_nents;
-		else
-			src_nents = dst_nents - 1;
+			input_len += ctx->authsize;
+		src_nents = qce_dma_sg_prefix(rctx->dst_sg, dst_nents,
+					      input_len, &rctx->src_view,
+					      &rctx->src_view_tbl, GFP_ATOMIC);
+		if (src_nents < 0) {
+			ret = src_nents;
+			goto error_unmap_dst;
+		}
+		rctx->src_sg = rctx->src_view;
 	}
 
+	ret = qce_aead_check_input(req, src_nents);
+	if (ret)
+		goto error_unmap_src;
+
 	ret = qce_dma_prep_sgs(&qce->dma, rctx->src_sg, src_nents, rctx->dst_sg, dst_nents,
 			       qce_aead_done, async_req);
 	if (ret)
-		goto error_unmap_src;
+		goto error_terminate;
 
 	ret = qce_start_dma(qce, async_req, tmpl->crypto_alg_type);
 	if (ret)
@@ -476,17 +529,13 @@ qce_aead_async_req_handle(struct crypto_async_request *async_req)
 	qce_dma_terminate_all(&qce->dma);
 error_unmap_src:
 	if (diff_dst)
-		dma_unmap_sg(qce->dma_dev, req->src, rctx->src_nents, dir_src);
+		dma_unmap_sg(qce->dma_dev, rctx->src_sg, rctx->src_nents, dir_src);
 error_unmap_dst:
 	dma_unmap_sg(qce->dma_dev, rctx->dst_sg, rctx->dst_nents, dir_dst);
 error_free:
-	if (IS_CCM(rctx->flags) && rctx->assoclen) {
-		sg_free_table(&rctx->src_tbl);
-		if (diff_dst)
-			sg_free_table(&rctx->dst_tbl);
-	} else {
-		sg_free_table(&rctx->dst_tbl);
-	}
+	sg_free_table(&rctx->src_view_tbl);
+	sg_free_table(&rctx->src_tbl);
+	sg_free_table(&rctx->dst_tbl);
 	return ret;
 }
 
diff --git a/drivers/crypto/qce/aead.h b/drivers/crypto/qce/aead.h
index 5e923db889b2f8bf625285b4c29af1bdd1724738..04a7e6ae6b4f5dc7a6780896b95dbdd42f70f983 100644
--- a/drivers/crypto/qce/aead.h
+++ b/drivers/crypto/qce/aead.h
@@ -33,8 +33,10 @@ struct qce_aead_reqctx {
 	struct scatterlist adata_sg;
 	struct sg_table dst_tbl;
 	struct sg_table src_tbl;
+	struct sg_table src_view_tbl;
 	struct scatterlist *dst_sg;
 	struct scatterlist *src_sg;
+	struct scatterlist *src_view;
 	unsigned int cryptlen;
 	unsigned int assoclen;
 	unsigned char *adata;

-- 
2.43.0

