Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655157;
	b=R4k3wxjals/RkW/+zQNgJAaQamX6HnNNjjNCVuYK3AmznXYx+jSUDeYypdyYmhnUufBS
	 +Dqaq7SgCV2glpfM2ptKua+wkktPDq8BNN4yBKCI0qfR99u/jq84AiZRzy2SAi2D0i//r
	 tw9kPrKCAc5+Be5dfVpkqNJm7RxIHQW7K0HYCSFVYdrGc0Lab1GuLuXpYlNyTnwRwHcwX
	 hdyO2g+kOEXmaqpkflwmNzk3hJZTXBhvgO1hL1RVKA+3pPmPOy9m7LV1ieNKWIn5iPMUE
	 2sJEa1LWHfdlvhwjDBwMD9oF9Qwi+qe+pBGEKcqw/SDAYdxljZFQ391mTs1sC1J0sBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655157;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uxoCFaoeGRt4I30/6qeDrY0crzJYt9Ecc4jD365tFEA=;
	b=0Ju14292y9x53In/LJp14gqQFOwLACeU362H8hfjZxbguYlqgsjb4mjtJTfWTrWUjDkD
	 58F4ObN00kbJsYTfFQjC1vym+YtJWJgcetoESMPz1moH1Xv6fpnk2wRBc8StufhrI3Um0
	 Nr6bqaVtM96ncDn7p6Ou3V4xB7vuYGPoiHli9W/s05ONG8oKSkAPQRNfy5QSElnK27WWA
	 AFnfa6DcDPTkgOhkGYh+zyVWR2ZXP0/jMq1fyCij2kmrtIzLntyMCAvHMliBWj3K3VCh3
	 TakkL/Ou3dOXN1sNb3RBOFag7Ww82CjHDLVzt5by7tYc5acB1U6WhRO3hbftlZ5lGPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QQBIGVBW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Uhdf1tST;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B6E4606A32F
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 04:39:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B6E4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QQBIGVBW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Uhdf1tST
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ3Q0ZJ1377603
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 04:39:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uxoCFaoeGRt4I30/6qeDrY0crzJYt9Ecc4jD365tFEA=; b=QQBIGVBWVyLJivCD
	u+/kYRMq2y3zZD3QnIKQkb7IPjsPgHIXWq98B5OFYVbAXRQQgB0oEKzmTRAoTN5E
	M0cMAdll0vECU0cXMsw0ktpcDmI9cE/2aULKnXkD8KT/v1AtLsyd/fY82m9BFLII
	DfTBeDHaYRLnQ+qc19nI49DN88CJSOgEgPgoCzLbPbyMdknZIqN9zcS3eWdn6AjO
	gqvS7nhyg9YXFlbcUd0QMLc4JG+HGObLi+nkUp6GgGK9Vldw+xJXYCdVA8QzMSdq
	252iKi0Bd9JIt+w3yVghaNnEWkOYDdhklxKaa9kUOeviO8BFueLGqd0cSNafNi8V
	GLNfrg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj0ug49f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 04:39:15 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so3130374eec.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 20:39:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797655155; x=1798259955; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uxoCFaoeGRt4I30/6qeDrY0crzJYt9Ecc4jD365tFEA=;
        b=Uhdf1tSTUbHEqb/KhhL0StvZXuUHUmpoKIGok83t38nYSCY6mgQLDmAD1Dk4GtGnKT
         s+MXDniKHJ22X7SoR8TuD0LL8hog5cRHTnvuNeqiuEDoE8qD7+7GBRg9OFhympifdwDF
         +0viB+gVDebyCTScUxhWmPUZET/gJ+N10MRPIdFSfeKNgUUSsi6taYpG/6ZBBjnKczR7
         z4v9stdC8aXnKyWNlNV2CuKogq5KzIGrS91qZI263HOyqbas6fMctGpBohXCLpoCtJzp
         ygk2VDILfzxq8KN5iCp5aaBzHAM8+QpfHegJxcY7jB7TEGs4IBLEKLINBm4rmSHMrHIt
         V7vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655155; x=1798259955;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uxoCFaoeGRt4I30/6qeDrY0crzJYt9Ecc4jD365tFEA=;
        b=kTnPIfQA7cY6zOLY0rUtsKsopFQFVUG4qPOxXMv6zUcNwMuRoqy8e2a0o2Avf9SObr
         sIT+AB3JCzdp6ChRN4mb1SMk4ynuJxowW6ZQNHCrv1riE32Twd9K+CinGYIWg8Hx4cUR
         cdGlLXHPXi/9hBTg95jOD/3xfgf0o3/K10QYuG5zjGcOTnwNBtkgJnM9NZCc2pOHUPhW
         XD3YsPfrQf4/JstvOeKFNiCKNe3ygZdUFqwNlYEBXvUnoVNtFZUS31DwNo/MOzLmxGBs
         c1deLbWeps/IjmTGfxJOFtHqjZaa0Te/aNsdPIDDmai5bd/d7rEOhu0KB8UDz2p/Aqj+
         KdCQ==
