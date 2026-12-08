Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725465;
	b=j+nFAYM1HNgg3Bz9U3r3l6KNax7rZ+OSGOte08f7U5NfTThgSRkDcYbghS+ulxSRayXq
	 yyAorvlVgXnYqI6uTDk2ZG6ygiBUinKrFmjlVYYYZltT7r3pb3xYmHA8RDb4qf+4hM4m1
	 JdiXDQVLUwNjUWGEaA890Wx/BuP1v3TtIZ87ohk+O2TQAVQaNop0xlqjTsQsEvouSPzf6
	 HiEocIH3woH/9rerWX6ujBQBzU4tvogFDjaNb71fyUKqG5AwhRVAoqZ4DrDHURNFop8Qz
	 dvQ0UG/gVZk9hS59Hg+UDmQvZyQ2CwauxJcNq6PJAz50MIyHOnt3lCoaAHYfk8GyFkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725465;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cKOEWjc4+gfeuelQg3/68dT0PG1c+Sw4p+EWTVEDmVg=;
	b=DmSphGzcFFlwgk7ayuhy6Sl8LXr5ZGwn3utKsi/C45FUw/u+b1R3rPLz/VYKFORdxhEN
	 rHNTP4jAGBGBx4JeCrIT6eyWEiXzruybkWcGSgSTeuEcKa2ol0nRbsoPiAVS2B7GtykaE
	 LxEN7Z+68xBpbouiOJBf6tOyuArHOH3r6skA0letBMi0Ok7pc4LhmBETy3pwH9pEpTlmB
	 yfvDNyztP4/DEMbKh7fZbLYBoEwtAjeBF6zB559B03/338PPY2ji0g14DszDDXcJUuodq
	 cmtWOSGMnHfGnEBGNc67lg1RKX0dAR6PcWWtpUuJJxVnzZfp+/s3YFH3/1sADkHrW2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LWDHv+j8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yfkj817G;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F35F606A33B
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 10:24:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F35F606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LWDHv+j8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yfkj817G
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B868aja2547881
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 10:24:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cKOEWjc4+gfeuelQg3/68dT0PG1c+Sw4p+EWTVEDmVg=; b=LWDHv+j8+aRaFsOP
	wYOsP5ZyV8FKAcBqRM+1itAjYQVdtari10237js5pa0SU3vvu0/jnTpO/ApgzKwn
	vAYuLOmp7Ps7hfX24qnOsy0RfKPBVaBENL+bhlIhmbRgdU5L6dA4KWuTW8/FkcB6
	co5Ll89hg4x/PQZGvKMdcO0hevnDF7JuCIjOqAJ0pbc9MJJt6vdNdLWZgvDVcCOL
	KbNUl6t1v33+nY6yDABHFV1UN0SqiP2n+t1xcV/k/vEJTulzc1leTOndqXkzi00L
	EAed6/E7GST3cFARBVBWxIpmXpMq/loqgUHodYB1GGv7VJO14s1lKISE97XmXubp
	GoKx/w==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je2j3b6sj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 10:24:24 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d2f5f1e1dso58302551cf.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 02:24:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796725463; x=1797330263; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cKOEWjc4+gfeuelQg3/68dT0PG1c+Sw4p+EWTVEDmVg=;
        b=Yfkj817G7xa9iDcEINIa/VeeQLi36v9HcUTsh5aUwsjZw+m7n44Hxz9MwQNC1OBAMe
         2c1xMHVdCtnZNTanQ56dXPiZBmZb0gmhTaN6793ndTfE86l6cqJ23ifgDkkePQ3BnI1I
         pzdiFtv3ODMaZVz7xc1xluY+DwnqB9J3kqE1GhUxwe18psSOnJTL1+CihVCi9+QQ4N5/
         9VX8j77CEBkYojBg0ZuONJW9fdcW2a1PUQWb5qh8lb2liW+wV9o3LJLNU53ox2fc+Lpg
         Lvx25Yo/XxB573MKg/BsVyTWS5XBgCsGkfL8Nw5i31sKAUcE+pmdtvYrx5hc4OXYhSPf
         VQgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725463; x=1797330263;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cKOEWjc4+gfeuelQg3/68dT0PG1c+Sw4p+EWTVEDmVg=;
        b=RGdrHV+fpB2BtmPdONLjuGg6PhNOKJtQUNf8VAzp2MeviS5z7GZW541HR4Xjqh16vS
         7HGFBzRGeSQuxFtaF+GtAdnoOWLUdG1wUbqNRCstXHiMouCzuEo6vUp4oB1zFE/iSYfq
         XiCLqtn0LKch9JE/pB80kDbQMpT+aV1EgS0g/ovSqqy+MXc0SzAwTyTPRkjbU+DvAcFk
         Eht9PftxdGZmhRaAmxKnWC/8dlJg8Sg4x1ymx63nN2KTxHv2Q/CrrYKk4GHmRkODA+2a
         DPvhzi7vjI1iQM8RS4Y+IDh8LmLJKhmtQU/i/sZroC6EEyuqM10qEykUCzsd/mB55ERP
         GTzg==
