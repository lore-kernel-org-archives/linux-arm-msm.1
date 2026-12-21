Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876277;
	b=Vg+6PuSsl7Axup9ehCp5XoVZtDLVxCZM48IZilPY1UDaVsUBQOK6M3vtpaXu9PQUlVH5
	 JVT9i8Qcd6DzuyQtHjyNC2COUuUTMhjzKeYknvY8pzIkMObuGqd544ueFzYT2wiGKe7Fz
	 nmTet2kXXN8Wfs/ITZd/CtXEPwD+oQKgjqsRHbV9wob5S2ESruYRxLN/ZYhJ9mzHIMLbg
	 XhMHcraJL4Gm+akivy77XRDoIPrpYixZ+ybGYp88ANoEio0RJ3q771GOCqiWUj8UtaLuC
	 D20gvIpbErp4y/ezi/MSh3znuBJj7oQuYQJJv83VgJ81J1Jz8QMpb9Qz5dYr3tnJdpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876277;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VMbdgGkZQrF88mQxXteKiFGCnv6iHWOYAhVHV4qekpM=;
	b=Nt1UuWNq50KEmUEpjkK456g80gFLpPZn2T3N+miA46bFyaXbxz1Xpj3g6JV2iIAIIbMH
	 +Kz5ioDZZH8X+gY1ZbTuc6yti2RNBjC2nCzSrI5eECF5TZqyxnP3giZZEttQx35T8p4s8
	 vk6wBuCapWleLUBF5fSL1Lsno8vXsdjh6FYRRa8AarxUDzfMggm3LA9NzoPbhBojBCZ4q
	 pjTJkNLAtiC/8b0Y6Z/JokMelQ7eOsBRlWpFRttMuXyk/Dg13bk1IKYIEq33AEF+JUUrB
	 yQQGyd/1thnjd6misPxp0ANshTIS7HG9Se5/rwC6OgIy9Y1Sr58+9/QR9v4ZuWw8dBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LvSQBGbv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h5AeHsvY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00A0C606E102
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 18:04:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00A0C606E102
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LvSQBGbv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h5AeHsvY
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFQMQs3775982
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 18:04:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VMbdgGkZQrF88mQxXteKiFGCnv6iHWOYAhVHV4qekpM=; b=LvSQBGbvTLnhtXU0
	ptXAHBd4gGFqlNyAnu+UA0tMCWq0kDSpuaa1k8x7S7Q0VpL6j+7zuyfCIDgNsMG3
	Z7zxej2/38oHkkp0d54ple3PKhaE1JzrOOQkL1lvLv81MHBOwBvHcxSQ1miq4skN
	1PvkdM94iBZdN6/i6YnFCCTjUxoCgB9+NW1Gl1Wu6N91NuXYhAy0y4TOhNOHYACZ
	kTwdzSWT2Si78yHdjVX7WpBRq6ZUhqWSUxRj6dyYB5v9H7NYbATZjWCaJHApqVLK
	pUy5t4LyTmhFfeCZRpfem1o4wcwwnX5v8rCjbptdtNWwhxhXVC6UvMJvbWqBICDY
	QIJ6og==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq64s0s55-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 18:04:36 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f17334f36fso253365ad.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 10:04:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797876276; x=1798481076; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VMbdgGkZQrF88mQxXteKiFGCnv6iHWOYAhVHV4qekpM=;
        b=h5AeHsvYhYDBCkJ061cHawnbbHQjvcXLpU6RFo8n2VM8rO1HG1mevf9/TH5amIBOZN
         WIgeR6alECrIqwdoUm9dLVRVJ3oqTQFoBnt9XaZdPYHsS48mRoRje91adtdIgckQymRY
         cvsZbIzbqOTfQLie+AjeFT6arFBF8CPafC/FkNsE5uyIJTOIfrQf8u/jPbYKTCx/Gf4W
         Tmgv4Inx5oAzFwWOZrJ19We3fPVLnDdTaG8ICoqNJfK8FgYro5CnBd98BqwCQgf7jZPH
         0a1DWifluUk0AtrxnvPSTwo16k0zGIIUobAblGQgaNcrM0+xyWnPQ0Ziccapg53QdGPa
         yMmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797876276; x=1798481076;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VMbdgGkZQrF88mQxXteKiFGCnv6iHWOYAhVHV4qekpM=;
        b=ThXGqoP7NlbIlx+z+jIICbsfqJRtahNOab7UF0vUyRl0MPzcu6IqgFD1qmOxPvgRPY
         xyiWsui0IcInUNVJk6c9LcGKcc59LoDXvD2rHyYiYd+18bL8UY7c3uP5o9skOSvNJXmR
         /Wy62vC5Bb0yH1V5pCp4PkvqTQIXCkRgjOeHvvYNAr9fIYBgLhPn/5+tBcfzD1M+gBmC
         SpM9U3d7ddxru84xzvimzx2LaQzPzFYYlmM2Ulh4K6o+p9znTQtgKXB7zvTDAaJsMOul
         ViNA8AdvDSMb5UvCmPaVgli/QxUog5CNBmbsBjqeFHCE5CDY9jNAPFbfXBTFbQPZWwu9
         Aozw==
