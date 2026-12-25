Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241502;
	b=0kc9OABaPXRmjDHbAnwMz75UzjyuZcGWAo6FoeM0Xci5nl0oqjDWXNuQSUqYz1z1OCRN
	 oCk/8xwGnDQoLh1HJyMJiKD5how5k3n02m/lABWlKZn3V5mdoE+ajspKTC6hjUWmnhxmo
	 LOfik1sgpT+LmUGGr4cNOVC8A8PvnR0c01gIeRq9PpWR2BIFdx5hYt4GBHmW2x2+JMTxO
	 lhBfzitjjr7L9HqM1rLVQjLQy+zmkYLv3O/N2GnDZJ37D3K4aFevsTxZh8IIAdG2XwSyW
	 G6xxsxuL8FLINS1VupWfui5YS9a26bZ+aaI+14OIBMrwBrmU5ZREGFiuqSWYLlRMdpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nD87Q+d8yq4bFbPiJxM56wAMCU/3e+vGGZ5hYbO3oN4=;
	b=SZCqqLsvOU/wIruuY+/cFfkrpzYaGzN43exgZEvM2dYM72x0i/tJ1Fs+yYbQBCXIVqk3
	 fu2Z23Cybr+293RsIV39li4LcAZxOSKrqX0IxebTgLAfCVu5F77p49E5hUHxngUpYI3im
	 y6CqMXQR+Uq/FOkPMClg5jSPfiXO/P4AZvigHaQMdLiZt0BRhec9d4QL7mXzxQLa8WLE1
	 6VhL+KWXoMD9OjXfXOm/ZV7B6i1yVDKgS988LO48jpJ7eT39ulo3hjIT2kCAZLpcY8dX3
	 x5MVU0t4RRHTD2J591ZbLbzcMAwLke7x87Gxk1UduRlY2ouzxEBjnwsw4N+CKToMjeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pR3GiA7x;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A70C606A32C
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 23:31:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A70C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pR3GiA7x
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so2353708f8f.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 15:31:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798241501; x=1798846301; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nD87Q+d8yq4bFbPiJxM56wAMCU/3e+vGGZ5hYbO3oN4=;
        b=pR3GiA7xUnno8eI0gIXa+uWEDCR95kAT+kL5fES001bAh937kgRTiNyuseJKdzukaM
         qKv9nrOINbOQ59sJbBDR0mnLPr/XY0ghsQCjpm+f/DIkvVLKXGOboFiAts8iTV8UdgGn
         xzec8eVSzz/6bKBfTufBU2/zfwEyZ80tIYByl6ZRuTgI8/C1RzH/tEFDSXpqXQYa64Tx
         8F6PxHPaHmQBOWv6EHo9hsqp1qskgYR/fi4kQ9PINkxHgSDLEhXtrdsWY4iYHLRsaDEs
         RCqyv7hhDwcwyaciVmYNNYmg9VAwlq3EKWIPpepFqfBTWuRBTuzJOfLGcBknzuAuc8N8
         IODQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241501; x=1798846301;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nD87Q+d8yq4bFbPiJxM56wAMCU/3e+vGGZ5hYbO3oN4=;
        b=krr+34UHso1nV9LWZJrD3DqogugZMmudB3I0jzMs/hMNnA26x4ksiYV62qBHUSmbiF
         10TH8UP4Okvh2EakapI6k/tnduldrzmajioJLCJPZO8xca+KPNeTkBon0ptctUDFK1jI
         ckrhcUOsoF9SXo2k4Oayxo7kMB4r34/PjM6tu2ZygAnu8inc9U2fchV3bCOdEc2omIB3
         f4nshW0dH6dMbzwvc3pW10sJ6meMTaUAHxGRs5MqJGK1hXUkUgVh8SfOs01y4CfzlT7o
         dfppzVyrxD/7GYHDYF7zScxn/r6x9lCPMPP1xe7efsDGTJsPbNR0MhTCsfN92MTE97pz
         5o/A==
