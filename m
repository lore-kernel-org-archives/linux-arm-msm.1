Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262931;
	b=jDv6f5+WJ+EFEBoDag1rP5togsr8DYqTyzzW0Mt9rBqFw545f9sOYROtzx4wxrg7IZuD
	 VBx0KW9CRoJ9rukHLxpA2QPcnhQ90r1X1DmlyGBDnv5/zOEtAPiZGem2F1+QgfZgela3o
	 TXGl4Bns3l/MfuSMFvdbsRFJszCthtonqyaTXJBMlZPyCBJWPNQq27KzKMPc/8Ya0XhAE
	 ULHyutwlSjrga4uUGyK1ZDvE5kgASji/v2dvEiCyAPlsL5q7JOnXcQUCeHzqz5q9D2xZU
	 7H7LrwumK/mS9XW4/aiCU2wpzAmZn8+eYWAJmVNG0RO/jX2fSDUWfY7lNi7KVQg9QTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262931;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Nktzj8j4vNRQ3PeqkXZg2/lPdvzBxBAIPHDPn0uV8U0=;
	b=kMaGVK8T5TpQ1KpRDuKqUXgdppziw8BBGY4gbkCLSAoOOofXIC9ijvQx5jl/bPZsB1cY
	 ahQK2eXEIm7fQ17f6/sK4xGbwfRW4PhnZshN52S/XUsYrbZ6MhUypxHrtLJ8JUe0IzDJm
	 hkwrsfCo3Z+w6Abj6xgtEFHiIMJm0bSW/Uo7mbZavRfibpI6rV/XEHE6xPaaULkLC4eNA
	 pkNNXbXFkvVEQeNFQEHvOj3aS+I0+R5f+FkJ2qobgxLTsL8DHQzJwn0+fVIJYaMiNt10p
	 6yrXdVMaaGz3+AnhRfBiBYrF6gjlokuT72crSx8WbcFYTSJRP3ima86gsNxy6jtot5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B2xyHd3k;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DnhJAV3G;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73F36606A327
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:42:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73F36606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B2xyHd3k;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DnhJAV3G
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjpjF1411706
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:42:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Nktzj8j4vNRQ3PeqkXZg2/
	lPdvzBxBAIPHDPn0uV8U0=; b=B2xyHd3k8bxX5EQ95i7ZjePji+nXUm+xV6oafA
	ykdJ9a0KXmQmjqg2SVxxYtSQMM09re3c5JHLV5Dno2BgWea5j6TaVEcdgeQMcW2i
	4BulcujZoClqQdv94LcskUlCJ6MAM715wcxYu+xa4h/og52HoXqg1Kthn9lIb8P5
	IvNGxMIfD/CNUwS56uH0Q3uQ+FTXkZaCS5QpCrI4pcoeulVWeLEppksEcWOEoIgT
	KUPN/KZ26TkdfMVIsA5YTito3SD5JpzZGUO54+3xmZwALEEyh0/prrUaeLpYyuU/
	utGgHPQxmPbu30Bozg1HIqxxKjmy2xRgUIKE4qQ5O3B1NVDQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8gs1sm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:42:10 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55eda8eedfeso20636991cf.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 07:42:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797262930; x=1797867730; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Nktzj8j4vNRQ3PeqkXZg2/lPdvzBxBAIPHDPn0uV8U0=;
        b=DnhJAV3GZDVL1/wPxOQLBNuqq6xx4kIij1kZDP+sUXBCgIkr9pLVu0oaY7wYsVp3LT
         NpU+XlkOb8mJUvSGUXfEHAP326ZyC1m1Asa9LJmbCq2Su+ARMICCdNd4SmIE5Bm+q1G1
         20tT1d/HTJuBMc3mFmQMKl4JSd2CAr4+NUnRTNJsp89Y7qcAX2Gz+1jP9f0N1QsvpdRp
         kaV00shMfBZPaYpgvUPsUR6/rdQQJky0QNc9v+0pOMC0nVBVCstvc5mPYtAM05PxgYZu
         r82fb0+6bBKoH+JSN+cnJHmNaXIy9Q8YdGGvgIqTei+VDG4GU5+3S/C0McmCycLuv7of
         Msfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262930; x=1797867730;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Nktzj8j4vNRQ3PeqkXZg2/lPdvzBxBAIPHDPn0uV8U0=;
        b=vQj7Yr3WOUWRWSe/4o+/SPwf8E2v2Wg8BpNAERfvIvyevQkvnWJowdOUNShzWR8DDZ
         vBLSc9myRxUd2OhCUirQVUYV+wWJvHz/5bVCr9ffxZX5Up+aLBwkW7hAcFkofM6TcxN+
         7q/GSH5MGUBK8aPzb3DmDGMSW58NMWc3Tq/MBTqR1DjdJ8mswfjQ1YmYCMjBcpTCB7na
         JJwHGmpC45too8mFTD8v3p1uKFT9E3ZLuk8A74bWR+60bza6mG1fc2vCUslo3+tf1NbL
         Gi0wFS3zfEfoCGIYPPYsHY+lIpaeV2/2mkR9OFEflOQVISts57nBVKcIOAWS0g68RDC+
         XHGw==
