Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798144315;
	b=E9iS9LZGecavLrT/t1E2mIhR/2/cxPVHXhTvkg6W2DRnqYaY4ASod1bgVpV/+IxB6fha
	 mW8Eha7vddEijQLNx1FxLiaWpLGd+O67uosdDPaIIaa7CGTU3yaS33eSRpLGp04foO5Fg
	 PxGHxFHlQCJv7aE1Wia5D1eZnkZRdKi4OiNvVH5JVRqH/0XF34/xyK4AoZhP5jpLI3Bc3
	 rN3RMP8D1qb8+At61Z3u+KpMTpkJerg99VYN5slH0QHYM8U/qCyF0z1ZWeMwVuRK34HAX
	 jcJcDZiF++MgClECzKN3lPJuROYgVuXCLpiUTCwukIUfrwUoqb/vAxvlLwX/IMnIHqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798144315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=kkLV1iVtx66/Xf4V8YMzgwRtt0w3C/NVnYXrj/hDwFw=;
	b=po49s/5DAYoE0VgPFajVaKrjzXvmkXODgIXEGXO5NDWlU63OdiZl4qENVxSPOnhv1XJy
	 3WOmwLgCsp71t/gkKzwjXm49Z1YhlPXprftTZB5nrKssrjxst2Ze1K0utlRmkHNWslUGL
	 utKRSDf0zB2isDJX1Jk+fg4PK+yHw0Zqe0KkRLsjtv8AW9hcPN/kRwomc2/DJKAYgnzza
	 3tEHf3Te7avb2NnXY7pzIGTgqylAKL9AVnMjfWcbGwmPq9AaXBASOS93vrpFVAy5srAor
	 +8y3rJp9yATeLXaQW7hdWTzEeZxH2leUb1Y+yf03whhjmJYNjgC6NCVHjf0FXNilAkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pOZaNr8O;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06CD2606A321
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 20:31:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06CD2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pOZaNr8O
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce3fbd1c7a1so1424993a12.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 12:31:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798144314; x=1798749114; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kkLV1iVtx66/Xf4V8YMzgwRtt0w3C/NVnYXrj/hDwFw=;
        b=pOZaNr8OUvJSexxKGWMVp91lJALr4MPSyWA07wmyGDOo1BXxwG0X0WUpv4mpcN/JZA
         c9KuWRNuMWl8ZWoI1zF1y0lJf195Yye4uVjPXS4Vs18XyY+c1Lhl2fPfPk3ox4SHKwiN
         WXdt1xRqP3r5X+Gr3bVR9tADpF7RhvWnt+JF8/0YbTf3hqvi4Y6TzMi1iikBAKGeG01K
         BzmsbeBjZXh9QXz2hjC5zYADB//DIUYzofjhd+5AYm3tU2+7CKyCGePnp5x/wtdbDYx2
         PNS+U2omb3KLVqMGH5H7fL2mvOEBuTUjW4PrSh2hgaiWNYeTmBJZPu27D6lN3h7exu/C
         ClTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798144314; x=1798749114;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kkLV1iVtx66/Xf4V8YMzgwRtt0w3C/NVnYXrj/hDwFw=;
        b=Ul3K/SxNKfnE9Ci+w+2+dY7I7nqhO1NuiL9WrW0+V4YaeaDdYxhbiYaPPHAmnxPZ/F
         pQbsePttpiB2X5nzUrFVmRpwVZaAa68Pq27Q5dkt5NHQXjF0zuaPZ9v6bFvOYE2YYOjk
         JAzRkI81oCzu6mrdy7MX4jbbXxQVuoFmyXe8ym0rBNZwRXfApVpjXSXHZZWiTjpr4qWz
         WUpCYDFguH0q+X7q5YBCaKVBBRKvnAQL+c1ucLvASdV6hXYbFosZtmOK6/G2vxghmYPb
         Tr9wTizZwc6Q+b5rdDYv6CnKRQW6Ta02TVtYP3MWfyA0iIMLE7ugZxpQRXrVgIQcNC4f
         ILFg==
X-Gm-Message-State: AB4q+uH2HRF8htnQxGS9Rn5bpxKk9yu1jpEl6dzpHq5PjjS+k/Hsa7GY
	YhlMfrhfObA8L2kIU6fOdxzmei08FnGswhaTtFglRJMVMp5CqLqK0zrE
