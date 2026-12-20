Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773968;
	b=tcglbSaU0CX0Wjw2jfgMuAQzauu+lHdYKZYzo/zxDX5OEu1zx7NpDasuIBQwNPu5PvSl
	 jPpBUtI/5JkOw3/xeuop2JaGlPReFj1qtya3H1qBDwVWfpDGMt6zeiUNeptW1LBuQt5Pj
	 w8FJhvJm5srKpFbWe3JmUzCWGVLAhjnvM7VWYbvorOUB5D8O2Mzlij1rhotLep2mjtD6W
	 sCS+ShdLouoJnd0po5LAYsORsdOVyKLsEcKxYanH/rHXFyjpwa5LJ2m8yCVY1TE2NUc+S
	 TfLUbK9oRtSVkx8eE372qMHnivja+SRjlNzARPhO/eJ/vCUFCPluvl1kiP5hUJyOQpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773968;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MDFiSyzrhfq5ERXEiG808hzil8kvZA/8yP4ZbhJBi7w=;
	b=hx+uerEkt/bh9wgMmzvmWhU2UZKs/IYp19FKqvGSuDixEWTrqbyjNl9l/ncxlK4OI+1V
	 +DFpczCAf5Me+K/Kz32KZ/KHFcxhtw5Tz/rXXHiO5Jcn0nATKWnAjBWQSVaLBLNWnvWrq
	 liABR4ep+s2UJso01TCtS+D3pt53gtJKWCMH98HJOeExKjRRDKIqub5FXdxN6EdtenJrK
	 AWN8exLOdTY/anNVYoxBmGBYtmzjeqfcmueZPxWP2CsTmnR2nf9rmmhI3aVC/Ay2xWx0h
	 5TjTv6K5mNoTPL2b1L9NIgQYbISQDBLXQqMp39c1LqrYudK6wqLRqOjLqBAKQbGAxRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WqqG9+Hr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CH14tye1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36A64606A31A
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 13:39:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36A64606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WqqG9+Hr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CH14tye1
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9pO3I4180960
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 13:39:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MDFiSyzrhfq5ERXEiG808hzil8kvZA/8yP4ZbhJBi7w=; b=WqqG9+HrUHaEg3G6
	EnslvmJc1HyvnmpzjSL8vbbT4BLUwdLoQFXR1owsZedpChxBrRJx6B1ieznzcmfh
	039AZaKzMo4oqgdFzUIMNdgGuDBjrFO7lb+M5C5I5xrf0MJ83CIFhJzZiZMF7t6g
	mJxMI2iC4J8eUXeXW17EpTYfeYpiKc0NV3eJ5BhVV6CSirHnho9k1q6YCWODqjjI
	TcRZmYx+KodiOp4XrqaOeXOh6aQFvM6edD5XrACEGBGpPL7rlNGndeOAHIBvldFR
	tbNPdkfEDAu8YB6Fwmaq8mtWmdm0Mf3XdIJXh9Wzv8YN1DwzE5u1VerPTboZOScF
	FCcUkw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6k9hm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 13:39:27 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b9abe6f07fso967259a91.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 05:39:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797773966; x=1798378766; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MDFiSyzrhfq5ERXEiG808hzil8kvZA/8yP4ZbhJBi7w=;
        b=CH14tye1L9Hii5zZVVkjYnGZgqkvU2Mi05ykjVc4PGjVU7U/FDy+meUWnP6Ao++KSC
         fj4d5VpWfZabLCWtNZkw9Qw28Wx7iIWf6z/aC+wkv+UQdhFVqYYZ15PWKq1te57CKIMf
         bi/ezVtX8+bOEVB9+OaOf2nBr46vQYbzuPpnxRJ/gJ4huLGJxA9Fsg4sEnoU7LRwOZyL
         tPBcWjk9asF3cAVEGf2ahNNqXoaXbZIuXOe9U2NRNN9XwD8isUPTiD9MGt1tLB24qktg
         JfmwjmAiAZZauei47AwaiopIkd8Eznfl4wCgk51AQRUlPhT7gsd1+xxkp5FdXny0Ldq6
         2HcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797773966; x=1798378766;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MDFiSyzrhfq5ERXEiG808hzil8kvZA/8yP4ZbhJBi7w=;
        b=pD9KSVfeYThYtNJmlRxg2YqPLhF8zntcMhEeCriywCEfYurKpfs5oofB3taJ+f7yzG
         klOdboEuiJhBJblgKjvRBSPQcnsaNQKlGeLGEF6sAGNPBmweCbvH/TMPb2dXMKm+FLw/
         0j42xahp99IKIOTKQEg24Co7mFo6gGKXgk7AL8QpJxQxhQ0fakiJUzSzFVQzMpzSQO2m
         3c78vBWnqWuUkIQ0okGO8t1wNgaXI88H1+UMXuyZWu16bveMpCRt8Ybz4V2I1sxQXfym
         LTCTya+TIWzPC78hPtE5n/+Hq6MjXifHe1rX0r0966N/5Oe3hF4m7YaTomJKvox6XfmY
         B6lQ==
