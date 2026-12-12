Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797053118;
	b=1kGooqxegjNVFq58sQLZgblLMYg6/EWE0zwPG9u1ZWP0Ho6CRZ5Oun8J/pF7GFzDEoZV
	 D6MVShlB00dT7OWfThNJ+fsVz1vSxOnE+ntCvd9+V71nHqLSLLm3+idR2tdGCeah/b3gz
	 k6jrsC0alQ5zpks9qwTTWaXFddoTZiCkZ3vCfyzt4GEFX0TCV9FZrMDDc6cMtFDkXIhL5
	 SFph8u6g3I9VqTOVc+pt04TLsQFxKql+QcSEEvW3MRqEpW2VzCL1xDiIfa5YMnCl3EqH/
	 bwkFHSB6KoObpSMZyV4Pqd6HZRUmQrkDSzDLewALan9Fd/bzzQxJygzlYYNdExsXRPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797053118;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=LqjMRaDV8GTrV/3SZIUKYc5IX+okd7ytGyuZMwu+NWQ=;
	b=E3ByhISPLw3UH58+AVE0V1UAQClVcwwQIwUtK16adZR0VYmNv99OfkTNW8LkXWrMlO7t
	 3v0GHZuNekIId/iGwt197cz4omI2xtwZ+ANZYdCsyeF3BMbwxeXineIPOk7tPhlYSSAyy
	 lspAg8Q2lfqXmWYqMpPu5TzMu79ADWfoW0Kij84hrozvLGba9bk6KSHjEGF/mqH79ydnP
	 hxKNQ/OId7Q3t4DxIF7B2SbrcJQj3FBYsKDXrrBCJEvtBh61+klgIw59aeCr0VngzdA3U
	 Da+MzRdQZRGul5kzKxkfRirsJ74e92LUFoSMMgkt1emP0LWn2Seuo+s7yzTW9rxgRMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kgocjj5h;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RYvMLt3D;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4785D606A31A
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 05:25:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4785D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kgocjj5h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RYvMLt3D
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58ibT3029807
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 05:25:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LqjMRaDV8GTrV/3SZIUKYc5IX+okd7ytGyuZMwu+NWQ=; b=Kgocjj5hBhjQhNtP
	6N9K/N/3p/p52zzKZCoiZ4sOHk3EPXqJ/YEZuTSFxN2qXDHonZZbgoy5h/ZF70ql
	Tfu9oOzwOyJ+CAWRT+cSC8lk3AWRIUU+EES5vvMUctFi6Lj7yTddlqs+hhC2yujx
	nahbQW4r86YNV7fjkXND2TNqmpdET3ha3jQPvwIE+8PxnK/vulnbgcMcIMPErqlm
	pTO2Fwig6GT+a2WLs10JsLxRBt6SOlBuJE7UQKOL+X4w4Dh1wCu0ZbPVrIujXsnT
	t5Mwj4tA74Al2XAxVtUVJ7S3IWoQ3yVuJcqUDSXcmcNcVJnAucdxsiZHKdb0xsg9
	/dg01w==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykv81pe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 05:25:17 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd652c0385bso1214656a12.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 21:25:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797053117; x=1797657917; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LqjMRaDV8GTrV/3SZIUKYc5IX+okd7ytGyuZMwu+NWQ=;
        b=RYvMLt3DnXrixpwPt1+anJGckIG49hu84w57lve4wnITqU/RyaBM7r3vOEKt5UXL9V
         clMvTAgPKd7bwS+cPr6VjvCZUu5X7XAIqf2zCzqZIH46O9kVg/dMv69VPqDZufw5XNu0
         PROXCI9W7YBtlOiAQEBD8dIHWg+eMXtGbPX7J+boCDSFuPlLIaPsbdV2iPE38KiykmeV
         MXUHDBkGF7D4hONf7wiL4HGtDU98jtRLFq2GJeIbJPr26WFCzh5STcQpCz7+hR9h94yU
         xVBc1OwM1KmCItpqqFPX/bOyD0iSbze8wO8qJ7E9gmWmvySxTpQA30LRViFduOPhjDXL
         GNEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797053117; x=1797657917;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LqjMRaDV8GTrV/3SZIUKYc5IX+okd7ytGyuZMwu+NWQ=;
        b=U/vWxwhxm7Qgq3fdsbbxGSxTnj8B82YgT5Byl5TJZeuJy363kB18P7lm7U24IlVA/z
         BOhMRT9xdl9YfKZitxT7HAT8VLLo/du7D5+TEj3XHnqo/LjanMV+8ljMFjXDw1/UihPG
         p5USg4tb8rar5eCMT05C9pXabYKMrQvRA68QX/wrvIveKTvXfxMtRDpNk8gwMQfIsasS
         ZJ/v5P3h+wHmc74MiNdObXeHaKVDja08EgC4iSUikdx3OOqqGlqu43S91mjp6AYWbfAb
         kj+8cVtTw2Nep97cXLMlQ/Ibrt6FsWL8P+hACTA686FrXVvlbbfNCugHlD9MKgFQEf5E
         lCdw==
