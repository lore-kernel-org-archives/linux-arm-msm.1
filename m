Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798144314;
	b=xxUvHLP8ipjJVXhW9ZYbCqvEHWkTTJY2OXLL+RqPBiaJFvSVl+Jvq/vYgE7TVAtfr+EF
	 j5ar+LnnGK9a4i1B8emFZtOl1/uSkD1hYJfTsJg8bo7IuJWCDKbBCMhtnE4se5iqTh4or
	 ASeMNV/LzxYKYtuvZhpwp6dHHy/iXJZTq8DTEgy8x/8q9pGFeb9oWIsK0gEhyrwhna6rT
	 nazB60Rw9HCCP2FQp6Qt/+e/yDWtc2RKRGXqV34mB4QoTCWOcv6f4fM2RyTDchhYne1XV
	 Ts9YWyCLWcYPlzR2xILzmOP1lAMasZku2RcdwdWzAQgqPNe20bxsyBaKUsHSsxcF94Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798144314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=ptY1n5lii72N0978cNBJQHxXClSSTBfkS+m/uB6NW+4=;
	b=ToAjI4UkxnYkyYgeQyIvKXCJRkDfHOs9BOvN349D+MeXSl/IGAu7dGw2sP63ohfhqvPt
	 xc71AqAhb5uuNl4zmlGwbLxCcr6lN81JNNK8vn2YHNTffdh5NNDifKMWG4AUEftVSdtSo
	 PrhAzLThaxg6kf/hhJ6cE7Mm0RDQ6Jy2hEaLx64d7WAB/vN6fmUw0ltKFk8oKc/ocFbwj
	 MCqJNp1vYPH2MAz71AKS8hpOPsmYn6tPvIr3JZPj4zJR//mXae7Pejs79zO2VtFmt4lkk
	 VUNn8CO57EJGahVy1QdAxTIiKedHvYCyDej0Dn1QA5TexYxRuGCqJKeaypVkJBuitVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mLTvyEBq;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04148606A327
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 20:31:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04148606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mLTvyEBq
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f776e574d7so25055325ad.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 12:31:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798144313; x=1798749113; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ptY1n5lii72N0978cNBJQHxXClSSTBfkS+m/uB6NW+4=;
        b=mLTvyEBqMhFxBwG/F4uLtlfO1rWDDM2jOvs4apsmjemM6Ha0/e0M4JZkHP6nz6rilL
         nwz4DFeWcfX6Zq+4S8HgnbvMd9rolproPeFNJa143f8vNODjsAtRx58H05Idd+3zjEWg
         uZ7hbAnlN038NK+SEKIWI+ur9jGEPNreIphLbgWfW9WPXJPEMAdrSdQTjMPS+u/lFcwb
         5vv9/M/mq8u9B6moRcB81IlUG6e0i7Tjv/thZrHWPI3y9SIfOIuNb2oW/sepZA2+soVh
         9jKn8F3ev3TX3rmgP5fzGgRosvQmzhgyVjezCF30okYcfn8ailGGjLVm0vg4PrWcOxzj
         0Whg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798144313; x=1798749113;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ptY1n5lii72N0978cNBJQHxXClSSTBfkS+m/uB6NW+4=;
        b=W6sPomYErYW4BLgsLJxqO1wuVqQKAmhin8Bq6oS+mN4sEE8Xx/fQC0UFGBFZL0Eekp
         VNK1lQG8DpkYTNWU6CrIIZnySrs1cj/2zliPYpuUtL7CpL6en+H5G+sPz+MXGOCqnmtM
         dwMAo9R/eYSO8UiHFA35EhOUDamhdD2d+i5XTh8UcEvyjg5CE77+f/5WRImAvLAeHO3i
         olQWhw619s3BY0BT/oX0Rhf2/huUNStpnnHeU0HWzTKDzNOh0R6TTUHp8akIPJ4F+WRO
         lamynpHX4FUgCkZJGX4bGS/l7N7rnVGteqaysEHXVgZcyTqlStqN6vmQxdAvmyOc8jVV
         tkYw==
X-Gm-Message-State: AB4q+uH3GdhW+sqtlV8eurGBHRRa4g8Zl/neczyiJEz64toj4lUpTMwT
	4JP26NTDKvgMm/rfpbHa7u5+OrYz5t8GxOHuqn2cn6sKEplIDwptHdQa
