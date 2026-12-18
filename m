Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574205;
	b=IiPiWB6GCVg4RMTs4Jo3nCAPxQnbi+nF3JzNl4wWtD643OXQkiHzLz0kZUeFZp1A8AaV
	 SexHc54sD7H7fgw4qCmX2/jFvwRt8nHZ7nkfeGN8CNn6sdRnok2YhPHhOKoJkamWty9Gp
	 DZdUQM67M9OU3u3A3JsViFTcP5DB2p9Qfl61O9n3ejdZ2/YpWyJV/kAqy8zSZzmZZCNI2
	 Ee3D18TMATp+IJvF6MWSdS4j7hYhv2wVN+dPCZYgoR2KHZ5agVIYeFmOY1+WDlnmEzVaE
	 hNzOd1mofvYYaZcMzpD8pv0gAXaxtTRIkwmYPWaf05khPCOVZBpDM83c/CoBqPtojKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574205;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=XY4fK4wFjwcm57G4SpOLgXx+DP3vNpiD1nWfcWqTqj4=;
	b=uIiycP+6ohYDucjlNzyTOJrTaUnskkRVQ7ahJFKS0EeAUlQpAtayewmWHXvx548xQsST
	 UT8/VJor3jfpozG6lR4AT+ih9G+CNHVbTt1AuTy6FHpYTzihysXxP7Ag/oEbj1E4iZ5So
	 ZY5TIpmw00rMk4v7SThR7ixSqL6rfhuG9/TWa19Ks8bY01rf5bzenncPbHOlLiLaEBYK7
	 6ZITQLeEVfaQTdUAq6PMI6IQmiPelDgP50eSbi0r89CZnDNhXNrfj33clRkelID/EfAvV
	 AaMLQIRW8OHgbY5xbEplhnPTUWmPuaIxTb8QwpMzCUq6b0D0LGWD2B6HoJNHiKc6+rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="eq/D51gn";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hEWCQPjV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8726E606A337
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:10:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8726E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eq/D51gn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hEWCQPjV
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bJ2L1305356
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:10:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XY4fK4wFjwcm57G4SpOLgXx+DP3vNpiD1nWfcWqTqj4=; b=eq/D51gnOimVfkGX
	CHdbdGaVtRqTlArIrKmRlTB030T2UFE/BXJPsHHjUGUNm017kJlnVkjWKwlCZKQ8
	O2whScSuJqBmO7YQFOQMTS6A5uQJW4W83sIpIUMbDOY3niJWWfJj+/j1a1n1uVfh
	rH7SqnIruHsuUh8RSrW1SRrabqFkzejSW7aDj2QxQDthBtbTf5w8j2wTnzTAt42p
	7DzhHK00kU7xjRtbaLerdeCcvjOOUq4aGbFtUw6egnkPURmKNMMLdEjj3ydNYKro
	/J05aPMRpXuUuVSdVE8e9WhG1rlg0Wlch4p42zpYskMm106gAwNhDdv4/u9F8K+l
	LYNuPA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a146k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:10:04 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-944138ed63fso269408385a.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 22:10:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574204; x=1798179004; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XY4fK4wFjwcm57G4SpOLgXx+DP3vNpiD1nWfcWqTqj4=;
        b=hEWCQPjVeOEaGhoPy73Lh022avkWbPJO8CCaHzXGxbG1PXTeeQg7eW4oeM3bItSl0E
         7LMj8n1rWrhOilamaE0WUNtWML0VICuJn9wAKq1s6b2pGz3N3Mka+VNNG32DEBqJ+EgR
         Rp5e0J1x4EB/zNelsY9xi05JEdCZNK973y26K1kC3hVADwfmcVxyuD8RN89h17FS9skY
         wRbXCRQoSi/etCICuK9m4MJg/pCsXv5PY+8q7EkcYrkvr3uykDkuIBkOO/Cj/d/QTSE7
         QMDqcQo348Ug+RiLSJ6PguU8pwBUtc56UMc/0uLlFQQyb9Oygo/eqQ8HQVAnI9DZIP/p
         Wl1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574204; x=1798179004;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XY4fK4wFjwcm57G4SpOLgXx+DP3vNpiD1nWfcWqTqj4=;
        b=2cCqOjM/Ii9iVHnceUjAosurd2Hrnl20Q4j7mNl/0LAbrjfbSW0ITwS78zRwee7UH4
         rSScrwDf9m6nMWmAO9ny7Ifbx2X51GUfpvM5/IasfPEQ1WYOnYoeapZAy/GBeQwKx04x
         7NQHEim92/oZli4SNZhE+r5CGo7u4f0lR+uXl1bHla1Auf/6WaUEJ4IG/oUMY2jTNY0q
         gqDjn3glXrq30ve3WI+bAv9tOlG+SeLD6qySXEcyhzyCLgwNNHdsNcXBlD362RNEdHgu
         yRK1s6K9Ki5PNwfVckgk3KzHr3+grAP7Wn+3HaioapDWKJOf3lfPba/HYGh9wn8ns0oT
         ggnw==
X-Gm-Message-State: AB4q+uFzXCNr7CXCWtmbm7Yev7DRylfRitx/NIfsUSmeSK6RRScgveFU
	HlcAvVlIC46t4uVNP1+1Y0akEC9mfcWRrKUyNwTdNR/7QMIZHFNskX2PAkPgtxjrkbNqNKNRkw2
	GmgdvF4lkp95NYY61cYFuzLd632+Xo+PPUIgIJW9CR0HRL4cCZaCOHYzF7FGx4JppnbHx
