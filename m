Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907477;
	b=B2FCVlJVD9P7FRtYAW+LkVTgiAJXz5lJ4JnCjoj3mn47K75Ag2HmHISNTOlQj77YvfDD
	 /2JAqRwgqL+rAbsfIWHxYAU4xK2Rjupl5BAmcu6z6GA7DH6Lf/zzbLG4rdzwpZM/tWwQ5
	 yx3ZgnY/1uFpc7ic7MpW5r579CDLPZHlhAgBEEQgOa+LKVEis6M7Q9IIbW5+CH7IrpJsH
	 FZaZ51wxWZHpYOBbn/84japUfPGU7SMbZCvr2TFy+QTT1xsZgEnUKEbtnyQ4c+wRFfg+4
	 D8ZzJjVVBjjUSiqSoy97ig9hitjpR2vjNl7tk7K7knnGDNEN1rUTt7CE7AnEkJAi7Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907477;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VgTk1LPhgj37TFR7uTX6hrWD2ZPrtoUTZ7kNgerM5c0=;
	b=oyeplRC0vLUlQB1HoSN+PR/14tkj8V2Pm4W7LHwy82liNcvxU6f8Pn8pC6W5EkPNHYAc
	 8VKWXmfvn8iRZVLEbph8jv4GVb9u057ywsBmEt6uSLt6Tt8Pmg03xhIxV0Od/GPsuXe6V
	 hBkvTaxHWeGuoKJvANmz4NVWlUyRRxtxtq718Ejabw2nerbQvJ2+uFCGG5FwbP+8u2Chz
	 HvfACzT8e688Ih5y7DWgcMu4Kcpbo+jIh5D4fXTkayhW6qVJnmRNX90N8kc2xrQlfbO81
	 g3SV/qCgDbVmmW1xYE0kgUt8cieNSyuOKbsZzr5EFW9ld7O1AdP13K9IdPJM9neIhlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pSL2jJXy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FA5fr+Ao;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5F89606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 12:57:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5F89606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pSL2jJXy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FA5fr+Ao
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAA6gOf2398154
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 12:57:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=VgTk1LPhgj37TFR7uTX6hr
	WD2ZPrtoUTZ7kNgerM5c0=; b=pSL2jJXyL3nuCHjmW7bEXbUaNUh9GDN5pW+0J+
	IWq/sU0i/Atau6HjThxTtInn4PPqZPmnJanRFHriQbH/gMD4ptUZHdn42RU22AJf
	mUPpkiNzC2mYyL38t2L1vv8qpbucCxljUPbTuyQmGGsrDSdROsPx/73YfIT3a5sq
	iPfW9qr38gdragWSv4To8YoVRyAC9G59xfF6MidlbxTfIMqRhmvCxoB5S336Dnt+
	F+prx9ffyDGhbBQhB8mly1ImLhaEmGGbi08aIG5doHMC5wrKYjU1rLEqjvcpZRQu
	uWukSeV36VVWLuy99aelNgyjxJke3jUsgbsZs2em8HvsRowQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfn2n9rev-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 12:57:55 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d2f5f1e1dso31327051cf.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 04:57:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796907474; x=1797512274; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VgTk1LPhgj37TFR7uTX6hrWD2ZPrtoUTZ7kNgerM5c0=;
        b=FA5fr+AovUney2S0GPAM393MIaersk0dbz9/unQM+jLQ8/AAriMQ05C/BlLlbkHQX4
         h9mssvDlYJq6mUfyAiWUZMxSwLoi4i+ai2DmacTH64Ibryruie1KfuF3WblFvOdMeG0w
         zyC90lnfVBqUhGnOVAPyX4Ipg+u5jvU95Jvlv38ZIKKgsJoxxJ9iDfHHjt4PmGjijEWj
         Ni9zdXh+afhTXYLLo4NfXM/1ptKd9ErtVRYt1yTJjhtm8mb9dDzhppMR3HoOLHgzkaeB
         SvWN0OqDFOMdrIwpStbUbRXveO5bf1t82Q8LYsDTZoDAc8tegh5WXuvi0D2HWDcgnWhj
         zkDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796907474; x=1797512274;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=VgTk1LPhgj37TFR7uTX6hrWD2ZPrtoUTZ7kNgerM5c0=;
        b=P6w+40vPfNw9TrPdloi66u/t2ZPbONsoeyXlr+ZgyI89BiOKXESqDuA9FpsYlV3n9e
         bxhs1qAo60lffuNNSwQNG4o5yjwx8H2kfaI+G3l6dJQ8uwpbiBi+5mtVOO0m5b5lFTvq
         EdBTebdpbhznS6UlC5z/MrXmaNso8OK0+U3LmrQDItBrF+bGLOkGbCR27SNQNn2l1M3X
         6shCeMh8eZoZSB381ynUWJ5nfAnIws9dlA/bFqZz9mm58O8bw1PcfpsAJ+8V5Qus/o81
         zDo3ZAng2fkg6sj9x8XzCfKTKryhQPrBhKe0Q5T3f1ws3P0TiCrrXkviFqD+puWGz2uX
         9ffA==
