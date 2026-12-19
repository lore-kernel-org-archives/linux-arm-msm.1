Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644152;
	b=knlvJPQoo6hZPRoxcat8p8rLM5CdG4zwZ/Qx4YvO1dpOoCjRYUxcu9DCxb/Eo/ivyclY
	 7Elzz2I/qtOd1vQsVp/pU58cEFOYFYjvYfZ2iE/ED728WAA86vC0vkJPXf2+tGlrwf/6k
	 9zNiFGpeKeqyHXANkn/y9LXbF1lTHVC8NxEGQv6A9pSp3viQ783ovb5FBRKd3nwfFl/PK
	 v58PPtYoiE8n94Pkyl2TRj4lh/f7hdjg/Cevgfp7BwqilOSbuTOvpkKTjDa4ddqvkAJYK
	 gBQUnFZUbY+bplwC/ZGYq3ROdRedEsNkd0HIXMxD+5nltwZze8TdyhLUy6O7D+dkLQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644152;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=88uzHf6dWoX3j0807rYS5PX/FxTZriDzZUvEhoYVRQw=;
	b=1Bo2cNo/pbIS5x31E/I4QqBR6wYRB9oG/EzNOVTC4swnaYyDseC1tKb62XvH8rsSQoxC
	 YOyLw+mSzwXqrq5fy53HqrDxBJJNw9ITtokPr9FyuGFy9nFJq0TkjzxRxMh8DRVFvt313
	 PIsgmYrzkGPPwQNMgs30XDSh+ZmODlneSHKMkV9oEMr/9V2DPNCjyf2HZQeXWtijyYkvH
	 3JbxeTFxeih1UETtCIVC+nTbPcka8q7TtK+93bkSFyGsQyDwB8hFYr6tb8IuGdSZYKe5R
	 0Rb1Xddy9Fjc3CeMKSm7xsD3JJpOk0MlpXc+hBi5DH+NypDCQ+817auTsXOItiHkHWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VlqPCHgJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SVvBWRu6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E54C606A32E
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 01:35:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E54C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VlqPCHgJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SVvBWRu6
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINQu5U2066867
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 01:35:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	88uzHf6dWoX3j0807rYS5PX/FxTZriDzZUvEhoYVRQw=; b=VlqPCHgJbmoxFzwo
	xNKM72gn5HhuxMjMZgIJd3QIn2ZNT0S9bgZ6gn8DIzj8iIx+/nNi3eDTaBdkRn27
	LdVJDJmeklJq8HVLfAktkJsBOBDuHRgFTSN86MjSBDDTrg3bfe0xhRWiZUWuQmNZ
	QhnDvOJiUwFHuf4rA3EC2xLmQIobKmlOh5DLtFrAwWSwN5nGSZ6uPX8rhXgm8QIQ
	2iAlWMhvVEReoQO2YK3R7KayUISX96KiX17BEH41MjPErvj3c4jmFoFf0ihQK1GP
	3Drw+gVInE4uDqFCoqPzQR6fHq7yIizx+iIoNN9V60SoFFyFbDxHweKOjxIb61Cr
	3hSXhA==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb4r0y40-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 01:35:50 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce412136b8dso477784a12.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 17:35:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644150; x=1798248950; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=88uzHf6dWoX3j0807rYS5PX/FxTZriDzZUvEhoYVRQw=;
        b=SVvBWRu65FgaOxzOStFwEYDE5tb4NjF4QrieVuJ2X1+uyyz9S8L6dmhP4U9R5V65ne
         jrjBY2d4G5323R9V3Ej/nxYfolPRXuLeYTT1yzLXPl/uUh3exv6gIpc8jcNB6fNgVwz1
         x2Pz2pYYIHcBMPZkeJi8VEIVOkAuc/Ma4P1D5N6pAFFKxY+VjFuEypuutlYG5W8YDFe+
         94m+z3PhOfozxNDGoShOuDJVCJpL3sM2D1w8LvIu3IvdMcblLX/LgM/fnNWci10DGEyI
         43gLMnxhWQwUlYvewhlNu+k+F4NUGQNrgX/E6KtHalToqkbidqXFhRQIdUtv7P2sg4H+
         DC/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644150; x=1798248950;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=88uzHf6dWoX3j0807rYS5PX/FxTZriDzZUvEhoYVRQw=;
        b=vp9AhpQvbF68v8XwhgtspXksIzJfy8J7aIfef5ZCBQR5K4DBJ7XJ5+POGD8tj8bDYJ
         VX4fpHhVYsQMIycfxRtlKwSYYcclIauEreXb9O6gPCOvzpvShoZKGH9JSBBFQi+UlNxT
         9XU27uEuQVT30L+3hp/5s4lSdaVylPK29vvyVrzUa0kBrA12cDyQWa6xLX61bBHDh543
         1DgpGbKaw9r0un/HdNGyZri8UCVdctghTj5mbMcw+As18yZvynW/vlch9socMJ8yo8bo
         EyaVmn1beqh6WouJBhxXJrq2BYwmsJghg9Vc0mhNqZOCh/dCAygug7c7NJ4KeY1Zynvx
         d1CA==
