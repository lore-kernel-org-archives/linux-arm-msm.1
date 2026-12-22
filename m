Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954517;
	b=iz6NdJfVjCSNHVL6KUunZboudUg0u2wy5OlGngfi6Jxzgvm7jsv/7kW4f/XkaJ92ZStn
	 PMSaPggD4eL4boUlzV8IbaByx/eIwlYbIeueXdP9TpyDZMdlYJAETLSXATpPx+QiAeoab
	 7T7A8HSkcmlMfp+k9nfKlzcXn/QS4bZjqOPhv51srMko+Y7CP+UEUZuM+q/IfxEJ1rnh5
	 +NCdv265vL92nzW51bBI4gcptl17FlIPZoHfb4zVit07M2FdvGDY93/o7iXPprbSwLUme
	 c6oypfEXYk4+2c6SApoWIQLEzqHHTDkv8L9qlLH+p7xU0mjyYabOkC49uSffRXdsVTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954517;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0XxPpFSIaXPNuDEl+2QIiix83jmfacVDgje8DUmymDM=;
	b=F+FtsBfFmnk4QaLKkEFy/Sm2D3m15og7+BwdYP+lXS9KneU4NYqtpeBQ5yFf963TNc78
	 ZezBEijJB/+LFTOztbzX2sZyNQ40Jh9WYbqMy01QHajOvK4DI9j4nJJkqP6EbjgGKIVg9
	 jlfAaOeS7BGyPa2DjKJQNYkmqWOCNJcb1Q8Uwbc0+6dRmYOss931nQIyeLsaalpZJETOc
	 eE7gLehH0upcF06i61JqM8vNZkiWbBhT6cn+w91/PSSSZ3a+FlNyLbWBlwm+74PB34Im8
	 0GX16DTZaOlMAL6Qn+3RLguT+ARX6GPqEqN5KltWNJUZXCE8bdQgMvWZJ34Twbyf0zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LxxexfS6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NE46AfPf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20716606A6B0
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 15:48:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20716606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LxxexfS6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NE46AfPf
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELWMr1304026
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 15:48:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0XxPpFSIaXPNuDEl+2QIiix83jmfacVDgje8DUmymDM=; b=LxxexfS6fdO2ftWY
	KsNNIPfvebwUKJZI5D1wbtRsUb35h3x0khyNg75OMpVFdP8iB+oHUfdRGDQSJcAm
	mflq2P26eoeL0Ds4bIviPk3yu60i5QWFvPwTCex79EjgKRK9j0WKXP6aLD+OLgGQ
	Oxe2d3JNv19royuC3Z7I4TLI566YyzW1HMoz/DqqsiOi4VbyNLDTjAVbzV9K1aPN
	J1Gji8i1eot3obcHL2G+ZxuXQFvpdtxuzfxY+sJvsDEZI+eJqTn4wQFeIwFOgZ53
	m7AWLWjl+iTgn5KwJbA5JTU7dMtt50bUs2YbUiNrsqzx0ZyDwvLUS9jzvq/gBu5/
	Hj0vRA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj5ta960-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 15:48:36 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9525571f5ccso213309385a.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 07:48:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797954516; x=1798559316; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0XxPpFSIaXPNuDEl+2QIiix83jmfacVDgje8DUmymDM=;
        b=NE46AfPfZVcCpERIa6FH5I6SH2FSeZym2BLbiO1cxlpIzUwY97PSw9ZCxDLWkMsMkc
         +FZ1BLczzOeeSTL3tnERYmKc1UHG/oJV4qiHtcsjuI2pe3maOEoRfIAhjw/HLYHIgBn1
         dvKJpIRZ5dOQlftSwSESuA+a634K9gaG5gaDE/AU9ffZsVVxN5oYBWrkPZPOZoLL69WY
         4YtbffEWEY+eGXNkVG7EJmGzB99tmsGMn315BP+eeHyxQtoxJ6DZ7uVYPXbVhSZR07bx
         Urux82gfWNEOJzXZSLQq7grJaYHV83wXihRX5vbYI+ztrJcaFc3fkbVdmVVF3csiaADz
         1hZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797954516; x=1798559316;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0XxPpFSIaXPNuDEl+2QIiix83jmfacVDgje8DUmymDM=;
        b=D+xZy0QGOBqOK4bGdhnyuClBonjzP6C57F0Jvp7ckAiRqH8ccKv+tHDbacAsXI0K/P
         7qkYhel4gb88NllUJ3+yuYHfanA3O8WpLe/DJ0SkSYYEezG/i2Y+CknVon1ICB3tbAtT
         /Osi+K2n759xiXAF1aGuYHgd5sswfGLZcHTRrtCzA6ZW7KqaWTv1qLsRSoRBJ02mytSi
         P/jkYMBE1rEjiBH+y1Nj8NO1db0sI9c9RmCt314BgV3dtNexg/q69aVzO+bFxXduxp2J
         UgMvpK+uSuB3W8xkbF1iE+zp5pzEr3cNfs2OdY3DMBtGLLPp6UwtzcOhqyqoC9Eyrwuy
         pr1A==
