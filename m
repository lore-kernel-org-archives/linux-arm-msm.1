Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241401;
	b=AF0h79WVu0wwseIwidSk+oqL6OYrpQeJ3FmpSCBXuZ/19RhCsAyPymG6+zb2wB3c7xCD
	 mnCJwL3FePZgV3FjECgNfQ2Rb8MttH2QRWVF2Bl1z0QfbTJP50JKQB84xKST6BV8vb5St
	 bQ1VuWNUg6wmdINya3oIeewyRVe6iIAd1O59k+V4JSzHFidosrrEJJMyJSsf/Chi/X+b8
	 8w+9LNJ1mPBzICueBM0k3A5jucsMxUzV79p9P00XzZyb4fVa25OwLTZ8dH1n4eGRCm3TQ
	 g7y/VEG8jK9un8blIdXA283L8ouPgsFqIv5gHn/uRwnl1V4Oew6EePcJzvD6j7L+G9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j4l9PHKj+GUT/LGWbGwPgFbIVE100xe8JDRakkWseyo=;
	b=Ag+Jjkyxbk6Xrn/6HSHqAAb7VwZpUoUMgovaLbV2KSNtLnnjjyaeCDY2LOhrZskVdAEt
	 qutdL8G1Et4bOjtl0RhV+Sx+khSXrZJqM7LeCMV7pCwAv4gJIuhd36w6CrMiTrgITYZYf
	 m9kzDh36uSw6NKcS2VduhkPH+wzLrZMzbkdmD2cAUjro/9ofyiphLWkpKAL49kk3iKVuJ
	 7si98AHVxLyl9rVJySOpk0XkQYWMU3WkZd2Nbez/jT9Y48EvCHUBrA4497YX1SDedKQlO
	 RV3hs4QvXHC6VxWk6ZNNrmaSNUiRWPvgXfJ0+NSL/KY+LnlUvqA8LTvKhYgFkcUdlXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ihvbN8WW;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E290606A32C
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 23:30:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E290606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ihvbN8WW
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso32544825e9.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 15:30:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798241399; x=1798846199; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j4l9PHKj+GUT/LGWbGwPgFbIVE100xe8JDRakkWseyo=;
        b=ihvbN8WWcB40I31YHpt8oiAYuORPNePKbe4L4KJahGhjDYy6gg1dJlsACE2Yp5TJnZ
         GHo1rC9rjE/Pyz5Xq3KjIAw+ajN1Sp13PQTNQrIw2wibm2aE28VioS/QQCH9ZPLaTh09
         77txHe1ZX4Z3yzD313Z+fOQlOChqNzz65ah6SV+N3Est7Mk3sxeNeIbKpvFvq8wTEDNx
         7GDqmymBwODnvurR9Qia2BYJqYRRX3yzxjTzIZiHNG+PfHohYBaBWy4G2T++lQ5LBQCg
         BoyCXBhPG/Kd5HcNCpToPFFVFiOacwVZbgyuvoGwIbyvHk2TEZcgZ8gidg0cZZz6OxRv
         TDqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241399; x=1798846199;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j4l9PHKj+GUT/LGWbGwPgFbIVE100xe8JDRakkWseyo=;
        b=HU2+ctqOtOvKmwOUgfjKVpVBFO39YhMsC/67Ek2mjcE9GGyIOc6ALEyz68q4PnPxXE
         o0Achg9UqYhlX2Dc8yPODPLo0e7HU3DiJ11wwrQcNhrRyg/IWkXPFBW7dW0ZNMROnBJF
         bpU2AZ0ds2K8V5SPPHWtrL0j6kwcmlWPF34m5BhTdC8rOPQ7BenXRvxi9RIryqQW0BNc
         dUxCRkqkN7TqqPSlCugI8K9m9bayhbarVqn+F1T5WDUBuNiuclDespY58RFVC4V3pWjz
         pceWWC+TPT9hZBtPkK3bNHhZexrQs4DzRjR05K/PNbsxfvurZRqZQGfhwwa1mu+cHXbL
         EMnA==
X-Forwarded-Encrypted: i=1; AL+hErGt1JlyO0OkE0BDql6Dw3Bd1ao6z1Xk7cw0irUruCBL0Ibsfw2kDFBy3zWJVG2yUNpPjVxJ1SDEbr/b4fDS@vger.kernel.org
X-Gm-Message-State: AB4q+uEofbnWdWF6umhI6xamiPhdgbEfqJTlTnflQ+mCmYBmP710JNHZ
	kaGPs2pBI3gRTXyJHG6104Dcnnz14n2VM/8BbftTvSIMfJ1sNFBg+wo=