X-Forwarded-Encrypted: i=1; AL+hErE8zt4/3CQeGINPT0Qac+RPEuhGk2vUhTYDY1BF6eb7OkUNuhpYlQG7YGSI95IdUUbHprn/k0PRCf8c8Jhx@vger.kernel.org
X-Gm-Message-State: AB4q+uGsmWdQRAqEsdSfP9Qi1GfnKwdXKFGaDKS+mu4fMN66egpLWwjM
	DmmA/ggtWMEg1Ohk3/yB12SL0UlCaCID0EyL1clii69ymrADvsBO/oTiGFSbtt8toQFhbE5koeV
	HcUKEBXvY+SWlNkkKu4AozOiV9H9y2TJKbVRvh8NBcrJKtXQACpc6chZJa/T9J3o0daPS
X-Gm-Gg: AZFdTZcUlvi9/jhRCXBUKXfseUqF3j7fP4YsOOvLUSsZGGNWPk9WCEmE9BXKm0zP2hc
	1LeVzRihQFELmLpjd7OsDnzq6rvz5oSr3IwDGjbRfwkgjZJQGznFj4D6mgGKBuVu+j39j4xX9w5
	jGspK0V84p1SGU1DLXAAY7ZoJltsrYNJ1oEF+F8s+a+SmAsBzQ+WjfAiorz9UiSRyFRbDPhzeDk
	JQi7+ztNwUgdalltEmpR9AeTal2JpQgeKBY2KXn3Aq1dfyDqAPyG2qapQ2B9E3liKtTam1IW5me
	vbajUy7AZlPJhBBOuoHcWAbHaNbuYMyBLL1XatP8vp/NfCw8BlXUVGsX2v83lG8gWXX7JPtOpKl
	iko/J9yO5ZWKpZTx5o4uH5pW1SqF7n1hWCwFtpwHicUnIavRHDmsERqiyJsd3V36V+XY3q+mPx0
	Tpa4zb53o0y0ohxznVumY=
X-Received: by 2002:a05:6372:4591:b0:425:fb91:cc00 with SMTP id adf61e73a8af0-42cb6a9f6eamr327238637.17.1797644149910;
        Fri, 18 Dec 2026 17:35:49 -0800 (PST)
X-Received: by 2002:a05:6372:4591:b0:425:fb91:cc00 with SMTP id adf61e73a8af0-42cb6a9f6eamr327226637.17.1797644149443;
        Fri, 18 Dec 2026 17:35:49 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.35.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:35:49 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:45 +0530
Subject: [PATCH v2 09/13] dt-bindings: PCI: qcom-ep: Add Nord PCIe Endpoint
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
Message-Id: <20261219-nord_ep-v2-9-1e2287dffd23@oss.qualcomm.com>
References: <20261219-nord_ep-v2-0-1e2287dffd23@oss.qualcomm.com>
In-Reply-To: <20261219-nord_ep-v2-0-1e2287dffd23@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Kishon Vijay Abraham I <kishon@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Niklas Cassel <cassel@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jingoo Han <jingoohan1@gmail.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-pci@vger.kernel.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=2688;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=4/FRjVdFxPPmWyB6hDlAiOERHV0+EVw5S6f+7IvxUPo=;
 b=pkbm9g79rd/9KBS5J4IyH+d+yOcU30VWhmplq+aDIezDU+aojVmVshFE80JyX9jOgtmyiPe5U
 ui9vD5NV9dXCz+r1uARgLX6mXupgLubeRsRPKbl/x3YDtm8EQX12iZB
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfXx4YA5ef+cGG4
 FbIn8UcLDMrLtRiWDblLPtcIk6Xk9hSaK1PUPxc470GYWqtvRagQgM1AvU0aWEMauavAhbLpkZY
 8dT8zZDlF4Bb+JtmQl6ieslli0s4iUc=
