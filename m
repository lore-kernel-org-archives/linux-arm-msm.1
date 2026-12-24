Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798144316;
	b=NcYtGxOLJfxt9vbIfPhiEZaYd9f6zx4i5yMM5tNemf5ZqXIeLSs+o71aC696CMMteqAM
	 u1VfG2g2cOJp27Qj2UTwaCkipKS2npwxRyNYLmnZ1wdh8cFVr360zoiBQ/MogzzxSXEPN
	 1F9QceudCb2N8VaOoDFHJKlAP67S+g08aZuPRBJmSxsXi97VHSqe36aZp3DFwjU+sN3xc
	 Ur+GGulBZBveG3ejA8FPfJur0QIffgKIlL1qNiwIooM7ZiWCTSBpwIs00c5NQDxrWETPd
	 F2ObrDjWh05D5qgnWi1cDMXGHsdP3XJ31sh5FVdJ5vGOPQ+/TkpGPX4OjAxEN5BEhRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798144316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=NjZFLDrEyQR6bhePtETK2xkZM+GS4kGtZnybPp9fkwo=;
	b=g0kOIeqEJtO/TN6qaG2TPIjiHfG1+yXtAx53KC88faMSzlIgVqe0jGp9b0On8mN77eSu
	 Y6HpdZOMoVluZGYP1lwZfYlBiC8cM4afKHrbQls+asq573KAH7hvE4ogXPArVzBlziOMk
	 vuz3o2TAu91UIdyXVVTPlz1oiQBxHp/Gx4opkY1UUu4V2mfjKgLBsSKv49Q60G3FcoeoR
	 ALk0i28loveJX1BDSlv524lDHbeZ2g2/t1dwjWSjnkHU1ElgjMPy7pgNtkZj8pROvI2nS
	 cdgrD5SnItm/uVT29DqRisrQeeH0G5Y8S/IBJEAp2yZwY0MW9fvN7Vu3aIQgqYMJgAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hc3Vk4H+;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEEE2606A321
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 20:31:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEEE2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hc3Vk4H+
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b9c0600071so1918134a91.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 12:31:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798144315; x=1798749115; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NjZFLDrEyQR6bhePtETK2xkZM+GS4kGtZnybPp9fkwo=;
        b=hc3Vk4H+2+lN8GtFlH3WQ2rxZVRsbOJhJCz6wcSkK3wriV/pnI7O8+AummNPyxa9Be
         rPhdenRmzGm70Q2sdodk7Ajn5utKdwaWDQ3wfxmzocLSLHfuy8swZUOhANdjxv+J5hMj
         hpvqBrg4CdMpdH21a7hZDLltAsPRJeWMGxLyCxizFc4oIiTzg2iXpVUXWfcAa/akgt6X
         vNxdBLF2/QQLXkLgfaKk15C7m/FhiydSqUdy7JN/AIJ2BxqDbT93/tnHhkFmR38KKjTp
         UfNkooBsAfZipS/6r2VjYoTg3efTJ1P5bIiyOkhPK9vLgMVR8TxYdKIyrYLCMAWLEwf9
         U5KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798144315; x=1798749115;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NjZFLDrEyQR6bhePtETK2xkZM+GS4kGtZnybPp9fkwo=;
        b=UtCV21iyIczd6M0ZKaNCT+8Rc2LI/YhrdOT/Z/jO1F3QO1VOWA+Y0r9nyzPdaZH5ui
         WqOtF+lWJ9JRbCS3eTCJpbEgAWiz1tCi8FINlZliXGpr/c39gZcktrkXFEKAn8PxIXaM
         omEmCmaQvMOtyh5AgcLcGVpE7A7LrAaHxIji1AWQluxy2dhFsoPBPH5OJavGemaI3Q3p
         EKKODOOx3Qw3Ghxgqfqmn4yqRouG2JNaDWTSyZ4Ibu/nJwSDW/yPDPW57hl9W5lpKi0Y
         SBuUTtv6jLRiF45xA1bud7PcE+hiTYvKO0EFxthd85Wb0gFDi91P2UKtoXT32HiFddbT
         25XA==
X-Gm-Message-State: AB4q+uF4lvadtEgOkFIhafClFYMAFw5o43lHi9rPwjU0sRikgmwpNHv5
	iOXA5kerbZBDn04trGqNlHY/SgqO1xIEWXQJ5dpqBhfQzTmljcQTbikb
