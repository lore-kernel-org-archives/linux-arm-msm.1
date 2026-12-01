Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114685;
	b=rOycjGKGRVM7f2jwdkYqumJeShW9idLKnZ8vzM2f5loUdNuARbNNJ+ajgx6hfncuZXjB
	 yMQdnag3BlN7bSBuUxShnaK2o8V3Q3tYVs0c1OnLRxyib2lqEMRVYwAOBiZ5M8YSCMzYN
	 W6geP6oTuAaIYXHthT9MYgrYqvYD0ZXWIdr/NmkWXQm5vmv6fDr3nXEEQmAn1hWhio/l2
	 4sRJuHLHv0eMLgJuNYeuS7HY23BSMCp8dtZ30J3tTJEMZZ/nAAoYkkLz+vEq4uCSz/6QF
	 ocL6KlDmoOAWzPcS+uYmkx10SFnOq6C3nHucHuUgmU7K9FedfS6umoSWy/tmj3DokBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114685;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=k//Ms7HNEb6Sv9RRVn+hhSMIftEtMJZDT+TJ2k43bxc=;
	b=5TzFoSeRGPqekYPDotADDslrVV7Ymwj7+vpUThDrj66lKG96zcJKB/Y4CQfqiFedHAx0
	 KGjR9NSh6ZMhEvPGdaQsnI3v/RGxAFW03H2J+9lL6NI+efaRLheEloZwHScuoQOIunI5y
	 1VmJEitxIjt5QpG86f9WZO3jwLnDCscV66UyETMJhX/7GbA8qdrj6kr6vn6vArfH1CjWU
	 hQeGAnzxE4wim9QC77CXo64rToj2DxWPsZvJ0g9rFKJ6zvJoA2elqcscspzb2/CCVWPQq
	 uDWn2JfrdkmWfhaudQmQVC8W6rcmxQrjsnkaqU0ntdvH5CmQC4akVC07MzOA7K6CdUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aZ0RelYu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bL57w5SI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6958F606A327
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 08:44:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6958F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aZ0RelYu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bL57w5SI
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B18UkK81240806
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 08:44:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=k//Ms7HNEb6Sv9RRVn+hhSMIftEtMJZDT+T
	J2k43bxc=; b=aZ0RelYupJXOkLqPz+sC0bsLAFP/8HinxKevVyPMse0GEfZhpxD
	zqtsEziyHJMo3TVms/JXmWyh8bn3Fx6/m9ojr8ymZicdAFxVepS2Sntlt+ZZwQIw
	Bqk7GH4nZSjJmBtbyZl/piK20pUd3ZzPyjFUTJb5lWKodpz/xysdptXfoIntPNPu
	VeSoz6hTqCymSweCNoFdsBGM+JOfRuFcFmORcICCLJfmaIMyIwzcE4fqekTCagnT
	4gXSd0W/e9rRfN1pgZSbeIzr0lOMQLuQJYtHxCk5wylZ9eEcbkE6qx/NXcWuAuN+
	2fIS6GODd6cmAxLx74EV7m/s/5fSbC2Jk0A==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb61c14-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 08:44:44 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdb8c46e240so6885130a12.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 00:44:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796114684; x=1796719484; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k//Ms7HNEb6Sv9RRVn+hhSMIftEtMJZDT+TJ2k43bxc=;
        b=bL57w5SIPLWGDa+ibg2AmDeH2CSKhNAvsqM8OexEjbx/zxuxtb/VARNia97c+en9m+
         vaAjmwVYRsPF2gA2wigV6ykxf9ZrrVxoqnumxpeayy/DhQ60YCvo3sc3jikMlzvXXxdO
         AsFmwWHLgjfJN42EHlRvFYkEtJev9PUxvFjtSkynVDj0JF2CoOK7R7kgEbqSd5ap1oZm
         MaYDFeGZ3bPVXYFoes4T+Ar0/m+Gg5dMjVyOgvTR6BYegKupE4nAoxfGmvy79+mdm+rh
         zhrtUNiDDTdpdlVPfzXeVsvHCNXQRMr7eHDih0yAkx4VfaXqYDi/u+cr7hgD7zsWyj2M
         1jVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114684; x=1796719484;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k//Ms7HNEb6Sv9RRVn+hhSMIftEtMJZDT+TJ2k43bxc=;
        b=noRDo3SfIs1TX2PkNDs1tYn2nUZ7Vp3ZzyRGwlVRGuvGZ2W1vQNhj9dEjc4JpahSQx
         O/4uXLLJPE3dzsycmLlbUxdiK4+wZH45sFjMHEfPU0ZP+m960BbiYLDac7ZB7ocbWj+w
         pC1FlYWfVHXbq9cOfYF7z/4ffCF0903kJAXun4pdRoFrPu93zt00Nspfmrz12/YdQCyh
         QH+8fST5Ls+ASf5vlUJy+qwzdZ3/AdlmXTYkLWkpClB+GEahZiG57f2828sCO5YmdFvO
         k8NuJb9/btsg3NkB1zS0XZAwbgO6ag2w1F03MEtxHkk+5DpUSWgGOMMH7BfzXH4ycFZi
         RfYw==