X-Forwarded-Encrypted: i=1; AL+hErGDY2KSnM5q/zUYGz4ovst4MMIEJvfSYAiA7/UaNlQYKbD44L78JEhpHRpnRePiNQf3sW2oSxsEe2ELG3L5@vger.kernel.org
X-Gm-Message-State: AB4q+uH90MnKdP7E0lPvTlkbCPi0C0JVv83fV8Goj21wosZJuE+pp631
	r7LS+xVIZ8uovwE5DOOZ60hZYAjh30Cxso3VVw7a53HCsCPQ9x2JBLOQ4hJjTatR58Oq5rgpXQQ
	Ysl0EsyXFfOy/yV77eu4G8aq3/gbEUjUC9cUEiNzX2bC4j58gxIWZUlEl0sBC5hedtRAJ
X-Gm-Gg: AZFdTZcX2yijib+7GmMdFOp7AXb5T8ca4O2L2e+bnzeTQNQaJ8YohAFJCas1VV5G2Ub
	NZwIrT13tPQqVS03+sejsIGOHQ9Wiz97Tev9nYlw8/QFY5bayPMMJ5HR4q6VCZVgNii9PVM+UvF
	XOe3c3qzmVz73e7SPnULQq1FnMLB93/iuka0SSyZIGp3+dnr2YKtK/pB1lUQ3sjwVS4ayh5+zIj
	KJ/t9jT7EFJH8PGORw4Qivj4dIeUuLYKq3hJS6XutFsmmsBXz8ImBOCwegSYH9n2KDK7V+M4InP
	VDKH43EfTr9/M9mE/74XlA2AAohmVn3Ui8BIc2W4SdUP9OKuLZLYdDdjELnLd3ClOqXn3SCwFMv
	W2uDnFOmTbzmRyDaVpXYjAFgh7KzmUlGugNW5QhjBnLQQ55/RhXcin24JFO4=
X-Received: by 2002:a17:90b:4a91:b0:3ac:83c1:2c0 with SMTP id 98e67ed59e1d1-3b8ba8b49d0mr3884794a91.64.1797053116583;
        Fri, 11 Dec 2026 21:25:16 -0800 (PST)
X-Received: by 2002:a17:90b:4a91:b0:3ac:83c1:2c0 with SMTP id 98e67ed59e1d1-3b8ba8b49d0mr3884780a91.64.1797053115984;
        Fri, 11 Dec 2026 21:25:15 -0800 (PST)
Received: from [10.213.99.236] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d7b7dsm6839613a91.11.2026.12.11.21.25.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 21:25:15 -0800 (PST)
From: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 10:55:08 +0530
Subject: [PATCH v2 1/2] misc: fastrpc: query the dsp capabilities during
 probe time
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
Message-Id: <20261212-master-v2-1-b839181438ec@oss.qualcomm.com>
References: <20261212-master-v2-0-b839181438ec@oss.qualcomm.com>
In-Reply-To: <20261212-master-v2-0-b839181438ec@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, quic_bkumar@quicinc.com,
        quic_chennak@quicinc.com, dmitry.baryshkov@oss.qualcomm.com,
        dri-devel@lists.freedesktop.org
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDAyMSBTYWx0ZWRfX0nuLHgCLUP7z
 AoBmTDTRUuv/cpJhLlzbSQeFUduq0cFhFyt3mTmSySJcm/QzyyAx6USmn6SkVKzRdfSQQx4GCLi
 UahvYzZ/QhX0bIDVb81y7DZFYdL6Hww=