X-Forwarded-Encrypted: i=1; AL+hErGl5StIA2gX9G/G4CKrSJF0yWiuQic5jUf9KLBvQp8ay+Lo6oDeiXPJmeexmECnPO6FL8f4gjlKcVMqxknW@vger.kernel.org
X-Gm-Message-State: AB4q+uE/9iK2ak6EfBdrh0ewI/d6eTM5rv1eI43uG7t1QY5SDiGbPmYA
	x6CLtVT+ldb76lq/LI3DAnB4+dYhPTzi2T3w1+cGx2tT0V5kIfQZAL0=
X-Gm-Gg: AZFdTZeE7qOO//lBWGGxIsc2no+LBVoEoPVvnoYvCQYbuSLq1FYSvrU3MOwer4r1uRE
	yfvXnwy4gKnQyEvo9dHcGYvyBCIhJ0ZiFqOIMfq5MiAU5nLktpfDo1dEYz5j6WMwT6H3zm3cE9i
	JzeQ/QCqxaXDeqQ8DwYeVmsnnDhrx7auTe4olHBrWjAee8bIlQndhXzL0HW9RRwlhBcxtxhViiT
	51xaVpw/T9z73wxJYIu7Vwa6IaCVwAtWhKQ3P5N6wts6KKiQpAyN1JgpljwajJ4b64f+oRUtxh+
	kwUjNjZtP/ZlwOLvAW18ut/1iKweaiyMB/ggX67jZ00sd0gCpPTdLbwQD01pYFD3Wd6B8HKQEwu
	QAY/rCPpg3GOlI2GeIY7zO3tZtQTx4J2I6EDmsUJ2fBFPpq/rDrMcwEJePZ/4D8/YknkmrNjhDP
	YHjE/KN1bEgOgoKbHWRUn9TxdGXqPGbR+xY74BjtT/ltyRPuNUxEjWW3VGCWYRalXKQTWszbPVR
	jU5K1CIgi4UsIawDId7VVngWRyQG8pZleu/Y0dadiCqc0fvzQ3KdwebxVhNbC9bdFVo0Gzk57Fg
	bqFC+9i8K0FCloK/DkPlqnumBpWH98RY/e2rdxn9YfX4Etnpa6MRzLb2PBHujbn9rytmY2vZnfj
	p0XVwJarZqp0qHyTfEA==
X-Received: by 2002:a05:600c:8b74:b0:4bd:c7e8:ae1f with SMTP id 5b1f17b1804b1-4bdcf89132emr204648585e9.6.1798241500610;
        Fri, 25 Dec 2026 15:31:40 -0800 (PST)
Received: from gm-5411 ([193.207.99.255])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm435265315e9.12.2026.12.25.15.31.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 15:31:39 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jessica.zhang@oss.qualcomm.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Douglas Anderson <dianders@chromium.org>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH 2/2] drm/msm/dp: support eDP panels and bridges without aux-bus
Date: Sat, 26 Dec 2026 00:31:27 +0100
Message-ID: <20261225233127.23390-3-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225233127.23390-1-gianfranco.mariotti94@gmail.com>
References: <20261225233127.23390-1-gianfranco.mariotti94@gmail.com>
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

msm_dp_display_get_connector_type() currently treats a controller as eDP
only when an aux-bus/panel child node is present in DT. Boards that wire
a non-aux-bus eDP panel or an eDP-to-LVDS bridge (such as nxp-ptn3460)
to port@1 are therefore configured as external DisplayPort: the PHY is
put in PHY_SUBMODE_DP instead of PHY_SUBMODE_EDP, eDP mode bring-up is
skipped, and external DP bridge ops are registered instead of
msm_edp_bridge_ops.

