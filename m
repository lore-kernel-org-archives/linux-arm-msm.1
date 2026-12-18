Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599533;
	b=H8X8OP9v3xa8FdPD78MJKvnYrH/LVWKH5pvgmKMJfOUIX94qvvFzFheQ4eKR8rnLPmhd
	 ipNAfTZdnHgBlJWduS7tyox9t5CT5wlkuRGKUZ05girQ9ukBMH6/yHlSgE20KkZDYjViy
	 oPcbxIFhGTMJyY2OURX11GUrsYgmRQpi2vIBuRSlF86QtDkfVgNvPxU4fzzp0XeByN4GJ
	 UR1H7VWwTSiYnLjmpFFw9RrTy24z9hxNkJCWEzv1FlLWyQRyCTsX3cYPpD2wB8er7VwQc
	 kIM0LoswlOPgOGnPO1rDsVsKgqISxvRT6UFkJQCjPEW3/s+gTHYqWV1LnKpT0Csdygw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599533;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=DBl5EoPqPN6piaA0/QxF6ONFrxwKG9UsrIkAno6wXFU=;
	b=aa5+6KtvdynRmB9KoreGcGceJXvhq12b5xzqxNdmL1vyepvUSnuoV4ISRaralzVVyZGm
	 cbA/RCoZVr2vhbXjhdTzslYXwTziP78TYQk9uhaCiiFtEXG6YRja1ZYxE61dvySM9FDoS
	 IxgsQCHL55+I9yDH72agJaKkbE93DIQnYkxlS83Uk/RnjKkE5cwd1XrRNcf1JITTM0BXo
	 t6O0mW3xVBQT+Y3XIttguGdoT16yIKFBLI7JJxcLyyZZ5hj5Mwb75JVCQnkaUsjnTSZoS
	 9vejuAX6/pXuGXbDXPIVgZFkIx3E63hf826qCQ75brHvVw4r6UJJnurDndEGL0U0EJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FzXXZ3nf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ClemmzYA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52D09606A698
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:12:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52D09606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FzXXZ3nf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ClemmzYA
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBftTO3727653
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:12:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DBl5EoPqPN6piaA0/QxF6ONFrxwKG9UsrIkAno6wXFU=; b=FzXXZ3nfb/0hbuNR
	MqhgJBp0z3hjQ7XtgKobo5mEfWF46VSGkLdY/VXp1ljVN6Z+MNMwTRBIuxyxHpme
	H4Wt0hoxY5lBXUtWGoGzxvi1MmngKcSc3DxNqpSvVXBJ8bWrVLnN8Xvhc2meUn+Z
	LFrX51Xud2hSoniJ/XxXyM3WIam41Ywa9bz89GOmdejMioF95N7FmO+1t1o4nJNa
	8xmQAblAGwoMiFVRROZRx86AZnL6iyT8ErmyIbkEQzPrbmqZ5+7u8EtBgNFEM+iw
	d4WT1pdiQPNQHu4xVEc7QZJOQZjYhiS1bIvYYC9DDlet3JxPlee/Oyt3wlVfS8Uw
	TPpm5A==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea9kte-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:12:11 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f5319947d3so29212765ad.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 05:12:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797599531; x=1798204331; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DBl5EoPqPN6piaA0/QxF6ONFrxwKG9UsrIkAno6wXFU=;
        b=ClemmzYADwaXpUbyI+nUpe0ds8ZMTsA/6OqIqsn/lc3cAkI577lkdy7gNiiYuj3Bjn
         l5N1GZY3Zdiaeahe6jbZg4kzhl7Pg6Y42fEHj8TboNJEtSDyLWLIOL2/CJ2L4ToK3T0+
         P9QxhntyrSbmKXjNPudK7N2AG8I+n+qUTu4MGWmOgljB8dzMQcNbxE7lVN/BQb23oqvq
         3urNi1G6mIYxwn2GfC4ieILKR2QzwdWqkxm4TjUS424CqOqUQWxXnmc4a8EPoGipJp8A
         4MSzgSB/eADNyLT8/8JCtHOhWpWVzfTx7611mt0ZZzhCgDZPEo9WPMRzHN8pIzEzk2tz
         sUUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599531; x=1798204331;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DBl5EoPqPN6piaA0/QxF6ONFrxwKG9UsrIkAno6wXFU=;
        b=rhvzuyDF9rN739H/xUpYSLG0xuEN9udy0jxzEHoIILeSm5E8z7HRvLYNMH3ZWaacXO
         9xpr+Gg0wluyRI5cF7yldt14W6v/utGpRF7bO8xJ2p2bNuhZiEtOZaU/qgCume4Uzzkm
         KOb1mcvNDFTr1EW0J1WEvcAgzXTWYaPcXXcDJ2EmsNgjs1J2nQCvAl++enKpuafPckNp
         nJP9QUgBECPAgUOdvOg3r5g4m47i5FxgGQjJlhqVgnqkwC4FhnCu7ibE+hLCFJR2IhVC
         AdPRVPPM1YneImhyuHs8KjIVGFW0B9cq6q6kNzVj3UAKeKkim58DVyNa1KajFWc93yzo
         9LRg==