X-Forwarded-Encrypted: i=1; AL+hErFYd8tHaywZanR6RoSPxW5Gf1f4Pze5eW0SvUaGY6aSNBz+Y+UcXMkZIoVvRLFkrSo+FL+N/HeqavtCPm9u@vger.kernel.org
X-Gm-Message-State: APuU4Z+Mld0i+XcuckKc6zryo9tcM+Bh2K7Bbg0otY7EuEKE+2jl6Mp4
	ZhOtumHcv1WXyREOZiV5Dr+GSBMcSMqry4l2fG2n3KOycUNoOWnAqH4HAVMEfMXGqK+JlMypz/A
	ivvD5WcYp7zt9/g3TlObbyrhoHTLW8kikIfcBVoAhO01rH4fcaNtyFTxKy6K3onJJKH8i
X-Gm-Gg: AZFdTZcf3QKq4kkoFiaSme1uudI41Ri26lqKRHeZ2nc4d5S6rL+mC/hNTfbPk0h3kmx
	D0qOw+rOYz8n+TziKXxtM3URRDDgIazDHMnWUJM7/wGLE16O1mMU9EFfB2ewL9Ti9l15ftMpEkH
	qfbF3P8Z7jVILMpXNMFQMCmiDW9oGiGvpPzgwatc8AmMvv6XOpYhshojGK3X6OabTArTPn2DunK
	q9aFfsj8Wn+pfsf48mHbGjw5PBnJzjJVjA/rR4h2mTxf0p1PfdhGN5uXePbJmCI+L0iI5L+oxQf
	G4Gm/uH6VVA1xeLZG3fzMV446Nin3l1aiwMV6sAZef41B/Puwfku420cw2G8bNxxfX0PMm1ytSN
	GhhZT6zSt6qCHahXG/kPewAIOJxp9FjS6AvmLFVZThg9W24wfO1MOGXZ9V94Sb7/K6I3jZtiZOI
	wewFV52Nry+1P3pEkjPsTbXW6lhUnxhUJo
X-Received: by 2002:a17:90b:2f0e:b0:3b4:fd89:5f97 with SMTP id 98e67ed59e1d1-3b4fd8969ffmr20555974a91.33.1796114683639;
        Tue, 01 Dec 2026 00:44:43 -0800 (PST)
X-Received: by 2002:a17:90b:2f0e:b0:3b4:fd89:5f97 with SMTP id 98e67ed59e1d1-3b4fd8969ffmr20555953a91.33.1796114683046;
        Tue, 01 Dec 2026 00:44:43 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad48786sm56240292a91.9.2026.12.01.00.44.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:44:42 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH] misc: fastrpc: Keep compute-cb devices across channel removal
Date: Tue,  1 Dec 2026 16:44:30 +0800
Message-ID: <20261201084430.398721-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfX2mgddgO7a01C
 KJFU4y3I0/J3Qm5Dw/qiDtooGhSgQ/PY+NhSfVmCJ0+gyWSijOnPNgBFUBP80KNPZDEV4DRTJK2
 4knFfHlaPSGNy8EJ6kGfsPoypM65qKI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfXxLsf8DWgqECX
 1qZxkvNdNqNkycyMmMXVzZJ4wGPhu0vE9eR7+Vy4P+FlJUGB5YbEzzTU07XeBJFGHkQfWhVOrVh
 fPIgS+3gUrUt18R6N+WYJpaiSrAf0HzAIljCOR+Z0mwMJ8LMskK77/Y7Fq0aKJBrheC9h0h35UI
 SmBw4UAzJhSYxY2MNwj9Nd8nErFgw0Tp6FiXj5A3I8QfxyIckZJDAgUC7UtsOitt3pmkW6mlisk
 eimXMIdICa1lz/FHVyKXN0HQXWS+PVg17jLJqD5a0t+j5d+Nb9pM3x4uQ0BweWpeOClDm21z9JA
 J7e3/m9ulXO9MRUFc4R0TPDyR63kWhBPyp82VgK5p9rO4yG5PU2xTZKL1bdahTy4RlVJD+/jdxS
 6LUsUP8saWqL1Akumm6uQRoq8XL0YV7Kn3qmAytONtfCC1kiLtPGU4LbR0seqNn61RjPOrdGjpZ
 sLgK+DCbl1Dgi49BgGw==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0e88fc cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=inn7Eo0JEz48Whc_CUIA:9 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-ORIG-GUID: mvY8GJw4ptB4GXrDoKH-bkWoPbgOR3D5
