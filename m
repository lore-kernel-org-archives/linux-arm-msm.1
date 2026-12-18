Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587854;
	b=2plDyozHlKN8NsFtB28ZFtxa/aU5AlZj/NoLnsxTlPjcCNRprpJk1Lo6FfRsQ2WSdtWY
	 qauuPS41tNV4fLiGWz5Fi6vXyPKXYSaIvFI2XxU/gBBcZIEGLymZ0AN1c/7EseBGKaMYS
	 /7HGxVcCLi/SF/VjsY2p7bp1H4GdIFtGUG8sMEcp+3Ox+dFWYpCEeCAF9X9YFWPgPoGJe
	 3J2d47S4rFIk4TkS21cw3JVIABtOziAl9S7tf4NZ3YrBQlcJUqm2M5EBSRkhDlZ7wns3L
	 W71sMTTgTGp2nBIx1nbUAgNoZ2xj5fh2o6SwhL+sEul6ukpKjYbg0yfGwfsMLq1RN/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587854;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xkJvpoP9VczVQmnNsy9t25dw3aHvfqoFQGFBkltcm7w=;
	b=TH7Lx/GZhWuJPLymKVHXNMQwFzvzV8Ku7mx0zL3t5cxrdqy2iKLkIAn18cU4gmMvxoJF
	 DOLmxuyXkC1FhV8TdihuV6a/uNNlxYbHUWnP4nFfIwLIPUJNwGMxKlvzUIG1gcPQnxu+j
	 jT0x+wYLcEoNzSvThBWwtdp0OCt9luZDkEfgIC8LSp4/HuZpmdl7fbqrfQqMB/viWgrJ2
	 b1cSVkLAiN3WRzFi96s3iMVzjPq6/sGVfN6+q8HVKODwrt/73znK7FUB71jvBai2pCxBl
	 AkWAgUOkuDS6Jy1NMkb7J2EROQzsn/DPCVJfh/VJITnkhU/ww3OC4GbEjvXipbuyq2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=paVOHImi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WK2glXmW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B13C606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:57:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B13C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=paVOHImi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WK2glXmW
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PsIJ2852075
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:57:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xkJvpoP9VczVQmnNsy9t25dw3aHvfqoFQGFBkltcm7w=; b=paVOHImiLyrpkqVV
	TUA2w4F9/zgNRTwlE+Yu7uq0SPqNNJJarnGbufZQ2ewTL3RzcAY2LjprnHjt1TSb
	MdmLyN9CkvRko9zaYyQlyCTYNEPRMB0psNd5H3Fg+Mfledfvu1ffh3cNu+Iha+Us
	5Eq6YQJy0vkCHeFjxIc0Xq6yyG5MxnAPpV1Ic81wsRhLekRRSqIXJt1iWvTUS/5z
	g66KbqWIpOLFKResVn8eX3IGnU+0Zp4f2mH/y/SMp7EVBoepLkr1bkxv+e6doGua
	d3c42o4xgT9dBzj4NXAVeGcMLRXgTl1BrgRr8s716e23M0eh1XfyxTmMUeaXqX/6
	dP4ong==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb8uar-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:57:32 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0ac2d8225so16696325ad.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 01:57:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587851; x=1798192651; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xkJvpoP9VczVQmnNsy9t25dw3aHvfqoFQGFBkltcm7w=;
        b=WK2glXmW7iT4IeBjKPjFaDkIdqLwD0mXyfoFapouWNHfCCUSnyucoUygxWtvmDJkyG
         Pg2R+byoyf/WWadI39I7ncvKnqzVXzPJwh61ES6RGOW7CTmyzrMPS+0pDADz/eqdAqI5
         58Sgq2dS+eXnq5eaCdFEpIH6+aTmRqz4Hb2dqUu0b5W0relQ7QQOqtQ0Xjd9i9+JzeJz
         D0MKkb3pMRbfSIaD1AC5HlhxQUHBsuWRsgahV/hmT7psF6aT7XHlj3aub4Sc+pLtvvBq
         wHq+wpSmS/sJ5tP9qvj6pdHgd4FkSscE+Bo5W77zXdV5akKUZlpencX4GV2NVp1IgEU2
         5qGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587851; x=1798192651;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xkJvpoP9VczVQmnNsy9t25dw3aHvfqoFQGFBkltcm7w=;
        b=hR/uzBP/3/XnyryZFX9fSxZVmYQW0iIEtukRuQneDWSrPMAhoPkr+EimDv66T6EEdz
         oL4eXrByzxTdF9QtRlPAZshE+Fe6XSsdjHlJj12dpjRzTk6Od358Tb+HIagn7FPRMLRi
         xJm6S6TYtZZmy8Oywkc1XW5TJmUaytMduQBQAPhRnOWd8E7wGMqqfS4iA7xEhl3bXDWT
         qf+TuzHHjEE3+spmZlJknm/tkX/T7yXToSh146jtJHEhMaUFRJQlXQqn7Mw+45SHOcSz
         a4hNt3ySYw+8Xs3LPhgTpJzap4g0yj69l7r7IgBTFlkdYVtGGERfGOKWRriDPmTR5g0D
         hWtA==
