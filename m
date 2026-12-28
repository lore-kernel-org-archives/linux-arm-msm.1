Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482035;
	b=ACZxVydFUu83jpsJI7z0qpL07gCvKWdkibXXPsd14xiFglBxasb4nqAlXnDQ5k+nNHEA
	 ev3et9AKVmk1P6PM80PFSE9ZABeRxKF1dHmh+i8kLwAz3QP4us99YdTVffSdguzUtlB+u
	 YLJTn+spd7sW7vW8NGhLZKlX4i1e0XO1aZRimibP/lLbCSRPQ9aQbHKEqyZ1mgBnNQMPo
	 ONfCP5A440Jawq4INUNHkQ5AeUd0TtXCVJuH2gLFS9NiqZU6JysqT/A0zGyyuxcMeHKMo
	 MbjXcO8Lywg1Elulm62gNMu1QvGTGnQr5oYXK1e9nQOaQvpvNC7nCXFmQLwpQLRH3ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482035;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bWDSGyRQvh8zzs1sEUWtYXLN2I25wosfLsbZv46PdNc=;
	b=GIZuHELaIdVP5X/ZrIjwUNAkNbs8i4TAUvw5G2uEUHAr2sMatrHmE3URrqThqtR3C8ZB
	 NQEBmtLbcRvjs/8+Hzj6yRMejWHPT5GI2vdEMJ4IpZH55rF++C4ofILgSxgWGAVm65A5C
	 OHgEI8jbj+3dQLbR10iAqVwpY5eGrNEZP9gIiy9LP8PP8Q4pu4PKg+gOtFBToaDRKbF/t
	 HyFQnxgGhCO1vuRfy0XsBRJ2iCekWNzWvZd1lnCzvPZJS71W5oZndHJMkreD89Wy353px
	 vjVwK/KsK2OpkD+1GfdkOFhglQq3Kp/Af+rG+EdypmJ8NxU3v3WWKpveVb+YXIYv2yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ba8knErv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iYfA4p6e;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CC68606A335
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 18:20:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CC68606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ba8knErv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iYfA4p6e
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSFkros096092
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 18:20:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=bWDSGyRQvh8zzs1sEUWtYX
	LN2I25wosfLsbZv46PdNc=; b=ba8knErvIistXPL4x9uDV1B/HxNVwjB6qs9GAr
	rL1qNoad8pUT6MLo/1Moy3wm3oaLmDVcW2QkQj12OLx3JLV/f6amcGT0rAD3kIkF
	k8Hf3PunK8MKwq3iAtQxuC29lPYciT7SN61Rmfafw+jQH+U5NvXauDiRsdMqrvtG
	8Q+069oz/GSqlf86yiV7DuLZwQV6YbsaobD/RiJN0mkTUo5GscDrwgq6ObYMbZb4
	iRMbBE2IXW1yQe8yw9PRLv7ieI6XqvjTdFtrWezwcJC4UvFWNfsMcoXK/g4Yk6A+
	Bl1olb7yO9ozBdq79n50cUA7XQV/vW9UjP2ny1oyk2jaC6hg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4hrp9gf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 18:20:33 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f79999c4dfso8433435ad.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 10:20:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798482033; x=1799086833; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bWDSGyRQvh8zzs1sEUWtYXLN2I25wosfLsbZv46PdNc=;
        b=iYfA4p6ejlgSdQlQAfK9ZIwg3ppw1Gxst+3djaZtSq7Ezil00p43oVHJpv9BoVPB1j
         KyjH8fnPkhCsoP5oaxQPWVf0vMPok1g1UfxZcFShp8gwQgFRR1ty+21zO8Ixghhrg4D3
         faRWvOb7WBGFUgIKQF0HT2mM068RkIO3niX602wLjCHPa6YlZ9xwPn6HyiYO0PDJi7m0
         +qrmb++rr9fXBdAx7BJdMFrDBslbYBcrAv1Vl4AQV7H7iMOP1/yYh0N9qSzt8TA+gvdr
         KFS9af5u70bE5xLUN90DIzXMm8lgh8ZNF4ccy+QpG6SLeYkDEFctshG5dsNm9Ame+dql
         t7Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798482033; x=1799086833;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=bWDSGyRQvh8zzs1sEUWtYXLN2I25wosfLsbZv46PdNc=;
        b=Nu/aOymRzr3ducYGqoR3yrOzGqdnkpy2pbY5H0AmwWXI51ffhuA9+QJax1aQniguP1
         LMkaIW/DdFm9Cn/9StXCWBQjoUuAsetm9pGw4NzcPX9rdmVCX3rzaim+XzVV58sVImX6
         BytnuB155CIfsr+dxxdVqzy7m8rs9y0l8nejDJ2ArJHKb6OsgC9U/nqpcoiLYXgBBpi9
         9W3HjRXk5KTaAoHFqDD49FWsTk51et35dDLYMI29gqtB8zeJmAC9tM74fd/kUF+BsRzh
         uGkmTeIO5tePKfrPLDszssofEpigPXst+q58yn7/evsEXI000tm8F0YMEn35w8CHMuZI
         3cvw==