X-Proofpoint-GUID: NkD7RVSgYduM38wt6B5NKHvd_Ej49jx-
X-Authority-Analysis: v=2.4 cv=VIVIDNPX c=1 sm=1 tr=0 ts=6b25df76 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=BnhYePjR7n-mAfQZQesA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfX5vC23fFo/Tqm
 HYeGntNMIAtU6RtWgtuHyyycui6TbFlr2CEcgXUz6yvulbyJxS52BrMSz3lfsZIgGj3uLFJ3Iq8
 9LT6vDbGJ2qhAWFRrdfjPfRJvFnOVAg/jmxaUSCmYxeMQbp2MCg1WpoN9shiOpro/DZy8As9W8L
 x13bUlHrrmBsucRR95xXRQxK1Hvvbdl0nCZNQJ7jNco7oErxsZWZWA2ouZEXAbHqAdE1sawE0D6
 BlOykHAIJd/AYRQy/kmR2Ezu1/dSY9Q5OO1bArDUB51lN53OBtZPexItCB0DcWe0zQXmxDC3MDQ
 udqwU442gif8MnSbigDNB/aE+aUDXPwJe3LG6rzS40msMLB5dN8dNvtoIaymWedGywXLDnxcM0P
 RTcMzjsSKRx1L9tL64No0LeiQ43ngFv8LabMSrw0KgyPGjOmD8oc2hpswK9JJfnB2EB5WSLTWzm
 7CsiMwp8aH5zlGp8fSA==
X-Proofpoint-ORIG-GUID: NkD7RVSgYduM38wt6B5NKHvd_Ej49jx-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501 bulkscore=0
 malwarescore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190006

Add the qcom,nord-pcie-ep compatible for the PCIe Endpoint controller on
the Qualcomm Nord platform.

Like the other DMA-capable controllers, it has three interrupts, requires
an IOMMU and uses the same five clocks as sa8775p. Nord additionally
exposes a dedicated MSI-X BAR as an eighth "msix" register region, so
permit it to carry seven or eight reg entries while leaving the other
controllers at seven.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
---
 .../devicetree/bindings/pci/qcom,pcie-ep.yaml      | 38 +++++++++++++++++++++-
 1 file changed, 37 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-ep.yaml b/Documentation/devicetree/bindings/pci/qcom,pcie-ep.yaml
index bed9a40b186b..9a6a7f6f7f62 100644
--- a/Documentation/devicetree/bindings/pci/qcom,pcie-ep.yaml
+++ b/Documentation/devicetree/bindings/pci/qcom,pcie-ep.yaml
@@ -13,6 +13,7 @@ properties:
   compatible:
     oneOf:
       - enum:
+          - qcom,nord-pcie-ep
           - qcom,sa8775p-pcie-ep
           - qcom,sar2130p-pcie-ep
           - qcom,sdx55-pcie-ep
@@ -31,6 +32,7 @@ properties:
       - description: Memory region used to map remote RC address space
       - description: BAR memory region
       - description: DMA register space
+      - description: MSI-X BAR memory region
 
   reg-names:
     minItems: 6
@@ -42,6 +44,7 @@ properties:
       - const: addr_space
       - const: mmio
       - const: dma
+      - const: msix
 
   clocks:
     minItems: 5
@@ -185,7 +188,39 @@ allOf:
           minItems: 2
           maxItems: 2
         iommus: false
-    else:
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,nord-pcie-ep
+    then:
+      properties:
+        reg:
+          minItems: 7
+          maxItems: 8
+        reg-names:
+          minItems: 7
+          maxItems: 8
+        interrupts:
+          minItems: 3
+          maxItems: 3
+        interrupt-names:
+          minItems: 3
+          maxItems: 3
+      required:
+        - iommus
+
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              enum:
+                - qcom,nord-pcie-ep
+                - qcom,sdx55-pcie-ep
+    then:
       properties:
         reg:
           minItems: 7
@@ -263,6 +298,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,nord-pcie-ep
               - qcom,sa8775p-pcie-ep
     then:
       properties:

-- 
2.34.1

