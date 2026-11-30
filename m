Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796014358;
	b=LUtaWPKBKrPz0achX6qn0Pv9LI4Q7lDxMxRIPuWzolnCzOwIdo6bW/AVdiyCdLSBc447
	 MtVFOwLHwBk8CQl6iGq7BmLH0TRCGjaIAkp6Vl3l17Js+8YDXfFPMu5OfsEDe1CHuOVyx
	 2gxPApukdLCWafhjV3j6FG6C+B7dfBiG/hmMcPEOpeoq35VC+qP+Nam1+Bc3N6tIBG7G8
	 /+2roDzm57oyUuQLzZTE4QRzg9uJMCnah8JVB87eVDrouLiOokaYewbp//sZvlmvQajIt
	 7rc4bS6CMyh79hPLkB8hSu9DmXrbFzeff1Z510zx02XPY5gu2KfMiUQuR80jzmfZNcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796014358;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=C+A3yak9B29OZYy9QsNnokJ+NefW8bqswi1Tc2u5bXQ=;
	b=Tk5O8hW0hV7uBNHgD6ESwePr3mIe38XS8SERJmzfCjElEOBZWdwsMvTf11CII0NIq+nf
	 A0pgdig5vwiIi6XO/GwuK/nfnfT5ZWY2SMnMc/G09X6s6hRA+u7/K2L9DEWPiBYCdRHVo
	 Z6m/0otjSAKGjRex3NjptVLc/WWbYofN9u020Z39wF+fhckUnZ5a922m4EJDdt+oP66Oo
	 dyKc3A+/D9FKeW6F4P7y91TiIZ4swpctvVxtQwiWE3qcH0wg3pgr6wxPu1mU7Eo9HQDcl
	 r5OPi6mHpa2wIwlFL8RLjIQn4d/1dRDT9+iIzoeO5NIDA0Qe/rgn87IldSGmAsdZvgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pNOuDLVu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EO0m1NJJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22C13606A31C
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 04:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22C13606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pNOuDLVu;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EO0m1NJJ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU0kV1n1139887
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 04:52:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=C+A3yak9B29OZYy9QsNnokJ+NefW8bqswi1
	Tc2u5bXQ=; b=pNOuDLVuhfkmW1XFhQ2xfnQsptGB0c1gvRkOrYuYjcqPatfWC/J
	vdCIyATQ8lfaC0SP7gR9siBHiuTK5TjRiIepi8LTf2zGxdnygkJ+6ioCfHL+mUZe
	Fn9ClfEKtxbQ3KQMwzFlHZ0XRpkmI/9bJLCfaUJlTrHM5h1BdN7rgVrpR7lbGVWc
	n+9NWCXpJBHrFk4OYq9U3XknDoNlwPsbPEf8Y5M5vkYHl0hcS5qT1WTln0LaSH9c
	4/EjIuXLR96S3S17SFXlK6htlQvFCHTyI1v/pApIuX8EhizQvrME293W7Rfx0x4/
	P2CYaSXghoOAhO76hyRjAEf7snkdQ8v4cow==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7q634n5k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 04:52:37 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b574438300so946574a91.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 20:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796014356; x=1796619156; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=C+A3yak9B29OZYy9QsNnokJ+NefW8bqswi1Tc2u5bXQ=;
        b=EO0m1NJJWy5fxZQrHOvWb54WgWSnr3B7O37GarZRT0SW+K+CJ7xJdP0kcSZD7pYaTg
         aryur4x5PldlxflP88WWDZEuU5PtcYHSmzALE4OM7+MBfxAQWpuCr79bESsVypQRLMeB
         Y7DSWrqty0U9qZS+YMQvc6GJJ2j0zZ94Z3TdjzjA8vvSnRi/3HQRVeMhBEifj3fVRnay
         XxX3sKe+vvuXDyFh4TuUCXd/CkdNVB95LMgB5raK1y1P5HoPqJf7pACNb7IpBxhRKl1F
         DPsmv2JWaqesgcvUcihlZ7F8riyfC7Vf4Pnfgf4pB4UEfKhOoWsaSQpuMmfzeEzv8IkU
         AXAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796014356; x=1796619156;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C+A3yak9B29OZYy9QsNnokJ+NefW8bqswi1Tc2u5bXQ=;
        b=v5P/uLJryapBn6gtzTiQPRLEAuPxvmS8igxrzZnO+1AYkpiWVFVfM9S8R8mI8E5bdT
         91+oMMn2uuWNN4xZueEtNsVf+JfmSEqc4cktDkl45AaYO4Ze8PraSm01AXZgBr1kRWAY
         BJbwzsVJUq7w9WzPBRkeFPZBBpKlixsKKhGRWPM1Xlrbn/e2TYGr3lPKJCpfKYm0vsst
         sHtKTWsluTAG60Zuu3OoP4AGeKAbL6t1yeJ8DDlTxKGOWnXElOtSAfXj1ci8qa6iqouG
         TAoO4ocOcIKX3KjqO90s8xTHSgh8IwrzuAjStjkueO4aKvh3mwS94SeXTmJKPcaWAkem
         lMew==