X-Forwarded-Encrypted: i=1; AL+hErFA3KqcELRjeSvskCGqLI/ITyuUXojho0qWt/eJ6eIZpWFk3Ls/NqG3CZ11lc7RXOaK4m6DxWTPEZz8THiI@vger.kernel.org
X-Gm-Message-State: AB4q+uEfgjsKTYJSnTf/3TlRsR9wLYZz9pn0ZuvIxtqtTHtM2z1KF52q
	Ne5meO6rqKQjSKye+3TV4+b5TvPCy1sTkupvEnMtWMne9AuJp+i9MG3FybDnA38J7WzZTxtqkBP
	abjdEHSNfOic/40Jw0EsYTBAg+Yz8W90haKNA9vukyR/4nHzlNDZFqHr//0/BZHNVz2MB
X-Gm-Gg: AZFdTZeQ4igjkiFbCn/S5da8DOWYV+yoaKFJxViVZmEZjUGuZiHXpDiSHUDnTLJPCRJ
	MXysGHu7yUxkKGW1jfgntVysGL6jxAhkISXWeQZ2pMl6tRZoj26BdVujAAtGEk2e7wRrYorOyYy
	QQhePKx+KL+DshKAMuW3gd6Yc2rYC5itpNw/kROpvgb12qjdkJehd1v9X9SsWRe6cpcyzZ7WOIX
	wAPoRzRKWPSs9nNqP6FQbaakHnnX3zgdhFaHa8F8Y0Wj/9z0owMdupJxBGNEZO515RDgdkBcm2Y
	8EPTHtwZSHplASfBqv+d8YL5IFtQxHHt1C+XugcMnpzSj+ayj8XvMCjfcgCoGwNZSCqkwix9EXp
	RM+74jUxkFnScNCQ7+4FLW2EXX8Xl8yyKR+iK6zmJ4NL5SUPNVdRsReo9dgDj1VtB68/qIohCQe
	xyV7Sh7Lh2Yo9u
X-Received: by 2002:a17:902:d988:b0:2ef:ee3d:895a with SMTP id d9443c01a7336-2f548fefc9fmr38555915ad.59.1797587851165;
        Fri, 18 Dec 2026 01:57:31 -0800 (PST)
X-Received: by 2002:a17:902:d988:b0:2ef:ee3d:895a with SMTP id d9443c01a7336-2f548fefc9fmr38555575ad.59.1797587850589;
        Fri, 18 Dec 2026 01:57:30 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52901d98fsm66469815ad.14.2026.12.18.01.57.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:57:30 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:25:53 +0530
