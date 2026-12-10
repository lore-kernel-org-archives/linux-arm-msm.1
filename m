Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910049;
	b=n3nQLInIdiuGgoSJOngt2zyEPE/EutxVBL9VGfZ7IJD8RIV3uihR1emIt/BDMIywrFY1
	 KU81WoEoU5q6kBMmjyWsR0S6tt4OfS8XxIVb+XmOb4xNpOYEJg4ILERWJcpL15+2VpDDP
	 MEM8q66a2+Q/K2D2wA/2z2GTQXHr48tSKvRIHV5XBDZh/hLO+JVOR63GpENyjMs70ASKy
	 jlqLRFeRNPxD5l1acru5lVhEqttCAvFH/SmvWaXhMKdRAF0pP/cJt9LchvYXlmspWQIfD
	 CyihUC73RfY9AON4itLgsGm+llnsx3g65/1W64E1sg6c9NC+eAv2CaRjtuJbHfuJGig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910049;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RMEN8asQKbx/Ar7zd/DwkqaXVO6+i/RJ4kE9Hk50+I8=;
	b=VjpyVAAYp80HllY/k38e0q3zbHzx5BRAIgUXMQ3WMix2EsZ3Zm/6DJ8a7dEbKvfr7baW
	 TmcSQVl65Dsf9S8hM99tWur6NshDv5Q7r0ZB2fFED2GLVtznVS3ryMNask0OdgXLnEwy9
	 XTEcuM9oqdREw7ISPmSehKdL3/3mjQMzUd0a7k3XbJhnx/OTNmEOWDMjGokIve3DnRdUO
	 VBrGYOPe2TD28zmi5Km7YdUuYDJU6dLauAtAixjCV2sJu2CHY2lhMBy1kLHEBtKxJAnr6
	 Iuw7+Jzh9jpGK9KKQTn8E1KHJvnAVoIKS+RRMS+XWUj5Yjz6JcAqGUEA0ti1PImcINg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MlioFYMW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WZh7xim7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB01D606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:40:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB01D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MlioFYMW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WZh7xim7
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BACtV3e097968
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:40:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RMEN8asQKbx/Ar7zd/DwkqaXVO6+i/RJ4kE9Hk50+I8=; b=MlioFYMW4tBcEeqL
	9lGgUQZEovjJImekXfdZDqMOH14t0R9F4uomadDX/poqTTTNmlHnYWKdTag0x46Y
	yajd4Tf1N54CyI7U9/ANMOekv2U6xJlRYQJ3IaM90eWot78gjtaoyJQvYIdOC5g9
	6jC+YG61f0HyAPaGvldmpG1Szi2qjokdw0eOQQBqONs51m9KiVRKloLJ+v8aCCF9
	ajqAMtCM7zKZLx5TlCbaeDiX+Mm6NVPrr9e+qdVKINvJsEwuLIyWr/343rWaNhik
	Yfv5wIYpENRioYchA7bgu9kaI+090eb28k5qqLCmB768hOWWKa7PryxLSx5R+AKq
	FAhNQw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnghcxx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:40:47 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f398eed127so27323155ad.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 05:40:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796910046; x=1797514846; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RMEN8asQKbx/Ar7zd/DwkqaXVO6+i/RJ4kE9Hk50+I8=;
        b=WZh7xim7sJ30FtknYpNCx0IlVGUumsleudbAubiyFHZZR7jpj/gP1Qw5U2J3d1Qy0e
         dg+BCmeTWj98PG77vFtk0zgXOxHiZnkcHKsIHWDYCp5TE5+ZTam3Lm4IPgAM1jGwGWeR
         ji/HfkRbkLix1W2LSt7J+YluAJ9K7oBPeGpmQg5thSb3aRYmPRHHKg7TlM/4x78HZF2B
         BvRDMw+cCiQzdic+31k45G41tf7kouJh06gyGhcGgICWSuRglmT10Wz6szbn1zhhInAL
         932aaaS6cpYGe9v2ZqsqLXubZc/AMYM+XDl3xdW6p8jyb4a4GXOXYIyZt2/4vaAQhIwr
         os+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910046; x=1797514846;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RMEN8asQKbx/Ar7zd/DwkqaXVO6+i/RJ4kE9Hk50+I8=;
        b=rvBxjOmGunUjIOHsvR0IjQg8YwEpxgR0U+kzpDHP4tDteecGtna7kcF+xPNI98mbBp
         AeCbCYj7rjCVjbQMXbtYFaB7awMhYGo0CpRKhgrbJH9UcVM2GwK3PdeUOGxWFBOnOzeZ
         3tqgvVLur5TZH3PE2G7BzPrMLloG72lXJF/ITnH6nosoC5qMXfa0PBCNQes1bDC636mp
         S5R2YZnOmvrZbENNhpSH6sOAMihnLtlwKezQuJziVgloZFr5zeDyaJ1ToVitVafycbtH
         7C+ws6UPoQR25IPPaHWU8d+8UCaaeeKNu1B2gX755f1Q0T/fJ7NnIyjhmgsa2U1xWRy0
         3WAQ==
X-Gm-Message-State: AB4q+uHZBdWrT+02m05a7hLQaqkBZzA26H7pWiFI8F2RZ8n4ObxpXZSH
	pERxux3JpsSTEfZtWChOE5lKjMsYKAXfKYd4apb9C1HCcBgn1Lc4xRnrXAP1Q1zMopLFjE8BgOz
	gv6CbPm4IMfnFl8stX0J65HDVNlBHDl1TCze0ACWeKexsu7GnE52Wh3vBFidXkMyp/SKV
