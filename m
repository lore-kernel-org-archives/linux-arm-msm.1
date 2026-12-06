Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534156;
	b=tBv9iL5X8Q4QYmV7z/WokSgOxkgo0HaSNCACcJxuNtUw/7aaGIof4tcf1gqsB0p2k0Tv
	 AD1izaqwHl+GwXvK3K9zVpya+bQtM7P20/xTKV418iYv+1DOxAhQQFgvvbr7SalG4LIKH
	 TgbAdz4nh+N/A1AhyAVTFYNx83Apkg0AP+GTNuiuY8ND4nlE4npfGKjK4gCfCw+Hteesv
	 XIlBeJBdZhA4wlEvnFzwXIdbN1sTEKfIg1OoKF6gbyzrHmsklXDzaPM1vfKPxig8vLoCi
	 ySsqbJmS8b2ssLv/2Mq+3GO7qNlZXkbo8h0uYFDJVT5vBTIeGZCSbi3eq8v/olf4ccg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=mE46eg++iQnLcHnQJonZypAHeeGuI8kZOyWItr9fyVQ=;
	b=IEL2sEBJoSoBA3b2XxEMZS1i38ylaCWRGr5B2rqzy4/NBuxCTNxHtqj5gTvvmEvQCTp0
	 r6y6A8ZXp21xD3RSzdNruPZAVDvkL5JX5Tm/ANQVRopD9bE51/vYEPOMKONAggPqlnSFE
	 vbSJ0/Uv74B8xURNP7wNgCkrJi23wmZY5kfB3FToD9AzOtUoNAZTQI6QUaJnodSG2umPP
	 ofNnjrdTRDmcElx1BHh2gErjJS/sNBdLx7LnxWJQPIq+azgz9Cs3mcWbggArODAfiwhVR
	 g1SPUB9fZGlNm0/mwwWYJ335ggsncg1yfegqwtVNkp4Wdzueh6jkwAQwrgHxhK6AVag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pIF7v4HX;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 977DF606A33A
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 05:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 977DF606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pIF7v4HX
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-15ea896ddc8so3014112c88.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 21:15:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796534155; x=1797138955; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mE46eg++iQnLcHnQJonZypAHeeGuI8kZOyWItr9fyVQ=;
        b=pIF7v4HX1hbsG+cSjrj30EZ227A8adRvCttMKCaOibQqG/OgGM2lQog2k7OiUrcxg9
         9M0/VHn1JGLQ1wBBuUZ8Jc+/5HtLqw3K7KYAvG1w1oRq41HP48AMgTZ+Uh8FzRKUKAKG
         XzhTOs6Frcpg1KS0M4JBXYsk35c2TEYDUxDxRfXY7edlKyb1OrrpMC2Z2D6vlP2sN2wq
         MYpjODn47i66+1lH8NYpuySmQdCPrz7y9uGvel+lWljHOD3TxeYBJcFvRjbsnvQkQM9+
         2goT3zseGPUKCsa56q3Flzg6zJ/Fzu3WwHU8cYagnp+hNbszMQCBsY5vziG0Xwm0ETxl
         tIsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796534155; x=1797138955;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mE46eg++iQnLcHnQJonZypAHeeGuI8kZOyWItr9fyVQ=;
        b=K0R3nsi4E57IqqYo3GO1mRh13QoRFWJ8dcmnQv0Y0bk8NYynzwb/HvVpwdnlo9E4/n
         blz9QaCoJvgclUCqCB899p3kXWLe8Jisb395JKzFZFwNwLWbWcAIegGFTlmuMpYql5RF
         37cTcCFcmee/JxZ539A9N5ceNnfWlQ93pKMRuK2e6Wh0heZDMZZLKBl6p4u8icEU3pAE
         I/MzzGfgvOR3N17tgnaJXTz6+ns+ZuBfCTDiliOn/kDOhbvfCaZ4KDbd6QYJyjclp/C+
         dX+ugZvRLtnfYhvznWgQEUHnP8F5wXJ/5ikOcKGs7n6mTxdjd/DLU/z2eO8PIh74/qLS
         n+rw==
X-Gm-Message-State: APuU4Z/OyMxiFEG9la6OhJ3HJX0bW7X/M16/UVfcoRULhtmluFj63NtC
	Cb8x+1NYHE8wv7YKyER7cB+qggU8HL2DzIIJrVb8qwTRu/VHOLLeqdaD