X-Gm-Message-State: APuU4Z96LNMRGhIbWcFnppQWHbryuX+K8KJag7t1yKbVnBQ5fLb0suOe
	JtS7reWwkdUckmiiL1mE0Y7sy9ToyU+fADlm4P3l7gDrWCfHPwrmPH86+IKKCLzZ1CorPPt01Kl
	xUMOQYjc15bT5gkXe+EyTM6rWNXwgl7Ygs2s9+4sr19lI/ZAPUtJX7XTVSV93CueFHDvG
X-Gm-Gg: AZFdTZe4qo+mF0tEaFQAJolW7hJP6/0oLGV1WolQoMStiRMG/6CrpIj/euD+aXz2B1W
	PHePqSzVjkyw3yqfvFJVPPYLjQHW1y2/dckjrRQp8ClY9EwQ1npCxmNtR3fg1pPvW2OiLiEAt/s
	yrMK/icACnGRN0ggL08ymlXhyX6ToLOYPS9NoCRgr/wFwF/vmZVgfFNHScHdfM2XW7md7yV3m4V
	1h5dV45dMh0SCQdXVKk1FbisCIHRS74Bwp7eMXNS/5B0A6e0ECblq/o0XhJ1Ffz6RrZezHFCQXK
	X5qK+AwqkSsLP8PPuPEVZN2gX9veqD61nHWJR7/isTNVgmHOxr9lE47xZYgO+aCuiz9pHPPLisL
	cYwc91Pqv3MA8GqodRmC2qUkTEmRl/55h37gfaELvatUj1PG/QjMQ9RsvP8VcF4gXQ7kFHtOpcd
	9SSFwjos7PhawDpwNfyvokjK8mCRoo2XdiD15Ry8fYqQ==
X-Received: by 2002:a05:622a:138d:b0:537:f05d:abef with SMTP id d75a77b69052e-55e38d79538mr195944391cf.54.1796725463344;
        Tue, 08 Dec 2026 02:24:23 -0800 (PST)
X-Received: by 2002:a05:622a:138d:b0:537:f05d:abef with SMTP id d75a77b69052e-55e38d79538mr195944091cf.54.1796725462845;
        Tue, 08 Dec 2026 02:24:22 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e056386fsm111389676d6.12.2026.12.08.02.24.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:24:22 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 18:23:51 +0800
