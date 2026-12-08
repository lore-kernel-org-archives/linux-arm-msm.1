Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728029;
	b=Z3pmdVwllxhBjv6xmTOCWs0WPGGa7XlmlwUKR6gcryONDvClR1pz/Sg8pRb9Oqbds4NG
	 EoaI1FHs2scTQ1danwIBswzgwzK9op/rMjdqecgVVH4UlQYbST3pju+7yk2R6d1caPph/
	 5nM/jOIvtpBenF8qvmzs0iLeVf89/+9eRfujT6xE576tU5YvjFqpd1qUoxS/9N35fXVsq
	 X+zUoHeCHpCgKYd+c4My14lMt5942XjIsLA1oVDi/LpJqjyjhCBLPnxSJK7Z3rL2YQkQ3
	 XYiUV1mxOv8nWajKC3vtWfNFFTBZRGV+pIPhXIvrAt+onj6tViosxgUkvNQHCezjR0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728029;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JwFw0dfoioll780HUOb/LHO/lr2LJvhzOFWfDAWZa+o=;
	b=1fuhbmEqcDyo2m86GIa/KfmRUpqnx3rR5O5+tQ2PjM1CpqV/MWMgKD7xTZYq1jzvl3CA
	 kMhEH2QPYzRNGedDX3wseu8SeF1b9EeJjxH5DENXZRR0i6hyuIqoxiesDZKBeHUfaiPnK
	 baZGuva99O7CmqDeBkhe17QVl5vZ0X4SV/xY1F+e/joJTHeQM07JUgA/47FMU1hGaCPE4
	 9w1wQAlg0bV+PUujxzNRko2SyjdECuxzA+EJZ4bqA623B1SOspZ3j8JNl6bTtFr8UkGYL
	 EbRcRkv2e89EJycKnI7DApqC8URkvzr46dT9+nfWCF3JBP3Jsf9doLLnosfozFXOMsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ms7uG8oi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CJS3yBzN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E601A606A330
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 11:07:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E601A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ms7uG8oi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CJS3yBzN
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B87p3ii2449621
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 11:07:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JwFw0dfoioll780HUOb/LHO/lr2LJvhzOFWfDAWZa+o=; b=ms7uG8oi03KBKiVA
	PbjSCiOvrLsHf6Ue9lCawR/zJkAhCYcWqmgcLDimckx5w2zE0tNo0Vjg1p9Mqsmk
	SP1Qqup2O5Juz7wrM8XPBYH8pMRtES5pt/Y7k//iH/vhjeEa6OrjZyoRUp/YyP2W
	BK6dZLbixGngbzesEDOqJnR2OXjUj1hxzF87w0IRrbk+sP35yuzzaNx0EGydfFgI
	UGoNqjOqOtTaH7ky2hQjRJzwIoutA5XXT3Serp/yISkafOkVh64wSamC1gugLkBx
	MEhxt8ZjcdX9sZZEyJRViA9GA7QBPSFqgcIvPOi0tH/Izy1/UdKigtVgBHdRjcuL
	0TuTjA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedv68q00-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:07:08 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f26dd2165so1162229985a.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:07:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728027; x=1797332827; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JwFw0dfoioll780HUOb/LHO/lr2LJvhzOFWfDAWZa+o=;
        b=CJS3yBzNiL9iGFp8bem020hOqUr+1UVmOAdPoLkhjhFpmf68cNcby+qsmdCphJBGaM
         prUkZNQotkY1UxqKj1n8pze9QbEuqXCXNEIAwTssWmLKs2PZsXLUTsrqYjX5xWvvBoK4
         exvL0FC8crvg0b5fMVmqJghDSqVrHgxoZ0J6TgvIE8kJOFln+DyBXBDU+OaG1wb/Zg5D
         c7naDuyMSS0N3GZYVW/jbuxPEv4moM145U4t5faaRC2W9V9oQFgx4AedSiLLII28EsCs
         Evk9WbE9TMUB5/4AO+q5rhSSaZjFSsZ3fGQIFlRPGI5CSRzbM0aQQxq4g/YwTdSZOX/W
         7yfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728027; x=1797332827;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JwFw0dfoioll780HUOb/LHO/lr2LJvhzOFWfDAWZa+o=;
        b=toAoVqsUlWdfaTqBO+33WBoCXbIIXwNkgcak7wzdtbuM0shBkROoC2wO5krXDugupm
         8osPHwlAaCOFvKDZh5FGINZ1vjZvMy7tT99jXLV2MPmKLxqY/vjg/OpTt94kFn2ZJUYJ
         XCQ9+E5Mlrzz1QBtej5+FoxVknKPrh2bSgA0qOZmsIN61o1VcMqxFI5US4/6klJO8gFa
         zrMD0lon3GcRg9eidD33uPWghsWENvuHtznwNk1OXEeqTpvFcCrxVf+ESDdI7/4w96Yr
         y3Tlm9KPoaz87AsXEeYX7s+seXB1iU3YNYoLHGh8GFU+DE2DBNMGgtF5hv+LIagJWSYI
         cMpQ==
