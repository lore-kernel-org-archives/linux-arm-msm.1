Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728034;
	b=k5hIZazAUkmpfBavhuw0XGVhAaogy1Sqt1WLd3EiLBbUv8IOGh4HMXsRz4DEgX0/4Xme
	 aCLELAKzBuYyH8h3I7iU6iuoQXPAjYPQDKec0AT6Igi1cAVK53WMj4YNasvhYVsK6wWN2
	 9h7zAdYonXFE1WF9cFsSAfpxHJ+rtXnwB1KW8J+m8x6CpTcueHY1jaeV0u2IR+rZsAj2M
	 0Rm0hyHRfMIm39mlh91tVrtH8tFGcfnALe44rFqN+B2RVynIpcTAjsV0Wd9UJTXNHO/P8
	 PaRsZWAw5+GzoaEMIvWVNndhJ4jCpeVKXMbhS5OLTutk6pdwo3goRdg4bGSCrhpsAZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728034;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hzoC0OkWSjWZAOuIoB45jYNq8eGxit3xDVLk3GTMFao=;
	b=zAr3+Os9r266XUeGguOp5P4SDtDMn65KEkKaoxm6n8ytxsDLTbSWuaYEembeQvKYNrCA
	 /B7B9mj6e83gGZSKnVUbuqn/3EkrciPFIsAz3uhqdjAhjg31KCU+WQuqgT14S8ZXWUh/P
	 xceppWZqTVleUEDqf4K/twd+9uAlfr1LkqWlJa/o9ynT9LfI7EYBe2/gd6+OrtwfK5pxo
	 XnrxSH43jU8zME6mqRPirYeF40MIKEFlhrRUWlNzV9Lotg3ufd70znV9yvels/UW4FcZf
	 QZRhDDqN0byg55LTDfHPT5qb7gK2UM0Iqj0P3dUTchybcfTe8wpUcBIYnw4ZTQkT7SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="F/mgfSzp";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GEpJ9KZK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D02D7606A32D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 11:07:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D02D7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F/mgfSzp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GEpJ9KZK
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B87p2452449538
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 11:07:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hzoC0OkWSjWZAOuIoB45jYNq8eGxit3xDVLk3GTMFao=; b=F/mgfSzpKKmbkuLu
	aRNVoD7Fo1UKKpfhNQsJNeO2feTh0776YGID6LFtxndgzarTpl4TjZ/D39wdFoKa
	9F1KrichgWHOjluR9N9N/2SjbSK59rDNMxQtb1YYEd+7i7jbDzY1FUuMWLFBFLSR
	U09MxAoRQKlunBF+2lib0EnhSoOzsnMX0EuMl6H+cB8VC1sqbjhlUhFOknRZNpd+
	RTSMlYe7Xal/jZvIJ4kf8vVSanvGolN0MEY7CTzuW9N1DRDKblTlAFoS8rD7X4so
	VI2S1i1i397e6NIprVFGZ8oU1GHFI8NUqQ6BkN3dR6RJfkUm2sC1lpAC0YSpSxUC
	ESR0+g==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedv68q0c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:07:13 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a75bc3bf3so663905885a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:07:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728032; x=1797332832; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hzoC0OkWSjWZAOuIoB45jYNq8eGxit3xDVLk3GTMFao=;
        b=GEpJ9KZKBnhXKqIg/ep35ak+j4O0WK7I7tYXvimozOlsWzldXUEYBRGeCnK+gOZf9x
         oTaww5SI5OQniNI/ywX2qpcnGzohr08OltC+V63YlQ75X168foXzoIPa0cjoTNpXMx++
         b0mzPpWHYCndifjRbTI1AeRzWKttABZxSX+PBVqRgQhzPaWRA35UinRFJ9O4xUDjcs6f
         lbq7xZSMeKcEuOizzxxyF9EPje8XabPkQ1MwY8phJRkcvQK3JOw3kA1qHbix1RUqvbXs
         ILQqHZ3hH5JbToY3cjLBpPSPhX51RGu1vligXfOWfmhyfbGUZoI6dmaF88j2II3E4H2d
         vBWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728032; x=1797332832;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hzoC0OkWSjWZAOuIoB45jYNq8eGxit3xDVLk3GTMFao=;
        b=IwyOIEX2c4EaLcfuh+8eTlPEutVn5UIhRs7g7tvu/HOkjPd7NswVmfhZvPwCe3jALj
         d9Yt4HyUlRyfwobH+NKNXPT5569UGZhLsCAtvuK13Z2krwSusso8qx8gHiSk+dc7VOb8
         PRhlcBWI/uUkNORNBzWlUfA2nu7EBMv7AfixYpdb/hCSk5pdy0JyPRcs3s/T/i4mJixU
         xkva6YpX2J3Yhafd0n/4wtj1mE1W5Wq85FShLRSLHowH1shZJUXXrb2SvJX+dLvDsKD4
         TxEHdos3Dq5sd2Hi1k11V036I7gNelWXsAZw3g188WML1ESzGo4r53e9/7/+1q39obsY
         ZgiA==