X-Gm-Gg: AZFdTZedMxG6FJz05mfqg30P1Vk+HbX1N9KWR5UVdYJJu3z/jFZFydOmSkIR8Wm07XX
	iGVUygvTIx+Bogr6C54BiUCieXsI3nkDzd/CjtXlQVINeFsOKMBn4HTC+yapoDaS+jhRMBlsfrV
	BuYUhUVd9G0kaE0Gmg3nJVoW2ghx65g2d4JWQ0mIQTh3eMxgLGT3KadRk3wVtMBJaTnxipz29le
	LV62yqCO5gpCSPUHno8m3xHAlZk1mj1lzvj4VvvVDu04UQLGM5sEFjrCVaP7gaEFY0wFBM7uh9a
	pIhLQp31YSJZTLQf7Lj1+pYZfCjsu4KMyP/l0jDMHHp11gDSmYQLlI3XWdnp+FyjG+LIu28qgld
	y/7h6U382kmHpVHaagzUzQRj7acHTDFt0tKoxYFxt/JH39bjA12cbQueqdij7O34SI67SReGLO4
	k2VB8q/kasOV1o4xHFfqC5xSWNYydqRpUGoG56bKZ6/iFcaCQvoUcj3P5A+kvI0FQ7S39f1/xU
X-Received: by 2002:a05:620a:29c9:b0:94a:8da1:16f7 with SMTP id af79cd13be357-94f1326ad8emr806146985a.57.1797574203611;
        Thu, 17 Dec 2026 22:10:03 -0800 (PST)
X-Received: by 2002:a05:620a:29c9:b0:94a:8da1:16f7 with SMTP id af79cd13be357-94f1326ad8emr806143485a.57.1797574203021;
        Thu, 17 Dec 2026 22:10:03 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.10.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:10:01 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:09:31 +0200
Subject: [PATCH v4 10/17] ARM: dts: qcom: ipq8064-v2.0: use the documented
 tx-deamp-3_5db name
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
Message-Id: <20261218-msm8974-usb3-v4-10-c57330e55b5e@oss.qualcomm.com>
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
        devicetree@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1046;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=nYGa19elYJgeF0LCkM4despC1WUp3aJ6cR2Ow6yb3LA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJM4guCqu56fTiXysDnDxzxK1ApUpqsSdN6EHH
 Nbtptsy+vOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayTOIAAKCRCLPIo+Aiko
 1a3FCACjbY4W2oE3LthlgkkxsMaHlmTvLPqWbjpdl7UCDmaa025NvIXnTPs8yj+lWvK4mQ+ILha
 MpYn5DvgTfuA7Pd+kz5+/T9I+K8nrEFsFc5N31MlZrZCZM8FcsPiUDM089CadJwHBgXpoo0ydce
 GhjmeisP1CBtaCuy054oNF5agI0/GLBSeupnarcOLcNga5eixZGNionWvp2vTpI3R0pmGWO5Tcx
 rGm04RmpYGICXJ1/v9VMBLcGrlOaMKvMlcZPvsDh2ZmeNF/iabDE996tODN2eiIqaReJ8p3LBLF
 A0wN1Ib9TPbKhFpeaN/vAR128EBiZ5j2QM7Q1LbD3RulsRW5
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b24ce3c cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=7gyV0JKufgaRcpYRVwAA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX8rDhzleeUzsC
 ch0stSC5HYKj/buv44CuPLYDVWfsVThRCRRLr2Tvm+uo7ExHEvN9Mn3lS1v5ByV0SsQeVokE6rU
 Kaf4ZljPhv503o2LCLXqe57CNonmAFC9dAXb6I4p6WNXzuW3fZq/2I6cayaHtNlXxyai+A+AfEo
 G0yyqIOK21WvDJsjPm4DKU3cxtfJ1WWdUS1U0MGxOnEUzEglSwdwOEMjT95kxTkSF9kKt6GCeNh
 MITyUX4zGSqyZZJ/+iwR50t6JpOLNGBpSMgr+42aiazzL681ti6lVrh+6fnM9CSfZWkwlamCCgP
 oGAh6CKaAR6WmjCUranZPi3B8Xd/Y87RfRM2OZ+b+xieOCcSTQYibGfSKMpQ9zyT85868K9nnFf
 naks5GOGZsMdqamJ1miTAUpTxWvLDIM5P68yIBLk1PkRzeP0TEPwHg6bAs79Jad4rokWWLpLgzo
 P0G/kLYv8catZNqLqzQ==
X-Proofpoint-ORIG-GUID: e0OAMXylubJ2Pt1eMhE7Q2-dhINoFCYf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX6VObJac0qG6H
 EsTKvTHHUbzO5UKMC+e14XRbLX0a+e2Ht52tWQekLGu/w3Bj5v4lqrUeGuKG9G7PR+M9GNwnqkx
 273mTUKZNBThBjMMqDHtStRrNutZKYU=
X-Proofpoint-GUID: e0OAMXylubJ2Pt1eMhE7Q2-dhINoFCYf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180024

The SS PHY nodes set the transmit de-emphasis override using the
undocumented qcom,tx-deamp_3_5db spelling, which the binding does not
allow. The driver now parses the documented qcom,tx-deamp-3_5db name.

Switch to the documented property name.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi b/arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi
index deece92f610f..a937271e71d2 100644
--- a/arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi
+++ b/arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi
@@ -59,12 +59,12 @@ &sata {
 
 &ss_phy_0 {
 	qcom,rx-eq = <2>;
-	qcom,tx-deamp_3_5db = <32>;
+	qcom,tx-deamp-3_5db = <32>;
 	qcom,mpll = <5>;
 };
 
 &ss_phy_1 {
 	qcom,rx-eq = <2>;
-	qcom,tx-deamp_3_5db = <32>;
+	qcom,tx-deamp-3_5db = <32>;
 	qcom,mpll = <5>;
 };

-- 
2.47.3