X-Gm-Gg: AZFdTZdjsPU6IGVoBbtGFAOn2xFYKG5rUGOSCKH43KFd1b4dfFgsqqJIB5YMicTXfUt
	PC9eVny/bYZuMKOj613MPJBncUiRFRQNDWdeob37YHMTLOGHtqt7MMFbySsPIjozY+o8KBy6ThR
	156qFGbx5ntqbwsrN/J4ixX7WdVIaiaSrTrDxAv4OJO0ontybcaLCkQeyczQShc6E9jDtnrTHQU
	/FDDBQZceJ+Lz8F6dbK3vp+IL8hfObx3E1QwtVVpy96K9Di5t57HhxDkQe95LB6pTirqDJ+B7Ax
	BbBr+l9eoXQC8zM2zps/yu5m0p0HPVZvT9RwDgAVolkFRAx+TWuggOHzOsQ4FJPn6KMFMfDeJgh
	Lqi9a7veIeZy+DaxRROqLD0WB5ovS9nhlhkJ+lMjFtSRhfoXlhR7cYLRdQNpV5uoLXowNA1SixN
	pZ6Eh3dyMIJU6TERCQX8qWJRMZyARujXhk026sngbIWpRsZlnuQHmVI1QnfidX5U+9VzkpNMVch
	9QSID8Y6DcgkKmfZbo2JBWvt2ldoi6rTzncLQRW3K6CoGeq+0frBqg8Q8dfHNFoQ4ZoQ0YqVaGe
	qxNXpw2ZwEjUzuj2OI0ZGia31H76OQBi+apjSyHEg3rvG4/Lm2zVkMXoHv89PmlvL96TCsqFTo1
	C2yGc8WVM5do/D1oICFOiHV3FX1oTvypPEyjHtzv0mTBFUt8o5mJWL6pfNmt9Ng==
X-Received: by 2002:a05:6a21:8a8b:b0:3e2:13e9:fbdf with SMTP id adf61e73a8af0-430dd613ea1mr9173555637.35.1798144314315;
        Thu, 24 Dec 2026 12:31:54 -0800 (PST)
Received: from localhost (32.16.125.34.bc.googleusercontent.com. [34.125.16.32])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34aec5sm14079132a12.22.2026.12.24.12.31.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:31:53 -0800 (PST)
From: Chia-I Wu <olvaffe@gmail.com>
Date: Thu, 24 Dec 2026 12:31:42 -0800
Subject: [PATCH 2/3] iommu/arm-smmu-qcom: use identity mapping for X1E Q6V5
 in EL2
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
Message-Id: <20261224-mica-adsp-v1-2-798e8b7f7390@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1653; i=olvaffe@gmail.com;
 h=from:subject:message-id; bh=mXynNJqGm0W9qK85W7tcnMGxF6M2TTUMRGYrKSCAutI=;
 b=owGbwMvMwCV2uuv6dHcvAWnG02pJDNm6jaaNqxvTvlVJNzeJ1Ngxtk9JnHVnwhU/qb4nKy5rt
 tq5T5zSUcrCIMbFICumyLJT6fPXwIzCy3eEG9fBzGFlAhnCwMUpABMJfcXwmy1x/3PXlYEpD1ad
 nL8+dX7ZvWsnls3jXRUqujBOvtzs/nRGhq5ZD6Wm/TDNVvp84OaanR4ZE1i0Zj7LNXv679Viicy
 H7KwA
X-Developer-Key: i=olvaffe@gmail.com; a=openpgp;
 fpr=8C8F791802BBB330399230F27CB6CD58BE1B6831

When in EL2 but SCM lacks QCOM_SCM_PIL_PAS_GET_RSCTABLE, we have no
choice but to fall back to IOMMU_DOMAIN_IDENTITY.

Assisted-by: LLM
Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
---
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
index 583bd58fc7b5c..3a743ce3d89ce 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
@@ -436,6 +436,12 @@ static const struct of_device_id qcom_smmu_client_of_match[] __maybe_unused = {
 	{ }
 };
 
+static const struct of_device_id qcom_smmu_pas_client_of_match[] __maybe_unused = {
+	{ .compatible = "qcom,x1e80100-adsp-pas" },
+	{ .compatible = "qcom,x1e80100-cdsp-pas" },
+	{ }
+};
+
 static const char * const qcom_smmu_500_tlbival_errata[] = {
 	"qcom,eliza-smmu-500",
 	"qcom,glymur-smmu-500",
@@ -617,10 +623,14 @@ static void qcom_smmu_write_s2cr(struct arm_smmu_device *smmu, int idx)
 
 static int qcom_smmu_def_domain_type(struct device *dev)
 {
-	const struct of_device_id *match =
-		of_match_device(qcom_smmu_client_of_match, dev);
+	if (of_match_device(qcom_smmu_client_of_match, dev))
+		return IOMMU_DOMAIN_IDENTITY;
+
+	if (of_match_device(qcom_smmu_pas_client_of_match, dev) &&
+	    !qcom_scm_is_pas_get_rsc_table_available())
+		return IOMMU_DOMAIN_IDENTITY;
 
-	return match ? IOMMU_DOMAIN_IDENTITY : 0;
+	return 0;
 }
 
 static int qcom_sdm845_smmu500_reset(struct arm_smmu_device *smmu)

-- 
2.98.0.rc2.307.g244b56dba8-goog

