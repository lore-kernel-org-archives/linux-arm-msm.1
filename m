Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603450;
	b=B50Pehmp6RSlVjxZHQ9mgXqXmVGWEnA64PbawdIIKMwPVoV7zzm6MinZrtk4tiki+lq+
	 E13MXtQM9WJ/X6eTlsWqlHtgYoNYKU1bpKKYmxVHIcafN8w1wwGdXGCbXNPN4Bzw7qk3k
	 l7dfjrf0+g/bJb2DgbdHoa8JvGkJg/Mci22Wdiwu8Z3e4CUS3co4CVWWeC6vIzxJYqYs5
	 gOHFMRKP8eoedaUkReyYk9ozF3J+oFG2m4mKKaxVRpxQ2HYvTDP9ClbvM+ETFGcpbSnty
	 1AgNrxsfZmfTPyUneXymKIEpZsW7ZZ0ErwUf+peAn8lILFI9ZoLIMbqrTGJuBbCXfMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603450;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Qu8KcTVqZ+yhZ+7BKOp27SzHtdPlpoFzCJGRmDzXJE8=;
	b=LxKChxazGiSzHMUkOFtSWdbZY3DpgeAQ6Z4o8m7TFrmwRRDy2gYAzQ4MTNUva2HyHsi0
	 T7XqWEE93e25usqwl3xxEomH40VbTnWcgUDS8Ou9LGVYIpjqx482OhyBYO1TKGWEnD0a+
	 rHL+Tuxf+xXYQfBTi2qV5DE04FO+ng8fAvI0xFTmHaYxz3C0tn4/CllTDrLX0l9m8p92W
	 7IIvG15+bDCS8hqShR/wtjA4uha4wquHJttuCkgZ0ak2xnG0YdPcHhc1nuxM9ZpQMpbLn
	 f+1CM04KUMNwG85p388XNwCo1dukJEgfG4JGnWVqfXM77TTeRmBASexbDXd3ReEJvbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UDPsj74E;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XnInnSmd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7EB360A2607
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 14:17:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7EB360A2607
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UDPsj74E;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XnInnSmd
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BICbGXO303321
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 14:17:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Qu8KcTVqZ+y
	hZ+7BKOp27SzHtdPlpoFzCJGRmDzXJE8=; b=UDPsj74EyhhXAdU2sL6NEAqlA9Q
	CS+C7yr2VjdVqPQrLsh5+Ucr7bHso/VmeNLuT8Tncg0aG3oaTqpRQ6B0dPR3BrJE
	CqONAvhXhHe2ZbBV4wcYoWNYt/25/bYuq/ADtJ2r7+N9UUs9VzuWomUdvybjIcwk
	nYcb8w692cOqSTR/Q/yyiB5C5mQlij2spq+NggsAzAU9Cr2MqZVNyGcqo56Ubj9Y
	jbyRWFqs8zaWgimJraI9WMy3rRB6JNW41JbM8rEhWDj/LPgAwsiTcptbIZIsR+Er
	FE+Vo2YxdBz4w9x7FJG6iZwigmw2BbGvCxdmTwtVaktVxAcroEyGJNwQRaA==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn50e0bjj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 14:17:29 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9a184677cadso1382833241.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:17:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797603448; x=1798208248; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qu8KcTVqZ+yhZ+7BKOp27SzHtdPlpoFzCJGRmDzXJE8=;
        b=XnInnSmdDv1rIs18Eg01tk++S7+/dv0zoSpcTWgBW+ngNjz0uRjvUt3v+5hPngAcMs
         FhNqZZMEYSztxLVg/jjVqlfdzEKutxv37jOw4zLxR8Zgw87e5FWWsIo5xMNJi/RPtalb
         gaFDDYDlHNpLzr5dyElF1VXMj6WUXrIivTE2/mzG3uqcJnVbBP6NYPD2Vy3d7R3xYcYS
         TgbHYD9u5qiTBty+ohyGg1KkcvXy31JiBS8jsxNrB0CiT2/FH7JTpbPrbXZAwm4vhQSZ
         pNcVna6BE2YqTssyENw9kxovJQImr2VbTC3Q4DexKMTcdFlHSd5mXowpQvD650tZYeSC
         RIdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603448; x=1798208248;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qu8KcTVqZ+yhZ+7BKOp27SzHtdPlpoFzCJGRmDzXJE8=;
        b=w2NSOmByuc2leifGefJK2YAxd74MawaHdseDlTFjksnptk/ut5LDejddKT4okh8SMN
         zfVHOyz+8elMAzdfGvtKJD6R9996cTjXi/j4N1iDNNK/IYqzmsPK4GpjLVezMBDWSQOU
         iQ0x1GMMK55W4/0xNUGSbKQWJ0BmW3Z2SYbA3SB68h79zS7L/K0iiMKUvuLV0K+kcK7r
         QSwFHCC1hjP9CBPQRqC0eUEr9LncMZeCOqN12fy0FPyUWuKwBlSmOShG54qqmsk/yXW2
         4h5ckjq1NE/Ns9jMsNvfvC0AS8tyzZ9N0mo9+jZWvUiKSffK3GU5KnNfkcuOOJMpv7ID
         lF8A==