X-Forwarded-Encrypted: i=1; AL+hErEYNobb/KaRYSlH5WgAcihoPRG3jZUqQ/sfNMtQ1mNK1pWZo1GIBgDIkBZ11s5OhG2ppwQTLPMkXFdImOka@vger.kernel.org
X-Gm-Message-State: AB4q+uGwr9gdqIxtAhPri59GLerPpztnGYH2NDkpSZryTMzCeoyu6rTD
	xMmagT5nCnPD3yLmKmB01EEGa2H7dNBW965I/9wV9huCZlUuaiooNDjC95KqBaQGSEtNqktRYpp
	K2KR/2+VAspmXu7oBxP/En6Ys3BBEmm8jOebnuHIUvsCSRQyOceghWU22YqqyVQy4uKe4
X-Gm-Gg: AZFdTZcbSLZRjLa3qcZoNtQ8Scc70O+xCrdKBhEvlOEaZJTV914M3B3CHosc8mnMyfA
	CXkJ6BtiyjYSgigPzefbMP78NI4H0WDjqirJ8ZarYRSlVd4Nen+adEX9YYU2wyU8Fq9N2yBTUsG
	33IRgOdl6CfT7IkFGVYHa0OhB8123u8BC4t1zF7y4eChO2b6bY4xkZlG8bBwrKsLMr7yYSDf96b
	2T7OfNJVK9YDj23CbeHApF1BPr42fNqJOfDhuP976bgjDpNc93DOK5EoCi7I5ETL/xXOOlr2LWX
	KNrZUqLd1YTbxVkatJWIDhF+ya8RlFyX0OCVoF6o34cGko7P4/m3R+Mght7ne5BT/6Ieo7q2Jme
	Eg7rJhVzHWEXLAyM2jbQwTGZQ3t3tuujR/anNznhII+7MzfkZBA5kL6oBzgxqxIb7Ekx2oWyo6P
	Bi2sm6Ghmvsxj1NRpWmxiYa2bx6f6RYPpu9jjuXNjYrw9QDgrosICahZhqV258IjXr/32xCtP4b
	Qb/siUYVdDKsw==
X-Received: by 2002:a05:620a:4109:b0:94c:919f:7867 with SMTP id af79cd13be357-95627c1ecbdmr420581185a.1.1797954515607;
        Tue, 22 Dec 2026 07:48:35 -0800 (PST)
X-Received: by 2002:a05:620a:4109:b0:94c:919f:7867 with SMTP id af79cd13be357-95627c1ecbdmr420576485a.1.1797954515106;
        Tue, 22 Dec 2026 07:48:35 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm256357305e9.1.2026.12.22.07.48.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:48:34 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 16:48:26 +0100
Subject: [PATCH v15 6/8] arm64: dts: qcom: agatti: Add OPE node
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
Message-Id: <20261222-camss-isp-ope-v15-6-ad8c9aa52cef@oss.qualcomm.com>
References: <20261222-camss-isp-ope-v15-0-ad8c9aa52cef@oss.qualcomm.com>
In-Reply-To: <20261222-camss-isp-ope-v15-0-ad8c9aa52cef@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>,
        "Gustavo A. R. Silva" <gustavoars@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bryan O'Donoghue <bod@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-hardening@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Authority-Analysis: v=2.4 cv=XewcX455 c=1 sm=1 tr=0 ts=6b2a9bd4 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=1BEw5LmG3YzgyHxDt7YA:9 a=_whCzp9ykyTPiyYt:21 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: 0lJP3N9__2wIcL12zjDgquGvVZfdsm1v
X-Proofpoint-ORIG-GUID: 0lJP3N9__2wIcL12zjDgquGvVZfdsm1v
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NiBTYWx0ZWRfXzCvWthcIRxhb
 ptYG2v6LU7gFRsH8W+UcHESJ2Dj8iMqcj8xwtc/H4HPzoDyIuApUhUqeoUQt+W3I4AtfNs9kELF
 K+JdqkgMJGwn8HHQXnZI83YOVmUa8cY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NiBTYWx0ZWRfX/EOSj+hL2Sll
 HVI5yuTiYJl7NeJOyknzu7tWqXRrp7vWv8Ji3SKVOPRg7+V1Xutep8vjU+DaUBYQvVt4crsXmK1
 XzkKwtCpV0sp8e4qTmZUSGcLNNmUGAj2eFxAYO7IGhiEmg4czB9f8qpFbDt1gDXRYSo10k5zW/F
 4d7kFV619TchMugyUfQMlYnYYLBVW4TGu4eIC6OrlkSBBZbjN2e0iSJP7etXPfYzFo9gD0Puc2o
 dwtegKVTj1Kss+GqPTRhFxUTiN4ocqDtHTjrSj9Dfm6T2C4dN9nPGr15sC1qwMYaVEhVXr5N0YB
 gIuf33Pv56YPq3GWl0KEneJ5tNhP2h4VpYjJCM91I3asoTdy78n0TZmCrTuuLn5U+bwaTQHxzHm
 WF+uTbEALaNEFqYFhC5WqHEnz3u7UX8XpkWOKRiWv4FOzgTQNNsNc2x47c7gl7cenLGN66OQ01D
 YSCPnA9lKcBdnPDYdrQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 phishscore=0 clxscore=1015 malwarescore=0
 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220046