X-Gm-Message-State: AB4q+uGCSh25OIeSvJ11AYZm7dutYcYGOY7Qfu2qALOLpPf8GrmIDMZJ
	MXG40qfdwjw/Y5JTRjXgbwnN+CAES7KvyQN+GqjD/BvJwx6d1v8DZBNHO3C1RIinwpZGyqEBUs3
	gNZ4ySLTN9A3lBQP5DlFbfZeWhgnADM1ucPzb+sL/kgxQlIuJngGiDIH4Wg3XYwLUule0
X-Gm-Gg: AZFdTZc9GdzS4vie/OedHQYtwhZOZI66dk1j88rE+B3JFn19VNRjiWMa7MpVQ+Ick5a
	I+lNnRGHt6U35CjmoypZjsSqnu7hOU0RKmJtaSQ8cyTWLpaGr4ryjhlm8pvaL59Po05PZRro5hV
	UumKdPpnFrkei4tjaaxI+mTRPgkm79PkE5Uz1t6ccZeJ+ZKrHxmYVg8L58fwL1DBHN1Lm2jmALL
	7sWvQb2BUSi49k9Uaq4c74kULv+3U2qlmKc1yIBqRTE+vUpYV2MYaCFucOX9TvUBaI4k26Zjcbg
	SXcxVoh/VBWzADb7JmBLoGRLaowXTRBVo911xp2TtxFeeGCMuHJXJXsWzbCm4NgiEYlZEhlWYfE
	KK81hAgkR3Jvk3PjMT44/8xXdNHpk8XLMxPt/JBJujJIg+lMkr9tXrwKsBg2Wli9wQb2GbfrRRc
	3ggRSpwUn+o+ZCOzHAQJJL
X-Received: by 2002:a17:903:985:b0:2f0:6a92:721d with SMTP id d9443c01a7336-2f548cc55bemr47348565ad.36.1797599530745;
        Fri, 18 Dec 2026 05:12:10 -0800 (PST)
X-Received: by 2002:a17:903:985:b0:2f0:6a92:721d with SMTP id d9443c01a7336-2f548cc55bemr47348215ad.36.1797599530262;
        Fri, 18 Dec 2026 05:12:10 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f55970114asm31724415ad.74.2026.12.18.05.12.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:12:09 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:41:51 +0530
Subject: [PATCH v2 1/2] arm64: dts: qcom: eliza: Add LPASS RX and TX macro
 with SoundWire support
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
Message-Id: <20261218-eliza-mtp-audio-v2-1-d2783c6eb803@oss.qualcomm.com>
References: <20261218-eliza-mtp-audio-v2-0-d2783c6eb803@oss.qualcomm.com>
In-Reply-To: <20261218-eliza-mtp-audio-v2-0-d2783c6eb803@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797599523; l=6274;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=qVc/OMSWgieukTr/ponZAI8vvKmHFLA6RsN1U35MBdY=;
 b=r4C5CreSnOw8cwZYrDf3sHOfUZ1hyloWUouY7galmo42/v0rc2hjGS/wwMrM658l3el9kuGXv
 JViiDCYHqbABxzPiI5npU5ehvoYP5uEeAU+vgdZwdBoSAdzk2qZ7Ds/
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX+IktKjR2XjHu
 SzPAVBxZN+CWvO5pclC4WX5RilPNArsntHlWNBhzbWC0ngpSFDf6NQFenJIhQ5Zhc5S6qk7vUnI
 rjxgyPnEBFA3OvQ0ys+Jg4S5lFkDgv9QtG96v3csEKRwrtM595v/nYjacNyLQ8G6Ot5ua3P2RoW
 ysWFhtT+gunjxPq6ocNCLmftgxNwo5xPkPil9NaOwVicbeduyfbdf1UgbPJ742MADJTkn1g+IW3
 tpJ52rS753xuAr9lwsuEeBJVmWYPuzizhR5RVVd5k67RjtiEO6d4k28Ypsame3fBCCAjTihtxHg
 qHyTq/zIL+UPiXmC4NvyZyyTdnvxlwtMpQZJ9BgYHensRSnvmQRQqk+UOp8DVOIX1bmpek4y2FK
 ZgXkl85IoF6cxIG2SFb1S8Qnp7nkC5B1xyXnMfAjkCZrjRQ5oWuxFS989cBYspzuETUlo+uyP32
 gZdGQ2nqE2BVuLdrVfA==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b25312b cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=xYfeDkFehIm4E4crD8IA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: 4PmMPIe4K3-i05p_GS0ZKSyywavJdObT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX6edFrMdHCzvO
 FOqvqVM+cHcksQeTO4y+eCF1SvaY1t1VVzPuWWo5Kick6sGtlRBz+YFFsiG0KZHAbszXN+6NSAn
 sc5UrkLdIaNqZUSIK3GwGDCKHGx9zmc=
