Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797172913;
	b=HiU/bl7Jcku/Gkc2w3+AmeFDQyS0PxRAPgsLVeJmVhKVvlCq6RTS5d1jAi9H/34Am5nr
	 0vj7qxUMDF5LhwDtbRZ3DkWg/mcj6boT2CYjNm2NAM53+jTyA7qkuj54CwRNRvngB6zL1
	 ipySW1z1oLIttThebPtwQwhrYE2mdDCLCSDvQaqZuGZcD4aUsDi4LYM+rZX76OQ7beum0
	 WDBddyyV36fEoYBeUOx4KEE6dMaLz658ql6PoUTn+TUnrHqUHQZn0REN3R1IW1jferM89
	 1kc5ynMbTUPRprdyi9sOoeD94Z5s+ihOLNAsUYbYxOxacsJ/2chsBdcEE0lnC3F/fOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797172913;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=QCyIsVRhDlC4k3ASz1x/dgY0Pjm32PQnR9ZEKF4MT9U=;
	b=iFZy4ovtObWxtUS4YinS+bEQvxVVlidqM0cLcX5z1TGECmODj0umRJLc9BI5/H/chs5h
	 kvswVQ3sgD+8574LIMm9YYYLByAhNpy3Y7qmDbyECWwi67eEzXLV/iaGHcHPtlKHMhR87
	 qLbS2NR4HH3LqqcwbLVA4O3MaBkwqTpGxP4fj38WhettADZeR+iesag5hlWRtjEaQuiax
	 4U0WUiX0wMRWYhtkPtiezdxFYj4RzN+grdC6nDzTAP6AZmlUTTkEwB0rbU9fpn7jlkVFY
	 zsZoQTY97aTWK4M+ju1GEjhoIYvyX2VXPQKevWuDzu1X3QWzKtUnbycnWNJhTypwaoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jj82qkB4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="My1VMTX/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B18606A329
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 14:41:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85B18606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jj82qkB4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=My1VMTX/
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCKVwvA734213
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 14:41:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=QCyIsVRhDlC
	4k3ASz1x/dgY0Pjm32PQnR9ZEKF4MT9U=; b=jj82qkB45Qd9FfHAXXeJOlqJ9JN
	pSGMdbKhWaAlgxd+lKXMUlMFLJa/YqVqNJzx0gT3SY2LKOpjnCkeA0z5vAcOS01P
	YTDakctIq1sq5lidLakQ2raiPgGdVllWKchN8S3p79+tAt/RDJ1F/tlhyhwMBr7j
	mZH/HcNzt82n1xJz7+TRS9aQds79Yc2ZF6kRlI22FWYZAmWNkVWCx29+Ndtmaipr
	0yC/7FpPJb1tnDTp6hLKFZ9+rStQOpC8WvKJ5CChbfkGSNzmnjVY1blPl0FHesE9
	Np/WcnVJmr/jsTw7snkWMJM0IvkHwk5GuPUP38Fw7oFvUDtm9XzhhS1xTew==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykt2uqn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 14:41:52 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33713e5e6daso3395223eec.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 06:41:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797172912; x=1797777712; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QCyIsVRhDlC4k3ASz1x/dgY0Pjm32PQnR9ZEKF4MT9U=;
        b=My1VMTX/ZUdzJzBJvFP2HVjMRla0XD6QO4MFpZfqPFapl4ZbXjRisZgiY4dl2Dt7z+
         LNkZlmdgzHwWQxZbMPXpUoBSuxhlVhlBkLNjB/BXBUPgY6NFZKLdiZsTXFFkcXkzU57y
         Tx4S1/WzP85K2D2a/ssxshOuAlzgX/ounS2p1viqYOOlr86K6cqY95waGpv//nAhkpJF
         ICe2qlNlOKmp1gFy5Az/vICs2VVEBBul1w7GrXJERTYKCp0M9ZrKUOM2VNLqDad1fwxd
         dwsnKCkpR0OhhshFZjkbWYlCZ+0JAXWaIh3/g/YRcQJ8gc4UeAOTD4Xmrvjqc/xYnBTd
         I09g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797172912; x=1797777712;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QCyIsVRhDlC4k3ASz1x/dgY0Pjm32PQnR9ZEKF4MT9U=;
        b=ipXTWAsJ152CJvQQcu9jRTFWuB0XnxPLhNdmTO4NgNzb+xHh+Rh5q5puJuh0YfhMqo
         K5VEUOHPS6Inds3PHs0QvgaXGHjszE4NIkcBpyC4DTNqpn36ULCnYm6EZw+c4cE7IqP6
         NbbeaptwmfUKRWcf2tAHJIEOItnhHX83b3RcgC5E78oFSa0YAea7Id6KW2sFCMGdCu+6
         40I3uLhZ+YvlnozwyPcCoLgqAiJgYfnrC/SO8NOWh9yiDp8FcmR1F+UHArnLxCrL4P5t
         sYIJl4QxJ00zUwz4TRp0BYLOL9tbktUeGwtWfhlBg9RcnGlN0RWxnKNiocbFSeOulsvf
         e4xw==
