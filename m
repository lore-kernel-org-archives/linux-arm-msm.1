Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796093713;
	b=dBTKxDkFk5vUpA8S9crnsi2UKPywUhyHN6U39+D0sBtDkpB4QfU4aCPmDZhy8jRSpSBh
	 KcbW+6k3gWTs12OUKbkpmVkEqp2UpBflqdAYXjxnofrtPZUnYNCOSznVFjOKNKY8X2Ghk
	 hzmJh6mfTLQiG7QWxG4c1W2+OSIK3/7zhNukMFLbNmHGYQEnQH5Te2l1LehStomzrpJdy
	 NEcTMfmZjkQ+yXCFU4x2oNRbpfoXJHTheoLhXMl6Slrw71QOnVukkH7oXcvW2Db9O3yq5
	 xc/Txr5usgheRO1UwqoavWs5vi7IXFIzSxVZPwE2KeS8QWbOmw1bttR6MHAvetdQ4pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093713;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BnTwk6zexg1fTeMTSCRT/YdKybzcdo6ownFMZ/0SSuI=;
	b=WWPbSZ2xMWeUzlKp/wHx7IipvkSmPo6FxiM4bjxpU0XgVirFW32VERrJ2UBWfFs/2Ij2
	 5M/MOof8YR0cvjxp/QT2j3Z+Ky7ZvgYxzwT/N5s+yAwHUo0p6ycckr+A8Tt3h1byqGsbk
	 YO05p8eMVERWB9fBWWhZ0jDF89qgOJH2db2yMGwq1crpjMFqYIXSlD4vyMvNUhRYNM6at
	 yO0/d9flpvrBw+HEQTnTuiqj/X37yGz4cH/KJtwP0fm+spSt2U21DMPijUDQRxeTrfuhn
	 Z7mbx8unjoanyxhoA2uuNrM1mcfXqcEuhtRxRoiyzTrF8Iz7v80582cIRhXr6rS2PZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NQ4BR4tH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="MzVw51/e";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34D19606A329
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 02:55:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34D19606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NQ4BR4tH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MzVw51/e
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12KquD644294
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 02:55:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BnTwk6zexg1fTeMTSCRT/YdKybzcdo6ownFMZ/0SSuI=; b=NQ4BR4tHj+V9TzsX
	9OvYyUflAUukRildT4z+HqoCB7cT2hVtl8hLoPhMSATKh5fAA0bGJaSNZDAe+mk5
	JSlVepclk3ajP72u+LHRyZNC5o8/ZEsNh9bKVMMLcSMqqU+UhUJ/Z1XNi/uLtem1
	oxSEhAwswIZZM2UBDkzUkLQ/8phIBMUJka/CNK3AQBOiRg0s7Q9Fo7/8QWglX7Ju
	B3k+FKkMNP7yhvLGA1b/r+fC4jianDasu738Y/u6DtvJElMuBh6h4CNZU/LkOwDn
	ggxiDpoFN4hAjd8jgpHf+Jiqg1iiH+btxbj6CELLDAMkfSVHj0scL3E+e5Jj0ZML
	yQ2XYA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j98udb9kn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 02:55:11 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b0a13ae043so12154461a91.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 18:55:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796093711; x=1796698511; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BnTwk6zexg1fTeMTSCRT/YdKybzcdo6ownFMZ/0SSuI=;
        b=MzVw51/eEILoY0d2B9RZ/e25xTkIO+UhlKY+WvkQpbQRv+ozqz/8sQPf2YLabJh825
         tLH/gdGm6QPLw6nDogsJxNO8DuAuKAwBzzir1luM0TnZcgYeO2Zjt6oDfr6RJcdb6aO0
         GGUHBc/NFgSAKccwU2LD+EcJvMqWtsZ0j3YiDZJ69h10J1T7oa9/g79VSKgC0Qi/LJW4
         5zH4WMJPGKgrs7hhySr3VltgHa7RCzc1Y1VaS4TR4Yc6D7KJ6b4E8lDWCtbTd6fN6Rip
         OmW9qVwvrd4wwqcngCd4l4QQwg1H5ZDsi4bVThnWLluexwQ94vnXZuzH/JhLpran/La5
         LcVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796093711; x=1796698511;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BnTwk6zexg1fTeMTSCRT/YdKybzcdo6ownFMZ/0SSuI=;
        b=Dvn84Qqj3c32esYgAklMxRjM+TeMscsFx0WxEN6Elehmz1bzNtdW085Ialx3FZSSJD
         bsHA3AVMUAcoIqnTo9hU1aLgAWZ4QFC4IZ5Aa3QIpbBe/pwTUdRTZlVu076d0XUCFUTn
         xI/X/6lAiy0SsoyY6twGIs5140GjmZqz7Sbni33ZVzZdluLl71YQz6UOX87usL8kRaw0
         ULMD/j6msWOF+qsVt/RxnEdG7FDOg+rcM+4Km5VCXpsqs9kHh0TVZQC+txZP+UBYOxky
         TZF9nkZH4M0BJ/PMuATKs7wUWQZlQDQs+VJ9SUDfYcaQwr4YmqOK7oaGqk0nRnvZqUIX
         hKoQ==
