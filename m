Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241785;
	b=15YvaqkmHLSfboNbfDxYtSg/KdWGsSlrsE0XAtaYMWlsCGEFwU8zfg5nAJLLe1qfvY6B
	 vQJst5Mf3JdsCajeGLn9iaYFtbBaptCAOA3SrfD+GYlRfbQOA2L4Zp+c8wojRfU1IJLVD
	 nqBIO0gNDalXpoBdm/MgWxE3eTqqvjl+zwlZgD9VcHTmJWDYSM3eD5xe90pVHnS1lLkPN
	 ZDRPzb6LQ+UpCWsUMthmCvw3bH92CMbPOeOiV/6QLmhdG8zG5xI1Xtml+W0JPo1ZglQZL
	 X8HsI7/jZK53Rg+lrlHj2jETPHHEl71iSsMRyrRapDtHjmM1vQErTiiP+YCMPdGRLgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241785;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vgwFm3jcuHNY4SrSDwfk16ZQnTMJuOBpzZcW4kSag0Q=;
	b=r51Qk5YKzRbIqm6suFDLeZWne59kkB8d637HduonxJ/yV4R3oqoJWFDyi8AKyV0YbVMx
	 /1Io2FFHSJ3KsZ2gRDBA2EvrSpPxMhr4qXsz6nd2GDt5GuiE1ZK7KP6EYxT/qMcwzgcdf
	 pNzH+2ZxvsKqmYqAX4TdFJpgXYxQfXnxLh2eErrzCUZjXAvkv9A2RA2znCLNZDWSXMz6E
	 xNBGnFQC2aY53UliSQjd/f+j/UtRKTKKGiVWu5gIAPRjwA2scrC27S3i425Qqn4a7iuDf
	 C6tJ6GDhrf51fvXkLBYU59M40ddrTa5OPJKCIr/PdYu2q2X+3VM4UgsVjUv4GK/X6HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="IGAF/Qin";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3DCB606A339
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 23:36:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3DCB606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IGAF/Qin
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4efdb556955so1933453f8f.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 15:36:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798241783; x=1798846583; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vgwFm3jcuHNY4SrSDwfk16ZQnTMJuOBpzZcW4kSag0Q=;
        b=IGAF/Qino65Ru661uiYSKv8qHTOoMXJgVLwCcleho0xTiXDmeN1zXvXZ2zQ5A427RA
         R9A59Pw7NMZiE9zWM3/gykN35t9hDNibr9vphcYrL7rpeeVikaTbgQDIb5yGakMKIJBb
         x6eBZnuCvXHkT4K1OEPCfMJSUoWbwgLjGaE3QsPc1nPrQhZwXv/HKeLsD14ICR+NXXEs
         BN2pztzaunarY9B0+sSaMQvs6RDxmILgMY4NRR6/GL0SpuqVw/pyMxn9ya4x/x3U93T+
         ywOjYgPoJzqZfWkO1FU/eOLiM0AOsGids0jBdXLC9HWe2iPqADuxiPbn7zEM0Hobu/9j
         ZX7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241783; x=1798846583;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vgwFm3jcuHNY4SrSDwfk16ZQnTMJuOBpzZcW4kSag0Q=;
        b=vLvYAiUpqHxUc5cM08HUME9mlzG44VZ62/p6FM9wk96VvD3X+wSFigzVcPfW51kXul
         ifxRnHWcUik1e65bs/ryE+cFYSE40ae0fhUGRcrVubLzykgsXL+Lr0mY89J3m8O36QJb
         rcFQ23Sp1wSzmmePVqITjpAFcHhkM1OuMmCYKqvK/5JJMEVkUQz4Bu52kQZv19YokUE7
         WY/DSHcH2cs7rE+SIHEXZ/DdjY6YJsk2V1syKAh6giNfxCuynn/iLdBGd6Hm0a9eC+x8
         w9lrahzt3SgdIoDx6yiJt3t+RuQ+x0Uw9X94Ql/izjpqOCrYQemDJ/7Vwv9WKICdvPhT
         FSUQ==