X-Forwarded-Encrypted: i=1; AL+hErFepqfPKefRMqNIof92CgRTxcnAaVqZup9Nf8EQWozCuCXtOp1VKk6JdkDeOgq/MAnMZ7VelQ9aYQTi7NxO@vger.kernel.org
X-Gm-Message-State: AB4q+uEi4qM+x+gwGjQXUp9FaocjCM4vw2Oc8Me7xsphjZqsBub/Le3r
	x7VSBRPJ9O4nCTsGUac6wjQpXUgZL5cYR+DkLpKHx+ea8291hrubBpKp7UEa4a/35ohBEpGtXfV
	QFlniW260Z49aGtMrQFDqjBSgI9PehmJdcKw+zx7vs4+V/f30h5MRAmEWqAgkMs+SDtmf
X-Gm-Gg: AZFdTZdXP7mujf27Rl9G1qVi8JDwoWWr3XKf0WKW/Wp5eiGwxcGuBXVYZwUukkyFnla
	wJTO13PdwoyFV+rCQqMCwMNrLfKIlGx4ER7VRjc2gb/7oyXRrVoB/Oz4HdsJuygutT2MY3WgrKh
	EsCtnsWznwVQDnJ3OH9sHxojkU3Y5b5h1mHov+2CGd7xT4EcZW0wfCh4wYmFayVTE1GMQtkR8xr
	uN+jfCr6TksF7Ee00ZDbm6K5r1OGldtlob2SxTUEwhiuiXldAzhzdX18VVlDJKoOulK9pGUCJ7Q
	78ZJqIkTgNoDNHodWOj0rsHvmHZAt89OkjDjgNcJQGlirMcTnqq2ogI5e67BQoGdssXshi2ajWz
	rswnHF+Vi7j4RZkUWTiUEddYsB3ZQL1lj8Ky+6RYKl71vNW2JxgkowYtUKeplVMH72HLfIkpCVI
	t5S96Y3p4wBxKhcDjMD4ecUEpaybHG/OEesfFsO/yxwwM=
X-Received: by 2002:a05:7300:3b08:b0:386:de41:be4e with SMTP id 5a478bee46e88-389f63fdf08mr5949058eec.27.1797172911971;
        Sun, 13 Dec 2026 06:41:51 -0800 (PST)
X-Received: by 2002:a05:7300:3b08:b0:386:de41:be4e with SMTP id 5a478bee46e88-389f63fdf08mr5949026eec.27.1797172911401;
        Sun, 13 Dec 2026 06:41:51 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7289021sm18961778eec.2.2026.12.13.06.41.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 06:41:51 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Kumari Pallavi <kumari.pallavi@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        =?UTF-8?q?Lo=C3=AFc=20Minier?= <loic.minier@oss.qualcomm.com>,
        Andrey Derkach <gabin278@gmail.com>, Gray David <3059305632@qq.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>, stable@vger.kernel.org