X-Gm-Message-State: APuU4Z8bak+kXEjTbljQe2fGgJUMMymT/p1gQvDWR9nYItJQ/XoOlNkF
	fmmF66h1Kp86Jt7nkHi5EyL/EQPjrLICfM729dHPpWcj/mHwQFlnmbBQ5NB6rlIANg9PG+2/fV5
	ow1hjUJwP1YGsR2cd5oDcSvXumiZjqKeNb0P3txr5xgM5fJMeeyxJjOg7/Im36iKeM4Wp
X-Gm-Gg: AZFdTZcpyJcN68EHNC22gnrWYz0zZkez6eQbj7sUaYcos8X20DLliBNhBkRJgOg6hi1
	hgKJ48hGDIrhDRYnJ4HnWRJEtpQ5dRCdcB9s2u/B8R8GQDwJYxEyCEucgOQ36A22DRpWjsAPXS2
	WkDJ+n+YBc8CxfofSECEwoh7gpTd2u4vjXvQKqvRdWx1fJebIUIzhQw6mlpQpAzk5H2aqyLYPvF
	dDk/Rv9QkPPj3w1BDsfa9prpONoOgBGurlCVycF0SGJOTQb+xssPtHknm5Q2hGPzUFN0eXbp7ZL
	L2sLKKKoR0EHhXRl8UmNggIY/CcuvaNZXYoIfUKssa+wIu7jIEL0yEm8E+Pdxg/en28tDmMkO1p
	qJgaNc3OVLc7B0uvm2e/MnQAGdiyHotdGAvVE2xzkQdsccmPv9g87DUqYzIq5F4ZyUPAbrcbSft
	GfDB8S1UUMjwvi0u5JDBPIi7DhCoTBuTLKhfAW
X-Received: by 2002:a05:620a:4554:b0:94a:5241:41ff with SMTP id af79cd13be357-94a827b970fmr2038509185a.18.1796728026888;
        Tue, 08 Dec 2026 03:07:06 -0800 (PST)
X-Received: by 2002:a05:620a:4554:b0:94a:5241:41ff with SMTP id af79cd13be357-94a827b970fmr2038501685a.18.1796728026190;
        Tue, 08 Dec 2026 03:07:06 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.07.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:07:05 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:40 +0800
Subject: [PATCH v10 16/31] drm/msm/dpu: add per-stream MST encoders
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
Message-Id: <20261208-msm-dp-mst-v10-16-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
In-Reply-To: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jessica Zhang <jesszhan0024@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
        Abhinav Kumar <quic_abhinavk@quicinc.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=6047;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=LHFISln0XWlm2BWQrmbKHGmA5mT+j7f+tJmalHcWl5w=;
 b=bdJu1BrisfSK+EE5drIE9/E5hwoyHH7KoRqAf+BLukUcJEKLhSIfnv14PWwj8BS9eY/l83Ejf
 cIB6uPx7LXHBp31ihNJh0Q4Be6ivFDmNUjgr4lTyJsxWKPZabv0o1Tf
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-ORIG-GUID: ikTKoGh7TRdZfpux1TAuHleBH3BGpxdd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX2zJIcvOhtI28
 YKur0+0rHfCtyYPocDr+J+lF5tPy7pW+ces7BA1/Ktq51MAM8vy/5Rh8D5GaR7gkWgIEqwDABYW
 rwLXlAfFKlQpcS8tLsC0+AYjD7gnDUg=
