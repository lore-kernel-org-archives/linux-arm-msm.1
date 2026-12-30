Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655688;
	b=A8ttyTyLaHiK7xgaWwa+emD5Jyo93aAJuDPlX5yub6SbWCh48Tf4wKq59Ahpb4NMbdgk
	 8qeq1kh8GKoybgImlGjpDXe7ollzlC/DdDLTl701keG2EMX4BSl2Bj/VwWn3LWQV8IHu3
	 aW3qKmwPoxgu4xzkGa18TcW3pjstB80PGfxgjKQIyrTISGBZPMj7TMDAAbqvIH9/Hg8eN
	 C1aciyhLMeiGEefOOZAFaaJSz0mQ9gTaMFBjz6AQ2R/4LmkRYYeOtnzjivIYuGbomAt7u
	 CKeYtNFovsrrB0uWq1mEQvFtgLHQ4ZYnL8A0OVg4pgZ5bN8bKsxwRx672LovBNrIVzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655688;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/z/HtKu0G434Urs/p4GaAG4wvRosE68gTAWtKDDlIus=;
	b=3v+xOx0rAnPv2o7GqzfxyCB6kdaOjKj3KrnzuZZfZagrjNbi4xHPB0oPNKDlrCNQnGF8
	 hNCuHLHn5Ce8O0VwjTRuG1KxNMgfBA7+T48WOL92+J0iP3LWs4/ALk4q0Tmq72ZXLUUwO
	 kbWoAYSx181ehNlRW1Ytkq5c2H8LHtxrstsO3oKTYcPgfubu8vYPRmoA8/3PhSB78BfRC
	 sxKuguWUV4X6OEUOQduR9L/lPTakT2SI4p5t6ykjFGX4QQQVQjV3XnHO4eIaQ0bzZuiql
	 bL2hCg4VXdyvWAOLVaD2z29h+v58rhYOjbqzdW9UkCWPNyfSOKpVscdMPtGj1PwlELw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jpNDLt7q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lqa18KQg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C91C606A689
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 18:34:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C91C606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jpNDLt7q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lqa18KQg
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUIQj2l2883497
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 18:34:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/z/HtKu0G434Urs/p4GaAG4wvRosE68gTAWtKDDlIus=; b=jpNDLt7qGAxYySSd
	h7SsbkQMxMOk1bha0zwVujbVMpuyaDAy8xFIkf7wXTgowUsvJJkQ/cZcT/jGNCcN
	kogD8im7hCrRbm5Dui0LTRNYribWx4HopSfr4OkP+hBa4GjicWj93taw7mSGUNah
	2IJnfzRGJ58kYDCMZrjGwJo9upkVGjhTEzk680Lhffe8T0ztiztYcZgIW644CK8W
	vE6xoGVQRcFRu7FAq7YXu7GAMrIPjJUvSVUYxwo3QSdITPhIoP2iWcz1fLdkKNBr
	wt6CAQUt+HU2LPMr7HxkyeWntNOLN5/Slg1uKa5IP5BtXP0CB874FhBOO3qJTQ+b
	PIAcpA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnm3q2e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 18:34:47 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f58b5fe292so75971115ad.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 10:34:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798655686; x=1799260486; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/z/HtKu0G434Urs/p4GaAG4wvRosE68gTAWtKDDlIus=;
        b=Lqa18KQgW+x2kzSitx4vlJRS1Efq89muKf4T1bo/ebl2t5YOzt0bxXbIf9loMeLW2Y
         mPsS1H7QysGhpxbCwlGJtP+EiJ932EZlyruvbmPDXSIWHNyjQY4nCNzleURhvi/3Cpfh
         DDkR5cCCVsQFMVdyD2ZKJMWwTXZ4Hl3ruS7WM6rE04mUxJLUM8m/GgumD34GRZfwIo35
         AkfQbfNDJMTXNrddVhZQBc/TEISboDKXnCUmpCFzzHBE3KxU/TxL52iWFLLKeRluQJVA
         k//58YivF8yt3lfG4dboRxL6wnTiI2UQUJGkOkc5wbYMJPy67s+D0jOU3Sp6v9jelwxi
         LD6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798655686; x=1799260486;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/z/HtKu0G434Urs/p4GaAG4wvRosE68gTAWtKDDlIus=;
        b=d7pTt5PuB7rBYPLA59nsR4LztoJjddB0ytuDLG9cBvSzf7pTg2JEBY80dwKiJc6gqw
         CJs+OkMJOQzim4fixZyJ/NgdYy3GXdN3axAi8UTKI9rID0PfNnzB+8Ra1ou0aYn3F6oU
         Kt/s/UnAZLI7p98tXZuzQVewobP0pj5YB+ICnRfLbhNpjE4kba07R6PSu41ppSqKgxJL
         /IqAaZ0GKc+cAQDAUQCp42nZXCC4HvIqlYB7bZnHeA22YQrCRf/JnIGN2bIoVy7r09ir
         DcZErZMGEQ8yLwpwA9WcTSI2lgNIKWR+C1iLo7PxbG/VD33TuPK+raiVMp6LjJ76j4Vo
         aGAw==