X-Gm-Message-State: APuU4Z9RDMmVySK9coLFRtlzg99eoMtxFbLoLvrii5sIX9Zz/hmcH/Ku
	Yub4H52EqPkHKKpZIWiVIrbQpHk53DKlPg9B9aA3l0AXq6Ai9GlPOVozoSY5TBS0HMVmb9EiM4/
	z+LjWfMM2JwsoFPpNidzgJ+gBnUBdPpKMacSI7cffLsyQ2X2ND5meoKBWbcjTv0KNMpSx
X-Gm-Gg: AZFdTZd9iXYfcFO78MqrVdw6/emplxQxhWB1TcozUGoTl3DoMDxrn07WTdvF3fAPZa3
	shgblnBfYd5N/Tm0A9ml+gTfzhsSboN5swAA52Pd+Q/c7A+uuj6Rtow4ZC6LVZaUP9US7qasNzm
	QG4uz08G5A7TKJkzIZle99WbO217gdDR+K+tYr61aaH2nMNRy4Ky6xwC9igKX+rHIrvJz8ky/on
	DxL/C+mMwM0/HkYpEbVtUf1N0ej34PE0AKVFAnNGI7bTRdOcTE1ppaCuUGBEu2/04usTePIVkll
	nN/87gnYcL3J07UaF3L1Rww1W2pkOUWCskOOomjqabm1aIIXRBG3cZS+3ZR1ixPWF53P167HVtH
	xPhAs+IqOApXO3fgd0LdOEez/WSAI1YL1y/4v8oQdWMB38hD1F0vq80XarXnXqn2c3es0nfpnQG
	4bwNm4BzPgcls9z516PrTgueTtJJFHDUBHNnXDC/roJYxvWWc=
X-Received: by 2002:a17:90b:2d8a:b0:3aa:6b5d:a00a with SMTP id 98e67ed59e1d1-3b41c95b7femr36928164a91.53.1796093710769;
        Mon, 30 Nov 2026 18:55:10 -0800 (PST)
X-Received: by 2002:a17:90b:2d8a:b0:3aa:6b5d:a00a with SMTP id 98e67ed59e1d1-3b41c95b7femr36928139a91.53.1796093710219;
        Mon, 30 Nov 2026 18:55:10 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d639fdsm58249565a91.10.2026.11.30.18.55.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:55:09 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 10:54:51 +0800
Subject: [PATCH 2/4] crypto: qce - Size CCM decrypt output DMA for the tag
 length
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
Message-Id: <20261201-codex-qce-dma-bounds-upstream-20261201-v1-2-c15d01b45bce@oss.qualcomm.com>
References: <20261201-codex-qce-dma-bounds-upstream-20261201-v1-0-c15d01b45bce@oss.qualcomm.com>
In-Reply-To: <20261201-codex-qce-dma-bounds-upstream-20261201-v1-0-c15d01b45bce@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>
Cc: linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        Wenjia Zhang <wenjz@qti.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796093702; l=3140;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=bE4TcBP54qe0Ci7CMGXy60BO+l5aKFrpS6TTtZU6RyE=;
 b=3Yp8wNnCljA5EBGjPKc1y5g68h4xJ64gajxgxa/brejZsJof437tbwLg1RvhItn7iNtJGCIbM
 WOD6hsMvWnRC3Ury5wZKX4jlAuP+cQZTfYjzf6X+O3zI2BgHcvgLRCZ
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAxMCBTYWx0ZWRfXzg14l9wEP8ja
 c5neA6N81so80uFLLafq1Z+J8pRY62iLrwc+nfh22lpVZ8Ys83EeyZJRpHGf2A7/AMJvTF2q6uz
 3xrmv/neZOWvZdINdkN6sS9vup9xnqk=