X-Forwarded-Encrypted: i=1; AL+hErFPYcBzH2NzDCDqlvxEoHjYTZw9Y+/idHX9FZAvHcs7QmfZJdqTajGz3E4gtXrSBRgntqz95DV5/bNRBqJe@vger.kernel.org
X-Gm-Message-State: AB4q+uFUDCVCYGOhONVfk+10jhjB1BffNMmljbXDjMEnAQrtO+camOnh
	b8TQNjtufFR0kcRkTZL40KWwgKXAnlWvO3CJmDCQHgJzWCncl+hCSPlUpH67ZI3/3af0X6QIu5R
	ebkFaMxvWKzRir7Eiy0YL4Cn6z5WHZ5oIe/AwOVfLv/kagmP6dao3cZF3vq4Q8uWzTu33
X-Gm-Gg: AZFdTZfaKUJAy+nufQu50yQXYFOz0VI/j3ae+ETQqUuvoey8IiELH1nv5M2juF6j3C3
	10yXl+gZdJGeeM0dMlxikCanSDQeA8QRJ2MvPRgaDYjIxGrDUCCBql/jpJKW01oKYXWcc1gsb1E
	Gt4rYDVV4SMAPN9HETR9B/7xaUBaLLUu12R9wTTCpkCTpLOoT3Oh+BZBvOazXNXsnPJF2IYwxA6
	ClGiwgciN8m+2kPK6iND4iqcA2ewDvjiKYiWvRhztBl9y0ux/scKzFyViFGkwRfKah0382bF/lD
	Lj7ze4Og/Shyp18eHZIarGnwlQpqi4JmPYnbUOYwZl3l1suueHFxaGJDmXB+Ft/j1RuT3+dste3
	ONeWO/qQJhARFeUdU7XizfLr5kMlhccjuh6y8eJniNcS5ylGdtPibYNJxj0co6b8T2Km3N97iKq
	u8pi16QE5c
X-Received: by 2002:a17:902:cecb:b0:2f7:41d6:798f with SMTP id d9443c01a7336-2f741d67a2fmr25176915ad.10.1797876275647;
        Mon, 21 Dec 2026 10:04:35 -0800 (PST)
X-Received: by 2002:a17:902:cecb:b0:2f7:41d6:798f with SMTP id d9443c01a7336-2f741d67a2fmr25176565ad.10.1797876275143;
        Mon, 21 Dec 2026 10:04:35 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21246asm50245655ad.21.2026.12.21.10.04.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:04:34 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 23:34:13 +0530
