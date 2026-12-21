Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854850;
	b=DG9CD6qhk46rA+NXsDlUSmmM6CTvP12HykEvW5cKGoAalBm61ticfiFkoeAo0ZTNrCPd
	 sAotsU8u0aWfjcqCTpqstNMpCn3YZ8f+5mTtdLfQ2V54K2SNKx3N1jSTxmrEHfsoJnQl7
	 0bwVBVS+DwL9cxK+a4FCWhQf9U009mDIoVgUT+C8j5ciYl+0w2Z5lTRGCty5RaJMTSlog
	 k2YkIdG0UuAaNVAVoL4nRJo4M0M8FOqdEo28EZQIgZ4DvnQoD/cStfujLUD4phwMbEH1o
	 9jqSLi5YK97tIFJr1yMP7VOMIUMU9lwyrfXOh3zZS4xN1FeUGoQ9g/7HJa9jT6FlrAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854850;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rnmWBZeB9hKKHsnHuLVeIgPR65L19lYGDhXTTsWwe/U=;
	b=ubTbBBsSqkHh6oMS0IJwHSJxANLvza1xU+oy4tAbhhHFrr4tignyy9MAlChwWoX/HLMS
	 518mzN6NqovTWfFFQfO1gDuulwma9riQP/o+ThMmh1Lb5UcP5BmYXDA92/HS5OhMGNin6
	 AAef6f/8CIJ9m4eTnWA5euCqFMI92h4yxqWAU8QnEC6gBj4oYJd3/d/6aOH4S6WuXAjyF
	 bLfQGjZq0LGoDgFB9g6EDgC/do8DFVZ5dMQYp0F4pVs+6U2YI7rMedTJ1AC3uaOX7rL8E
	 Nc6L6Csqh3gxvM5hLYckVZ6Mn+NT96lXH8fFefe8Fz3ynEXouyraMo0lJIuoiPqI/Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oO+J5pwA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VbwlHn3N;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDF31606A31A
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 12:07:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDF31606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oO+J5pwA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VbwlHn3N
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV3E81289230
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 12:07:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rnmWBZeB9hKKHsnHuLVeIgPR65L19lYGDhXTTsWwe/U=; b=oO+J5pwAQ48OahF6
	d1Wgkqx/eVhinNUnNG6AY0JGYB2QrbRLfAzXmFmca5a3Uhc6yTYscwUGU4loF5ej
	Uh3MhyfUkoHxqIcHSfTcDZUabelDv7mNOyZymbjiKESQtaLKE0MXPYXD7QMonaOC
	r6Y/LJSahpNA6RhT/V+KbC4tBZiquRHaeEuXB+nyF6mlH/8N9hFrqvgMi9b3/Xmo
	yKuy6KIKa0RpJwUf3lJb8veqlW0JncfRdPzBHOixI/MiO+ynmbzEDII5RWPwfEjZ
	DcEjD1nUFxTbsUW1PCmghgKCnXBp7Dd5C3POAu5d2pQtoEEFqz36Ll3tikQjqKdc
	TjdCyw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq0vx8pbk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 12:07:29 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f20dc236b7so38524765ad.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 04:07:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797854848; x=1798459648; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rnmWBZeB9hKKHsnHuLVeIgPR65L19lYGDhXTTsWwe/U=;
        b=VbwlHn3N+XMnzCnSdPha3bNa7NMOTJkiujCTmEHJGdAUSkNGShRx/1w6IE9vPHCZNp
         NZStMmGXpXDI1c5EuxPa1haHVLaEqzo2Q2jEKvfuMXJq75S3ErYnM2AcdjhRyPZM2O7I
         xTKwcLJcr/TJyNX9VK8kIjxhMfzyabMvPFWnftNSZuC5a+T/OOYdNh9nlEsO5FUb4vfM
         J6hFlrpDw9iu8mb20oHpeKQi10LVQkQV3eCAHs1iiHal3AsN2+YgtkhI/bQ3ZgyK1k2V
         Vs3oCVg9Uz0eo1gFDMntzZ2FFGr0IAcz269Jai4GS+o2kH7nS8M+TTe4OGzH12F4XM6q
         ipfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854848; x=1798459648;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rnmWBZeB9hKKHsnHuLVeIgPR65L19lYGDhXTTsWwe/U=;
        b=PpmGhUlR7Ny6C6jHOzc1WVsy/IhsL43KVqWguOX+XE/LlFvYTBjFdMj8XNGixepjvx
         /pa0gm0dBrm02w6BlbG17C4j8drZkB9FqXG4ssS1qO4/loODRLvRlF3ixWyv8kh4NQiz
         nZXUl0NEJtw3JLvfVhtx0/Ba7B7U8qk3LBAUJeqHB14n0+3kQ3e7eXriiWYuIBPCUPSH
         H4vKwMPMKNnwzzzHABVDo7M/BA805bWwCa/IvjegSWljj3rvtcaih6nzxeH1qSXwsjWI
         5rc+JVlRDTmajwFxwFWLtQJT7K3ffzIhMIKshhw2X3dv1OfIX+rQlOLGyWHN7XAdhzqh
         bPUA==