X-Authority-Analysis: v=2.4 cv=afP0Dhot c=1 sm=1 tr=0 ts=6b17e4dc cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=M5UlAMNw8M5HoqNq0W4A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX8fx7eS7j8q8a
 JSt/atjHWXpjFzxO4ad+Yha41nhfNquZ4zR3xZd13OmtFADowsIfiH7tliZGjMEph6q5owCZynK
 WK6Ovl8/dEk0oghRzzhnNRYK9AO4DahQvsgxstah+s9v7/f37MP+l14Q7JDGX8vQWlMGyHCJuZI
 pbdtg5pgqSlyVN7LX9u1Kobxs9Q3/x/JdRy6/xhOdq28fcZjOJOaWfH9ccL7kL989fAonnFgIFd
 hfnfPt2oBPS9wLFMfc7seZK0J8I+F+EZi2Qk2DjfnA2przyh3LAjTY5RrhPi2DcfW3I33noYkL3
 IEiKlVb6ha3yiAlyFJO+XA/6MIqFC86DoAQsCjFY1V3/c3hunbVRSU23tJpdD6eCl775Wy39b6S
 Zr8AmqW6rnPkq1K/nR223LvNvBtDqCg4/IG+CE/tLzdv1/gREIi2Q78EkXBp5h38U6E+4lyn5tF
 8FI1WbI5/SokEE4GPWQ==
X-Proofpoint-GUID: ikTKoGh7TRdZfpux1TAuHleBH3BGpxdd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 suspectscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 clxscore=1015 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080037

Unlike SST, where a DP controller is represented by a single encoder,
MST requires an encoder instance for each stream.

Create one DRM encoder per MST stream, associate it with a stream ID,
and initialize it with MST-specific encoder helper callbacks.

This establishes the per-stream encoder infrastructure required for DP
MST support.

Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c | 23 ++++++++++++++++++++++-
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c     | 15 +++++++++++++++
 drivers/gpu/drm/msm/dp/dp_mst_drm.c         | 20 ++++++++++++++++++++
 drivers/gpu/drm/msm/dp/dp_mst_drm.h         |  2 ++
 drivers/gpu/drm/msm/msm_drv.h               |  9 +++++++++
 5 files changed, 68 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
index a8dcc8c684eb..802cb62fc010 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
@@ -2742,6 +2742,24 @@ static const struct drm_encoder_helper_funcs dpu_encoder_helper_funcs = {
 	.atomic_enable = dpu_encoder_virt_atomic_enable,
 };
 
+static void dpu_encoder_mst_atomic_enable(struct drm_encoder *enc,
+				      struct drm_atomic_commit *state)
+{
+	dpu_encoder_virt_atomic_enable(enc, state);
+}
+
+static void dpu_encoder_mst_atomic_disable(struct drm_encoder *enc,
+				       struct drm_atomic_commit *state)
+{
+	dpu_encoder_virt_atomic_disable(enc, state);
+}
+
+static const struct drm_encoder_helper_funcs dpu_mst_encoder_helper_funcs = {
+	.atomic_mode_set = dpu_encoder_virt_atomic_mode_set,
+	.atomic_enable   = dpu_encoder_mst_atomic_enable,
+	.atomic_disable  = dpu_encoder_mst_atomic_disable,
+};
+
 static const struct drm_encoder_funcs dpu_encoder_funcs = {
 	.debugfs_init = dpu_encoder_debugfs_init,
 };
@@ -2767,7 +2785,10 @@ struct drm_encoder *dpu_encoder_init(struct drm_device *dev,
 	if (IS_ERR(dpu_enc))
 		return ERR_CAST(dpu_enc);
 
-	drm_encoder_helper_add(&dpu_enc->base, &dpu_encoder_helper_funcs);
+	if (drm_enc_mode == DRM_MODE_ENCODER_DPMST)
+		drm_encoder_helper_add(&dpu_enc->base, &dpu_mst_encoder_helper_funcs);
+	else
+		drm_encoder_helper_add(&dpu_enc->base, &dpu_encoder_helper_funcs);
 
 	spin_lock_init(&dpu_enc->enc_spinlock);
 	dpu_enc->enabled = false;
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
index 554c61597a50..f8175319c2db 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
@@ -707,6 +707,21 @@ static int _dpu_kms_initialize_displayport(struct drm_device *dev,
 				return rc;
 			}
 		}
