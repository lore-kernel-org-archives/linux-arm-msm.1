Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133162;
	b=bSrMj3Z5qQOpxyW8aA4CcA5OALf2Uz9IocsCIB14LpwjJ1zqRWY4aVVYpvMiJFS0dywP
	 lO4H1EswaR85U3HdeLJulPLVZcDuBeLkr9yAZmFiLLJNBMHsOXCcq3aeDbWQNpxHKR9uf
	 jqiRdGKl5fM7wVMi4FRGyNCtPMnhS9+uuZAdGx1W2YmmDUuXbH0Cf9W9u9HlizuCeYGEn
	 JVZzOf7moekuVc5xFciA5pzI5T51drCk5Eu4WnzYAWOhCa3rEu1KCQK1VlLtPYa0IIn+m
	 15R07VUfMcE92Br0WI63JO7AOExN+DTopVJ306j4oH+umwinMo6kDWtDOxl5q++Cq3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=XObErFfR4vgnTB/Ly1Kan18trRNI6N8fod8ZjUSAm3Q=;
	b=X8zJnlVXsQNGVKW3dnQN0eE4hzVy3qpkofpIned0y6ehhntAO3JmXQ9JHBCwOufZ5Wek
	 1rDqvgY/1547lgxLx0GpjmRJ0q2VoHcfX3FDcB09mdQASFn6Qa3rx5wdTq3oWsxQblMkx
	 TKahtKFZUgB0F+Ugdx0d2Wtpie0I48ML0UM0dqC5ukeMVR/cYaiXr+mklTgXYNG/lsvsE
	 0er6S7BjzvvvMaws5RDabVzB53sL6dViULnsmoh7u3HVYRQeLUSvHknqY01GMLWE5hGS/
	 HUensd/UtelcUUhN7MpUYOKYPWFK/m3ipfPf9wmji9Sk+KEJD17zWGIM5j/onZPYZ6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GDNhMBq4;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41FAC606A32A
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 13:52:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41FAC606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GDNhMBq4
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3282db206d3so927340eec.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 05:52:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796133161; x=1796737961; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XObErFfR4vgnTB/Ly1Kan18trRNI6N8fod8ZjUSAm3Q=;
        b=GDNhMBq4grzgWr3fTxJyIk0VWXp/4GZc7AIxMoomg7MPdHHPHWwwaAcbiASzM2mmst
         Lt8ckkvzxTWD3pmXF0xRMfu6lFNhYrIzzuCQcx+/OxyszOpoB9w7pk3s8/nYwArsgTkA
         b7NMcnHzmGqquNMyF4sMqu0C2iMVUTs8rVoPMaaIxacgwnOR6ezCPTxO+tuOAewkWEmw
         eNQ5LOc2Gu7Xrl8ztskRtKhwrnNrZLopeMHrqjIjQWlpKlFLDwS/DOL8dpvjOMiUwTHZ
         +Z9a5ZR0QvAhI7ytEXIvDnvvhs5FXUfjieK2jF18acdQHnPuoEaZgqbot65vadEUC4D+
         de/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133161; x=1796737961;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XObErFfR4vgnTB/Ly1Kan18trRNI6N8fod8ZjUSAm3Q=;
        b=HjZS2VjYg71MWuS8dp/w/tN+Wvs88OnrpMEO47k9ufqdRtei/8HYtwjeSJF4zFJhv9
         Fbf9BWxwGNmpq99sseZEY5lDp2lW/u9rrDMb4r4SUuPglBm8Dn1Thds0p0VS37lNsbWN
         gfaKOQ2wjD7XpDKraD7CBaPSkC+P7lwGtI0SwubW7IVWXoOk7zmNhXbNOh7tSEqD5nzW
         8cDejbpdCGsn1TewD++4SDVUoJ3MxUuRc69L3yktl6PnnpGF8dirHBnjFNevloPNNY+3
         Z5oqWQe6kbO7DoRpdENgtXdZv738hvfc9H1pXas89+s5RqmH06E6rMwiXOPXjTm62G/s
         uWDQ==
X-Gm-Message-State: APuU4Z+mZY61wKyVtJiHBpYAgiJ1c3lphBfDeuSnAw0KercYDr1JHVRH
	ExmslBeU1bRW2ROv9/mWdr9pyw7mUW3i+sPc78lZePu2SYxOwadfTSfg
