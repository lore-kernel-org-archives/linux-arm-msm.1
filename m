Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833789;
	b=02vGTAwjGjeZVtV9aRHaHgNjHQ3nKpaIjpfqPNVq0Y6YTWJOCu8Tm5xLPJlhX5GRT9P0
	 IM/ykV/kk+4xBY5wYkzih35mi+PXHZpPv4J+W2V5qmeSATREqFfWaBd9lQjhKkjZEFlGy
	 vp+Tg/K8LvchcbjQ5GJFEil+NIKNoODM9kKPKWgTZz4++vjb19ZIb5eFe3PCniIieGvyY
	 08wRe1NOnOYBAtpkEoala6tSfRmqtNi7wHzA7Ru1SBWBRJXyjMEL4+qB888xnPXqHS5ex
	 Qy73tdOa7cREYNtgvNznanLJ20OYIdqaRrR/prHyg/KbYaUIrWWjLAHPGEJ4vrY3Njw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833789;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vCO6bjuU6zrjsZKxFtrmgWpNZtSWh7OE6ae+N2LVAjg=;
	b=CZAfYmXGyTKr8UVYjbf7gR6QYtXNQZOJal0iKwmR2JpriQOoUN80STdobJrpEx+Ln/AM
	 t2Xs2XDdkBjAXgbS8WNi78R9493BO79aRFBs9ZeIez0Rv0mrSrWsXglqgmqkJwgZ7lwOR
	 vPp+nELmcturfXS6aBYhozKUFTpou1QNKW1icgjCqipW4SkGQcKbMzC2txF7Vem+fk9OK
	 8N4ONzct2EpjvibU2ceAjX2lJ6Iuqt1ytJ2uSMqLk5SeGOdjrqyisQrLVe8cKTxy7UjTU
	 utLU9CPEDBgboVS4GbcdN0S4OwCCYzhTwIdtRfK8adh2YUHPEtl9bYjHP4we3kpwifg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DqicViHN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZDogwpEf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96890606A31A
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:16:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96890606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DqicViHN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZDogwpEf
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aP6s1986076
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:16:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vCO6bjuU6zrjsZKxFtrmgWpNZtSWh7OE6ae+N2LVAjg=; b=DqicViHNU1C4KbgU
	wOkPDlF+Mi4MExTlBNXKmkq87r9vREw4MKQkfM/KZNhFJY85Z1kwCbz5m3LtdKrf
	wm2qcwXI4wLsbqhD0ad6QZse+JXaqcYxEB2WdDi6JfqE0H5AkP2zLgmPHo0iO4Vx
	JBQbEumJB5eWboPrwKNSOduqJlLwXw6tAQqB5s2kc0t1WWq3TGYiLXeXIfAjvnah
	OL/gKRU4inDQSfpTTKtlPv1QHvZUZpJqs2o9RtA06s8p4OESXA+xGX+AejmxRZiD
	gt8S7ajaQbQRmw+dMWgewSHDVW7ZqOyWmF8D8vS7Ogz8T1X8H4Nbps45yifKbP5S
	psnl0A==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngvrw3tj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:16:27 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b9bbb6dd03so1485090a91.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 22:16:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833787; x=1798438587; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vCO6bjuU6zrjsZKxFtrmgWpNZtSWh7OE6ae+N2LVAjg=;
        b=ZDogwpEfOOdBGOP06Eec/xcHZUtPLxgfKiIrdJ7XRuNHyOOLDT15exlSrmZz0CNjfv
         8rXoiaBT54POBbL+hyvhV4cGSoUeae5FFvnQ4yKpk/wA+UUsR2ZnJbcri69fkzgfQI1t
         EAbfoOzWSsNjbZ5CL/mP2bnSOOEOaQjVOSsVBUufHehQmsbvQY1uoiyRYzjqZyX+4j5V
         5ALaAXnfpgx2nMMUDPRV/rqkP5mYXUZho/xNQ1fu0ccCwAr0GC2feezSwOITRzTJvSRi
         3Q70T3ZOV7wYnwiHTKQYIsJ0mS8e4KYjtR/u8vaKlu4PZSxXpQW12dPrLMy7/afaR0Rl
         94Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833787; x=1798438587;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vCO6bjuU6zrjsZKxFtrmgWpNZtSWh7OE6ae+N2LVAjg=;
        b=KA88Nm5G06LF2oVG60icQ+viDOOuC0W1RVxrVBnZcBnhvP6f3eE1rSn/Qj1/EJLvpO
         83vNOpcA9jcw4M84NHUAjt9ItfqBom2f5BDDhLhJHJ9l0tlKd3KOuxvZK7yo9bXQKIf1
         TQgMVxRlVipeEd+eK2lFjK6PtNsGyW3wuxltKCMnji8WEHGFl2cCpw0TurK/mUMFw2Z+
         pDvN17GrC5if+L4eKVeFK4C2p4TevGSOsSKF00Job1CvtfV8UdQslQzeXDJS5rbKIQM/
         an6ZvQFPLWj/FX2PfMZ3RC2tbRAKAT8H4r/W9KFwkwJUtTsXtWff07YHjkU4g6EW4+f2
         7atg==