X-Forwarded-Encrypted: i=1; AL+hErFRw+aPykpdjYoU6rB0FfkmJb7bt5Nq/FhV84UPI7ZAtCkt9Yr6Y7hZHBsmwGPj44/l6RXjluEmOdSX41xC@vger.kernel.org
X-Gm-Message-State: AB4q+uHszkeoaWS9PZiDX2J4qj+4nyAZCh0lKdmpDdYOuyQJHyqdPY5P
	hcnTDZ08M1Q0fZSAzEnmp+4+/tsF8I3Q7ym+K48NmFgowkaxpzvgGKw=
X-Gm-Gg: AZFdTZcAo/Ac/RywNnWOlh8xG/o4WRepOeO5uPUNDQppi2J8bGsuFf4jPzbiRasb0ro
	3Mj55iqDV9IxTFvnwQipCD+4bPoYdxC+kOf/WmisC3KVMgHpXxmbC5sYL6He8Re63Ar7EIAhTDz
	ursvESdM/sdlXHS3FYF8dDy2s99LCxGc61MPnzjDiDUrwJZ9ywJt9+GKutw0mGCsvlg1bavlrtg
	B2V4NgWYZGazCkPBRXBZ6s8JS98qhx63kx0+zip2Q+jKUgJogo4j3g8KEPURLkG26iofam6xdkG
	uQD4VKn/qKvTg6SrH+3l/m5E9IVHCf216uHcdT7U4RPM8FnbRuHbO7tELfumV2QftNWNo6eIOpB
	AAzgvQvyMJDZLqWG4FLCpN/+wGtV1hvA6Fjzf2EVv/xLGIqWbWV7beV8NHk1g2qD78PDWXy10AW
	eJECQO6vulI0ZARFo+dRUBFr8xkIi1bLmCLQvh53u+A8luViXunl1sVmkU6l34Duk+QBG2u0tht
	ItT5tDlEPuvUaHq4XcwxWWj8aYDmxVm9I8D0f6rP4PhRjx6EetkNgTP+kltL4C5jjeHXBgTmUWv
	JZXhyXHxYi3R9RhGYC9DEfs4naoK4PPc9X85KTKMakyWpellQg+66gC6qOedCMBM6Eh/egqnjk0
	8PF91jyh6+F4vkTvk8g==
X-Received: by 2002:a5d:5f48:0:b0:4f1:4be1:887d with SMTP id ffacd0b85a97d-4f14be18a46mr12097790f8f.57.1798241783284;
        Fri, 25 Dec 2026 15:36:23 -0800 (PST)
Received: from gm-5411 ([193.207.99.255])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm37786889f8f.27.2026.12.25.15.36.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 15:36:22 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Pengyu Luo <mitltlatltl@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH 2/2] usb: typec: ucsi: glink: control per-port vbus-supply based on power role
Date: Sat, 26 Dec 2026 00:36:03 +0100
Message-ID: <20261225233603.23795-3-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225233603.23795-1-gianfranco.mariotti94@gmail.com>
References: <20261225233603.23795-1-gianfranco.mariotti94@gmail.com>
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

Platforms with an external Type-C VBUS load switch describe it via the
optional vbus-supply property on each pmic-glink usb-c-connector child
node (inherited from usb-connector.yaml in qcom,pmic-glink.yaml), which
ucsi_glink currently ignores. Keeping that regulator always-on in DT
violates vSafe0V while unattached and prevents clean initial attachment
with self-powered USB-C sources and monitors.

Acquire the optional per-port vbus-supply regulator in
pmic_glink_ucsi_probe() (checking of_property_present() on each
connector child node so of_get_regulator() cannot fall back to a sibling
connector via dev->of_node) and enable it only while the connector is
reported as connected in TYPEC_SOURCE power role, disabling it on
disconnect, TYPEC_SINK attachment, PDR service down, and driver
teardown.

Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/usb/typec/ucsi/ucsi_glink.c | 121 ++++++++++++++++++++++------
 1 file changed, 96 insertions(+), 25 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi_glink.c b/drivers/usb/typec/ucsi/ucsi_glink.c
index 2696e0b978f6..5b4e069f77d6 100644
--- a/drivers/usb/typec/ucsi/ucsi_glink.c
+++ b/drivers/usb/typec/ucsi/ucsi_glink.c
@@ -4,14 +4,17 @@
  * Copyright (c) 2023, Linaro Ltd
  */
 #include <linux/auxiliary_bus.h>
