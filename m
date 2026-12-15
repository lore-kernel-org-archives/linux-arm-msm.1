Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341645;
	b=Y9/cGqMh5Dp7PXHumdIzamofZVFJQdnonNmbpZ7pUizkyUnP+EcSiRKH6UNyoqVPiVWd
	 TbNxENrlmDgWaLTSM0fPhoIe96H2aSbEbnrbVe7y5dZphS3wRzeh4Aq/voH8ZjLFnkIrJ
	 wyOzoolDwr8ghO0gJyBpLYxL4LWM70xGis23DNPXMNhJntbZOgrl8z5TYhhLTEyz2rUu8
	 PTNPGKpwzNZSWoGWNK+o5Ae7LvGse/vHk7e7m/S0fZdaSv84nyHbot0uOdRwnjOWs0Fuv
	 WuC9Fo6+u54Q3Z87Np4syHQt6AExTBmfpVDzziKaEyv8pJJMrHndjtrBD0YfzMfkalg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341645;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RzZi+eocWh/5sxmPfEeOGu5WFgo1YsSshTnO7yPTvbA=;
	b=fRCCYa5hmQquB4NtzZhF/AaJTBnYSp7blcJLuN7p+TflxgzGoqmiwwllvebiCkCrXPcU
	 JfudIhJBEtKs1KtWk7GA7Mp7rJ3WNiZn+gp6d+EFj77zERFhtcUbEDV5O6/JUwtaaZRgW
	 2KpLrJXclGirox2zAkaFSo6YA7bXUPH/5ZxVA9roe6izc0kfkyKXBfrcUS7z+cTeu1qsz
	 TYsj7GzkwWXxTQaJrQAizOwlRr/4BKCsU3RX6xYWwTZSUzEP/SZCY3v2bC2FeavImRiwF
	 x0YAuJDJhJxtsg0R2wp+WYKXefF6zButPIHK69JLzr2QDuuqcFkeiIrG/HB/2NeFFkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MA3HNgEr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OdxWLnmq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5BA3606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:34:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5BA3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MA3HNgEr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OdxWLnmq
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD15Hp3191574
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:34:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RzZi+eocWh/5sxmPfEeOGu5WFgo1YsSshTnO7yPTvbA=; b=MA3HNgErsAoOs4Tw
	84x5S/ZCHRlpvPx+r8pigJjUO45PwDjtxcN/X9NTQtS9NfDrTfbc9RuBZslQIMMC
	MqKajXEwq4S0ye5qFp9usLalo94BEy9ggMFnZSqV9de73aYAeCYFiCZ+3eNFoRsa
	MW5ZUpey6odnXw5qJ25Ywgsu2PW5egs4bojlp6H7vTvJ4Yy6b7r8JcQf4BdjtPNV
	vIOu+wLkoK7M1yGn/u+ipwTRICQWpS783mdRSEortR+GooqepMZdVOEtgdwhlkKe
	/Xck/5a0AiFMMJo2FPoRhj0uXSTdAuQ/rXS7Fq66xbpqkFQ4bGr8n9A3yc8C30py
	+nnfBg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e1ksk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:34:03 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e2f375c5ecso646572b3a.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 05:34:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341643; x=1797946443; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RzZi+eocWh/5sxmPfEeOGu5WFgo1YsSshTnO7yPTvbA=;
        b=OdxWLnmqJctI6e4SZYtfQ4SiM1OBmDej1eUP+KYipGDMmIgdO3cmfw6kOEAsn6Lzv9
         ghOUst99M7uEhZD/ZlZhpFCtBwBeJfUCvR4/NgWBVXJw6jrb6khiSTCodZEDTQhELp4z
         L3QkSpMPmdCbX0jBHiwwFCXxoovvfuFfsBDHn5UNiVBJuC5ka6S+fbPZK40/QPIMhBg7
         B9fBbl0U/FfijTioXsKPzErna9PWncqlpdmIY1pYXdLxR/6zgXiZ+xvxkHajxNzyZOp0
         XYHMCeAbe8kcwaqCKPWo7kcw67KCChMSm0xbVsum9GrZaOLe3TPTS0a5d2Ep8/9GcP6a
         hGlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341643; x=1797946443;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RzZi+eocWh/5sxmPfEeOGu5WFgo1YsSshTnO7yPTvbA=;
        b=yXExAabQkJihGmPJXJryGNtg5ia93zXOZgmbmiV8mSn0BtRh7CRq/4c0k+Vw3QX3SO
         EM5/Nd+wpNd+AIOL+iOpNr2o0xlHRonWN+7pmR6oputJ3BR11Qhjga/7UjjVLwxU8XIJ
         yYwIDLsJMa5ijIg7y1wqjt6Z7LTgC/y/NJss2+B5qdo0WhQ7a6533DfhumIokc3kxbgy
         fz+8XVQa5J1GFobgIikanIIsGZCK1DKo5SNfBpkORsBqaJW4MSwtp9aIe1TmkZirIIy8
         y2e89aBjVJSWsMS9DTsxIK+AwI1cb5f4Df8qPhbrcU8Tbm55yL+gPj6zMDxK/B1/F61K
         JMTw==