X-Gm-Message-State: AB4q+uF0iYWVbQEJq0WxB2fJRbqZK2oxe154uyCyNEmT/wmbGx/p6cgk
	wkOJlMbnTKW1ubL+SkW+SexciLAM3ylKJ1nsIdwwcTn06I5QPbMKGUQLZI/JWp5L/pUIYJ4RVeK
	HTTfCMtsL8ryZpwyifOeSU1dBa/LpKqKqRRwUWuEbGiWCceSz+gCfin13upCZcalil545
X-Gm-Gg: AZFdTZcr2GvsE8GhRzzmTqFARVEwW3E0exIMcRoXi6CXFSYRIdrMH0JinhJAeJwtXfh
	h5dBwv9yIBFUBSGqSJ9fSkDvfZNt+vrgqL4bWYXpSULE9IvMZ5BAH1bGyQ3+Ar2XrYHwktxCKKv
	ySCNWnj4TtjcPOWc01R+YFAIH1xz9f79soRN8uQHfiQrx8qq4XS+2cc6F6g6aSKFajgyIdcGw6P
	dLpl3gjJMwpEtz5LoB95y1hhrYitF01gT3LHY0hgKDvIO4xLuE+s6wGEHuowUPK6LzJQVyMOW4W
	G4AJkTyYO2DKVJzxEpA4nR67jXvqclwgLbNiqyRtF0qe9AL8q81dIOnTsNa1Z5i8jt1W10oPtsj
	cFo44uSrK49ajO3vZTzPFqsg2Y1wqOEyWtD2+D1hBtpT5iuqxtzwrhNvXlyBmYHYClAFiw0LTY8
	QUy65IdIQMW4iywEX/zhv3KZssmXdAH8NNFGHFAtCfFvXraL9lWTdDh0cjtuOaEpm1WI2bpyFCb
	K+qOLEr6jHa9WQS
X-Received: by 2002:a05:7301:1f06:b0:386:5adb:ac25 with SMTP id 5a478bee46e88-38a9a38f3d9mr1041563eec.22.1797655154974;
        Fri, 18 Dec 2026 20:39:14 -0800 (PST)
X-Received: by 2002:a05:7301:1f06:b0:386:5adb:ac25 with SMTP id 5a478bee46e88-38a9a38f3d9mr1041504eec.22.1797655154433;
        Fri, 18 Dec 2026 20:39:14 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm2093311eec.20.2026.12.18.20.39.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:39:14 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 10:08:21 +0530
