Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418707;
	b=x7wxblayXteh3CGKHzX9qifzRs+FO3HJSSbxCNd3GPyubKNo7sC3iiOV97xeX57khBBX
	 8RFRo36ggGwlg9TXLBosCgA07AH2U+A4NmemMjP4xQcY4U08uzU+spIkWpCYJ7YMYrer+
	 U4I4fyyRRRI1GD1MkNcoWfuF+lJkq5Y9ynKRBRABcXIGs2JeM5ma61XBwKefFi5yINQhH
	 lC8VoNip+yPoijzf88+nfaysKx2knOYRgOGB7FhhEOVw5FddrrAGhdB7IGhxPmAD4U4fq
	 2rxUumjcsJAnYWzBHviLJhjnnkMTPys0/GC+I2UomouGjhKH6yT4xSt2xBPpdLJu++A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418707;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=XnTjKhXFprXrpyDPP4AjoJJO1MaF1C7txsLtPWjqTEA=;
	b=POHF6wckHxvI3ncTdq68HGe2pws67eIuxmr/FGvgNKTnSOlEgluxTXEVs02kt2HJ7wpe
	 Gn6IfVn/nHmmNof7qSzTfvWL1WMWouU0HqKrlej6uJyybFBlk46til7hheWLkT23849hG
	 +ScAFOu+k/v9fNci5lTnjYqLUOJrawiSxrLgPxZouqf/WxtoUQ5Ue5Jlm8JtVqE03c8oJ
	 ZxoR0uas5moRDod3gBXjOLFB1RHm4N1YUyNVPej3SfkfHdNdk0MvNszKhDFSF2MU16LUg
	 rhf2swIiM1OKBT2aidJzalXFh1rj2tEc61vUhAEBmh+X1sqEGtT5scr59tQbGXyq0ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JVjKGDAW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LcUb6wV4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAEFF606A329
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 10:58:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAEFF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JVjKGDAW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LcUb6wV4
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG9qCP2009110
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 10:58:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=XnTjKhXFprXrpyDPP4AjoJ
	JO1MaF1C7txsLtPWjqTEA=; b=JVjKGDAW8KSqVCef83LOJyvzOJVfBzjVlr97vT
	ct10AJAc6YQ2485zIW+pDjPCB0v6FNeQzKiJFyf/Hr8vJRpfDrv7Qyz7vSnYKIZE
	IVLrr+SZv2704R3S6v9OMD0VBcqC63bsXuaFcz076PKXsA4PS6pvIEkax1BjBTta
	Z0Eclu2DLYlxeAH0RaOs9QDUY6AtqKUntQ4l3Fb42y27la3aQKfp1q1pwWA50rHO
	/2he9A7KIXYVwiMlvjFXYHEYDT9gd6t4YcVzWioxam9GHkTr4bDPnZYXoeqZL5Fe
	pZ2DNwmo+bfNND8OAuwntCK0Rd1PcJtwiwldkHWPc1/zMCIA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0gbub-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 10:58:24 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5363b06bcb2so29970291cf.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 02:58:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797418704; x=1798023504; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XnTjKhXFprXrpyDPP4AjoJJO1MaF1C7txsLtPWjqTEA=;
        b=LcUb6wV4B4vR1y0nIgoNMiaPQDOy6FAjndIPv0l/m/yFOObZJScuPy4OddzbdtA4WP
         UixEoFkdzL+EH4hgskYg8+ASEdpEJKovEXwrsw5FND8rlVZLfOnfKg1URr4i1NUZ+/7I
         YddZA/FfrSH2R9PkyYX7PqDUIxDEL5xivNfOqWiEhQLyjsnYhByckqAGakiJdYIupSse
         oj7jb9KN6oDoAkCU/bfCEl4ksW/vlIKgLoRi5v4xo1U2MhZPQ1eB22OGDzv6/fl3JQH4
         F+xlqORt2VBsTkXesRygc9djKb5MiTGJ9m0EXJPB8VrK8AFMU5nzchTBLw+HEkeUnsDZ
         a64Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418704; x=1798023504;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=XnTjKhXFprXrpyDPP4AjoJJO1MaF1C7txsLtPWjqTEA=;
        b=d0P1o8Exl2LNUWTzBzQDtzth3Etr522TWlvqNhyq1ZNoKt+451Y1JTtkyN8j32vqsP
         5gdyU8A/Bh0r//nLizpH8oDavk00z/opVAysMShXcomk7o3KOoxCjQpu70zw06uD2uRz
         +ekIEqXbKHKlfL+DafGQVGXr10SVy69KP2pHRKeOzhPYN8GMNCH5rhrN5IZQcccMJyRF
         RZ3KaPfEGdBbi3K5aRPd1/xJUAgQq+pPUIsObX8IkPECbePLIrDPIiFM7KBLGq1o4HFK
         cRRTGup9eIULq7VY0PFHdJoDz80McPk6DQ4xeyAmw6tbmFAEKCpOlwFH+TuyFL8Kjzfy
         cL0Q==
