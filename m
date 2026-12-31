Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709948;
	b=XpRGnzwY5SGdAyr2Qr6uiRuakNWLjTBYR+AQ2930vgfJPkdldyMS+iSW4A5y8PfBaZDm
	 dTMfhm7CBdzc4FvooocReCRhbLEE/J490SvLx0IusTeVA6TIrJmA0LLPp7unT2O28afXu
	 NE44KWPtplLHXXDQkTZm9No1S0YrMpLlcUEcbkTfsr8sNLL2TLDHxVvMF5X5hhkB9IwHh
	 /xJygZKSOIvf2V7s8+Uy0jJM2omfpOtFxCdFRpykYNcv/XbyjkuVwfq0Pfvo2j4OXhIKc
	 miTBc9JGdFTup4NInPb23m0F6auKuy/toJ8jvIpD022oONXmkMrmZsoEM1TGFIK9y6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709948;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bs0uvoL9qxEh/yauHQp9V2eQnoUB+vidpV3xDVTsA/k=;
	b=dXEgXdXq2H8dpXSxQG3c0TXhIjf3oXW0KImxR4ajC5SAYQNIAgyiX07TTMHHbiKYNgQR
	 LN6imtnX5DnPuHjAaI68lQHCzCdt4TFvz7YtnV/CgTDeTjtgiCd22td8VLyzkAKo80PNy
	 minxAZpIq8J+K9UuwbhW9gV29whN0JDC8POryMo4cnnXLwYqatUI+f9lZgs69fiAzlwMX
	 yHNf9lnQSssVevnGcF6Ko1z6u95lNSSrakMvaEGdjmglNLLRLprzoUt19dwYsIy9oLn70
	 TXrftwLCHjaZ0FOP5GA8TJqaJksAOys7ipi8i1DVZoHh+YhUDE/ytfdxna8ju6ARDrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KQayC8dg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Whx09Mu7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95013606A684
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 09:39:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95013606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KQayC8dg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Whx09Mu7
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9VXED276919
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 09:39:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bs0uvoL9qxEh/yauHQp9V2eQnoUB+vidpV3xDVTsA/k=; b=KQayC8dgttoKTq68
	8sbUycZ2goB705xkbFUgtN08tY+ohdsdDMWX/7xop4r2GSeUtAYi8Pjh97vvJQvk
	5QwIpJ/52hv94OKwNaE56PYpYLr7hLNbzBROfBngkUW8HPNlctY2J6DTeB/fNW14
	Esbci/XYpwjZ7ullTrHJbiZsx9wlY365YuTqF3pH8yGyrheWhXOeekzNr8kn7wzU
	C32AEsvirjK8PWMSjCfjrvwpqyAo0IRT4IAYt2U4JYAI/v+ZijsuRa2EX9cwzIwk
	UDtnyUD0v6JvMc1JZQcPka7SVdMUb9pWNzpE9aZ+lKSU+nUqIGCkm250EyMUUqs/
	HQ2vZA==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvuayv1y0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 09:39:06 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdb86c39250so4825345a12.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 01:39:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798709946; x=1799314746; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bs0uvoL9qxEh/yauHQp9V2eQnoUB+vidpV3xDVTsA/k=;
        b=Whx09Mu7MDs/T2OKGPiwoPRFtLYUDwWPRZ3kfrOTBYqRG8S7R7qFKbrz1lYvwGuFrU
         CaOjtCPJB1oOMW8W6SqAKUoNlRMxCqgg+UFv+fMv6GtV/jey42KeXewK2eH5ddkjICB8
         eZYpTQxLR4X73vRANPQtItzb/BOtINHnhewUkTEk7wATG+PJJY0qb5foeSg7JUm4DpGD
         3A9V9g2UH5+B7e2BhSF3ouTPJwXqUKf9iIq5ePV12iPZ5i/orOiSKnQT6zFbck8a1VpP
         djQ8Oaal9TG8E9zg2t4F2/IdiHIRZtVS+fiiKfUDez98rIAdJR4w8BY/YCWVTgOTscrR
         sang==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709946; x=1799314746;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bs0uvoL9qxEh/yauHQp9V2eQnoUB+vidpV3xDVTsA/k=;
        b=fLtJr6W2udpqrdFQ5eVIWt3JRrAjVbTqQT8u0qHdzb1xxrxgFTaN92jwqwc43vjeAV
         CQ0tnlRfNSusXT2zYxQ0aWFxV6UKwgMpHCvqKAvAo1jdMekbGPzv4sQt8IZ0+2v7qBuM
         EzL+MroPeu/dAsB0dRIrlGZG9WLh+LDmu+hpZwWHelfoirT7SA5w5NO3WCOAEx24iRav
         GZwe1JvIjPDLAWYScWh5Z8xjxDBIyEgOsEgt+yANhYvmo37P/sVN1lDzNDX3Yk+LHLsu
         rIuCe7OpbGk7FzGHZbMeiMexu7nVx1WvZcmTEfeWs4n9AivfDr4U9lwcSXK5gy+6hE4S
         M7xg==
