Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463155;
	b=YxsZE1e/+yiQ1+YxuV9IG3cCkJNsB6KtcWwpcF4C13SsGypPDJkg2ijDBreaFaUnD2J6
	 WeuQLQbevicTqUwYtgbfuabXK1wzhjOKNjDN05O4CYC80jK5qZ3vX/hu0k8DAphgpmO/b
	 VeX/XBxwxs1xNu5Sl12coPOAd7ExN44MdS4dV50QWgFa6zdJCgOLgNk+UgKM85MUZDFYZ
	 FbHdumxmg8EoviUfwvPlUGJpDcyZkM7LB45E9WSZH+sslkfuB7pQN2Q/tgyGxGAL2poHI
	 MBlmIhpL7c7zuY6lmB5RzYYCiaoz48xE2ma5/HqQ6E4KY8+yVj4enl1lL75iPjqx6/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463155;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PdxImIQV6C0UjJ0m6QcZQnPjG9EOfFzqUy+nQ568MvY=;
	b=KaNOU5OqjkO+D6J2vaE4g51pzVx2PiBVbeHsGhPlo+PA4LKWwV6haxsir92o90Xteh5n
	 pZSLyVZhX9Z+cXcca+f/CEOKvYLhwlHJHLaclrIfPoHtUp925amUUue+GgmIgOrBPmWs9
	 hHm34gR/x//pMWNLQPJvPvsLB4MsPGhByfL/V7DLsoG46NbALZqY6uhUEvg1Uw+gp62Tv
	 IOfDGavVEYgG1IxYvIoonLVQ8vYON12483H/+ECsT6c9PIR3tuiuOmlptnIHA+3npeK/T
	 hsET800pci63xrEErKl1DLuX0OI9keDXSYZo1n3Wx1S2JpdniGOOORpf7bSY3vQmYUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HFUVwGSR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P3QjoSX+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20E99606A33A
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:19:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20E99606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HFUVwGSR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P3QjoSX+
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6pTq1238872
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:19:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PdxImIQV6C0UjJ0m6QcZQnPjG9EOfFzqUy+nQ568MvY=; b=HFUVwGSR6r/+imjY
	FAUUtfbnobY4zLC59dUq3vy8gxP4EVZyjfPhrB78l9zYtAOkNLJbyNpTsRx+lCxp
	WGMykSnYIWktT667U2NpT2IQxey6opl64jsApDfTmdEy3CjttntlEJsE/f8Ck1JV
	H/QgvfI3u9YAfCHhi8We7xMQb65CAwMhSCxNr5UNWZMqoA353FhEtqBDHjj979Pf
	zv1Izl9r0RMZEDFzyiPhmYbOprFmWy2RJ5pnB4IB0dLSFuujs3dmV/CvLYCAyHQq
	RAgDGpg4dEvcv5z6ZJ1gH3Gau87Srv9I46Cmum0N3qt/hbhX3REmnEXdx+7kwMI6
	QH6oNA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e12fb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:19:13 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b94b4d05a7so55791a91.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 15:19:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797463153; x=1798067953; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PdxImIQV6C0UjJ0m6QcZQnPjG9EOfFzqUy+nQ568MvY=;
        b=P3QjoSX+8ULPf5IoDjQiG4uixAeFWJiJLQUElW259zjBAx2eeC8v/iq0V2ToL/bH1I
         IJF6wpsIvp2TLAnwBuAjTfzfxZTYxljsQeYCBDYtHhyQspn/TPDJTMTOAKIYdEbqyGb1
         JECBoeJJ6qjRMcfmtmWKIdVGuNaE6JnBls3J8Sa/zPBClyiZuCQB3fd+IEn7JisI3bRx
         Yww2CqORb/tqbwS4oG4PSh4W2d1Jv3vSXApnXu0UDgkle4t4aQAF0GdD2+Ao7s+FsXIw
         d7YHKehf7EZD18QupG67XrE7LjwaC5ii/8H5LANp4iVfpke18jnkHkuNKjOe5nHL9wFl
         FA0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463153; x=1798067953;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PdxImIQV6C0UjJ0m6QcZQnPjG9EOfFzqUy+nQ568MvY=;
        b=cTLLLvU9ZJdmckpDqZFxW1kuIRPSKleGElFjkK9noW/tDojv3hugypgiBe/RNWMh/d
         uVgjik5Y9lgfJT7zBw+51HjLbsx8QH6zj5EENIKugI1bnoZXoTxNq0E+/uEZPBOf4Ui3
         Pa1Xy9EFrDSFYX5+qpntump36U2I6LTBybOsqEH5HwqC8fyDsBI56N/mB7z3IJWPw6As
         6VKkeRMujK2vQB1qOu/GSW5nK/BMUKtCV5k7fG5w/x/EF819W9uZIUai6g65PHfUoOnI
         V5yEkB/mdxaQUQavIYZizrAp2Q2Sjdsm0D3GlORKkX5XPdpYodskTcZKeDDWEz8We/q5
         nQ3g==
