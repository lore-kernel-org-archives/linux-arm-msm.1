Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507929;
	b=VsC0GdkqrJcyuG9LEWWlaXhavMeohXshvu+qGFWVuVJ5jKuRtTI3Ge+sjsQX1NhP/kq9
	 D01Bo8Ow64trZuVfB3NG4XmQIcJ2o9XQEe1+gstcE57bGq14m/gOgoBmacJtotf8IkfzA
	 BDhe7m5/z3Cht3nROsPn02E4QbWgnf7HT07VLCXzq7YCf0FkxilCUONuaFTdI7lbnH/Ks
	 deAl+KFYYxWfyXR1W1ZuKXnWiCjMffwVxst3dXXYbHQ2+jpWbX9ESzFX7v3J8LGMlAQNr
	 KDDiuG6zki/50eQxp6XjyqHz4PtNvOtA2diKj9IRvFCYy3ZNAMr3WlvmDVrH48KRHRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=/TkpaMnqN6/rLrv7ivJ6FneZRFunPIKauzq1PkGmZ0g=;
	b=hme02Yt4RfoBLL18qlYI2vZyTXqSTOfI3vF7LYzKitDjfOsOv1L6MK6JNIBT9JiFHMis
	 U9BpXDHFuk5o+5B5b3ZINTpgKVMaXRUr3TVwuQqtMP3IB4VXKfM7Kj2/zm06U0KgS8J79
	 lsgbEOwRMNGAu4WgCqyQCUX09DZNmJ7qmlQBS9ygUvMsC1WPkGgOO6svjxgCBhU15JtVE
	 slF+jycWiikVcn0jic7ScZwAn5GI5bVyfSbpBIqAOuXMazMkqnRFdIlTX+jGInZgYT/FV
	 N3M8QVSNl/35UQ0bpho8IEUSeCWL8J5wgB5XLIKC5gXCEslyF8Zhky1HmSzsaX9qzmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CAaZ31gf;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4A90606A686
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 01:32:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4A90606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CAaZ31gf
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8f2ca837d99so887821b3a.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 17:32:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798507928; x=1799112728; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/TkpaMnqN6/rLrv7ivJ6FneZRFunPIKauzq1PkGmZ0g=;
        b=CAaZ31gfzriLOyJduqaFsOVmHqNKO6BxBhhb4JWGyudVFynuMb2NAU7OkfxGXmOTeJ
         RnyJU42jUjCtB2Eg0lzxRie+Zzm0a+kBLUxC+pv1ZeAatb5/fdGLQ0FV+Li6P5we2j71
         gBIRqJu/olUksmNvGvDaXmGIg2QMvGxFd2BAFIkmCZ1Y9RIRsyJvKg2MVkBOhNMC8qBb
         bFHMuViKQk8K5w1ldGLc9I36oy+MO4M9mz+w0Ob7ip6Mk2laiPJnoRNQJyb9yr5JukIB
         Ewfk5H5X8Rck8wFp0Kz2vicEfFtmp/UDfnt0fotxPyE7MSiWWSzizxi/IGA3Q624JvpN
         nG9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798507928; x=1799112728;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/TkpaMnqN6/rLrv7ivJ6FneZRFunPIKauzq1PkGmZ0g=;
        b=2O7BaALYjdCy/z4h6qUKtkU2Z/JGMkctlX1qZWr5Lt5/chWi9U0Ha71CmdQe38oeoK
         /N7ZejwnuL6vfRWSJ9NX0aSUrNywfZMpRfw6ms/p8HDQ1WX4iRBOIiiJr/8zX7KPOtQe
         Qv50PTfVvLM7W1KX96pQ91L8ACuefahfBevAGMvcf00+ZCpAJaWtStYj2GGwRZmlk+yh
         UmIF3Z0yEI6g37yKVKjhsWCgeaJQeDD91mZZbXslkxc47O+lg1FCoPTVLAwwvgsdWSQ+
         /AHfiA8yT3HsaR6yRGb1pM5x13sscFdN6CElRigOc412ZBXDPsUwR5SuOseqBC0MlUxb
         LBnQ==
X-Gm-Message-State: AB4q+uHGfco4iMqDm1pRSiaY2PDCQjFDHiZwMqF+fVwtu4FN6ZT0RXdH
	eYDf+TiSk+3mL2zitL9AeboFzuNFcMi/i0qFYNUTgjasOy8SwdkKmvEx