X-Gm-Gg: AZFdTZcy/ONgWQ/P3XbQvuo8RxPox4k2b7uBYTrfhzpvfsPUK5JYxovctpo7dWFlE9R
	/45a6rDXbF3RtwcEUpMwx7ey12k+esZgn3osu1EjB+ItPbcG2gqGd9c1jhxhnOS3gEyHAVAO4gE
	1il9W8WzT6iVfUTsTHnkroBBlcjw/neX7+zGdK4WRvbzEKJmJmir7bJ9T5Ih4tz7b+PWxrGihRk
	WmA/gvlloVetQ9dbdi778I/32KafSsTxBddQzgA9oUSZWvaapiHv3c9k4NiQwuzvCdX0KshEfqu
	rbsyLZvUdjLkPoYJ+ae7SkewlBLOdNf5rfx4JI+bwQjmQbeU8gBMi4Dr9FHDBpK7G/4pHU/6rhW
	/YBwQObS8b3na3ke5WJdo3RL1hj6yVybd0SQM6gZNSyl8W0ckIZwGmcRYgdMl1K42060gzNLNmp
	G3wW2NEkBM2j+5bwPJQipMDjlQMn2MFtt0j7PYMmvcZJ1o4CiutGmbSQpAEixIcvwYErgE1Arfc
	9U9scUIII468f1LtfpcH7fSp/HKjZxup84esz/uWc0qmdqdI9tg4GNIziDIYaPL8kjn4mvmyxLw
	MyF4AwZo3/PUnyq6aiDAOKqtDqxvJOQMAns6wpFScllX7EpZ545L6o0ZGdkeAXBHxDO/3k2ZFRd
	WpzDFyY+dEFaFwEsedGprhxpz0avK
X-Received: by 2002:a05:7300:ed85:b0:386:a728:6c12 with SMTP id 5a478bee46e88-3875212ba66mr9206953eec.8.1796534154666;
        Sat, 05 Dec 2026 21:15:54 -0800 (PST)
Received: from Sobhana.localdomain ([152.59.222.253])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm42643132eec.18.2026.12.05.21.15.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:15:54 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Sun, 06 Dec 2026 05:15:14 +0000
Subject: [PATCH v18 3/8] thermal/qcom/lmh: Switch to match data for SoC
 CPU-to-node mappings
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
Message-Id: <20261206-sm7250-v18-3-954befb935bb@gmail.com>
References: <20261206-sm7250-v18-0-954befb935bb@gmail.com>
In-Reply-To: <20261206-sm7250-v18-0-954befb935bb@gmail.com>
To: Taniya Das <taniya.das@oss.qualcomm.com>, 
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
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
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Petr Vorel <pvorel@suse.cz>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796534114; l=4329;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=pYgGrTQtJgfjDRctlnLDyUAM9H/s6UZqCsbmoJo8YDs=;
 b=+oqzL0TTZzK78Oc2SDHfnsq1srWXlN9cD/idDhx/GynSIgmgnw4fSqpshbF/t8T+J0+GV9Is/
 AE+TEGsbazdD/gBX+Ik43whx9h3glbPQmNsj8NDLYsQkVuBi8dkFZut
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

lmh_probe() hardcodes the mapping of logical CPU IDs to LMh hardware
cluster node IDs: CPU 0 maps to LMH_CLUSTER0_NODE_ID, and CPU 4 maps to
LMH_CLUSTER1_NODE_ID.

This assumption only holds true for 4+4 big.LITTLE architectures like
SDM845 and SM8150. On platforms with asymmetric cluster layouts, such
as the 6+2 topology on SM7250 where the big cluster starts at CPU 6,
lmh_probe() fails with -EINVAL. Consequently, the second LMh node does
not register its interrupt domain, which in turn causes dependent
drivers like qcom-cpufreq-hw to fail or indefinitely defer probing via
fw_devlink.

Address this by introducing an SoC descriptor structure (struct
lmh_soc_data) and an explicit mapping table (struct lmh_cluster_map)
associated with of_device_id match data. This encapsulates both the
algorithm enable flags and the CPU-to-node mappings per compatible
string.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Petr Vorel <pvorel@suse.cz>
Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
---
 drivers/thermal/qcom/lmh.c | 63 +++++++++++++++++++++++++++++++++++-----------
 1 file changed, 48 insertions(+), 15 deletions(-)

