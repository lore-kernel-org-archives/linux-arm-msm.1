Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796255240;
	b=ABacY6uuK0LHnDfvC6BYBzFEQnN+LsZckDrawEAklcu6iPnTsdDU35MgYP2iU6YcQwuk
	 Wg5skpje1YIQR23cyh/QYBhu6If7no7t0NiyuU5IyRuJuV5QnZQ4/9bj/qMPsMPp08DpY
	 DoakgYGEhfV0o3N6a/0ooTZ2y8tqT8ky+R+lN/+jQ4me5V2anmewq1V5p+L/H48r1j4TR
	 oz0AmKjKCTX5JaDZow3sYK4HeW2bLASOVl7sNV9rP/dGj590ZnSWirm/1DFdY6hucNsCj
	 n17Lttfsm75eUpdyQWg4sAHvTq19mDYSELqDfu+poc5S3WNJiHaaF3oGPBlYZFElH6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x+JNYl2MyYwi9YOkOrj7UY44JeEBIzq7mlRKKrMf3lw=;
	b=OgLCy1O/eSKeXxngU24PvvWVhJLQTEBxqJMQDj1eIwzJvlxt/1BBR5VvNO7RXK46yT/P
	 2/oJvfcads4mFX9notzjRy0I3L4yanp01gH5yH8/0/P73kU1cmrtznPFYCHIER1YI1se5
	 B2skqEc54sGpu1UcJVM6WoamDHtv+OkFZEPgUFFgwGQ0WEuenrVhBT/SfCo+7UsUlg9vD
	 F1+0w5YOh34dNEp6Be6D9k8HjhkEB8JwCWXHnziTkmWdypLP8Ngtustd+gkh17aHWbU/5
	 rOlUKcYdEAqyYwSHdGqhsZqI3IZTPunKV6dwWH+Ej8dQcE+E2bgUTvSFSp3HJb8BJ1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k3L3ZDJI;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E171606A32F
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 23:47:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E171606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k3L3ZDJI
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so141475585e9.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 15:47:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796255238; x=1796860038; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x+JNYl2MyYwi9YOkOrj7UY44JeEBIzq7mlRKKrMf3lw=;
        b=k3L3ZDJIAZL9hD68TLlkrs0TOR5pHFk4hqNz31izoZNce6EBnyZ3JNfpnCI5WmfnhV
         xtmUO3rkKHcpYd8UuXsvZR880VW4uezDwLzLUaq70WPnj0Ei4L4H7ZFjoOqTkijFoeTs
         Wif+buvMSKw7Y15NFK2KVQ4qfUT8qX3pDDDXihCIHNWCt+LXB4dWyi6u/cfOr2TMLOo9
         h4LJAyNSERD0m4ckj62n03LnlfkIuq41R3jrn+Z+QlG15hXG+HWr6R9Q3FpEmOO9ESDM
         oEliVFpL+Zgu5Og8LcqeGwtw3/E71oLdmNLmTHSJi6dUOj7bc+PuNO29DKbw1rLvs555
         M2gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796255238; x=1796860038;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x+JNYl2MyYwi9YOkOrj7UY44JeEBIzq7mlRKKrMf3lw=;
        b=knPszBnlgSPO/QLQWImSLHFlsy5zBh31WAfTSMrF6udF8vnsXI1n00FOkLfreHYFrX
         y6vFEJZlVrAWedysd14RlPlOpW6zIjp8HV1FIzjPqzwaqKWFNLKjU61B5dTWC6jqoSxZ
         xuFLsKTqWwDoPo0WDCQg1hS7+IC3fco3oEvS7HW7mVzaqo949QNlRClSYkk3FA7DNkkU
         NX3EhOweWzYL8dAwXLfN+lv2P//FR637QX9SjK6f5OW/Kic+4PjkH5U572h+Q4NYrOIX
         Sf3ov/xrsHXDrrFowCue48LbvyBO+SYujC98cfZHw6AJ8i2HycVK6ay7M3d8DqJUvwaw
         jt/Q==
X-Forwarded-Encrypted: i=1; AL+hErGON3+ogWanYoR5Li0H9vwiGowemBovbizJsqIMYu6GKRHtevmP6FmFouQ8dKwwYIbF1p9SugydmH5zZkrQ@vger.kernel.org
X-Gm-Message-State: APuU4Z/EX8xHl7OmhuU0VN2VXkV++bvlITxjg16IgrtF6MhTliUDVDnb
	i4FHc3dzMN/Haa15guDvXmFmS/UnPlaIw6kDVgjEb20ZL/8cawK5+nw=