Check the downstream DT graph from port@1 during probe using
of_drm_find_panel() and of_drm_find_and_get_bridge(), walking past
transparent DRM_MODE_CONNECTOR_Unknown bridges (such as the QMP combo
PHY drm_aux_bridge or redrivers) to find the endpoint connector type
without allocating a panel_bridge early. Treat DRM_MODE_CONNECTOR_eDP
and DRM_MODE_CONNECTOR_LVDS endpoints as eDP, and only populate the DP
AUX bus when an available aux-bus/panel child exists.

Fixes: d8f177ba1b98 ("drm/msm/dp: Add support for determining the eDP/DP mode from DT")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 140 ++++++++++++++++++++++++----
 1 file changed, 124 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 0fa1bdfc6c59..ada0bbd8b347 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -8,6 +8,7 @@
 #include <linux/uaccess.h>
 #include <linux/debugfs.h>
 #include <linux/component.h>
+#include <linux/of_graph.h>
 #include <linux/of_irq.h>
 #include <linux/phy/phy.h>
 #include <linux/delay.h>
@@ -15,6 +16,7 @@
 #include <drm/display/drm_dp_aux_bus.h>
 #include <drm/display/drm_hdmi_audio_helper.h>
 #include <drm/drm_edid.h>
+#include <drm/drm_panel.h>
 
 #include "msm_drv.h"
 #include "msm_kms.h"
@@ -1177,23 +1179,127 @@ static int msm_dp_auxbus_done_probe(struct drm_dp_aux *aux)
 	return msm_dp_display_probe_tail(aux->dev);
 }
 