+#include <linux/cleanup.h>
+#include <linux/gpio/consumer.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
+#include <linux/of.h>
 #include <linux/of_device.h>
 #include <linux/property.h>
+#include <linux/regulator/consumer.h>
 #include <linux/soc/qcom/pdr.h>
-#include <linux/usb/typec_mux.h>
-#include <linux/gpio/consumer.h>
 #include <linux/soc/qcom/pmic_glink.h>
+#include <linux/usb/typec_mux.h>
 #include "ucsi.h"
 
 #define PMIC_GLINK_MAX_PORTS		3
@@ -64,6 +67,9 @@ struct pmic_glink_ucsi {
 	struct device *dev;
 
 	struct gpio_desc *port_orientation[PMIC_GLINK_MAX_PORTS];
+	struct regulator *port_vbus[PMIC_GLINK_MAX_PORTS];
+	bool port_vbus_enabled[PMIC_GLINK_MAX_PORTS];
+	struct mutex vbus_lock; /* protects port_vbus_enabled transitions */
 
 	struct pmic_glink_client *client;
 
@@ -204,21 +210,65 @@ static void pmic_glink_ucsi_update_connector(struct ucsi_connector *con)
 	con->typec_cap.orientation_aware = true;
 }
 
+static void pmic_glink_ucsi_set_vbus(struct pmic_glink_ucsi *ucsi,
+				     unsigned int index, bool enable)
+{
+	int ret;
+
+	if (index >= PMIC_GLINK_MAX_PORTS || !ucsi->port_vbus[index])
+		return;
+
+	guard(mutex)(&ucsi->vbus_lock);
+	if (ucsi->port_vbus_enabled[index] == enable)
+		return;
+
+	if (enable)
+		ret = regulator_enable(ucsi->port_vbus[index]);
+	else
+		ret = regulator_disable(ucsi->port_vbus[index]);
+
+	if (ret) {
+		dev_err(ucsi->dev, "failed to %s vbus on port %u: %d\n",
+			enable ? "enable" : "disable", index, ret);
+		return;
+	}
+
+	ucsi->port_vbus_enabled[index] = enable;
+}
+
+static void pmic_glink_ucsi_disable_all_vbus(void *data)
+{
+	struct pmic_glink_ucsi *ucsi = data;
+	unsigned int i;
+
+	for (i = 0; i < PMIC_GLINK_MAX_PORTS; i++)
+		pmic_glink_ucsi_set_vbus(ucsi, i, false);
+}
+
 static void pmic_glink_ucsi_connector_status(struct ucsi_connector *con)
 {
 	struct pmic_glink_ucsi *ucsi = ucsi_get_drvdata(con->ucsi);
+	unsigned int index;
 	int orientation;
 
+	if (!con->num || con->num > PMIC_GLINK_MAX_PORTS)
+		return;
+
+	index = con->num - 1;
+
 	if (!UCSI_CONSTAT(con, CONNECTED)) {
+		pmic_glink_ucsi_set_vbus(ucsi, index, false);
 		typec_set_orientation(con->port, TYPEC_ORIENTATION_NONE);
 		return;
 	}
 
-	if (con->num > PMIC_GLINK_MAX_PORTS ||
-	    !ucsi->port_orientation[con->num - 1])
+	pmic_glink_ucsi_set_vbus(ucsi, index,
+				 UCSI_CONSTAT(con, PWR_DIR) == TYPEC_SOURCE);
+
+	if (!ucsi->port_orientation[index])
 		return;
 
-	orientation = gpiod_get_value(ucsi->port_orientation[con->num - 1]);
+	orientation = gpiod_get_value(ucsi->port_orientation[index]);
 	if (orientation >= 0) {
 		typec_set_orientation(con->port,
 				      orientation ?
@@ -326,6 +376,7 @@ static void pmic_glink_ucsi_register(struct work_struct *work)
 	} else if (ucsi->ucsi_registered && !pd_running) {
 		ucsi_unregister(ucsi->ucsi);
 		ucsi->ucsi_registered = false;
+		pmic_glink_ucsi_disable_all_vbus(ucsi);
 	}
 }
 
@@ -411,23 +462,10 @@ static int pmic_glink_ucsi_probe(struct auxiliary_device *adev,
 	init_completion(&ucsi->write_ack);
 	spin_lock_init(&ucsi->state_lock);
 	mutex_init(&ucsi->lock);
-
-	ucsi->ucsi = ucsi_create(dev, &pmic_glink_ucsi_ops);
-	if (IS_ERR(ucsi->ucsi))
-		return PTR_ERR(ucsi->ucsi);
-
-	/* Make sure we destroy *after* pmic_glink unregister */
-	ret = devm_add_action_or_reset(dev, pmic_glink_ucsi_destroy, ucsi);
-	if (ret)
-		return ret;
-
-	match = of_match_device(pmic_glink_ucsi_of_quirks, dev->parent);
-	if (match)
-		ucsi->ucsi->quirks = *(unsigned long *)match->data;
-
-	ucsi_set_drvdata(ucsi->ucsi, ucsi);
+	mutex_init(&ucsi->vbus_lock);
 
 	device_for_each_child_node_scoped(dev, fwnode) {
+		struct regulator *vbus;
 		struct gpio_desc *desc;
 		u32 port;
 
@@ -442,12 +480,24 @@ static int pmic_glink_ucsi_probe(struct auxiliary_device *adev,
 			continue;
 		}
 
-		desc = devm_gpiod_get_index_optional(&adev->dev, "orientation", port, GPIOD_IN);
-
-		/* If GPIO isn't found, continue */
-		if (!desc)
-			continue;
+		/*
+		 * dev->of_node is the parent pmic-glink node; verify the
+		 * property is present on this connector node so
+		 * of_get_regulator() cannot fall back to a sibling connector.
+		 */
+		if (of_property_present(to_of_node(fwnode), "vbus-supply")) {
+			vbus = devm_of_regulator_get_optional(dev, to_of_node(fwnode),
+							      "vbus");
+			if (IS_ERR(vbus)) {
+				if (PTR_ERR(vbus) != -ENODEV)
+					return dev_err_probe(dev, PTR_ERR(vbus),
+							     "unable to acquire vbus regulator\n");
+			} else {
+				ucsi->port_vbus[port] = vbus;
+			}
+		}
 
+		desc = devm_gpiod_get_index_optional(&adev->dev, "orientation", port, GPIOD_IN);
 		if (IS_ERR(desc))
 			return dev_err_probe(dev, PTR_ERR(desc),
 					     "unable to acquire orientation gpio\n");
@@ -455,6 +505,25 @@ static int pmic_glink_ucsi_probe(struct auxiliary_device *adev,
 		ucsi->port_orientation[port] = desc;
 	}
 
+	ret = devm_add_action_or_reset(dev, pmic_glink_ucsi_disable_all_vbus, ucsi);
+	if (ret)
+		return ret;
+
+	ucsi->ucsi = ucsi_create(dev, &pmic_glink_ucsi_ops);
+	if (IS_ERR(ucsi->ucsi))
+		return PTR_ERR(ucsi->ucsi);
+
+	/* Make sure we destroy *after* pmic_glink unregister */
+	ret = devm_add_action_or_reset(dev, pmic_glink_ucsi_destroy, ucsi);
+	if (ret)
+		return ret;
+
+	match = of_match_device(pmic_glink_ucsi_of_quirks, dev->parent);
+	if (match)
+		ucsi->ucsi->quirks = *(unsigned long *)match->data;
+
+	ucsi_set_drvdata(ucsi->ucsi, ucsi);
+
 	ucsi->client = devm_pmic_glink_client_alloc(dev, PMIC_GLINK_OWNER_USBC,
 						    pmic_glink_ucsi_callback,
 						    pmic_glink_ucsi_pdr_notify,
@@ -480,6 +549,8 @@ static void pmic_glink_ucsi_remove(struct auxiliary_device *adev)
 		ucsi->ucsi_registered = false;
 		ucsi_unregister(ucsi->ucsi);
 	}
+
+	pmic_glink_ucsi_disable_all_vbus(ucsi);
 }
 
 static const struct auxiliary_device_id pmic_glink_ucsi_id_table[] = {
-- 
2.50.1

