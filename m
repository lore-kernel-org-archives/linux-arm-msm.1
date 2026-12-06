Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534175;
	b=LSBYm8k40O3t//Uu6th2izNlakKrez4/vjBuBAluUZeXrg9sRi/Px9IVMTOqDSAbpd22
	 2KliD9qB7raBfM4Qq9RsHqh1M/vGC9e4LywDVR8rL4MHxrK2w+zrC08xYdmILJ3WoyTqp
	 BrjPMQv/NXYdt7khwAgypBu4EKm9zNVfhDfpyEJjBzFP4QG+2jsZW26fjQHvSC9RY3ROd
	 HXudJYGUznDMAjh96Xe5uuOQ+bQz0Fo0Y8Gg7AspZhXtqpiDQT0NzB1ezMaj1RyhrPgoz
	 s/Ibhbq9k5atbMIId7ReTotKvYnFPTklXSsmCIu2soxk99P7r2aILpA6FA250WRiW2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=e/qdEX0XrS/6/RjHtmA+kgIqhRJN+pvukxpyDjbLp10=;
	b=gVfcXmFHu+t9gM6eeHSDLV4JT1J9RILamJnGLE7vM6aaApKHTRzDMuU3Q3lKsPrNeQWV
	 w3xMguKhQGHHFj6485eNpL+l3Gm53yFqFpfwg8/X5P4V6h2ERYlWj2HumqIgfNOIlZyoO
	 Y5OzQFn+OrXUrIlz9VsdLRTQgcxiv3w54EbbcZGtlqdKfS8T1KGb8CBingyQw42z1vrjV
	 B/UEeE5890+cc4hdgojpvW8kYiZ517xgMApwqsZ2jhk8iCOYRq5vc2aAh+OIPmbT0960K
	 HE89ndIIgXai0S2LCgJPVS6/UegFXVZ8zOKRrdpcwTOclWqi/Lei0imNsqiHKLx1fkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mn5VxedL;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCD18606A321
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 05:16:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCD18606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mn5VxedL
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3869f03af6aso2784030eec.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 21:16:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796534174; x=1797138974; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e/qdEX0XrS/6/RjHtmA+kgIqhRJN+pvukxpyDjbLp10=;
        b=Mn5VxedLU6AJsL9jlqmyr9RuGlgYxpWiSnOKt8YX54J+XNCUB5vQn/hNiwDXsfE2ro
         NCXtX+J3OjOSoDXPX3TMQVzGu7Edk3rYZpuBJTHr3zWivDLCN5lHzqKb944qvta/MDLf
         Ykb8zdN2rprlQiWYPqGz2wkg8GVyacHyJ2WYEKQItlcdyQKNSGyFP0UBfHYRzJj/x4ci
         iyzXe2lexRFBeUnTKZTvyfcpkgGdhOcHtTgqGszUfX5MNsY7hH066A9nUj2iLvtYzVRo
         RSYLlGMj+6sESAcxhf1uVM5kfyBYSYgLgi0GWI9XxHEzOOFiBoPyOU9hmlt0YnJuOZZp
         BOvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796534174; x=1797138974;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e/qdEX0XrS/6/RjHtmA+kgIqhRJN+pvukxpyDjbLp10=;
        b=1gkVcQz9bRiWDn7iRQjbTIRGEHsx4klTo4nI4wh4rrga/L0mTGgPKSB2UGgzF8u7Jp
         r6x/b/B2ErVa/pzHE15B/NJRyJRMY+n6yQxhkKgwN22XisWAJCnEs8+imOIE3ANsA4Pb
         u+2OEw49IBuKIivVN/k0B7ydXGqXY+JfnAthMeZsBHWRA+rKRkdCyr5a1JPTfipXsEs5
         1NXv6FftiBnGC45+bCFOCX+c2qfe4ie7m8ocCyK4/+fC15bo3lVBj3WqF4Cs69ilRTAW
         bM/1Q0otYcTec1JCLQ46sYrsRPKVQl4cKGKhxAtBsHQXcuoL+8MUr2QcIyoNJCVoRMAr
         EK2g==
X-Gm-Message-State: AB4q+uFQ0WvmzAP96vbtA2/4IbnArN/XuRvss/iVc9gQ5XACfdfMt6oL
	XiPfknVJCQHhF/45sucJ1Y1CbAOYGOoVO+6BwjR3YbDtI2EG3ciztoXe
X-Gm-Gg: AZFdTZcwNjAQQrXeuqfKgI6wt8BjwWfeM7dpNoCgkPn13wh3GKeIdGFSGFIaIHI2Ztm
	FJA9o3KNMiFBfbjmRJPo+PbMHqRRejELQKXcBiX4WqHqqJI2M0q64RKHpS7pJ+FQYryinhbUW52
	FKayl7zWGm3wWkvC7iTrMxd6yBv+tPx1vPKCZ7wBJgag/DKHQaodBAB9nzpNlTcqpduieXIaa8b
	+61VouRoRGpMCXGpQe+sAZ9Xp9gmwbk8CH9UEToLFyjaC5hNTs5UE/kGAIzCYhVv2+S/vwmoJuV
	0wnxSfRXBvmMf1HCKHy5S4H9YaR224rj8tXnYuRAZ1wakuLPYfGk/gRNZ6mZDAZplhjzGZmfhl0
	SAFV3k6Cceu3lAsy11kLFi5HWq0GCzbTQarzubzQyrtwI9PnaJF+XylR9+uEQWUlREyyeNcmbwg
	4Kjo5CGnnXErFI8OJLX5br/ae4iXTjtQJVKoa/iZ/S+N9Nl3lC5WcCUwabIgIEIkKvFYuMXRT9B
	n0oulir5MBtvPEVXa5G7sRtg7l3X3PYXjmlcGol8DEyQt+iKBf71mlrw/w3M4pi4rECCBXhNN3q
	SFAPoq8fvnnNRXDciQpaUPTR/CMShXBq+GLkbgO+bnVutsqho6bIeF5J8YFVK5OaiZQjUxo10h5
	K+6bCS2I=
X-Received: by 2002:a05:693c:8212:b0:386:a75c:4a78 with SMTP id 5a478bee46e88-38742d6a693mr10169685eec.15.1796534173821;
        Sat, 05 Dec 2026 21:16:13 -0800 (PST)
Received: from Sobhana.localdomain ([152.59.222.253])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm42643132eec.18.2026.12.05.21.16.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:16:13 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Sun, 06 Dec 2026 05:15:16 +0000
Subject: [PATCH v18 5/8] thermal/qcom/lmh: Add support for Qualcomm SM7250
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
Message-Id: <20261206-sm7250-v18-5-954befb935bb@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796534114; l=2011;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=Lxq3CFJseoO9ilL46Y4nPxsD/4r785eSj45LGGuWSIA=;
 b=CMEfwfHoC6es44S56rrqIbE/lAzEpU++vwM7sfvg8UOY8g2ZWVQIlBYbjzPyLxGrFEfwHoFNI
 YoGfV2RSkOxCafnJiXf5XiQ9VsAqeR9H9JQ/3nr67CYb12jg/neud9Y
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
Reviewed-by: Petr Vorel <pvorel@suse.cz>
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

