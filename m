Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318802;
	b=ZBhikWfODCnQvL7btkrXIZq53WKILSPd7f9vy1be47eXzpGq6PUg4fYi7hFz7yOFJtKp
	 N24lG2gFQJSYPt0RkJcO09ij+fUCj9WgOD1bAlh6+KpOp88xGKOtpObFBVT5yyo35nbzM
	 c9gRiZGfKOKmQJX6SNgIKawOPGgtaLFNq+MHtDqoW4iIECRNMRo14e6WsPw/dx9CumHV4
	 NXr4qlL5pZi5ntwmkJYZgTU0PUuvlezyjDdSK9AdQ3j+4GDZ4UbyF5NrierpDm6xcV0KA
	 yIYeW/d/yL3K1EXqdD+IZpsqloAU/IQp87JcesJA4J5wdlipeAgnuDaw7rkTd6gQEZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318802;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=y/cgxZXQycS4RA7T6hSxHOD6ynai7FeeGjyBzOb7Sco=;
	b=EjObzxnDvouzV3+jhXa1gWAC6vtbT3gDIwmHqtpkPJxzh15AXuE4lOwaTAbeqmQQCt1j
	 ZQdiQSfKLsd1ucl0QqwcJqGjS2SL2hrLpYxSoLne2hzdeHIs27Y3LbENWnilOBlNXm1jE
	 TptKDcTr8N/U4hi6GQtGHBKbTd8kGdplxnYl8vJ/PHXHjqaitLCZ9nSjGVBAc/9vrzA/P
	 u4zBprEY3dugsbWJfwKGhwwLoKRvBszYyTi1azJUkv+Xoyh3677PDe5F9zadd289WO975
	 GK1ZBl6NLDjxGLbOKBNoBiecbw7/PCDbG5J7UKnS9ecoLSO3DHKJepXLU2iHNpzS52w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JW4pgfZh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S5CJtds+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 162E9606A326
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:13:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 162E9606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JW4pgfZh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S5CJtds+
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GHJL2932534
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:13:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	y/cgxZXQycS4RA7T6hSxHOD6ynai7FeeGjyBzOb7Sco=; b=JW4pgfZh4gVwtVPU
	ez+7MGVxOYF7RVzcx++jJ3PWBRe1xJ+KLe/jbfuFSfDr1QzgOR7m/QpqErKcRsuU
	bLTor7tGVoClLFMFx59xoS7CHlFg7Mu8cme3XYcleAHpolawxgag1nmrZUu2sV8C
	FJI2UTyppqDVf+oxvlCm+S3AYYzXIp26SL/BfXB1fkSeke/1sZYGphctyxSy3igM
	SDrB7ismVpkkdZ9j1xfo4weK4kw+l4rwOoa1Uc3ukXRrz3l8n4ig1uh/U4/gg7Dd
	osJ/fpE0oN1DNEyBrpR6w5VU/3P/aMr6VszaDuwecHn2bahJHNnEafX7jDExoXey
	Z8Uw6g==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd50sbb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:13:20 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b41333cb47so463945a91.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 23:13:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797318800; x=1797923600; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y/cgxZXQycS4RA7T6hSxHOD6ynai7FeeGjyBzOb7Sco=;
        b=S5CJtds+mA0jvI5R2QGS0eaHWh/fsGVgl2U1fSdCzL4cTTO1ZRLyKeN2Z+mOqIkVTq
         SQN7Sw7sYcl3AuiE7PH5v/mVKysv3OZbBCI8d7qRwnDk9UkxoAkgp5krD+5kOsbPFVpA
         CPYxnJb3IsCdpiWIceUwLQW9thqQTDXpXiKmOVXEWzytMzudicSiuttGZTGZneyegQx/
         zToNNGnOXWbIqCdGs+vHW160jn4hElkiCLIvcObRpGQyuvZQsoVviSQ0DBpO//M55pU/
         WQAvuYtYYfCO6LsmMOWFyut0GdaCtwn2jY8r+ncwxJ0SCB4B39w3214+AMUAimJN9SwA
         zI5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797318800; x=1797923600;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y/cgxZXQycS4RA7T6hSxHOD6ynai7FeeGjyBzOb7Sco=;
        b=xudmWrPrtOe0A2R2d036qD1mOc/boMR0mVKSCYtNw11JRBFTzmd8Gy+F6R8GeUVjKV
         A7dsQHWAB3m9mDZrjvQmpRC4oakQshoa+q4NQJArNP1pCRycV2E4nhNukAp9DyAg2dnd
         FCVuGXUOen3bYAOqYN5pfiB4N4IOCRpF2sCJPG1h+P7+fNaUWUXZW/D00FRX8tWSjJOD
         csfN36BkwtviuRYARfzPqsv5TDs7BJHCtKNUQ9DQUMHK6GFu5B7yWGGwQq/7SDGpH49K
         xqqp0N7mceXABez8YACW69+rqVYJN0thm1dg4K1C0XSFETTwWJ+4YZHNuvAATZRssebT
         nbxQ==
