Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579878;
	b=DZF9PZl5YYxQN7nb8Qvwel5Al65BlOcP2HynYojRBk1eocQCQBh7FFED3DG0HaPsYE9h
	 ms28y+cFkZ9Kzg7hc8O8D0K67Ub7vmhDyBk4e/oi9f+7B6t2TrO4Op3f0d8DwpApTks3E
	 hyR4SZzHc55rCgaPq6DCs3Utcw5LTBmymr5uHayhkli+gmOv0HBv3qdqAw+h7bYFrKv55
	 fc32tH5UT8Ud9ESh/V6kJz9fD9xLUYJAzmGqtUgnKbbqJWs0VAsqajh+CPGKgOOSvRfFq
	 cQZi+wQH4+RVtC8IRSHgOvE79PKXJSrnqeg5AvuHoDWQchgkLYQBEQo2SiVcOVmiJFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579878;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Xu+q/No20cnAr/QS996cOJqasYQ/DhP01Ga+lfyJNR4=;
	b=jT2axorQKNN4mqFbzjlw2haK2ECD2TtOyVo6CRxJqIJ0dy+Z6R1Uxr8/JxT85ETyuj/q
	 dUcksaQGR+jqBsVsTy8+SWt5x8TaTmSEuYvbB9SOMkEQf4RfGVZD87T6rNxhSFLLkygAs
	 1PzHM6OWkrAeJECyu8HYarMK9pz3FsKc4+HGsAcODUel3RurZsgGe1GSPrusntDy5REs6
	 KRHdyuZtuM8+X943AA1u1uRAG7PGOrO4YYmZcbCrrustdsVirHodxn0RD0oD+tA/UerzH
	 5ExzzduF1XG/WT3JY4WksFzIVN2ujPNJf9Lfklq5E4BPwNdxwh69rIW2mXE8dTqo2hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dqDAxpPh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kLoVUAv0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D462606A336
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 07:44:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D462606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dqDAxpPh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kLoVUAv0
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QN7J2637393
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 07:44:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Xu+q/No20cnAr/QS996cOJqasYQ/DhP01Ga+lfyJNR4=; b=dqDAxpPhdS7TJ6JM
	J8t07/jeHh1GwyBox2oCk0s21xXlMxpC4zcKM7iaay8IY0xOU2pYNQ4oK39lxc8t
	iu9JgeoTTIBWYssXgBMZVnKklxb0kyj9qkHO/+2rpL7onCisELmi9FN/t/zWroeH
	INMPDc+IgxdRTzDpUR8jnUm7dIrKYFzdisSj+q691h0JE8zw8z27IjiLFujz1qDU
	jmh0JQQzZSDFfDvADfgLFcOfOmRedEhjjSmAoHuk9QVP43atmT2BzgIV3LnfrQot
	dy0awRBV5xlLzqNWZip4/bGCg1qCdQ8Rq2jJHbKsykc1Fvtrq3qFkg6TN5Vm/MPw
	h1DnZg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp882fry-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 07:44:36 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f398eed127so26876225ad.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 23:44:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797579875; x=1798184675; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xu+q/No20cnAr/QS996cOJqasYQ/DhP01Ga+lfyJNR4=;
        b=kLoVUAv0ypDccyQDEXeyRZLnzZolc+yIhxfI60tQMuza/ezJEEk7BFLIzoTVFgYIBm
         RLPCWw/1AI47Ea1S6zrsd7JoMkFgbgQ0CeKiLQd3eXSCnLLLEl4mUTjCcmb1fzANAajq
         16pY20h1r+U+XZPu4UtfwcvZKfgNSioHDuUID6fDNoU/iZa6oU0PL4n78Ro49iih5k3g
         JNGPL81aiKfxKhZSbpl1Be9woD1BfdJAw7OO2OtuZXlyj+kS9TR1CkwRfchRhdALaA+1
         eFhb9k14K5UosDYdLNviRlGXF6n2OHj59KolmsyhcXVwKq3+jTSR7MUPB3tQf6Xops1I
         WrGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797579875; x=1798184675;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xu+q/No20cnAr/QS996cOJqasYQ/DhP01Ga+lfyJNR4=;
        b=fKw1QAJ3aiipSOAqFeLRWZCu0nntrgvIs82dWrlfIg+jSkV9zRu9O/meosctkyZwBu
         ifvlWPa8wRTouUC/V9phPwwCtK0GFcqtIEiVQB1f9HoOBPaZuZzUO9q+RfaqkfUOpEjD
         rIGIGYLvRwo8atC/VAkxowNjSBCMDHwy4AJGKGe5TLVNTTCVpxuDXL4RWexEdb52vzOV
         Vuv9RZuSlsUfgk2m/nMN8eS0lBCtBLmwr1qt6+bDLNKF7CNwa3t/Dq0rz4LY8Zb+5M/E
         rgIsLtnVhCl34EjJzzJvWo7nBerfgfHUd5Ek7PImxkTJosgpZ1ik8Sxg7jsW+hlKaRUs
         ClfA==
