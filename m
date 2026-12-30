Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621846;
	b=e8raIUR3jCOaIXxExHqvINdDyZ4FtQc+t5DgKAgvXb68B91agyTHVF2UiSGcX4kkNbx2
	 AmSgTKbvliDF9deIfgXGBcDKRWFn05fZZR0ZKdqhG790ea4qK28lEoKE8xZ4r/9ma0LnM
	 ZON+WwCowq63x2UsJ3j5RmT3Qpr3r93qcAgketjp9oj9KKAKrzQa+XK2jvZCOO1IhCEFT
	 7e/h+cIjWIN650qoYBg/XJn5vU7JHQJK/0fiqqs5h6Lzq2m3d2LQVaFYhm4Wx+KIOqdpe
	 tWmQniezcnvrIhOTKaWjN7OGEK5uHWhGirLcszWF9k10adVNt/UMiFwGm1Z60ixJDKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621846;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Dyni1926esE57Db88SUL+g1ysFotVBnIc9EYnTG2t68=;
	b=zpkoBlNFGUmALrdA8lsM9kUtYPqlsjiVhb/H/sC6+Q2TpzvZ9euSP20PsHu1lYDxaHYo
	 NipTNiO6Rkk00gqsZTa73Wsl4uYErWV4vy4G/YN7Npo70/i4Ov8fF1QJD6QclMmeGxygT
	 VwH/U4oxvqy1zU+gtoCUlO0iBw6V1a3WaTUzfTWuLPyA0fEnFEjuVvvhG3h4ajn1MVOdN
	 s8S0X8kQ7kmvGg93vphAPswGDOtGUTwvsxgUS5/IGgZo/IBaoBbSdu6hRzOAUudDHlMyj
	 M61Pp+YZqykAapf3ofXAcFRyJMcnZs1eDrC4z8NgLBH/7HqrVMYGC/OmNg3OkS6YQLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DHHiaveA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XOB3mUpw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D431D606A689
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 09:10:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D431D606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DHHiaveA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XOB3mUpw
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU7kqkF2219541
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 09:10:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Dyni1926esE57Db88SUL+g1ysFotVBnIc9EYnTG2t68=; b=DHHiaveAJrlvxf4D
	vv96ZOQbr1+76HTO/9HEx4OGDL8BvuRSiZag1bqGIVCIl5MC7xM9k5AnCWI838lv
	BN4tHEQVENQ8PYMSOjJgN8Ilp3hPYvZjpgFa2x7wiRylDib7uvlcT9QsoaVdtmxP
	A5BiILf2JAe71C7UmyQ1L6xQJFPgvas60QFL7wNVmCHJZdQk8yQHjrgWupI3z16h
	Rxpi0SiZgUvgdMypTXghnnX99SLCecRstZVcXmzbBHzuIUGhWnPMch5XKl3172jc
	TuA2vLg19xtDEFPkNrnWuSAy8RZcRpZepJjgybPeDT+61TUCabY3rjZDzDZ7BcT8
	/BkWSg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvwv5g86k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 09:10:43 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f77b3446ebso91264205ad.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 01:10:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798621843; x=1799226643; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dyni1926esE57Db88SUL+g1ysFotVBnIc9EYnTG2t68=;
        b=XOB3mUpwSzT4riTBbws1TEiM02ynZlqvlSPBl0BqLcG++KhjLKLbLbcumDsrzcSjvR
         ct7X06dbQPYqbic+i2bBWBvyjJczktjPsRexaIh6n1tFdtNNH5cwQiQW4DchrP+fKTK1
         qNBj17fuveSlnqEfBJnNPeVKxM+fpasix47r6ifLM1uIaq4MnYkDGVzXQtNsQb9R2Xwm
         OkkLeYUkvxpnhCA0Ui+dJcguc4zQkpY+3yDXnsBzcwdE7TEXm+nZPAzNTY4Q0BXrR5Zh
         41LeWw7CdvJ6EkCq0iFzOp+uVbb9rwtJJqlRRPZMjn+aQizerEkVB1seG9PMxD9s8Bx8
         6JHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798621843; x=1799226643;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dyni1926esE57Db88SUL+g1ysFotVBnIc9EYnTG2t68=;
        b=X2bJiGHx1aB6KDZ8e1EONNJpsENO+3e1/1Z+Ahqe0iIk+DPQuCF/bfaP+nJYzk5HjZ
         3aeBoRmZpbFiqobEwpEUBB6wRnsmdyeujyE4mwvkgSBkHIYlSg5tku4XQwtGwJvnuZ/l
         WQEZ7ZlPAPrXT7oyQkFo11OEqQaAiVI4DPnbDDTLPP1k4E+Ce0EehzoflntVjEX6ixcw
         by5eH3qswJKLyk+slTok2AVcCUhkJD5VaF6rHfx/iIC+0Qyw4ckAkKUU8lowyO249C45
         1qUe2ZPDvGbbVmuT1Ohg9NGNcPplKFL9GPXdKaUqhXFWiUX/IG3XczJBEYS5Er7XqEgb
         NoZg==