diff --git a/drivers/thermal/qcom/lmh.c b/drivers/thermal/qcom/lmh.c
index 6bfe25021..d796fbeae 100644
--- a/drivers/thermal/qcom/lmh.c
+++ b/drivers/thermal/qcom/lmh.c
@@ -94,19 +94,53 @@ static const struct irq_domain_ops lmh_irq_ops = {
 	.xlate = irq_domain_xlate_onecell,
 };
 
+struct lmh_cluster_map {
+	int cpu_id;
+	u32 node_id;
+};
+
+struct lmh_soc_data {
+	unsigned int flags;
+	const struct lmh_cluster_map *map;
+	size_t num_nodes;
+};
+
+static const struct lmh_cluster_map cluster_cpu04_map[] = {
+	{ .cpu_id = 0, .node_id = LMH_CLUSTER0_NODE_ID },
+	{ .cpu_id = 4, .node_id = LMH_CLUSTER1_NODE_ID },
+};
+
+static const struct lmh_soc_data sdm845_data = {
+	.map = cluster_cpu04_map,
+	.num_nodes = ARRAY_SIZE(cluster_cpu04_map),
+	.flags = LMH_ENABLE_ALGOS,
+};
+
+static const struct lmh_soc_data sm8150_data = {
+	.map = cluster_cpu04_map,
+	.num_nodes = ARRAY_SIZE(cluster_cpu04_map),
+};
+
 static int lmh_probe(struct platform_device *pdev)
 {
+	const struct lmh_soc_data *soc_data;
 	struct device *dev = &pdev->dev;
 	struct device_node *np = dev->of_node;
 	struct device_node *cpu_node;
 	struct lmh_hw_data *lmh_data;
 	int temp_low, temp_high, temp_arm, cpu_id, ret;
 	unsigned int enable_alg;
+	bool found = false;
 	u32 node_id;
+	int i;
 
 	if (!qcom_scm_is_available())
 		return -EPROBE_DEFER;
 
+	soc_data = of_device_get_match_data(dev);
+	if (!soc_data)
+		return -EINVAL;
+
 	lmh_data = devm_kzalloc_obj(dev, *lmh_data);
 	if (!lmh_data)
 		return -ENOMEM;
@@ -139,24 +173,23 @@ static int lmh_probe(struct platform_device *pdev)
 		return ret;
 	}
 
-	/*
-	 * Only sdm845 has lmh hardware currently enabled from hlos. If this is needed
-	 * for other platforms, revisit this to check if the <cpu-id, node-id> should be part
-	 * of a dt match table.
-	 */
-	if (cpu_id == 0) {
-		node_id = LMH_CLUSTER0_NODE_ID;
-	} else if (cpu_id == 4) {
-		node_id = LMH_CLUSTER1_NODE_ID;
-	} else {
-		dev_err(dev, "Wrong CPU id associated with LMh node\n");
+	for (i = 0; i < soc_data->num_nodes; i++) {
+		if (cpu_id == soc_data->map[i].cpu_id) {
+			node_id = soc_data->map[i].node_id;
+			found = true;
+			break;
+		}
+	}
+
+	if (!found) {
+		dev_err(dev, "Wrong CPU id %d associated with LMh node\n", cpu_id);
 		return -EINVAL;
 	}
 
 	if (!qcom_scm_lmh_dcvsh_available())
 		return -EINVAL;
 
-	enable_alg = (uintptr_t)of_device_get_match_data(dev);
+	enable_alg = soc_data->flags;
 
 	if (enable_alg) {
 		ret = qcom_scm_lmh_dcvsh(LMH_SUB_FN_CRNT, LMH_ALGO_MODE_ENABLE, 1,
@@ -231,9 +264,9 @@ static int lmh_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id lmh_table[] = {
-	{ .compatible = "qcom,sc8180x-lmh", },
-	{ .compatible = "qcom,sdm845-lmh", .data = (void *)LMH_ENABLE_ALGOS},
-	{ .compatible = "qcom,sm8150-lmh", },
+	{ .compatible = "qcom,sc8180x-lmh", .data = &sm8150_data },
+	{ .compatible = "qcom,sdm845-lmh", .data = &sdm845_data },
+	{ .compatible = "qcom,sm8150-lmh", .data = &sm8150_data },
 	{}
 };
 MODULE_DEVICE_TABLE(of, lmh_table);

-- 
2.43.0

