Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662391;
	b=LCTnrdoi8Tcp4WdLy5sUNbi5bHaKnG3vJV/i8VcM9xjjDJwD+pC15KvAWb+R8t/1RUuO
	 V83WuhpDQ5ZQdFE688059wmJU9Zf48Fld+SL3cHrGv/uVj6RxBqS3musKX+AWh+EI1om2
	 OQP4M29D3sK/jLxkFBG6vFPwa9N9m3q7Ka70F9fOGME42VJudp7DSY/Ui/ySnv9+LWE1X
	 cB4FU/z2SYIVO5hwIxGPeCInqZPeJYtWrIjgELWdFfiJMT70N8lllWh8fSUYxjbZMQyJg
	 nRdP4Jp17k/ndficTJng+Erck4SEFW6hTYuNthlfmQJgNcHSpCpE91K/PQHYeJX5mtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662391;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=tkekDWtqigSD/0QBKaVWAm7PLSFi3aRSwSe6w4gVE9I=;
	b=Cw8TJPHGR6ejKJene/eg9WcBC8n71wNmRexj3FjI/Zt1CLrb8s4uspPD4/g4ygNVvHqJ
	 Nnvk1vQaBob/wrly695DhlzQHEH1Qrq5Aa3iKodol5ClTKVGFBJWETZJJQ0Xy/1cESEDB
	 VyFYQG8KgEEpDL55CSAh+YOR+n98fe7Bs1kxYbYLbQJiD6f4gtZCrmrblSBmHil8c3qyc
	 WbJClwgRjfm2VHY19y6A5SbFufhk6P8LZbraLt6farRC4Ekb30SuCIjUUwTcuI1E9MxfM
	 9VIb1X7IlEVeE71lLGITMneiNnSR1R/lydVTXR92IKDD3xT+yXtQv4ZpZlFliG0Qpbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TRGiTiJw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1005606A68C
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 16:53:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TRGiTiJw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3FE91F00A13;
	Mon,  7 Dec 2026 16:53:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796662390;
	bh=tkekDWtqigSD/0QBKaVWAm7PLSFi3aRSwSe6w4gVE9I=;
	h=From:Date:Subject:To:Cc;
	b=TRGiTiJw2rT5/8y8Qx9ypWW/0YKNrkBr/qva+23DRRC7q8gGYeKPI2XIbAks6oJUG
	 zEgj2ip1kyxrAKgLru6qh/Zu36/3rF5CAJjVKRTSucbOvsI99L4AoFooi3pLedDgMc
	 rcdoxuouo5vZI993vPPM4+HKO2X8LdKUXiUvfEo/qyXstkCW/ppuCjUFdjC7jC9LJA
	 XivDVu8s70ePkXNnatM+x7oVBG1nrFCcP3PJ4SlfwOwBUado4XC+98+0JguVEZY/Pw
	 3sZ8Pi7gscY7Mio2ZK+lvP6xlbOlyOwZExmn8M4O6PP2NcMdCDRBgObiAoxyG/63O5
	 Wg7qvRxo708Hw==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Mon, 07 Dec 2026 17:53:00 +0100
Subject: [PATCH v2] soc: qcom: socinfo: Use GENMASK/FIELD_PREP/GET for
 SOCINFO ver helpers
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
Message-Id: <20261207-topic-socinfo_genmask-v2-1-ed037b0bba3a@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNQQ6CMBREr0K6toQWA9WV9zDElFLgq/RjfyEaw
 t0teAA3k7xkZt7CyHqwxM7JwrydgQBdBHlImOm16yyHJjKTmSyEzHIecATDCQ24Fm+ddYOmBz+
 aVhSmUWWjJIvb0dsW3vvvtfoxTfXdmrCdbY0eKKD/7OJZbL1/jllwwetcqWgpT7kuLkiUvib9N
 DgMaQxWrev6BTeimMLTAAAA
X-Change-ID: 20261203-topic-socinfo_genmask-4cf16cd87d82
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796662388; l=3051;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=ggU1mZwEHdTWxwQ0UYspz0bwaVy5y6WWAC1O2rwNxDs=;
 b=1FQp3BeUa287ENEAFRdeuObNkUVSouSUJkKmQrH4+m+du5c37/agsY1rSpOJTMJNj6qEzLtF3
 j0M4dh2ntyQAbfCrZqqzV7xATf0wPs3/dJKIuU9aVDh3Etrdt3eaCk5
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Define the bitfields explicitly and use the compile-time-checked
helpers to improve code hygiene.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
Changes in v2:
- Make it compile!
- Link to v1: https://patch.msgid.link/20261203-topic-socinfo_genmask-v1-1-b38887d793a6@oss.qualcomm.com

To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
---
 drivers/soc/qcom/socinfo.c       |  4 ++--
 include/linux/soc/qcom/socinfo.h | 14 +++++++-------
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/drivers/soc/qcom/socinfo.c b/drivers/soc/qcom/socinfo.c
index 75435951907e..a7815c6fd80e 100644
--- a/drivers/soc/qcom/socinfo.c
+++ b/drivers/soc/qcom/socinfo.c
@@ -633,7 +633,7 @@ static int qcom_show_build_id(struct seq_file *seq, void *p)
 static int qcom_show_pmic_model(struct seq_file *seq, void *p)
 {
 	struct socinfo *socinfo = seq->private;
-	int model = SOCINFO_MINOR(le32_to_cpu(socinfo->pmic_model));
+	u32 model = SOCINFO_MINOR(le32_to_cpu(socinfo->pmic_model));
 
 	if (model < 0)
 		return -EINVAL;
@@ -658,7 +658,7 @@ static int qcom_show_pmic_model_array(struct seq_file *seq, void *p)
 
 	/* No need for bounds checking, it happened at socinfo_debugfs_init */
 	for (i = 0; i < num_pmics; i++) {
-		unsigned int model = SOCINFO_MINOR(get_unaligned_le32(ptr + 2 * i * sizeof(u32)));
+		u32 model = SOCINFO_MINOR(get_unaligned_le32(ptr + 2 * i * sizeof(u32)));
 		unsigned int die_rev = get_unaligned_le32(ptr + (2 * i + 1) * sizeof(u32));
 
 		if (model < ARRAY_SIZE(pmic_models) && pmic_models[model])
diff --git a/include/linux/soc/qcom/socinfo.h b/include/linux/soc/qcom/socinfo.h
index ba823a0013c5..83fdb1832e3e 100644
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
+#define SOCINFO_VER_MAJOR		GENMASK_U32(31, 16)
+#define SOCINFO_VER_MINOR		GENMASK_U32(15, 0)
+#define SOCINFO_MAJOR(ver)		FIELD_GET(SOCINFO_VER_MAJOR, (ver))
+#define SOCINFO_MINOR(ver)		FIELD_GET(SOCINFO_VER_MINOR, (ver))
+#define SOCINFO_VERSION(maj, min)	(FIELD_PREP_CONST(SOCINFO_VER_MAJOR, (maj)) | \
+					 FIELD_PREP_CONST(SOCINFO_VER_MINOR, (min)))
 
 /* Socinfo SMEM item structure */
 struct socinfo {

---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261203-topic-socinfo_genmask-4cf16cd87d82

Best regards,
--  
Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