X-Gm-Message-State: AB4q+uGW88cdelmj4YSu9wEFjm5Tj26Hst/Dc+MskZtB/QPPWEHGRyUl
	X2l+V/7X9QfIIOflZeIJV0O7lE8UsR6Uej8t3jzvx6I5pmMf0GvZdBWjPE1S1y/bPnuFdg+jj2Y
	UV+a2ZmRzckKjwH8DnRO8xUoaPw638DRGCHe3h66H+LdrrMRftGFJkt1+u0Buh8YdrvM2
X-Gm-Gg: AZFdTZefhGCJZm0Q6OqIMXG4MbBkHLC/VAaIibBftXIJhsNDj8xPxD6TNhuTtUibO2C
	4emN7mJZAdiK+Gq8EyU8F6NCYMtSfSlw5NqgCAZU3lstOuFZpydD33AwdENtYG13DydMmrA8Hym
	bnD18jBmiuYand8hMh2m60NutWwOLgLsX1V3ttSmHfFTTIqTn3i6Qon4Rc+wotCvRvTi8KFMq/E
	3SjZEm7M0M2OcK8TcgcfMxP6LVrGj7UVTXy1TvBDH3qrJpr4kkl1N/aQw1Pzx4aqwjba/hWHAuc
	ReNMnWYG87cNoPARUlRsvoiQ11OPs7Pcc7wQ/hGrDoiEwst2UtNEf9yq2X4zKo73XebOqxWOfk2
	Qsga7/f1rw1nj14/EqSNskqRucutjZMxD+5rPT2dv1DdpKV+KOu3NhtduxZTx2lm3p3/7KdvWUa
	YkDABIEYoAoV2p2U1q
X-Received: by 2002:a17:902:d587:b0:2f5:626b:6fa0 with SMTP id d9443c01a7336-2f5626b7188mr24151065ad.12.1797579874983;
        Thu, 17 Dec 2026 23:44:34 -0800 (PST)
X-Received: by 2002:a17:902:d587:b0:2f5:626b:6fa0 with SMTP id d9443c01a7336-2f5626b7188mr24150765ad.12.1797579874481;
        Thu, 17 Dec 2026 23:44:34 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f54d44129esm33757075ad.59.2026.12.17.23.44.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:44:34 -0800 (PST)
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:43:51 +0800
Subject: [PATCH 1/3] dt-bindings: phy: qcom,sa8255p-dwmac-sgmii-phy: add
 SA8797P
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
Message-Id: <20261218-qcom-sgmii-scmi-sa8797p-v1-1-c16e2ca405b7@oss.qualcomm.com>
References: <20261218-qcom-sgmii-scmi-sa8797p-v1-0-c16e2ca405b7@oss.qualcomm.com>
In-Reply-To: <20261218-qcom-sgmii-scmi-sa8797p-v1-0-c16e2ca405b7@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        bartosz.golaszewski@oss.qualcomm.com,
        sagar.cheluvegowda@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
        hongmei.xu@oss.qualcomm.com, Jichao Zhu <jichao.zhu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797579865; l=2777;
 i=jichao.zhu@oss.qualcomm.com; s=20261021; h=from:subject:message-id;
 bh=I7z4nhoMv+PMqYh63j5xRxc9prI2qZHg9jnmw0aYa3U=;
 b=f37e6Yxm+wKENCqKpen96PGtlD1kZtGEExaXm026dI4IpL2rjTGhT+67tlap5XWtHyIi1q4As
 VVRV3FOdYZMBPrNlOR3NH3ctcWJh2KClTD6+tuL/kNrsIHfAbEm9G5K
X-Developer-Key: i=jichao.zhu@oss.qualcomm.com; a=ed25519;
 pk=1s8jEyvQad1T6Qyynddcck8l8aRFphzV1wjxMOmG4NE=