X-Gm-Gg: AZFdTZc76uLK7T4e3f8jtZ6eGTltgGMcgs32yhoD82uorltp7atptX8kl+1iHWMiTF5
	L5cva7XR2v6umuxiP7TU+9KVE1toe7LkTLmtjr1p5mPxpaGzkbJ1UNQ5czo0+7C4q2cBrnATuHR
	GtnCL3w4UZIkpEpV05GQL9qI2/WcTQoXq44pWZF0R6hfSVsISQKY7kJdG50ZmsZcRLS3/H5y9yF
	YAATwwACMhdVTXOPDAv2WsSja7SWT0ufgYNV6iJdVGCpqnS6tLKa3Zw8zuHpVb2ZNY6kLCxrdjE
	kt3BFE0AvEGw7NeEX0fr0d/oFl7Uk/KTG54zjEu5f7N6um38FlcU8Vm8Jz8OxDHsQy4tCoDvyTo
	G4RYjhOwfZPgBZjPY+xYygsfXjkCDtRBF1jdmPoPDWyvyXhdJgLHWdZfJqidVN8htnMVgQ4phu+
	WCxU4RlGC4WqwCsJ+D67xlGvrRx/w2pHusZXtJDw59//v1iBgMwbAVKaCtBr7hUP1fLAFfiiL7+
	rseTZik2LjCArgICiejBTwn4WFM0Kmz/4GshKdaTy9+6GOI0gtUT4BDjbzQ+EDfFIuRniqSh0QY
	yQ+s2ZRmwFLPgrsN5CYVdiN3pnSl6i5iPd0btYP6qmLKpIcqIeBGp19Etg4KxE8xio1sZxliyWU
	2W8WQ4hSS+KJ9ZSlA2ADnSQOqCNvY895ZwNqyNcuE
X-Received: by 2002:a17:90b:2dd0:b0:3bb:7ff4:1e17 with SMTP id 98e67ed59e1d1-3bbbb4c8c65mr17363794a91.38.1798507928053;
        Mon, 28 Dec 2026 17:32:08 -0800 (PST)
Received: from localhost (32.16.125.34.bc.googleusercontent.com. [34.125.16.32])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm43685263a91.15.2026.12.28.17.32.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:32:07 -0800 (PST)
From: Chia-I Wu <olvaffe@gmail.com>
Date: Mon, 28 Dec 2026 17:31:43 -0800
Subject: [PATCH v2 5/5] remoteproc: qcom_q6v5_pas: get_rsc_table is
 optional with iommu passthrough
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
Message-Id: <20261228-mica-adsp-v2-5-4605bb83dce9@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1135; i=olvaffe@gmail.com;
 h=from:subject:message-id; bh=qAMM3umUTWSfeboUk81eSGO8Cxay6LlGHWcZAaTZaXQ=;
 b=owGbwMvMwCV2uuv6dHcvAWnG02pJDNnGvP2COyym2bde2yYzb5pFMe+Nd7rrQp8d/22w01B8P
 7f5+pznHaUsDGJcDLJiiiw7lT5/DcwovHxHuHEdzBxWJpAhDFycAjARxVBGhnXWF1fa1+/nOfHG
 TGfi3dvhNbmJ/s9YpTNucr2arVXH/oWRYUPKTel1Gkl930TnfbRYMEOzmHP1ymrmPYlKmqZ6Lx5
 pcwMA
X-Developer-Key: i=olvaffe@gmail.com; a=openpgp;
 fpr=8C8F791802BBB330399230F27CB6CD58BE1B6831

When the iommu domain is IOMMU_DOMAIN_IDENTITY, q6v5 boots fine without
get_rsc_table. Clear rproc->has_iommu but keep use_tzmem.

Assisted-by: LLM
Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
---
 drivers/remoteproc/qcom_q6v5_pas.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index 50c454ba466f5..a54a5fe11afad 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -953,8 +953,15 @@ static int qcom_pas_probe(struct platform_device *pdev)
 
 	if (rproc->has_iommu) {
 		if (!qcom_pas_is_get_rsc_table_available()) {
-			dev_err(&pdev->dev, "PAS get_rsc_table required\n");
-			return -EOPNOTSUPP;
+			const struct iommu_domain *domain =
+				iommu_get_domain_for_dev(&pdev->dev);
+
+			if (!domain || domain->type != IOMMU_DOMAIN_IDENTITY) {
+				dev_err(&pdev->dev, "PAS get_rsc_table required without iommu passthrough\n");
+				return -EOPNOTSUPP;
+			}
+
+			rproc->has_iommu = false;
 		}
 
 		use_tzmem = true;

-- 
2.98.0.rc2.307.g244b56dba8-goog