X-Forwarded-Encrypted: i=1; AL+hErHxdilgmhZaKHSg0i4gwRUsP0L+Ts87owKnURcM18k1evlc9FFwOUBDT1Ki0L8ZsXmj79XDYm8vWCakppVS@vger.kernel.org
X-Gm-Message-State: AB4q+uF3MxaU6KXxhqZA+wbB+SWjWIL0hlufYTJiAARbsDqicXj6OCyT
	wOHMUHUlaOzJZkHJL+619m++HPkdZ2GuuRZqqwo3l4P7YU1ZVTiD3Znm6ir34KzN3tCHHtPkFo8
	E6qxTI+jn4olMB6QOnlaV51CwY5O49Qum98UraNa0pPgqYZ6+CFtcl0BM0zhWyCmKFoGO
X-Gm-Gg: AZFdTZeKy3z5/BYENYQEI45jqDYjZ2bfOlNa1EmbKgIuVjfnJe6j3P0iFGPzgH92Jca
	g7OEqC1QiAYrTHVQl2J8SQdTnEVBjdGWPiJ+GsF34u7smAgmLOiWafoeRhzBnSUtj8lpi4i6cAx
	REdZ7p7A1OESKOBOGtzAB+bgOp3zBRd4iFzGAI2mC62keVXavFfnh1AJ16kUsHmGSZbjHwTGkcP
	RG37KCLPNN6s0/Wo1lgGWRCY87idc6GOqta4J04k6JqEdOSW2SL3aZHXP+q5kgG5+meUhyzhKzo
	gpRrwTniQhJSJezWjbmLl77k0k75QvNVrACyc65TEFPHjYJOxMoG/dHH0PDNqTf6HhUG7yJamH7
	z4ACAK3Fbg+JDdmDM0QRwWIkZm9C29kQBbMQyk84R6H1ZdQ+BO0PifAs9p4UreZUHC6WZ8Cuysr
	Sx
X-Received: by 2002:a17:90b:5388:b0:3a8:a1f6:3b32 with SMTP id 98e67ed59e1d1-3b8ea02cac5mr6564534a91.38.1797318799747;
        Mon, 14 Dec 2026 23:13:19 -0800 (PST)
X-Received: by 2002:a17:90b:5388:b0:3a8:a1f6:3b32 with SMTP id 98e67ed59e1d1-3b8ea02cac5mr6564485a91.38.1797318798978;
        Mon, 14 Dec 2026 23:13:18 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbe5esm1995588a91.16.2026.12.14.23.13.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:13:18 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:42:44 +0530