X-Proofpoint-GUID: mvY8GJw4ptB4GXrDoKH-bkWoPbgOR3D5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010034

The memory of an exported dma-buf, of an invoke context and of the init,
map and mmap buffers of a fastrpc_user is allocated against a compute-cb
device. Userspace may release it only after the channel has been removed,
e.g. when a fastrpc daemon closes its dma-bufs in response to the remote
processor crashing, but fastrpc_rpmsg_remove() destroys the compute-cb
devices right away. Once a device is deleted, iommu_deinit_device()
frees its IOMMU domain and clears its dma_iommu flag, so the later
dma_free_coherent() is handed a freed device:

  Unable to handle kernel paging request at virtual address 0000d4d5dddf6748
  ...
  CPU: 7 UID: 0 PID: 735 Comm: cdsprpcd ...
  pc : dma_free_attrs+0xbc/0xfc
  lr : dma_free_attrs+0x50/0xfc
  Call trace:
   dma_free_attrs+0xbc/0xfc (P)
   fastrpc_release+0x28/0x40 [fastrpc]
   dma_buf_release+0x40/0xa0
   dentry_kill+0xec/0x2d4
   finish_dput+0x1c/0x90
   dput+0x3c/0x40
   __fput+0x110/0x2f0
   fput_close_sync+0x40/0x100
   __arm64_sys_close+0x38/0x7c

A reference on the device would not help, as the IOMMU domain goes away
at device_del() regardless, and the buffers can't be freed at channel
removal either, as userspace may still have them mapped.

Keep the compute-cb devices for as long as the module is loaded instead.
Create them without a parent, so that they don't hang off the rpmsg
device, reuse them on a later probe of the channel, and only invalidate
the sessions on removal. Destroy them at module exit, by which time the
exported dma-bufs and open fastrpc files, which pin the module, are all
gone. A device that failed DMA/IOMMU configuration is still destroyed
straight away, as nothing can have used it.

The issue is seen on Nord Ride by crashing a CDSP while cdsprpcd holds
a fastrpc dma-buf.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 71 +++++++++++++++++++++++++++++-------------
 1 file changed, 50 insertions(+), 21 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 47cbfd4ba706..d387de21fd46 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -2431,9 +2431,9 @@ static const struct file_operations fastrpc_fops = {
 	.compat_ioctl = fastrpc_device_ioctl,
 };
 
-static int fastrpc_cb_init(struct platform_device *pdev)
+static int fastrpc_cb_init(struct fastrpc_channel_ctx *cctx,
+			   struct platform_device *pdev)
 {
-	struct fastrpc_channel_ctx *cctx;
 	struct fastrpc_session_ctx *sess;
 	struct device *dev = &pdev->dev;
 	unsigned long flags;
@@ -2441,10 +2441,6 @@ static int fastrpc_cb_init(struct platform_device *pdev)
 	u32 sid = 0;
 	int rc;
 
-	cctx = dev_get_drvdata(dev->parent);
-	if (!cctx)
-		return -EINVAL;
-
 	if (of_property_read_u32(dev->of_node, "reg", &sid))
 		dev_info(dev, "FastRPC Session ID not specified in DT\n");
 
@@ -2474,10 +2470,8 @@ static int fastrpc_cb_init(struct platform_device *pdev)
 	return 0;
 }
 
-static void fastrpc_cb_devices_destroy(struct rpmsg_device *rpdev)
+static void fastrpc_cb_sessions_invalidate(struct fastrpc_channel_ctx *cctx)
 {
-	struct fastrpc_channel_ctx *cctx = dev_get_drvdata(&rpdev->dev);
-	struct device *rdev = &rpdev->dev;
 	unsigned long flags;
 	int i;
 
@@ -2485,12 +2479,21 @@ static void fastrpc_cb_devices_destroy(struct rpmsg_device *rpdev)
 	for (i = 0; i < cctx->sesscount; i++)
 		cctx->session[i].valid = false;
 	spin_unlock_irqrestore(&cctx->lock, flags);
-
-	device_for_each_child_reverse(rdev, NULL, of_platform_device_destroy);
 }
 