Add the Offline Processing Engine (OPE) device tree node for the
Agatti platform (QCM2290). The node describes the six register
regions (cdm, top, qos, pipeline, bus_read, bus_write), clocks,
interrupt, interconnects, IOMMU mappings, and OPP table.

OPE is a memory-to-memory block with no board-level dependencies, so
the node is left enabled for all Agatti boards.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/agatti.dtsi | 76 ++++++++++++++++++++++++++++++++++++
 1 file changed, 76 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/agatti.dtsi b/arch/arm64/boot/dts/qcom/agatti.dtsi
index 5c45a644b270..35301002ab30 100644
--- a/arch/arm64/boot/dts/qcom/agatti.dtsi
+++ b/arch/arm64/boot/dts/qcom/agatti.dtsi
@@ -2061,6 +2061,82 @@ port@1 {
 			};
 		};
 
+		isp_ope: isp@5c42000 {
+			compatible = "qcom,qcm2290-camss-ope";
+
+			reg = <0x0 0x5c42000 0x0 0x400>,
+			      <0x0 0x5c42400 0x0 0x200>,
+			      <0x0 0x5c42600 0x0 0x200>,
+			      <0x0 0x5c42800 0x0 0x4400>,
+			      <0x0 0x5c46c00 0x0 0x190>,
+			      <0x0 0x5c46d90 0x0 0xa00>;
+			reg-names = "cdm",
+				    "top",
+				    "qos",
+				    "pipeline",
+				    "bus_read",
+				    "bus_write";
+
+			clocks = <&gcc GCC_CAMSS_AXI_CLK>,
+				 <&gcc GCC_CAMSS_OPE_CLK>,
+				 <&gcc GCC_CAMSS_OPE_AHB_CLK>,
+				 <&gcc GCC_CAMSS_NRT_AXI_CLK>,
+				 <&gcc GCC_CAMSS_TOP_AHB_CLK>;
+			clock-names = "axi",
+				      "core",
+				      "iface",
+				      "nrt",
+				      "top";
+
+			interrupts = <GIC_SPI 209 IRQ_TYPE_EDGE_RISING>;
+
+			interconnects = <&bimc MASTER_APPSS_PROC RPM_ACTIVE_TAG
+					 &config_noc SLAVE_CAMERA_CFG RPM_ACTIVE_TAG>,
+					<&mmnrt_virt MASTER_CAMNOC_SF RPM_ALWAYS_TAG
+					 &bimc SLAVE_EBI1 RPM_ALWAYS_TAG>;
+			interconnect-names = "config",
+					     "data";
+
+			iommus = <&apps_smmu 0x820 0x0>,
+				 <&apps_smmu 0x840 0x0>;
+
+			operating-points-v2 = <&ope_opp_table>;
+			power-domains = <&gcc GCC_CAMSS_TOP_GDSC>,
+					<&rpmpd QCM2290_VDDCX>;
+			power-domain-names = "camss",
+					     "cx";
+
+			ope_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-19200000 {
+					opp-hz = /bits/ 64 <19200000>;
+					required-opps = <&rpmpd_opp_min_svs>;
+				};
+
+				opp-200000000 {
+					opp-hz = /bits/ 64 <200000000>;
+					required-opps = <&rpmpd_opp_svs>;
+				};
+
+				opp-266600000 {
+					opp-hz = /bits/ 64 <266600000>;
+					required-opps = <&rpmpd_opp_svs_plus>;
+				};
+
+				opp-465000000 {
+					opp-hz = /bits/ 64 <465000000>;
+					required-opps = <&rpmpd_opp_nom>;
+				};
+
+				opp-580000000 {
+					opp-hz = /bits/ 64 <580000000>;
+					required-opps = <&rpmpd_opp_turbo>;
+					turbo-mode;
+				};
+			};
+		};
+
 		mdss: display-subsystem@5e00000 {
 			compatible = "qcom,qcm2290-mdss";
 			reg = <0x0 0x05e00000 0x0 0x1000>;

-- 
2.53.0