Subject: [PATCH v3 2/4] drm/bridge: Add a driver for the Parade PS195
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
Message-Id: <20261215-mahua-hdmi-v3-2-be6111fdcc8e@oss.qualcomm.com>
References: <20261215-mahua-hdmi-v3-0-be6111fdcc8e@oss.qualcomm.com>
In-Reply-To: <20261215-mahua-hdmi-v3-0-be6111fdcc8e@oss.qualcomm.com>
To: Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Andrzej Hajda <andrzej.hajda@intel.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jonas Karlman <jonas@kwiboo.se>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Nabige Aala <nabige.aala@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797318777; l=8574;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=L36W6aeeC5mAtsDXsxNxRNQQvSB1drMInXZs7QGFBCQ=;
 b=m4Fgh+7dPQXVDXdNCOOO9LJMG/mVkGE4Z0LjxiroPGmSJZcqorK1Nv/zixZFUysiD9K8n1v6h
 7gE4ucc52iXA0WYngpn8koFlChDgzm0ZRe4XHpL1tuET44kWQ+p8Rqr
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b20e890 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=e5mUnYsNAAAA:8 a=cm27Pg_UAAAA:8 a=_PMkZo2J1_9kd9osg98A:9
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyOCBTYWx0ZWRfX1r7Tqol72CFx
 5znRkDKnJUeM98OjswQDsBsKapZ4/gQnwZujla/8eSgIssAkcQhT+JeCskMlS/EcX9sXyiNMOJs
 wWzWErKOkK1tJeroI3YANYOWmIbzS9Jr7uF1+kvmD8LHPs9Smad1N3ij0Rt2F+colcJ1UwjNq+R
 D6/ZtwGfzQME4mwCn8VCmyQ5g45HERDILLYO+R0iWX0UulDisMgUHJGDp+EELbsUjY5U+/PKHUo
 54f2q0Jw6DRF6BDhNz1cl0Q4g/5paUMH12vZMn0ZxxkFCzWbS/ImslSUOjzvZxZgEPi2OHhhIWo
 TqSQZn5uD+m1PGx31d7oK6qb3XkhGidsIQJrnZ0o+Gnk7ejnqqyNicvwqL+Ak4o83zWmrZS1dLZ
 Jjfy1zdoY3qB5E9tsof84YUOiDANseeMXnANLzpdAwUmL2aFiZ3sZxCsh7H94xJlgv5G8+dXEkj
 n3Roikwbvu6v+RJKMHQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyOCBTYWx0ZWRfXx4S7NtdRcX0x
 fQmpk4w28PH2566clw2MMO9V2PaU5qWandnVIEpavL2AO3UZX4dyvmkihOgbC8TclVy5eJaJUdb
 GIo50WBWlNYnqFVoc4r3KtKExghLhYU=
X-Proofpoint-ORIG-GUID: ALPII6G7Kres7IbZzPUQONWAsZtlre8b
X-Proofpoint-GUID: ALPII6G7Kres7IbZzPUQONWAsZtlre8b
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150028

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

The Parade PS195 is a DisplayPort to HDMI converter that runs firmware
from external SPI flash. Add an I2C bridge driver to sequence its power
supplies and optional reset GPIO.

Keep the bridge powered for AUX and HPD handling between modesets. Use
late suspend and early resume to order power transitions around the
display controller.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 MAINTAINERS                           |   1 +
 drivers/gpu/drm/bridge/Kconfig        |  10 ++
 drivers/gpu/drm/bridge/Makefile       |   1 +
 drivers/gpu/drm/bridge/parade-ps195.c | 204 ++++++++++++++++++++++++++++++++++
 4 files changed, 216 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 150ba2a70fe6..71ef05a690df 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -8769,6 +8769,7 @@ M:	Mahadevan P <mahadevan.p@oss.qualcomm.com>
 L:	dri-devel@lists.freedesktop.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/display/bridge/parade,ps195.yaml
+F:	drivers/gpu/drm/bridge/parade-ps195.c
 
 DRM DRIVER FOR PARADE PS8640 BRIDGE CHIP
 R:	Douglas Anderson <dianders@chromium.org>
diff --git a/drivers/gpu/drm/bridge/Kconfig b/drivers/gpu/drm/bridge/Kconfig
index 43f4e0cc9bd2..7df3eef264bb 100644
--- a/drivers/gpu/drm/bridge/Kconfig
+++ b/drivers/gpu/drm/bridge/Kconfig
@@ -273,6 +273,16 @@ config DRM_OF_DISPLAY_MODE_BRIDGE
 	  It exists for compatibility with legacy display mode parsing, in order
 	  to conform to the panel-bridge framework.
 
+config DRM_PARADE_PS195
+	tristate "Parade PS195 DisplayPort to HDMI converter"
+	depends on OF && I2C && REGULATOR
+	select DRM_KMS_HELPER
+	help
+	  Enable support for the Parade PS195 DisplayPort to HDMI converter.
+	  Its firmware handles the display protocol; this driver controls
+	  the power supplies and reset input.
+	  When built as a module, the module is called parade-ps195.
+
 config DRM_PARADE_PS8622
 	tristate "Parade eDP/LVDS bridge"
 	depends on OF
