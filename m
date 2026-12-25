Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798182565;
	b=E1+GBPnFut6D2IXXpsnMHs5N5vZji0Bh+zg+Fm866hQkenid77if2/j3kqAvn7AiERfs
	 /DCO+zoJhA6oKkQAK8D4Vx+LC81hxRWsjmG99O7+m0w6+Y8Zv13fz0kNbwkUtntDAnDWO
	 YYgA/4EHZjccA7pOu8O2lBRRG3ujYBUV+ti2Z6Rj8pvsJgHBHIlLd1vlD5arvBO5gxP6T
	 AF7SkK58pv59g9ZWd5Q+Sme2eZEVCcDAyTACHXmDUx7tdxHn9KGPD6qyGJSqAZHlxAqpS
	 HHbtZHyEgkdIcMCSXDE/6qrAtIl5mOHGJ5kYzQ1oVzy8qlsrw7zSr6qZbcLDKYUh/eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798182565;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=B16Ia2kBlcClxF2PsA1YIK5ruRBnFXmzzXydgwq/lFE=;
	b=eDiKmIaayw1dsqQpSPqy5aw9QY0IFxAGjlrV0V8gCPut4u4CMDmb9++9xkqZwiTh9B5Z
	 +AYJ3asKVUp0JvicRjCtzGntvX4jeIBtZq/pOvkMYZsBmxN+YNL4tSSgreNk0uck8h/Ko
	 JfbGt6HmVoPpQttxJkcumDiHSEjdX1bK84ejPZiOfYUl4+ZDPU++2zvGMfpdbaELz0OoS
	 n2i+IWFUZZTiex9Wgg/pOd4Ubll5Q6DBkel8/8QVE/NHbGrYN6OWObDzYI/Ri7tRXs2Vv
	 qB8kyZB58Jyn59UdPS5b+a1/AITts6wj/gDp0KJj1jnG15ttAsdsAvT5fPyXHP1WdMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=etWVh8x4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="d/cdfCFC";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8004B606A321
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 07:09:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8004B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=etWVh8x4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d/cdfCFC
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP4291d3195632
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 07:09:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=B16Ia2kBlcC
	lxF2PsA1YIK5ruRBnFXmzzXydgwq/lFE=; b=etWVh8x4K1Esgy4QP4moeyDyLgW
	7Ro3DHJYtO+bmgJ64QmXWL43rDuUxWy9u6M1gaHLsc77wReFex6eCD/ENGiG5i5r
	LuDBg6HYtueUvwSVLszOmmCIu0tqZFJxbKKXou+IbKioT/zXTASO2+KkmI+aTPyK
	/Ole05scCLSAPMdoMN7pt/ONTw5IGOthyeULX+DDg8SFU3MY4dmVBC8WPIswGrd5
	M4d6nx5ZdxnvU3fWvIo3hOTFKvlYTs+38nT6S8CxBFHZaDBeKgvqgsJsg6qslBrq
	mB/xGG6Ur8w0Hn9dmyhh/4Uv1EJRFAQMwSVW06IS2kqFFT5PWCg9A1KSivg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js26wagwh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 07:09:23 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38aae88a7b5so10885714eec.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 23:09:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798182562; x=1798787362; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B16Ia2kBlcClxF2PsA1YIK5ruRBnFXmzzXydgwq/lFE=;
        b=d/cdfCFCILMK/EcNLiewzwy1Lj+YombxI0NuKfJWKT9uloQXA20edwT7VwNM57g95p
         oy+bX7KEKt+MGHUXV2EvmxRjdI4YFfGHfCjADq9Z7DLjT8OsxqCnLAP9apWKstn+HjV5
         at/2cv3LA6GaLi/pFfoSEjGNVn1mIhDkKKNacOHDqnx1i692MU9Q2eDS990WoIUGbANf
         4tQQMhyhRJqV72nruGvwF9iqjUEMF92Fc1S1Jx1zv0q12hFSnI3gBIJ96NKkStI0/z5h
         WNaa0W5G3OZAdprRZVXPTijLkzWojQCtfndlCUFkE6pu/Z8AwiyvykAAgxSu86AIghnN
         kICA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798182562; x=1798787362;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B16Ia2kBlcClxF2PsA1YIK5ruRBnFXmzzXydgwq/lFE=;
        b=txFmXOAnFFno0qyibisxtU/QPJrSU6A1bhhoLT35JtXZx7PzeMr7Y/QpM1zoPc/VaM
         XBPpaxI8mUCh7H0uPPJKiuX+u3oBOzlxznrFcNgBNIvFhSqU1IQ9KZ6hJO9tNc8xtUqA
         IJ9SMcq5mdYUVBle+WTJO1VRlpTnxixy5ajOtaD7qEktHaSLjEUDHK+mK+CnZzfG3f3F
         2g86vvsZ6tp35B/49YcGXTuR3asAR955kNk5oco8n/5BEjhvmNg6ds3wiKsFIhqn++f1
         t8/EhMJdRbnpcN8xD6FllF7YSE6PvxHSiYq5xSYv5kRMr8QhL8YTyY30xU9dPWqmL3cZ
         Y/lg==