+/*
+ * Buffers allocated against a CB device, e.g. an exported dma-buf or the
+ * init memory of a fastrpc_user, can outlive the channel that created the
+ * device: userspace may keep them across a remoteproc restart and only
+ * release them afterwards. Freeing them takes the device's IOMMU domain,
+ * which is torn down once the device is deleted, so a CB device is never
+ * destroyed along with its channel. It is created by the first probe of
+ * the channel, without a parent so that it doesn't hang off the rpmsg
+ * device, reused by every later probe and destroyed at module exit only.
+ */
 static int fastrpc_cb_devices_create(struct rpmsg_device *rpdev)
 {
+	struct fastrpc_channel_ctx *cctx = dev_get_drvdata(&rpdev->dev);
 	struct device *rdev = &rpdev->dev;
 	struct platform_device *pdev;
 	struct device_node *np;
@@ -2500,10 +2503,16 @@ static int fastrpc_cb_devices_create(struct rpmsg_device *rpdev)
 		if (!of_device_is_compatible(np, "qcom,fastrpc-compute-cb"))
 			continue;
 
-		pdev = of_platform_device_create(np, NULL, rdev);
+		pdev = of_find_device_by_node(np);
+		if (pdev) {
+			/* Still registered, so the reference isn't needed */
+			put_device(&pdev->dev);
+			goto init;
+		}
+
+		pdev = of_platform_device_create(np, NULL, NULL);
 		if (!pdev) {
 			of_node_put(np);
-			fastrpc_cb_devices_destroy(rpdev);
 			return -ENODEV;
 		}
 
@@ -2521,22 +2530,20 @@ static int fastrpc_cb_devices_create(struct rpmsg_device *rpdev)
 		    !device_iommu_mapped(&pdev->dev))
 			err = -ENODEV;
 		if (err) {
+			of_platform_device_destroy(&pdev->dev, NULL);
 			if (err == -EPROBE_DEFER) {
 				of_node_put(np);
-				fastrpc_cb_devices_destroy(rpdev);
 				return err;
 			}
 
 			dev_err(rdev, "skipping %pOF: failed to configure DMA/IOMMU: %d\n",
 				np, err);
-			of_platform_device_destroy(&pdev->dev, NULL);
 			continue;
 		}
-
-		err = fastrpc_cb_init(pdev);
+init:
+		err = fastrpc_cb_init(cctx, pdev);
 		if (err) {
 			of_node_put(np);
-			fastrpc_cb_devices_destroy(rpdev);
 			return err;
 		}
 	}
@@ -2544,6 +2551,14 @@ static int fastrpc_cb_devices_create(struct rpmsg_device *rpdev)
 	return 0;
 }
 
+static int fastrpc_cb_device_destroy(struct device *dev, void *data)
+{
+	if (of_device_is_compatible(dev->of_node, "qcom,fastrpc-compute-cb"))
+		of_platform_device_destroy(dev, NULL);
+
+	return 0;
+}
+
 static int fastrpc_device_register(struct device *dev, struct fastrpc_channel_ctx *cctx,
 				   bool is_secured, const char *domain)
 {
@@ -2911,7 +2926,7 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 
 	err = fastrpc_cb_devices_create(rpdev);
 	if (err)
-		goto err_deregister_fdev;
+		goto err_invalidate_sessions;
 
 	if (data->domain_id == ADSP_DOMAIN_ID && data->sesscount > 0) {
 		struct fastrpc_session_ctx *last_sess;
@@ -2930,6 +2945,8 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 
 	return 0;
 
+err_invalidate_sessions:
+	fastrpc_cb_sessions_invalidate(data);
 err_deregister_fdev:
 	if (data->fdevice)
 		misc_deregister(&data->fdevice->miscdev);
@@ -2978,7 +2995,7 @@ static void fastrpc_rpmsg_remove(struct rpmsg_device *rpdev)
 
 	fastrpc_remote_heap_release(cctx, rpdev);
 
-	fastrpc_cb_devices_destroy(rpdev);
+	fastrpc_cb_sessions_invalidate(cctx);
 
 	fastrpc_channel_ctx_put(cctx);
 }
@@ -3065,7 +3082,19 @@ static struct rpmsg_driver fastrpc_driver = {
 	},
 };
 
-module_rpmsg_driver(fastrpc_driver);
+static int __init fastrpc_init(void)
+{
+	return register_rpmsg_driver(&fastrpc_driver);
+}
+module_init(fastrpc_init);
+
+static void __exit fastrpc_exit(void)
+{
+	unregister_rpmsg_driver(&fastrpc_driver);
+	/* Exported dma-bufs and open fastrpc files pin the module, none is left */
+	device_for_each_child_reverse(&platform_bus, NULL, fastrpc_cb_device_destroy);
+}
+module_exit(fastrpc_exit);
 
 MODULE_DESCRIPTION("Qualcomm FastRPC");
 MODULE_LICENSE("GPL v2");
-- 
2.43.0