Subject: [PATCH v10 11/12] arm64: dts: qcom: ipq5210: Add SPI node
 definitions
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
Message-Id: <20261219-08-dts-v10-11-bb55f6058f9b@oss.qualcomm.com>
References: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
In-Reply-To: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX2PT5/AMs1k8q
 akgybBeA9wgmEok6W8/mgo+abZQqixfRTtOlDF8W8x9aD+zPT9zxtkqWvwTde601Cs7ylfiHDOl
 KNDvVZfQWBXjNUgClBe7OH0S09j3LDiSS/myNZlaF7FZ4bxuMCb8h7WQDLx6BvFOgTcmVrDQKND
 FwehDkof2JahtBZum+WWhOUpbonE/dyPvnIiwGhgWyOqf5jtYsPBPejz6o4GJkB8nse3o4JB48Z
 VsbqbQRRtkjDq3F1SGiMYhdgZb2CzyVUcujk8xnhnSHT535qHb1rCuD1C0CBYVobws91Ysh78Iw
 N6JcjlwxqzGuEmXeqm7AqSQcYHCofPjQEy/kAodwrXSfkO3SVxcTFOKXCN9OES1F53LYlLaqc1e
 vqh2jmrwaiszTLVbfbsB5Bm0LUNtiD+UFLylHEhJLjrx0OBK0o5wmHzScfX9nEcgVdh9Z+Ydf+p
 xIk7MS0/6yXnqKlmuug==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX9oVFUbnO1CH0
 F/WERbgYyWaTl+frV5io6bEWLUrGxj5sN1mOjHygrWPM+SQIH4hDo47DFrNoJe2r06x/Wg2O19A
 K3ayQHlyP1wSG9edoWxGhfFlhNy+6Qs=
X-Proofpoint-ORIG-GUID: YNMOX_P-7X07wcgyoTiqPsSRL0wdHhRQ
X-Authority-Analysis: v=2.4 cv=P86vFSAu c=1 sm=1 tr=0 ts=6b260a73 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=ll64UZJxbc1SGzsXvscA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: YNMOX_P-7X07wcgyoTiqPsSRL0wdHhRQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 spamscore=0
 malwarescore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190018

Add SPI node definition for the QUP SPI blocks present in IPQ5210.

Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/ipq5210.dtsi | 34 ++++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq5210.dtsi b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
index 34baf6549090..f42a1487ab39 100644
--- a/arch/arm64/boot/dts/qcom/ipq5210.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
@@ -173,6 +173,14 @@ opp-32000000 {
 		};
 	};
 
+	spi_opp_table_50mhz: opp-table-spi50mhz {
+		compatible = "operating-points-v2";
+
+		opp-50000000 {
+			opp-hz = /bits/ 64 <50000000>;
+		};
+	};
+
 	pmu {
 		compatible = "arm,cortex-a53-pmu";
 		interrupts = <GIC_PPI 7 (GIC_CPU_MASK_SIMPLE(4) | IRQ_TYPE_LEVEL_HIGH)>;
@@ -464,6 +472,19 @@ qupv3: geniqup@1ac0000 {
 			#address-cells = <2>;
 			#size-cells = <2>;
 
+			spi0: spi@1a80000 {
+				compatible = "qcom,geni-spi";
+				reg = <0x0 0x01a80000 0x0 0x4000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+				clocks = <&gcc GCC_QUPV3_WRAP_SE0_CLK>;
+				clock-names = "se";
+				interrupts = <GIC_SPI 138 IRQ_TYPE_LEVEL_HIGH>;
+				operating-points-v2 = <&spi_opp_table_50mhz>;
+
+				status = "disabled";
+			};
+
 			uart1: serial@1a84000 {
 				compatible = "qcom,geni-debug-uart";
 				reg = <0x0 0x01a84000 0x0 0x4000>;
@@ -504,6 +525,19 @@ i2c1: i2c@1a8c000 {
 				status = "disabled";
 			};
 
+			spi1: spi@1a90000 {
+				compatible = "qcom,geni-spi";
+				reg = <0x0 0x01a90000 0x0 0x4000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+				clocks = <&gcc GCC_QUPV3_WRAP_SE4_CLK>;
+				clock-names = "se";
+				interrupts = <GIC_SPI 142 IRQ_TYPE_LEVEL_HIGH>;
+				operating-points-v2 = <&spi_opp_table_50mhz>;
+
+				status = "disabled";
+			};
+
 			i2c2: i2c@1a94000 {
 				compatible = "qcom,geni-i2c";
 				reg = <0x0 0x01a94000 0x0 0x4000>;

-- 
2.34.1