X-Gm-Message-State: APuU4Z/AT0IvNY2cr7z0J2hvy9zQd3si3Qgw8fBzIWedabBYp43fkGgO
	dyydfvD9/q4kYXIw9HM6nifptMDCkMP9hRce4FFGS3H7/12Y4Tqbx8UIAzPqA+e1g6nlg2pReUv
	NgzVImeDQBeRnk+9VJzKeUz/XDZ6j2wxFin9UNmEYQMjXN28ntj69JgoOpAYRHWt1ViuO
X-Gm-Gg: AZFdTZeQ7Z5T5PXl9g5LmvttmE85gJRO+uvqBIb6hZCkD3rdCslWCnVz7HoyaFEcvWX
	Wq11ZiWMEHHVIClmY/nsz1MosVIQgc1OH+aRiTQPy7/pqAsx/H0lm4cc0ggYVQIxpvbt505FR7S
	DKHUPOP3akKOFrVBrsiyVb7k0Kj4xSavWtZ6T9MeAyth9RMb0zj3TMX6XaktNHrxcY2eyhf31Fk
	pDgHAvF3hh4D1RFekjZupGD6Atnn6gmvZt1HN5jcy8f/ebTEJ+vWYhWnY95Er+rZ5KD6mVlIoWY
	bC5WG5xZD/yiG0v/OJmIQAZcPGGja46QMe45Te2Et3ZbEIIrp8CSZEpMbMBTWPvqFarfrwznDbl
	vbz/pdZ4vbizO/iNxaIifDv4MSMTlcYQAPg7UjfNKvN2VmsLR23za8XwSTtRVVwffT7jXK/h1qF
	VdwbZPnkQWtp5ViuUl3qQ8JNJloYEN2KZit49rzo1/UKJ6htkszKvvQsgtFr6aqA==
X-Received: by 2002:a05:622a:651:b0:533:8b99:fcd2 with SMTP id d75a77b69052e-55e7da5f531mr85531851cf.40.1796907473658;
        Thu, 10 Dec 2026 04:57:53 -0800 (PST)
X-Received: by 2002:a05:622a:651:b0:533:8b99:fcd2 with SMTP id d75a77b69052e-55e7da5f531mr85530941cf.40.1796907473129;
        Thu, 10 Dec 2026 04:57:53 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b045851822sm10305111fa.19.2026.12.10.04.57.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:57:52 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 14:57:40 +0200
Subject: [PATCH] misc: fastrpc: Sync mapped buffers around invocations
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
Message-Id: <20261210-fix-fastrpc-v1-1-66a78df488c9@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAMOhGmsC/yXMQQqAIBCF4avErBNUqLCrRAvTsaZFhVMRSHfPa
 vnxeH8CxkjI0BYJIp7EtC4ZqizATXYZUZDPBi11rbSSItAlguU9bk6YYCz6phqwkpAfW8Q8f7W
 u/83HMKPb3wTc9wP7C4l7bwAAAA==