X-Forwarded-Encrypted: i=1; AL+hErEKqzKwdAplcpzzAIg/9aqXRtMK2WkMLk8bXC3Zv/rK+sIViAOJ37wyQhtViuImZAjV49LQ1G9n6oEpkE2p@vger.kernel.org
X-Gm-Message-State: AB4q+uHDmcMqk30TUvGK6nZtBiv38GXUgB3xKQcgPIlpTBHVaUHkWDii
	xD0H4mF8Wc9cHKD4Kke4EBc7uXb+x+1gyzCXp2IDK7loX4L/7Cw5ilu/cnn0RbxTmv8Vzf+dtt5
	UsLfby/WXcfWpoX5vtjdETR7QavuPZoUcPS5JOttgSDMpS8eDQROLDHdf9m1vYTN80yVg
X-Gm-Gg: AZFdTZdzIDRWa4YhskNkNAJaV+Z3fY5NP2ig5TYi9XUEjGfnynjhqne+CTxAAkfgiox
	Bh6lxECjfXMloZ5yJNteJRzOjNpx8OjZIazDipX0OblcZWC+6yNeRukWK0C7HxRjROrJzEGFjsa
	y/D46UFopE9OC0lxIlkjHOKS6PaXnJ6SVY/i6XyLt+BXoEEqPwVNvGYJLQ2XCYGV/8OoR/w24Zk
	YckOFip9G5pyFXTNYOv4MVcEQHeFkgu5PZjdypJBuLFZEv43Gwe7LscjzMKKsEuRgPqLUs0QIZ6
	oMxQNa1fPVMIQfBd4Okc7nawUp/soRSwRvPVn4+hKG6a8cPnmo07yL9WLGG+l00l9hqBWl5unDn
	f40vVZzu3Xd3xilHRsKTvcId/PZ6gEdUI7853gED1BfaIVdwNH4KyG8jKSpo3csBJ4BOnIWdDbm
	QftCQ6sHvg
X-Received: by 2002:a05:6102:5806:b0:7db:7f61:7b7 with SMTP id ada2fe7eead31-7dd7d252fa9mr947305137.37.1797603448275;
        Fri, 18 Dec 2026 06:17:28 -0800 (PST)
X-Received: by 2002:a05:6102:5806:b0:7db:7f61:7b7 with SMTP id ada2fe7eead31-7dd7d252fa9mr947257137.37.1797603447758;
        Fri, 18 Dec 2026 06:17:27 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0681b1f9sm11700015f8f.55.2026.12.18.06.17.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:17:26 -0800 (PST)
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
To: djakov@kernel.org, bod@kernel.org, linux-pm@vger.kernel.org,
        linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Subject: [PATCH v3 09/10] arm64: dts: qcom: sc7280: add the Titan camera NoC node