X-Forwarded-Encrypted: i=1; AL+hErH6IOvGVRubhDMrE46DqDYxUOk0AIIC+jsv9a4MHmBZVpJdwTxZqQoKj2CW+xTQ7nQjzy0DYX9LwB5tqj6V@vger.kernel.org
X-Gm-Message-State: APuU4Z889B+jMtPipWFW5wU0E7rUHqbdW+x2KGA0YC3xIjynULoNRM7v
	yaOR7SgGW7YwdC7RsYX0BxVpJxHkrv4MQzh2dE1zOPr5DB4pesCktIawG7XNerCPx6zxYg7UZuE
	z4BqQ/uoCK6wHep/CZLJRu92t5QlM/WZ+SsnSlILup2/GFJPtJMtjJo5RldVW4JQgQUHF
X-Gm-Gg: AZFdTZePLv+dMl6AH0qCPbiHdlVD1c42fnbBunlZqJHn9byViipvRAzVYerCMKYxKDp
	HNM+I61zSeUub9RuYK5NPti4MGCspE5fRM9hNCk6RvKsaLIeeE5TvQSMP6LQx6LSFmMu6Z3xj9m
	IY/ANYb5nSw6DII3S2BzGyNo8hCaJmCUEGW22mHlsMu/XWRm6kBNOj/sBxmndkuSvHLG9KKsmC9
	qXT/OmP3fsBKYhG8QXABQUnCpYYzuvLySoxxlnpdA3gcyzIyKhTDnIRGlRJs2G7JNEkiCkWhP2B
	1lQaARp5c5Re/o+wU3rBajEf/6XRXFNBa12Dm5S7Jv9ZK1o9iD/pBkoczVIFFUBbr+9V5alKxhG
	yuh3fRHbep6+qaEED8WUjp2j7+965vp29WR+4jLa9kZSAkmvdw7PbmP0BFGANSnwdLKi2sIKF4E
	+ThfjXgA6Yu+6LPe5haAudwVF1KyiNA+Bw1hnj
X-Received: by 2002:a17:90b:2e47:b0:3b4:a63:d56d with SMTP id 98e67ed59e1d1-3b41c7e119bmr32607381a91.1.1796014356370;
        Sun, 29 Nov 2026 20:52:36 -0800 (PST)
X-Received: by 2002:a17:90b:2e47:b0:3b4:a63:d56d with SMTP id 98e67ed59e1d1-3b41c7e119bmr32607368a91.1.1796014355894;
        Sun, 29 Nov 2026 20:52:35 -0800 (PST)
Received: from ap-kernel-sh04-lnx.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b420e1307csm49758276a91.7.2026.11.29.20.52.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:52:35 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Kumari Pallavi <kumari.pallavi@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>, stable@vger.kernel.org
Subject: [PATCH] misc: fastrpc: fix use-after-free of fastrpc_user in dma-buf ops
Date: Mon, 30 Nov 2026 12:52:27 +0800
Message-ID: <20261130045227.4150363-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAxOSBTYWx0ZWRfXzFpW3+lx/7Hw
 W2uQ/1E5WuPEJCa0OsLBkeUUvGFAgGR0gGdZcnQw9l5MRex5ZuSGWC4wOWfD5hN8mUyUBiPXPS3
 8muqo6u7Xv7PPH+taJGuwFRqOLSlK4g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAxOSBTYWx0ZWRfX5SltAMtLz06Y
 xDT5d51+wNqLI2tnXCHdz46Byw14wXZaLLG3bcS5CuF1hWKB1rXgo8O35M5e1qZvE5VkGAzxjH5
 nDJtXHpRQ/54+FGYESehTRUhKo8JD41V2G23xrzg4lmsc4ZnzkOJCNFPG+BT7+0UHIhDnPgVFq4
 eP3hkUgCfPl2TX+hJibONPUand10rHNJ8dWL0mhWdXj2LNGHSrp1FUV4a9q+bYw67MHMw1ZTPTW
 t7WkpimYdHroPMbzNxtizsR45vXUlW+DFkvQvEpKu2k2tbvcfFHBZco81bDwDSiG8SZbyjzFx6Q
 r/B+8RRfMwbLKzzkxvJDh9vwEpDdv9QCl47crC6/hv6MTTSh8hXRbm1ga/IMEwrQqfX+tHt05ax
 T2FOjAzyrsImSvgssSjnh3W59TZabxoX6sHN+FZU4qDljQi0CJ7cBJswbD6c/FZ9CN0+4DQz+la
 qJja9E5ZUKWDrgDBcHg==
X-Proofpoint-ORIG-GUID: Y5R_0D96m4H5iuXeEeWid-Vh7-EPBch3
X-Authority-Analysis: v=2.4 cv=WtO+otfv c=1 sm=1 tr=0 ts=6b0d0115 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=kF0whcv5XOhB4-z-mFgA:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: Y5R_0D96m4H5iuXeEeWid-Vh7-EPBch3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_01,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300019