X-Gm-Gg: AZFdTZcMQe27nqPDpovJUdvFqwxs6u9oooHb3LDWKnIz/GfPBrBeFTLx18GqRCe92G+
	kghQ3SKhaJb1Hm7Mkl8EOloDFTEwNKqTW4hOFUJn26zhNNGBDPdEpndxu5u0o2Q/ZZXxEzaNS1y
	RxnFDCCT4FMwhlacP44hfx1n6NInmvYSSgaVJoLQsGKKrw2UUfS2EEXJUCMCTYoufdoz40xi/5e
	9XNgevxtYkws4F+2KWyZWWZlCoSypFm3HydrDqZAwCbDyF8qhm/co752HXrGOskSx52ddSRhVCh
	eeFSqiDOTuWtMimA0Bj1JGM4Hgrs7LWsYTlk60zvFYqoTd7wbaApVQpbLUalJ4Jzs5qnU/oElLU
	wOJOL+w2uNAscMEHzvFUyez8wCdERXp+3SN8LQs2xcNY2arbVzUd7VW+e0logxA9E0hdhimBr8j
	HTqfq6Zxfd6qI7Of/N7zYHlDsWP3KWsS4G4Ca4M9MpswpVgWqJtGHKsz9X6VxZG/6UXLoGketQf
	cOU7supcfiUL9OHxrKkxuA0MoY0DvOpSqUd9XcsFa47N0PaANV8EBRHTgjHvDR7G56qe36edvcI
	2LOGAsVT3J6inOZYOpHzeuxMLYLjkj+L4+8XLIrgEahtU2xeV3Xa4rmB9pCr7/P2tgwnnWdz+II
	bvOYNfXSrazN3P04yXlzR4x1SJY+C/2ajgAunQL9F
X-Received: by 2002:a17:90a:d00d:b0:3bb:96bb:d149 with SMTP id 98e67ed59e1d1-3bbbb7c653dmr8797196a91.37.1798144315312;
        Thu, 24 Dec 2026 12:31:55 -0800 (PST)
Received: from localhost (32.16.125.34.bc.googleusercontent.com. [34.125.16.32])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd376a0c2sm13457009a91.13.2026.12.24.12.31.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:31:54 -0800 (PST)
From: Chia-I Wu <olvaffe@gmail.com>
Date: Thu, 24 Dec 2026 12:31:43 -0800
Subject: [PATCH 3/3] remoteproc: qcom_q6v5_pas: decouple has_iommu and
 use_tzmem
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
Message-Id: <20261224-mica-adsp-v1-3-798e8b7f7390@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1888; i=olvaffe@gmail.com;
 h=from:subject:message-id; bh=Z3Ai9yLDhJmIcfoqp8cN516QdzJUUxSDLX3Glpz9gLA=;
 b=owGbwMvMwCV2uuv6dHcvAWnG02pJDNm6jabRDVWKWXxP0iL2VFjPTpnhMcEoU/9OiKhgZsqpr
 6lmM706SlkYxLgYZMUUWXYqff4amFF4+Y5w4zqYOaxMIEMYuDgFYCKxXxkZNiask9JKzNt/+cq3
 PYI/ZE3/cKp88VUQ3T3Dc3/My29OkowMtzm+MYvu8Nd6k7vYd6604Zx2EZZLx7WMDBNFeM3r2hW
 5AA==
X-Developer-Key: i=olvaffe@gmail.com; a=openpgp;
 fpr=8C8F791802BBB330399230F27CB6CD58BE1B6831

rproc->has_iommu forces IOMMU_DOMAIN_UNMANAGED. When there is iommu but
the domain type is IOMMU_DOMAIN_IDENTITY, we want to keep use_tzmem but
clear rproc->has_iommu.

Assisted-by: LLM
Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
---
 drivers/remoteproc/qcom_q6v5_pas.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index ff2483529d739..eda35ee2ed6dd 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -914,6 +914,7 @@ static int qcom_pas_probe(struct platform_device *pdev)
 	struct device_node *node;
 	const char *fw_name, *dtb_fw_name = NULL;
 	const struct rproc_ops *ops = &qcom_pas_ops;
+	bool use_tzmem;
 	int ret;
 
 	desc = of_device_get_match_data(&pdev->dev);
@@ -948,6 +949,18 @@ static int qcom_pas_probe(struct platform_device *pdev)
 	}
 
 	rproc->has_iommu = of_property_present(pdev->dev.of_node, "iommus");
+	use_tzmem = desc->needs_tzmem;
+
+	if (rproc->has_iommu) {
+		const struct iommu_domain *domain =
+			iommu_get_domain_for_dev(&pdev->dev);
+
+		if (domain && domain->type == IOMMU_DOMAIN_IDENTITY)
+			rproc->has_iommu = false;
+
+		use_tzmem = true;
+	}
+
 	rproc->auto_boot = desc->auto_boot;
 	rproc_coredump_set_elf_info(rproc, ELFCLASS32, EM_NONE);
 
@@ -1022,9 +1035,9 @@ static int qcom_pas_probe(struct platform_device *pdev)
 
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

