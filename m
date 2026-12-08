Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727954;
	b=GyIeWstfPsiQ6l9EFBlte0outogWlHvni2gsoHOss2DxuBYqm44hXeHrATFjcNZIC5GD
	 gf9W6tvvv4cv0qpX0dC8vtEvtcrlho3uqWVNW+9wR76SSuEuTYbEoNbi1bmZbCHcPGtGC
	 cnIZ08YkIbNBAJabjAD6HXK2/BjCJtA1nDxkNfSb86rLKfIbSk98Jvb568QXvgBOqqGZs
	 DLZqUXxKHwhTxxFCzezGnbQG//hyA9FPZrm1Pt0Nog8IVp0c63b57CSpSDX6uv1CQJlUl
	 OwS+iIkHpzA0nbJMIA9meToQDH/S2q8Il6hhk+GDmciXawwE1JOgBRf13wBSf97mbug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727954;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OUqAYJeMz8zCtReYM7jusMzZPD2Sd+Ykg0C/G/22YD4=;
	b=KvunQjjKzxBbBTbvx5vSi6U0b1hK9VbyJDKxx4X7v/p0bN7XEYkOZ7StGsUaa/HSHbTQ
	 d/4jYtxPDVBZ5oZNkQZqWee4vft9z6z4aDxRkxz6ypCP4mlGaaVUfNzxMTCNc5VO2z3kd
	 6w1oRpMo1PnU7hF5+RAxrD0p5KMbxrhDTr/DkPdFdueObNsyRDtbaco/14QIcEY2MJ0g5
	 kthdw97mXS1I7Kg0YAwxqPpSzHy5MMVkOc8hyRW+esEXbNGYQsEfSPOa4XjhvFt+D/6ti
	 u1WYzG7tJp+7oveSMa37G8cpkPTnCEPSilw4raQ34BmmJzQwoTtGGnhhcDpif/9mq8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U5sSmyLa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PnHsXGFE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87AA0606A32D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 11:05:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87AA0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U5sSmyLa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PnHsXGFE
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8AGu5E1189763
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 11:05:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OUqAYJeMz8zCtReYM7jusMzZPD2Sd+Ykg0C/G/22YD4=; b=U5sSmyLa3j+ztMM1
	LJMab/UXsrmB7JlzdvJmJXmbegtO6fUCQBrdYwOQQ1jLgdFnGbkLXIfo77vyCLKc
	V9gSBwdNGIxRh6izVzMuLUg1GAnS3SMfIl58YFr0cDn6Wm1L2SQ/bJeH+m5+vYAV
	w5ZbN4SHZ+jU+4budQr3Sm11gs/UC4mpokK09xjrux/tktC4f/YlfhAMCM/Wx88K
	+DpV2Com03Tjk44xyCccPAjXWHTmRP+WRaqVhtXeshR7nJ50XoYYtdpOw4RH1J/a
	cTchw/ENVnwitipvu2koSjIIXzS+cZpINwu5Ad4rABADr53lGS6mU0QUvujsjMnA
	gqUbYw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jebea99e0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:05:52 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a37bdbae0so639157685a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:05:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796727952; x=1797332752; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OUqAYJeMz8zCtReYM7jusMzZPD2Sd+Ykg0C/G/22YD4=;
        b=PnHsXGFEpVK4v7tXhY4PtAJ2lmgzVEZmnkYJk//q4uJKsoWopnApTVP7LPvwrXmBv3
         GDz6Z64pzOP1Xzq+8p+bPQN4fwFnwuC3Yo8UOxsf8075N+R775cjXKPuqRhjeewM0l4K
         ksu+1GScmaYKTmPzFOISrmLiGqm06xQdADvMYQCfGzyv16C06Y8uhRpcqpuYdHreZO6P
         j4jJpzUyTy3OSevKsbIFHMAT8qcUBhfHa7XpRlaQeFxMIRUReIQh2kJfjenpfe4J9FvS
         E3gXg2gJ0r/CreNNKPFtXPYdGZkjZSMRthqLpyrZl6DeXdVCtFIvb5dvLyEFZM7fnE5S
         CKhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727952; x=1797332752;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OUqAYJeMz8zCtReYM7jusMzZPD2Sd+Ykg0C/G/22YD4=;
        b=xgSl4l+BG8RYkBvhXin8rOH4bV8ZXMCYvLo8iJblF4ZaVQz7/ayKpg6cqCU6PhEV1A
         8wbyl7wnis6xNmSnZMNabpqE0gEDyzNeeUnw+iLLjn2JTs0+6AOshR5FOlLCHpKaBHHC
         Kw8t3JNlqCUeWHebDY9ncAXR6wkq/zkVhmrlvH0ZwmmGd2GB33Gl30m+Rnr0oDyYOTL5
         3fV/brE1lrNkq7jgxxuhcu7J9Bk4gnReaSS/6oWNO5324mBrQ2GZYFoPbMdNSc2zUiWm
         YQlt5Pwgtabpoj1KyJ2iJizxKx2GvAW43MQ0Y3ByU8JcL/wMM/COc9VGwwa42BNwy7oi
         Ghxw==