X-Forwarded-Encrypted: i=1; AL+hErEqDgHLGPW1okzKHwkSrFZMm5mLAXYsbrxSqAo7GA8oGf0xxHe6XUZHAj8eVzxYKOMVsNkuoOnN/WWt+hW8@vger.kernel.org
X-Gm-Message-State: AB4q+uGsix6SSlhosqJjpHB+nySxeqGtqTZro7iSXU9PmWrBNXWrIXJi
	R6bWX+YSukrZ0jeWQDCKb/gXR8G57jn2VBSusD550IsT7Dw94yellCE8h/ZnrN7NIv1uiMArS7k
	GkC4rNNopt0eguT1giGM4RNps0UN7U7DDk4xSrbu6O23Xi0+kaUPAe1wGTCLl0Gf+FYWy
X-Gm-Gg: AZFdTZdznH2lFv83XCkQCYOXpQ5FRgBCyAb/QS4iQ18Id8Kcq6umubirGu0Hfiw3ziD
	KIHNnbnejAhs34dUQD1It0VSuahl8+W3Uqwz0Z/dh19r+1DSLl9Avk6Z1ny9jZ0BWYyTBwe2FWM
	SY/8K4fiP5uGWMqS9udAMsl1Ego9OlS1tlDaFPZMppwt66xZNJ0qfS2MU6VzbzwJSoBso8L9Wm5
	s9VTnR0NHYht+jrSamrdm840qFWn1fXUNs1ZDhmPS2nSJ+JWy1iMceF7tujGL1WdwiJc6leOS91
	1GhnhiLNQqiPUCMCW5ZViXizto+FJETsWHbgNXpq0jrjeDbRfxVjbX4io9ClSRLnxdV7ltcK4fj
	+iUH6UrjATdNaWOEWxrVGqnHgk8GcrlLAAJG1W8W7theoj2MyLGSJdZ1g1+8xBsdapr/dCk6Dbt
	UhYD9CtjKW8Wa+lw==
X-Received: by 2002:a17:902:f651:b0:2ee:1f51:32ea with SMTP id d9443c01a7336-2f77232060fmr198983745ad.25.1798621842760;
        Wed, 30 Dec 2026 01:10:42 -0800 (PST)
X-Received: by 2002:a17:902:f651:b0:2ee:1f51:32ea with SMTP id d9443c01a7336-2f77232060fmr198983375ad.25.1798621842081;
        Wed, 30 Dec 2026 01:10:42 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f71c35eb42sm207331365ad.38.2026.12.30.01.10.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:10:41 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:39:50 +0530