X-Forwarded-Encrypted: i=1; AL+hErHgrLWR38zEGqQUyNQ3UYla20Qef4YTtuZbu2eqln5W0ATmuP06F22tVDXo5+dABMvCKXqvvk0+85CFKiKJ@vger.kernel.org
X-Gm-Message-State: AB4q+uFcZ9UVKKyfPTmL/ArKLdzyERwlcEH20AlSqGPJog36zU1jGyy/
	hQ4iNL78t2Cm6pU+nFcgEBuYzto+zRrsY0lCXKa1VR+Bdj8jK0FKpaSTXFGIj2rKK44wIUePz2B
	IT0ew67xcx5mjx34cZICymtklIU+x/x8oiZQM9rKmS/FUQNfitXfRHg9R70dBIK22UzABgAzQbp
	7W
X-Gm-Gg: AZFdTZeq2SAEEXSB4IKP7NueCD9vZt2KUjcl4dKkjWRe9NRT/JsGMjVXOGPAT69rY9s
	ThyimP7U43K++yxrP4g7+3i8i3ONO1kr+r0XFWFv2RAGj7vURpkR7bMnajA+oOSI77Uqh3OMl9n
	Dz9qY5+Eh33Y5LP8kAM1PXr+rPP55Sf+ZxSZ15SsIXj27r4dVzlYfDSuHSramjMrKhjDHH8sI0+
	T030BA3FYWFBVA6bpyP2yB+84iwqX8gl7cwixlj/T1wfMAzSgP8STSD7tlQEe/vcMKiIVT3zRqt
	Qu1N5/hDcyxLT1V5PZAjDUGt+a6HnTo0l+Wi4ZTLyodV6KKhS3xh8/iyRcD8QXPMnWAsc8IFtuu
	h6JxhQMtFB/gK0TeXAJr8d/emSwGlET1SUE7iYWyySyU3hO4Sen8gagfDLFVgTa8S5ik1W83NRp
	S1llQ=
X-Received: by 2002:a17:90b:2807:b0:3b9:c50c:d7bf with SMTP id 98e67ed59e1d1-3bbbb0e7e82mr20778461a91.14.1798709946030;
        Thu, 31 Dec 2026 01:39:06 -0800 (PST)
X-Received: by 2002:a17:90b:2807:b0:3b9:c50c:d7bf with SMTP id 98e67ed59e1d1-3bbbb0e7e82mr20778449a91.14.1798709945501;
        Thu, 31 Dec 2026 01:39:05 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc7d6f20afsm24041395a91.6.2026.12.31.01.38.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:39:05 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 15:07:39 +0530
Subject: [PATCH v3 09/10] dt-bindings: iio: adc: Add support for QCOM PMIC5
 Gen4 ADC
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
Message-Id: <20261231-pmic5_gen4_adc-v3-9-e0a9dd66e52a@oss.qualcomm.com>
References: <20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com>
In-Reply-To: <20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com>
To: Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
        =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Anjelique Melendez <anjelique.melendez@oss.qualcomm.com>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Priyansh Jain <priyansh.jain@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798709874; l=2717;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=T2EnCyCYHKduIypc4TrVpzAgZHp4BiGeR/r1P9QK8ls=;
 b=fmfigDzbDnGc7smHPEHzMy2/CAtFQS01/ndPdFnNTGSh7xqWLjeCHXYE7sXunzsOsHmKOAcfW
 DEL3Cx9q4KbCKuCfPXFRd+TSrDFCHrDnCweAXuKlX2PFnWykTawHCeI
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfX2KFvMEF5s15i
 2hOQKfw/Fv+ABGU8nZ+4vnuQKgP3OAo7yBwnxWUrhd4vywJR0PQVIpJVBzvkydmNUbd1r+T2UJz
 D7vastUOEww2JRplY48Ef4XZDInWZ5E=