Subject: [PATCH v2 1/2] misc: fastrpc: fix use-after-free of fastrpc_user in dma-buf ops
Date: Sun, 13 Dec 2026 22:41:37 +0800
Message-ID: <20261213144138.99522-2-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213144138.99522-1-shengchao.guo@oss.qualcomm.com>
References: <20261213144138.99522-1-shengchao.guo@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Zs14uN7G c=1 sm=1 tr=0 ts=6b1eaeb0 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=dZbOZ2KzAAAA:8 a=18y8kf0zGk2ujNoxRt4A:9
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA1NyBTYWx0ZWRfX3FKV14hsJ/IN
 FzBHs81T0nS3hZSKMiB+9tPqTJv+EviDnQPjm19kXqtQmeIXI6BNX1TZxY8gh7GWDvCchdA0fT3
 kZ8/qUtdDXtZgccPFvoSgI58T4wEV/bjLGkKSByP27yptkgv5YeIW6u3Bf6U704X7HcRVwak5or
 9Tk93m/PJT4UzYKqtByI2abmcObmsOM6D3jLAlFpgZJRRQm+thXZajhNVZkBx4lmBWQkbP2ajzX
 oVGQjY+eCbhbR2vd1wHsT2DHRepIUeCpMyTrNhMEIeLOHsFVBrCE+uuPqOKwzQMiivV+tHiaIkC
 XqCv5sP1CJupgHmtLlZnszCOLGIcgwgcaRmk9qFEuoTPoNzYzLPXGdGmwLLMVDnWTfvH03vSbhj
 RvOrWQK4PjcmI2ByUl0XUXCSQFQfPi2dG8+AaucfDw5iGVaQBf1yJO8kSzsStWxO9BE5R126zPW
 nBvIbAnw29L73Fk+3+g==
X-Proofpoint-GUID: yRFVzyEn9QkMYHxrxBBlh0weyR5uXOJO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA1NyBTYWx0ZWRfX9nWeiWdXf5uA
 V3rzJa95Y/2W1CYe5wsJofA+kR0GoHlgqwyvCPt889vfrySUehLrUCj7OrmmksnVf+9716iJ08A
 GTpmVbAiV2ZtOQ/GK4HyKpaRac8yDU0=
X-Proofpoint-ORIG-GUID: yRFVzyEn9QkMYHxrxBBlh0weyR5uXOJO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130057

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
Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Tested-by: Andrey Derkach <gabin278@gmail.com> # Xiaomi Mi 9 SE (SDM712), backport to 7.3.7
Tested-by: Gray David <3059305632@qq.com>
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 22 ++++++++--------------
 1 file changed, 8 insertions(+), 14 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index ea0adc8f8d75..0833dec76799 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -231,7 +231,10 @@ struct fastrpc_buf {
 	struct dma_buf *dmabuf;
 	struct device *dev;
 	void *virt;
+	/* DSP-visible IOVA, may include SID bits */
 	dma_addr_t dma_addr;
+	/* Handle from dma_alloc_coherent(), without the SID bits */
+	dma_addr_t dma_handle;
 	u64 size;
 	/* Lock for dma buf attachments */
 	struct mutex lock;
@@ -372,14 +375,6 @@ struct fastrpc_user {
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
@@ -483,8 +478,7 @@ static void fastrpc_buf_free(struct fastrpc_buf *buf)
 	if (!buf)
 		return;
 
-	dma_free_coherent(buf->dev, buf->size, buf->virt,
-			  fastrpc_ipa_to_dma_addr(buf->fl->cctx, buf->dma_addr));
+	dma_free_coherent(buf->dev, buf->size, buf->virt, buf->dma_handle);
 	kfree(buf);
 }
 
@@ -516,6 +510,7 @@ static int __fastrpc_buf_alloc(struct fastrpc_user *fl, struct device *dev,
 		return -ENOMEM;
 	}
 
+	buf->dma_handle = buf->dma_addr;
 	*obuf = buf;
 
 	return 0;
@@ -887,8 +882,7 @@ static int fastrpc_dma_buf_attach(struct dma_buf *dmabuf,
 		return -ENOMEM;
 
 	ret = dma_get_sgtable(buffer->dev, &a->sgt, buffer->virt,
-			      fastrpc_ipa_to_dma_addr(buffer->fl->cctx, buffer->dma_addr),
-			      buffer->size);
+			      buffer->dma_handle, buffer->size);
 	if (ret < 0) {
 		dev_err(buffer->dev, "failed to get scatterlist from DMA API\n");
 		kfree(a);
@@ -936,8 +930,8 @@ static int fastrpc_mmap(struct dma_buf *dmabuf,
 
 	dma_resv_assert_held(dmabuf->resv);
 
-	return dma_mmap_coherent(buf->dev, vma, buf->virt,
-				 fastrpc_ipa_to_dma_addr(buf->fl->cctx, buf->dma_addr), size);
+	return dma_mmap_coherent(buf->dev, vma, buf->virt, buf->dma_handle,
+				 size);
 }
 
 static const struct dma_buf_ops fastrpc_dma_buf_ops = {
-- 
2.43.0