X-Gm-Gg: AZFdTZdfIgbhWfqcig60VH3wfC7S65UQ2B4cB9gJrrHUZlL6/awiu4Zvl7TmE5cWIOY
	sUf1Q6HHp5xwyAEcgyhjEfitnstnVGDsI6lm9UekLxwxXM+V3NTrdwOIwGhsWAaxog02d7z4PBq
	hjCfPbSZdllkzWiUJjLTcgDh0LMLccxgAViofvEsg0NLsTThjwR8y3fvz6lgAjXZhOSPKHj4Ifs
	vWUvxpQHTRSk7g6rksj848VOn3xHLBQnrsUHPTwX45qi4t8JeBLwMiIt4bfRyZJRziGGUeWduZI
	MdYL5uGBYxh+75UY+agcD2gKIjYoR9UdNVfYfsYG1GLzbt9AUh53mFITs1Ppe70JOj2D8NnULxl
	MprJXXzg/ExH04hv9jgDAsWuhneY3RTOfQZGftsJ5GeCyxT3mErF2JvhVUj+DL0yWpJfu5nFt0K
	dSkQ==
X-Received: by 2002:a17:902:dacc:b0:2ef:d981:9576 with SMTP id d9443c01a7336-2f42c53b6f4mr66611155ad.54.1796910045925;
        Thu, 10 Dec 2026 05:40:45 -0800 (PST)
X-Received: by 2002:a17:902:dacc:b0:2ef:d981:9576 with SMTP id d9443c01a7336-2f42c53b6f4mr66610825ad.54.1796910045461;
        Thu, 10 Dec 2026 05:40:45 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c58eesm40394045ad.34.2026.12.10.05.40.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:40:45 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:10:23 +0530
Subject: [PATCH v3 1/5] dt-bindings: phy: qcom,sa8775p-dwmac-sgmii-phy: add
 Nord compatible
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
Message-Id: <20261210-nord_ethernet_serdes-v3-1-ea7a25e2b89a@oss.qualcomm.com>
References: <20261210-nord_ethernet_serdes-v3-0-ea7a25e2b89a@oss.qualcomm.com>
In-Reply-To: <20261210-nord_ethernet_serdes-v3-0-ea7a25e2b89a@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796910036; l=1322;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=jofsL4BwJJyig2dExkL+ti9gB3WV6v1+AVTHScqDJ6w=;
 b=e9fUcKDKpN7Ob224AZr/ThUjIuAmP40+y53z2OpzWa2clRV7OHAoYTfvw1nT6z+514SXq3+SR
 E6nV+McWxOICtHT3SGasC0/zftJg3LgR60ruKAaDKfJKAk69CNpYkJj
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-ORIG-GUID: 0X-LadbCNoC5b1oNW2_oRc6UIvZ6rNzL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NCBTYWx0ZWRfX+qqFcrIOhu3q
 ymHWdpNemCtkQEcc/goPGpMCPWXL2vZeuG+JSPNtV39NwC0rS/I3XhfqRIy4Kd/gnIEHWmxSWHr
 Ko+75ZctH/DKWW8xEOYsKRSvWWwcz0zMjuiNGqbkKN+Lxs3+Wgxq8gBqsG1qdwzi7v9Pz7UcoO0
 FbW2NaU7fy2ID213ZpnFtiX5vmC1EGAds6hmUiylZcd30CgyR1iwELKT83WKa0Oyq7J5MjgVL00
 fZUhISadL7imS556H9WYFqMf6eD+ph3K7cTpygkPwnAl95pIz9vo76VB7aDdHTeMT8WbwDertJs
 JyHEAgRL2sBFH3e5y2sNqufj5J26ZjKK4VJi2deBMlCtFnKYPaP5MPC5z6j14A0cx9beI40lvRR
 1DqVsth4OYywr7FgJI9Aug9fZKWbrK17J/tsFTEWQ0qvqKwxCKRoX3KVKdKh08Uts+Q0rkycZdF
 PTgEqgV0o9ZIy2qFwAQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NCBTYWx0ZWRfXxSgWU2LHxE9C
 fYPurhPyiGT01ekAMnXfHkChMyCvC1xuz5XLJYua5zbpiDaaS78msyOFw/oPCTnjSkzgPJfdtO4
 cjzgQyTKF/Gn4XBb4bwW9JkKjKj1DsI=
X-Proofpoint-GUID: 0X-LadbCNoC5b1oNW2_oRc6UIvZ6rNzL
X-Authority-Analysis: v=2.4 cv=S4ZMU4sP c=1 sm=1 tr=0 ts=6b1aabdf cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=rKA-vH6nIFnrNyLHaiQA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100054

Add the Qualcomm Nord Ethernet SerDes PHY. Its QMP v7 register offsets
differ from the QMP v5 offsets used by SA8775P, so it cannot use the
SA8775P fallback compatible.

Group the standalone compatibles into an alphabetically sorted enum.

Acked-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 .../devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml         | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml
index e573abcb937d..f1dc86b2118d 100644
--- a/Documentation/devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml
@@ -20,7 +20,9 @@ properties:
           - enum:
               - qcom,qcs8300-dwmac-sgmii-phy
           - const: qcom,sa8775p-dwmac-sgmii-phy
-      - const: qcom,sa8775p-dwmac-sgmii-phy
+      - enum:
+          - qcom,nord-dwmac-sgmii-phy
+          - qcom,sa8775p-dwmac-sgmii-phy
 
   reg:
     items:

-- 
2.34.1