X-Gm-Message-State: APuU4Z89MTfqX/HrwpSsNk6qSQJ26KP6xtdFUfgy3jQKe2wCX15iYdT6
	xP/mznZiRwxs6r3oYMVfR7ytuGwU/02SZm8yvZdS/k53owckWocG8SPRAGXSZj2UtmVLW4bNs8w
	3FAvAG7Vol9FdPL/74FA5srPx/nGrHvFrrrIGJ/+patUzcciSxrn9NH4F9crgbz3JIbvu
X-Gm-Gg: AZFdTZcXiOAJn5KMQH7OSbAKktV/NjkuiyCCHAlv6ErAQm2zaeN1fHYSezWRaqTkNMh
	CTDGK4lQAm81iu//VHxGHJ1Ia3PX1+ebncT+e3XszzCU/7pXtPdDD+yOH33DvXKSBlrSZAj/MDc
	evLK9wz77DEcVTLt2lri6/CSnBLbabfJeUENE1YN4YB87f5D7fjJ+tHi7MxjTavQREYXPWZVR1k
	jEzhc2v/NH8SA6Kcpb5/qFn9mfKiyltz/Sjdiz/vJ3XsqnhwTopxEgIl9iUKQUumHUv/ls6iyFi
	w2TjaFdGUbvtThTE/Faklhq96PPSdKbChhnL8Fnhh15AUCTizuLiJnqbyYKcnm1AoTNqXQvJZsq
	U8Ye51GkXqqA0OWfqyCFSRemj4zOShkaeKh90DbfohmsTR7O2/7tRv38jchEDo3+y7yA6M3Cw42
	PtWXPRces42M31MSNjnZ7tKWsDIDG05hdnVlD9Vj7d/yrJO9O/LBMqhIoJ3iUn3yuhR/MrzXjui
	Q==
X-Received: by 2002:a05:622a:1647:b0:55f:e8fc:6ff9 with SMTP id d75a77b69052e-55fe8fc7105mr72639001cf.60.1797262929591;
        Mon, 14 Dec 2026 07:42:09 -0800 (PST)
X-Received: by 2002:a05:622a:1647:b0:55f:e8fc:6ff9 with SMTP id d75a77b69052e-55fe8fc7105mr72638611cf.60.1797262929094;
        Mon, 14 Dec 2026 07:42:09 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88439372sm17355685e9.1.2026.12.14.07.42.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:42:08 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:42:05 +0100
Subject: [PATCH] dt-bindings: remoteproc: qcom,nord-pas: document the Seca
 DSPs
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
Message-Id: <20261214-seca-dsp-v1-1-e94f74fb6a3c@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAEwOIGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0MT3eLU5ETdlOIC3eQUC4sUwxQTw5Q0MyWg8oKi1LTMCrBR0bG1tQC
 RUc5zWgAAAA==
