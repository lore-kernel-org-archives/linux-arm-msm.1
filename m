Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932306;
	b=5YUa2s47lIip/YOoMtw8GNtriBLRPNJ1Srtz1hkp4FgSB/I8yYOjIZeMU95AIixI1v/P
	 ZIYMC+5rF7SFIwfA5RgsXcygb6U4ouXC+gUEQrreio97Kc4MTLfADRtmKzeb55yrA/rK3
	 FyppOnSya9tE75Gf4OwtAZXqL/2KFX00Vs+kUZDyHRjrmvXrGlnkeSWHO5vIEFFC4EOY4
	 wHpHpP8KatwMKbuv6wTKPmLdif/iJicS8S+aQxFOiN8Q/a7sKB4QlUNAWdEFZshahFUjq
	 5TaEKo5akdST7+NG69ssCsBeEATVyQvK24waIvwC+qAeHO68DWFRwYznHANOd+DzQ2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932306;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZooJ00qCKYq4MMQyRGlw971S//7TUPdZPutXjOCsPEk=;
	b=z9ainqyKuO1wY7AB+wi2phL56j/MtOns0jYkqziu58+mpqI1CjB15JjPy6gEx4onMpBa
	 NEcQux4l8SxM7GwwrSfsXRkymn2xkFkdqxp45c3f/VOrY4EVXekkIepMocvw7YhmHgS+G
	 hncE0MJvzfvaQYEGZCtbnT8buuupJWBiBzapMNA2qedk8SuC5W5c1oat9PxGS5nDhy5pO
	 qNRIC4mG0BjYYHKHqd9EVLnccgo21HqnzL+gcfTpdU/AW1j+D0z83EiIgvQTr20YgXBxq
	 slyCKwwUcAKvyn2K+N22hSDGIQk85fcEXGjEevHKOJj0dq3I7F/rDfhDOq1MFbMsS8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="C72n7i/y";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WavHqS6V;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E44D606A33F
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 09:38:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E44D606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C72n7i/y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WavHqS6V
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BHkt3322524
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 09:38:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZooJ00qCKYq4MMQyRGlw971S//7TUPdZPutXjOCsPEk=; b=C72n7i/yMVZ6fL8y
	GoyYC8J1Oubl2dmaDbgVyvGvAOjVnQwYGfllnJH/1EQd1ckSvnEpwenpD1sMaKOQ
	buwsEfMKcfq/T90JZptOwsycq/hZ1DbLePNvvwbEWtKaXaa5BW1MmDUf+VgctFQm
	FwMAGR/nYkR0+wCknouBNQXSmUxl+f7difAKi5Yun23neAAO6hb4PVq86NdENyeR
	cnDZN+qgOb/xg+oNuFK1f6lhX4iE9hb73FMBgy99UzNdxP2Ob1F2WRhNxwBfyBxs
	hzn4i5+xbN+xQkAvTQc0xr4aV5aWBqG6u8dOGQjV8Usg0zp1MyV1CQGN7W3gCPuY
	BRNG0w==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq3gec9ys-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 09:38:24 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-954738da39bso96667885a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 01:38:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797932304; x=1798537104; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZooJ00qCKYq4MMQyRGlw971S//7TUPdZPutXjOCsPEk=;
        b=WavHqS6VXqzHmS6se56/eYTf/3jyLuR4x0qZJGQQ0pRiVVTD7L117ptTalbdNj/pHc
         ZqxbWVcyb1ToTaEol2xTZvRfiwEIJHv3H4pHsiTTRjXCYgsC1jYTVmjYz9lvB2lUaVEg
         mvJE/n2mv/Yl52tcvbHsogzk6JIdahsny1ifDFUxcMx+v9a0e6qP1cqSnX5aL1iCDiUw
         uayV2NmqZIxCJ3i4yu+RSN6aPQ+UqzuJNfcyvosslUJ9V235szZa5BFtjDObKdmlOvcf
         Z+ako4YcWMza453xf7gfSnfUuWBmw1wBwCgdZhAiYy24RDNGF+FoSKWDumMp/uJDocHY
         eiaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797932304; x=1798537104;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZooJ00qCKYq4MMQyRGlw971S//7TUPdZPutXjOCsPEk=;
        b=Zbjt4+dCvYS+qpB1rOAqi2GOcC2z4fmhaDOmQMd2VL+ipMZOh0lnLbaiWuvBLuTh4Q
         MfwnHYbbE+gXpy2PPBm3+OqRNZ20XZpRxX3Y+AKejhbveBCUoqiC6tblS5MYi/yejJdC
         FIVezwU4uZjkm84eUmL9xsOc12TkeG8poxaV5d5g5Pae/lDHUr+/2wdawQIuTAPYSbV/
         oAItcJg7zPP5cOUmaRBEWvuv3dNCSvxst09P1G6+JEglgrJw137Bpv3ttz5kgNtlRf/q
         pM0ef4b6CmCXNykmypXlSFXM8/mF4IdlNblxNXBb4mVjBD14ze+Ogr5cFxbwLNk4PMJo
         ha7A==