X-Gm-Message-State: AB4q+uGCRL26jjAqbqyKFuqwM3NT62lYmMtFKZzFtkY16D6PkGMiErrl
	4BKtFiUsS7BkQbVZClJHH0g3NS2ADrPig1ZiH2Ybyz5ooNxq2Q110HYkGwuNQo/JWbaBvugofs6
	wmAZwKS2BnxAkd3t1BrKpiT8y1whf1LfUViLvFFUpyEv3ZCLj0Ww0mzfeLkBymlsnJg8K
X-Gm-Gg: AZFdTZc0qGzoHLJ05BsPntEwzzmlUsLQAP4Wj3ySJo9umyFoWoKmOZJ8Pnmw6aS1kuP
	WTdbWFRwXhKxR3uD9Sv+ltY5zgxsUcQX6zvdZegt7KGKYXceMMtDD2ZdSp1n/rZtdasAzC4f+Sg
	V09Zti+BWvtghjmWQxJxlQk7SEXaKXmWEfC9FSNWb5cgcM3FkbBLsi+19gEsPf3PWlGWjSOYVZX
	c2RPc1+UW6ubzLjG9dIvXSffrG2Q1FmlvKvRNDNKSRiU6LGzpRoveVa/EI1tHTAie8qlbcORfKL
	Km40vj8rTXvnXfuIgFE/fLhP6J/1PzBO55diOOtpapZOxyTkH6jZOLRSfu/ibBJdcKkvwxwa4HR
	bnLXShYibK+mbTsuFXEctrb9a4ewImQDrxoJDMVA9NimneAOr5Y+WX2Vwj6YNAzRvJCZe2w9YbB
	q2/59ysRNpT/+KX3udO0BecysdX+rnJ0l+o0/9Qq0ZyU0UyIAXEtYBgqGoHcBgBjsBrSznhVElP
	LszhBhXBN87XmjFNZDA/PxiL2iTVew3dErp/KM=
X-Received: by 2002:a17:902:e811:b0:2ef:ee1a:1383 with SMTP id d9443c01a7336-2f7722fc662mr281481195ad.3.1798482032926;
        Mon, 28 Dec 2026 10:20:32 -0800 (PST)
X-Received: by 2002:a17:902:e811:b0:2ef:ee1a:1383 with SMTP id d9443c01a7336-2f7722fc662mr281480885ad.3.1798482032378;
        Mon, 28 Dec 2026 10:20:32 -0800 (PST)
Received: from hu-vishsain-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm188610165ad.2.2026.12.28.10.20.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 10:20:31 -0800 (PST)
From: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 23:50:23 +0530
Subject: [PATCH v3] arm64: dts: qcom: eliza-evk: Enable DisplayPort over
 USB Type-C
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
Message-Id: <20261228-eliza_evk_display-v3-1-a9aa66ef2eb3@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAGaoMmsC/33NwQ6CMAyA4VchOzvCCgz05HsYQxpWZBEYbrqIh
 Hd3cPJAvDT5m/TrzBxZTY6doplZ8tppM4RIDxGrWxxuxLUKzSABKQTknDr9wYr8vVLajR1OXEC
 ZY6MSCRmxcDdaavR7My/X0K12T2On7YUX6/af5gUXvCgxl6o5FgjybJyLHy/satP3cRhsRT38Q
 sUeBDzhlAGkMs0Qod6BlmX5AokkziUCAQAA
