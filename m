Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574190;
	b=BvC+AytdWTm6/cDitO3i/w87fwSz81ykDEa5gLtxyO1605hzyt1xFMFpOEDL0j0FyoEg
	 bZEWupwJZ4R0JlJHBjPW4ZzuN1kTTKZYDgfPhVWaOYxsWE3iqIqCnTX2E/4cSEw+ZnY48
	 /51JfOMPJAmwrrx+ZFqwJYHJhR/JekWx4KBMGuU2Ot5CQurJLP0fsdsmF1591rFpA9gxY
	 fHV1IAqfXfKIqvsnpr254mOayOybS/57csNby+xsTM/zE1Geffw+iwJnBStBo9qVqt1IB
	 i/ST/ZMI06ngb3YudCAauGvdf4BLpNSlZ+EzbdLjV7cfQKpBI/A+UxQqAKeRyvjYMcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574190;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=N2mJ/9w9NvlI5AeqYSi3n4Lmx5neS4pDkySrvkRioWA=;
	b=C79kkjD8BhcNLaO0yp5xDbCRVWuUPe1tMjZQyxrcoSdHDRa9OcqoCwZCMUYUFYJXq2Xg
	 ahIoy5ciGYPvyfi7vwvF7piBEico1Iq3DQeH9YyrpZ0RDX4q7aSR9nVoH6fVk6Jw6qAL6
	 2FDyfUa4z1aXWyv4q3PqeVv/+FZqH/xrXuRnPO0fqJx6lQM3E3W1ch958/4k/J9QacUAJ
	 7CXXKN4kNu6aiRlAUyY2JJuOHivSrBreW8ch/q7z7XTOzJGQHh46F7U23ZvtJ9fo9KlM8
	 PDTN4yyj52/j4euza3yG16zfSe0cKgDzzvI2FTYTi6S/TlwL6Dl/S7QjScGd18DSrdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qy9PCEmE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="QcdK/q6p";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 636A2606A33A
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:09:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 636A2606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qy9PCEmE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QcdK/q6p
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI4A71k3608810
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:09:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	N2mJ/9w9NvlI5AeqYSi3n4Lmx5neS4pDkySrvkRioWA=; b=Qy9PCEmEaHxwKVlq
	OXZ4eEKEG4fRbiGfmJ8dFPY3zNBXXv31jFqFPkoHTAU+CAakhL3I2iW44JtvOrOy
	OMIKTwWTly4B0I5Dg9ML9uSlEdb9bq8cQO0LzVn2G3XAuqsTezWUp6zh5LQNf1IR
	MvSf0pXEfoSGDWrOyP9I7Ljwbsntk/fA5aSqiqYTX5iBmbTuooplDkZ1PUvAn2lz
	N7GaGODlmXxLPUpuDSKDjBP+Pndgn9StY74h4J/qLNPyGG9UeKu93uRZaECBHs9f
	SqCo5PA7md8tN6C5M0CrRcGVqHGtS0jjdApZTG4To7Y7xgOA2+jaTyHBnaZeOVno
	YLNRBg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp8err-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:09:48 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f33438950so372309985a.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 22:09:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574187; x=1798178987; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N2mJ/9w9NvlI5AeqYSi3n4Lmx5neS4pDkySrvkRioWA=;
        b=QcdK/q6pj4WFbmtgBHf1LRRzW6jB2VcseVNIkgKM8m235HDvLP//sYX+D5jlqEtGWG
         MR7VYb0+IsBx+vS6byO7Bgl6QRa7Z9avBjVNI1oy46zNrGd42BB3JC+0kYTBC09tLyx9
         FNx0XzGBAjqCbuNYHR6vkrsG1ZCaxkx7KPbUvz0INwa02xFLy0d78zMoaqpZ0nqPMIu7
         zfZzPktEEVvVEqg0EIAo+okllSScYgkjDDm4uAEPhl3FQapP/2A3eNwzDnJ4O5v0UA2K
         KGgwaF44oDEFtyWhl8BRv6+LMmeLNqXEawZOTaGq0Kwzv5FkZykvrsEJyy3dOJxc5FGx
         o05g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574187; x=1798178987;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N2mJ/9w9NvlI5AeqYSi3n4Lmx5neS4pDkySrvkRioWA=;
        b=dIiaOEJ2vxjCraRUjhX7Mopey51pHwrDwjJdgrOrgRj5q1VezMA/Oh+7FoUi+PeQgr
         yZtD3Y93lCdnuzcy0EkW1AamfcTod8Wb4Pqf3cop83k7g5ctrdcLQVKnyKy6RReq0MkX
         VFfOcIZ38lkf1yn0lPYW3qAEZi0bYi6bG6Y0RMFAsa5bWk8QpRWb9vkB0V2XHUg8p0kb
         10pgwi4mBgZLKwfZ3QN4jmk+Cy7DlUzkwkF3pDnBfkTo11r2XCAYzDOSDUd4tKU45ALh
         fdwLWf6DZpFYjeurQSLPEDHICHjrMfyybkCBT7RMdpKG0Vpc6ytVMDGJSu+VQc0wcFNN
         AHeg==