X-Authority-Analysis: v=2.4 cv=c/8+0h9l c=1 sm=1 tr=0 ts=6b1cdabd cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=YTtfn113Cs-F0t8Y9QMA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-ORIG-GUID: pmSqcFJ37EhfuB3xyBHDPMHZnmp1cuRw
X-Proofpoint-GUID: pmSqcFJ37EhfuB3xyBHDPMHZnmp1cuRw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDAyMSBTYWx0ZWRfX76p2v0B7cYGw
 wCqXgGdtK6LInY4Rcs1h3p3x6IevcL98fLPTrO9AmTyT1w97dg0gvejBDuRfOia3p2BfWLNRMyn
 frEwbmJuzstHBPlAY6U/8jFoO+I1+oktLwaabDfgov+sK27D5ztD9AnJe4uTqhA11HsUAjBhFfB
 avmTuzT1C2K44ohY8d0apQBhxgAB/KPFxEOKr+NbsaCpIPV6/cZe56YSbZqMynFiwEisA5OeUTD
 Kj8E0s9f2pg9HrkVI48dK+UexqqAWKIlDkG/dWIUaGSGMvfJKpTndDw1INOH3+moSFerLkpTeJA
 LN1gcfj7tVW893/lLw5/g4ADQXdCPF6sLzB8aoGpC/MzIzoTspOiPyb+fr2uggxb1zAWyNpdqoc
 7YDe23CV9EwxfjsNpVx3prbuxGUcTgqba4LjQZxoranjv6U5OLWZvfdj4gN7Gve2QrAmfDaBdFV
 xMO0IIeXMNil2i474jg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120021

fastrpc_rpmsg_probe() currently registers the FastRPC device nodes
synchronously before returning, with no way to know the DSP's
compute capability at that point. A later change needs that
capability available at probe time, to decide per domain whether an
additional unsigned PD device node should be created, and further
capability-driven decisions are expected to build on this same
probe-time query going forward, so it's worth having the capability
cached and ready rather than queried ad hoc per feature.

Move device node registration into fastrpc_register_devices(), and
run it from a new per-channel ordered workqueue instead of inline in
probe(): queue a work item that first queries the DSP for its
attributes using a throwaway fastrpc_user/session, caches the result
in cctx->dsp_attributes, and then calls fastrpc_register_devices().
Probe returns immediately without waiting on the DSP.

The duplicate-ADSP-session block is also moved into
fastrpc_register_devices(), ahead of any fastrpc_device_register()
call: since device node registration now happens after
fastrpc_cb_devices_create() instead of before it, sessions may
already be allocated by the time the node appears, and duplicating
session state before exposing the node avoids copying a session that
a racing open() has already marked used.

fastrpc_rpmsg_remove() cancels and drains the capability-query work
(after notifying any in-flight invocation so it can't stay blocked
on a DSP that is going away) before destroying the workqueue, so the
work can never run against a channel that has already been torn
down. Device node deregistration is kept after this drain, since the
capability-query work may still be the one registering the nodes.

Device registration moving out from under probe()'s synchronous
control also means fastrpc_device_open() can no longer assume that a
live device node implies a non-NULL cctx->rpdev: it now re-checks
cctx->rpdev, under the same lock fastrpc_rpmsg_remove() uses to clear
it and notify cctx->users, both before doing any work and again right
before linking the new fastrpc_user onto cctx->users.

Note: if fastrpc_register_devices() fails from within this work, it's
just logged for now; retrying is left as a follow-up.