X-Gm-Message-State: APuU4Z99+zjG2JE3rBnEG76hqmpbLslDtnLYybDAZ/6kEOeEtMkXWzQc
	aCuY1pgwa79MRPcL3hF2TUyrxVA6CT78u5etO2G/YiZmaAbNK8oIO+sSJElfwdrL1kZhpSzE5Br
	ac3gqiNervc99pNTjaN+SMDDKBboI68kv20hVQA14GV92/U+vhDS1auBkBb+lI3Q2tY0r
X-Gm-Gg: AZFdTZfX3EgHAv/q5zOJxnsqT0oWWuyYhW+upIc9+CQCNHejneMDgeCcm73rww7oBdU
	qb6ymuezE1zmSttKbo99N2XvbeO+boOJnyXAiigeecULs4PPnBKfr/esoIV2qYKqPKjfpMAzBg7
	ezY6dfXJ+0eB9DNsJ1Bx81i+vz8szDEtPLiiRTXn6tk7MkbWk7yeU7lV00usgzMSaRuWN3h3fXJ
	y4VYqbjb5nlVeCN9OWLkwe1a9cGBq7gsvWqMJRkRlB4r2dN85fXBZMtiC+yDQCcK0bjuW43qDN1
	0ElKcn9wgCc6ctEhul37fhDDLBZTrEYNFP5THmSdyAZYqjHmiaTWGLUaX2BpCzhUWd2JW/D3N1v
	z3Ybw5IgJs8OLwodR/HB9RujUYazL8hUovXH/la3Q9SQ+GXARUI3qA8BOBh1fmucpH7DIY/DuVN
	5A3VMZ/JYR9IDk3OiO4Inyc9M8LZYz4T4f1MmX
X-Received: by 2002:a05:620a:46a9:b0:949:7b7e:c101 with SMTP id af79cd13be357-94a82692c6emr1927953285a.6.1796728032040;
        Tue, 08 Dec 2026 03:07:12 -0800 (PST)
X-Received: by 2002:a05:620a:46a9:b0:949:7b7e:c101 with SMTP id af79cd13be357-94a82692c6emr1927948385a.6.1796728031396;
        Tue, 08 Dec 2026 03:07:11 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.07.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:07:11 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:41 +0800
Subject: [PATCH v10 17/31] drm/msm/dp: move link capabilities to dp_link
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
Message-Id: <20261208-msm-dp-mst-v10-17-22c4606f51ac@oss.qualcomm.com>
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
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=8871;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=L9CiFa31pEHM6yTao7ePBF6l8zDYsTQvvZ8BMD5trn4=;
 b=YSS4j76GGac4whIO+h4hEuezjr94YrU5/mXXKrGwoFPl5KfHBYBSnOLvGR3yiZz26/VY7urNO
 wbprnSPW1flD2HjLXHMI84ichymgf8W8oaEPOZUwtwHSDOFuQ8kyxvt
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-ORIG-GUID: Kg1HSfbikV2pSdIeaGyP59TQZAwzwqtD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX14uSJbA1/UG5
 oZwC+fge3/+1X5A7XitSZu9QmL84zpXXfcXz0f7x1Lzw97GKsM0BC4BKvzVFCoN8BoF5FLvFsEi
 RTSfTfdr2OFjafTSYrEWGqs7IFnZcjU=
