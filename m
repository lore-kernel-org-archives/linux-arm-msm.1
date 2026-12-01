Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128748;
	b=gfM7ez93S9kp1hOOIFg5wwMrtnrtk/CUUJIY4sXWupS/cHSYjjKKxfcnfUSGF0MO5KiU
	 /48fIC5sFQAPDL6L+DQT433tIYm5ppXhxiFLGnAFkjyx72UqZpc78u+JmJZ3s2bXG3Bcj
	 zgf03ZJz3Tgclsv5ECm0DxHirXBWj+r7/SGjQqelvwmZUgVtI3hMrBss73TS8b6HKdpcP
	 VvNJM0qbEbqEzKlAAYoJgSy+sgMHfo9UdFpZuf5JEGu8UkJbd9b5p9JfpdOGHymZW0vRH
	 8w2Sm7FfBiltyZ0mqPBKFORvQi4Jy+2INjFhdQUKERxtXs38EXBLShi9tr/AgtCVRmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=43GgAKiRgvH9zeESE0O2bP9WpXshMyEieS1mBOIc2M4=;
	b=iZrNnk7tDifcui9c+JOed/GQC/gyM/ZNUu3c1uCwsINkTj/MAYc5JpTHKnSSRJvRPSC1
	 +xk+MG4MrMvJ1QFeQWWxWrFOaXNAxdvdw6t6B5QRcwppkB8o8tAUVNqL5VSWxiII6CmN5
	 V+0Gu1d60yLCdhH9jddeIsh9tY+LZApC0UiCzasdzsKarI6FUTAIE1cGdCgr7oWFkAqXh
	 cux8jftamq22U8aWQsVsuyHhck6X850PA9zLj+q4afy9VHYt1Hv/VdkPUY4TjcJH6qOLV
	 BOkBBy5NlhDpWHssZ/GfLPZdLeL9tx1DbUM6TCLypdsW5UMGSJVINY+h61X2MlhqsuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DNGy9uev;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65296606A33F
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 12:39:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65296606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DNGy9uev
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386c4d2e2ccso11574952eec.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 04:39:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796128747; x=1796733547; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=43GgAKiRgvH9zeESE0O2bP9WpXshMyEieS1mBOIc2M4=;
        b=DNGy9uevmwZVKq3RaSUWh9gdrPnWNtwyg/bjJuneEohYWsNl4HXq6Xgjf9iGIcNhnr
         FNTv2THOJ2w4QacxggQ7vlrpIGtMss8Dt7++C0C+dwbRcvAasWX7Ys5ZiXlZ1aS/TaQW
         qdDZSDRzxK352JQm28yqj779shXy710H9a+Am46HVdzgLOLVaMswWeMts624RNkhzfms
         AuI/UNhb/s/TO9fq2Bbrjh34MCAjSH7rYJZ9GbJTpTv4UwR40hLICvsSOh0LdX0Q70Ch
         KMPiAHxA+VJ9uUusrAzbg5MyJIiy6ffeus7tTybuIx1RnV+h4QV5vhST7TcuLaanUL37
         bXFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796128747; x=1796733547;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=43GgAKiRgvH9zeESE0O2bP9WpXshMyEieS1mBOIc2M4=;
        b=MIUe9oZB3cCZODzQAD2LSlkUQmOLX+1YJxpcmXFc9xIna+ebbOFAnMM/hUyxX2qjf2
         lKiosvcD+JkbvOL2YxIDwe5DSRQqM1SNoBbwoi8E8lmRoLgdOMbZV1IWubPvrvuQUBA5
         jFCLIpgfDs2FlofEFTncN8vHnTUyPqB8gJAkYCXZbcZexzXoSl7zZ+PaxVJ2qONHqn/A
         fIfbjB0zWCp37QSsB/AA+47NseEL1jbcig2DWVo70abFVaMQwe0EsTwxL687GyKGeAFH
         8ejujZl61AD2cJm3IZsAfxb2j32vwklAwcUQBShGCRXMGM858dg/UcXJHRZoZwq8j0wA
         X1fg==
