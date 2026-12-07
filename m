Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639760;
	b=rHdwQRuc10UJ8Zf8yTPNt0hU8FJ3UXb5V6orA/epPmp5zYe2pSCUYAXZM4yOXFf8DVx/
	 lm1ROR0JJM0nVq08j37m0U/mxTrNjvMTA+haPuX3ZeszQgjh1ZoCrr3N0QpoC0zSixzGH
	 zaOWjbAo8inPGMU0aOJKSKlk0a9Dkyn44s8aIAvYab/atSLwV1MTnCLjKds1rd/6pqV6A
	 MTXKehb/+g1OVmaqMYd1W7BFS8ZhGd7PVD6/rCnUNnCZvMYs+EWatSx3S3R2vve2fwpr+
	 menw7HuprmtupJW7uZ97aVjPFeDGk/wFD2z3cnwU5Uzg05xFi2nI77K/ZGQf5Bcf4/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639760;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MsoeUupF4D2NDHlxp8FXHfxhsVs8pXYa0Wj3tljeH0k=;
	b=yRZNdKv1jXEZECkZkbwa15VXRHXDf0Ig0sa+xk874PPKrTNvqCMmUitnXtfr9bsePYvf
	 I6qAJqsqdP/lxCe3QnAQxkBgXGpCMprY9lI2iT0c1eE3ATY+JXEVgboGg29ulw/2LSMYT
	 UOXZpFnHVCfc/LRoUtXVSlh/v0vIpbmMdPIkObkht2qP1dnWz4chhG0YmqkuQLbfX3LjA
	 ZSUx47H3JHLQXN+uK/mBdV+a5cuRK23r7GeqmJ+X4NOc6MPZXuDa89FvwuoAW1cYtjUM2
	 PAQzCh2NnxKcTF6WUgcFYAMknDJASfMRfQ08/n5bDnxlxUrCsvzQoS0kVImCjG9wEIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WdXhMD1A;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TCpj5xLR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8B21606A326
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 10:35:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8B21606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WdXhMD1A;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TCpj5xLR
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AR76m840441
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 10:35:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MsoeUupF4D2NDHlxp8FXHfxhsVs8pXYa0Wj3tljeH0k=; b=WdXhMD1A/jGbaRIN
	LxgnHfbfrB0rFvkJsI+UyegjBGwvdgb7oKkEcBA1sc3pCFgWVEqm2GcFRTLx1wzV
	JE2xSD9TuoDPc4Mfdj0T1GMftAumAftZFMtd+zmlbdCz3go05DfjDt/esEDn/c9D
	heGhPf9ihFRU/5hDBgBwuDSF2XtuPTPvY+HyZ8DA623hDG7OmCJKO5UGj6UPf4CR
	xfFvy3qAkK9mZxRX6vnfOh3dVoQJoLBx+OL1xC54SJxMWi7W+tSEOhGC4VWGM93G
	WOghn77mSLcEHgtCv5y+sURPOKlw5G12bb5uxVR13F9wquKc1U4mYRDEo5yuWdPr
	UdncJg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9h2cs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 10:35:58 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f1e7e3d078so21776585ad.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 02:35:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796639758; x=1797244558; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MsoeUupF4D2NDHlxp8FXHfxhsVs8pXYa0Wj3tljeH0k=;
        b=TCpj5xLRkgeFghY0xGpKlqFNhKQ0NPgPoyKykBsdu1ibBinTkDftunXLfJ573zFaoQ
         PGk01AZt0I4bb8bSbNYkCUgiIRbYi3+jldDT0qIkbGh2P3GOVjU72O7X3T7ysI5agcyp
         DLKWLfneG3LFuZdIkmLhD351qPPqiPR/x+oZUa8HKoNprHVUQLEjYad32egpU19eFE3J
         DN/U7mW3GWH13IAwiRN4feactz+tyfSir6HQjtzk3FSpNwqVPX6Mnw/D6jdzIX2Nn7G9
         QAfVCRnrM5ZxvI++3bGad/hZ9K+rlqyfsabpPxETaWnez06zM9mH7gJ+jWq2v7KAX1In
         YjhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639758; x=1797244558;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MsoeUupF4D2NDHlxp8FXHfxhsVs8pXYa0Wj3tljeH0k=;
        b=W5rzc4+6dO++dekefMuJ8n5xpnGCxncTHox3zVEjINludOp9NeYdrXzmBhd+U9io+W
         fRW2LOkIskLIE3Fcnj9AvrXAzo2jQHVmSIN3aDuOkivT6+42nzpw3KuVz4jaAIn91oPd
         hDmxFylOSE8Cn0osbPe0wd2Enw5F4G3VWmPnN8oXtA1Njl+3VAHg5nkmRVq8l0d6PHcN
         l3u2diV1PDVxOmM3rhFb3juv4YaQIPea5lY+RTt+R/CvjMBnNRvgPYqaJzoKwdsoA2GK
         /vqhyfkE+iGI6BTTdlmal14TKxN2xOnB41LpHEQ5W6HF0uirSHZHG7+hygk8veicEqUH
         gx0A==