X-Forwarded-Encrypted: i=1; AL+hErHChLYZNsFQmrE+Oan63YAiibXMwzmkH7Hj8yHajnP3FwLTQS17l+wB2kLZNLFGtToMc+DeiH4ScTVEHqCe@vger.kernel.org
X-Gm-Message-State: AB4q+uGsAP3qkpOx7izBrN+vjBF9jQ0Y3D/CUWQizk7Wx2MbPoExU9XV
	DKWYsnWWoRy1I6Au+W0JVG4mln3WvL6G1CqqTh7vcy8FnaYUJLs3kxaeHPj0RYm08Wm1dg06/Vy
	dMrKHhKXOE0GF+EsVuYQktNrpHp607PcPoBgEONjNwohrIeigOy1CsMJjrZoTW/KB3Csfrxkb4n
	2R
X-Gm-Gg: AZFdTZcAL2pu+WVowIntxan9G/g1BnNACYHUnVz5R7V8g8+FPaywPN6bNulrxZrKzlY
	iw5fmxNPd9o6+xUuhBPNNJIlrCLPWpB7zQuxQB0J63Hret8IvMVaU83SW7gt/BiAA9WX0PsmsTi
	lYZM2GXgzxORF3515Rkqi89n7J8I24m3lv9l/ClCcJcHpDrUjIr2V9tQDiAIsh1D+xQCpIfbeCD
	9bcmCismSynwaI1LNwFeb0dk11OTAl2OepKv2HPj2A0ARYW5QDM18pVBy5fcZIXFy9IG6iVW5Az
	bfD79VPExSQi8JLBu9AysXOgx7F/omd33WScAqF26j83peVX9zYMwyxYgt3blJF831xqWhk1cBl
	vFJvFYvn69GkdM6zOTHacnuM9W1AfmyspQjyodowYh5QUlKb0gwp/OnHn8YDdaKDH3jB+ixKXF/
	PGoWDtjrEa
X-Received: by 2002:a17:902:ce83:b0:2f4:d8ad:d2e4 with SMTP id d9443c01a7336-2f58cfeca5emr44197435ad.73.1797833787349;
        Sun, 20 Dec 2026 22:16:27 -0800 (PST)
X-Received: by 2002:a17:902:ce83:b0:2f4:d8ad:d2e4 with SMTP id d9443c01a7336-2f58cfeca5emr44197205ad.73.1797833786880;
        Sun, 20 Dec 2026 22:16:26 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.16.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:16:26 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:10 +0530