X-Gm-Gg: AZFdTZfdkCgttNGzVoL59+yWmJlSXxqDUBleS+PnOav2H1NS0gw7totxpcDcLvZXr3D
	lXzbPtXvVN7y2rd9ChzySupY/7S2i4IgSfhpfxKB/k0tr8IEnG5P/nskykDaqeqOqCMSrZKZyS8
	JfZlpfURNAm18wcwkVZVsYPHLoqzvrU5mlJLSTgY7b8IGv/a+u6aZGJz6qjI5Dv6eexC0ak8dKo
	NeSuHVodM4+XYdKuYAomvzB/TFGQsRd4k49rFxydWUrPUMcpxOkdiZE4wyacZRp0ZzypKLgxFnX
	udJCguFa71CRAfq5/Nv+BUhyqQYoFo/AMF5bUtGaCM8hlPFvLCvgaBJ2hjvCykIiO/cPVjdfoR7
	PUqIedf06P6f098n4n1WgIpE3WE2uH+iuxJttWqP8n3SjybIHwI2449EawjxWjXs+Bd5WvBNdEF
	yHXSARFnV2O77RBa+F6fk6nspHdaM8s746g6NbGOCNfD0B8PbKtGM4SOx2r4iykLNgfmgVqBKuc
	jyLC2rN0t5Zi1zgGK+lCy5b4ZIcFFb0VKLEgR9hlcqnrJ8XyMK2DDwt14XTrgEBJ2JoYuNtQMX+
	42+L3L/zm++QKCX0Xu1CFijD0GMHqLSeCM+xl0ZPHYgpwGes0zZigTnQeSDNK4X9mQCiXfEGcnX
	cdaNP2keHoND8/l3o8qs33dzHgjPPHNrL3JcTdgvb
X-Received: by 2002:a17:902:db0a:b0:2ef:f656:2dc2 with SMTP id d9443c01a7336-2f7721278c0mr98012425ad.31.1798144313331;
        Thu, 24 Dec 2026 12:31:53 -0800 (PST)
Received: from localhost (32.16.125.34.bc.googleusercontent.com. [34.125.16.32])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f712e37061sm105409275ad.16.2026.12.24.12.31.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:31:53 -0800 (PST)
From: Chia-I Wu <olvaffe@gmail.com>
Date: Thu, 24 Dec 2026 12:31:41 -0800
Subject: [PATCH 1/3] firmware: qcom: scm: add
 qcom_scm_is_pas_get_rsc_table_available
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
Message-Id: <20261224-mica-adsp-v1-1-798e8b7f7390@gmail.com>
References: <20261224-mica-adsp-v1-0-798e8b7f7390@gmail.com>
In-Reply-To: <20261224-mica-adsp-v1-0-798e8b7f7390@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-remoteproc@vger.kernel.org, 
 Chia-I Wu <olvaffe@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1774; i=olvaffe@gmail.com;
 h=from:subject:message-id; bh=/BVYqtQLKIPQumewPFFq6fb5WcXgzOIqilnzMmsTQjk=;
 b=owGbwMvMwCV2uuv6dHcvAWnG02pJDNm6jSZSbpf5Nikvm8awSCHkVe0n7vt85gkPw343H75ud
 7n5zumAjlIWBjEuBlkxRZadSp+/BmYUXr4j3LgOZg4rE8gQBi5OAZjItf8Mf8VvFtj4nLwjcCRx
 RsC2Q8V3Xny3ZfhW5h0dKp4Qm8hyfS3DP12fM5xJvkr72CdtY2wUFJvzzEnn5lWXxsgnd833GE2
 azQgA
X-Developer-Key: i=olvaffe@gmail.com; a=openpgp;
 fpr=8C8F791802BBB330399230F27CB6CD58BE1B6831

When QCOM_SCM_PIL_PAS_GET_RSCTABLE is not available, we might need to
fall back to IOMMU_DOMAIN_IDENTITY for iommu.

Assisted-by: LLM
Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
---
 drivers/firmware/qcom/qcom_scm.c       | 13 +++++++++++++
 include/linux/firmware/qcom/qcom_scm.h |  1 +
 2 files changed, 14 insertions(+)

diff --git a/drivers/firmware/qcom/qcom_scm.c b/drivers/firmware/qcom/qcom_scm.c
index ee2d801892b0c..1da2bc5544243 100644
--- a/drivers/firmware/qcom/qcom_scm.c
+++ b/drivers/firmware/qcom/qcom_scm.c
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