X-Forwarded-Encrypted: i=1; AL+hErEoYm/mTZLL7E2DEmW3+8tuf/DhDr/7bAVI629aEGZObj2VNlWXSU/qWMzBgSXwz4ZHJ6waA3NgclazE7Nz@vger.kernel.org
X-Gm-Message-State: AB4q+uEvXblMjp9rN7anByDKOLkMkGg+YS+oEC3K3jnX4Pa0j7O48OsP
	rey7AZg0eiWIDDUA2fqyzh50BDS5Rt/fPXRnI38r4j7Xgp0YdMLC4U9YaEGuuTi37PLZmKzDLI/
	tPdR/Z7QAzwxznwCTl+4vCu6u0nCXlyg9/B1hRml36WbeHobyNs6Vlyl4xdrNm9FYejMZ
X-Gm-Gg: AZFdTZcFI+DJVhHcHGU2sc0xsfp/p05SoHQRkMllZdKX3aL6Jo6GWHLcjEwReabK08T
	rNebBavnNOXl7KJz3EVjIKltHrjTO44xfgB2YIKOcvc6ylSi0IT+12njNXj+e2sDTLtq9WhuW3f
	/Uv3HrI5WCIA5f62Vu07TCJWD3pXY+kzCKtYleUGEm7uBWCheVFu1vids6xoa//lPakXhKmWo0q
	P56Q//cckaZrJDTV63Ziwgpnn5aRptKtdj3/eXMUOtqDnK9i5npVhv2dKBc/338ZGub3S1b5AwN
	kSBTol7jEUqB+rwwgdHyD8YsnonJuTCT6zRjIyCjyaxV4IrH6IABHuIUuPhriSTHIVVR28Wjvul
	DZ3KnHnCwuqmKj0tuSub9MsD99Jl5Ykc9i32EzZUtGuGZp67bG8PW7OsNFFTjZfnoePfCg/rwoS
	SbFl5qwgQqA70/ZHQ48OU9GEFoD1ohDFiZzmvwk/GfpTBVmbLIgZYom69z
X-Received: by 2002:a17:903:2986:b0:2f7:1764:8889 with SMTP id d9443c01a7336-2f7176489bamr35796765ad.37.1797854848392;
        Mon, 21 Dec 2026 04:07:28 -0800 (PST)
X-Received: by 2002:a17:903:2986:b0:2f7:1764:8889 with SMTP id d9443c01a7336-2f7176489bamr35796455ad.37.1797854847804;
        Mon, 21 Dec 2026 04:07:27 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52a056sm44711935ad.69.2026.12.21.04.07.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:07:26 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 20:06:34 +0800
Subject: [PATCH v4 9/9] crypto: qce: Bound skcipher input DMA to cryptlen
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
Message-Id: <20261221-codex-qce-dma-bounds-upstream-20261201-v4-9-86b03b18ed33@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797854807; l=6443;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=0Gpjtuuma04BEe811XQ9Okvr3TJTSKu6KRve3K+/dD8=;
 b=6U1NjNjc4k3feUJu5+8WEQ1kcDjapAjUVKfDfcHmNe5mVt0VwRSNCplWmYeCKO2RNyN6bZ7nl
 noYGzzSOJIKAc/HexAmIWJVQZthhRxRXaXy53By0UsAGXBrYMQYv0oQ
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfX2NGQ9kmXOsgb
 NxmOZm6RwAL5dp3XmUIE43VSXLed8VXQanZWDbezAkZC4jZF7DzU/xyVT2a7LXT3fpaR+hgD6on
 OljfhtbXUf7kSQVDg8j8Yu10/ilUvQA=