Signed-off-by: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 316 ++++++++++++++++++++++++++++++++++++++++---------
 1 file changed, 263 insertions(+), 53 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index ea0adc8f8..2c662d463 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -28,6 +28,7 @@
 #include <linux/bitops.h>
 #include <linux/compiler.h>
 #include <linux/iopoll.h>
+#include <linux/workqueue.h>
 
 #define ADSP_DOMAIN_ID (0)
 #define MDSP_DOMAIN_ID (1)
@@ -340,6 +341,10 @@ struct fastrpc_channel_ctx {
 	atomic_t ctx_seq;
 	u64 dma_mask;
 	const struct fastrpc_soc_data *soc_data;
+	/* Per-channel workqueue for the probe-time DSP capability query */
+	struct workqueue_struct *cap_wq;
+	struct work_struct cap_query_work;
+	char domain[8];
 };
 
 struct fastrpc_device {
@@ -1873,11 +1878,24 @@ static int fastrpc_device_open(struct inode *inode, struct file *filp)
 	struct fastrpc_channel_ctx *cctx;
 	struct fastrpc_device *fdevice;
 	struct fastrpc_user *fl = NULL;
+	struct rpmsg_device *rpdev;
 	unsigned long flags;
 
 	fdevice = miscdev_to_fdevice(filp->private_data);
 	cctx = fdevice->cctx;
 
+	/*
+	 * The device node can still be open()able for a short time after
+	 * fastrpc_rpmsg_remove() has cleared cctx->rpdev (misc_deregister()
+	 * only runs once the capability-query work is fully drained). Bail
+	 * out now instead of racing a NULL cctx->rpdev below.
+	 */
+	spin_lock_irqsave(&cctx->lock, flags);
+	rpdev = cctx->rpdev;
+	spin_unlock_irqrestore(&cctx->lock, flags);
+	if (!rpdev)
+		return -ENODEV;
+
 	fl = kzalloc_obj(*fl);
 	if (!fl)
 		return -ENOMEM;
@@ -1898,17 +1916,32 @@ static int fastrpc_device_open(struct inode *inode, struct file *filp)
 
 	fl->sctx = fastrpc_session_alloc(fl);
 	if (!fl->sctx) {
-		dev_err_ratelimited(&cctx->rpdev->dev, "No session available\n");
+		dev_err_ratelimited(&rpdev->dev, "No session available\n");
 		mutex_destroy(&fl->mutex);
 		kfree(fl);
 		fastrpc_channel_ctx_put(cctx);
 		return -EBUSY;
 	}
 
+	kref_init(&fl->refcount);
+
+	/*
+	 * Re-check under the same lock fastrpc_rpmsg_remove() uses to clear
+	 * cctx->rpdev and notify cctx->users: either this fl is linked before
+	 * that notify loop runs (so it's included), or cctx->rpdev is already
+	 * NULL here (so it's rejected) -- never linked in and missed by it.
+	 */
 	spin_lock_irqsave(&cctx->lock, flags);
+	if (!cctx->rpdev) {
+		spin_unlock_irqrestore(&cctx->lock, flags);
+		fastrpc_session_free(cctx, fl->sctx);
+		mutex_destroy(&fl->mutex);
+		kfree(fl);
+		fastrpc_channel_ctx_put(cctx);
+		return -ENODEV;
+	}
 	list_add_tail(&fl->user, &cctx->users);
 	spin_unlock_irqrestore(&cctx->lock, flags);
-	kref_init(&fl->refcount);
 
 	return 0;
 }
@@ -2604,6 +2637,196 @@ static int fastrpc_device_register(struct device *dev, struct fastrpc_channel_ct
 	return err;
 }
 
