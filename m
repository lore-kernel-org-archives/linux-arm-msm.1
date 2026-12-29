Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507924;
	b=qqdPAFvFiXu3aqBSvUpJ9yqVL1+vDy9seWvV6Wp4zD5ZhxcX3DNLnf5ue2DLD0lEAQ3s
	 LXvsATV8l8DtDz0BRcJyeJukofg4oc4f8J/rWqPeei7uaB7gZuF73HcxZ/GPcQf6z7oqS
	 E94vNvK7UARL9PCpE2jkxnvXJKUn6A7tRh7ZdowIXpf5iF6NXdhvI/37elOHXJQFjNeIu
	 jHxnGliU5GCAzmjeOuPPvR187XmJdpHBfRYE3TjTfHbNOy9CikE+Dstn7AVr9Pi9bAmIp
	 DLQPItMQO733aVhD1LbjkdVEkxcZBkx7i+T1hoNXcQuUjv5E7tRGvNN2KC4DL5ZlJhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=udIsioWsvmO+LHxUHyiY+CjNhy/F9fUe4t4JVt0UACc=;
	b=ObI4y0RAj852C6f5B99E7mDRvbQzHK9A6hFe6nP8/tmLmYURHnGutfh0se6nwOMWYnKr
	 GYqoCM3f8lAF/EwuFK1Iy+wIvX3+ZlFAakTPMfFOej+FOFuk1lqf97OQK4Nz7YVrwkeg7
	 6AakFF/C1IM95a3/hyuGuTtkkh0mkQFQTh4P2pWDbTDUQplYG/dNlyBpw/4YH4uF9tWt4
	 0Df4n2MUdR9Zh6CBxxMMG8SCosZ31yR7htPsPLcns3A2FHdyj+4kx2WUutr7ZKvgvmaXp
	 YwgqvAet2GZhk2ODjMP/3bPgg5ugZa3tjokG192rndvVGBlLA/N2+pmkKmSJY/bN2xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wf9Zi7Mb;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D77E0606A684
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 01:32:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D77E0606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wf9Zi7Mb
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce1b6a65227so2320956a12.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 17:32:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798507923; x=1799112723; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=udIsioWsvmO+LHxUHyiY+CjNhy/F9fUe4t4JVt0UACc=;
        b=Wf9Zi7Mbr+U19bDXMsjF9dNy6A2q9edfCoAvmR3jNpNa4alTIS/ay2tRBxk2Lvoa7W
         7oxR6MST/1Jh9GZ9c9N209tfCD3RPTmCknGkdn8ilEWORnKk0OjoXd7NDbsIxYFkLxas
         NhxKpLsSgMGQ6WG4Pqvy+uTECccO7tbyxrstYfuw5WqmAgJ9TQMr1gk+uvGczfkun+eO
         FKx2TiNGmvQ7IIGE9GLNLabZXgBUHoUzJmtn7b/pbnwIjSH0hdX4CU5kHrxu7bFwVf4v
         vI0XEoah5fdbmnmxQGFur4A6cIn/Mn4k9r1vJi8/jW8rL+SaGIruLIM7Aph6F2wSiK5V
         WRew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798507923; x=1799112723;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=udIsioWsvmO+LHxUHyiY+CjNhy/F9fUe4t4JVt0UACc=;
        b=dpN9heCmhmqo7rIyFrDDwoZP74iq7oyq9SqsytCAMz7MMMQuGFZqzNL046vJTpFjVL
         lKUgZylWx5pvlaD2pId9Mmmzwd+AudQyXxBZ9GHR3M23G6MvR3s+QgXxrwB6emPXae65
         QXRpUHhG3EEwATe62u9jBpjAgvU5exW5SVvnVFtPiVZ3YqdNyQIsQno5PDk8gZwtc85G
         PZCYOrtUFekkHNDV2isOBxAeM79wuEGwrT/zIyef3hpUDXTo9hsQWzdQRPVAypFCQjES
         mshmNDgHJKolTCFndfqgWoFhdEaCLpuPcLdRhQrPOhZkGpeXG7Ig1tXHHL62OdreFx7/
         fgTQ==
