Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407283;
	b=OpCVakIz3qoKJ37NZ6ROOjzSjqB6HyrvsWOAHLEA/HG135d7rutKPhW3toX+TGgAwIVc
	 rf/Oxfz7jWco2D/hUVVgQ62DVf9TWjO3Yo3FfsD4Oqj8sjI9mImA0UZUiRzgMqVkXTzns
	 QkU91yNrC7+6UpVL3KO6tXC3PkJQYPGItObwu8nrWrNgBZlYNpcuoXf7i6vq5nh1/fyCj
	 Hisg3+aLvc8sEdBvOttaP8bLrSCzwANWdSaRQKdvOz9qjT80/fU1foxbpIlkn7mUxd2IF
	 Yn89xGZi0e0u/zQXKKWv53AvBLpmAdIpOE10TF7CmZpsdTghAcwwFGgDbr40iUyy0rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407283;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hVZFD15qJwvU2WITAdQlcHYWL7dAJDOEeOn8Q/oA66g=;
	b=zE0o0w444cFzM0C+8smLl9ciEo2DlYtaOZ9PMOAAa4B1LkZYd/le7oJjo3rGre7JVNC8
	 nhFHPvNym/gJB19bhuAWsxS/kSLmaT3FG09NH8A6fNynh76ZPRhL5qrdTU8N2mR8vBvgX
	 X69AjxkE9gfz3MklPPQnXeIaiXDS4ovztf1y8EI4EWbijwp34wNLgzMmS6R3S/mfQpYxe
	 +TiWC98MXFO1VDZpW3TQT2SDvoNBIFEXXv7rjhmMyX6rNIpwCvZnkje25IPzOBsZjCd/I
	 bpqJ/pJ08tcqsgtDAwrSqqlg2VkZi7w70zJ9eT0V+wKPFopznYYc4o11t28L9VgM+TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ri8pnRH8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i29BOBg0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F221606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:48:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F221606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ri8pnRH8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i29BOBg0
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1rhHA2956229
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:48:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=hVZFD15qJwv
	U2WITAdQlcHYWL7dAJDOEeOn8Q/oA66g=; b=Ri8pnRH8TSxa4PPeRxLqgmfM88W
	q7BmAguDTkSQNitvvI8eE+4f6ccs3BzB3rezrYJOXMGpN7kLLdyXf8Xlp7CCMudv
	IONnDtDWPy099pEHpLeSuT0SYax3/atGBXtE1wbgdVBAqAvMIzFu6QTN7zNBP1FA
	xkWTL1kGF0xlw3CZZegGRoSTitcopJFFkUTE47lMlf4/n+uzR96Ohvl0U3Z1fuJQ
	X2xJlP2TtkYxAuufNeFVJn6qfRn9ibC+Ur6gYryLck0DEgELFr6aIG/3F83EETx5
	t0ZRLP6PuqBeMEpEFNlqPGObs63Eys61qx5K8PUBrnp1l1dbN5PNJTd3AsA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs19mh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:48:02 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f01caa8ab9so3069045ad.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 23:48:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797407281; x=1798012081; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hVZFD15qJwvU2WITAdQlcHYWL7dAJDOEeOn8Q/oA66g=;
        b=i29BOBg0Xz1QjTqA/vTXwxXa7eEX1jukmwuNT2AfmowHCszJ/+3I5A13M7VxqwBSil
         geCkqhkYjNj23w6abyKiW4dPfY5ABvVGjJ2U9ylCV6ZKgoc5p6OrZKs/uNueWJQH2jwc
         iXibmaLVXL2FOZMDaM2II/47UvDk1Uri8tXjRrZVaO1wZ9V6VyktGygQRjhUPTbIWaXz
         dH7baTisbs9NcE/0gfvxqsY4eFuP/6uZVprOgZnuSPm/rgtKGgTLmh8Hl3uQp4W7sQU6
         QeENsGG3ibaQC7uBIfbMtIXpyodd6NlkzJUr10CHqFqHJQZkucesBfZPsB3gVur1Oc+2
         7IJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407281; x=1798012081;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hVZFD15qJwvU2WITAdQlcHYWL7dAJDOEeOn8Q/oA66g=;
        b=YchFJuqe7NqvRIXAeeJioU14Z5O7ebNkWBOi5wyZsT3lBS60ImDcC3ZwNWpO20izaq
         Us7gVhq7lymPbVyhIVlG8100yTmY4rUwY6IpEdTy2aArS9ntH2eh5zr+B/J2aTSZUK6E
         SS7A0uiFbysJWQqel09s2LfPKbi3OmsyaOJxyH0CPohAWujyLE1ZQyvNvH1TA4ep3dsu
         +g4DmnQQAYhYZegmUkUKkV3KwF2BBMADQlQJGyOJAKI9j8A0Hbv8/D7nNJuzPSJO5TNi
         iDkyCXgyxnhRzZoBZNfghft2t+Kn3FHW6xhouN3glNtJ6g+bmICoEW3yhECImcXFuEAf
         LO+Q==