X-Authority-Analysis: v=2.4 cv=afP0Dhot c=1 sm=1 tr=0 ts=6b17e4e1 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=_PXc0LwuVPefzUNtRYsA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX8XPUCYKu3X8F
 X7SEwESCsLaSTPwiz7jRfC9uygSDNJQ6xX9L65sfRlNP/Pe5x8kTzHrUfKmIyZthkwBd5ltX5eU
 srhSwVKOXT/OjY17Hx3qYhsBRJUFKDSeWdefhX//N3MITFF9QuqtLqswYsQvnSWsGBDPevZkuga
 c6dvRp0AFIQkv5+gTz0YjpDtgsMsKTtlAn8SObkS6q4OS7UC0v0H/Ip1H3OoqTbeWLUQCeqQJxz
 56rkV9pwnyDtjO7H2Msoa5rOiDv+RWs87t85ZpVJNkseDE6psAgOKfyEON9+ZXLt2FLToSoJ5SJ
 +9ZXMp8dzEAE5Oavpedko8OA9QEkLcIeGbHLF5XuGVbxXuiXQKV4d5V/1uFjCS/njUOZ+3a6CFf
 5CDZeuRe73gkmJ6syA6ZJH2+05Ew07ZpHgMfxpuknxMrgOwTV7Jn683G1BQYliG1jJzWnm+FXKS
 NgbcXDQ1QzZ5JYJZr7w==
X-Proofpoint-GUID: Kg1HSfbikV2pSdIeaGyP59TQZAwzwqtD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 suspectscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 clxscore=1015 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080037

Link rate, lane count and VSC SDP support describe capabilities of
the physical DP link rather than an individual panel.

While SST has only one panel per link, MST creates multiple stream
panels sharing the same upstream link. Keeping link capabilities in
struct msm_dp_panel would require each stream panel to maintain a copy
of the same link state, mixing shared link capabilities with per-panel
state.

Move the capabilities to struct msm_dp_link so that SST and MST use
the same link state. Rename link_info to link_caps to distinguish the
link capabilities from link_params used during link training.

Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c    |  6 +++---
 drivers/gpu/drm/msm/dp/dp_debug.c   |  6 +++---
 drivers/gpu/drm/msm/dp/dp_display.c |  8 ++++----
 drivers/gpu/drm/msm/dp/dp_link.h    |  2 ++
 drivers/gpu/drm/msm/dp/dp_panel.c   | 22 ++++++++++++----------
 drivers/gpu/drm/msm/dp/dp_panel.h   |  2 --
 6 files changed, 24 insertions(+), 22 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index 969ed095adc11..e301e54e86c46 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -1749,7 +1749,7 @@ static int msm_dp_ctrl_link_lane_down_shift(struct msm_dp_ctrl_private *ctrl,
 		return -1;
 
 	ctrl->link->link_params.num_lanes /= 2;
-	ctrl->link->link_params.rate = panel->link_info.rate;
+	ctrl->link->link_params.rate = ctrl->link->link_caps.rate;
 
 	ctrl->link->phy_params.p_level = 0;
 	ctrl->link->phy_params.v_level = 0;
@@ -2553,7 +2553,7 @@ int msm_dp_ctrl_on_link(struct msm_dp_ctrl *msm_dp_ctrl,
 
 	ctrl = container_of(msm_dp_ctrl, struct msm_dp_ctrl_private, msm_dp_ctrl);
 
-	rate = panel->link_info.rate;
+	rate = ctrl->link->link_caps.rate;
 	pixel_rate = panel->msm_dp_mode.drm_mode.clock;
 
 	msm_dp_ctrl_core_clk_enable(&ctrl->msm_dp_ctrl);
@@ -2566,7 +2566,7 @@ int msm_dp_ctrl_on_link(struct msm_dp_ctrl *msm_dp_ctrl,
 	} else {
 		ctrl->link->link_params.rate = rate;
 		ctrl->link->link_params.num_lanes =
-			panel->link_info.num_lanes;
+			ctrl->link->link_caps.num_lanes;
 		if (panel->msm_dp_mode.out_fmt_is_yuv_420)
 			pixel_rate >>= 1;
 	}
diff --git a/drivers/gpu/drm/msm/dp/dp_debug.c b/drivers/gpu/drm/msm/dp/dp_debug.c
index fe164270e7892..b52734f2794c1 100644
--- a/drivers/gpu/drm/msm/dp/dp_debug.c
+++ b/drivers/gpu/drm/msm/dp/dp_debug.c
@@ -38,11 +38,11 @@ static int msm_dp_debug_show(struct seq_file *seq, void *p)
 
 	seq_printf(seq, "\tname = %s\n", DEBUG_NAME);
 	seq_printf(seq, "\tdrm_dp_link\n\t\trate = %u\n",
-			debug->panel->link_info.rate);
+			debug->link->link_caps.rate);
 	seq_printf(seq, "\t\tnum_lanes = %u\n",
-			debug->panel->link_info.num_lanes);
+			debug->link->link_caps.num_lanes);
 	seq_printf(seq, "\t\tcapabilities = %lu\n",
-			debug->panel->link_info.capabilities);
+			debug->link->link_caps.capabilities);
 	seq_printf(seq, "\tdp_panel_info:\n\t\tactive = %dx%d\n",
 			drm_mode->hdisplay,
 			drm_mode->vdisplay);
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 7a80695f60f31..74a2c5e48d366 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -315,7 +315,7 @@ static int msm_dp_display_process_hpd_high(struct msm_dp_display_private *dp)
 	 * set sink to normal operation mode -- D0
 	 * before dpcd read
 	 */