X-Authority-Analysis: v=2.4 cv=a6qlZkSF c=1 sm=1 tr=0 ts=6b291681 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=5T2LmQxqQQEWWdWuVYEA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: PhpRJzqUufVwiq83_nk-_FiIIi7E9qm_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfX8xy/nyO65UXj
 InweyQrqRot3VL7Tn1AG9cSHpwpNukmMboK3lvOz8OJskagtMFnhWzje4WGZ3zHsanTViY8li5a
 DTXC9wBacpEpc7JoPAEDsTXGE/HSix1k4w9xdhO7SerCJB0BAwzf5B4fWHR+gXJl4aSG0fg+erC
 31XhmmKX9CoOKIogAUfuHKO3BIQkR2nsNPbwpC6dnYzyCOKFaGC9tBN/o+IVOsnB7eUPws8iz6H
 3qSINkrfTGWAXV+JMNu+Gg5C5BUzm46nko99fVy6YXxnZ6ouydwoZ6OgY8Te2L1MIau9Ulbdk3B
 W9oSRixgHz662lP+iLg+j3ONhtB23fd1e9Ssy9EEbu9k3wvLYtAFUjcn4f1Zf+WkW7S3cpKnU+9
 BRpGXvI7Fn/SmuEsQCZSIhnkpApXCxSboXlHsPV/L4qh24gYHG73jiSM1qC31pMkyP6mK9yMtkW
 Ndv+WuwpZZWEixuarrw==
X-Proofpoint-ORIG-GUID: PhpRJzqUufVwiq83_nk-_FiIIi7E9qm_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210030

sg_nents_for_len() counts entries covering cryptlen but does not shorten
the final entry. Mapping a separate source list in full can therefore
send trailing bytes beyond the programmed cipher segment to BAM and
prevent completion. In-place input also needs to exclude the output
result buffer, even when DMA mapping merges it with the payload.

Build a bounded source table for separate mappings and use a mapped
prefix view for in-place requests. Use nonblocking temporary table
allocation, since a queued request's flags do not describe the current
dispatch context.

Validate the input length against cryptlen, keep original entry counts
for unmapping and release owned tables and views on completion and
failure. Terminate prepared DMA work before releasing its mappings when
submission fails.

Fixes: ec8f5d8f6f76 ("crypto: qce - Qualcomm crypto engine driver")
Link: https://lore.kernel.org/all/sashiko-outbox-242397@kernel.org/

Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

---
Changes in v4:
- Use nonblocking temporary SG and mapped-view allocation.
Changes in v3:
- Initialize source SG metadata and release owned views through sg_table.
---
 drivers/crypto/qce/cipher.h   |  5 ++-
 drivers/crypto/qce/skcipher.c | 71 +++++++++++++++++++++++++++++++++++--------
 2 files changed, 63 insertions(+), 13 deletions(-)