X-Change-ID: 20261210-fix-fastrpc-9f9aed75be50
To: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Thierry Escande <thierry.escande@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4533;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=DU8fVVYMK0yPjq7ZfzuWTFkRfG/DQtK+RcClFdGF5nE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrGqHKVzuqI9M0wnQyhzRmBSFfziTqgN48dwQu3
 r7NNi37cPKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaxqhygAKCRCLPIo+Aiko
 1Z3gCACSqiftekIl63jCuivmGnqfqfB2ewcpSHXuocJAymAeBTig4QncHARrfbaKJPPrc40GoFV
 K0CmV+qERDA3tesyHJpz5+KfQbYP/TR7+0jmTKe1oXg057fPwwSUwTC7zKo7xsoiJD19D4VqZEw
 Qy6yhnoDoyNEYAmyjQO/+5R2lueO4/30nAasLxlpDADhZzo2bUyJ+3ug+p7ugWyix3icd15SxvI
 a9b4sNUCzUYjtDRsgSJtUj6nplhyR7zdf7tE7ksEEZWrdKGzPdE3Im3TabIx1zjNCcF2ijlyluA
 MlcIw02FvyQ1U4ziqNzMnoGMdu6UAGT2eZ8A5kLZs+AgG7cY
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1MSBTYWx0ZWRfX5Wy1yNQzaMLs
 D8XQg36etVqNNB+CuX5bxJ3502i+lrX7AnpcRG/4P2GMSRKwrIVB5PyZcej6xFtdxjAWNJhpDAE
 GT/E4EGbtYGOCIM9JVkx9nuorV/C3sA3nNWmSDLt2XCTc+mGrssNoeicaVAj5V3OL/Eku7oRlOP
 UaCt9f6k6ZbZ5NDKhI0H0ilq+KPQdq3nPH5xyR4Zdj+zx02RDl9lTpu1E/HN3xquy8xoP4lNn6/
 btuE80cQmZKrcO+elHWcvrPjgYvMUHHkUszhBzsxjXOjqCo8jMSu/thgqv3Drbe0FO1RZ6sq3uQ
 pwqXncNF77Kxkz98thlHE9TZIZFz9Ba2whgtwb7XV6c2k5hM8AyQDpKrfP0aYeteFVdM6pVDwgb
 SBCrIb31M0N22wVsPse5FqSdBOoN/X/XMGqT7L2KbB571XLVJsR3joOQC5vvi9BNx7VWClbGX/g
 HVJLZ83CcEIdCPSb1YQ==
X-Proofpoint-ORIG-GUID: C8JYzPwlUJNDw44QEdXDrnoeQNMr6-By
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1MSBTYWx0ZWRfX9oVuKvo+byrw
 qU2Kor0IDr9O7qabmPuLH3yUY1zfL2gnYhsHvES8Wa5uDIKgsYPcR5/MOjjucRO+1/f6CCv4pwM
 Etcq3iNO2Y3mHQPqZa41OQKJwsKa14c=
X-Authority-Analysis: v=2.4 cv=dd4VTnXe c=1 sm=1 tr=0 ts=6b1aa1d3 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=lV_6Prw79fQ_zrikOJYA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: C8JYzPwlUJNDw44QEdXDrnoeQNMr6-By
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100051

Buffers passed to the DSP as dma-buf fds are mapped once and the mapping
is cached in fl->maps for later invocations, but nothing ever performs
cache maintenance on them again. On SoCs where the context banks are not
cache-coherent (e.g. QRB4210) the DSP reads stale memory for input
buffers and the CPU reads stale cache lines for output buffers. With
cached system heap buffers this corrupts the reverse-RPC traffic of the
default listener: requests arrive with garbage lengths and file
descriptors, and the sensors PD fails to load its configuration.

Marking the context banks dma-coherent is not an option there, as the
DSP does not snoop CPU caches: with it set the ADSP stops answering
process attach requests.

Clean the range covered by each mapped argument before sending the
invocation and invalidate the output ranges once the DSP has replied.
Secure mappings are owned by the DSP and are left alone. On coherent
devices the syncs are no-ops.

Fixes: c68cfb718c8f ("misc: fastrpc: Add support for context Invoke method")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 74 ++++++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 65 insertions(+), 9 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index ea0adc8f8d75..b97d09259b5c 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -1157,6 +1157,56 @@ static struct fastrpc_phy_page *fastrpc_phy_page_start(struct fastrpc_invoke_buf
 	return (struct fastrpc_phy_page *)(&buf[len]);
 }
 