Subject: [PATCH v11 8/8] dt-bindings: mfd: pm8008: Make vdd-l1-l2-supply
 conditional on LDO1/LDO2 use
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-pm8010_i2c_support-v11-8-39427d57d98d@oss.qualcomm.com>
References: <20261230-pm8010_i2c_support-v11-0-39427d57d98d@oss.qualcomm.com>
In-Reply-To: <20261230-pm8010_i2c_support-v11-0-39427d57d98d@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        =?utf-8?q?Lo=C3=AFc_Minier?= <loic.minier@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798621793; l=1773;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=a+LTtyeHxzLQcstmJb8PImPYOrNd+n2OFHLt266S8Vc=;
 b=54H3Xx5VfDvyOry9uRcVfNEl0PBv4rmwqd2rlsX6lyKM2jm9Bp5wzMq6FLDWIx6XFo7AodaFY
 tthP8Hu0FJuD46ZJkNZzjaM9uPGnUOaoTciAayS78M6wl2CsLxT15tl
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-GUID: ZIbuJiRMlTLUMg2gV-YKtoQkOWXlEpZU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX9etyUdARXhMX
 epi/tzflCOYwhIL1fkRaDy4yYh8eb0e8+BtCfZ593Jw5g1CcrNqYoJ6sAI/XIT4NVmh/TAZHLNi
 Z735yxzxSRgzbLBIplSOZ2Neejv58BE=
X-Proofpoint-ORIG-GUID: ZIbuJiRMlTLUMg2gV-YKtoQkOWXlEpZU
X-Authority-Analysis: v=2.4 cv=Gq/XaU1C c=1 sm=1 tr=0 ts=6b34ca93 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=Ob_ApYZQ64-Ihhx3Js4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfXzPs62U8p4INL
 tGfj9M0RxoGWV0NrYGvvBsxPZAtcRgrObqYDNT39XtHSvfyY2boXHJK9p+5VPyII/UdH/sySkYG
 5NjxOpzpUo2sIFrx+lvLk61iUWkTacsy8MYYZHCrVUKlqXIy20cYRMrM4C0Y4XQCRSMRGRMidnM
 QE29i8TTU95Mxn/zaq3NSy2JMJB7dUoIZF5VSCBSJhOdBmPJ9BLos0nHAOILi6GhOcz8Ybw8REM
 DdFwD5drwMCHqmScJY7GewGDnfb4EvKVxmtW8Pp9MjpBlVVqDfxqQO5ZW76LEXefBhm30+AlR5Z
 kmYsb8pO7n4xXfzfIoWyW+hNcUNesJOD6G+T3gCOJMqccFf+Fg/BvXNhfFZIVO/BEndIBIJKRo0
 zKK/enU6jbtOQsOerTbW9pX96SYt6cU+sY5qRfIbn+dfXS0brDgzH9eaDYcOp4ShDMlSy/8j2/v
 k92c2Vlg/wSnd35zdQg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0
 suspectscore=0 malwarescore=0 spamscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300034

Some PM8010 designs don't use LDO1/LDO2 at all and tie VIN_1_2 to
ground instead of to a real rail, so there's nothing sensible to put
in vdd-l1-l2-supply. Right now it's in the top-level required: list
unconditionally, so dtbs_check rejects a node that correctly leaves
it out.

Only require vdd-l1-l2-supply when the regulators node actually
declares ldo1 or ldo2. Boards that use neither can now omit both the
LDO nodes and the supply; boards that use either still have to supply
it, so all existing in-tree users keep passing dtbs_check unchanged.

Suggested-by: Loïc Minier <loic.minier@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
index 4354cf8843ed..4d424784e2b3 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -113,7 +113,6 @@ properties:
 required:
   - compatible
   - reg
-  - vdd-l1-l2-supply
   - vdd-l3-l4-supply
   - vdd-l5-supply
   - vdd-l6-supply
@@ -149,6 +148,20 @@ allOf:
         interrupts: false
         "#interrupt-cells": false
 
+  - if:
+      properties:
+        regulators:
+          anyOf:
+            - required:
+                - ldo1
+            - required:
+                - ldo2
+      required:
+        - regulators
+    then:
+      required:
+        - vdd-l1-l2-supply
+
 additionalProperties: false
 
 examples:

-- 
2.43.0

