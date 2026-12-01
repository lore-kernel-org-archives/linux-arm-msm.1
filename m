Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796105789;
	b=D3MzyTbcqh4UCaa/7ffw1v3wqpupqlEsc60KJ0UQnVnJfuQKO+8lrMwJ1oHkq9txPHVx
	 +tMzBtUMzNpr8dVCpXcL7HrzJNvbV8q+XlMaQc50gNtd3cRSF+O6++j4cP2nCBAiuV0Jo
	 hKTxU82Ntg7YGOsQtAOdJnOL2IqpQcYjBKW+Fgz8iJdI+IJ2BEvcF4xWjg8cTsx0ESedO
	 eVpbUM0wv4eJ0YCEKLBwQY3g4G7ovh6Ui2uL6/ljcGOTNdWZ6amBuV8YdRsyHykOTKwzR
	 BnZEyXW66IFZIsyHklrfo7tM/tAoWJlVIwFrHeYLuY7BaTCek8YVFCK5f/JbLhiuVmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796105789;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ytCthgNRHolnR9ea60x252A5fsGGRabU2Oqrxdl99qg=;
	b=txm+c1ZPzC2n1Ag52tMYiG+ySL+BrzbOD2byCOc7OxHiLer59AKRByOM5d4v/DMlxOq7
	 Voqb2GIBNzqnzCk/Atf6l5BegsscrEqnR4xnrHwNB7DnSvqAfLhCB/Hg410FfnDzqd6Q/
	 veAYIgkYgoOxgS9ZSl+ju4IEPHFzoCKhd5UeRw0tFAwylkWPKG5d9DLdvxovHe95l80DW
	 ZgcKI5uyyADLbuLFNlLFUwGv9/dxI2KoqKY2BK2qYS+s6QFYxd5h+nlDfQsDUDRN7hIOZ
	 0s7jkevaeAbiPCK8ZBnGIHatjQRi0nGT6/fCzdE7AKyKWdEKTsUoQE7C8nq3GTRmpkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="EpB/9QLq";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X4DaAMbD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC429606A320
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 06:16:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC429606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EpB/9QLq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X4DaAMbD
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B157KnC3936030
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 06:16:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ytCthgNRHolnR9ea60x252A5fsGGRabU2Oqrxdl99qg=; b=EpB/9QLq9ZAyctu9
	QkImAb2V8vu6NZ7OcqBiMoWcL+L7NeCE/jKpAQCOmu7ELWorZv1tcdGOvwx0uxy/
	phiwYfYzl6l9FCovmhNW4wF4eqNPvU93lgd6pLkJ6gzJXruds1vaqSp1P/BpUBxr
	I7TQT0ZWOs3jewIVbwwpwAAlQ0Dzr2rRofw4cu9DAqH/0tiOjhqgzXeak5GmwbNJ
	hSF0JWDTEtR9+bU8S263Ll2i+fM4mMj5R5iUHXbJK0A5YPIFIVpa3eAaiJanfxBJ
	zDXP9vTySIGrpEWgovwl+fxY3Mg1PwqV7aq+HICLBBEaewhKfPLOJ4ih01vtoeOJ
	DzEsfg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth07hk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 06:16:27 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so3826545a91.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 22:16:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796105787; x=1796710587; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ytCthgNRHolnR9ea60x252A5fsGGRabU2Oqrxdl99qg=;
        b=X4DaAMbD32F3+PCZQ8QBU0S1eTkpPKDoc3a7AUgvJBhxAOUxwLatK8goquF5b233Oc
         OxruPlSjHTAC0UNWcL65X0aWerjmpSkVtbyHOd7yuzTbAjUVl3NI/GOgzMRAM1qInYBe
         xBvjn8zTsGDqwS9raqUw+pm3aRnCefcfh4SDaJoX2CVQh4NSBS0knufCheB+H56St29y
         5fqivV50+nVsnVvSIh4BV2W1bJGymKRuxHUL9DbM83tHEqddOtk9FAUQ6omlv65grAOl
         bH3OCQGRVjJjXjnXY0OrgCqysz6hpjknJVj3D3eqhJa+i09SYJ26SrDtP3lOso5XA7P6
         GiLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796105787; x=1796710587;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ytCthgNRHolnR9ea60x252A5fsGGRabU2Oqrxdl99qg=;
        b=cBw4iXg0+AUSPrZvh1dkd/BmsrJP1jNVOaOtKRhBTk6nqgkcgjbhQz44ts6UAV8Wfm
         e8m5EjWOEQqBURabrUCG78kIVyMlKfIXs0zzmUla+yeZA0VlMbyjTEWQAfm4BZBZ7Bmr
         Jtqe4vlwmIaP12R9aWbx6by8tug43apSdbpKf91iBvi5GStlGzqz/hpOrmsmYlxua9CL
         3VowdNhhpUBUI0GgEgwJzYaOx7jU90+4y8xd0b1Es0GLvSRkT68MhBj8bsNTijfBgg5L
         NEjU0xycFaVSjH78IDH/oZUgY8L2Imkfhk9qCP34ttjOOim2MMsks0dMLcDbjt0BNLgZ
         /UbA==