diff --git a/drivers/crypto/qce/cipher.h b/drivers/crypto/qce/cipher.h
index daea07551118d444d2f749588bdfe2ae2c6c553f..575cf3ed457264bf43027954ab4a55c3bc4791da 100644
--- a/drivers/crypto/qce/cipher.h
+++ b/drivers/crypto/qce/cipher.h
@@ -28,7 +28,8 @@ struct qce_cipher_ctx {
  * @result_sg: scatterlist used for result buffer
  * @dst_tbl: destination sg table
  * @dst_sg: destination sg pointer table beginning
- * @src_tbl: source sg table
+ * @src_tbl: owned input table or DMA-only prefix view bounded to cryptlen
+ * @src_view: borrowed or owned prefix of the destination DMA mapping
  * @src_sg: source sg pointer table beginning;
  * @cryptlen: crypto length
  */
@@ -41,7 +42,9 @@ struct qce_cipher_reqctx {
 	struct scatterlist result_sg;
 	struct sg_table dst_tbl;
 	struct scatterlist *dst_sg;
+	struct sg_table src_tbl;
 	struct scatterlist *src_sg;
+	struct scatterlist *src_view;
 	unsigned int cryptlen;
 	struct skcipher_request fallback_req;	// keep at the end
 };
diff --git a/drivers/crypto/qce/skcipher.c b/drivers/crypto/qce/skcipher.c
index 14c56f082a0db177075be0402ea6ae7537e1b956..4bc740e1374f976055d6f0b68b309077e1a6b5ee 100644
--- a/drivers/crypto/qce/skcipher.c
+++ b/drivers/crypto/qce/skcipher.c
@@ -25,6 +25,39 @@ MODULE_PARM_DESC(aes_sw_max_len,
 
 static LIST_HEAD(skcipher_algs);
 
+static int qce_skcipher_prepare_src(struct skcipher_request *req)
+{
+	struct qce_cipher_reqctx *rctx = skcipher_request_ctx(req);
+	struct scatterlist *sg;
+	int ret;
+
+	ret = sg_alloc_table(&rctx->src_tbl, rctx->src_nents, GFP_ATOMIC);
+	if (ret)
+		return ret;
+	sg = qce_sgtable_add(&rctx->src_tbl, req->src, req->cryptlen);
+	if (IS_ERR(sg)) {
+		ret = PTR_ERR(sg);
+		sg_free_table(&rctx->src_tbl);
+		return ret;
+	}
+	sg_mark_end(sg);
+	rctx->src_sg = rctx->src_tbl.sgl;
+	return 0;
+}
+
+static int qce_skcipher_check_input(struct skcipher_request *req,
+				    int mapped_nents)
+{
+	struct qce_cipher_reqctx *rctx = skcipher_request_ctx(req);
+	struct scatterlist *sg;
+	u64 total = 0;
+	int i;
+
+	for_each_sg(rctx->src_sg, sg, mapped_nents, i)
+		total += sg_dma_len(sg);
+	return total == req->cryptlen ? 0 : -EINVAL;
+}
+
 static void qce_skcipher_done(void *data)
 {
 	struct crypto_async_request *async_req = data;
@@ -52,6 +85,7 @@ static void qce_skcipher_done(void *data)
 	dma_unmap_sg(qce->dma_dev, rctx->dst_sg, rctx->dst_nents, dir_dst);
 
 	sg_free_table(&rctx->dst_tbl);
+	sg_free_table(&rctx->src_tbl);
 
 	error = qce_check_status(qce, &status);
 	if (error < 0)
@@ -72,9 +106,10 @@ qce_skcipher_async_req_handle(struct crypto_async_request *async_req)
 	enum dma_data_direction dir_src, dir_dst;
 	struct scatterlist *sg;
 	bool diff_dst;
-	gfp_t gfp;
 	int dst_nents, src_nents, ret;
 
+	rctx->src_tbl = (struct sg_table){};
+	rctx->src_view = NULL;
 	rctx->iv = req->iv;
 	rctx->ivsize = crypto_skcipher_ivsize(skcipher);
 	rctx->cryptlen = req->cryptlen;
@@ -99,10 +134,7 @@ qce_skcipher_async_req_handle(struct crypto_async_request *async_req)
 
 	rctx->dst_nents += 1;
 
-	gfp = (req->base.flags & CRYPTO_TFM_REQ_MAY_SLEEP) ?
-						GFP_KERNEL : GFP_ATOMIC;
-
-	ret = sg_alloc_table(&rctx->dst_tbl, rctx->dst_nents, gfp);
+	ret = sg_alloc_table(&rctx->dst_tbl, rctx->dst_nents, GFP_ATOMIC);
 	if (ret)
 		return ret;
 
@@ -131,22 +163,35 @@ qce_skcipher_async_req_handle(struct crypto_async_request *async_req)
 	}
 
 	if (diff_dst) {
-		src_nents = dma_map_sg(qce->dma_dev, req->src, rctx->src_nents, dir_src);
+		ret = qce_skcipher_prepare_src(req);
+		if (ret)
+			goto error_unmap_dst;
+		src_nents = dma_map_sg(qce->dma_dev, rctx->src_sg,
+				       rctx->src_nents, dir_src);
 		if (!src_nents) {
 			ret = -EIO;
-			goto error_unmap_dst;
+			goto error_free_src;
 		}
-		rctx->src_sg = req->src;
 	} else {
-		rctx->src_sg = rctx->dst_sg;
-		src_nents = dst_nents - 1;
+		src_nents = qce_dma_sg_prefix(rctx->dst_sg, dst_nents,
+					      req->cryptlen, &rctx->src_view,
+					      &rctx->src_tbl, GFP_ATOMIC);
+		if (src_nents < 0) {
+			ret = src_nents;
+			goto error_unmap_dst;
+		}
+		rctx->src_sg = rctx->src_view;
 	}
 
+	ret = qce_skcipher_check_input(req, src_nents);
+	if (ret)
+		goto error_unmap_src;
+
 	ret = qce_dma_prep_sgs(&qce->dma, rctx->src_sg, src_nents,
 			       rctx->dst_sg, dst_nents,
 			       qce_skcipher_done, async_req);
 	if (ret)
-		goto error_unmap_src;
+		goto error_terminate;
 
 	ret = qce_start_dma(qce, async_req, tmpl->crypto_alg_type);
 	if (ret)
@@ -158,7 +203,9 @@ qce_skcipher_async_req_handle(struct crypto_async_request *async_req)
 	qce_dma_terminate_all(&qce->dma);
 error_unmap_src:
 	if (diff_dst)
-		dma_unmap_sg(qce->dma_dev, req->src, rctx->src_nents, dir_src);
+		dma_unmap_sg(qce->dma_dev, rctx->src_sg, rctx->src_nents, dir_src);
+error_free_src:
+	sg_free_table(&rctx->src_tbl);
 error_unmap_dst:
 	dma_unmap_sg(qce->dma_dev, rctx->dst_sg, rctx->dst_nents, dir_dst);
 error_free:

-- 
2.43.0