Subject: [PATCH v2 3/4] arm64: dts: qcom: shikra: Add PWM controller node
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
Message-Id: <20261221-pwm_qcom_shikra-v2-3-128cf98b2ad6@oss.qualcomm.com>
References: <20261221-pwm_qcom_shikra-v2-0-128cf98b2ad6@oss.qualcomm.com>
In-Reply-To: <20261221-pwm_qcom_shikra-v2-0-128cf98b2ad6@oss.qualcomm.com>
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-pwm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfXxBaE0+xr7v/n
 2yqW8I9t6IKQtzVkVsgebgUjY5wpUecnc51nXXW2eBmYjQeF7mCijjLLTDxEBplDmJQGehUTU0f
 7TeeXBubA6sX7szmF76vWiltGqC3s8xKo4/32b0uhhQVbtmC1aJywZXjZZLC8WsIropJ+k3jm/C
 VLwWVnfr0R6qIrRPs1fx/+qJzAe+yGUrXADcYdAtnfZjtm7Ik18xyH7V8kEdOU4G/yn/hz0N7Oj
 g6l2I6EANKe3Lx2PsUUTrLyZgociw/6mSgEHxS1ObqMchIIKzBT05wWyBJ/T6GpSZVxa8PtNGHf
 1S8A+rbgmriRC05yF81iElVvqK5HsRARfiKtt7lybO1zrJXigH+idIwg2rIzz20WtNa3Oii5UcB
 AHgD4johHV86lYpOUjEatMxp5EEcDCn+xo/bZYBe4Fp0WlF5m9OT7k7nHfwU5BKtLGii8vJQ5Vy
 ad5liK8QZWTi/3msK/w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX+wCWfqWK82rR
 PSVQIsqQdXVFK9lLPhMVikKLNqS2l9Zm7qvE9YDq+uLBcym/bb3trfR8WInu6TykypzQj1Zaeiw
 Tqm3Rkv1mUFTMyYgp8oeVHeIQGLwUa4=
X-Proofpoint-ORIG-GUID: -BvRu36925AfmWgsY3SkHQg2l7cUiICX
X-Proofpoint-GUID: -BvRu36925AfmWgsY3SkHQg2l7cUiICX
X-Authority-Analysis: v=2.4 cv=Yb8odARf c=1 sm=1 tr=0 ts=6b296a34 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=NBgptWoPGZhDPHLgi5UA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 clxscore=1015 impostorscore=0 phishscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210041

Add the Shikra PWM controller node with a single MMIO range covering
the shared control registers and all ten channels. Specify the AHB
and core clocks and request a 9.6 MHz core clock rate.

Leave the node disabled by default so boards can enable it as needed.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra.dtsi | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/shikra.dtsi b/arch/arm64/boot/dts/qcom/shikra.dtsi
index 6860db1756982328b33a54e43de339377536954f..272c4149f55293b13a4b1f9c5cd8d64846620990 100644
--- a/arch/arm64/boot/dts/qcom/shikra.dtsi
+++ b/arch/arm64/boot/dts/qcom/shikra.dtsi
@@ -1306,6 +1306,18 @@ sram@4690000 {
 			reg = <0x0 0x04690000 0x0 0x14000>;
 		};
 
+		pwm: pwm@4700000 {
+			compatible = "qcom,shikra-pwm";
+			reg = <0x0 0x04700000 0x0 0xa01c>;
+			clocks = <&gcc GCC_PDM_AHB_CLK>, <&gcc GCC_PWM0_XO512_CLK>;
+			clock-names = "ahb", "core";
+			assigned-clocks = <&gcc GCC_PWM0_XO512_CLK>;
+			assigned-clock-rates = <9600000>;
+			#pwm-cells = <3>;
+
+			status = "disabled";
+		};
+
 		sdhc_1: mmc@4744000 {
 			compatible = "qcom,shikra-sdhci", "qcom,sdhci-msm-v5";
 

-- 
2.34.1