A buffer allocated with FASTRPC_IOCTL_ALLOC_DMA_BUFF is exported as a
dma-buf that can outlive the fastrpc file it was allocated from, but
it holds no reference on that file's fastrpc_user. The dma-buf
release, attach and mmap ops nevertheless dereference buf->fl->cctx
to strip the SID bits from the DSP address. If the fastrpc fd is
closed first, e.g. when the remoteproc is stopped, the dma-buf release
reads freed memory:

  Unable to handle kernel NULL pointer dereference at virtual address 00000000000005e9
  ...
  Workqueue: events delayed_fput
  pc : fastrpc_release+0x34/0x70 [fastrpc]
  lr : dma_buf_release+0x40/0xa0
  Call trace:
   fastrpc_release+0x34/0x70 [fastrpc] (P)
   dma_buf_release+0x40/0xa0
   dentry_kill+0xec/0x2d4
   finish_dput+0x1c/0x90
   dput+0x3c/0x40
   __fput+0x110/0x2f0
   delayed_fput+0x4c/0x68

Taking a reference on fastrpc_user from the dma-buf would create a
cycle, as fl->maps can hold the same dma-buf and is only released when
fastrpc_user is freed. Instead, save the handle returned by
dma_alloc_coherent() in the buffer and use it in the DMA API calls, so
that the dma-buf ops no longer need fastrpc_user. Remove
fastrpc_ipa_to_dma_addr(), which has no users left.

The crash was seen once on Nord Ride when stopping the ADSP remoteproc,
among many test cycles. Whether it happens depends on the dma-buf being
released after the fastrpc fd and on the freed fastrpc_user having been
reused.

Fixes: 1d94ce8996d7 ("misc: fastrpc: Add support for new DSP IOVA formatting")
Cc: stable@vger.kernel.org # v7.0+
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 21 +++++++--------------
 1 file changed, 7 insertions(+), 14 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index be183e55faa1..67a16b2368ba 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -230,6 +230,8 @@ struct fastrpc_buf {
 	struct device *dev;
 	void *virt;
 	dma_addr_t dma_addr;
+	/* Handle from dma_alloc_coherent(), without the SID bits */
+	dma_addr_t dma_handle;
 	u64 size;
 	/* Lock for dma buf attachments */
 	struct mutex lock;
@@ -371,14 +373,6 @@ struct fastrpc_user {
 	struct kref refcount;
 };
 
-/* Extract SMMU PA from consolidated IOVA */
-static inline dma_addr_t fastrpc_ipa_to_dma_addr(struct fastrpc_channel_ctx *cctx, dma_addr_t iova)
-{
-	if (!cctx->soc_data->sid_pos)
-		return 0;
-	return iova & GENMASK_ULL(cctx->soc_data->sid_pos - 1, 0);
-}
-
 /*
  * Prepare the consolidated iova to send to DSP by prepending the SID
  * to smmu PA at the appropriate position
@@ -482,8 +476,7 @@ static void fastrpc_buf_free(struct fastrpc_buf *buf)
 	if (!buf)
 		return;
 
-	dma_free_coherent(buf->dev, buf->size, buf->virt,
-			  fastrpc_ipa_to_dma_addr(buf->fl->cctx, buf->dma_addr));
+	dma_free_coherent(buf->dev, buf->size, buf->virt, buf->dma_handle);
 	kfree(buf);
 }
 
@@ -515,6 +508,7 @@ static int __fastrpc_buf_alloc(struct fastrpc_user *fl, struct device *dev,
 		return -ENOMEM;
 	}
 
+	buf->dma_handle = buf->dma_addr;
 	*obuf = buf;
 
 	return 0;
@@ -896,8 +890,7 @@ static int fastrpc_dma_buf_attach(struct dma_buf *dmabuf,
 		return -ENOMEM;
 
 	ret = dma_get_sgtable(buffer->dev, &a->sgt, buffer->virt,
-			      fastrpc_ipa_to_dma_addr(buffer->fl->cctx, buffer->dma_addr),
-			      buffer->size);
+			      buffer->dma_handle, buffer->size);
 	if (ret < 0) {
 		dev_err(buffer->dev, "failed to get scatterlist from DMA API\n");
 		kfree(a);
@@ -945,8 +938,8 @@ static int fastrpc_mmap(struct dma_buf *dmabuf,
 
 	dma_resv_assert_held(dmabuf->resv);
 
-	return dma_mmap_coherent(buf->dev, vma, buf->virt,
-				 fastrpc_ipa_to_dma_addr(buf->fl->cctx, buf->dma_addr), size);
+	return dma_mmap_coherent(buf->dev, vma, buf->virt, buf->dma_handle,
+				 size);
 }
 
 static const struct dma_buf_ops fastrpc_dma_buf_ops = {
-- 
2.43.0