X-Forwarded-Encrypted: i=1; AL+hErEFLx0RPCFXymY3sIE9A2xjVWQEeMBqTqI5ievd0hHePk08ydc3oWtYdkBVISh4tLpCCjSKLqkBcX2YhtvQ@vger.kernel.org
X-Gm-Message-State: AB4q+uE06OEdOB5BAsTgU1jyelG3D1CmNIQbqspm2hmCCzlCdKHo7vib
	0JYMpE6rEBGfXOlpWwOgc3MpmcbQ1TB8yfT6WwaCBGD1gxScmspu+u1az+CHPvUITuIuZpTgvNo
	yhAU7EqYeOqAus7l7gy18TzZJH4X7sQnh6qGv3N809cfyXFPDyBkbl5RUxpbYDBv5z9LU
X-Gm-Gg: AZFdTZf2uhfyOxP9jjTRzMeLrPEARBe1zyZ8P0hlIhtSIxATKaR91xGNRxdp89U7Tyb
	SZi4xFku7kg0WB4J4cGsCb9UgYMazxT7nQUgudzDT7MKWeaU3DeZ83RlZh34yNb9DaGDPzsJez7
	yATaIrdtEenSHMJPM81t7W/2HZ0jy7GMepbslNkERTR9YlP2BM9Oovls4nhsbpoItOXCvkpZPrc
	hFyg3oGc8vvDaOCK+gRdbevhcjv4oC4+pzyot+domejYSFc740drbsxnXFsHUmlv9VGIRbfbajv
	KXfWVwMNIskRuEZt8Tg+XZeKzSuETW9HC/OtK3TUiLR7h2Mjd+VmbuzQURShTZ9igs1wRAHH2WH
	KmbpcfHgFuQNGW+Xp2fvbo80OCN4psaGTwubX3HD5ftLwSdv6oOmYkLfs2SzyoAeczrnVEBszRs
	p3s8CxohtjT+TRtT9J7ZP/
X-Received: by 2002:a17:903:32c3:b0:2f5:a1c5:bdf5 with SMTP id d9443c01a7336-2f76549dc4fmr178488595ad.2.1798655686170;
        Wed, 30 Dec 2026 10:34:46 -0800 (PST)
X-Received: by 2002:a17:903:32c3:b0:2f5:a1c5:bdf5 with SMTP id d9443c01a7336-2f76549dc4fmr178488015ad.2.1798655684491;
        Wed, 30 Dec 2026 10:34:44 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm224339825ad.28.2026.12.30.10.34.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:34:44 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 00:03:48 +0530
Subject: [PATCH v3 12/15] drm/msm/dpu: flush DP DSC peripherals at each
 frame commit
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
Message-Id: <20261231-dp-dsc-v2-on-mst-v10-v3-12-3fb43c2cd6d8@oss.qualcomm.com>
References: <20261231-dp-dsc-v2-on-mst-v10-v3-0-3fb43c2cd6d8@oss.qualcomm.com>
In-Reply-To: <20261231-dp-dsc-v2-on-mst-v10-v3-0-3fb43c2cd6d8@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>
Cc: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798655622; l=3457;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=nlKmmFoQO4mXX5Z6vQxbuMsEQTuGY7mFX5RpRToxfi8=;
 b=SvIoTMmY6jsLvrFYxshfmad4dhXBsfJ62ntas7yk7fdwYBn8vLVIRBOBiYO5F3KZFxBieQ+7t
 s1dfPG/2G3AASEqzFhojz7XKIMIa8SxjpfOnEYU1mMoKmKMEfBVLsjm
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX2p8mkWJq4Ovh
 QbcF7Kgxzb9iVaiLethuR6X0w6mLU6KFRZsxt3ojndZU2AzY2tX31c8yNqQuV8g21MsjhxZ3UQf
 PyChHPiuOs3KSdLics/FxT4oyDLLcPI=