X-Gm-Message-State: AB4q+uEWGW7mxAG5iBkzkfHRYPzfUaFi1XkW9h+wajWuNiAyKZ09DJy4
	gTCdnEInA+XvO4usIYRp7lJwI1FRQ2s+ln49c/z6lagOe50iwQGA/8wAA9Ymndv9piCojTrMiRH
	GvCALC00ooxKe5M28AsyYBHdDpM3OAinBbFU4GT3f0wa8dE5+dMK1RO2hnAxYPWzUeV1hZ/eE84
	ll
X-Gm-Gg: AZFdTZeRMImqEJlrDz1zlCqIV+x6dMA7Wq//uQFWuRxrKQNDtPFCGTkEqk4LjJDUkCB
	8Vu+luv1bXFA7earZ6kIsxQja+PW1HRa9zIGuqGMzWuQG5G0WGqXykiuIHRE+vD9pkIUrYVy8Pd
	udTz+BzhzqnspeEPrjdr13uNh3zMnFRqGvTJy34H/o/hoUWWYqkT59p83TO+bppfcn9DnMzYP0Q
	Mffh9+1MHmS9S4u0pzL1jdFUWB3ZoVhWZoLAQX6JFGpA5gzWqBCAknhpNQBtU+bKeatWW5bOXmr
	jmkEyGio3ooMnpXmDnVWT13Mm7wtn3wYkq8hhFQ9zAsayVvsP4G2eiMniMOQIyw8s1hjnukiVQB
	O2k/WDoxhe3tbLD1AlAA4/k4SWa4b0vhbOJHFjVqAnJ0tnuSz4N1O8ncRKsB10Ada938YMjGK1P
	9V8RZeCLnJUA/H6YGL6lbS2ws5fJlLZHfSlyY5eHrd3c69Mt6DLKK+zpcbnzbAHZiqlLFl0D36
X-Received: by 2002:a05:620a:298c:b0:94c:b4e5:a911 with SMTP id af79cd13be357-94f0e97917cmr746523185a.8.1797574187428;
        Thu, 17 Dec 2026 22:09:47 -0800 (PST)
X-Received: by 2002:a05:620a:298c:b0:94c:b4e5:a911 with SMTP id af79cd13be357-94f0e97917cmr746519685a.8.1797574186996;
        Thu, 17 Dec 2026 22:09:46 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.09.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:09:45 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:09:23 +0200
Subject: [PATCH v4 02/17] dt-bindings: phy: qcom,ipq806x-usb-phy-ss: add
 MSM8974 SS PHY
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
Message-Id: <20261218-msm8974-usb3-v4-2-c57330e55b5e@oss.qualcomm.com>
References: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
In-Reply-To: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3016;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=P4RwsvnP5sjtQQ1OHiAZVKhqTZItC50NhIXNG2OKhGE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJM4cY+H8LQ5rQccweKDaNOcpuykVpmhVHeEX9
 NxRnElwEhOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayTOHAAKCRCLPIo+Aiko
 1blFCACEuj2Z1qSTWTsdGirU7KjBzs+XAQ4nc+dpc1i18p8nVZMjNc0aPnyKjUDsuM4g9b6svD2
 LaRY7HuotH0CLXJSMdPAfny0EYtR50v01kmQ/gTlDXoUHfDTi47LDiFl1CoAwEsziJu1WQGs9+P
 rDHh5Qo4ibXyUYvdldW8RL6ff37v+SdlUypLY6c+N3m4AHm8YnOQVJuIHk3ujNsuIvKckZQFf0A
 tWfp/7qIK5/liJpOHkRW0gEOt5RkwsJbvU6e6BaZN2g7IIjBHXn47PVUiR7dpLKPx5miwDLlpDm
 k58vHfOGFBOSxCUY3DVxVIeQoWzcvu3JXpXFH+OU2+udwhc2
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX4ZdKGKRuxVMt
 8wte/+lBGHT/p0yNHIlnCneSkB5KztgbKzC+JgXnleN6rUGotR7/OKe3wdDJsMRjE9ZLD+9DLov
 DdrfXtbp0YZSpK+W3Eib4qUMyB4n67w=
