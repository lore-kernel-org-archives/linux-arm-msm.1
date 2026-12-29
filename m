Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507932;
	b=TfP9s9ZrBwdPzwbdHS8gmnuD0jdwd+YnrawWbKDRhMfCwY+xRqS1jtfqeYS1ID1+XKer
	 Nbz7qxC4qkG44vD60MLGZtLDPUMeHNyYaTbz43abXVDGcUopxFtM74Cbi8mZeXW7sRXni
	 UB9uewGe0RRmNmAI7aOyT1mdRwzcJ7+KqTH3PWu8tUOcfTr/q8Bi/HQBrNd9sAUF5m/JM
	 Hp+wf4CTZ1NXwQ3KYfpQF2gLezt8HeF+s6E0duwqq3jHL4HXubBK4wZ65mJb5J2gesBnW
	 5qJISnVovzTMgU59WGna3MsvKyco6OQ7bpsoMEAvMeV5z/T04jEngz0wWGCjN1efyyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=qO0KLDmWYoLku+EMyFSJxSpP+DyMgIly20ZsndMFuF4=;
	b=Tm9lPaucGD620icdsHOEWJpLsfLLh69h37WslddFRzZQlHHfQbTwi93u2V1P5v/y4jz/
	 ZYkdhOcxGzxmc+F/ZPsjSwzqFSQv/6FL6RAExWf2bUPzGMQtz9Cvb+YtumWk5LE0aFW+g
	 Cfyodm3EPq1eOo5rEVYmymwZn9vvH9RpiNkOroPAwA0Kce3xG0AtJPcLUT/CF+3Z5qPEI
	 dOuLF8joGjTizjCatAqMsXwuXL8CYfAf21Xd0de+vtFwFboJFL47QEDdZvvAnGgmA7GtD
	 8cSeiqEhBr9R/hUhtN90NWaQ8MZxvqL2ncAIGRUyzWVL7W1oD5I+oJ4SB30idduhZjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lJeDqvqp;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F15F606A683
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 01:32:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F15F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lJeDqvqp
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8f22cb83019so2725719b3a.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 17:32:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798507932; x=1799112732; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qO0KLDmWYoLku+EMyFSJxSpP+DyMgIly20ZsndMFuF4=;
        b=lJeDqvqp5eMfMLavVbceRadzC+aE5jkAuIkneP9+ZCDWj+9RnpOukdp/6F/60fy1/C
         3YRSI0fAwamkU3kCa+3AzsH0G9OOApx1GRZheJnEBDgb6V7WK7jISDqRrWWY+NXyGHcb
         bb9Re7/t2gL03fj7QbO7ZySdWQbj8BJOg/9SF0z4ASNoft/R6zMNxyzIG0h97DLM0rw9
         r2bGBZ1hnO15YzUOzezOsddRUjSKjMOb2XsnA6vZyq01yKAuZRDB2ySnCVQQ5kkAfQuw
         k/rVFTH1fLiwYCl52n5CiD/5S/POE/1oltLIPeHDWRqzLstH/W8WBAJBpDId3pRKH5/I
         E90Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798507932; x=1799112732;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qO0KLDmWYoLku+EMyFSJxSpP+DyMgIly20ZsndMFuF4=;
        b=BymdMmXWSmvXL3WM2GzN79uE38NkjyYZDJJxVARnJBtWNNKCO1CpE54aaoIemlv68n
         2laojXD1HvUFUc4YR73cgx3WSUyZO18N6NKshu/xjizYrSn8VY35Bqvjr2YpjRRxoUz5
         icFYuyU07F3GxR/MY8zS6m1LJ214y3i6PFlgk+tTB3biVrI83N00MfoVxKapJQX7u8KL
         t25U1W2xSPBiIGUgB5EijKVtZ3XMKdkHhwe//YkyZ2wi1XtF4aGiIVrers4IzaihNJN0
         SgE8zWnVi48Sm3+WjSR8e8PubpGmFHi5Cu5K2xL+Ni6WaZDSvfjW5gUjJ1eCxi/oaMp8
         KGnA==
X-Gm-Message-State: AB4q+uGwuWlEm9uYwpsRkILQIcGLkpUX7ZMWeaqMDxzJiX0LjwLG7tDP
	FFzn36DXk54cXWNDFjTNYQQQPwKIxKf2ciXnXbPbwhniVrt9G7kWSRKg