diff --git a/drivers/gpu/drm/bridge/Makefile b/drivers/gpu/drm/bridge/Makefile
index 15cc821d85b7..425722c7becb 100644
--- a/drivers/gpu/drm/bridge/Makefile
+++ b/drivers/gpu/drm/bridge/Makefile
@@ -23,6 +23,7 @@ obj-$(CONFIG_DRM_MEGACHIPS_STDPXXXX_GE_B850V3_FW) += megachips-stdpxxxx-ge-b850v
 obj-$(CONFIG_DRM_MICROCHIP_LVDS_SERIALIZER) += microchip-lvds.o
 obj-$(CONFIG_DRM_NXP_PTN3460) += nxp-ptn3460.o
 obj-$(CONFIG_DRM_OF_DISPLAY_MODE_BRIDGE) += of-display-mode-bridge.o
+obj-$(CONFIG_DRM_PARADE_PS195) += parade-ps195.o
 obj-$(CONFIG_DRM_PARADE_PS8622) += parade-ps8622.o
 obj-$(CONFIG_DRM_PARADE_PS8640) += parade-ps8640.o
 obj-$(CONFIG_DRM_SAMSUNG_DSIM) += samsung-dsim.o
diff --git a/drivers/gpu/drm/bridge/parade-ps195.c b/drivers/gpu/drm/bridge/parade-ps195.c
new file mode 100644
index 000000000000..6f92681497be
--- /dev/null
+++ b/drivers/gpu/drm/bridge/parade-ps195.c
@@ -0,0 +1,204 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Parade PS195 DisplayPort to HDMI protocol converter
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include <linux/delay.h>
+#include <linux/gpio/consumer.h>
+#include <linux/i2c.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/pm.h>
+#include <linux/regulator/consumer.h>
+
+#include <drm/drm_atomic_state_helper.h>
+#include <drm/drm_bridge.h>
+
+/* Enable the supplies in this order and disable them in reverse. */
+static const char * const ps195_supply_names[] = {
+	"vdd09",
+	"vdd12",
+	"vdd33",
+};
+
+struct ps195 {
+	struct drm_bridge bridge;
+	struct device *dev;
+	struct regulator_bulk_data supplies[ARRAY_SIZE(ps195_supply_names)];
+	struct gpio_desc *reset_gpio;
+	bool powered;
+};
+
+static void ps195_disable_supplies(struct ps195 *ps195, unsigned int count)
+{
+	int ret;
+
+	while (count) {
+		count--;
+		ret = regulator_disable(ps195->supplies[count].consumer);
+		if (ret)
+			dev_err(ps195->dev, "Failed to disable %s: %d\n",
+				ps195->supplies[count].supply, ret);
+
+		/* Allow discharge before disabling the next rail. */
+		if (count)
+			usleep_range(1000, 2000);
+	}
+}
+
+static void ps195_power_off(struct ps195 *ps195)
+{
+	if (!ps195->powered)
+		return;
+
+	gpiod_set_value_cansleep(ps195->reset_gpio, 1);
+	ps195_disable_supplies(ps195, ARRAY_SIZE(ps195->supplies));
+	ps195->powered = false;
+}
+
+static int ps195_power_on(struct ps195 *ps195)
+{
+	unsigned int i;
+	int ret;
+
+	if (ps195->powered)
+		return 0;
+
+	gpiod_set_value_cansleep(ps195->reset_gpio, 1);
+	for (i = 0; i < ARRAY_SIZE(ps195->supplies); i++) {
+		ret = regulator_enable(ps195->supplies[i].consumer);
+		if (ret) {
+			dev_err(ps195->dev, "Failed to enable %s: %d\n",
+				ps195->supplies[i].supply, ret);
+			goto err_disable;
+		}
+
+		/* Allow the rail to settle before continuing. */
+		usleep_range(2000, 3000);
+	}
+
+	gpiod_set_value_cansleep(ps195->reset_gpio, 0);
+	ps195->powered = true;
+
+	return 0;
+
+err_disable:
+	ps195_disable_supplies(ps195, i);
+	return ret;
+}
+
+static void ps195_power_off_action(void *data)
+{
+	ps195_power_off(data);
+}
+
+static int ps195_suspend(struct device *dev)
+{
+	ps195_power_off(i2c_get_clientdata(to_i2c_client(dev)));
+	return 0;
+}
+
+static int ps195_resume(struct device *dev)
+{
+	return ps195_power_on(i2c_get_clientdata(to_i2c_client(dev)));
+}
+
+static const struct dev_pm_ops ps195_pm_ops = {
+	/* Keep AUX and HPD available until the display controller suspends. */
+	LATE_SYSTEM_SLEEP_PM_OPS(ps195_suspend, ps195_resume)
+};
+
+static int ps195_bridge_attach(struct drm_bridge *bridge,
+			       struct drm_encoder *encoder,
+			       enum drm_bridge_attach_flags flags)
+{
+	return drm_bridge_attach(encoder, bridge->next_bridge, bridge, flags);
+}
+
+static const struct drm_bridge_funcs ps195_bridge_funcs = {
+	.atomic_create_state = drm_atomic_helper_bridge_create_state,
+	.atomic_destroy_state = drm_atomic_helper_bridge_destroy_state,
+	.atomic_duplicate_state = drm_atomic_helper_bridge_duplicate_state,
+	.attach = ps195_bridge_attach,
+};
+
+static int ps195_probe(struct i2c_client *client)
+{
+	struct device *dev = &client->dev;
+	struct ps195 *ps195;
+	unsigned int i;
+	int ret;
+
+	ps195 = devm_drm_bridge_alloc(dev, struct ps195, bridge,
+				      &ps195_bridge_funcs);
+	if (IS_ERR(ps195))
+		return PTR_ERR(ps195);
+
+	ps195->dev = dev;
+	i2c_set_clientdata(client, ps195);
+
+	ps195->bridge.next_bridge = of_drm_get_bridge_by_endpoint(dev->of_node, 1, -1);
+	if (IS_ERR(ps195->bridge.next_bridge))
+		return dev_err_probe(dev, PTR_ERR(ps195->bridge.next_bridge),
+				     "Failed to get output bridge\n");
+
+	for (i = 0; i < ARRAY_SIZE(ps195->supplies); i++)
+		ps195->supplies[i].supply = ps195_supply_names[i];
+
+	ret = devm_regulator_bulk_get(dev, ARRAY_SIZE(ps195->supplies),
+				      ps195->supplies);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to get supplies\n");
+
+	ps195->reset_gpio = devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_HIGH);
+	if (IS_ERR(ps195->reset_gpio))
+		return dev_err_probe(dev, PTR_ERR(ps195->reset_gpio),
+				     "Failed to get reset GPIO\n");
+
+	/*
+	 * Firmware drives DP HPD and services AUX, including EDID reads,
+	 * before a modeset. Keep the bridge powered while the system is
+	 * awake, including when no monitor is connected.
+	 */
+	ret = ps195_power_on(ps195);
+	if (ret)
+		return ret;
+
+	ret = devm_add_action_or_reset(dev, ps195_power_off_action, ps195);
+	if (ret)
+		return ret;
+
+	ps195->bridge.of_node = dev->of_node;
+	ps195->bridge.type = DRM_MODE_CONNECTOR_HDMIA;
+
+	return devm_drm_bridge_add(dev, &ps195->bridge);
+}
+
+static const struct of_device_id ps195_of_match[] = {
+	{ .compatible = "parade,ps195" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, ps195_of_match);
+
+static const struct i2c_device_id ps195_i2c_ids[] = {
+	{ "ps195" },
+	{ }
+};
+MODULE_DEVICE_TABLE(i2c, ps195_i2c_ids);
+
+static struct i2c_driver ps195_driver = {
+	.probe = ps195_probe,
+	.driver = {
+		.name = "parade-ps195",
+		.of_match_table = ps195_of_match,
+		.pm = pm_sleep_ptr(&ps195_pm_ops),
+	},
+	.id_table = ps195_i2c_ids,
+};
+module_i2c_driver(ps195_driver);
+
+MODULE_AUTHOR("Mahadevan P <mahadevan.p@oss.qualcomm.com>");
+MODULE_DESCRIPTION("Parade PS195 DisplayPort to HDMI bridge driver");
+MODULE_LICENSE("GPL");

-- 
2.34.1