X-Gm-Gg: AZFdTZfzWky13qBSSVJgqOuATzTd/ZfR4iPOAWytjyRozf/G/VwjvxYMXUdC3n0TLOO
	JS9ofFQSHU+3q3NLOK8l9gYN3nQ9J5kdS4Wgd/DuP2mUAQIsGN3i3DRGwlqiclKZVhkD4eq7oT1
	xdrp+tzS5wzVD2o8bk6lBbOmiUPxbG/gBqIiwT1XZl5y/E7Vr6ZX/YXptfgMQYEr25HOQ5bBv5C
	hpbj1vC9Crpp9Qk9XY8IASUgS0POKPNLH9NBTsU64IvdxOAzDlgvF6HNgWm5LxFu+CLD2L3pG7y
	Z+GBucQ5VsotjoO9ZsUbZkNtZ2sU/gjtMw5QkKAU4cvrwwahyXTNVXS3pr6QrKO1xqL84lGPAa7
	0UGodrx9lApSUaWREoBSyRir9nYJxyt2WrRVIycSzlpN7ebqnxfHgNBI7lXIvEHXQwNG4zVLZa6
	TYPOSk+6V8mDWIEnTHyQnhUTv6hlmv20M5eAbW1j2froXPc3dyNXiI09PMJTB+u+Zq4nbRiWL6C
	Z9Oksda7rRW08nGl7JmcL+PmA59k9LlH4pGl3qKOt9u8RSU38f2towzgjHuq3NZetuyReC8g9gD
	PHK1DEModqypxGoYSYLWJT8BdndwdgeAoSprCgl8+0ghWNvzVWLKavaXeaOqETUuqaEj9o7RsmP
	Pn5ioDOwpHpX5CUldNA==
X-Received: by 2002:a05:600c:8709:b0:4bd:bba8:3ca1 with SMTP id 5b1f17b1804b1-4bdcf88fc41mr215156465e9.3.1798241399013;
        Fri, 25 Dec 2026 15:29:59 -0800 (PST)
Received: from gm-5411 ([193.207.99.255])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm517064325e9.14.2026.12.25.15.29.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 15:29:58 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jessica.zhang@oss.qualcomm.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
	Stephen Boyd <swboyd@chromium.org>,
	Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v4 6/6] drm/msm/dp: dispatch native IRQ_HPD directly to msm_dp_irq_hpd_handle()
Date: Sat, 26 Dec 2026 00:29:36 +0100
Message-ID: <20261225232936.23323-7-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225232936.23323-1-gianfranco.mariotti94@gmail.com>
References: <20261225232936.23323-1-gianfranco.mariotti94@gmail.com>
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

msm_dp_display_irq_thread() currently routes DP_DP_IRQ_HPD_INT_MASK
through drm_bridge_hpd_notify(..., connector_status_connected),
expecting msm_dp_bridge_hpd_notify() to see ISR_IRQ_HPD_PULSE_COUNT in
REG_DP_DP_HPD_INT_STATUS.

Because an IRQ_HPD short pulse only lasts 0.5-1.0 ms, the status bits
have already returned to DP_DP_HPD_STATE_STATUS_CONNECTED by the time
the threaded handler runs, so the pulse is misrouted to
msm_dp_hpd_plug_handle() instead of msm_dp_irq_hpd_handle().

Call msm_dp_irq_hpd_handle() directly for DP_DP_IRQ_HPD_INT_MASK and
remove the dead ISR_IRQ_HPD_PULSE_COUNT check from
msm_dp_bridge_hpd_notify(). When a branch device signals
DS_PORT_STATUS_CHANGED (or DP_TEST_LINK_VIDEO_PATTERN requests a mode
update), update the downstream sink state, refresh connector->status and
epoch_counter under mode_config.mutex and dp->plugged_lock, and send
drm_kms_helper_connector_hotplug_event().

Fixes: 5043357e75ba ("drm/msm/dp: rework HPD handling")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 85 ++++++++++++++++++++---------
 1 file changed, 59 insertions(+), 26 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index db43777eaad9..e66b462d30d6 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -15,6 +15,7 @@
 #include <drm/display/drm_dp_aux_bus.h>
 #include <drm/display/drm_hdmi_audio_helper.h>
 #include <drm/drm_edid.h>
