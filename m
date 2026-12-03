Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796303900;
	b=uhFZ4hZv0WHkIPdEyFBIMS2uICpnjg6cigZCF0icFwSdd/Rr8KMgSgxwJaS5nn6/bBjE
	 bzTanRZ2g6rmCA8XfIf29sei2tr6NkKwLWGPqbKO+/MiOwZ+wfSNvsWuEYsCJGqDA2SmE
	 JT6oyxQdHzcXdiV6l4XarVh+AlFC211FDfohqaxHWsz75aD9NpDV06HhMJyr/iRcVCT2s
	 v156eQi0DA3ntT9DHXR8gL9lUdbSpUOw7J2XnP+p5Mz6e5jmjis4GCfBh/CQGV4JkHBg6
	 pbavFWynBLHOmnLN2+wPbUbS6uG3l9yQvQGuquliWQlBqcnRbZ/mTbHLZva6YHJiCKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796303900;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=YqFtmsxETAG4ydDe9/fcg/UW1n/IfeFzVEMNEe+5KtE=;
	b=d3B6SB6Chh4vOOP5vlvoDAg0Lp7iKYEIYvvHDsTULwI2h4w0OGZgk2LMbAJ/g5xLSs7z
	 O9gVERItAEb/q+5ULlNUxy9kO9O/Vf63KqJcEoy1zFZRodORSCFPWlSrMDVXmTXxZpBiP
	 E1KsUjr/nrsymJYbQ6V0GJdkQ2hq+2ZdMJXFIfSk+RexXJ0nzK0//q780v9W1jEuTEDGM
	 FFYeIAZvN8qsESuOcmuAnmPZazYV0699gldVZOva+xXc4adY1VEv9c6+HJUEQ9AWEMztH
	 G9wfF+qhQywekTTwJOyKynbhIuW7GzmcaVfcso8/FAUQPC8JhFG9O4a2bdjch+wfV8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eJu9XnS2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5DF1606A32D
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 13:18:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eJu9XnS2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 808F61F000C1;
	Thu,  3 Dec 2026 13:18:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796303900;
	bh=YqFtmsxETAG4ydDe9/fcg/UW1n/IfeFzVEMNEe+5KtE=;
	h=From:Date:Subject:To:Cc;
	b=eJu9XnS2Gw7UgFS9jXgMQ8UXO6g3GaG//tntiVtRTtTbSgcAoRcKmQb+EH2x55pFe
	 sfoHyqeIe6ie3yQMguq6QitF2rfpmELbvYQKi/sPyvfTBJDIUcf0FuwFmo2wVJeoOn
	 hwjfmuujSQKxrdyDu96oK2k0r4TW3FgpUECEqok9YyW57AmUHb4h3+l6SCfjeSPPk4
	 4QuaMPp4Abpx/f7XgFnS5xpRVymPMgLvBORvy4shbBq5TU0FHG7OFemSotg7Z46v9u
	 SyV30LjnMgDupTV9jWbaZbYSL3h0k3rOYGvz01d5v6ZABfPWTIxQMg3mlCiBkoS0+S
	 52u+dQyUYkwOQ==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Thu, 03 Dec 2026 14:18:17 +0100
Subject: [PATCH] soc: qcom: socinfo: Use GENMASK/FIELD_PREP/GET for SOCINFO
 ver helpers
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
Message-Id: <20261203-topic-socinfo_genmask-v1-1-b38887d793a6@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrA2YVFS8ShGxk4mO0kQyWgri3
 U3r8i3+P0AoMgm02QGRPiwcfILOM8Bp8CMptslgClNpUzzUFlZGJQHZu9CP5N+DLKpEpyu0TW0
 bA6ldIzn+/r/P7rbsr5lw+83gPC/K9kYHeQAAAA==
X-Change-ID: 20261203-topic-socinfo_genmask-4cf16cd87d82
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796303899; l=1614;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=j4wJzBz8FjnGN0fd54/Qmy+4QMqCv0uX1sDFvzMtbX0=;
 b=ManpZM1c0C9U4U1dIZvQhopKvf0zOqI3oBqcOhdu1sAvN3Ek9WL7b17dMmrAlyKbhygZIdac1
 ek7mZ2sntc4BcG0Ni8Va0kc4AlbM2+7H0KLEEqi/HMAya1gg075ktG0
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Define the bitfields explicitly and use the compile-time-checked
helpers to improve code hygiene.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 include/linux/soc/qcom/socinfo.h | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/include/linux/soc/qcom/socinfo.h b/include/linux/soc/qcom/socinfo.h
index ba823a0013c5..0a78decfab97 100644
--- a/include/linux/soc/qcom/socinfo.h
+++ b/include/linux/soc/qcom/socinfo.h
@@ -3,6 +3,7 @@
 #ifndef __QCOM_SOCINFO_H__
 #define __QCOM_SOCINFO_H__
 
+#include <linux/bitfield.h>
 #include <linux/types.h>
 
 /*
@@ -14,13 +15,12 @@
 #define SMEM_SOCINFO_BUILD_ID_LENGTH	32
 #define SMEM_SOCINFO_CHIP_ID_LENGTH	32
 
-/*
- * SoC version type with major number in the upper 16 bits and minor
- * number in the lower 16 bits.
- */
-#define SOCINFO_MAJOR(ver) (((ver) >> 16) & 0xffff)
-#define SOCINFO_MINOR(ver) ((ver) & 0xffff)
-#define SOCINFO_VERSION(maj, min)  ((((maj) & 0xffff) << 16)|((min) & 0xffff))
+#define SOCINFO_VER_MAJOR		GENMASK(31, 16)
+#define SOCINFO_VER_MINOR		GENMASK(15, 0)
+#define SOCINFO_MAJOR(ver)		FIELD_GET(SOCINFO_VER_MAJOR, (ver))
+#define SOCINFO_MINOR(ver)		FIELD_GET(SOCINFO_VER_MINOR, (ver))
+#define SOCINFO_VERSION(maj, min) \
+	(FIELD_PREP(SOCINFO_VER_MAJOR, (maj)) | FIELD_PREP(SOCINFO_VER_MINOR, (min)))
 
 /* Socinfo SMEM item structure */
 struct socinfo {

---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20261203-topic-socinfo_genmask-4cf16cd87d82

Best regards,
--  
Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