X-Gm-Message-State: APuU4Z9bhfyyK4P7vSLepM5SThpZHyRPU+KqBnQVTYoYAwMHLntVf1Ko
	NrXR6mMowbOGVmsTPxt7gcHEcrKoQysg7sqBpRhMGrUlS7z2mQdzPVo45GhX1OB0yHU/XKqHMqs
	URhVr2mUSQVJPWH2F4vXhA7a+yVsbWvXCMnN+u24fP+ovAlFfHbTEFo/Qjiywr0KlayWM
X-Gm-Gg: AZFdTZeZy1ImIrBmQR5OyOfDHdS6Z2v0rTzBLmBQAerg0Y+ejEFijkQUF5Q7LReyj0C
	kLzlhzEyMBosfkEU0Yzg/qIY2uIQMzwb3bMdn2+iaO22SRsxIIpK0l6gO5FXbTumw7yYcXYAlYr
	QA7DxH7yDrT/XuhTEgdO6kUCqbEV54XXwANKPtR/kEwrcMeuh8OViN1imeGFB6mhHREQW/U3597
	1hDFVWFX/rsoxpm9WkkaJE3IJwsBg5nqReBofSmV/95NRK6urJhupXz9vdCOQSCrkmA9VwQAso1
	ELpC+ykG+tdJnlbHTExDx0vvfPTbate6m9RxIqaJKnDIljsONbiL69bNe4i1ZhP5IrETHWg+J1b
	2ghcCfKU0lH/zeWd4OB+PNJA6dTil7g6g49F7zLh/Ah8+yTq6pVR7uz9tz5pTduiSoIqs3G7XCc
	3tjPebcRSCbESkpJrW9TEh4uTN1SuzDnyIjPH0WKr+Zw==
X-Received: by 2002:a17:90b:52:b0:3b4:f457:9e5d with SMTP id 98e67ed59e1d1-3b4f457a24amr22796387a91.9.1796105787279;
        Mon, 30 Nov 2026 22:16:27 -0800 (PST)
X-Received: by 2002:a17:90b:52:b0:3b4:f457:9e5d with SMTP id 98e67ed59e1d1-3b4f457a24amr22796369a91.9.1796105786872;
        Mon, 30 Nov 2026 22:16:26 -0800 (PST)
Received: from yijiyang-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41abb2076sm56886662a91.2.2026.11.30.22.16.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:16:26 -0800 (PST)
From: Yijie Yang <yijie.yang@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 14:04:50 +0800
Subject: [PATCH v3 2/2] arm64: dts: qcom: maili-mtp: Add WCN7850 Bluetooth
 support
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
Message-Id: <20261201-wlan-bt-v3-2-c09de113daa1@oss.qualcomm.com>
References: <20261201-wlan-bt-v3-0-c09de113daa1@oss.qualcomm.com>
In-Reply-To: <20261201-wlan-bt-v3-0-c09de113daa1@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Yijie Yang <yijie.yang@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796105776; l=2067;
 i=yijie.yang@oss.qualcomm.com; s=20240408; h=from:subject:message-id;
 bh=yU5kD6UM9LK31t35dJSwQKEbUK95XHGkVIplWugS+Ug=;
 b=269IQpSJ1JI+GcYnXKi5Y2qxWDGcJLFSOKWH6mlCwfyx/7r2qSr3rqJ6e/3+f9YSu5NiCLySt
 XXAjDuFpKd/CcK8lLZlMl1HIUURGvJiMbrvkPYUkK/mpfEpt8Z88MRw
X-Developer-Key: i=yijie.yang@oss.qualcomm.com; a=ed25519;
 pk=XvMv0rxjrXLYFdBXoFjTdOdAwDT5SPbQ5uAKGESDihk=