X-Gm-Message-State: AB4q+uFCx3vb45xB66CrF1zBTP9FBuml9YFz+S+LRnpYXKnaW9jEbi54
	PQc7bWskWoc+wCyKeD5L6yh7gKc3fvfVq45lw80+InAygCjG6Fx/oYFq
X-Gm-Gg: AZFdTZe9nVB3ZK1Kz5P0D5kOe+cpOjn8fCOcp5A7DWVGkSBLfUV6NL+2uddzSDuW1A0
	t97u8UGEpR4FtXlt2mwfu9f8qHtOd8sOLG40tz7s7SCtM/Sl1/awDtzCybkJWtFOijD8+LrE8F7
	+BBFXOR8rxcbZ06vDWC4N5uHCG1i8uCjCupa+1NmjJArd21R9/IQCHf5eNiwyzWbcr1GBDPddcM
	WJWTMyede72ZNBgRdZT3UTo+Tzfq+w2FTy7401ZpjoAdapDmr1kFMRhLdkKpwbOFFpOK+l72RcC
	Cou3h2Nzj/AM5htN/6SGx+jXNFfh8y8p5lCVV4WJxr1PJcm4pKlq8J3yYbnsdeaSAQLPWlfxuKe
	n9GcQAqiD3D0/Bt07ntJs0arPLGERogMTPQp568sGyim0b6P/Yr4YvZ8G4TVXQetchJWARIuVLL
	0qyav1x3M+5m5eorbQl69Wgx7Z15sjtvnZ1KSOu2zcf3IClnFsf7Gzw2cADxjoR02xouENqZrgO
	T3ga40EI3qsmsvnhtKQishRB9wh6bDkY4kFlbbYg42IWQlv2Y7WPBqEXofs/3nKVQKFgvVSHEz5
	Nl+Val6rezYS8gCL8nsPFsq72WzKeRlhjoU2os7bqqGL4YbP5FvEh+MZOfEcvz792sUKmZZUNpb
	QQW36bRdBsUoWS34L+WBvTo1zcRCnhup78TjNGqLgNw==
X-Received: by 2002:a17:90b:3811:b0:3b3:fe22:273d with SMTP id 98e67ed59e1d1-3bbbb7d25aemr18065984a91.41.1798507922998;
        Mon, 28 Dec 2026 17:32:02 -0800 (PST)
Received: from localhost (32.16.125.34.bc.googleusercontent.com. [34.125.16.32])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm44145707a91.14.2026.12.28.17.32.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:32:02 -0800 (PST)
From: Chia-I Wu <olvaffe@gmail.com>
Date: Mon, 28 Dec 2026 17:31:39 -0800
Subject: [PATCH v2 1/5] firmware: qcom: make PAS get_rsc_table optional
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
Message-Id: <20261228-mica-adsp-v2-1-4605bb83dce9@gmail.com>
References: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
In-Reply-To: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
To: Sumit Garg <sumit.garg@oss.qualcomm.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Srinivas Kandagatla <srini@kernel.org>, 
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, dri-devel@lists.freedesktop.org, 
 linux-remoteproc@vger.kernel.org, Chia-I Wu <olvaffe@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5463; i=olvaffe@gmail.com;
 h=from:subject:message-id; bh=0a7BW1k2as088lW4wGdpln85CmPWVbuWEsQCbhkIqMw=;
 b=owGbwMvMwCV2uuv6dHcvAWnG02pJDNnGvH231ivo5Pw48Syo+PYsmfVuN2oe8+x9mrjlTsRJZ
 47T/k3CHaUsDGJcDLJiiiw7lT5/DcwovHxHuHEdzBxWJpAhDFycAjARf3FGhmt39s1c3jfDUSb9
 detUY/7Q8Ncuu17Nj+477eBRe1lceBUjw+2TOsdENWRSn7bs3ZsqsJq7NdQph+PatdbIE2b/+jh
 4uQE=