X-Gm-Message-State: AB4q+uGKTJHBe5/lB91c1LRZayFns0IiUE5c+AnqkSyuafp41ssi64uN
	GGk8IiLSTQgHHo7mLYsGi95u7ccnJbllrL8H+6AqX1w/AE0M1c71DXXTaSTjfLH8jnxC55G36Tj
	HD52qQOfGPwYMkmGWKsnN4Z1mquePEys0iatb9o62F02aCYbDewDtrKO8MYmed2XBRWgE
X-Gm-Gg: AZFdTZfRoaDxlRS4vOu5YI3diRm9BSlK5DGRL++F7UD5KE0nSvRushxDJE4nEZ5s+Vl
	W0Rz5abbhb3IvmyMK5QzZXeNcIw4guA2bXGfwG+NJ837Vqv0b9A11QPqAvQndwrAYPBn0XK/UKa
	GUlWjRHDiLSdQFsiC+mzrHgPtgXRiPH/yaD6317i9Qgo2lAq0eWjyz+Pah2PVdRqkkASV7YzAP1
	QYUDkgcQE11JH1VjcQ9lkG3AmXM3WvBerQ95XE9INM7J97W9y453YJEEZR9KIW7aZ7w3Vjuoc/K
	NQHODixnQ9DxiBt8c7Wekpj6FtcogEfzdZhtBjF4UohC3rdnnEKZw6lSy05dl6voKENTp2D3hCc
	TugYHzn3S7rIFZIIyckgFlWFM/51G4LnqV01j0JIef7jBdjdMnBKMW6u0lxMLCW9ykrKQPIDkCE
	0OeuTHxFaiNfiwlsYcglD47Yio84Bvbz99rRrHKpt7WwAF3rKQj8qahzVMlXdrhQP0Yud5RmBwt
	Q47ww==
X-Received: by 2002:a17:902:d987:b0:2f0:7d6d:4a09 with SMTP id d9443c01a7336-2f51f15162cmr27062275ad.1.1797407280751;
        Tue, 15 Dec 2026 23:48:00 -0800 (PST)
X-Received: by 2002:a17:902:d987:b0:2f0:7d6d:4a09 with SMTP id d9443c01a7336-2f51f15162cmr27061945ad.1.1797407280241;
        Tue, 15 Dec 2026 23:48:00 -0800 (PST)