X-Gm-Gg: AZFdTZcTljssfiVAyiOPqYta/IcWmi2DvXjoPzFxAEBBxBmU52As4folVscoXsoitMh
	bAv6OY7c8gF5rAnp5zBCp9fN86IMAqjrOaGfoqrCtAVLwnrJxXPe3xyOVQtGVFNA5NbAqZ/OaEf
	gLh6cyAukar1IGmPhLRNcmhLhk0QjS0XHU2ViLiqOvWM2Sd4JJbhHxEuCUwY0lIozAygJp/vb3z
	EVNor2eFF/2OOBbPP1GCt52me52o7VQp6Sw/NLhV0x58Yc5wLZam/8h+2SGVX9mAPGxMgv55KD3
	8FujhH/9XMoYSM8XpPDvsI5qdkRIR8fxXiD4dkKSEFjdIZwGAdGn3gkyg014s6iqwcvZBfhfUQW
	FRicMCCjueTwqyFzoebEFfa0d0vBAzazF9zCY+GAaSdOriOd7OMlabw0foQ9oTT8BNgbKMkL1Ri
	IygDUgQNe6IkSOwav29e45Tfpi0EQt14aglUiLyXo69+ltJh19RULm4Ncw6ZaFitl0ojYsiOVEq
	yBLcBtsYJy9Q/0bhvGnEHLq+a7azhb5Q4vxgavnFm1p4+T5OcDYW71uRtsNoOUBiMP5ygJrpDbm
	QMSWnH+Up25yOYSMnoXjUhjrLH5Ppzmt9IMks8fzLpxkD1IW1gw7m1vVHCSJGBADi10oCQ6k63M
	FTA/KpEtoOLyzr9o=
X-Received: by 2002:a05:600c:6219:b0:4bb:a5f1:fc5f with SMTP id 5b1f17b1804b1-4bba60168f3mr497516325e9.26.1796255237892;
        Wed, 02 Dec 2026 15:47:17 -0800 (PST)
Received: from localhost.localdomain ([193.207.72.118])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cedd6e042asm1627649f8f.41.2026.12.02.15.47.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:47:17 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
	Xiangxu Yin <xiangxu.yin@oss.qualcomm.com>,
	Dale Whinham <daleyo@gmail.com>,
	Stephen Boyd <swboyd@chromium.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v3 11/11] drm/msm/dp: dispatch native IRQ_HPD directly to msm_dp_irq_hpd_handle()
Date: Thu,  3 Dec 2026 00:46:40 +0100
Message-Id: <20261202234640.9379-12-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261202234640.9379-1-gianfranco.mariotti94@gmail.com>
References: <20261202234640.9379-1-gianfranco.mariotti94@gmail.com>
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

msm_dp_display_irq_thread() forwards DP_DP_IRQ_HPD_INT_MASK via
drm_bridge_hpd_notify(..., connector_status_connected), relying on
msm_dp_bridge_hpd_notify() to observe ISR_IRQ_HPD_PULSE_COUNT in
REG_DP_DP_HPD_INT_STATUS[STATE_STATUS].

Because an IRQ_HPD short pulse lasts 0.5-1.0 ms, STATE_STATUS has
already returned to DP_DP_HPD_STATE_STATUS_CONNECTED by the time the
threaded IRQ handler runs, misrouting the short pulse to
msm_dp_hpd_plug_handle() instead of msm_dp_irq_hpd_handle().

Dispatch DP_DP_IRQ_HPD_INT_MASK directly to msm_dp_irq_hpd_handle():
- Guard msm_dp_irq_hpd_handle() with dp->plugged and skip sink requests
  in msm_dp_ctrl_handle_sink_request() while mainlink clocks are off.
- On DS_PORT_STATUS_CHANGED from a branch device, update or clear
  downstream sink state and invoke drm_bridge_hpd_notify() after
  releasing dp->plugged_lock when called from the IRQ thread (skipping
  re-entrant notification when called from msm_dp_bridge_hpd_notify()).

Fixes: 5043357e75ba ("drm/msm/dp: rework HPD handling")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c    |  5 ++
 drivers/gpu/drm/msm/dp/dp_display.c | 77 ++++++++++++++++++++---------
 2 files changed, 59 insertions(+), 23 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index 36fc9c6bd9f4..39781f619da7 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -2329,6 +2329,11 @@ void msm_dp_ctrl_handle_sink_request(struct msm_dp_ctrl *msm_dp_ctrl,
 	}
 
 	ctrl = container_of(msm_dp_ctrl, struct msm_dp_ctrl_private, msm_dp_ctrl);