X-Gm-Message-State: APuU4Z+S62YxRNvnUUypuRnJ07kAJKIcfvaGNwPFF0L7CSzC+CYu+Uyb
	Dwjt/zMUSSs+qAVyl9utCXXGaTZv+eBT4xB8JbHuwYhgX3O9ScqKuM3KLsdqYJ7HKqKMYBEvANY
	oV3OXDbFQ2XYbaKTiIymtU3UK9Gs8fYaiSGECoTauo48VkUCQ/aEfE/Ef9ckfHZbwP4h5
X-Gm-Gg: AZFdTZdGPcQuw2HMr3iNUQRez1RUCbZPSz1Xff2hQnr4sRNqKxUOor2LoD9e+qw2wPC
	6juQ4cRZKrnc/bZqcDOBlW6EjBC2ZgN3nb4sEv7NtJspls/wpWfgGyqBYpFmr79Yi4y5hWiKQB/
	ZTTxY7pB7gWELXJBpe43EKPIKLLpwHoMAEziEeBRzkhOapeMAkJr8v8QqbOqL9KEOZiW9+5v+/o
	Be5Orx51POaN0nBH4NDyUKwFwvIHjVcWnvzOBOb02gRFJEMfcYKJSOwccDriSJ8LMZNA5U0DT+b
	WJ0kfJIBut2RjQaRdRKP0c5buIPKuMI/HV/nf0osdGajUK++FRxmUGT69m/G1FB48qp4Y7r61mn
	e9wLHKkiH8XVbeHGz1LX1ivjqrtW9DggbdtyVp8Z7rP/LjLoWksWROeVHPSzQ8kE30oWmt/p4Qn
	njEYKzHfmB+0Fx/4w11srE0N6+92uJ5uN8X3tb
X-Received: by 2002:a05:620a:404b:b0:949:5c62:e774 with SMTP id af79cd13be357-94a827e2a6fmr2024820585a.24.1796727951804;
        Tue, 08 Dec 2026 03:05:51 -0800 (PST)
X-Received: by 2002:a05:620a:404b:b0:949:5c62:e774 with SMTP id af79cd13be357-94a827e2a6fmr2024816985a.24.1796727951175;
        Tue, 08 Dec 2026 03:05:51 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.05.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:05:50 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:26 +0800
Subject: [PATCH v10 02/31] drm/msm/dp: add support to send ACT packets for
 MST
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
Message-Id: <20261208-msm-dp-mst-v10-2-22c4606f51ac@oss.qualcomm.com>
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
        Abhinav Kumar <quic_abhinavk@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=7119;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=mn5Ha5FCRO1tqXNu2G5k4VeFMtN3zgN5HEGU8gqWcMs=;
 b=AGkV5hnvnAhNV32y7sYs6ptcxpNf0Gi6UGE5Js+3HqH7erAKuRqbuqNHkMylEVC0BjkzCDf5V
 dUfqiGRola2BW3PgVGNphu5+E6He5pMeEe23utQv7M3Twj0gO67rEwi
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNiBTYWx0ZWRfX9gpPfjswTYts
 Vj+vvvc+ZzBBhInQJUk/IeFrd49HffMxgoqiZTsSYBpGs1NJG17tu081+Mx5wZbO3UPKJ7NshcI
 3K39DSo5P2yRAtvI1f1gLjzxGayBeYfEj/k3yr+TpS3LraSfz9Uhgzq4LLw8NiHxYHe0exAsm+v
 pWZefXOriSL/Zg+Wj85QaaL1KKchjsDDV+kUlyhZts4rKa4/D98VonW5L7ZmEq8FJFqfFwwYqmC
 7W10no3QPR+hiY1kDHBHKK/+GGWEB+TeZEheH6cw6P5GkTY5WkWzgXOymLG87RX8KmHb8UwrUgD
 8qxQV7CCL5LFG0yHFc/LJFNUvq12wVW91ABT+p4Ta+m/ovqduLWQWyDJhnzR3eiq7F7KRAJyBfE
 B46zfebbTP5DgnGAP1oLDRr9ziEwq3OXw89IHTYbB/lOt2wYlF3qna4gDpnkTCnunEj7wpl7IO/
 uTv1y+8A9vTxy++cS8Q==