X-Forwarded-Encrypted: i=1; AL+hErGCtLciTJZk68qWInbX0YnlhEW8axtEcs4+j3TorKUHHEfPFsgB4KAsFzeF/2FkSZHSKblDB9SqzBsmqwgg@vger.kernel.org
X-Gm-Message-State: AB4q+uEmeaDgCKd6Iq9dTHpm46RImp9VPZUnP/Ow/4mZ5AouNN1ZzFrN
	UckEj1j8LATZYhwAVtYu++V2tvvMzO9jwWbMRzJ9ytLjSwrpg3b+Kl2pcaCAHP8T7SPXLRf/P+C
	hiMVBjK5J3Sa4nlg66uqOEQwjQk+NSXyIY5iOS+s6oSJ0+wDrVRGcMNgMpYfaWJOWclWs
X-Gm-Gg: AZFdTZcAOjqEAn+93ZF5g0GKh/a4s+64f43pjp6PS1XwN5ogom/ZBqM9opCaia5UdQO
	rvvzv/ovrdSdK5TJmnVW9tiJBkRxTlcU4HOc+3a67XFJL7EYRME8BHH/XG2d2jOCfNe9rseNQ/k
	o941yAxk9GFVaMZ/ZdrnDmBjoIKfeX9KEGPuJXuegqcgoUCK4Kn5weuJj9Cdc6imLXldpqlInsp
	VvNT0ycl1cQ4xSCPhKn++NpWdrV5EXinH5I/ysZ5zEOs+lXVupUIZ8Nw2F8aH1Y9LU5BzNkWYqi
	vTLvke83wz4+lBOsW/vcD7MDMmmfzA3XqvVa/1k38laWqeMLhzWMf9WTs6UiYpZkLMA2b7XvqMd
	tPpdRKugMRjEY2xtTTzp8VBR+YEYgbxpEIiLM+hUUEOvrr/KnGGMyeKt/0y4N24o1Tk3JD7Fqff
	txYvH/wK1aQOToV4todjd/
X-Received: by 2002:a17:90b:2885:b0:3b9:609e:f957 with SMTP id 98e67ed59e1d1-3b9b3d6fd38mr3238313a91.64.1797773966140;
        Sun, 20 Dec 2026 05:39:26 -0800 (PST)
X-Received: by 2002:a17:90b:2885:b0:3b9:609e:f957 with SMTP id 98e67ed59e1d1-3b9b3d6fd38mr3238285a91.64.1797773965360;
        Sun, 20 Dec 2026 05:39:25 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm2508152a91.8.2026.12.20.05.39.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:39:25 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 19:08:23 +0530