X-Gm-Message-State: AB4q+uFkbDBo+o1bgU546jyRK1bdrXeYNCYGiFt6DdJALuC/e5p+qw9R
	W54/6/2tWUhO6I22w2LSWEPocly7m68yGBAxMx1qxqJtBp0l6+qoymy3HJnhIc8mtagMfU5BIMe
	QeDqslcr5afKAQGLXrJ4roDOBwU9l+boZXCsc6HgksvLPymxuTpZqm2/MI9CtWeixdA8+
X-Gm-Gg: AZFdTZd9V0Z9ZJmJxyYiGJxm8cuEItCuQKjw5jU0W+U6Z70fLKXloy3j2iASyNbG88q
	17990XoMm1Kv44czq47tAm6bHjdZqm8vaexCSMO7pU1nPt07JDthlQjUocZyJqlJvTfS+VswcpL
	wdoY+vKmIT3b+FTIRehsPBaydmwWHZeRI2L/9DBScx1unFwfENInCU3NxppbKBTNj9K1AivQfbW
	pkvMGXnjKDmh5LQcNYKZqr2vbQpMdFatCJO3WNNpNhWFr6qSkf7j/SLgVZWJW7aX5KUmw5xioUI
	wstwtYagLqZyk31LsXowbn4H6T+EC+3z76nnxtsy1NmFrJMbOTAF1z56g7tBKORQGD0APkF3GBp
	cIluE6+5VTymrm8boXyxC0QzvEAM0b8y3NZhA4glyicwYIu3i5XNi0x2LLtjbSimzdjdsiVO9og
	==
X-Received: by 2002:a05:6a00:340c:b0:8e4:7dfe:b533 with SMTP id d2e1a72fcca58-8e9ec05cd84mr7849224b3a.58.1797341643148;
        Tue, 15 Dec 2026 05:34:03 -0800 (PST)
X-Received: by 2002:a05:6a00:340c:b0:8e4:7dfe:b533 with SMTP id d2e1a72fcca58-8e9ec05cd84mr7849191b3a.58.1797341642648;
        Tue, 15 Dec 2026 05:34:02 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.33.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:34:02 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:35 +0530
Subject: [PATCH v2 10/17] dt-bindings: display/msm: Document A845 GPU and
 GMU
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
Message-Id: <20261215-hawi-gpu-v2-10-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=3018;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=gBiszdhARCZbyjRfNXLBljcupGb2eHpzcNWvkvvVr8I=;
 b=yuz+517HUZ7nBdrvv+2rtfCHt5NVPf8ZPHuDBroci1sddwg/mmc/W1c2SfuGSMxTpF13K7ZZ4
 y1eX60eQRYQAgXfdEarpaaGD2kkhNNeoIDw0LSZQS2hNvPs1f/zDKXg
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX8Xr6cIaU4/Db
 BQSqlBzGB8kPvGIt3plT5zaaUFk/xqTda9Vf2QUq9zL8RzXdM0j4zPZM8dd2ADhtV4BkOi25o5V
 uviOpygei6T5cnwfIXOPqZyjt1n4rWQ=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b2141cb cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=a9CL6ynMyDAoyjswVbAA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: ewbtlxPuA7VhxHDxAQU7zca01QwPWQ6C