+	if (!ctrl->link_clks_on) {
+		drm_dbg_dp(ctrl->drm_dev, "link clocks off, skipping sink request\n");
+		return;
+	}
+
 	sink_request = ctrl->link->sink_request;
 
 	if (sink_request & DP_TEST_LINK_PHY_TEST_PATTERN) {
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index b4ea61a88d68..49aead19bc7e 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -541,32 +541,65 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
 	return 0;
 }
 
-static int msm_dp_irq_hpd_handle(struct msm_dp_display_private *dp)
+static int msm_dp_display_handle_ds_port_status(struct msm_dp_display_private *dp,
+						enum drm_connector_status *hpd_status,
+						bool *notify_hpd)
 {
+	int rc;
+
+	if (dp->link->sink_count) {
+		rc = msm_dp_display_process_hpd_high(dp);
+		if (!rc) {
+			*hpd_status = connector_status_connected;
+			*notify_hpd = true;
+		}
+		return rc;
+	}
+
+	msm_dp_display_clear_downstream_sink(dp);
+	*hpd_status = connector_status_disconnected;
+	*notify_hpd = true;
+
+	return 0;
+}
+
+static int msm_dp_irq_hpd_handle(struct msm_dp_display_private *dp, bool notify)
+{
+	enum drm_connector_status hpd_status = connector_status_disconnected;
+	bool notify_hpd = false;
 	u32 sink_request;
 	int rc = 0;
 
-	guard(mutex)(&dp->plugged_lock);
-
-	/* irq_hpd can happen at either connected or disconnected state */
-	drm_dbg_dp(dp->drm_dev, "Before, type=%d, sink_count=%d\n",
-			dp->msm_dp_display.connector_type,
-			dp->link->sink_count);
+	scoped_guard(mutex, &dp->plugged_lock) {
+		if (!dp->plugged)
+			return 0;
+
+		/* irq_hpd can happen at either connected or disconnected state */
+		drm_dbg_dp(dp->drm_dev, "Before, type=%d, sink_count=%d\n",
+			   dp->msm_dp_display.connector_type,
+			   dp->link->sink_count);
+
+		/* check for any test request issued by sink */
+		rc = msm_dp_link_process_request(dp->link);
+		if (!rc) {
+			sink_request = dp->link->sink_request;
+			drm_dbg_dp(dp->drm_dev, "sink_request=%d\n",
+				   sink_request);
+			if (sink_request & DS_PORT_STATUS_CHANGED)
+				rc = msm_dp_display_handle_ds_port_status(dp,
+									  &hpd_status,
+									  &notify_hpd);
+			else
+				rc = msm_dp_display_handle_irq_hpd(dp);
+		}
 
-	/* check for any test request issued by sink */
-	rc = msm_dp_link_process_request(dp->link);
-	if (!rc) {
-		sink_request = dp->link->sink_request;
-		drm_dbg_dp(dp->drm_dev, "sink_request=%d\n", sink_request);
-		if (sink_request & DS_PORT_STATUS_CHANGED)
-			rc = msm_dp_display_process_hpd_high(dp);
-		else
-			rc = msm_dp_display_handle_irq_hpd(dp);
+		drm_dbg_dp(dp->drm_dev, "After, type=%d, sink_count=%d\n",
+			   dp->msm_dp_display.connector_type,
+			   dp->link->sink_count);
 	}
 
-	drm_dbg_dp(dp->drm_dev, "After, type=%d, sink_count=%d\n",
-			dp->msm_dp_display.connector_type,
-			dp->link->sink_count);
+	if (notify && notify_hpd)
+		drm_bridge_hpd_notify(dp->msm_dp_display.bridge, hpd_status);
 
 	return rc;
 }
@@ -1092,10 +1125,8 @@ static irqreturn_t msm_dp_display_irq_thread(int irq, void *dev_id)
 		drm_bridge_hpd_notify(dp->msm_dp_display.bridge,
 				      connector_status_connected);
 
-	/* Send HPD as connected and distinguish it in the notifier */
 	if (hpd_isr_status & DP_DP_IRQ_HPD_INT_MASK)
-		drm_bridge_hpd_notify(dp->msm_dp_display.bridge,
-				      connector_status_connected);
+		msm_dp_irq_hpd_handle(dp, true);
 
 	ret = IRQ_HANDLED;
 
@@ -1737,7 +1768,7 @@ void msm_dp_bridge_hpd_notify(struct drm_bridge *bridge,
 			msm_dp_hpd_unplug_handle(dp);
 			msm_dp_hpd_plug_handle(dp);
 		} else if (hpd_link_status == ISR_IRQ_HPD_PULSE_COUNT) {
-			msm_dp_irq_hpd_handle(dp);
+			msm_dp_irq_hpd_handle(dp, false);
 		} else {
 			msm_dp_hpd_plug_handle(dp);
 		}
-- 
2.25.1