Subject: [PATCH v4 12/14] arm64: dts: qcom: kaanapali: Add GP M/N clock
 controller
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-12-48b583f54dd6@oss.qualcomm.com>
References: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
In-Reply-To: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, netdev@vger.kernel.org,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX5nF6RDVmyYtR
 uxWgUErG4qIC0u5P5jCVSeK+MlG6m5f678DpeRuIp73yyzpRY1qm9q0z9/Czo2yGS/CpiQNBmjm
 0m66mq4ImVodgPhpgzmzYUFJjeH1qgJ3ln+CsTF9zeYDo/BAoAUIrQ91PV0lkstsHqVdkg9QFXQ
 08pEpZSARRuBR3R9LjTWk2WVFjXF9qqVD3oWxIttHLiI6a5eAFX8Gvbbo5PkqQ0eOj3etgC0Eei
 OhEdg9sCPUMK7BX+WTQyECGssxVy1ZZWx9XufmzbVGC+TAKKEaInXdNyZCeHv+hcYnsk82Zl1S8
 u3oHqVx6MhCOA0o6us7tri2Q13DlMvmShi2M34YBHekgrhwJnVL8O8a58Mp1hg1A9mBTj/bWRWn
 TaYzbzrj2d4wMixTrkNEJ2Ah3reWmW0B4hNAncXERoMzYPN5Nw6jhtX8g5XJ8aigqW6Doc4X5Kg
 sY0lJd7o/6m7uo/9l4w==
X-Proofpoint-GUID: 0Emo2eCp4JEUklx7-XfMFxz9LIFI-xF6
X-Proofpoint-ORIG-GUID: 0Emo2eCp4JEUklx7-XfMFxz9LIFI-xF6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX78DCsD4OEy76
 H43rBVUEpzPWf70ofK9k4XBe4oT/Qmo3Eh1ZrmR0DoRgfR1c8oCN5F8Tpfwn65aI3keJ6AgKRHA
 f6Tj2phEIcscpjMtGYbHXDLWxxk/I18=
X-Authority-Analysis: v=2.4 cv=FM2OVOos c=1 sm=1 tr=0 ts=6b28c43c cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=pimPiyicOD4MdmKq59kA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0 spamscore=0
 impostorscore=0 phishscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for Kaanapali.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio53. The node is kept disabled by default so boards opt in
explicitly before the output pin is muxed.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kaanapali.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
index cf17ccd20d3a1b02503e3c56bbae85c764629535..9c90ef409ed4cc64fbad8e4d84c6e48f31698c1f 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
+++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
@@ -3549,6 +3549,20 @@ opp-202000000 {
 			};
 		};
 
+		gp_mn: clock-controller@88d3000 {
+			compatible = "qcom,kaanapali-gp-mnd", "qcom,sc7280-gp-mnd";
+			reg = <0x0 0x088d3000 0x0 0x1000>;
+			clocks = <&gcc GCC_PDM_XO4_CLK>,
+				 <&gcc GCC_PDM_AHB_CLK>;
+			clock-names = "pdm", "ahb";
+			#clock-cells = <0>;
+			pinctrl-0 = <&gp_mn_active>;
+			pinctrl-names = "default";
+			assigned-clocks = <&gcc GCC_PDM_XO4_CLK>;
+			assigned-clock-rates = <4800000>;
+			status = "disabled";
+		};
+
 		usb_hsphy: phy@88e3000 {
 			compatible = "qcom,kaanapali-m31-eusb2-phy",
 				     "qcom,sm8750-m31-eusb2-phy";
@@ -4998,6 +5012,13 @@ qup_i2c4_data_clk: qup-i2c4-data-clk-state {
 				bias-pull-up;
 			};
 
+			gp_mn_active: gp-mn-active-state {
+				pins = "gpio53";
+				function = "gp_mn";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			qup_i2c5_data_clk: qup-i2c5-data-clk-state {
 				/* SDA, SCL */
 				pins = "gpio52", "gpio53";

-- 
2.34.1