X-Gm-Message-State: AB4q+uHjigmXEPX8hcIzcWcXg7R4djkCLhqWKnwh8g8tXen+4xQT1kOQ
	XLP6HZ2QNYNj16pJrG5AmBj2rulMaSibZ5u60/NQYojWermCb/2VJB0PBiTnwkHzi214gaJUU7O
	DfkwZnlA4HfgMiGKiEgGV/U8gauKmjnIAaENXZofO3NFl/r7TuXZ0lV1Zol4Ey28pIzW4
X-Gm-Gg: AZFdTZcVCOn5fnIOB/1q/kyNElXfF+Xgs+wI1w5EaQeINf0+GFfuf/CilJh+W2yxXVi
	4CSHfsadCZN/asUlPmbJND3d/f2sDCSjHnsX7IKqW1VTt70Nehpb2PH5e0L1i8VxSxcEqQrgqOc
	78LhismX3WBoBBgvcbzqD8E7mX7/IQVt4NpnOp7H2oMP64S0kpZxDEqsnKWCJOmSdPe1vFBAb0f
	2ecd4Dazyge5IfIjWQzQq6F2ZW7ZWBCT30h9nPcGaF0ur3yoEPg1MC2WYT1cMbOU/6c2clgvwYX
	N8jyO+mzobKycD46S+9ycg6viCf0FUChG7OL1shoD6qViXLyp6wDh6SvScFhNqzGwkTxBXA5haH
	r+Kzw+1+dorMbtKUKJPj+VcN38i7l5A9ng9LDBuB8qXSYFRz+5i5kJ9yC5vmqCfFWkj5Av3MKnr
	mKW3X4f0cluJNu78QIx7n9KxnGkp6kHk180O6MVxPeD8In77+5jOboUhvkbXWRMh/5icdKC+jWq
	jvKnKnUscUfjQ==
X-Received: by 2002:a05:620a:f02:b0:953:de73:4554 with SMTP id af79cd13be357-9562c9bdd42mr191137285a.60.1797932303807;
        Tue, 22 Dec 2026 01:38:23 -0800 (PST)
X-Received: by 2002:a05:620a:f02:b0:953:de73:4554 with SMTP id af79cd13be357-9562c9bdd42mr191134985a.60.1797932303218;
        Tue, 22 Dec 2026 01:38:23 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efb1526b15sm18183548f8f.0.2026.12.22.01.38.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:38:22 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 10:38:18 +0100
Subject: [PATCH 3/3] net: wwan: qcom_bam_dmux: Don't resubmit RX buffers
 during power off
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
Message-Id: <20261222-wwan-fix-remove-abba-v1-3-b46ee0968956@oss.qualcomm.com>
References: <20261222-wwan-fix-remove-abba-v1-0-b46ee0968956@oss.qualcomm.com>
In-Reply-To: <20261222-wwan-fix-remove-abba-v1-0-b46ee0968956@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Andy Gross <agross@codeaurora.org>,
        Stephan Gerhold <stephan@gerhold.net>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        dmaengine@vger.kernel.org, netdev@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-Proofpoint-ORIG-GUID: N5wuuFbENC0qx1hXGg-vPmdxYTeVL94_