X-Forwarded-Encrypted: i=1; AL+hErHP7oBZ3ve5odx9BZ3QFialkm+w6JKH4DUdt7TxPvorgJWqtbjMp6IT3Al77+pAp+GUhQ5tWH7I7zKgk3fG@vger.kernel.org
X-Gm-Message-State: AB4q+uFt7Zw7L8MsVUfGs/pMt9gi70Hrf4WgS4eFP4ISGOL756m2kzsn
	mkBi2JTrSNZFeR8R6MXWvRCajyolghNFqIN22Ct3LrhUvv2y5CeJIQuZcnYTA5QmvS9vybZtDtf
	2M9G1RRmGM5lsKn6GQWs0NfUgEuAQmcKs/edhmvt6IVLiinysaFXrRrCphavKM6sO9Wb5
X-Gm-Gg: AZFdTZenuVm1nFXchx+ZzEPhdN8V03Z8nh/8hQuM+S7qD3IumZfpXd8XFd46rjnaHEW
	6OuHIoT/3HCuV+NXpi13TMYmlcFheevE/05qdt6yQaZDqxjNglHf3c8/nhN/DfnZU2mkxrg9RSd
	PNoYrz76uC9OCGwA3ZDOhm6d/lMbXw4UlQhEpFzZs6+q7/Pc5nvVJR3UW9+nDY/GkwgZNJCBP91
	JPzbd3AfFflCfRBa4PHBkL+l0pEjGrKKpPqlPN5eGTXjmmHcUN8cLUN1UAUvCG39aju+2rtlahZ
	vz3I3G2XvwtDSn198RK2laaRDd4ciUGzgFg7FisZNETiaFolKpivdyseMPnT8miq0K34KcTKltf
	QJ7g+0eNpoou7MAJCdC0yjKdD1Xb7IaMC37D2Ho8GT8QgmJtvdQl+qJcNS1fwnIo2old+rDHZPd
	vO1vcGLPrxuWIHl7JqsBcgnWuDJqjcOVjzQCQ8VK8XQy4TZgfn5AvEZ0l7RJdCimh6GLSsNTs=
X-Received: by 2002:a17:90b:4c41:b0:3b9:57dc:fd09 with SMTP id 98e67ed59e1d1-3b957dcfd7cmr2334778a91.14.1797463152947;
        Wed, 16 Dec 2026 15:19:12 -0800 (PST)
X-Received: by 2002:a17:90b:4c41:b0:3b9:57dc:fd09 with SMTP id 98e67ed59e1d1-3b957dcfd7cmr2334759a91.14.1797463152441;
        Wed, 16 Dec 2026 15:19:12 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9457f8b5esm4152353a91.0.2026.12.16.15.19.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:19:11 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        Jiwoo Kim <arpe1618@gmail.com>,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Philipp Stanner <phasta@kernel.org>,
        linux-media@vger.kernel.org (open list:SYNC FILE FRAMEWORK),
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK),
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v2 2/7] dma-buf/sync-file: Allow split allocation/initialization
Date: Wed, 16 Dec 2026 15:18:47 -0800
Message-ID: <20261216231856.42175-3-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216231856.42175-1-robin.clark@oss.qualcomm.com>
References: <20261216231856.42175-1-robin.clark@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b231c72 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=zd2uoN0lAAAA:8 a=GxDa2rdL_yf8__fSuBgA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: CAwCNCNiHks6cplM4g2Eq2epHR4rBVc2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXxyG4X7BRu9yJ
 S5LU8QGDa7+607gKqTPg5ZRhKXtRImBUpDp6UFdPrz/lpbnPJjN31TULdk/OW7/Yv+RZ5qgNgXU
 NdnEBV4kV5MLwDKLVyfz6Tr6GRQSG5Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX2Ae6lJJWRgW4
 Iw9lwMHP+FHDbAGSz4o9oRYpixxV/QOkZckEKzK77YYMeiFtcONTRcKGrP9XjcJ3lLRTVszk+v5
 zx6QI1ZXsU3rKpkYG5BCtASsiMOsoR3mfNGGCJNHRA2+EMhGr0f1LMuQHpskbePBCLtOEreHenx
 wGncMELxA//1hmMuSag3u28MJNwAjd+bXSb+hy+Uvkt1mBPjQtltFLOWQ2VswWOBEpT0ffMjs+E
 IxAED0/Qc5yd/nMueW9mc/FL9yb7VSxA/J4YBpBBtv8M8+NpVHmgZqSHgQUBqGP3x6qkPpsyuU2
 6Xm9oCJowBSBEiqSf5YLg62wUVRaxD3YFkAxmILxvAbtKIHXZ7286m+UaVf57gvZ1JC6/vn3Quq
 C6sWJQjECUYR5H3Z4WsAYxS0/nlKcVwvsIka00wsgQP9QfsliAuw4igAtfPDt9OJ9lrvPTGZdRO
 ehszi+ABSR97dZTLwsQ==