X-Gm-Message-State: AB4q+uFSH57BR7wrz7vnQOxSq5ZX8tAYxhujo+5H/0dS//BegCbj55CD
	VK+9fuc7qU1q+Z10bfqj9HzpeLKFSWrJ5oWxd3faRbgONgWKCqm6A5FomCkWLPx+UgJkmMA2uAM
	lNGI/Oh8gMeE0+dMJ+nZ90ZZF8SAUNrfsqsg/ks02WHiLee3VF6379fcpfaCXVyCznkKA
X-Gm-Gg: AZFdTZfYA87igRAcfjRKUUNITE/JnbkMCGh5GUC2MBrXTvJZkGBc9OzDKGCInBxTief
	24wAIhAQgqEcljpQFCClF1chqqmAG3I/SaF/TQF++xzCWz2EGOb5EyJ3ii439v/Zx6hYgDyIDdS
	ksEj5eyYply890Z+w+AF7JdjxALZjCiAFHf21aNBLD9Jk+ApDxd81wCM1OFjFnkqGnkVlBq+jm4
	4UMITmroQUgyZQ/G7cgQLTBD+6xbYhLN0N/4v8RUuIyIU/C9O3PFLiPMZ/U6d9uAWk7bg/obVGm
	QGyWdYA/c6ldvjPTpTWJ+zmxXxmBCNA04OKYPRqEpAsvw4spxK3xtm+F87V2t7UuveM61UIKPf+
	uYkx/ldLK+glCfkE1aysECf2YtEc7gL1nXtPtf/phHvWQqNXYJyi3X5SbfvrXGaDrROZRQ1IIwi
	DF2PXgPidDnNvyK+BBsNQDL50kj9GwEz5qdssN+RSUpMg36dZG7qVXuXxOQOzp
X-Received: by 2002:a17:902:da8a:b0:2df:9057:8bf4 with SMTP id d9443c01a7336-2f1ba1bf26cmr101507395ad.43.1796639757784;
        Mon, 07 Dec 2026 02:35:57 -0800 (PST)
X-Received: by 2002:a17:902:da8a:b0:2df:9057:8bf4 with SMTP id d9443c01a7336-2f1ba1bf26cmr101507135ad.43.1796639757279;
        Mon, 07 Dec 2026 02:35:57 -0800 (PST)
Received: from hu-ajainp-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7960dc9sm48736065ad.58.2026.12.07.02.35.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:35:56 -0800 (PST)
From: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 16:05:33 +0530
Subject: [PATCH 1/2] dt-bindings: remoteproc: qcom: glymur: Add secondary
 GLink edge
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
Message-Id: <20261207-glink_support_secondary_channel-v1-1-81c225fc3dc4@oss.qualcomm.com>
References: <20261207-glink_support_secondary_channel-v1-0-81c225fc3dc4@oss.qualcomm.com>
In-Reply-To: <20261207-glink_support_secondary_channel-v1-0-81c225fc3dc4@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anvesh Jain P <anvesh.p@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796639748; l=2497;
 i=anvesh.p@oss.qualcomm.com; s=20260313; h=from:subject:message-id;
 bh=TIWH4KyfFD4KJ9Su8WCM5n6ewetK6W3/eCxznE29n4w=;
 b=jDa/hKrH5zBPahgrShRTJGmDFSIQ/6MJ0DMcHT/ILi+YJ/MImKe4qX99Rxu7UOwcgN/qgD3jt
 tYtZ8y2QL2wC+0KXl0APuIwqnhhC0RwJACy/x06/DFRQEgDZOJSg9Nj