X-Forwarded-Encrypted: i=1; AL+hErEPgcX4cq1H5Q73F2Sr7wLUh/r1nKyP19e3FuC7SwuoMBy0zms81V866UXA8xQsXN63yVSu4BqZ7sH4AVgR@vger.kernel.org
X-Gm-Message-State: AB4q+uEFJoW2N0rVtshNLyufmeAPJqxYbQkHrENQ7TZ3NmQwCln6AfxD
	ctkYRQF/qCZnj5RVO4eHYrXRnKs/wTkHyQPkSRNgJ9u7aAYUpZw/HGufiSmR5bfPasA5YZqsxhU
	rrqKveQq2RZ72/rDRYd0jFdhd/gg6+L/HGJw1/kPOWWFroH8+dhuyv5CCZkjQMr9FBrT7
X-Gm-Gg: AZFdTZfjyGnSLg09arh1dnOJZ1KtFsGTjsiuO0TY9IqGWaJiTQY2O3+CaYHPeQyQmDd
	rcagfjVg+cmqN939PVp35VO0PMWWSZyzqNozvbtPJJZf7n5xo5hFGsqzAc0IPeYfye3Vkvn7EFM
	Edp99vSXSDqhUKXvZpe1x5iPQSGYwmTHJuy07BLJQQmjw0N0pCnYjBtPASX23v+/s3WaNM92h0H
	0+4kMLRuIkbGb/pZ9IRsH/yxIfqPz6KVTwcqZgEZ14WVFB5jfDHydCSpIlFM/E75dS1GRGgQ/d2
	Tby9424cn3hZSjkD+nR6nNz5++xcPap0bqqHI5XuZ9nBGaMGAMRUyPbjAZvjGodQa+vqWWf6cAo
	pc9Yat98nerIvi1E2fmFS9RKpSLHxlkcyYo//HijnqKXBBfEWgDwxmkNraqWEQ7ERlYlKLFlUAo
	5mnLMRsoxgoA9rEx0XtQWe8L+g3yXIS3alnplrM6fidZQ=
X-Received: by 2002:a05:7300:214b:b0:38a:4c47:feca with SMTP id 5a478bee46e88-38b2790fdcemr16331538eec.16.1798182562305;
        Thu, 24 Dec 2026 23:09:22 -0800 (PST)
X-Received: by 2002:a05:7300:214b:b0:38a:4c47:feca with SMTP id 5a478bee46e88-38b2790fdcemr16331503eec.16.1798182561821;
        Thu, 24 Dec 2026 23:09:21 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm6031971eec.13.2026.12.24.23.09.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:09:21 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v4 2/3] arm64: dts: qcom: nord-ride-embedded: Enable eDP0-3 display output
Date: Fri, 25 Dec 2026 15:09:00 +0800
Message-ID: <20261225070901.1302584-3-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225070901.1302584-1-shengchao.guo@oss.qualcomm.com>
References: <20261225070901.1302584-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: A2dzpXZDT04bUJKsiRlcmo2dmB8m1jIW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAyOCBTYWx0ZWRfX2UWI1+l05ReH
 lREpPqzXXLG7lD+PBfUrN42vO0iz7MwGcMslfBA8PYrTAmhZNlp4rt7zFzE41Kesb3sBhlgUpOE
 yTBqqUDDwaSs7yODd3LJEHlCdc6fHS8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAyOCBTYWx0ZWRfX8jHizclZIOzw
 JvQo4wqp8rzbeE+BK8egxdvLc0NJcBCsc8IuAJKLiDwCR6bi19bDwdobonOMOdbaSxAv+Bas2Rx
 LMdsY1LzoXw12BNBgFPOOYWcgqBqJcwF9tV5dlL57fdvscnGSEEBz3/PuZwb1VNPziFFxasrLts
 lUcXPHo4hCt0gPG4zTo7UddIZnZ7/HOnwM2Isy+vWiBs0KyjqDRu63ARt0zVREWTCkXivR+mB0b
 4tS6XgGFjfY9FJoHHT0zdCEwldC61l5dQaVIvkqCsXQ2GtZum+hBpu7J0s4nnQb7zehQB6nJhl9
 eZ6jiD7OnBmNK6q6dmjP5QnZSBiT9tHEl37pH5Q0NMEji8jg0mRIBXQ2ogLAwCLGXqR9v/UEK0z
 6OEcv+tBw3vDDopzvGZeZxmpa9MnIU0CqDN0wNGNtH4fo8UfhIeDwYkOjB8LCbdLhVe2ubiTVpt
 ZF7veWkjZQ0uwm2HpNw==