Subject: [PATCH v4 01/10] arm64: dts: qcom: x1e80100: Add CCI definitions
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
Message-Id: <20261208-hamoa_evk-v4-1-dd77cb623734@oss.qualcomm.com>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Lloyd Hazlett <lloyd.hazlett@gmail.com>,
        Liviu Nicoara <lnicoara@thinkoid.org>,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796725451; l=5345;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=QiytpKJYjCaS6tORqFpNNlWXx4uyclm68Qn42fZ46cY=;
 b=03Uxne6biJruPBATEBABjQ7DsDRjImD30d8q/jCX7hWggQx2HVVRIfW5U7D7VO2v6nEtjQkTA
 C0uVkQ979bkDdYZQGtMb0yptHB1F+ni7fG5wjzRB8kUbXYzGpJhZAQY
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfXz8RiskEN1+Wk
 bQYtLfZDeF196FHGf8Q8e59pD+sYmVG9dVROjnw2rn8ORSTom3S6qBczrWajf+9TYgf4+QW16hG
 Pl36p/XiHGC2mfkaTPK9XJwbc/R3D7uZIq0pTAhweAvTLw8wP5mIBw8qRCdYcfkrWrEdGURxqZx
 jygaHPQBZpU94coafgwMDBderuzs+MHG4nR9Vs6tNUad2oSukZqq53+eB8MzUQ7Sh9s/kIBVVTg
 N6c8ZGKcGOCEFoIygsqxDuVGpyAcLvQIBgP+bNPtrm+PSQRtupUX0noJJ2VlBg5OKVirZfMFEpg
 rA15BKzdPrDgTmVhpT63RovTgvGezDyloH6J5YgIFxc0O9OCzqbUpchfWkKKeeGGYfuRV3Gy8LQ
 aYIaFoIuOu3t7dDgGNuj4hSF3XZcYX8tu4um+YJ95c4kWSYbdTvB6deE/eYxZ+T96OyRLtqNE7q
 5B6jmP32rK5qJNICaTg==
X-Authority-Analysis: v=2.4 cv=JdspPkKV c=1 sm=1 tr=0 ts=6b17dad8 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=KOsBq0R2AAAA:8
 a=WmOiiMwesccOjK8bHr0A:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
 a=cvBusfyB2V15izCimMoJ:22 a=p7IlednmDx7li90OXeev:22
X-Proofpoint-ORIG-GUID: ztsv974iTgYX6VXiZGul7QyvVHWR4y66
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX18Kx0+HHWmN2
 jGDaYiLCaMUPwqyqihEIUp+7u3tSz4xaBNLa+sXFHw6x60MQH0IvkNogWa7lz+qeVkagEKyswul
 ZPxjW/+6A2faiwdxtzgI1b5leCPdHb8=
X-Proofpoint-GUID: ztsv974iTgYX6VXiZGul7QyvVHWR4y66
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 malwarescore=0 impostorscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080034

From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>

Add in two CCI buses.

One bus has two CCI bus master pinouts:
cci_i2c_sda0 = gpio101
cci_i2c_scl0 = gpio102

cci_i2c_sda1 = gpio103
cci_i2c_scl1 = gpio104

The second bus has two CCI bus master pinouts:
cci_i2c_sda2 = gpio105
cci_i2c_scl2 = gpio106

aon_cci_i2c_sda3 = gpio235
aon_cci_i2c_scl3 = gpio236

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Tested-by: Lloyd Hazlett <lloyd.hazlett@gmail.com>
Tested-by: Liviu Nicoara <lnicoara@thinkoid.org> # Dell XPS 13 9345
Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
[wenmeng: use bias-disable for CCI pins]
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hamoa.dtsi | 150 ++++++++++++++++++++++++++++++++++++
 1 file changed, 150 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
index 7d540e8394522471484bfecfd54af05dba036bd2..bccc5781a76a5983c44a174d71e17d2ab848bbff 100644
--- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
@@ -5745,6 +5745,84 @@ videocc: clock-controller@aaf0000 {
 			#power-domain-cells = <1>;
 		};
 