X-Gm-Gg: AZFdTZfh3OCa+YAqkDTRSsNki1n4GyQNVY+ijb4sYzbfLmuXXvIYJsC8S4WHuvKo/fm
	9R7i0Ba349EPH/5Er+CY0D3uft0+7ogb1rXYNZ+t9S5NTxDfaIE/2N1q/RzWT056+fQQdQejUJj
	EBCTPEe5Lzii1JBh0XO4foQwJKavbpGwenL1B5UuE52y77RV3lEJabRgdeqbdKHtVcWdyuvJbes
	obQ9n9/ldmmEWYyTJN68xykUCHsx33cX3upade/Y+z4Vu8/GZng4b4WuYtUU2FsPA6E8sS6+Bm+
	lkU/9yuqYRmi3rTiQ0vz3Kkvow71rM68aGO5sy0OLMqiLFLKPt6NvOIDntwe+Mewb32V/e1CYAc
	UlYJsvGTEuQA97iL+GpK0Qvq8vDIOI0yVeGJEh27SaeTCQKMhMcJyt50XCXW0pcFgyZnl+zmgcQ
	q0y2QCZImtJ2oSXDtMES0l9UbltIiSFWDrPSundOrk/8V+MAGidCTER2Q8KGSxdhlcSo7FGHV1t
	AyVn09FNu3yzaW+G3YROLkSBFvKT/vZy8KqP9EnSAURmlmAJXOugj5zOB6z5Rivsoz5aqpehWdB
	yJ2T2cpThiWwO2OIVy0XdYdyUKeQJMGqQZjS23In5p49MrTV1UuVX04y45VA7RmQzyZb/bS0e4v
	+jJqWwmxz85Z+XRLMILo0/eQku5a1oiEWUrLQdnmq
X-Received: by 2002:a05:6a00:9084:b0:8ef:1a72:f737 with SMTP id d2e1a72fcca58-8f274db100amr15085656b3a.54.1798507927066;
        Mon, 28 Dec 2026 17:32:07 -0800 (PST)
Received: from localhost (32.16.125.34.bc.googleusercontent.com. [34.125.16.32])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm21647584b3a.35.2026.12.28.17.32.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:32:06 -0800 (PST)
From: Chia-I Wu <olvaffe@gmail.com>
Date: Mon, 28 Dec 2026 17:31:42 -0800
Subject: [PATCH v2 4/5] remoteproc: qcom_q6v5_pas: fail early without
 get_rsc_table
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
Message-Id: <20261228-mica-adsp-v2-4-4605bb83dce9@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1812; i=olvaffe@gmail.com;
 h=from:subject:message-id; bh=ydMuu/toVjPU9OZ3qu408Mit7uoP2WHEJ/hDYsMLarQ=;
 b=owGbwMvMwCV2uuv6dHcvAWnG02pJDNnGvP3Xs9J+cr3qOKn3S61040OW1kdynZtleA7PYrnnV
 HtVRmRLRykLgxgXg6yYIstOpc9fAzMKL98RblwHM4eVCWQIAxenAEzk2jRGhgkOB1YlTMzY8MJx
 ofjmfdySSo9dD55lz/jnmhd5UHrGKSGGP3w5k98p+TBnOiam6h4VdPvNlbzrqcq8pdc45zFvsZn
 fygYA
X-Developer-Key: i=olvaffe@gmail.com; a=openpgp;
 fpr=8C8F791802BBB330399230F27CB6CD58BE1B6831

When rproc->has_iommu is true, qcom_pas_parse_firmware requires PAS
get_rsc_table. Fail early when get_rsc_table is unavailable.

Assisted-by: LLM
Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
---
 drivers/remoteproc/qcom_q6v5_pas.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index ff2483529d739..50c454ba466f5 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -914,6 +914,7 @@ static int qcom_pas_probe(struct platform_device *pdev)
 	struct device_node *node;
 	const char *fw_name, *dtb_fw_name = NULL;
 	const struct rproc_ops *ops = &qcom_pas_ops;
+	bool use_tzmem;
 	int ret;
 
 	desc = of_device_get_match_data(&pdev->dev);
@@ -948,6 +949,17 @@ static int qcom_pas_probe(struct platform_device *pdev)
 	}
 
 	rproc->has_iommu = of_property_present(pdev->dev.of_node, "iommus");
+	use_tzmem = desc->needs_tzmem;
+
+	if (rproc->has_iommu) {
+		if (!qcom_pas_is_get_rsc_table_available()) {
+			dev_err(&pdev->dev, "PAS get_rsc_table required\n");
+			return -EOPNOTSUPP;
+		}
+
+		use_tzmem = true;
+	}
+
 	rproc->auto_boot = desc->auto_boot;
 	rproc_coredump_set_elf_info(rproc, ELFCLASS32, EM_NONE);
 
@@ -1022,9 +1034,9 @@ static int qcom_pas_probe(struct platform_device *pdev)
 
 	qcom_add_ssr_subdev(rproc, &pas->ssr_subdev, desc->ssr_name);
 
-	pas->pas_ctx->use_tzmem = desc->needs_tzmem || rproc->has_iommu;
+	pas->pas_ctx->use_tzmem = use_tzmem;
 	if (pas->dtb_pas_id)
-		pas->dtb_pas_ctx->use_tzmem = desc->needs_tzmem || rproc->has_iommu;
+		pas->dtb_pas_ctx->use_tzmem = use_tzmem;
 
 	if (desc->early_boot)
 		pas->rproc->state = RPROC_DETACHED;

-- 
2.98.0.rc2.307.g244b56dba8-goog