X-Gm-Message-State: APuU4Z8REdJZgSjflWEawyNYCUjoVLHUUTgHLkmPOodH982H3j0w9pZC
	ZfyX638nL346dqeWH4zh28EcwjhZ/EbQhbCSkDSzr9nwNS8MKZWLMjb6
X-Gm-Gg: AZFdTZf0hjhPLjSlInFDkTNXXJpAwAah/cvMg30pbU5xyNT5/u/epzGKQ22k1KPQsHj
	vYdp+0r8jdCVh7zdrLl+6hWwnbgp1GdFv+QHgXHvTfFejjd6R9AnvIIMmYiIoKycvTiUr4Io5iY
	Ga9iD/datXdJzjuCED15PrtQngU1X9RrJebu6FZRgQbzNmKKQWVRmK44Js2TtHv4kBx3FkqaCMi
	ZHv8UDrD9UNvdTWbmQpdguwGHtEKH71a+1+P18tBsYMMU0Y2yxLksv81fpdvEWbF6qfuY6JZJwB
	7FgSt0Gdig/iKSugTLkQ61/VPVrorfCz4Q77I8SuysmbFnwDR8dr+a35jpR/tVXPkobGj4o4cBQ
	qGUDrz9u0Z17CDZszh6IKjHc8pz+muFuKJG+BUl7W6tAI5kZwdONVTIuf8daD6zJcm0h6MWE1s6
	qzhj2o02twtx2SP1b0r3iYYNB425Kw1DmNbZ6w1ls3KnNljA6PrMFYTThTod+hS1hkYUby/Qu4e
	6H5k+JwTUY9n6q8WNMttOIJFjI6/VW3vEKr9+Mh0fD336D7Yus5/Lw8pTQ7wlpnKVTXvpjYq+Mi
	TBIiGT1BYRvH7pCNdFVFFugGp/WuuzXXHih09oZwBA54V3EoHk/bIHmOEianSwaGvlZYGBzj4W8
	2vcnuHJc=
X-Received: by 2002:a05:7301:6e9a:b0:383:71a:2b14 with SMTP id 5a478bee46e88-3856f14bb69mr34358360eec.10.1796128746486;
        Tue, 01 Dec 2026 04:39:06 -0800 (PST)
Received: from Sobhana.localdomain ([157.51.214.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567abb870sm91419865eec.25.2026.12.01.04.38.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:39:06 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Tue, 01 Dec 2026 12:37:57 +0000
Subject: [PATCH v16 5/8] thermal/qcom/lmh: Add support for Qualcomm SM7250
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
Message-Id: <20261201-sm7250-v16-5-ff2a373e16d3@gmail.com>
References: <20261201-sm7250-v16-0-ff2a373e16d3@gmail.com>
In-Reply-To: <20261201-sm7250-v16-0-ff2a373e16d3@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Taniya Das <taniya.das@oss.qualcomm.com>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Konrad Dybcio <konradybcio@kernel.org>, 
 Robert Marko <robimarko@gmail.com>, Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, Sreeshankar K <sreeshankar0910@gmail.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796128685; l=1908;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=2JCO2lANIFiY9tL7i+7B5REePcXe+2caBe3H5lxmiWc=;
 b=zxLjvZ6eprrs5aZytKBbOSFksKbVZyTTq7dBIg4frDUI2TJzE1CnLkxl2Q+wpWtxDjejBmBUA
 Qa2PCyqXaDFB9fXqFAcAbyWtc+NzIlfm/KHL83oulyMPvZihosKn9/9
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Qualcomm SM7250 features an asymmetric 6+2 core topology where the
Silver cluster consists of CPU 0 to CPU 5 and the Gold/Prime cluster
starts at logical CPU 6.

Add the SoC match data defining the CPU-to-node mapping (CPU 0 to
LMH_CLUSTER0_NODE_ID, and CPU 6 to LMH_CLUSTER1_NODE_ID), and register
the "qcom,sm7250-lmh" compatible string so both LMh cluster instances
can probe and register their respective DCVSh interrupt domains.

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