X-Proofpoint-GUID: N5wuuFbENC0qx1hXGg-vPmdxYTeVL94_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMiBTYWx0ZWRfX7enFSVvcorJo
 sxPwdeHFlnBJVS8xi70+0E3kBP/FFmlbntkWTSaRjU0E5QtHg6eRdUsPGPKOE4mp6KbHi7bkm3P
 y3mLhlRI4IOWWdfExyMae7hvYdNDFDRM0Du7YnZU2HXF2dlJTZZLeIPIF+edaqydBzr8u2TdXMG
 27WVcZHLWMD4MzymWqO12SDObbUITxUB3tCDSOG2GjSZqKaKU1oAUozy6TmulH3G1Ay2SF2CYD4
 EwefpUOYD0A4VI0rT04AN/8o4DNF4Z0hSSjN3Fn85qtkupHyoiomVCb/4IqPVCZL4iawJaW+fe5
 TLs19OMPexspYeIv4k1igHSxpbL+LIzHfNMbkqiv+ADhHmzmfkx0cOsxO+l2Eag2v0dbZHXk3Im
 hWcw9f6xNaEB+9A1R5+4l3BXXnHl+vuBbyTUqWb5NirLZSVNr7EfnSWZ9VDjLwmn5uw7u83V+JQ
 lXIAyC7F0c2GsWKm7Rg==
X-Authority-Analysis: v=2.4 cv=RecFmFtv c=1 sm=1 tr=0 ts=6b2a4510 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=c92rfblmAAAA:8
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=zZtkuReq3pzpRRHMrtEA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMiBTYWx0ZWRfX9y+NJvC/R9u/
 12GKmrLyHWv2xTsG0SjlFveqRoDxTn32m30w0H8oFAxpkyPK8H8Q8uSjlwFCKWF2JDjyMccLel6
 JtMPyRamtqj8ZbnBhLfwxo6jiKiTwbg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015
 phishscore=0 impostorscore=0 priorityscore=1501 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220022

bam_dmux_rx_callback() always resubmits the RX buffer to the DMA
channel. If the callback runs concurrently with bam_dmux_power_off(),
it can queue a new transfer after dmaengine_terminate_sync() reset the
channel, restarting the DMA on a channel that is about to be released,
into a buffer that is about to be freed. It may also dereference
dmux->rx after it has been cleared.

Clear dmux->rx under a new rx_lock before terminating the channel, and
only resubmit the buffer from the RX callback, under the same lock, if
the channel is still set. A buffer submitted before is cancelled by the
terminate, and the running callback is waited for by the synchronize.

Only the submission is done under the lock, the skb allocation and DMA
mapping are kept out of it. A buffer mapped but not submitted because of
a concurrent power off is released by bam_dmux_free_skbs().

Fixes: 21a0ffd9b38c ("net: wwan: Add Qualcomm BAM-DMUX WWAN network driver")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/bug/linux-bd9eaac2-26d2-48cd-b7ed-0c2144d48e33
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/net/wwan/qcom_bam_dmux.c | 32 ++++++++++++++++++++++++++------
 1 file changed, 26 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wwan/qcom_bam_dmux.c b/drivers/net/wwan/qcom_bam_dmux.c
index e1cc3038a724..db42e2c826f1 100644
--- a/drivers/net/wwan/qcom_bam_dmux.c
+++ b/drivers/net/wwan/qcom_bam_dmux.c
@@ -78,6 +78,7 @@ struct bam_dmux {
 	struct completion pc_ack_completion;
 
 	struct dma_chan *rx, *tx;
+	spinlock_t rx_lock; /* Protect RX DMA channel */
 	phys_addr_t dma_pool_base;
 	size_t dma_pool_size;
 	u64 dma_pool_perms;
@@ -487,7 +488,7 @@ static bool bam_dmux_skb_dma_submit_rx(struct bam_dmux_skb_dma *skb_dma)
 	return true;
 }
 