-static int msm_dp_display_get_connector_type(struct platform_device *pdev,
-					 const struct msm_dp_desc *desc)
+static bool msm_dp_display_has_aux_bus_panel(struct device_node *node)
 {
-	struct device_node *node = pdev->dev.of_node;
-	struct device_node *aux_bus = of_get_child_by_name(node, "aux-bus");
-	struct device_node *panel = of_get_child_by_name(aux_bus, "panel");
-	int connector_type;
-
-	if (panel)
-		connector_type = DRM_MODE_CONNECTOR_eDP;
-	else
-		connector_type = DRM_MODE_SUBCONNECTOR_DisplayPort;
+	struct device_node *aux_bus;
+	struct device_node *panel;
 
+	/* Match of_dp_aux_populate_bus() availability lookup semantics. */
+	aux_bus = of_get_child_by_name(node, "aux-bus");
+	panel = of_get_available_child_by_name(aux_bus, "panel");
 	of_node_put(panel);
 	of_node_put(aux_bus);
 
-	return connector_type;
+	return panel;
+}
+
+static int msm_dp_display_get_downstream_type(struct device_node *node)
+{
+	struct device_node *prev_node;
+	struct device_node *remote;
+	int type = DRM_MODE_CONNECTOR_Unknown;
+	int hops = 0;
+
+	if (!of_graph_is_present(node))
+		return DRM_MODE_CONNECTOR_Unknown;
+
+	remote = of_graph_get_remote_node(node, 1, 0);
+	if (!remote)
+		return DRM_MODE_CONNECTOR_Unknown;
+
+	prev_node = of_node_get(node);
+
+	while (remote) {
+		struct drm_panel *panel;
+		struct drm_bridge *bridge;
+		struct device_node *next_remote;
+
+		panel = of_drm_find_panel(remote);
+		if (!IS_ERR(panel)) {
+			type = panel->connector_type;
+			drm_panel_put(panel);
+			break;
+		}
+
+		bridge = of_drm_find_and_get_bridge(remote);
+		if (!bridge) {
+			/*
+			 * Hop 0 is the controller's direct port@1 target, which
+			 * devm_drm_of_get_bridge() requires to probe. Beyond
+			 * hop 0, the preceding bridge is already registered, so
+			 * an unregistered remote is a passive/non-bridge node.
+			 */
+			if (hops == 0)
+				type = -EPROBE_DEFER;
+			break;
+		}
+
+		type = bridge->type;
+		drm_bridge_put(bridge);
+		if (type != DRM_MODE_CONNECTOR_Unknown)
+			break;
+
+		if (++hops >= 8) {
+			type = -EINVAL;
+			break;
+		}
+
+		next_remote = of_graph_get_remote_node(remote, 0, 0);
+		if (!next_remote || next_remote == prev_node) {
+			of_node_put(next_remote);
+			next_remote = of_graph_get_remote_node(remote, 1, 0);
+			if (!next_remote || next_remote == prev_node) {
+				of_node_put(next_remote);
+				next_remote = of_graph_get_remote_node(remote, 1, -1);
+			}
+		}
+		if (next_remote == prev_node) {
+			of_node_put(next_remote);
+			next_remote = NULL;
+		}
+
+		of_node_put(prev_node);
+		prev_node = remote;
+		remote = next_remote;
+	}
+
+	of_node_put(remote);
+	of_node_put(prev_node);
+
+	return type;
+}
+
+static int msm_dp_display_setup_connector_type(struct msm_dp_display_private *dp)
+{
+	struct platform_device *pdev = dp->msm_dp_display.pdev;
+	struct device_node *node = pdev->dev.of_node;
+	int bridge_type;
+
+	if (msm_dp_display_has_aux_bus_panel(node)) {
+		dp->msm_dp_display.connector_type = DRM_MODE_CONNECTOR_eDP;
+		dp->msm_dp_display.is_edp = true;
+		return 0;
+	}
+
+	bridge_type = msm_dp_display_get_downstream_type(node);
+	if (bridge_type < 0)
+		return dev_err_probe(&pdev->dev, bridge_type,
+				     "failed to resolve downstream bridge\n");
+
+	/*
+	 * Treat eDP panels and eDP-to-LVDS bridges (e.g. nxp-ptn3460,
+	 * parade-ps8622) as eDP on the controller side.
+	 */
+	if (bridge_type == DRM_MODE_CONNECTOR_eDP ||
+	    bridge_type == DRM_MODE_CONNECTOR_LVDS) {
+		dp->msm_dp_display.connector_type = DRM_MODE_CONNECTOR_eDP;
+		dp->msm_dp_display.is_edp = true;
+	} else {
+		dp->msm_dp_display.connector_type = DRM_MODE_CONNECTOR_DisplayPort;
+		dp->msm_dp_display.is_edp = false;
+	}
+
+	return 0;
 }
 
 static void __iomem *msm_dp_ioremap(struct platform_device *pdev, int idx, size_t *len)
@@ -1328,12 +1434,13 @@ static int msm_dp_display_probe(struct platform_device *pdev)
 
 	dp->msm_dp_display.pdev = pdev;
 	dp->id = desc->id;
-	dp->msm_dp_display.connector_type = msm_dp_display_get_connector_type(pdev, desc);
 	dp->wide_bus_supported = desc->wide_bus_supported;
-	dp->msm_dp_display.is_edp =
-		(dp->msm_dp_display.connector_type == DRM_MODE_CONNECTOR_eDP);
 	dp->hpd_isr_status = 0;
 
+	rc = msm_dp_display_setup_connector_type(dp);
+	if (rc)
+		return rc;
+
 	mutex_init(&dp->plugged_lock);
 
 	rc = msm_dp_display_get_io(dp);
@@ -1361,7 +1468,8 @@ static int msm_dp_display_probe(struct platform_device *pdev)
 	if (rc)
 		goto err;
 
-	if (dp->msm_dp_display.is_edp) {
+	if (dp->msm_dp_display.is_edp &&
+	    msm_dp_display_has_aux_bus_panel(pdev->dev.of_node)) {
 		rc = devm_of_dp_aux_populate_bus(dp->aux, msm_dp_auxbus_done_probe);
 		if (rc) {
 			DRM_ERROR("eDP auxbus population failed, rc=%d\n", rc);
-- 
2.50.1

