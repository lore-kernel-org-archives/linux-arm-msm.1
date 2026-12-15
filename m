Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374277;
	b=5W0zUYhRKsa/oDoGOmtuPRV85KPMacPdsSzgJUr8blZHObUU6ADN9HKXFurpmShUGYSS
	 BOwogicLpqAriYzM6qIz+B+iYMynq0kvEsCAb80CctHUHb1Gnh2P+wbJept7l2r+VBH2S
	 Hs9F5Xy3f9F3A5lgcFPtnNjuaDP3IfQ3QLPWAnrgjLBs3SmwDFteUbyALpEKDgE6NzrXj
	 4k0BiZvaFnW+L6uGtjlGwBNWv7EsKR5lFdH+HUULiJYwu4pnfOZxeBKN9HV4TSv7Npn2z
	 eN+/FOb585GslykFhe8oIcpzFlZdLSE3Pt68r5uDDJIb0jPD3QC/7NpMp2CXte2G0jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374277;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IUj68WNmdogFtzlWBeta5fBIQPaSo5VloDejUSy1qsE=;
	b=RT6G6GcGexiPndMZ9AomPPPTi1O7GDQ1UzOT+n+vumGKGcwUE8ghQRW4Aea/XfWcRQ1P
	 VKHrxTmQbcVQ0ns2qV6417UPVWvEKs4oP3Y/ux2tmtxmNS8A7VlCmJr1aibnZPl5bWrmj
	 xG40z5724dpf1EOLkwOTzzoZmi0dWJXWp81B2F0N1mj74nibl8oaS0NZ9l2COas4XtV61
	 GXYHJHbWTGlVpKbPzTNeDLMDJI7X7ou/6QN4pgtyo9xiWWI/lpsUhgFOrcadOvFq5tt4I
	 hSB19FwkI4WKIjMIhPD7MpSEbPOgxRPFxFAjzCocTKERbL/a9OVCGLqk5T5xH8T6sFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m7R3xrOP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="A+Xp/DbJ";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1ACA606A32E
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 22:37:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1ACA606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m7R3xrOP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A+Xp/DbJ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGMjW2351503
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 22:37:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=IUj68WNmdog
	FtzlWBeta5fBIQPaSo5VloDejUSy1qsE=; b=m7R3xrOPyTHD1F0sp3qj4KxDTQ2
	04XbWasJA7QMCj43s+XOPxRPXf4QcAkIx0id7GmMUWIMjO3rjIQOGBWpnhRzIwa3
	W4JaUATPwwU+5KnPGdn2Y5DBInZLJ5y2KRNjlVnKh64iRZSFqq08vCf+Q0e87JNF
	5cpr7hmSXgPLy5f6tYLa4jCSkBD2HJDt16SvnZQVgx1h5dExT6oQQL/XX1f6Z8s+
	6AJYeC4SmCeopAoVKyesb+VNo/qF+Iz3fQjxpYW76stHAe8JHMwys1tuRwy7TSuS
	C0iyjIF6n29n6XZ3GR+Q8z6hw7GCe1UAz416F6hM+zXq9FhRk6Yg4XPNKBQ==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbpermht-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 22:37:55 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e798e36558so938473b3a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:37:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797374275; x=1797979075; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IUj68WNmdogFtzlWBeta5fBIQPaSo5VloDejUSy1qsE=;
        b=A+Xp/DbJi2iLzJeQNIiCjqTGW5AKczUcAsbgj6BeUVrH+fIyAEJp2THQHT0DmPyepp
         iC0Y0GhYrbt3R8BMF+inq8QquLbQuwkzmm3qmlfzlSXxR7IfG8Dso1GuV0Cxw/X1Wr3Y
         lhGyGemC5rQJJpbghT8ugM3qWUBmZMUoW97unnZZck+bfdkrelb1K29W8dNKLILLOyqd
         mWTs0RS1PfRK8uFUiAiTZxTU/lJGV0SzSZMOslOKfm5exeCUEUJjKp7eZ9ORQL/zrTit
         IEkCvShx1ZegDADhOD0tjduUzs45ogGa/Nb8q8guqGvUdIXRztrtpRgkLc0KDYNXEIp+
         tRrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374275; x=1797979075;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IUj68WNmdogFtzlWBeta5fBIQPaSo5VloDejUSy1qsE=;
        b=slz5VGdYlUXVXqwBkHC4RVItdUjjSU52lRzpFyE4BgwZfY983LC1aUII8KsY1QLAQR
         tRw9usyL1LwMJvaygnw3Mo4hDJCE9UOq0VaYnPdvm/CPa69QpLDeGLUWlgnerZeVxMoH
         2bPcv0WW+DjznsJdSun7mTb0dKhMyHlmNnx6c1AvpVcExENKNvpZclmie5yM+GMx1MZX
         kbQZV0C4eE64H8xyiDFazj7T8Jsau/cbO5ZyWXolqAHQzDi2o4nxF9OuVMSemkbIgzFd
         8gex6siFovnbmwPplpN1NPOA5AVCwStQhTE8oXS9NxtAJf3gUhYKQNrK3Gry8hSLCLY3
         n9MA==