Subject: [PATCH net-next v6 10/10] net: stmmac: qcom-ethqos: add QCS615
 EMAC support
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
Message-Id: <20261218-shikra_ethernet-v6-10-c0f7e076b0b3@oss.qualcomm.com>
References: <20261218-shikra_ethernet-v6-0-c0f7e076b0b3@oss.qualcomm.com>
In-Reply-To: <20261218-shikra_ethernet-v6-0-c0f7e076b0b3@oss.qualcomm.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Davis <afd@ti.com>,
        Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587759; l=2581;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=v/1PihsJc5hcQ5NNN4iqj50G36r7ZJQG1++NE/maVUI=;
 b=IENjx1iG8w0mEfYP2WQpVJmbgawmF5Br9bcTPzpO451hXIi+iC91a5Etar48ghvk3Q67kg0d9
 pYmgv3G6ZkZBIQ4RMGeNB+AGsT5jjXT23WLJGJYLRQsZq0gmwId7SEs
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-GUID: 3or2zySuvLAv4R-Uig929vKQ_PEYTL4z
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX/xloDf79VQhk
 pe97ikw7avDpQsk8X7Emt18Ja0TH0iBdp06M6OwwkV+nPZ8y+lEV4cNgf6AeGYXYIIohdKiRZw8
 asphM8jeB6AD6YtbR/riTP0oDM61JMw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfXwuDrHaRW2YWp
 Ndpr1tqur9LZ56VS6AmeqfQWadRARpbH82lqQKjOZEKLr7+PwiykYiae89T5ahpirHQgdtcWoYZ
 wtcNbwf/4SNVbW6zND3Cpu9Tj+zfF0kemaTC/1F1PYLiHEX8di/U8qWuNWibRRcPoyM54bcHCXG
 NmMpcTiHyFDJyH7IXjufmCkeGrkPIxF8z6MdjT1ny9EsJNveFz1LrgggfY44zh4X/XN7e4wt54F
 OETj5nXQb1m9oMiS5naLvG394550E8I/Bp8nMhB3dyH/bcp/MUqwwTPU8AG2KUWV8956SK5ajBz
 cHQZnEtUuBYJVMz4ux2UgdkChjLE0ieBlTCmmLEBLXcoT04G410DJQlxjnCjPYP2kyJ8tBMCqhQ
 UMOrD8LnahX72FXLKLUcboUs80uHmw4caHMfvPpKrh3eDcYyooRrbnTxH9og7254tAMRbK9dvu9
 ztV69Nh09rTwEtLbZIw==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25038c cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=xWMM28fyptsBQFLFCwEA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: 3or2zySuvLAv4R-Uig929vKQ_PEYTL4z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180039

QCS615 (Talos) uses an ETHQOS controller which is extremely similar to
the QCS404 version, but unlike QCS404 its RGMII clock source supports
the 25 MHz and 2.5 MHz rates used at 100M and 10M with PHY-managed
delays.

Add a dedicated qcom,qcs615-ethqos match and descriptor and enable
phy_managed_delays so rgmii-id uses the DLL-bypass configuration. The
descriptor supports RGMII_ID and does not use the QCS404 POR table.
Other RGMII modes produce the shared probe warning; their initialisation
is not implemented by this descriptor.

The bypass sequence has been tested on three QCS615 board designs,
two with a Micrel KSZ9031 PHY and one with a TI DP83867 PHY. The
existing compatible binding and qcom,qcs404-ethqos fallback remain
unchanged.

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
v5: clarify the dedicated descriptor's RGMII_ID support and POR
omission. Other RGMII modes are covered by the shared probe warning.

v4: this is a new commit which ensures that the phy managed delays only
affect actually tested hardware (Shikra and QCS615).
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index 73ae0797ada6..144dfadb5afa 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -249,6 +249,13 @@ static const struct ethqos_emac_driver_data emac_v2_3_0_data = {
 	.setup = ethqos_hlos_setup,
 };
 
+static const struct ethqos_emac_driver_data qcs615_data = {
+	.rgmii_config_loopback_en = true,
+	.phy_managed_delays = true,
+	.has_emac_ge_3 = false,
+	.setup = ethqos_hlos_setup,
+};
+
 static const struct ethqos_emac_por emac_v2_1_0_por[] = {
 	{ .offset = RGMII_IO_MACRO_CONFIG,	.value = 0x40C01343 },
 	{ .offset = SDCC_HC_REG_DLL_CONFIG,	.value = 0x2004642C },
@@ -1117,6 +1124,7 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 
 static const struct of_device_id qcom_ethqos_match[] = {
 	{ .compatible = "qcom,qcs404-ethqos", .data = &emac_v2_3_0_data},
+	{ .compatible = "qcom,qcs615-ethqos", .data = &qcs615_data},
 	{ .compatible = "qcom,sa8255p-ethqos", .data = &emac_v4_0_0_scmi_data},
 	{ .compatible = "qcom,sa8775p-ethqos", .data = &emac_v4_0_0_data},
 	{ .compatible = "qcom,sc8280xp-ethqos", .data = &emac_v3_0_0_data},

-- 
2.34.1