+static int fastrpc_register_devices(struct fastrpc_channel_ctx *cctx,
+				    struct rpmsg_device *rpdev)
+{
+	struct device *rdev = &rpdev->dev;
+	int err, i;
+
+	/*
+	 * Duplicate the ADSP sessions before any device node is registered
+	 * below: misc_register() lets userspace open() and allocate a
+	 * session immediately, and that allocation can mark session[sesscount - 1]
+	 * used before it's copied into the new slots.
+	 */
+	if (cctx->domain_id == ADSP_DOMAIN_ID && cctx->sesscount > 0) {
+		struct fastrpc_session_ctx *last_sess;
+		struct fastrpc_session_ctx *dup_sess;
+		unsigned long flags;
+
+		spin_lock_irqsave(&cctx->lock, flags);
+		last_sess = &cctx->session[cctx->sesscount - 1];
+		for (i = 0; i < FASTRPC_DUP_SESSIONS; i++) {
+			if (cctx->sesscount >= FASTRPC_MAX_SESSIONS)
+				break;
+			dup_sess = &cctx->session[cctx->sesscount++];
+			memcpy(dup_sess, last_sess, sizeof(*dup_sess));
+		}
+		spin_unlock_irqrestore(&cctx->lock, flags);
+	}
+
+	switch (cctx->domain_id) {
+	case ADSP_DOMAIN_ID:
+	case MDSP_DOMAIN_ID:
+	case SDSP_DOMAIN_ID:
+		/* Unsigned PD offloading is only supported on CDSP and GDSP */
+		cctx->unsigned_support = false;
+		err = fastrpc_device_register(rdev, cctx, cctx->secure, cctx->domain);
+		if (err)
+			goto err_deregister_fdev;
+		break;
+	case CDSP_DOMAIN_ID:
+	case GDSP_DOMAIN_ID:
+		cctx->unsigned_support = true;
+		/* Create both device nodes so that we can allow both Signed and Unsigned PD */
+		err = fastrpc_device_register(rdev, cctx, true, cctx->domain);
+		if (err)
+			goto err_deregister_fdev;
+
+		err = fastrpc_device_register(rdev, cctx, false, cctx->domain);
+		if (err)
+			goto err_deregister_fdev;
+		break;
+	default:
+		err = -EINVAL;
+		goto err_deregister_fdev;
+	}
+
+	return 0;
+
+err_deregister_fdev:
+	if (cctx->fdevice)
+		misc_deregister(&cctx->fdevice->miscdev);
+	if (cctx->secure_fdevice)
+		misc_deregister(&cctx->secure_fdevice->miscdev);
+
+	return err;
+}
+
+static void fastrpc_cap_query_work(struct work_struct *work)
+{
+	struct fastrpc_channel_ctx *cctx =
+		container_of(work, struct fastrpc_channel_ctx, cap_query_work);
+	struct rpmsg_device *rpdev;
+	struct device *rdev;
+	u32 *dsp_attributes;
+	struct fastrpc_user *fl;
+	unsigned long flags;
+	int err;
+
+	/*
+	 * fastrpc_rpmsg_remove() can race this work and clear cctx->rpdev
+	 * right before cancel_work_sync() waits on it. Take a stable,
+	 * locked snapshot instead of reading cctx->rpdev unlocked: if the
+	 * channel is already gone there's nothing left to query or
+	 * register, and remove() owns the teardown.
+	 */
+	spin_lock_irqsave(&cctx->lock, flags);
+	rpdev = cctx->rpdev;
+	spin_unlock_irqrestore(&cctx->lock, flags);
+	if (!rpdev)
+		return;
+	rdev = &rpdev->dev;
+
+	fl = kzalloc_obj(*fl);
+	if (!fl)
+		goto register_devices;
+
+	spin_lock_init(&fl->lock);
+	mutex_init(&fl->mutex);
+	INIT_LIST_HEAD(&fl->pending);
+	INIT_LIST_HEAD(&fl->interrupted);
+	INIT_LIST_HEAD(&fl->maps);
+	INIT_LIST_HEAD(&fl->mmaps);
+	INIT_LIST_HEAD(&fl->user);
+	fl->cctx = cctx;
+	fl->pd = ROOT_PD;
+	kref_init(&fl->refcount);
+	fastrpc_channel_ctx_get(cctx);
+
+	fl->sctx = fastrpc_session_alloc(fl);
+	if (!fl->sctx) {
+		dev_warn(rdev, "no session for capability query, skipping\n");
+		fastrpc_user_put(fl);
+		goto register_devices;
+	}
+
+	dsp_attributes = kzalloc_objs(*dsp_attributes, FASTRPC_MAX_DSP_ATTRIBUTES);
+	if (!dsp_attributes)
+		goto err_cleanup_register;
+
+	/*
+	 * Linked into cctx->users so fastrpc_rpmsg_remove() can abort us
+	 * via fastrpc_notify_users() instead of waiting out the timeout.
+	 */
+	spin_lock_irqsave(&cctx->lock, flags);
+	if (!cctx->rpdev) {
+		spin_unlock_irqrestore(&cctx->lock, flags);
+		kfree(dsp_attributes);
+		fastrpc_session_free(cctx, fl->sctx);
+		fl->sctx = NULL;
+		fastrpc_user_put(fl);
+		return;
+	}
+	list_add_tail(&fl->user, &cctx->users);
+	spin_unlock_irqrestore(&cctx->lock, flags);
+
+	err = fastrpc_get_info_from_dsp(fl, dsp_attributes, FASTRPC_MAX_DSP_ATTRIBUTES);
+
+	/*
+	 * On -ETIMEDOUT, fastrpc_internal_invoke() leaves the ctx parked on
+	 * fl->pending for a possible late DSP answer or a future SSR to
+	 * resolve, and fastrpc_notify_users() can only find it through
+	 * cctx->users: unlinking fl here would orphan that ctx forever if
+	 * the DSP never answers (e.g. it crashed). Every other outcome means
+	 * the ctx is already fully unlinked, so fl can leave cctx->users now.
+	 */
+	if (err != -ETIMEDOUT) {
+		spin_lock_irqsave(&cctx->lock, flags);
+		/*
+		 * list_del_init(), not list_del(): fastrpc_user_free() removes
+		 * fl from this same list again on the final put, so leave it
+		 * pointing to itself instead of to LIST_POISON.
+		 */
+		list_del_init(&fl->user);
+		spin_unlock_irqrestore(&cctx->lock, flags);
+	}
+
+	if (err == -EPIPE) {
+		/* Channel is going away; remove() will tear it down. */
+		kfree(dsp_attributes);
+		fastrpc_session_free(cctx, fl->sctx);
+		fl->sctx = NULL;
+		fastrpc_user_put(fl);
+		return;
+	}
+
+	if (!err) {
+		spin_lock_irqsave(&cctx->lock, flags);
+		memcpy(cctx->dsp_attributes, dsp_attributes,
+		       FASTRPC_MAX_DSP_ATTRIBUTES_LEN);
+		cctx->valid_attributes = true;
+		spin_unlock_irqrestore(&cctx->lock, flags);
+		dev_dbg(rdev, "DSP capabilities cached at probe time\n");
+	} else if (err == DSP_UNSUPPORTED_API) {
+		dev_info(rdev, "DSP does not support capability query\n");
+	} else {
+		dev_warn(rdev,
+			 "probe-time capability query failed (%d), will retry on demand\n",
+			 err);
+	}
+
+err_cleanup_register:
+	kfree(dsp_attributes);
+	fastrpc_session_free(cctx, fl->sctx);
+	fl->sctx = NULL;
+	fastrpc_user_put(fl);
+
+register_devices:
+	if (fastrpc_register_devices(cctx, rpdev))
+		dev_err(rdev, "failed to register device nodes\n");
+}
+
 static int fastrpc_get_domain_id(const char *domain)
 {
 	if (!strncmp(domain, "adsp", 4))
@@ -2792,57 +3015,25 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 	if (err)
 		goto err_free_data;
 
-	switch (domain_id) {
-	case ADSP_DOMAIN_ID:
-	case MDSP_DOMAIN_ID:
-	case SDSP_DOMAIN_ID:
-		/* Unsigned PD offloading is only supported on CDSP and GDSP */
-		data->unsigned_support = false;
-		err = fastrpc_device_register(rdev, data, secure_dsp, domain);
-		if (err)
-			goto err_depopulate;
-		break;
-	case CDSP_DOMAIN_ID:
-	case GDSP_DOMAIN_ID:
-		data->unsigned_support = true;
-		/* Create both device nodes so that we can allow both Signed and Unsigned PD */
-		err = fastrpc_device_register(rdev, data, true, domain);
-		if (err)
-			goto err_depopulate;
+	strscpy(data->domain, domain, sizeof(data->domain));
 
-		err = fastrpc_device_register(rdev, data, false, domain);
-		if (err)
-			goto err_deregister_fdev;
-		break;
-	default:
-		err = -EINVAL;
+	data->cap_wq = alloc_ordered_workqueue("fastrpc_cap_wq_%s", WQ_HIGHPRI,
+					       domain);
+	if (!data->cap_wq) {
+		err = -ENOMEM;
 		goto err_depopulate;
 	}
+	INIT_WORK(&data->cap_query_work, fastrpc_cap_query_work);
 
-	if (data->domain_id == ADSP_DOMAIN_ID && data->sesscount > 0) {
-		struct fastrpc_session_ctx *last_sess;
-		struct fastrpc_session_ctx *dup_sess;
-		unsigned long flags;
-
-		spin_lock_irqsave(&data->lock, flags);
-		last_sess = &data->session[data->sesscount - 1];
-		for (i = 0; i < FASTRPC_DUP_SESSIONS; i++) {
-			if (data->sesscount >= FASTRPC_MAX_SESSIONS)
-				break;
-			dup_sess = &data->session[data->sesscount++];
-			memcpy(dup_sess, last_sess, sizeof(*dup_sess));
-		}
-		spin_unlock_irqrestore(&data->lock, flags);
-	}
+	/*
+	 * Device node registration (and the capability query that decides
+	 * whether an unsigned PD node is also needed) happens asynchronously
+	 * so a slow or unresponsive DSP cannot stall probe().
+	 */
+	queue_work(data->cap_wq, &data->cap_query_work);
 
 	return 0;
 
-err_deregister_fdev:
-	if (data->fdevice)
-		misc_deregister(&data->fdevice->miscdev);
-	if (data->secure_fdevice)
-		misc_deregister(&data->secure_fdevice->miscdev);
-
 err_depopulate:
 	/*
 	 * A registered device node may already have been opened, so a user
@@ -2870,19 +3061,38 @@ static void fastrpc_rpmsg_remove(struct rpmsg_device *rpdev)
 	struct fastrpc_user *user;
 	unsigned long flags;
 
-	if (cctx->fdevice)
-		misc_deregister(&cctx->fdevice->miscdev);
-
-	if (cctx->secure_fdevice)
-		misc_deregister(&cctx->secure_fdevice->miscdev);
-
-	/* No invocations past this point */
+	/*
+	 * No invocations past this point. Do this before cancel_work_sync()
+	 * below: the probe-time capability query may be blocked waiting on a
+	 * response from the very DSP that's going away, and
+	 * fastrpc_notify_users() is what wakes it back up with -EPIPE.
+	 * fastrpc_device_open() checks cctx->rpdev under the same lock
+	 * before linking a new fl onto cctx->users, so no fl added after
+	 * this point is missed here.
+	 */
 	spin_lock_irqsave(&cctx->lock, flags);
 	cctx->rpdev = NULL;
 	list_for_each_entry(user, &cctx->users, user)
 		fastrpc_notify_users(user);
 	spin_unlock_irqrestore(&cctx->lock, flags);
 
+	/*
+	 * Wait for the capability query (and the device node registration it
+	 * may still be running) to fully finish before deregistering: it
+	 * captured rpdev before this function ran and does not re-check
+	 * cctx->rpdev, so it can still be registering the node concurrently.
+	 */
+	if (cctx->cap_wq) {
+		cancel_work_sync(&cctx->cap_query_work);
+		destroy_workqueue(cctx->cap_wq);
+	}
+
+	if (cctx->fdevice)
+		misc_deregister(&cctx->fdevice->miscdev);
+
+	if (cctx->secure_fdevice)
+		misc_deregister(&cctx->secure_fdevice->miscdev);
+
 	if (cctx->remote_heap_size && cctx->vmcount) {
 		u64 src_perms = 0;
 		int err, i;

-- 
2.34.1