+		cci0: cci@ac15000 {
+			compatible = "qcom,x1e80100-cci", "qcom,msm8996-cci";
+			reg = <0 0x0ac15000 0 0x1000>;
+
+			interrupts = <GIC_SPI 460 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&camcc CAM_CC_CAMNOC_AXI_RT_CLK>,
+				 <&camcc CAM_CC_CPAS_AHB_CLK>,
+				 <&camcc CAM_CC_CCI_0_CLK>;
+			clock-names = "camnoc_axi",
+				      "cpas_ahb",
+				      "cci";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>;
+
+			pinctrl-0 = <&cci0_default>;
+			pinctrl-1 = <&cci0_sleep>;
+			pinctrl-names = "default", "sleep";
+
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			status = "disabled";
+
+			cci0_i2c0: i2c-bus@0 {
+				reg = <0>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+
+			cci0_i2c1: i2c-bus@1 {
+				reg = <1>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+		};
+
+		cci1: cci@ac16000 {
+			compatible = "qcom,x1e80100-cci", "qcom,msm8996-cci";
+			reg = <0 0x0ac16000 0 0x1000>;
+
+			interrupts = <GIC_SPI 271 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&camcc CAM_CC_CAMNOC_AXI_RT_CLK>,
+				 <&camcc CAM_CC_CPAS_AHB_CLK>,
+				 <&camcc CAM_CC_CCI_1_CLK>;
+			clock-names = "camnoc_axi",
+				      "cpas_ahb",
+				      "cci";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>;
+
+			pinctrl-0 = <&cci1_default>;
+			pinctrl-1 = <&cci1_sleep>;
+			pinctrl-names = "default", "sleep";
+
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			status = "disabled";
+
+			cci1_i2c0: i2c-bus@0 {
+				reg = <0>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+
+			cci1_i2c1: i2c-bus@1 {
+				reg = <1>;
+				clock-frequency = <1000000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+		};
+
 		camcc: clock-controller@ade0000 {
 			compatible = "qcom,x1e80100-camcc";
 			reg = <0x0 0x0ade0000 0x0 0x20000>;
@@ -6342,6 +6420,78 @@ tlmm: pinctrl@f100000 {
 			gpio-ranges = <&tlmm 0 0 239>;
 			wakeup-parent = <&pdc>;
 
+			cci0_default: cci0-default-state {
+				cci0_i2c0_default: cci0-i2c0-default-pins {
+					/* cci_i2c_sda0, cci_i2c_scl0 */
+					pins = "gpio101", "gpio102";
+					function = "cci_i2c";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				cci0_i2c1_default: cci0-i2c1-default-pins {
+					/* cci_i2c_sda1, cci_i2c_scl1 */
+					pins = "gpio103", "gpio104";
+					function = "cci_i2c";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
+			cci0_sleep: cci0-sleep-state {
+				cci0_i2c0_sleep: cci0-i2c0-sleep-pins {
+					/* cci_i2c_sda0, cci_i2c_scl0 */
+					pins = "gpio101", "gpio102";
+					function = "cci_i2c";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				cci0_i2c1_sleep: cci0-i2c1-sleep-pins {
+					/* cci_i2c_sda1, cci_i2c_scl1 */
+					pins = "gpio103", "gpio104";
+					function = "cci_i2c";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
+			cci1_default: cci1-default-state {
+				cci1_i2c0_default: cci1-i2c0-default-pins {
+					/* cci_i2c_sda2, cci_i2c_scl2 */
+					pins = "gpio105", "gpio106";
+					function = "cci_i2c";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				cci1_i2c1_default: cci1-i2c1-default-pins {
+					/* aon_cci_i2c_sda3, aon_cci_i2c_scl3 */
+					pins = "gpio235", "gpio236";
+					function = "aon_cci";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
+			cci1_sleep: cci1-sleep-state {
+				cci1_i2c0_sleep: cci1-i2c0-sleep-pins {
+					/* cci_i2c_sda2, cci_i2c_scl2 */
+					pins = "gpio105", "gpio106";
+					function = "cci_i2c";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				cci1_i2c1_sleep: cci1-i2c1-sleep-pins {
+					/* aon_cci_i2c_sda3, aon_cci_i2c_scl3 */
+					pins = "gpio235", "gpio236";
+					function = "aon_cci";
+					drive-strength = <2>;
+					bias-disable;
+				};
+			};
+
 			edp0_hpd_default: edp0-hpd-default-state {
 				pins = "gpio119";
 				function = "edp0_hot";

-- 
2.34.1