+static u64 fastrpc_map_offset(u64 ptr)
+{
+	struct vm_area_struct *vma;
+	u64 off = 0;
+
+	mmap_read_lock(current->mm);
+	vma = vma_lookup(current->mm, ptr);
+	if (vma)
+		off = (ptr & PAGE_MASK) - vma->vm_start;
+	mmap_read_unlock(current->mm);
+
+	return off;
+}
+
+static void fastrpc_map_sync(struct fastrpc_map *map, u64 start, u64 len,
+			     enum dma_data_direction dir, bool for_device)
+{
+	struct device *dev = map->attach->dev;
+	struct scatterlist *sg;
+	u64 end, pos = 0;
+	unsigned int i;
+
+	if (map->attr & FASTRPC_ATTR_SECUREMAP)
+		return;
+
+	if (start >= map->size)
+		return;
+	end = min(start + len, map->size);
+
+	for_each_sgtable_dma_sg(map->table, sg, i) {
+		u64 seg_start = pos, seg_end = pos + sg_dma_len(sg);
+		u64 a, b;
+
+		pos = seg_end;
+		if (seg_end <= start)
+			continue;
+		if (seg_start >= end)
+			break;
+
+		a = max(seg_start, start);
+		b = min(seg_end, end);
+		if (for_device)
+			dma_sync_single_range_for_device(dev, sg_dma_address(sg),
+							 a - seg_start, b - a, dir);
+		else
+			dma_sync_single_range_for_cpu(dev, sg_dma_address(sg),
+						      a - seg_start, b - a, dir);
+	}
+}
+
 static int fastrpc_get_args(u32 kernel, struct fastrpc_invoke_ctx *ctx)
 {
 	struct device *dev = ctx->fl->sctx->dev;
@@ -1213,17 +1263,15 @@ static int fastrpc_get_args(u32 kernel, struct fastrpc_invoke_ctx *ctx)
 			continue;
 
 		if (ctx->maps[i]) {
-			struct vm_area_struct *vma = NULL;
+			u64 off = fastrpc_map_offset(ctx->args[i].ptr);
 
 			rpra[i].buf.pv = (u64) ctx->args[i].ptr;
-			pages[i].addr = ctx->maps[i]->dma_addr;
+			pages[i].addr = ctx->maps[i]->dma_addr + off;
 
-			mmap_read_lock(current->mm);
-			vma = vma_lookup(current->mm, ctx->args[i].ptr);
-			if (vma)
-				pages[i].addr += (ctx->args[i].ptr & PAGE_MASK) -
-						 vma->vm_start;
-			mmap_read_unlock(current->mm);
+			fastrpc_map_sync(ctx->maps[i],
+					 off + (ctx->args[i].ptr & ~PAGE_MASK), len,
+					 i < inbufs ? DMA_TO_DEVICE : DMA_FROM_DEVICE,
+					 true);
 
 			pg_start = (ctx->args[i].ptr & PAGE_MASK) >> PAGE_SHIFT;
 			pg_end = ((ctx->args[i].ptr + len - 1) & PAGE_MASK) >>
@@ -1313,7 +1361,15 @@ static int fastrpc_put_args(struct fastrpc_invoke_ctx *ctx,
 	inbufs = REMOTE_SCALARS_INBUFS(ctx->sc);
 
 	for (i = inbufs; i < ctx->nbufs; ++i) {
-		if (!ctx->maps[i]) {
+		if (ctx->maps[i]) {
+			u64 ptr = ctx->args[i].ptr;
+
+			if (ctx->args[i].length)
+				fastrpc_map_sync(ctx->maps[i],
+						 fastrpc_map_offset(ptr) + (ptr & ~PAGE_MASK),
+						 ctx->args[i].length,
+						 DMA_FROM_DEVICE, false);
+		} else {
 			void *src = (void *)(uintptr_t)rpra[i].buf.pv;
 			void *dst = (void *)(uintptr_t)ctx->args[i].ptr;
 			u64 len = rpra[i].buf.len;

---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261210-fix-fastrpc-9f9aed75be50

Best regards,
--  
With best wishes
Dmitry