X-Change-ID: 20261214-seca-dsp-cd88d1d41df6
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2097;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=I7zO/KAPnxbclCluB3fbUbqsi19RFygbLhhY4fXiQRI=;
 b=owEBbAKT/ZANAwAKAQWdLsv/NoTDAcsmYgBrIA5Pxc8bfFD1ML/hpCA+6P4w2rJJb+Z/CITGM
 LmLObYyqBOJAjIEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayAOTwAKCRAFnS7L/zaE
 w7uDD/MHjnFcwVzz/4oNBIHiYCrTQJe69wqE4qi8Yp3ON79lXJT80RsZkt64jwfX9ImONEsnd1R
 B+Fr38v2GMSq/XqC8o3cpNYKrFViYSE3uQgvT6J+3Ca51wavgYwiSucO22Q3ioxX+TGZspsdXVE
 TtsDrZ2MDzYphOqWV4hufmm9c0BtXIrIhpzT2Ix2wMyPDeoX2vCnGiiylweFJ/MYwj0zbfI8BUb
 P4Vg55oMGAEVsl1Q/8Pis5cPkykjD8zjFC7RuwZZC/ar0XEqgHebJlXJGb46HOKClcD98axjbSB
 V0uzif2DumIWiDNeAuX8LaagjSRyQArWspFIKYBt42aLvlJOQD717qURUP3Q3VrkyNJ8K9k7n1f
 Yqd0taRlz+oIOlN2ItDkWwYYu1+J66Z+vUh9Earfk+iXOm6PpgVDeHHkTK2VYvr2slJJVSh4Ahv
 4S0V26fBRoEd7akoZxizdwX1e4USprmtyTv4zaPhynVtVRkFZLgQnbGKMm8ItsRAmFCjW7gbbOL
 b/FHsRRV1fVxrQG/IlxE1AB2UGO8DWjTcl8ienJ3Uw5mdUnr6lXOoeInlrGxSz99s5tO4ogRSFF
 LdmMlite8BeErcJtOc1gvQN5mQdwUCb9eUDJQMULutk0dX1zKjKg8Ei2v40VUj6F6DVf3TL5eEP
 O7E2WDpEOr5iL
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX2aj1CDNikmd0
 ZOhicLQm98XoIVPZIeEuE9s2mDyscw7uDWUOeMIVtqB2UhdpDIWxORz7Hnl/mghs7qejG5h14lT
 b7j20KTNH9qMyaVTeTeHYsFxFq1FqdTOGO04ixPPi8zgM7rEz5NQS41NJN6mrc/I2l4q4haLzCU
 8Ev7Foe/p3MboF02nc1xJTI1au/qi6C8c6DxXp+JicDYLZAsMo+KM3sBXqJJ6hmaFsKwQXtZtbL
 mOC/TO1xpdp5AFqtusXTH4ZZ7NgNs2Fe53mCDSJISVxS2IqpModC7Mrtso8NYeAI7WU30T2WLOt
 DAYFp71zUZu1cps/V0k0cBFXsureQqozMWYPy0rufIei0AuXYV7+qGTmNQ7JHedanLeopaGGzxk
 H8jSHl/MRlGtKVbBN+uVK/ff6w8oHHLutjEIrz4BNN8EhCl7QS8u4Bq0bCBMSZvlaBc7qW/ZNhY
 4nuUTd+AVeyq8Oo4t2A==
X-Proofpoint-GUID: SsNPF633cJYopxnVQFLe7lSmgIoVimk6
X-Proofpoint-ORIG-GUID: SsNPF633cJYopxnVQFLe7lSmgIoVimk6
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b200e52 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=5ede0ENAALofko4pgEcA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX8e0mqDrKOMo1
 3OqjkQzVvEM4IoHi8sRDJeK7HomvMYVJS0BUCySSndwbfsR+ftPoembw0lpeC/bWRK5/NjiQvD5
 5wA/1Zmf8RqUwoFfTHcPPxYja0UfdvE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140062

Seca keeps the Nord ADSP and the first two NSPs with the same registers,
interrupts, power domains and memory regions.

Document them with the Nord compatibles as fallback.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Qualcomm Seca is an automotive SoC with 12 Oryon CPU cores that's a
slightly less powerful cousin of the Nord SoC.
---
 .../bindings/remoteproc/qcom,nord-pas.yaml         | 26 +++++++++++++++-------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,nord-pas.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,nord-pas.yaml
index e90d2953ba69253e02a485fe4f23b1c246725574..7e9ca89500f20e32ed139542d45f0d0ff3ba46da 100644
--- a/Documentation/devicetree/bindings/remoteproc/qcom,nord-pas.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/qcom,nord-pas.yaml
@@ -15,12 +15,22 @@ description:
 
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
+          - const: qcom,seca-cdsp0-pas
+          - const: qcom,nord-cdsp0-pas
+      - items:
+          - const: qcom,seca-cdsp1-pas
+          - const: qcom,nord-cdsp1-pas
 
   power-domains:
     minItems: 2
@@ -99,8 +109,8 @@ allOf:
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
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261214-seca-dsp-cd88d1d41df6

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