X-Developer-Key: i=olvaffe@gmail.com; a=openpgp;
 fpr=8C8F791802BBB330399230F27CB6CD58BE1B6831

Make qcom_pas_ops.get_rsc_table optional and add
qcom_pas_is_get_rsc_table_available to check for it.

The callback is NULL when the SCM backend is active and lacks
QCOM_SCM_PIL_PAS_GET_RSCTABLE support. Because arm-smmu-qcom uses
qcom_scm directly, export qcom_scm_is_pas_get_rsc_table_available for
arm-smmu-qcom.

Assisted-by: LLM
Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
---
 drivers/firmware/qcom/qcom_pas.c       | 15 +++++++++++++++
 drivers/firmware/qcom/qcom_pas.h       |  3 ++-
 drivers/firmware/qcom/qcom_scm.c       | 17 ++++++++++++++++-
 include/linux/firmware/qcom/qcom_pas.h |  1 +
 include/linux/firmware/qcom/qcom_scm.h |  1 +
 5 files changed, 35 insertions(+), 2 deletions(-)

diff --git a/drivers/firmware/qcom/qcom_pas.c b/drivers/firmware/qcom/qcom_pas.c
index 7fb3eae7cedd6..ebf3df9821e72 100644
--- a/drivers/firmware/qcom/qcom_pas.c
+++ b/drivers/firmware/qcom/qcom_pas.c
@@ -178,6 +178,8 @@ struct resource_table *qcom_pas_get_rsc_table(struct qcom_pas_context *ctx,
 		return ERR_PTR(-ENODEV);
 	if (!ctx)
 		return ERR_PTR(-EINVAL);
+	if (!ops_ptr->get_rsc_table)
+		return ERR_PTR(-EOPNOTSUPP);
 
 	return ops_ptr->get_rsc_table(ops_ptr->dev, ctx, input_rt,
 				      input_rt_size, output_rt_size);
@@ -327,6 +329,19 @@ bool qcom_pas_is_available(void)
 }
 EXPORT_SYMBOL_GPL(qcom_pas_is_available);
 