Date: Fri, 18 Dec 2026 16:17:03 +0200
Message-Id: <20261218141704.3506896-10-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218141704.3506896-1-atanas.filipov@oss.qualcomm.com>
References: <20261218141704.3506896-1-atanas.filipov@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=DbaCOftW c=1 sm=1 tr=0 ts=6b254079 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=fx3xC-Cc4u6Mp8KCQTEA:9 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: WGcdZipMdpMf0jI3GFJg77730J9d8c6O
X-Proofpoint-ORIG-GUID: WGcdZipMdpMf0jI3GFJg77730J9d8c6O
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfXw+/8wDvgcMXR
 Do3aMIDbmwbOAR7hy8aBCL46BDBiZHEG1AC9Gwf6w54WdrPjNTo3hcAgClkDe7Xon1LHcfAeREy
 8PWXJKXoskRkoLGdJSJ0EeCUjwLjwrKKTDIu70m7BFDu1/D4wM1mJFV2u7QVzL2gV6PJApc0/xi
 mj+RZvoCnJN4tUEwPFM4K/1/aKWPJLleBo23xDw8N5v80VznmQQtjSzRfy1o3cNdUy0n9pFKUT1
 UfLaKQJMX/ZWTj0MoRqMgYjuApNryGjmNaXUeDy0gUJkRQmT1koVk1xBrr2pR51ZaiPO5D+4q9S
 tetbhRM0+NT6gTOEy8W3FuCNw2oY0f0bZ/td6eYAMIEX8os1ZzlcUPCubWt+rST30ttNQox0XxE
 QNPQDEc8Q6MYqdJV6r0BCAcCzjrQau5YLl7683n0BMYWx2rzs70Gv/ebGCdInb/Jp2/XdN0j3YG
 WMc3UzHdbhRgAoembiQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX8BNS4gXqVKPn
 lbNlLDL+27L3DrL+ngX1mHo4V5jOAMGKUigYCpmjq8qhIMllSgG1fvKVYVW25LRMSo3qiNKZgaM
 Esrbj041updyXNtui0YP4fzLkOX09UU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 phishscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180056

Add the Titan camera NoC node. It registers the camera NoC
interconnect provider, so the camera clients can vote bandwidth on
their camera NoC ports and on the camera AHB node.

The node is disabled by default.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 59 ++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index 3c68b84ee29e..a15f6d5c4e0c 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -5184,6 +5184,65 @@ cci1_i2c1: i2c-bus@1 {
 			};
 		};
 
+		cam_icc: interconnect@ac9f000 {
+			compatible = "qcom,sc7280-camicc";
+			reg = <0 0x0ac9f000 0 0x10000>;
+
+			interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&camcc CAM_CC_CPAS_AHB_CLK>,
+				 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+			clock-names = "ahb",
+				      "axi";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>,
+					<&rpmhpd SC7280_CX>;
+			power-domain-names = "top", "cx";
+
+			operating-points-v2 = <&cam_icc_opp_table>;
+
+			interconnects = <&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
+					 &cnoc2 SLAVE_CAMERA_CFG QCOM_ICC_TAG_ALWAYS>,
+					<&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
+					<&mmss_noc MASTER_CAMNOC_SF QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+			interconnect-names = "cfg", "hf", "sf";
+
+			#interconnect-cells = <2>;
+
+			status = "disabled";
+
+			cam_icc_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-150000000 {
+					opp-hz = /bits/ 64 <150000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+				};
+
+				opp-240000000 {
+					opp-hz = /bits/ 64 <240000000>;
+					required-opps = <&rpmhpd_opp_svs>;
+				};
+
+				opp-320000000 {
+					opp-hz = /bits/ 64 <320000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
+				};
+
+				opp-400000000 {
+					opp-hz = /bits/ 64 <400000000>;
+					required-opps = <&rpmhpd_opp_nom>;
+				};
+
+				opp-480000000 {
+					opp-hz = /bits/ 64 <480000000>;
+					required-opps = <&rpmhpd_opp_turbo>;
+				};
+			};
+		};
+
 		camss: isp@acb3000 {
 			compatible = "qcom,sc7280-camss";
 
-- 
2.34.1