X-Proofpoint-ORIG-GUID: CAwCNCNiHks6cplM4g2Eq2epHR4rBVc2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

In some cases, such as drivers utilizing drm/sched, we'd like to move
all potential failure points ahead of drm_sched_job_arm(), which is
supposed to be beyond the last point of failure.

Enable this by exposing the existing sync_file_alloc(), which can fail,
and adding sync_file_init() which cannot fail.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Christian König <christian.koenig@amd.com>
---
 drivers/dma-buf/sync_file.c | 30 ++++++++++++++++++++++++++++--
 include/linux/sync_file.h   |  2 ++
 2 files changed, 30 insertions(+), 2 deletions(-)

diff --git a/drivers/dma-buf/sync_file.c b/drivers/dma-buf/sync_file.c
index 2166bbdf7e4a..18244bb68914 100644
--- a/drivers/dma-buf/sync_file.c
+++ b/drivers/dma-buf/sync_file.c
@@ -20,7 +20,17 @@
 
 static const struct file_operations sync_file_fops;
 
-static struct sync_file *sync_file_alloc(void)
+/**
+ * sync_file_alloc() - create an uninitialized sync_file
+ *
+ * Creates an uninitialized sync_file.  The sync_file must be initialized
+ * with sync_file_init() before it is exposed to userspace.
+ *
+ * This is useful for drivers that need to move potential failure points
+ * to prior to arming a fence, as the allocation step can fail, but
+ * sync_file_init() will not.
+ */
+struct sync_file *sync_file_alloc(void)
 {
 	struct sync_file *sync_file;
 
@@ -43,6 +53,22 @@ static struct sync_file *sync_file_alloc(void)
 	kfree(sync_file);
 	return NULL;
 }
+EXPORT_SYMBOL(sync_file_alloc);
+
+/**
+ * sync_file_init() - initialize a previous allocated sync_file
+ * @sync_file:	previously allocated, but unintialized sync_file
+ * @fence:	fence to add to the sync_fence
+ *
+ * An unitialized sync_file created with sync_file_alloc() must be initialized
+ * with sync_file_init().
+ */
+void sync_file_init(struct sync_file *sync_file, struct dma_fence *fence)
+{
+	WARN_ON(sync_file->fence);
+	sync_file->fence = dma_fence_get(fence);
+}
+EXPORT_SYMBOL(sync_file_init);
 
 static void fence_check_cb_func(struct dma_fence *f, struct dma_fence_cb *cb)
 {
@@ -70,7 +96,7 @@ struct sync_file *sync_file_create(struct dma_fence *fence)
 	if (!sync_file)
 		return NULL;
 
-	sync_file->fence = dma_fence_get(fence);
+	sync_file_init(sync_file, fence);
 
 	return sync_file;
 }
diff --git a/include/linux/sync_file.h b/include/linux/sync_file.h
index 790ca021203a..da0ab3dc1d1b 100644
--- a/include/linux/sync_file.h
+++ b/include/linux/sync_file.h
@@ -55,6 +55,8 @@ struct sync_file {
 
 #define POLL_ENABLED 0
 
+struct sync_file *sync_file_alloc(void);
+void sync_file_init(struct sync_file *sync_file, struct dma_fence *fence);
 struct sync_file *sync_file_create(struct dma_fence *fence);
 struct dma_fence *sync_file_get_fence(int fd);
 char *sync_file_get_name(struct sync_file *sync_file, char *buf, int len);
-- 
2.56.1