X-Gm-Message-State: AB4q+uFhwuQ9zuQ2glIoOMbpeSTSHO/iYKRfkZLLoGI6bY8N6v4y3cgU
	Ep/lEx5pcRhzTx6JBk0IWFOY6ICa52Xj/3UmKX5FdtfbHmLOP4cScjhxNcQx13pnm/SM5zYKXtQ
	Py+28NXA4V/zsQ2g5WwvDrsyBfW1Xbwa03TZV8dnS+jXWfNM1pYXI2Zt5MPdDmYNroFRX
X-Gm-Gg: AZFdTZeNp/RsxVS+AeVabZ8wZabvt+RgeeXQ3L2+Sw0gRUdKMOsa4MJ2wL0BQ5ndXwh
	3h+37WgBSRBLtBoyh51Takd1J6TAoMH9kfEg1UNP/U1NEkUK7iQj6FJDaBdD/VelV3DNSs0qK43
	F3EXDKBLKH4QvGLvWf+P63U5b9oCfYn6lGuA0hY1KSuN+RsPn4ao+nRa5ZxjZW2eCvAxiHznWwY
	gAwBhSdxRqOfz9xgoJtBqSKmYpZF1whp3p2gOI1cBdgDNWgaTOafvVVOA80zyfIuWYRYSyRO8vd
	dSHVu3xSp5buIRxbNgmo0fZg4FBvU8YWIAmnfQptlK81obvlG7LF4b4xg6qCEzxlGBigv7j6tve
	3K/IJw+y0i9kOcl4ugxZhgABnHAyLzLKnLhwcpoVLLGnqVeZJSN1hpy7gDUWAJRIAcOEX3aqzVJ
	kRrXA/SB40T6ZA
X-Received: by 2002:a05:622a:514c:b0:536:3fa7:2c39 with SMTP id d75a77b69052e-5603dd93c34mr38617891cf.20.1797418703967;
        Wed, 16 Dec 2026 02:58:23 -0800 (PST)
X-Received: by 2002:a05:622a:514c:b0:536:3fa7:2c39 with SMTP id d75a77b69052e-5603dd93c34mr38617521cf.20.1797418703416;
        Wed, 16 Dec 2026 02:58:23 -0800 (PST)
Received: from brgl-qcom.local ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfe1070sm140061785e9.15.2026.12.16.02.58.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:58:22 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:58:20 +0100
Subject: [PATCH v2] dt-bindings: remoteproc: qcom,nord-pas: document the
 Seca DSPs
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
Message-Id: <20261216-seca-dsp-v2-1-25b78e85a4a7@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAMtuImsC/22MQQ7CIBBFr9LMWhoHCVZX3sN0gTBYEltaRomm4
 e5i125+8n5e3gpMKRDDuVkhUQ4c4lRB7hqwg5nuJIKrDHIvNUpUgska4XgW1nWdQ6fQeQ1VnxP
 58N5S177yEPgZ02crZ/y9fyIZBQo6KX9U/qbNwV4ic7u8zMPGcWzrQF9K+QKvfdSYpwAAAA==
X-Change-ID: 20261214-seca-dsp-cd88d1d41df6
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2431;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=zGkd9VlsNmGSf2Q5/A0gQR8BUViE9xwfDD8ud4ich1o=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIm7NLoofp6zCoB1Ge4sxERnnJG1gk0kKpnlVZ
 +s95O8WKuOJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayJuzQAKCRAFnS7L/zaE
 w+HZD/9ns2LzrV6sL9xOg05wAHkxT23pRSYw+xJYXhm5RFWLGOu63a+HV7Gx1kkoNr4jJtXoqKu
 ZcOInXZXrZPIzzCMQ/BTg8iSG70EWtcTcbcIGvjSFefCF40PlUDWo92x9WWgNJdbI2dWcrqrzBc
 8it4VuletGt4iHbrc9zAsugfhvi70187/xTxcVKfmztSoLv+nrG+/gxN86ODhjBgZVXBo0m3GtF
 9nngB/Yf/VOPB9RLn/upNaAbsXFvz3TPyupHNB3hRu6NFpkT+axMcSYqQBu0U9dYJIafxRiGsDE
 ybx/wLiYaKxm5wTgegHSeynhl9k6MSypHksMyyNpOQQSNbUrCygRO277xKBCyjMWePiUwOJG8Mh
 UT3XzEE5Y4foBdYd2yRsYfRvOA8qw0D6yq5RhIwH3U0KRcb7UplKQ0YNC5WHn2ZjnrULamfLy8k
 u7M7xWSOvr5JbaH0+fkDzgxj0nxRY2TjenQ7poGKPxx93lj/SYGXhlufuifKSv5awhpC4M5zH9I
 sKjZseOquJGAFnI5uXkJ2F9OhYU+lEeKAqPLPS3q6SHC6/BwI9Pa96q8uuD6F2sXRR/5bYZrK1D
 xuIHxCa9FY63PHLollOjdnE1o3k36aWzhakKknt5eJsdZAr9aOYOBfsObsHbGLZgc6McrSMeqad
 dA8Gf32jzy50ssg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: YVL85ueKVBXL1bFjHXBYsO0Zm46CLnVe