X-Authority-Analysis: v=2.4 cv=UePE26SN c=1 sm=1 tr=0 ts=6b17e490 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=F2S7ry5v5sxRTjZyeP4A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNiBTYWx0ZWRfXx5DDXBAMYqcb
 JgKWyszv1ME686gKMmnv69Pr+nkLN65dMSzzVYfdu8mvZpv8s2PNETTW5QF+JZ131TkS2xTYvch
 rgZ4b7Z6RgHtAffMU3twT6PE46UoV5o=
X-Proofpoint-ORIG-GUID: Yg76XjrRfjTMSuzT9Zqqf6s-gj0qFEL5
X-Proofpoint-GUID: Yg76XjrRfjTMSuzT9Zqqf6s-gj0qFEL5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 spamscore=0 malwarescore=0
 priorityscore=1501 phishscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080036

From: Abhinav Kumar <quic_abhinavk@quicinc.com>

Whenever virtual channel slot allocation changes, the DP
source must send the action control trigger sequence to notify
the sink about the same. This would be applicable during the
start and stop of the pixel stream. Add the infrastructure
to be able to send ACT packets for the DP controller when
operating in MST mode.

Add REG_DP_MST_ACT, the ACT trigger register used by this sequence.

Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c    | 50 +++++++++++++++++++++++++++++++++++--
 drivers/gpu/drm/msm/dp/dp_ctrl.h    |  5 +++-
 drivers/gpu/drm/msm/dp/dp_display.c |  3 ++-
 drivers/gpu/drm/msm/dp/dp_display.h |  1 +
 drivers/gpu/drm/msm/dp/dp_reg.h     |  1 +
 5 files changed, 56 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index 185d2dd55feb6..86b6e79913e3c 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -142,6 +142,7 @@ struct msm_dp_ctrl_private {
 	bool core_clks_on;
 	bool link_clks_on;
 	bool stream_clks_on[DP_STREAM_MAX];
+	bool mst_mode;
 };
 
 static inline u32 msm_dp_read_ahb(const struct msm_dp_ctrl_private *ctrl, u32 offset)
@@ -244,6 +245,37 @@ static int msm_dp_aux_link_configure(struct drm_dp_aux *aux,
 	return err;
 }
 
+int msm_dp_ctrl_mst_send_act(struct msm_dp_ctrl *msm_dp_ctrl,
+			     struct msm_dp_panel *panel)
+{
+	struct msm_dp_ctrl_private *ctrl;
+	const struct drm_display_mode *mode;
+	u32 frame_time_ms;
+
+	ctrl = container_of(msm_dp_ctrl, struct msm_dp_ctrl_private, msm_dp_ctrl);
+
+	if (!ctrl->mst_mode)
+		return 0;
+
+	mode = &panel->msm_dp_mode.drm_mode;
+	frame_time_ms = DIV_ROUND_UP_ULL((u64)mode->htotal * mode->vtotal,
+					 mode->clock) + 1;
+
+	msm_dp_write_link(ctrl, REG_DP_MST_ACT, 0x1);
+	/* make sure ACT signal is performed */
+	wmb();
+
+	msleep(frame_time_ms);
+
+	/* Hardware clears this bit after sending 4 ACT headers */
+	if (msm_dp_read_link(ctrl, REG_DP_MST_ACT)) {
+		drm_dbg_dp(ctrl->drm_dev, "MST ACT trigger complete failed\n");
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
 /*
  * NOTE: resetting DP controller will also clear any pending HPD related interrupts
  */
@@ -2623,7 +2655,8 @@ int msm_dp_ctrl_prepare_stream_on(struct msm_dp_ctrl *msm_dp_ctrl,
 	return ret;
 }
 
-int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *panel)
+int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *panel,
+			  bool mst_active)
 {
 	int ret = 0;
 	bool mainlink_ready = false;
@@ -2635,6 +2668,8 @@ int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *
 
 	ctrl = container_of(msm_dp_ctrl, struct msm_dp_ctrl_private, msm_dp_ctrl);
 
+	ctrl->mst_mode = mst_active;
+
 	pixel_rate = panel->msm_dp_mode.drm_mode.clock;
 
 	if (msm_dp_ctrl->wide_bus_en || panel->msm_dp_mode.out_fmt_is_yuv_420)
@@ -2666,15 +2701,23 @@ int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *
 
 	msm_dp_write_link(ctrl, REG_DP_STATE_CTRL, DP_STATE_CTRL_SEND_VIDEO);
 
+	ret = msm_dp_ctrl_mst_send_act(msm_dp_ctrl, panel);
+	if (ret)
+		goto err_pclk;
+
 	ret = msm_dp_ctrl_wait4video_ready(ctrl);
 	if (ret)
-		return ret;
+		goto err_pclk;
 
 	mainlink_ready = msm_dp_ctrl_mainlink_ready(ctrl);
 	drm_dbg_dp(ctrl->drm_dev,
 		"mainlink %s\n", mainlink_ready ? "READY" : "NOT READY");
 
 	return ret;
+
+err_pclk:
+	msm_dp_ctrl_off_pixel_clk(msm_dp_ctrl, panel->stream_id);
+	return ret;
 }
 
 void msm_dp_ctrl_reinit_phy(struct msm_dp_ctrl *msm_dp_ctrl)