X-Developer-Key: i=anvesh.p@oss.qualcomm.com; a=ed25519;
 pk=8o9EG7gkPe2Er9y9UVCx8MTdcFCwU8Pa54hBZPuduXE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfX+Ul/NkG6UK8k
 AS91aZcaS4jlr7ihimolpOt5YbF8Ma/EAOdBs3Nfz80AbAIFSPlJur/8A0PkcvUh63aiUjzBCjc
 Q59Iw1hA6hW1vk2QLF9E325GwmmFTuy7gmQKVdCtdZnmF1dkM8G95jD3LFhImSrWf3irxf0edpb
 bY9LJtbLhenaGrYYU1HvsKilx6aVQXyJY+N1lpDipFzUA8+8Ykmk8FPJ0iMvVPp26Uu5f/dz3Od
 Mv2fkK4jtG58UxaidcEyAXdpAYFv9+tixcdnpt5r7J5gZ9vCnGLsaKkszysbb3h92pyEpQRzDME
 NLvsQ3P/zovtgJ0OWf8ifGZFeWRD/h0XEiMVulHc0MMUjHyGtzLv3gKrd3jqHhPHhViJhO1r+Aj
 FgNyzP4KqfGZpr+DtdNdiBMx7dAub/SnJ5gD3u3o5VF4K4Ondbk2y72qZSLkz4z2SzsUINjpTHM
 bq1cRytNnA6s1YrFL6g==
X-Proofpoint-ORIG-GUID: AhdOTOIHbioqtETmzogLnjm8Bid0xKK-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfX1HQKum5O9wq6
 MPwPcWjoRWAz9yE584USrB1aAwZUYN8FHX8+orXVUlgLTmx1mgFyRZRlHa4WNHu7wL3JFIvWYtT
 Y868An98jh1hxS3t0MSEu04mKEZHbIk=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b168c0e cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=B3H3sj3Z_bBaOepo9eIA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: AhdOTOIHbioqtETmzogLnjm8Bid0xKK-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070032

Glymur OOBMSS contains two processors running Zephyr, OOB-TEE and OOB-NS,
managed together by one PAS remoteproc instance. Each processor exposes its
own GLink transport, so the auxiliary processor needs a separate edge under
that remoteproc. Describe the optional secondary GLink edge connecting the
auxiliary processor to the host, reuse the generic GLink edge schema to
validate its transport properties, and extend the example to describe both
edges.

Signed-off-by: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
---
 .../bindings/remoteproc/qcom,glymur-oobmss-pas.yaml  | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,glymur-oobmss-pas.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,glymur-oobmss-pas.yaml
index 3aa96d2262f1..c74abc0fa418 100644
--- a/Documentation/devicetree/bindings/remoteproc/qcom,glymur-oobmss-pas.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/qcom,glymur-oobmss-pas.yaml
@@ -24,9 +24,9 @@ description: |
   OOBMSS is booted by earlier-stage firmware and uses an XO clock and the
   CX and MX power domains. Shared Memory Point-to-Point (SMP2P) provides
   boot, shutdown, handover and ping/pong signaling, as well as fatal error
-  notifications. The subsystem exposes a secure GLink edge to the host,
-  with doorbell interrupts provided by the Inter-Processor Communication
-  Controller (IPCC).
+  notifications. The subsystem exposes secure and non-secure GLink edges
+  to the host, with doorbell interrupts provided by the Inter-Processor
+  Communication Controller (IPCC).
 
 properties:
   compatible:
@@ -94,6 +94,11 @@ properties:
     minItems: 2
     description: The names of the state bits used for SMP2P output
 
+  glink-edge-secondary:
+    $ref: /schemas/remoteproc/qcom,glink-edge.yaml#
+    description: GLink edge for the OOB auxiliary processor.
+    unevaluatedProperties: false
+
 required:
   - compatible
   - reg
@@ -151,4 +156,13 @@ examples:
             qcom,remote-pid = <20>;
         };
 
+        glink-edge-secondary {
+            interrupts-extended = <&ipcc 55
+                                         IPCC_MPROC_SIGNAL_GLINK_QMP
+                                         IRQ_TYPE_EDGE_RISING>;
+            mboxes = <&ipcc 55 IPCC_MPROC_SIGNAL_GLINK_QMP>;
+            label = "oobmss_ns";
+            qcom,remote-pid = <21>;
+        };
+
     };

-- 
2.34.1