X-Change-ID: 20261125-eliza_evk_display-1285afd0624e
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        venkata.valluru@oss.qualcomm.com,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Vishnu Saini <vishnu.saini@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798482028; l=3844;
 i=vishnu.saini@oss.qualcomm.com; s=20251113; h=from:subject:message-id;
 bh=SYrlP3zFKmnewOVnhEKiU3IkxkXoyugevepZ5DLfEck=;
 b=jvxpal5xnWzF4mUcEyj8rabVzJpluIo6u8JNcqHY2L6hLrbSJbPnGsKfm1s05iP9LXY9OPa/A
 1lANZrvYBVzCLfKtTKfNv8YzK8GDRJWUI6TqlvgQhww95sGxhU/ddOU
X-Developer-Key: i=vishnu.saini@oss.qualcomm.com; a=ed25519;
 pk=8hlXlF8j/3GeOaDK3w2LYhkv9FanCQru0c7kRH/It7k=
X-Authority-Analysis: v=2.4 cv=OfoNnRTY c=1 sm=1 tr=0 ts=6b32a871 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=AIj_pAh4h62sHa6oVukA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: ctp54BgHpO8AOnO3IZbKmSP_dWXW3JQJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA3MiBTYWx0ZWRfX2+mG/5mDytD1
 TVfn3GDi0HvMkRwclnhcm7qMuqRXlwcu+XFevkGiYvVi/boAy5oV1Tnl+CQ2/JeNTFbnwWoYLBv
 Kd9xhZzSnyvVLyReSbzctEyz/TEM0oU=
X-Proofpoint-ORIG-GUID: ctp54BgHpO8AOnO3IZbKmSP_dWXW3JQJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA3MiBTYWx0ZWRfXy1xb32dbKzKe
 SbWy0LrqqeIx4KWkWJ1GZgQUoJp30NP3phz1Uj7bEBrRrPqmvPwIpcTVNJBlTLPk4sWL/4SCvDQ
 JqdhJjMn0nscvQgBPVSbHKNDuwDjSnY82QLaO04431h25afiO30XmGQ5WoF4zX9uZMo8WBTErVx
 yU6jKhuFsM7yCWcydIXAQ8+t09ugOaCzKW7lO3tysksLhZvamcmBfAYNy++PNma6dUJaOU1TFoN
 taDHCuxjh82c+PihlWsDFuYyG/HaO6GmnXW/2FVh2UNXmoSTHg7uCvb94D0yi63tNjKLgFBB/KU
 Umz46oDQ/kGisjNEfww1yLNsomyZPIsT+D8KKmVMF4O2DfjYVc38zmANLrBZZh2pojTarIx7737
 GlEJtpOmn88o518MArYSEKh4GcLxs/xBI2Wra6PI7NQ4loO58VoMuHoXSVNUgAl0TjPYmRzwTZ1
 nnqX/Kzj1T2pIDYTVEw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 impostorscore=0 spamscore=0 adultscore=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280072

The EVK routes DP0 to a USB Type-C connector driven by pmic_glink.
Enable MDSS and DP0, and describe the SBU path needed for DP alt mode.

An onsemi FSUSB43L10X on the EVK board routes the DP AUX pair to the
connector. Model it as a gpio-sbu-mux, with enable on TLMM 177, select
on TLMM 178, and L17B as its supply.

Wire the pmic_glink SBU port to the mux and mark it as both a mode and
orientation switch, so AUX follows the cable orientation.

Tested with a DP sink on the Type-C port in both cable orientations.

Signed-off-by: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
---
Qualcomm Eliza EVK routes DisplayPort 0 to its USB Type-C connector
through pmic_glink. The board also uses an onsemi FSUSB43L10X
GPIO-controlled SBU mux to route the DP AUX pair according to the cable
orientation.