X-Authority-Analysis: v=2.4 cv=cMx1IVeN c=1 sm=1 tr=0 ts=6b3622ba cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=r-B89w4kQ6UFD_XIchQA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-GUID: A9wJt3Cdkn_5wymyCZg2EbBBIO9v5f68
X-Proofpoint-ORIG-GUID: A9wJt3Cdkn_5wymyCZg2EbBBIO9v5f68
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfXytzo/hXUUc60
 3QQL/QdJlF1qZFhb4sDVKDedjiGQWLctkiP1jRyxbzhaX1wXZ2V8ea89onHzdIYnXcXWS5s6xtk
 P3n204gWfNnZYI6GJzwkos+MPfMWIAXXD4cgsjih5RAuNrxzDRIv/QqkYfJYq8XL6hJNGZTuEIx
 U9p6WIift3vNQaMTVHVmkuAns+jKKjx+9Lo6sQFWKPmjf8r6/n2ByKy1WLdlrR5PraTHV3/t7up
 Ems9r7cy9uuZ7670Gz1n537u+X557Z2yIN07baM7GFnOtXKLBZkO4tuK+L+jLplQ+R+XPRn/5HL
 Y1VVP/k7YT8oD4KEDNsJ5dETWRVCJbdZB/ogq5h6ZGgv8he9UQ+pyg7smq93m22h9OwIoS16sII
 vvgIqGEJvnV9tkDBui3uV/EDq50PE0ZysYcYH95bJY3V2/vDexLLg2yzDEmqqQpvDAsDhQ6ZLTQ
 3GlYi1Iw8F0v4R9irfg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310038

At present, support is present for Gen4 ADC channels under a master PMIC
with Gen3 ADC. Add a compatible string "qcom,spmi-adc5-gen4" to support a
master PMIC with Gen4 ADC. ADC channels under such a device can be
considered to be of type Gen4 ADC by default.

To support any exceptions (Gen3 ADC channels under a Gen4 master), add the
"qcom,adc5-gen3" ADC channel property, analogous to "qcom,adc5-gen4", to
indicate that a channel is of type Gen3 ADC.

Add constraints to ensure that "qcom,adc5-gen4" and "qcom,adc5-gen3"
channel properties are only valid if the top-level compatible string is
of the opposite type. A channel without either of these properties can be
assumed to be of the same type indicated by the master PMIC's compatible
string.

Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 .../bindings/iio/adc/qcom,spmi-adc5-gen3.yaml      | 39 +++++++++++++++++++++-
 1 file changed, 38 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml b/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml
index baa1e5d76e1f..cb161a234a54 100644
--- a/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml
+++ b/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml
@@ -21,9 +21,14 @@ description: |
   All boards using a particular (SOC + master PMIC) combination will have the
   same number of ADC SDAMs supported on that PMIC.
 
+  PMIC5 Gen4 ADC is similar to Gen3 ADC, with some differences such as
+  improved ratiometric conversion resolution.
+
 properties:
   compatible:
-    const: qcom,spmi-adc5-gen3
+    enum:
+      - qcom,spmi-adc5-gen3
+      - qcom,spmi-adc5-gen4
 
   reg:
     items:
@@ -92,6 +97,38 @@ patternProperties:
           handled correctly.
         type: boolean
 
+      qcom,adc5-gen3:
+        description:
+          Indicates channel is of type ADC5 Gen3. This is needed in cases where
+          the master PMIC has a Gen4 ADC peripheral, but some of the other PMICs
+          under it have Gen3 ADC peripherals.
+        type: boolean
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,spmi-adc5-gen4
+
+    then:
+      patternProperties:
+        "^channel@[0-9a-f]+$":
+          properties:
+            qcom,adc5-gen4: false
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,spmi-adc5-gen3
+
+    then:
+      patternProperties:
+        "^channel@[0-9a-f]+$":
+          properties:
+            qcom,adc5-gen3: false
+
 required:
   - compatible
   - reg

-- 
2.43.0