X-Proofpoint-GUID: igXBjaL-onmDb4Tk-Dmj21VuyLkOeG4D
X-Proofpoint-ORIG-GUID: igXBjaL-onmDb4Tk-Dmj21VuyLkOeG4D
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b24ce2c cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=imSposixiD4wQLy4gMwA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX3uxoZutdAhF5
 c/5oFBcc31ovQBHcOXU8ivk6mXdxpfsnJQEN09AD4VJoAzUvt1QBlhr0Wn8H6CyuQwS+bfR9BAw
 NdOEq+AsAwGNq+9YWPH6UQyYgWRNypDfjt1Rgas0EDfJ2eI8RM/HrT48npzZ1XszbI/x5qhKjJg
 oFxAkov5z7eGDMwF3eDfZIOhAxmXZc86gn2F8jEOHJ5F8H2RZapW97gI/TYKPLDxvHktWnntMoZ
 CdTcClsSWrRJk2kxFlrv1ePdtSZsCJxa6CzvkjZCIH/x+Nc2HXTh9HjAZG0y9lNUGg/43Tr/FiJ
 qCGsCcwAkHr2LOpH8qK/7kfymdh+Mw2VLrbd9//Lit6ut0ixujFrfYdnNFmYf30UPgRgzk5Cu0y
 NOWgZiFNJyM7U70sQAclEtQdvNb570wuiYZmRumn1+ufxDq7ZKd9zqgTyfQKS80r3xnWyr4awvf
 si+xr4w3bUgG104gHrw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180024

The MSM8974 DWC3 wrapper contains the same QSCRATCH-controlled
SuperSpeed PHY as IPQ806x (SS_PHY_CTRL at qscratch + 0x30 with an
identical bit layout, CR protocol port for the lane registers), but the
binding only covers IPQ806x.

The analog parameters programmed into the PHY differ between the SoCs,
so add a separate qcom,msm8974-usb-phy-ss compatible. On MSM8974 the
PHY has its own block reset in the GCC (GCC_USB3_PHY_BCR) and is
powered from the 1.8 V analog rail supplied by the PMIC and from
VDD_CX, which has to stay at the nominal corner while the PHY is in
use, so require the reset, the supply, the power domain and its
performance state there. The IPQ806x PHY rails are not
software-controlled, so do not allow them for that SoC, but keep the
reset optional, as the IPQ806x GCC has USB30 PHY resets too. The
MSM8974 PHY takes the USB30 master clock, which clocks its QSCRATCH
registers, and its reference, fed to the pads by the PMIC differential
XO buffer.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../bindings/phy/qcom,ipq806x-usb-phy-ss.yaml      | 51 ++++++++++++++++++++--
 1 file changed, 47 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml b/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml
index 6cf5c6c06072..969c59fb2790 100644
--- a/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml
@@ -16,7 +16,9 @@ description:
 
 properties:
   compatible:
-    const: qcom,ipq806x-usb-phy-ss
+    enum:
+      - qcom,ipq806x-usb-phy-ss
+      - qcom,msm8974-usb-phy-ss
 
   "#phy-cells":
     const: 0
@@ -30,9 +32,19 @@ properties:
 
   clock-names:
     minItems: 1
-    items:
-      - const: ref
-      - const: xo
+    maxItems: 2
+
+  resets:
+    maxItems: 1
+
+  power-domains:
+    maxItems: 1
+
+  required-opps:
+    maxItems: 1
+
+  vdda1p8-supply:
+    description: 1.8 V analog supply
 
   qcom,rx-eq:
     $ref: /schemas/types.yaml#/definitions/uint32
@@ -59,6 +71,37 @@ required:
   - clocks
   - clock-names
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          const: qcom,msm8974-usb-phy-ss
+    then:
+      properties:
+        clocks:
+          items:
+            - description: QSCRATCH register clock
+            - description: Reference clock fed to the pads
+        clock-names:
+          items:
+            - const: core
+            - const: ref
+      required:
+        - power-domains
+        - required-opps
+        - resets
+        - vdda1p8-supply
+    else:
+      properties:
+        clock-names:
+          minItems: 1
+          items:
+            - const: ref
+            - const: xo
+        power-domains: false
+        required-opps: false
+        vdda1p8-supply: false
+
 additionalProperties: false
 
 examples:

-- 
2.47.3