Enable MDSS and DP0 on Qualcomm Eliza EVK and describe the SBU mux path
needed for DisplayPort alt mode.

The SBU mux node uses a vcc-supply, which depends on the optional vcc
regulator support added to the gpio-sbu-mux driver. That driver patch is
sent separately to the USB tree:

  https://lore.kernel.org/all/20261228-gpio_sbu_vcc-v3-1-cbc0fb2e6199@oss.qualcomm.com/

Tested with a DisplayPort sink on the Type-C port in both cable
orientations.
---
Changes in v3:
- Keep label references sorted in eliza-evk.dtsi: move &mdss and
  &mdss_dp0 to their alphabetical position (Konrad).
- Split the series: drop the gpio-sbu-mux driver patch, which is sent
  separately to the USB tree (Krzysztof). This series is DT-only now.
  USB patch: https://lore.kernel.org/all/20261228-gpio_sbu_vcc-v3-1-cbc0fb2e6199@oss.qualcomm.com/
- Link to v2: https://lore.kernel.org/r/20261127-eliza_evk_display-v2-0-e4223634aa2c@oss.qualcomm.com

Changes in v2:
- Add gpio-sbu-mux support for an optional vcc regulator.
- Make it a 2 patch series: driver vcc support and Eliza EVK DT
  enablement for DP over Type-C.
- Link to v1: https://lore.kernel.org/r/20261125-eliza_evk_display-v1-1-78a56df97a26@oss.qualcomm.com
---
 arch/arm64/boot/dts/qcom/eliza-evk.dtsi | 49 +++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/eliza-evk.dtsi b/arch/arm64/boot/dts/qcom/eliza-evk.dtsi
index 02e58a4bc91d..7b0a003df98d 100644
--- a/arch/arm64/boot/dts/qcom/eliza-evk.dtsi
+++ b/arch/arm64/boot/dts/qcom/eliza-evk.dtsi
@@ -61,6 +61,35 @@ pmic_glink_ss_in: endpoint {
 						remote-endpoint = <&usb_dp_qmpphy_out>;
 					};
 				};
+
+				port@2 {
+					reg = <2>;
+
+					pmic_glink_sbu: endpoint {
+						remote-endpoint = <&sbu_mux_in>;
+					};
+				};
+			};
+		};
+	};
+
+	sbu_mux: sbu-mux {
+		compatible = "onnn,fsusb43l10x", "gpio-sbu-mux";
+
+		enable-gpios = <&tlmm 177 GPIO_ACTIVE_LOW>;
+		select-gpios = <&tlmm 178 GPIO_ACTIVE_HIGH>;
+
+		vcc-supply = <&vreg_l17b>;
+
+		pinctrl-0 = <&sbu_mux_en_state>, <&sbu_mux_sel_state>;
+		pinctrl-names = "default";
+
+		mode-switch;
+		orientation-switch;
+
+		port {
+			sbu_mux_in: endpoint {
+				remote-endpoint = <&pmic_glink_sbu>;
 			};
 		};
 	};
@@ -218,6 +247,14 @@ &lpass_vamacro {
 	qcom,dmic-sample-rate = <4800000>;
 };
 
+&mdss {
+	status = "okay";
+};
+
+&mdss_dp0 {
+	status = "okay";
+};
+
 &pcie0 {
 	status = "okay";
 };
@@ -491,4 +528,16 @@ m2_w_disable1: m2-w-disable1-state {
 		drive-strength = <2>;
 		bias-pull-up;
 	};
+
+	sbu_mux_en_state: sbu-mux-en-state {
+		pins = "gpio177";
+		function = "gpio";
+		bias-disable;
+	};
+
+	sbu_mux_sel_state: sbu-mux-sel-state {
+		pins = "gpio178";
+		function = "gpio";
+		bias-disable;
+	};
 };

---
base-commit: 3191063649dbf7c0d0b768e1f3655e4c5fc6edb5
change-id: 20261125-eliza_evk_display-1285afd0624e

Best regards,
-- 
Vishnu Saini <vishnu.saini@oss.qualcomm.com>