X-Proofpoint-ORIG-GUID: juIPQVb-b7mObEUBxH2S2CPQEch99zAA
X-Authority-Analysis: v=2.4 cv=WNDqzXsR c=1 sm=1 tr=0 ts=6b354ec7 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=nyl-YvoIB6f7iU2oFLwA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: juIPQVb-b7mObEUBxH2S2CPQEch99zAA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX6aCO3YqesRJQ
 iLbUDSnSlYupz7V12FvxCzXJ8ZyXar46EF12PLa8uUTWtBXSfB5asbtsW2Pik34MI8anCHPZgu9
 w/jzRqGxCqtqUCe5EX7J2NcNTpsokiEuxhuFSfnoWV15dAVoAAa/Duo9Xus0iX0y2h0h/DWxC4l
 rNWbT9oFmTB//hNoi+qfQlHw3rVo/dxPbTP1lDF/KKwT965y67GUD8OnrtJCol1FlykzYpCG7l2
 WlYhDu0nJEezygcc+nHGamjaNjZhrOW/etmJzr0aP3Zy3YL1TtXMZ/cw0w4lAfqKSY6VPDkrMjb
 v6eO4GtQzCzU0N7N/ZkUePgJVaYx7pv7TnhOJiKz7412wnrVuo1llRk6MyDwwJrhfymG4aMneXc
 1VsjEgsjY8T1XDlkxoM++o/ENju8ZUAAn8inR9R1S6h31dLgGiKLyfvtJJGmx3Wq0RRE6dyZsef
 XyyI9/4Y3CHmm6avxvQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 priorityscore=1501 suspectscore=0 impostorscore=0
 phishscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300071

The DP controller selects peripheral-update mode for PPS and SDP packets,
but DPU requests a peripheral flush only during encoder enable and only for
YUV420. RGB DSC therefore misses the flush, and clearing pending masks also
drops the request for later frame commits.

Issue an additional request from the common physical-encoder flush path and
derive it from the committed encoder DSC state and connector mode. This
covers DP DSC and YUV420 on every frame commit, including MST connectors,
while preserving the existing enable-time request and leaving DSI and
writeback unchanged.

Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
index 0862fe6f277c..e0ebfa00178b 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
@@ -14,6 +14,7 @@
 
 #include <drm/drm_atomic.h>
 #include <drm/drm_crtc.h>
+#include <drm/drm_edid.h>
 #include <drm/drm_file.h>
 #include <drm/drm_probe_helper.h>
 #include <drm/drm_framebuffer.h>
@@ -219,6 +220,14 @@ struct dpu_encoder_virt {
 	struct drm_dsc_config *dsc;
 	struct drm_dsc_config dp_dsc;
 	u32 dp_dsc_extra_pclk;
+
+	/*
+	 * Whether DP peripheral flush is needed for this commit. Latched once
+	 * in atomic_enable() so _dpu_encoder_trigger_flush() doesn't have to
+	 * re-derive it from dsc/connector state on every frame while holding
+	 * enc_spinlock with IRQs disabled.
+	 */
+	bool needs_periph_flush;
 };
 
 #define to_dpu_encoder_virt(x) container_of(x, struct dpu_encoder_virt, base)
@@ -272,6 +281,18 @@ bool dpu_encoder_needs_periph_flush(struct dpu_encoder_phys *phys_enc)
 	       msm_dp_needs_periph_flush(priv->kms->dp[disp_info->h_tile_instance[0]], mode);
 }
 
+/*
+ * dpu_encoder_derive_needs_periph_flush - compute whether DP PPS/SDP updates
+ *	need a peripheral flush on each commit, for caching in atomic_enable()
+ */
+static bool dpu_encoder_derive_needs_periph_flush(struct dpu_encoder_virt *dpu_enc,
+						   const struct drm_display_mode *mode)
+{
+	return dpu_enc->dsc ||
+		(dpu_enc->connector &&
+		 drm_mode_is_420_only(&dpu_enc->connector->display_info, mode));
+}
+
 /**
  * dpu_encoder_is_widebus_enabled - return bool value if widebus is enabled
  * @drm_enc:    Pointer to previously created drm encoder structure
@@ -1388,6 +1409,8 @@ static void dpu_encoder_virt_atomic_enable(struct drm_encoder *drm_enc,
 
 	cur_mode = &dpu_enc->base.crtc->state->adjusted_mode;
 
+	dpu_enc->needs_periph_flush = dpu_encoder_derive_needs_periph_flush(dpu_enc, cur_mode);
+
 	dpu_enc->wide_bus_en = dpu_encoder_is_widebus_enabled(drm_enc);
 
 	trace_dpu_enc_enable(DRMID(drm_enc), cur_mode->hdisplay,
@@ -1691,6 +1714,11 @@ static void _dpu_encoder_trigger_flush(struct drm_encoder *drm_enc,
 		return;
 	}
 
+	/* DP PPS and SDP updates need a peripheral flush on each commit. */
+	if (ctl->ops.update_pending_flush_periph &&
+	    phys->hw_intf && phys->hw_intf->cap->type == INTF_DP &&
+	    dpu_enc->needs_periph_flush)
+		ctl->ops.update_pending_flush_periph(ctl, phys->hw_intf->idx);
 
 	if (extra_flush_bits && ctl->ops.update_pending_flush)
 		ctl->ops.update_pending_flush(ctl, extra_flush_bits);

-- 
2.34.1