@@ -2703,6 +2746,8 @@ void msm_dp_ctrl_off_link(struct msm_dp_ctrl *msm_dp_ctrl,
 
 	msm_dp_ctrl_reset(&ctrl->msm_dp_ctrl, panel);
 
+	ctrl->mst_mode = false;
+
 	msm_dp_ctrl_link_clk_disable(&ctrl->msm_dp_ctrl);
 
 	phy_power_off(phy);
@@ -2884,6 +2929,7 @@ struct msm_dp_ctrl *msm_dp_ctrl_get(struct device *dev, struct msm_dp_link *link
 	ctrl->link_base = link_base;
 	ctrl->mst2link_base = mst2link_base;
 	ctrl->mst3link_base = mst3link_base;
+	ctrl->mst_mode = false;
 
 	ret = msm_dp_ctrl_clk_init(&ctrl->msm_dp_ctrl);
 	if (ret) {
diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.h b/drivers/gpu/drm/msm/dp/dp_ctrl.h
index 80d9258501b49..41a69447001cd 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.h
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.h
@@ -18,7 +18,8 @@ struct phy;
 
 int msm_dp_ctrl_on_link(struct msm_dp_ctrl *msm_dp_ctrl,
 			struct msm_dp_panel *panel);
-int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *panel);
+int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *panel,
+			  bool mst_active);
 int msm_dp_ctrl_prepare_stream_on(struct msm_dp_ctrl *msm_dp_ctrl,
 				  struct msm_dp_panel *panel,
 				  bool force_link_train);
@@ -59,4 +60,6 @@ void msm_dp_ctrl_disable_irq(struct msm_dp_ctrl *msm_dp_ctrl);
 void msm_dp_ctrl_reinit_phy(struct msm_dp_ctrl *msm_dp_ctrl);
 bool msm_dp_ctrl_stream_clks_on(struct msm_dp_ctrl *dp_ctrl,
 				enum msm_dp_stream_id stream_id);
+int msm_dp_ctrl_mst_send_act(struct msm_dp_ctrl *msm_dp_ctrl,
+			     struct msm_dp_panel *panel);
 #endif /* _DP_CTRL_H_ */
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index ce96e69049d23..15fdd4180af49 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -679,7 +679,7 @@ static int msm_dp_display_enable(struct msm_dp_display_private *dp,
 		return 0;
 	}
 
-	rc = msm_dp_ctrl_on_stream(dp->ctrl, msm_dp_panel);
+	rc = msm_dp_ctrl_on_stream(dp->ctrl, msm_dp_panel, msm_dp_display->mst_active);
 	if (!rc)
 		msm_dp_display->power_on = true;
 
@@ -1525,6 +1525,7 @@ void msm_dp_display_atomic_disable(struct msm_dp *dp)
 		return;
 
 	msm_dp_ctrl_push_idle(msm_dp_display->ctrl);
+	msm_dp_ctrl_mst_send_act(msm_dp_display->ctrl, msm_dp_display->panel);
 }
 
 static void msm_dp_display_unprepare(struct msm_dp_display_private *dp)
diff --git a/drivers/gpu/drm/msm/dp/dp_display.h b/drivers/gpu/drm/msm/dp/dp_display.h
index 83117e7619f31..472429d092009 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.h
+++ b/drivers/gpu/drm/msm/dp/dp_display.h
@@ -19,6 +19,7 @@ struct msm_dp {
 	struct drm_bridge *bridge;
 	bool audio_enabled;
 	bool power_on;
+	bool mst_active;
 	unsigned int connector_type;
 	bool is_edp;
 
diff --git a/drivers/gpu/drm/msm/dp/dp_reg.h b/drivers/gpu/drm/msm/dp/dp_reg.h
index 265da58e064cc..9263e61c794c8 100644
--- a/drivers/gpu/drm/msm/dp/dp_reg.h
+++ b/drivers/gpu/drm/msm/dp/dp_reg.h
@@ -330,6 +330,7 @@
 #define MMSS_DP1_SDP_CFG3			(0x000004e8)
 #define REG_DP_DP0_RG				(0x000004f8)
 #define REG_DP_DP1_RG				(0x000004fc)
+#define REG_DP_MST_ACT				(0x00000500)
 
 #define MMSS_DP_BIST_ENABLE			(0x00000000)
 #define DP_BIST_ENABLE_DPBIST_EN		(0x00000001)

-- 
2.43.0