X-Gm-Gg: AZFdTZfh5vA0VB7HMRWN/neweMYWz1jSbqqzBJtSEZMPKBYvNWoU0vg+8rRwpN/YHCU
	2AlOW0r27jqRMeoDFpiSRRoEx6jK0NA31jWVxVFw80PvtdcVNssaqqYIyQCvrcnhCnzovQHqY8u
	gYaFRszcMkYMg+2aR+wXfcsaST/bxkjVW7zTfZXvVJfaa9twNjEcH9XX6MjCBgYPPCZ1x38Hbo+
	XoNJZYpmsanbwpZj4UHfRQeSNs1poHEe2JWu3+l7ZdDBhMQgQY0wwmfAHLss5B8SZsQfPG1n1ix
	TAIVo4JnDzbcNdjsnwRTsEa69mUrcF8i87Tgx9mYdCXCHuwMAo+xV/1C5wIdBBtHclD0EmHB2Qh
	29oAxCVMYvM6EXBQzmKxVW89ZBvteOqgP3J4T5u2bpVjm30hJcrYpNjtSEoA86+eAd+FKvz6eoG
	VtxRghpDrrUsCemJIxLjdaZ2FXxV0nDax8+PVGVKZAygCzoe4lGZWWouwZh0w2HvKypZUjdl1Ew
	DQqBDbcoNuY3b35/YrTaOLWx4z+NL1FE5ex5ecoTxa0yBHrLrvgQnTUL5u1JC9T1h2WDIPCSjhD
	sEJluaDwfiLkt3MyPRebFmT8rJ+y1IHQQ5EtIfcmVhKKXM8l9V38vLMudnRgHRlf9kGzyryIZGx
	NNfSAIQIT6SiVYAGAUgzeVp54lYyN
X-Received: by 2002:a05:7300:7f21:b0:386:9a67:3be with SMTP id 5a478bee46e88-3869a670d85mr33190427eec.23.1796133161299;
        Tue, 01 Dec 2026 05:52:41 -0800 (PST)
Received: from Sobhana.localdomain ([157.51.214.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm187307359eec.3.2026.12.01.05.52.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:52:40 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Tue, 01 Dec 2026 13:51:41 +0000
Subject: [PATCH v17 5/8] thermal/qcom/lmh: Add support for Qualcomm SM7250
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
Message-Id: <20261201-sm7250-v17-5-1477c54422e1@gmail.com>
References: <20261201-sm7250-v17-0-1477c54422e1@gmail.com>
In-Reply-To: <20261201-sm7250-v17-0-1477c54422e1@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
 Amit Kucheria <amitk@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, Sreeshankar K <sreeshankar0910@gmail.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796133099; l=1969;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=zjDRfGONawL8smSExqOjqGx7Ve+lyWf8uFkSISqyuAA=;
 b=RDxZtCqDQrh3P4ku67lcYIsk8N3aZm0xj3frk7okVT6r+wrvCKKOiGQOHUSKbMA9rfGwHgxAO
 wTOJuIHKK30BrAymq6ApkXkxBxOSc08b9sSULOT5Jy7tgTeM/ZsS2qB
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Qualcomm SM7250 features an asymmetric 6+2 core topology where the
Silver cluster consists of CPU 0 to CPU 5 and the Gold/Prime cluster
starts at logical CPU 6.

Add the SoC match data defining the CPU-to-node mapping (CPU 0 to
LMH_CLUSTER0_NODE_ID, and CPU 6 to LMH_CLUSTER1_NODE_ID), and register
the "qcom,sm7250-lmh" compatible string so both LMh cluster instances
can probe and register their respective DCVSh interrupt domains.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
---
 drivers/thermal/qcom/lmh.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/thermal/qcom/lmh.c b/drivers/thermal/qcom/lmh.c
index d796fbeae..037f7bc8f 100644
--- a/drivers/thermal/qcom/lmh.c
+++ b/drivers/thermal/qcom/lmh.c
@@ -110,12 +110,22 @@ static const struct lmh_cluster_map cluster_cpu04_map[] = {
 	{ .cpu_id = 4, .node_id = LMH_CLUSTER1_NODE_ID },
 };
 
+static const struct lmh_cluster_map cluster_cpu06_map[] = {
+	{ .cpu_id = 0, .node_id = LMH_CLUSTER0_NODE_ID },
+	{ .cpu_id = 6, .node_id = LMH_CLUSTER1_NODE_ID },
+};
+
 static const struct lmh_soc_data sdm845_data = {
 	.map = cluster_cpu04_map,
 	.num_nodes = ARRAY_SIZE(cluster_cpu04_map),
 	.flags = LMH_ENABLE_ALGOS,
 };
 
+static const struct lmh_soc_data sm7250_data = {
+	.map = cluster_cpu06_map,
+	.num_nodes = ARRAY_SIZE(cluster_cpu06_map),
+};
+
 static const struct lmh_soc_data sm8150_data = {
 	.map = cluster_cpu04_map,
 	.num_nodes = ARRAY_SIZE(cluster_cpu04_map),
@@ -266,6 +276,7 @@ static int lmh_probe(struct platform_device *pdev)
 static const struct of_device_id lmh_table[] = {
 	{ .compatible = "qcom,sc8180x-lmh", .data = &sm8150_data },
 	{ .compatible = "qcom,sdm845-lmh", .data = &sdm845_data },
+	{ .compatible = "qcom,sm7250-lmh", .data = &sm7250_data },
 	{ .compatible = "qcom,sm8150-lmh", .data = &sm8150_data },
 	{}
 };

-- 
2.43.0