+
+		for (int stream_id = 0; stream_cnt > 1 && stream_id < stream_cnt; stream_id++) {
+			info.stream_id = stream_id;
+			encoder = dpu_encoder_init(dev, DRM_MODE_ENCODER_DPMST, &info);
+			if (IS_ERR(encoder)) {
+				DPU_ERROR("encoder init failed for dp mst display\n");
+				return PTR_ERR(encoder);
+			}
+
+			rc = msm_dp_mst_attach_encoder(priv->kms->dp[i], stream_id, encoder);
+			if (rc) {
+				DPU_ERROR("dp_mst attach_encoder failed, rc = %d\n", rc);
+				return rc;
+			}
+		}
 	}
 
 	return 0;
diff --git a/drivers/gpu/drm/msm/dp/dp_mst_drm.c b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
index 94f1382b09af..41ac73c38d20 100644
--- a/drivers/gpu/drm/msm/dp/dp_mst_drm.c
+++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
@@ -147,6 +147,26 @@ static int msm_dp_mst_encoder_stream_id(struct msm_dp_mst *mst,
 	return -1;
 }
 
+int msm_dp_mst_attach_encoder(struct msm_dp *dp_display, unsigned int stream_id,
+			      struct drm_encoder *encoder)
+{
+	struct msm_dp_mst *mst = dp_display->msm_dp_mst;
+	struct msm_dp_panel *dp_panel;
+
+	dp_panel = msm_dp_display_get_panel(dp_display, stream_id);
+	if (!dp_panel) {
+		drm_err(dp_display->drm_dev,
+			"[MST] failed to allocate panel for stream %d\n", stream_id);
+		return -ENOMEM;
+	}
+
+	mst->mst_encoders[stream_id].enc = encoder;
+	mst->mst_encoders[stream_id].stream_id = stream_id;
+	mst->mst_encoders[stream_id].dp_panel = dp_panel;
+
+	return 0;
+}
+
 /* Whether @conn is an MST connector of @mst that is enabled in @state. */
 static bool msm_dp_mst_conn_enabled(struct drm_connector *conn,
 				    struct msm_dp_mst *mst,
diff --git a/drivers/gpu/drm/msm/dp/dp_mst_drm.h b/drivers/gpu/drm/msm/dp/dp_mst_drm.h
index d8fc04855f9d..1a4608e33092 100644
--- a/drivers/gpu/drm/msm/dp/dp_mst_drm.h
+++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.h
@@ -9,6 +9,8 @@
 
 int msm_dp_mst_mgr_init(struct msm_dp *dp_display, u32 max_streams, struct drm_dp_aux *drm_aux);
 void msm_dp_mst_mgr_destroy(struct msm_dp *dp_display);
+int msm_dp_mst_attach_encoder(struct msm_dp *dp_display, unsigned int stream_id,
+			      struct drm_encoder *encoder);
 unsigned int msm_dp_mst_get_max_streams(struct msm_dp *dp_display);
 
 #endif /* _DP_MST_DRM_H_ */
diff --git a/drivers/gpu/drm/msm/msm_drv.h b/drivers/gpu/drm/msm/msm_drv.h
index 5a82664d6a90..b4f4e8dd6114 100644
--- a/drivers/gpu/drm/msm/msm_drv.h
+++ b/drivers/gpu/drm/msm/msm_drv.h
@@ -360,6 +360,8 @@ bool msm_dp_wide_bus_available(const struct msm_dp *dp_display);
 int msm_dp_get_dt_stream_cnt(struct msm_dp *dp_display);
 int msm_dp_mst_register(struct msm_dp *dp_display, unsigned int max_streams);
 void msm_dp_mst_unregister(struct msm_dp *dp_display);
+int msm_dp_mst_attach_encoder(struct msm_dp *dp_display, unsigned int stream_id,
+			      struct drm_encoder *encoder);
 
 #else
 static inline int __init msm_dp_register(void)
@@ -407,6 +409,13 @@ static inline void msm_dp_mst_unregister(struct msm_dp *dp_display)
 {
 }
 
+static inline int msm_dp_mst_attach_encoder(struct msm_dp *dp_display,
+					    unsigned int stream_id,
+					    struct drm_encoder *encoder)
+{
+	return -EINVAL;
+}
+
 #endif
 
 #ifdef CONFIG_DRM_MSM_MDP4

-- 
2.43.0