-	msm_dp_link_psm_config(dp->link, &dp->panel->link_info, false);
+	msm_dp_link_psm_config(dp->link, &dp->link->link_caps, false);
 
 	msm_dp_link_reset_phy_params_vx_px(dp->link);
 
@@ -814,7 +814,7 @@ enum drm_mode_status msm_dp_display_mode_valid(struct msm_dp *dp,
 	}
 
 	msm_dp_display = container_of(dp, struct msm_dp_display_private, msm_dp_display);
-	link_info = &msm_dp_display->panel->link_info;
+	link_info = &msm_dp_display->link->link_caps;
 
 	is_yuv_420 = drm_mode_is_420_only(info, mode);
 
@@ -822,7 +822,7 @@ enum drm_mode_status msm_dp_display_mode_valid(struct msm_dp *dp,
 	 * YUV 420 is carried over DP by signalling the colorimetry through a
 	 * VSC SDP, so a 420-only mode cannot be driven without VSC SDP support.
 	 */
-	if (is_yuv_420 && !msm_dp_display->panel->vsc_sdp_supported)
+	if (is_yuv_420 && !msm_dp_display->link->vsc_sdp_supported)
 		return MODE_NO_420;
 
 	link_pclk_khz = is_yuv_420 ? mode_pclk_khz / 2 : mode_pclk_khz;
@@ -1654,7 +1654,7 @@ void msm_dp_display_unprepare(struct msm_dp *msm_dp_display)
 
 	/* dongle is still connected but sinks are disconnected */
 	if (dp->link->sink_count == 0)
-		msm_dp_link_psm_config(dp->link, &dp->panel->link_info, true);
+		msm_dp_link_psm_config(dp->link, &dp->link->link_caps, true);
 
 	msm_dp_ctrl_off_link(dp->ctrl, dp->panel);
 
diff --git a/drivers/gpu/drm/msm/dp/dp_link.h b/drivers/gpu/drm/msm/dp/dp_link.h
index 76125e9c07e9c..80116d5c58be1 100644
--- a/drivers/gpu/drm/msm/dp/dp_link.h
+++ b/drivers/gpu/drm/msm/dp/dp_link.h
@@ -75,7 +75,9 @@ struct msm_dp_link {
 	struct msm_dp_link_test_video test_video;
 	struct msm_dp_link_test_audio test_audio;
 	struct msm_dp_link_phy_params phy_params;
+	struct msm_dp_link_info link_caps;
 	struct msm_dp_link_info link_params;
+	bool vsc_sdp_supported;
 
 	u32 lane_map[DP_MAX_NUM_DP_LANES];
 	u32 max_dp_lanes;
diff --git a/drivers/gpu/drm/msm/dp/dp_panel.c b/drivers/gpu/drm/msm/dp/dp_panel.c
index 8592166573e12..260deb56a3ea1 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.c
+++ b/drivers/gpu/drm/msm/dp/dp_panel.c
@@ -193,13 +193,14 @@ static int msm_dp_panel_read_dpcd(struct msm_dp_panel *msm_dp_panel)
 	if (rc)
 		return rc;
 
-	msm_dp_panel->vsc_sdp_supported = drm_dp_vsc_sdp_supported(panel->aux, dpcd);
-	link_info = &msm_dp_panel->link_info;
+	link = panel->link;
+	link->vsc_sdp_supported = drm_dp_vsc_sdp_supported(panel->aux, dpcd);
+	link_info = &link->link_caps;
+	memset(link_info, 0, sizeof(*link_info));
 	link_info->revision = dpcd[DP_DPCD_REV];
 	major = (link_info->revision >> 4) & 0x0f;
 	minor = link_info->revision & 0x0f;
 
-	link = panel->link;
 	drm_dbg_dp(panel->drm_dev, "max_lanes=%d max_link_rate=%d\n",
 		   link->max_dp_lanes, link->max_dp_link_rate);
 
@@ -308,13 +309,15 @@ static int msm_dp_panel_read_dpcd(struct msm_dp_panel *msm_dp_panel)
 static u32 msm_dp_panel_get_supported_bpp(struct msm_dp_panel *msm_dp_panel,
 		u32 mode_edid_bpp, u32 mode_pclk_khz)
 {
+	struct msm_dp_panel_private *panel =
+		container_of(msm_dp_panel, struct msm_dp_panel_private, msm_dp_panel);
 	const struct msm_dp_link_info *link_info;
 	const u32 max_supported_bpp = 30, min_supported_bpp = 18;
 	u32 bpp, data_rate_khz;
 
 	bpp = min(mode_edid_bpp, max_supported_bpp);
 
-	link_info = &msm_dp_panel->link_info;
+	link_info = &panel->link->link_caps;
 	data_rate_khz = link_info->num_lanes * link_info->rate * 8;
 
 	do {
@@ -346,12 +349,12 @@ int msm_dp_panel_read_link_caps(struct msm_dp_panel *msm_dp_panel,
 		return rc;
 	}
 
-	bw_code = drm_dp_link_rate_to_bw_code(msm_dp_panel->link_info.rate);
+	bw_code = drm_dp_link_rate_to_bw_code(panel->link->link_caps.rate);
 	if (!is_link_rate_valid(bw_code) ||
-			!is_lane_count_valid(msm_dp_panel->link_info.num_lanes) ||
+			!is_lane_count_valid(panel->link->link_caps.num_lanes) ||
 			(bw_code > msm_dp_panel->max_bw_code)) {
-		DRM_ERROR("Illegal link rate=%d lane=%d\n", msm_dp_panel->link_info.rate,
-				msm_dp_panel->link_info.num_lanes);
+		DRM_ERROR("Illegal link rate=%d lane=%d\n", panel->link->link_caps.rate,
+				panel->link->link_caps.num_lanes);
 		return -EINVAL;
 	}
 
@@ -770,7 +773,7 @@ int msm_dp_panel_init_panel_info(struct msm_dp_panel *msm_dp_panel,
 		!!(adjusted_mode->flags & DRM_MODE_FLAG_NHSYNC);
 	msm_dp_panel->msm_dp_mode.out_fmt_is_yuv_420 =
 		drm_mode_is_420_only(&msm_dp_panel->connector->display_info, adjusted_mode) &&
-		msm_dp_panel->vsc_sdp_supported;
+		panel->link->vsc_sdp_supported;
 
 	drm_mode = &msm_dp_panel->msm_dp_mode.drm_mode;
 
@@ -837,4 +840,3 @@ struct msm_dp_panel *msm_dp_panel_get(struct device *dev, struct drm_dp_aux *aux
 
 	return msm_dp_panel;
 }
-
diff --git a/drivers/gpu/drm/msm/dp/dp_panel.h b/drivers/gpu/drm/msm/dp/dp_panel.h
index 9f34cc9010d38..7cb9eaeb34c7f 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.h
+++ b/drivers/gpu/drm/msm/dp/dp_panel.h
@@ -47,12 +47,10 @@ struct msm_dp_panel {
 	u8 dpcd[DP_RECEIVER_CAP_SIZE];
 	u8 downstream_ports[DP_MAX_DOWNSTREAM_PORTS];
 
-	struct msm_dp_link_info link_info;
 	struct drm_connector *connector;
 	struct msm_dp_display_mode msm_dp_mode;
 	struct msm_dp_panel_psr psr_cap;
 	bool video_test;
-	bool vsc_sdp_supported;
 	u32 hw_revision;
 
 	enum msm_dp_stream_id stream_id;

-- 
2.43.0