X-Proofpoint-ORIG-GUID: E2Hc_TVnwVgBTufjtkVOfQ5PhtZDaQJb
X-Proofpoint-GUID: E2Hc_TVnwVgBTufjtkVOfQ5PhtZDaQJb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNCBTYWx0ZWRfX8UgQ3Srf/IWg
 SCEgljkn3fbDBt0iXShq/s0uk322imKhS17q5Mzu1i5oncF58tDKVHXGcP5RIqMpaQi3HOcpPOa
 cZ4Y6wSjdCOuHg/NsRp8T88cxnfifv0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNCBTYWx0ZWRfX57fWeyrgKtBL
 GT+FVwfRwENwYOkym/EqKpXBQ3SGRN/0GS673jgIBFhgiVH8dLVfyDMRsnf1jbLCNyWz2MKOQZe
 66tdxi4Gc0VCMclBNDcI3z8h4yuFMZo0pTjwm8zEAcA4R0peMpwXhpUOqF4V/QRQBv5IQRGOtjv
 ocMTORK5eyNbGzElzIZFVsXvHDEOsfKeV7B1Upnc+GX8Qx/qXUX8wl9LlPchieq5AV2pue6wo4M
 sdo5Y7ekXjGLwBtIuvPUMai8WXLvE4zwfvYQHJ4ZHF6yLGV8pdYaCGiDtxq7pBH/Yf2u78an/gV
 mRZKtPBgGN6Nujm1qMZz1ZkcAm/Y7zwdcPAMky8KD8UKV4mgdIjh84ghM7QXPHkfP1VbDVXwror
 7itwgctp+Bn4credyXajp22d5nM/AsgPgaomp0Sl3IRhcMr2uoVTZLUAiaAc4JrBOeCJIzNwOo4
 x2hF8R6s6QucRaKzZCw==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0e663b cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=R0MM0Ny8nPPmWmS7J_kA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010024

Enable WCN785x Bluetooth on Maili MTP board.

Signed-off-by: Yijie Yang <yijie.yang@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/maili-mtp.dts | 34 +++++++++++++++++++++++++++++++++-
 1 file changed, 33 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/maili-mtp.dts b/arch/arm64/boot/dts/qcom/maili-mtp.dts
index 7d60d7c61f52..686aa89066de 100644
--- a/arch/arm64/boot/dts/qcom/maili-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/maili-mtp.dts
@@ -146,9 +146,10 @@ sdcard_vdd_3p0: sdcard-vdd-3p0 {
 	wcn7850-pmu {
 		compatible = "qcom,wcn7850-pmu";
 
-		pinctrl-0 = <&wlan_en>, <&sw_ctrl_default>;
+		pinctrl-0 = <&bt_default>, <&wlan_en>, <&sw_ctrl_default>;
 		pinctrl-names = "default";
 
+		bt-enable-gpios = <&pmh0104_c_e0_gpios 6 GPIO_ACTIVE_HIGH>;
 		wlan-enable-gpios = <&pmh0104_c_e0_gpios 7 GPIO_ACTIVE_HIGH>;
 
 		vdd-supply = <&vreg_s1j_0p8>;
@@ -178,6 +179,10 @@ vreg_pmu_wlmx_0p85: ldo3 {
 				regulator-name = "vreg_pmu_wlmx_0p85";
 			};
 
+			vreg_pmu_btcmx_0p85: ldo4 {
+				regulator-name = "vreg_pmu_btcmx_0p85";
+			};
+
 			vreg_pmu_rfa_0p8: ldo5 {
 				regulator-name = "vreg_pmu_rfa_0p8";
 			};
@@ -872,6 +877,15 @@ led-1 {
 };
 
 &pmh0104_c_e0_gpios {
+	bt_default: bt-default-state {
+		pins = "gpio6";
+		function = "normal";
+		input-disable;
+		output-enable;
+		bias-disable;
+		power-source = <1>;
+	};
+
 	sd_card_eldo_en: sd-card-eldo-en-state {
 		pins = "gpio5";
 		function = "normal";
@@ -999,6 +1013,24 @@ &uart7 {
 	status = "okay";
 };
 
+&uart18 {
+	status = "okay";
+
+	bluetooth {
+		compatible = "qcom,wcn7850-bt";
+
+		vddrfacmn-supply = <&vreg_pmu_rfa_cmn>;
+		vddaon-supply = <&vreg_pmu_aon_0p59>;
+		vddwlcx-supply = <&vreg_pmu_wlcx_0p8>;
+		vddwlmx-supply = <&vreg_pmu_wlmx_0p85>;
+		vddrfa0p8-supply = <&vreg_pmu_rfa_0p8>;
+		vddrfa1p2-supply = <&vreg_pmu_rfa_1p2>;
+		vddrfa1p8-supply = <&vreg_pmu_rfa_1p8>;
+
+		max-speed = <3200000>;
+	};
+};
+
 &ufs_mem_hc {
 	reset-gpios = <&tlmm 226 GPIO_ACTIVE_LOW>;
 

-- 
2.34.1