Received: from hu-ninanaik-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28e50sm38976095ad.26.2026.12.15.23.47.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:48:00 -0800 (PST)
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Yadu M G <yadu.mg@oss.qualcomm.com>
Subject: [PATCH 2/2] dt-bindings: qcom: geni-se-qup: Add compatible for SA7255P SoC
Date: Wed, 16 Dec 2026 13:17:43 +0530
Message-Id: <8af454a5e2d7743d51159b5162dab09b21bbb7d9.1797397676.git.ninad.naik@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1797397676.git.ninad.naik@oss.qualcomm.com>
References: <cover.1797397676.git.ninad.naik@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b224232 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=HP-2XRvapDmW-c_L4eoA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: dW5ZUdQrgU6nctV0gishT9oRjU58L3H5
X-Proofpoint-GUID: dW5ZUdQrgU6nctV0gishT9oRjU58L3H5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX1BAukZG0OfdF
 3/u1ENS2G4DQ1lIOQLlZAI67cvowSchPFCmlHi9qM99vy4EGsBaKjpczs8QpFqF53QYkWZNHhto
 D6QF3FlhRPzTOAtawpoXPP992XdhJu0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX9FCmWNGLuOLf
 8uJ6ydfRW2JqvLSldsyuWBKurLQNt5p4gie9/fn9dn6lrvCtmj3cpmUNHsT3vc13gKNCIMuKfqD
 DLnuHpvtjUBJIpU9Yes3ofoAMDI/94ErWeRiTLnbJb2nL8UlG0kW77yqA7Vf+2GnuhIp7c7IZLu
 uoJHasKPRuIFQfKORsWqsHaEGLHEN87fVYZ25jYMMI8PY7DW1tgTx+Ob9wQ4h1r3znnq07FT+Lj
 YM95yBUNR8ws+u4JPWgVzgETkyFOlSxKDWhDzBmwMjqU1svXtXvueCpLgO14UT7Yik9dgbZPoJB
 mnK9cCD1pIcoPhiZFZJbEaTPXR0ZIzHy4FJwvZB+b5W2dimiKotmrQ9QQyBS0Kv1hc7T2a3n4R4
 J+s/ko/kzd5GpsSBHaE1mVVVVIkB4yEN54L36B/pmWCPDn1X0rrfQhcPdRaDLUHPGN0HPeQ8e8o
 nwCPlEnIzpx1RsjH0ww==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160030

From: Yadu M G <yadu.mg@oss.qualcomm.com>

Document GENI Serial Engine QUP Wrapper Controller on SA7255P SoC
which is compatible with SA8255P one.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
---
 .../soc/qcom/qcom,sa8255p-geni-se-qup.yaml    | 20 ++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,sa8255p-geni-se-qup.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,sa8255p-geni-se-qup.yaml
index 9c38ba59662b..4ce36780c183 100644
--- a/Documentation/devicetree/bindings/soc/qcom/qcom,sa8255p-geni-se-qup.yaml
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,sa8255p-geni-se-qup.yaml
@@ -22,7 +22,9 @@ properties:
     oneOf:
       - const: qcom,sa8255p-geni-se-qup
       - items:
-          - const: qcom,sa8797p-geni-se-qup
+          - enum:
+              - qcom,sa7255p-geni-se-qup
+              - qcom,sa8797p-geni-se-qup
           - const: qcom,sa8255p-geni-se-qup
 
   reg:
@@ -56,7 +58,9 @@ patternProperties:
         oneOf:
           - const: qcom,sa8255p-geni-spi
           - items:
-              - const: qcom,sa8797p-geni-spi
+              - enum:
+                  - qcom,sa7255p-geni-spi
+                  - qcom,sa8797p-geni-spi
               - const: qcom,sa8255p-geni-spi
 
   "i2c@[0-9a-f]+$":
@@ -69,7 +73,9 @@ patternProperties:
         oneOf:
           - const: qcom,sa8255p-geni-i2c
           - items:
-              - const: qcom,sa8797p-geni-i2c
+              - enum:
+                  - qcom,sa7255p-geni-i2c
+                  - qcom,sa8797p-geni-i2c
               - const: qcom,sa8255p-geni-i2c
 
   "serial@[0-9a-f]+$":
@@ -84,10 +90,14 @@ patternProperties:
               - qcom,sa8255p-geni-uart
               - qcom,sa8255p-geni-debug-uart
           - items:
-              - const: qcom,sa8797p-geni-uart
+              - enum:
+                  - qcom,sa7255p-geni-uart
+                  - qcom,sa8797p-geni-uart
               - const: qcom,sa8255p-geni-uart
           - items:
-              - const: qcom,sa8797p-geni-debug-uart
+              - enum:
+                  - qcom,sa7255p-geni-debug-uart
+                  - qcom,sa8797p-geni-debug-uart
               - const: qcom,sa8255p-geni-debug-uart
 
 required:
-- 
2.34.1