X-Proofpoint-ORIG-GUID: C2GxhNWAAIGV-U9c_yqAjaqgS0i071e4
X-Authority-Analysis: v=2.4 cv=EuNHPicA c=1 sm=1 tr=0 ts=6b24e464 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=cEEe8-twDia8o9xtgNsA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMCBTYWx0ZWRfXw9KnQ+tClb5w
 PtEgH10A7rcTgMF15R+5R8ilWCPW6gvhqKE2yoZUnjqwsNUQ3WMNzyHVIrD0YNsOXWStC8CNYM9
 Up49BLQ08ExjfFaSxW8l3pZfQFDAFZlbpUPUgLFWYQbjdMgiJ4ErCJPdcRSltowzIekzEhz8KNp
 tbsQLG8tcC19kGB8qdvkALfRp7i1lNdQBaMfsLpfxbp+C1L911kYv17vMtXRT0Q/X8faO3tqdj0
 KHJdaa30lR/ofErQ7PVr7e1SuDW0/ieEQuVesHhA/7BIpy7ZXftogOxGasuL4kbR7mQXajM5fIS
 njncfVk8afMD8dwq93Ora6glmbPnRdPX7W2L6NJkJxF9m8gCizJsxuZUkiWvmD4bvSTaYxYLZ8H
 nQMsFGv93f9lrTGnbrIzLgSiaYI40jeZV42fp7xB0TBsUZLQGy3MJwMrUtaEY8xKOgR79u5TE7M
 VI0QZ+ISbdpmucdMdvg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMCBTYWx0ZWRfX0eLjmLu3Gx0m
 9ZR9KG9fV9j0p709hDJ2t/XsG5X11rh+VWMvZ1WTmAuze+gPBaJJBPcvOs9JRcSE5x1Rawm5csq
 ddCXm68HzicMJNVaE4DcxhSEkv7meWQ=
X-Proofpoint-GUID: C2GxhNWAAIGV-U9c_yqAjaqgS0i071e4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 adultscore=0 phishscore=0 clxscore=1011
 lowpriorityscore=0 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180030

SA8797P has a firmware-managed SerDes PHY like SA8255P, but it supports
different interface modes and its firmware exposes two performance
domains: one used only by 5GBASE-R and one used by the other modes. It
is not compatible with SA8255P, so add a separate compatible.

Add the SA8797P compatible to the existing binding. Require both
domains and their names on SA8797P, and keep a single unnamed domain
on SA8255P.

Signed-off-by: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
---
 .../bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml | 45 ++++++++++++++++++++--
 1 file changed, 42 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml
index 4cbf1c271440..e98a959f8676 100644
--- a/Documentation/devicetree/bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml
@@ -11,18 +11,30 @@ maintainers:
 
 description:
   The SerDes PHY sits between the MAC and the external PHY and provides
-  separate Rx Tx lines.
+  separate Rx Tx lines. On SA8797P the SerDes has two performance domains,
+  one used only by 5GBASE-R and one used by every other interface mode.
 
 properties:
   compatible:
-    const: qcom,sa8255p-dwmac-sgmii-phy
+    enum:
+      - qcom,sa8255p-dwmac-sgmii-phy
+      - qcom,sa8797p-dwmac-sgmii-phy
 
   reg:
     items:
       - description: serdes
 
   power-domains:
-    maxItems: 1
+    minItems: 1
+    items:
+      - description: SerDes performance domain, used by all interface modes
+          except 5GBASE-R
+      - description: 5G SerDes performance domain, used by 5GBASE-R
+
+  power-domain-names:
+    items:
+      - const: serdes
+      - const: serdes-5g
 
   "#phy-cells":
     const: 0
@@ -33,6 +45,24 @@ required:
   - "#phy-cells"
   - power-domains
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,sa8797p-dwmac-sgmii-phy
+    then:
+      properties:
+        power-domains:
+          minItems: 2
+      required:
+        - power-domain-names
+    else:
+      properties:
+        power-domains:
+          maxItems: 1
+        power-domain-names: false
+
 additionalProperties: false
 
 examples:
@@ -43,3 +73,12 @@ examples:
         #phy-cells = <0>;
         power-domains = <&scmi7_dvfs 0>;
     };
+
+  - |
+    phy@88f8000 {
+        compatible = "qcom,sa8797p-dwmac-sgmii-phy";
+        reg = <0x088f8000 0xe10>;
+        #phy-cells = <0>;
+        power-domains = <&scmi_perf 0>, <&scmi_perf 1>;
+        power-domain-names = "serdes", "serdes-5g";
+    };

-- 
2.34.1