+/**
+ * qcom_pas_is_get_rsc_table_available() - Check if PAS resource table
+ *					   retrieval is available
+ *
+ * Return: true if qcom_pas_get_rsc_table() is supported by the active PAS
+ * backend, otherwise false.
+ */
+bool qcom_pas_is_get_rsc_table_available(void)
+{
+	return ops_ptr && ops_ptr->get_rsc_table;
+}
+EXPORT_SYMBOL_GPL(qcom_pas_is_get_rsc_table_available);
+
 void qcom_pas_ops_register(struct qcom_pas_ops *ops)
 {
 	if (!qcom_pas_is_available())
diff --git a/drivers/firmware/qcom/qcom_pas.h b/drivers/firmware/qcom/qcom_pas.h
index 481343669e1da..12d535fd32179 100644
--- a/drivers/firmware/qcom/qcom_pas.h
+++ b/drivers/firmware/qcom/qcom_pas.h
@@ -15,7 +15,8 @@ struct device;
  * @supported:			Peripheral supported callback.
  * @init_image:			Peripheral image initialization callback.
  * @mem_setup:			Peripheral memory setup callback.
- * @get_rsc_table:		Peripheral get resource table callback.
+ * @get_rsc_table:		Optional peripheral get resource table callback.
+ *				Backends that do not support it leave it unset.
  * @prepare_and_auth_reset:	Peripheral prepare firmware authentication and
  *				reset callback.
  * @auth_and_reset:		Peripheral firmware authentication and reset
diff --git a/drivers/firmware/qcom/qcom_scm.c b/drivers/firmware/qcom/qcom_scm.c
index ee2d801892b0c..7771610401e6f 100644
--- a/drivers/firmware/qcom/qcom_scm.c
+++ b/drivers/firmware/qcom/qcom_scm.c
@@ -1014,7 +1014,7 @@ static struct qcom_pas_ops qcom_pas_ops_scm = {
 	.supported		= qcom_scm_pas_supported,
 	.init_image		= qcom_scm_pas_init_image,
 	.mem_setup		= qcom_scm_pas_mem_setup,
-	.get_rsc_table		= qcom_scm_pas_get_rsc_table,
+	.get_rsc_table		= NULL,
 	.auth_and_reset		= qcom_scm_pas_auth_and_reset,
 	.prepare_and_auth_reset	= qcom_scm_pas_prepare_and_auth_reset,
 	.set_remote_state	= qcom_scm_pas_set_remote_state,
@@ -1038,6 +1038,19 @@ static bool qcom_scm_is_pas_available(void)
 	return true;
 }
 
+/**
+ * qcom_scm_is_pas_get_rsc_table_available() - Check if PAS resource table
+ *					       retrieval is available via SCM
+ *
+ * Return: true if QCOM_SCM_PIL_PAS_GET_RSCTABLE is available, otherwise false.
+ */
+bool qcom_scm_is_pas_get_rsc_table_available(void)
+{
+	return __qcom_scm_is_call_available(__scm->dev, QCOM_SCM_SVC_PIL,
+					    QCOM_SCM_PIL_PAS_GET_RSCTABLE);
+}
+EXPORT_SYMBOL_GPL(qcom_scm_is_pas_get_rsc_table_available);
+
 static int __qcom_scm_pas_mss_reset(struct device *dev, bool reset)
 {
 	struct qcom_scm_desc desc = {
@@ -2846,6 +2859,8 @@ static int qcom_scm_probe(struct platform_device *pdev)
 
 	if (qcom_scm_is_pas_available()) {
 		qcom_pas_ops_scm.dev = scm->dev;
+		if (qcom_scm_is_pas_get_rsc_table_available())
+			qcom_pas_ops_scm.get_rsc_table = qcom_scm_pas_get_rsc_table;
 		qcom_pas_ops_register(&qcom_pas_ops_scm);
 	}
 
diff --git a/include/linux/firmware/qcom/qcom_pas.h b/include/linux/firmware/qcom/qcom_pas.h
index d80aa2b43def8..1d922826e612e 100644
--- a/include/linux/firmware/qcom/qcom_pas.h
+++ b/include/linux/firmware/qcom/qcom_pas.h
@@ -36,6 +36,7 @@ static inline void __iomem *qcom_pas_ctx_map(struct qcom_pas_context *ctx)
 }
 
 bool qcom_pas_is_available(void);
+bool qcom_pas_is_get_rsc_table_available(void);
 void qcom_pas_context_init(struct qcom_pas_context *ctx, struct device *dev,
 			   u32 pas_id, phys_addr_t mem_phys, size_t mem_size);
 struct qcom_pas_context *devm_qcom_pas_context_alloc(struct device *dev,
diff --git a/include/linux/firmware/qcom/qcom_scm.h b/include/linux/firmware/qcom/qcom_scm.h
index 48e627079e978..e1d08a062729a 100644
--- a/include/linux/firmware/qcom/qcom_scm.h
+++ b/include/linux/firmware/qcom/qcom_scm.h
@@ -60,6 +60,7 @@ enum qcom_scm_ice_cipher {
 #define QCOM_SCM_PERM_RWX (QCOM_SCM_PERM_RW | QCOM_SCM_PERM_EXEC)
 
 bool qcom_scm_is_available(void);
+bool qcom_scm_is_pas_get_rsc_table_available(void);
 
 int qcom_scm_set_cold_boot_addr(void *entry);
 int qcom_scm_set_warm_boot_addr(void *entry);

-- 
2.98.0.rc2.307.g244b56dba8-goog