X-Authority-Analysis: v=2.4 cv=He6B3SE8 c=1 sm=1 tr=0 ts=6b2e16a3 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=9Fb0hRtMdPRZFodd3uAA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: A2dzpXZDT04bUJKsiRlcmo2dmB8m1jIW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 impostorscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250028

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

Enable both MDSS instances, the four DP controllers and the eDP0-3 PHYs
on the Nord Ride Embedded board and describe the eDP0-3 connectors,
their 4 data lanes and supported link frequencies.

Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Tested-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 .../boot/dts/qcom/nord-ride-embedded.dts      | 124 ++++++++++++++++++
 1 file changed, 124 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
index cc1c39a1680a..623db1dde2ae 100644
--- a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
+++ b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
@@ -56,6 +56,54 @@ bi_tcxo_ao_div2: bi-tcxo-ao-div2-clk {
 		};
 	};
 
+	dp0_connector: connector-dp0 {
+		compatible = "dp-connector";
+		label = "eDP0";
+		type = "full-size";
+
+		port {
+			dp0_connector_in: endpoint {
+				remote-endpoint = <&mdss0_dp0_out>;
+			};
+		};
+	};
+
+	dp1_connector: connector-dp1 {
+		compatible = "dp-connector";
+		label = "eDP1";
+		type = "full-size";
+
+		port {
+			dp1_connector_in: endpoint {
+				remote-endpoint = <&mdss0_dp1_out>;
+			};
+		};
+	};
+
+	dp2_connector: connector-dp2 {
+		compatible = "dp-connector";
+		label = "eDP2";
+		type = "full-size";
+
+		port {
+			dp2_connector_in: endpoint {
+				remote-endpoint = <&mdss1_dp0_out>;
+			};
+		};
+	};
+
+	dp3_connector: connector-dp3 {
+		compatible = "dp-connector";
+		label = "eDP3";
+		type = "full-size";
+
+		port {
+			dp3_connector_in: endpoint {
+				remote-endpoint = <&mdss1_dp1_out>;
+			};
+		};
+	};
+
 	vreg_wcn_3p3: regulator-wcn-3p3 {
 		compatible = "regulator-fixed";
 		regulator-name = "vreg_wcn_3p3";
@@ -622,6 +670,82 @@ vreg_l3l_1p8: ldo3 {
 	};
 };
 
+&mdss0 {
+	status = "okay";
+};
+
+&mdss0_dp0 {
+	status = "okay";
+};
+
+&mdss0_dp0_out {
+	data-lanes = <0 1 2 3>;
+	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000 8100000000>;
+	remote-endpoint = <&dp0_connector_in>;
+};
+
+&mdss0_dp0_phy {
+	vdda-phy-supply = <&vreg_l2h_1p2>;
+	vdda-pll-supply = <&vreg_l1h_0p9>;
+
+	status = "okay";
+};
+
+&mdss0_dp1 {
+	status = "okay";
+};
+
+&mdss0_dp1_out {
+	data-lanes = <0 1 2 3>;
+	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000 8100000000>;
+	remote-endpoint = <&dp1_connector_in>;
+};
+
+&mdss0_dp1_phy {
+	vdda-phy-supply = <&vreg_l2h_1p2>;
+	vdda-pll-supply = <&vreg_l1h_0p9>;
+
+	status = "okay";
+};
+
+&mdss1 {
+	status = "okay";
+};
+
+&mdss1_dp0 {
+	status = "okay";
+};
+
+&mdss1_dp0_out {
+	data-lanes = <0 1 2 3>;
+	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000 8100000000>;
+	remote-endpoint = <&dp2_connector_in>;
+};
+
+&mdss1_dp0_phy {
+	vdda-phy-supply = <&vreg_l2h_1p2>;
+	vdda-pll-supply = <&vreg_l1h_0p9>;
+
+	status = "okay";
+};
+
+&mdss1_dp1 {
+	status = "okay";
+};
+
+&mdss1_dp1_out {
+	data-lanes = <0 1 2 3>;
+	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000 8100000000>;
+	remote-endpoint = <&dp3_connector_in>;
+};
+
+&mdss1_dp1_phy {
+	vdda-phy-supply = <&vreg_l2h_1p2>;
+	vdda-pll-supply = <&vreg_l1h_0p9>;
+
+	status = "okay";
+};
+
 &pcie_phy {
 	vdda-phy-a-supply = <&vreg_l6a_1p2>;
 	vdda-phy-b-supply = <&vreg_l4a_1p2>;
-- 
2.43.0