X-Proofpoint-GUID: ewbtlxPuA7VhxHDxAQU7zca01QwPWQ6C
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX5UnTTrdBjUPN
 ve/BEh5W3fPk4UTDkzk6vqztQBpRrX5zpuBI0I4qBoA64EP91wMwi3qgfI07FbnRbFUf/Fq47GB
 Y6tpOg5ab78uFC7w/JmoLucTjk1CMqOsmLBZ+ndDrRgndMRGwnn3BBCh6/oOjSpWN2oChBq/ezf
 vbiuPrqKDjQ/sBwFNwWJ+LL48oSsagzZnYzW7GdikZjGH8LnXO/JWNc17chigvnMiDyfJdYihka
 yVCHiJo+NfjrxxB4r5FPYTaRCq31ImnLq1GtzeXvZxlqkfuFPWG3YRYn6s00e1ZNpauXbyBThC5
 3LoEZogzdyAAtp+6ghPzXCqp6RLUnSGtgRR9S9hW8sJaLV+HMutXfIQTIflIGiky+kkqbPKcDwb
 IAMR4G/j8fGTDqZNYGygAQhRjqUY2Dr1EjdgocvBfZ68GtdUsg/kqndYS04RNp9cbqfVpKwmK/o
 9Zn1bocvSEg07kxTs5Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150053

From: Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>

Adreno 845 GPU is present in the Maili SoC which is very similar to the
A850 GPU, except the MALU block. So it has the same GMU clock list as
A850, but doesn't have the MALU power domain. Document this GPU and its
GMU.

Signed-off-by: Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 .../devicetree/bindings/display/msm/gmu.yaml       | 37 ++++++++++++++++++++++
 .../devicetree/bindings/display/msm/gpu.yaml       |  2 ++
 2 files changed, 39 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/msm/gmu.yaml b/Documentation/devicetree/bindings/display/msm/gmu.yaml
index 12d9e959bb7d..b0f188dc7c5b 100644
--- a/Documentation/devicetree/bindings/display/msm/gmu.yaml
+++ b/Documentation/devicetree/bindings/display/msm/gmu.yaml
@@ -402,6 +402,42 @@ allOf:
             - const: memnoc
             - const: hub
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,adreno-gmu-845.0
+    then:
+      properties:
+        reg:
+          items:
+            - description: Core GMU registers
+        reg-names:
+          items:
+            - const: gmu
+        clocks:
+          items:
+            - description: GPU AHB clock
+            - description: GMU clock
+            - description: GPU CX clock
+            - description: GMU HUB clock
+            - description: GPU SMMU vote clock
+            - description: GPU MXG AHB clock
+        clock-names:
+          items:
+            - const: ahb
+            - const: gmu
+            - const: cxo
+            - const: hub
+            - const: smmu_vote
+            - const: mxg_ahb
+        power-domains:
+          minItems: 3
+          maxItems: 3
+        power-domain-names:
+          minItems: 3
+          maxItems: 3
+
   - if:
       properties:
         compatible:
@@ -442,6 +478,7 @@ allOf:
           compatible:
             contains:
               enum:
+                - qcom,adreno-gmu-845.0
                 - qcom,adreno-gmu-850.1
     then:
       properties:
diff --git a/Documentation/devicetree/bindings/display/msm/gpu.yaml b/Documentation/devicetree/bindings/display/msm/gpu.yaml
index b6651ac84897..d5ac2774da24 100644
--- a/Documentation/devicetree/bindings/display/msm/gpu.yaml
+++ b/Documentation/devicetree/bindings/display/msm/gpu.yaml
@@ -414,6 +414,7 @@ allOf:
           contains:
             enum:
               - qcom,adreno-44010000
+              - qcom,adreno-44041400
               - qcom,adreno-44050001
               - qcom,adreno-44050a01
               - qcom,adreno-44051401
@@ -454,6 +455,7 @@ allOf:
               - qcom,adreno-43051401
               - qcom,adreno-43051701
               - qcom,adreno-44010000
+              - qcom,adreno-44041400
               - qcom,adreno-44050001
               - qcom,adreno-44050a01
               - qcom,adreno-44051401

-- 
2.55.0