X-Proofpoint-GUID: YVL85ueKVBXL1bFjHXBYsO0Zm46CLnVe
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b226ed0 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=5ede0ENAALofko4pgEcA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MyBTYWx0ZWRfX3MKRW6xMU9ks
 ol4UDCeBrM71vY+OFOaPH/+ig7fjFOntrlU3YM20BotAXzSWwTFyuZ9ptRwstmcTQ6K9ZtZKk2a
 gsn8TJKSDdh2yStUOmQLEpCbgO1mqg4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MyBTYWx0ZWRfX1yY7qG1hhP0/
 CTMVfaxkc0uCcYeGKXruDD8ZeMyVjMhaQIg2Qbd1AirgZrVFw86/0SpwAFIsbmfv5MWSfiqHaho
 hPpruyIP1HkpJcWkuGacgF5OkGPY49yA9IllYwkS1huTEjadNILrfDvbJblAACM9+p9FYDIRpXD
 rB0297D2Rxxo02hMerTmOC0Wp6gu8Z8nJOcm9Em1S70llwd6+PNxarqN13F615SugYMP+vSm05h
 t6U122NENgNOD11cMi5GmFdZvg1DKrxymsxLgM8pIOEeHepNmLqsfYx2bjJy4FIQOTQDxfLizUN
 JORt19mBa2xSvQZxzv4OZvotl3hHAxu17kcsmYhgWYQgTVpA44HCHaFrk4ZN1+gQITfsThnwnSu
 2xkY1nrMprOJee6wR7Mki23J4zclEeBiA9GCFe90r308MCl/KJYcesi6gsdftwIfYb2/7qPTN37
 8icthIE3ZZif15S2Ulg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160043

Seca keeps the Nord ADSP and the first two NSPs with the same registers,
interrupts, power domains and memory regions.

Document them with the Nord compatibles as fallback.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Qualcomm Seca is an automotive SoC with 12 Oryon CPU cores that's a
slightly less powerful cousin of the Nord SoC.
---
Changes in v2:
- Seca has a second HPASS ADSP, add it as well
- Link to v1: https://patch.msgid.link/20261214-seca-dsp-v1-1-e94f74fb6a3c@oss.qualcomm.com
---
 .../bindings/remoteproc/qcom,nord-pas.yaml         | 29 ++++++++++++++++------
 1 file changed, 21 insertions(+), 8 deletions(-)

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,nord-pas.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,nord-pas.yaml
index e90d2953ba69253e02a485fe4f23b1c246725574..80fe9fc9da74140ca29406f850cae563d93817bb 100644
--- a/Documentation/devicetree/bindings/remoteproc/qcom,nord-pas.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/qcom,nord-pas.yaml
@@ -15,12 +15,25 @@ description:
 
 properties:
   compatible:
-    enum:
-      - qcom,nord-adsp-pas
-      - qcom,nord-cdsp0-pas
-      - qcom,nord-cdsp1-pas
-      - qcom,nord-cdsp2-pas
-      - qcom,nord-cdsp3-pas
+    oneOf:
+      - enum:
+          - qcom,nord-adsp-pas
+          - qcom,nord-cdsp0-pas
+          - qcom,nord-cdsp1-pas
+          - qcom,nord-cdsp2-pas
+          - qcom,nord-cdsp3-pas
+      - items:
+          - const: qcom,seca-adsp-pas
+          - const: qcom,nord-adsp-pas
+      - items:
+          - const: qcom,seca-adsp1-pas
+          - const: qcom,nord-adsp1-pas
+      - items:
+          - const: qcom,seca-cdsp0-pas
+          - const: qcom,nord-cdsp0-pas
+      - items:
+          - const: qcom,seca-cdsp1-pas
+          - const: qcom,nord-cdsp1-pas
 
   power-domains:
     minItems: 2
@@ -99,8 +112,8 @@ allOf:
   - if:
       properties:
         compatible:
-          enum:
-            - qcom,nord-adsp-pas
+          contains:
+            const: qcom,nord-adsp-pas
     then:
       properties:
         power-domains:

---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261214-seca-dsp-cd88d1d41df6

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