Subject: [PATCH v2 12/15] drm/msm/dpu: flush DP DSC peripherals at each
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
Message-Id: <20261220-dp-dsc-v2-mst-v10-v2-12-2b43ad5759f6@oss.qualcomm.com>
References: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
In-Reply-To: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797773899; l=2476;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=YwagetYRE/O5E3eOvr5mnrCoAKx1519xQrUXC24XN44=;
 b=HIDLh/sXhSHWcP1NgvYQUNYwtjTYmb+tinRkn1gVPsB3HzRxM8u9tIXgIu1/2QlmAv+kmLx6M
 qOaGY/adfYwDwUaWW+EMakDP6n6xcMRYxi00QuHqa5/DynSk0NjppQ6
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX2wXar8ha1zKw
 RbpG2bmfRYmiQlJpOGf2Q3hj36W4kT+ToTR9OtMJ3PiDmH3brlQZffzcpd/I68P0sLNMXM1z/5y
 aGnAOfVw6llioao4xLeP13zygWjaVvOiuXqDehU4+DfKf8nykQf4Hx2id0rKZfX7mC14jDrTWoV
 hReOrLoHPaiskN3k0S6iN3Q6WEZ/awEXwFb7bLkSAS4Dp+l7srdgedc06BOaRxGOsk5zD1KDrjD
 nPrAw3zznOUIrew9Um1XUlqu3J21o/R3X69F+oie+9r5884+Aptr1c+5J8ugmg+uHdIJY3Y+F8H
 ugeB6Gst3nNL3vshbMKpO/cDBiPRP5ksgomr/J6b2gbgEympLj5z6t8jneZ4KR/Lrk9EFk+iujB
 T44DI6fd8sVCgJC4Hhrf1yLf67ynlILdQLGXKnjhUzCQ173gVhBSiSwDcaIjJZGbLtTyY6UPsb2
 VFbzLU8gU6RzrKIHDhA==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b27da8f cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=BOiWjFaveL4j9mBvZPIA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: Ih7ibRih88dWi6cRnfny_NFCOWxlUzfO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX7pESMSspxBpk
 hfyWDYzdsVm+cFGjGSmy9U+cctnR0uXCSwpCejSWAXQbY0CjfmB+m8H6hW9HRtTSQq4M2LbU1sw
 W6cBH1Vwy/Ce57ReakTzXPnkiXt/V7s=
X-Proofpoint-ORIG-GUID: Ih7ibRih88dWi6cRnfny_NFCOWxlUzfO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200040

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
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
index 0d1f9a982cba..62b061f6379b 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
@@ -14,6 +14,7 @@
 
 #include <drm/drm_atomic.h>
 #include <drm/drm_crtc.h>
+#include <drm/drm_edid.h>
 #include <drm/drm_file.h>
 #include <drm/drm_probe_helper.h>
 #include <drm/drm_framebuffer.h>
@@ -272,6 +273,19 @@ bool dpu_encoder_needs_periph_flush(struct dpu_encoder_phys *phys_enc)
 	       msm_dp_needs_periph_flush(priv->kms->dp[disp_info->h_tile_instance[0]], mode);
 }
 
+static bool dpu_encoder_needs_commit_periph_flush(struct dpu_encoder_phys *phys_enc)
+{
+	struct dpu_encoder_virt *dpu_enc = to_dpu_encoder_virt(phys_enc->parent);
+
+	if (!phys_enc->hw_intf || phys_enc->hw_intf->cap->type != INTF_DP)
+		return false;
+
+	return dpu_enc->dsc ||
+		(dpu_enc->connector &&
+		 drm_mode_is_420_only(&dpu_enc->connector->display_info,
+				      &phys_enc->cached_mode));
+}
+
 /**
  * dpu_encoder_is_widebus_enabled - return bool value if widebus is enabled
  * @drm_enc:    Pointer to previously created drm encoder structure
@@ -1688,6 +1702,10 @@ static void _dpu_encoder_trigger_flush(struct drm_encoder *drm_enc,
 		return;
 	}
 
+	/* DP PPS and SDP updates need a peripheral flush on each commit. */
+	if (ctl->ops.update_pending_flush_periph &&
+	    dpu_encoder_needs_commit_periph_flush(phys))
+		ctl->ops.update_pending_flush_periph(ctl, phys->hw_intf->idx);
 
 	if (extra_flush_bits && ctl->ops.update_pending_flush)
 		ctl->ops.update_pending_flush(ctl, extra_flush_bits);

-- 
2.34.1