+#include <drm/drm_probe_helper.h>
 
 #include "msm_drv.h"
 #include "msm_kms.h"
@@ -556,35 +557,71 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
 	return msm_dp_hpd_unplug_handle_locked(dp);
 }
 
+static int msm_dp_display_handle_ds_port_status(struct msm_dp_display_private *dp)
+{
+	int rc = 0;
+
+	if (dp->link->sink_count) {
+		rc = msm_dp_display_process_hpd_high(dp);
+		if (!rc)
+			return 0;
+	}
+
+	msm_dp_display_clear_downstream_sink(dp);
+
+	return rc == -ENOTCONN ? 0 : rc;
+}
+
 static int msm_dp_irq_hpd_handle(struct msm_dp_display_private *dp)
 {
+	struct drm_connector *connector = NULL;
+	bool notify_hpd = false;
 	u32 sink_request;
 	int rc = 0;
 
-	guard(mutex)(&dp->plugged_lock);
-
-	/* irq_hpd can happen at either connected or disconnected state */
-	drm_dbg_dp(dp->drm_dev, "Before, type=%d, sink_count=%d\n",
-			dp->msm_dp_display.connector_type,
-			dp->link->sink_count);
-
-	/* check for any test request issued by sink */
-	rc = msm_dp_link_process_request(dp->link);
-	if (!rc) {
-		sink_request = dp->link->sink_request;
-		drm_dbg_dp(dp->drm_dev, "sink_request=%d\n", sink_request);
-		if (sink_request & DS_PORT_STATUS_CHANGED) {
-			rc = msm_dp_display_process_hpd_high(dp);
-			if (rc == -ENOTCONN)
-				msm_dp_display_clear_downstream_sink(dp);
-		} else {
-			rc = msm_dp_display_handle_irq_hpd(dp);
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
+			if (sink_request & DS_PORT_STATUS_CHANGED) {
+				rc = msm_dp_display_handle_ds_port_status(dp);
+				notify_hpd = true;
+			} else {
+				rc = msm_dp_display_handle_irq_hpd(dp);
+				if (sink_request & DP_TEST_LINK_VIDEO_PATTERN)
+					notify_hpd = true;
+			}
 		}
+
+		connector = dp->msm_dp_display.connector;
+
+		drm_dbg_dp(dp->drm_dev, "After, type=%d, sink_count=%d\n",
+			   dp->msm_dp_display.connector_type,
+			   dp->link->sink_count);
 	}
 
-	drm_dbg_dp(dp->drm_dev, "After, type=%d, sink_count=%d\n",
-			dp->msm_dp_display.connector_type,
-			dp->link->sink_count);
+	if (notify_hpd && connector) {
+		scoped_guard(mutex, &connector->dev->mode_config.mutex) {
+			guard(mutex)(&dp->plugged_lock);
+			connector->status =
+				(dp->plugged && dp->link->sink_count) ?
+				connector_status_connected :
+				connector_status_disconnected;
+			connector->epoch_counter++;
+		}
+		drm_kms_helper_connector_hotplug_event(connector);
+	}
 
 	return rc;
 }
@@ -1162,10 +1199,8 @@ static irqreturn_t msm_dp_display_irq_thread(int irq, void *dev_id)
 		drm_bridge_hpd_notify(dp->msm_dp_display.bridge,
 				      connector_status_connected);
 
-	/* Send HPD as connected and distinguish it in the notifier */
 	if (hpd_isr_status & DP_DP_IRQ_HPD_INT_MASK)
-		drm_bridge_hpd_notify(dp->msm_dp_display.bridge,
-				      connector_status_connected);
+		msm_dp_irq_hpd_handle(dp);
 
 	ret = IRQ_HANDLED;
 
@@ -1875,8 +1910,6 @@ void msm_dp_bridge_hpd_notify(struct drm_bridge *bridge,
 		if (hpd_link_status == ISR_HPD_REPLUG_COUNT) {
 			msm_dp_hpd_unplug_handle(dp);
 			msm_dp_hpd_plug_handle(dp);
-		} else if (hpd_link_status == ISR_IRQ_HPD_PULSE_COUNT) {
-			msm_dp_irq_hpd_handle(dp);
 		} else {
 			msm_dp_hpd_plug_handle(dp);
 		}
-- 
2.50.1