-static bool bam_dmux_skb_dma_queue_rx(struct bam_dmux_skb_dma *skb_dma, gfp_t gfp)
+static bool bam_dmux_skb_dma_prepare_rx(struct bam_dmux_skb_dma *skb_dma, gfp_t gfp)
 {
 	if (!skb_dma->skb) {
 		skb_dma->skb = __netdev_alloc_skb(NULL, BAM_DMUX_BUFFER_SIZE, gfp);
@@ -496,7 +497,12 @@ static bool bam_dmux_skb_dma_queue_rx(struct bam_dmux_skb_dma *skb_dma, gfp_t gf
 		skb_put(skb_dma->skb, BAM_DMUX_BUFFER_SIZE);
 	}
 
-	return bam_dmux_skb_dma_map(skb_dma, DMA_FROM_DEVICE) &&
+	return bam_dmux_skb_dma_map(skb_dma, DMA_FROM_DEVICE);
+}
+
+static bool bam_dmux_skb_dma_queue_rx(struct bam_dmux_skb_dma *skb_dma, gfp_t gfp)
+{
+	return bam_dmux_skb_dma_prepare_rx(skb_dma, gfp) &&
 	       bam_dmux_skb_dma_submit_rx(skb_dma);
 }
 
@@ -580,6 +586,7 @@ static void bam_dmux_rx_callback(void *data)
 	struct bam_dmux *dmux = skb_dma->dmux;
 	struct sk_buff *skb = skb_dma->skb;
 	struct bam_dmux_hdr *hdr = (struct bam_dmux_hdr *)skb->data;
+	unsigned long flags;
 
 	bam_dmux_skb_dma_unmap(skb_dma, DMA_FROM_DEVICE);
 
@@ -610,8 +617,14 @@ static void bam_dmux_rx_callback(void *data)
 	}
 
 out:
-	if (bam_dmux_skb_dma_queue_rx(skb_dma, GFP_ATOMIC))
+	if (!bam_dmux_skb_dma_prepare_rx(skb_dma, GFP_ATOMIC))
+		return;
+
+	/* Do not resubmit the buffer if the RX channel is being torn down */
+	spin_lock_irqsave(&dmux->rx_lock, flags);
+	if (dmux->rx && bam_dmux_skb_dma_submit_rx(skb_dma))
 		dma_async_issue_pending(dmux->rx);
+	spin_unlock_irqrestore(&dmux->rx_lock, flags);
 }
 
 static bool bam_dmux_power_on(struct bam_dmux *dmux)
@@ -659,16 +672,22 @@ static void bam_dmux_free_skbs(struct bam_dmux_skb_dma skbs[],
 
 static void bam_dmux_power_off(struct bam_dmux *dmux)
 {
+	struct dma_chan *rx = dmux->rx;
+	unsigned long flags;
+
 	if (dmux->tx) {
 		dmaengine_terminate_sync(dmux->tx);
 		dma_release_channel(dmux->tx);
 		dmux->tx = NULL;
 	}
 
-	if (dmux->rx) {
-		dmaengine_terminate_sync(dmux->rx);
-		dma_release_channel(dmux->rx);
+	if (rx) {
+		spin_lock_irqsave(&dmux->rx_lock, flags);
 		dmux->rx = NULL;
+		spin_unlock_irqrestore(&dmux->rx_lock, flags);
+
+		dmaengine_terminate_sync(rx);
+		dma_release_channel(rx);
 	}
 
 	bam_dmux_free_skbs(dmux->rx_skbs, DMA_FROM_DEVICE);
@@ -890,6 +909,7 @@ static int bam_dmux_probe(struct platform_device *pdev)
 	init_completion(&dmux->pc_ack_completion);
 	complete_all(&dmux->pc_ack_completion);
 
+	spin_lock_init(&dmux->rx_lock);
 	spin_lock_init(&dmux->tx_lock);
 	INIT_WORK(&dmux->tx_wakeup_work, bam_dmux_tx_wakeup_work);
 	INIT_WORK(&dmux->register_netdev_work, bam_dmux_register_netdev_work);

-- 
2.53.0