X-Gm-Message-State: AB4q+uEbwcgvGBWk/r5NruW3HHfybmvCuqshQF4UUlKORkV7gei5Kthb
	aDa0M8z947YXSjFV+hLDE25sQDOIvEHKlp7SY+VIsHY1+SRzPOLJl5+M6jdg16Ivv8CNZK6aKaJ
	2gLVm4jzA1Zs8BOuerHCsnkeUuoQoT/dC7HX69XLNnvFMICoMHrxplgEAVp9m7u8LOWSw
X-Gm-Gg: AZFdTZc5sUPf3wc/2F1nRkXurCX/i7np/MKytRjb+Q3BeAfHXLLUen3peL7HloiKLHz
	4UMyZNpTZX0d3VA7E0WiQ2TMhJINL9a7jPzemr56J6+zoJrcqUzyrwB7XcfpBOYVjstYRCC/JNP
	LaJcE6J1+VmazJP7D3dNa5tj/cbs0kEajcDKMWEYZycbwx8sF6Lc6gqYEbvBpo1h0JwZfXQt4yf
	iYaqftgUNe7HgG0h4ViWNX7QVpLDrUY3P1+vJHzT7ccEtN0KdEiCRNCa3XxDIsLx7K4+YFzYVBH
	Dl5nh7aGPukgdq+UpKMGxeSq2syV5NMGuMzWKzAMTklyxmIdFOCZZmYaR1a+ZFGIMrM7jjaDg/f
	yZ7/WtwdaLW7PPy4ZUNQOdrTSoA/WdUGuHKHKIizCp7xOppUusEbPwYOgt42wIs58xPdiHJfrCo
	xN81Qww3wzGbMj5pg7cl2uQYUEhOfFjdLNQfmfEDZwh0TXYmuThYUDl4RlJRVp
X-Received: by 2002:a05:6a00:4b51:b0:89f:3447:2ddd with SMTP id d2e1a72fcca58-8f0a287d765mr134458b3a.30.1797374274720;
        Tue, 15 Dec 2026 14:37:54 -0800 (PST)
X-Received: by 2002:a05:6a00:4b51:b0:89f:3447:2ddd with SMTP id d2e1a72fcca58-8f0a287d765mr134443b3a.30.1797374274199;
        Tue, 15 Dec 2026 14:37:54 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef8885f3cfsm3065291b3a.32.2026.12.15.14.37.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:37:53 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
        Jiwoo Kim <arpe1618@gmail.com>, Connor Abbott <cwabbott0@gmail.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        linux-media@vger.kernel.org (open list:SYNC FILE FRAMEWORK),
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK),
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH 2/7] dma-buf/sync-file: Allow split allocation/initialization
Date: Tue, 15 Dec 2026 14:37:33 -0800
Message-ID: <20261215223743.233144-3-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
References: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=B+csQ+tM c=1 sm=1 tr=0 ts=6b21c143 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=GxDa2rdL_yf8__fSuBgA:9 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfX3MNnh2PfnvG9
 vHpkOgRO85x47U7XwTQxYztK2WDWL6/vpk1tTADLNyUwoYv526QwwBsz3lcLDkaTNVd5JsjpM98
 kdUBuiKEsffVLYLfwbS5Nfoq4DxZsIwjumMLAQGQZ06ph8OEQZq4qo5G8v8U43k4M8o0zRjZiID
 CJrLknjoevzWOOVbULWbn1IeUIgPR4T/79RujVI0QwatPsNEzBPSNGNf2rJCA0yxIn4hldROXar
 vzJg1vIohx4zO3gtQriaRiJXzhI0NxGn3UIuE01U9/9/ExSrsv6tyQNVPl7eyKzF8M17JHpYae9
 XMvbypEEffweeJc1Jr/3FWC4CnarodtZeG6XqSO73DS7emEwlqUdaHVZBPKDeLHBNRmEnzjk9ns
 3aPNmn6SVScub4dXjEr1uV23ZubGCtYLnbT2/HJvunR+fwp324pU1yKP5XViRNo3hlyBEo29NDS
 3vmfLu6/kfQJRi7j+RA==
X-Proofpoint-ORIG-GUID: kjAb7ERdTnb1m7yzVK3mXjMJyIrcgJPV
X-Proofpoint-GUID: kjAb7ERdTnb1m7yzVK3mXjMJyIrcgJPV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfX5MK4fY6/RZSC
 5sWvnOiSywb2v1n2OCJkUETnvPVmyD8G6pXtG4gAOjds4nKenqXSKgpIVXON/Kisv9ve+h5ro5h
 0o18rrOEi/LLPgSBx532+HI0zcpXMPs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 impostorscore=0 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150090

In some cases, such as drivers utilizing drm/sched, we'd like to move
all potential failure points ahead of drm_sched_job_arm(), which is
supposed to be beyond the last point of failure.

Enable this by exposing the existing sync_file_alloc(), which can fail,
and adding sync_file_init() which cannot fail.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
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