X-Proofpoint-GUID: 4PmMPIe4K3-i05p_GS0ZKSyywavJdObT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180052

Add SoC-level LPASS RX and TX macro with SoundWire controller and LPASS
LPI pin controller nodes. The hardware is similar to the SM8750 platform.

The SoundWire controller is kept disabled so board DTS files can
selectively enable and configure it.

Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza.dtsi | 160 ++++++++++++++++++++++++++++++++++++
 1 file changed, 160 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
index 9d0eacadee3f..2b3b4dc6135c 100644
--- a/arch/arm64/boot/dts/qcom/eliza.dtsi
+++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
@@ -2546,6 +2546,93 @@ q6prmcc: clock-controller {
 			};
 		};
 
+		lpass_rxmacro: codec@6ac0000 {
+			compatible = "qcom,eliza-lpass-rx-macro",
+				     "qcom,sm8550-lpass-rx-macro";
+			reg = <0x0 0x06ac0000 0x0 0x1000>;
+			clocks = <&q6prmcc LPASS_CLK_ID_RX_CORE_TX_MCLK
+					   LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&q6prmcc LPASS_HW_MACRO_VOTE
+					   LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&q6prmcc LPASS_HW_DCODEC_VOTE
+					   LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&lpass_vamacro>;
+			clock-names = "mclk",
+				      "macro",
+				      "dcodec",
+				      "fsgen";
+
+			#clock-cells = <0>;
+			clock-output-names = "mclk";
+			#sound-dai-cells = <1>;
+		};
+
+		swr1: soundwire@6ad0000 {
+			compatible = "qcom,soundwire-v2.1.0", "qcom,soundwire-v2.0.0";
+			reg = <0x0 0x06ad0000 0x0 0x10000>;
+			interrupts = <GIC_SPI 155 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&lpass_rxmacro>;
+			clock-names = "iface";
+			label = "RX";
+
+			pinctrl-0 = <&rx_swr_active>;
+			pinctrl-names = "default";
+
+			qcom,din-ports = <1>;
+			qcom,dout-ports = <11>;
+
+			qcom,ports-sinterval =
+				/bits/ 16 <0x03 0x3f 0x1f 0x07 0x00 0x18f
+					   0xff 0xff 0x31 0xff 0xff 0xff>;
+			qcom,ports-offset1 =
+				/bits/ 8 <0x00 0x00 0x0b 0x01 0x00 0x00
+					  0xff 0xff 0x00 0xff 0xff 0xff>;
+			qcom,ports-offset2 =
+				/bits/ 8 <0x00 0x00 0x0b 0x00 0x00 0x00
+					  0xff 0xff 0x00 0xff 0xff 0xff>;
+			qcom,ports-hstart =
+				/bits/ 8 <0xff 0x03 0xff 0xff 0xff 0x08
+					  0xff 0xff 0x00 0xff 0xff 0xff>;
+			qcom,ports-hstop =
+				/bits/ 8 <0xff 0x06 0xff 0xff 0xff 0x08
+					  0xff 0xff 0x0f 0xff 0xff 0xff>;
+			qcom,ports-word-length =
+				/bits/ 8 <0x01 0x07 0x04 0xff 0xff 0x0f
+					  0xff 0xff 0x18 0xff 0xff 0xff>;
+			qcom,ports-block-pack-mode =
+				/bits/ 8 <0xff 0x00 0x01 0xff 0xff 0x00
+					  0xff 0xff 0x01 0xff 0xff 0xff>;
+			qcom,ports-block-group-count =
+				/bits/ 8 <0xff 0xff 0xff 0xff 0x00 0x00
+					  0xff 0xff 0x00 0xff 0xff 0xff>;
+			qcom,ports-lane-control =
+				/bits/ 8 <0x01 0x00 0x00 0x00 0x00 0x00
+					  0xff 0xff 0x01 0xff 0xff 0xff>;
+
+			#address-cells = <2>;
+			#size-cells = <0>;
+			#sound-dai-cells = <1>;
+			status = "disabled";
+		};
+
+		lpass_txmacro: codec@6ae0000 {
+			compatible = "qcom,eliza-lpass-tx-macro",
+				     "qcom,sm8550-lpass-tx-macro";
+			reg = <0x0 0x06ae0000 0x0 0x1000>;
+			clocks = <&q6prmcc LPASS_CLK_ID_TX_CORE_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&q6prmcc LPASS_HW_MACRO_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&q6prmcc LPASS_HW_DCODEC_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&lpass_vamacro>;
+			clock-names = "mclk",
+				      "macro",
+				      "dcodec",
+				      "fsgen";
+
+			#clock-cells = <0>;
+			clock-output-names = "mclk";
+			#sound-dai-cells = <1>;
+		};
+
 		lpass_wsamacro: codec@6b00000 {
 			compatible = "qcom,eliza-lpass-wsa-macro",
 				     "qcom,sm8550-lpass-wsa-macro";
@@ -2579,6 +2666,9 @@ swr0: soundwire@6b10000 {
 
 			label = "WSA";
 
+			pinctrl-0 = <&wsa_swr_active>;
+			pinctrl-names = "default";
+
 			qcom,din-ports = <4>;
 			qcom,dout-ports = <9>;
 
@@ -2631,6 +2721,40 @@ lpass_lpicx_noc: interconnect@7420000 {
 			#interconnect-cells = <2>;
 		};
 
+		swr2: soundwire@7630000 {
+			compatible = "qcom,soundwire-v2.1.0", "qcom,soundwire-v2.0.0";
+			reg = <0x0 0x07630000 0x0 0x10000>;
+
+			interrupts-extended = <&intc GIC_SPI 721 IRQ_TYPE_LEVEL_HIGH>,
+					      <&pdc 40 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "core", "wakeup";
+
+			clocks = <&lpass_txmacro>;
+			clock-names = "iface";
+			label = "TX";
+
+			pinctrl-0 = <&tx_swr_active>;
+			pinctrl-names = "default";
+
+			qcom,din-ports = <4>;
+			qcom,dout-ports = <0>;
+
+			qcom,ports-sinterval-low =	/bits/ 8 <0x01 0x01 0x03 0x03>;
+			qcom,ports-offset1 =		/bits/ 8 <0x00 0x00 0x01 0x01>;
+			qcom,ports-offset2 =		/bits/ 8 <0x00 0x00 0x00 0x00>;
+			qcom,ports-hstart =		/bits/ 8 <0xff 0xff 0xff 0xff>;
+			qcom,ports-hstop =		/bits/ 8 <0xff 0xff 0xff 0xff>;
+			qcom,ports-word-length =	/bits/ 8 <0xff 0xff 0xff 0xff>;
+			qcom,ports-block-pack-mode =	/bits/ 8 <0xff 0xff 0xff 0xff>;
+			qcom,ports-block-group-count =	/bits/ 8 <0xff 0xff 0xff 0xff>;
+			qcom,ports-lane-control =	/bits/ 8 <0x01 0x02 0x00 0x00>;
+
+			#address-cells = <2>;
+			#size-cells = <0>;
+			#sound-dai-cells = <1>;
+			status = "disabled";
+		};
+
 		lpass_vamacro: codec@7660000 {
 			compatible = "qcom,eliza-lpass-va-macro",
 				     "qcom,sm8550-lpass-va-macro";
@@ -2665,6 +2789,42 @@ LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
 			#gpio-cells = <2>;
 			gpio-ranges = <&lpass_tlmm 0 0 23>;
 
+			tx_swr_active: tx-swr-active-state {
+				clk-pins {
+					pins = "gpio0";
+					function = "swr_tx_clk";
+					drive-strength = <2>;
+					slew-rate = <1>;
+					bias-disable;
+				};
+
+				data-pins {
+					pins = "gpio1", "gpio2", "gpio14";
+					function = "swr_tx_data";
+					drive-strength = <2>;
+					slew-rate = <1>;
+					bias-bus-hold;
+				};
+			};
+
+			rx_swr_active: rx-swr-active-state {
+				clk-pins {
+					pins = "gpio3";
+					function = "swr_rx_clk";
+					drive-strength = <2>;
+					slew-rate = <1>;
+					bias-disable;
+				};
+
+				data-pins {
+					pins = "gpio4", "gpio5";
+					function = "swr_rx_data";
+					drive-strength = <2>;
+					slew-rate = <1>;
+					bias-bus-hold;
+				};
+			};
+
 			dmic01_default: dmic01-default-state {
 				clk-pins {
 					pins = "gpio6";

-- 
2.34.1