X-Authority-Analysis: v=2.4 cv=edqo7LEH c=1 sm=1 tr=0 ts=6b0e370f cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=l_0Z3Y5HjrFfwe1QJvMA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAxMCBTYWx0ZWRfX0UztABh/adMI
 mRaGOvSLALddSGw8OL0R36eSsYQlkE2Cr5en7qan6pJ6kRIPwKkpFFRj8hdGfbi595a74xFsJnH
 9X+BkwXB26/rkVqgN+LmAsLozwXeCUia+mXZ5XPfP2oEx5ya8M79C+lnPTu2FMRhmvDUM0MnbRH
 PCGyiE7RZBg63KnStHzRAESvpTTRy5pLWN2YZpKkBZGQvEIX4kRmoGzOG4JSYjCE/jMCrcxUhAO
 iXz24ji7j9JsfQayFKpkWNPXj09t+ay1XFUb/NvGHd9ePLV859zW7GdmsUDGzM+6hHOkRmb56ks
 2pzyQbiHRqGTJwsfVxrIVJY9ka3wws/TPEvNnd58yYob1Kj2uIuCpG0v0r2RWQowAW+0PRIb3CK
 aH8bxk2h9yCzuzy2f3Z7JQ84RhdFJqhRfOrR16MlWFlGILqg4qLpV6XYcncC/Ctxhb5ijzP9hfn
 ny3xOgkYleRQs1DJ6Pw==
X-Proofpoint-GUID: LOJ5mHtV-SOnTq0IcIyOTEP5a866Yw15
X-Proofpoint-ORIG-GUID: LOJ5mHtV-SOnTq0IcIyOTEP5a866Yw15
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 phishscore=0 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010010

From: Wenjia Zhang <wenjz@qti.qualcomm.com>

In BAM mode, CCM decryption emits the plaintext followed by zero bytes
equal in length to the input authentication tag. The driver reserves a
full 64-byte burst for that tail. For a 32-byte payload and a 16-byte
tag, it requests 96 output bytes although the engine produces only 48.
Output DMA then waits for bytes that will never arrive.

Use authsize for the CCM decryption tail instead of QCE_BAM_BURST_SIZE.
Keep the burst-sized tail for encryption, where the generated tag is
padded to a burst boundary.

Validate the total mapped CCM output length before starting the request,
accounting for formatted associated data, the payload and the
direction-specific tag or padding length.

Signed-off-by: Wenjia Zhang <wenjz@qti.qualcomm.com>
---
 drivers/crypto/qce/aead.c | 39 +++++++++++++++++++++++++++++++++++++--
 1 file changed, 37 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/qce/aead.c b/drivers/crypto/qce/aead.c
index 793913b33da6fc01f96a1e7612807f5e5d413439..6d7844e82ab03022594cd3a95f447f69cdaeea39 100644
--- a/drivers/crypto/qce/aead.c
+++ b/drivers/crypto/qce/aead.c
@@ -91,9 +91,15 @@ static struct scatterlist *
 qce_aead_prepare_ccm_result_buf(struct sg_table *tbl, struct aead_request *req)
 {
 	struct qce_aead_reqctx *rctx = aead_request_ctx_dma(req);
+	struct qce_aead_ctx *ctx = crypto_aead_ctx(crypto_aead_reqtfm(req));
+	unsigned int len = QCE_BAM_BURST_SIZE;
+
+	/* HPG 3.10/3.12: BAM decrypt replaces the tag with equal-sized zeroes. */
+	if (IS_DECRYPT(rctx->flags))
+		len = ctx->authsize;
 
-	sg_init_one(&rctx->result_sg, rctx->ccmresult_buf, QCE_BAM_BURST_SIZE);
-	return qce_sgtable_add(tbl, &rctx->result_sg, QCE_BAM_BURST_SIZE);
+	sg_init_one(&rctx->result_sg, rctx->ccmresult_buf, len);
+	return qce_sgtable_add(tbl, &rctx->result_sg, len);
 }
 
 static struct scatterlist *
@@ -436,6 +442,29 @@ static int qce_aead_check_input(struct aead_request *req, int mapped_nents)
 	return ret;
 }
 
+static int qce_aead_check_ccm_output(struct aead_request *req, int mapped_nents)
+{
+	struct qce_aead_reqctx *rctx = aead_request_ctx_dma(req);
+	struct qce_aead_ctx *ctx = crypto_aead_ctx(crypto_aead_reqtfm(req));
+	struct scatterlist *sg;
+	u64 expected = rctx->cryptlen, dma_len = 0;
+	bool decrypt = !!IS_DECRYPT(rctx->flags);
+	int i, ret;
+
+	expected += rctx->assoclen;
+	if (decrypt)
+		expected += ctx->authsize;
+	else
+		expected += ALIGN(ctx->authsize, QCE_BAM_BURST_SIZE);
+
+	for_each_sg(rctx->dst_sg, sg, mapped_nents, i)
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
@@ -507,6 +536,12 @@ qce_aead_async_req_handle(struct crypto_async_request *async_req)
 	if (ret)
 		goto error_unmap_src;
 
+	if (IS_CCM(rctx->flags)) {
+		ret = qce_aead_check_ccm_output(req, dst_nents);
+		if (ret)
+			goto error_unmap_src;
+	}
+
 	ret = qce_dma_prep_sgs(&qce->dma, rctx->src_sg, src_nents, rctx->dst_sg, dst_nents,
 			       qce_aead_done, async_req);
 	if (ret)

-- 
2.43.0

