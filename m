Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035824;
	b=X9EZUYTOdYhpLjcAAVQvDfIymN3QwSM2vlSb3dg9Nu5F7iA5qfv1CrwUJh1Xiy1gnp3R
	 9q5N9TRhcN5IgPdLPACG5CyVOj250XWdDFrgAYjcuB88FxWC+bTgvJc/dmeFDfRLQ+BRS
	 CQzoLP0+BGtes0zhUyXOuW31rh5yQIRMt0erEu1asfld34HGJDQpDA2tjxjEKL4xIsa/h
	 rwnWYVQvmR9cRmtaAizktVYrDBNlwiOKnB6zkS6QPPW09nRXgE09H6nIQr0bo3TidqbUF
	 Nn67eh4wYlosT0gh/Yg30xk+wXU4Snlfqy2IQcTrMFJyBh/eByG3skqvRjvAFNc6/GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035824;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WV1LIWnVkjbBLLUEtBZX/lZjdaXlWqoHK5ypm6O96Co=;
	b=wEGs8SDtOimYQ092jhMbydON8YpUOYgCgUZSsau6nDK5Oym+DRmDGN/QjypMm+y3py/Q
	 JoFfg90YPtb2HKjXhlI2tKpgIVU/RJUaNi7d6GZlQdNedNmaUEZ86oklcM1zfSjunbuqr
	 cRJ8lIGaRfuyeNSf77QNzRJ5oUHnKNu2JEd3SCq94YSMTlS/EnCL2E86/TDSLk7aTp16K
	 Sf4zXgcNAOOHRAbPHHjO/TM9EN1S3JGjN/lnesY15KIk14OVi2jSDw2jLGW+L1aR368p4
	 BiHilaHKHOXFFGkwPfIoO2xeoh4sDldxzNtISEcnng46VzKyLnAhn5TNHjDsFq6cWWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IV7yXnfX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YbwUQ73T;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9351E606A682
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 10:50:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9351E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IV7yXnfX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YbwUQ73T
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9VK872004697
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 10:50:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=WV1LIWnVkjb
	BLLUEtBZX/lZjdaXlWqoHK5ypm6O96Co=; b=IV7yXnfXjZOvbWc87REDN+zJs+2
	FyWPoUUpPQNftBcyla+HUE7HTDiFyS+BbUNuJgrDp3/pJ01lfbo7arM5n6SE6+zK
	kbxJoftaZ9jiHi1zND0bhWsrBDFXquFWi9FPjuRMjp/ZW948iAixdwQvfPCw1Y8r
	T5tixnP8UgftaDREbOI1Q4LxmmLg3eSsiX0G+yFzxf7fBH0ZQMSKJeEdDJxlbGG6
	jBNWfl9y7Vd6ivtRuUM1GCFOejC4+eKcMDsmwF+oowF69sw7pMMk3dxEFP/w+BZD
	s5vTPBDl2iDb8y666pE4xV39vbDwvQBOxQZYoZ6XNhCsuTzGwhMOKybzyVQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477gxjn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 10:50:21 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94960131b4eso937264185a.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 02:50:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035821; x=1796640621; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WV1LIWnVkjbBLLUEtBZX/lZjdaXlWqoHK5ypm6O96Co=;
        b=YbwUQ73TPvB3Wqm5Qjiuk1Bk+Ny9D6+4R/eeT7x/uUMtdI0D9y75X0Sj6QVXYd6xms
         f585+P50P0Se2EhJcnrAmf2RhLTs/sceEim6Nk5+rxIGUWAJJm71VhPQALwdGx42NwrZ
         ZdCszCLGTMtNNt7ChsE2qs6KJB0xTG+FTYMpQwnCg5I3tpvk9DMTCcPHFJo4bFmlwDZ/
         BO0hYhIZfVE5xavJJHgKLmXowzTqHrrf6a2zekDHqQ93YePrfmdtZ6mjzmmaAIBwSuEm
         X+AqRiuGuo2yJCjOW6dTwTbP+DB+nH7IqNLrev25V5nWiY4m5U2MwQtdpZceYuaWpx95
         UQyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035821; x=1796640621;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WV1LIWnVkjbBLLUEtBZX/lZjdaXlWqoHK5ypm6O96Co=;
        b=LQ71GA2zg3Yc1u5GKGhRBCNMjLabBFplBTyBTO9Qsx7nsXI+5V6A/282AqXRUhIep/
         5uCShZRNX7vrgqXmVtgmhbhRzxGatk6u/c8tRa6sLhNfmR9EJNgoVipr/XiW/ts77aD4
         F0Bev2G6I00/lrqY2zcZLteJGqKgFNk2uoiFavbZX6NPWI24dKfhPepV+FDNqKaFjjwu
         sfjxRDrUj04zuFXYdt7C1dZGQJ31mrsOefaA1Lg9/a60Oqux35DgLc9zNxzENU5y96Vl
         7H6yIRqGtLALoH3TMdmi2XK1//KCMsvOYGLMGo6nx4H7TQXffXSaGrK1TfRkj0DYK7I8
         f6LA==
X-Forwarded-Encrypted: i=1; AL+hErHl0q35p0K3nVOFic4c0cXNT3ijME/FaW68d/FPcIsMymPzdio+b6Oucg8jW6ZiUnV9O5hrOw+xnGmA23P5@vger.kernel.org
X-Gm-Message-State: APuU4Z9+iDzbuJfCeypvxjleIrB/m4g0cb+J/EgqMWoitjWQwCDGFIK4
	brg/TpDp1DbjbpsnntWmd6WreR2NbcqmyD6MVOXSaInHYB3FTBkxeQU8kRu1JTZKbjcRIgmpZv/
	imEb2syCoEDOlhmmsusUFm9uy3k7Fqn+6m8JBZt2PXGASIOUNo2iodyUaEIGuSmk5oE5F
X-Gm-Gg: AZFdTZdtRflET6elIpWjGoQLmZ26Nvr9RHKdEjNLjd2btAN4EzyzcsthY6XBpd37ces
	taxEzqMezf4uChl3Mf5TaBWuYPkYLge3dnja/bVA/y/1OMZLvYcqYvBk5eWHrwtTwkrksM/bR3J
	CuCuMJPVr78ARowIwvSdspjnumLKEAPhQ8Z18ViCO2cAj11IGGPrZeAH83pMPnGZ4s7NVBkYc+3
	adcPqxl1jznzFmAltUQRAc8bDWrHHaycMP0SdjMSg8QtzHls7yDSdCfeu5aixRD0D3l0BynC+pZ
	TVOgzwoKUF7FB9DwTQireStlaX9Utzj0BoU4EAly9p1fHpSuYk0OVlqUqgGjFZN0kDJENeBWUv0
	2YJ7RWvu8U+a28swG7U+251FO1UD8y6siZic76d+UuFvE8TebkJVbCQfavBcJsajJ/wLxdCOS6w
	==
X-Received: by 2002:a05:620a:2b99:b0:93f:dea:3b7e with SMTP id af79cd13be357-949ba9b7e59mr5623979585a.24.1796035821004;
        Mon, 30 Nov 2026 02:50:21 -0800 (PST)
X-Received: by 2002:a05:620a:2b99:b0:93f:dea:3b7e with SMTP id af79cd13be357-949ba9b7e59mr5623976785a.24.1796035820570;
        Mon, 30 Nov 2026 02:50:20 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm845401435e9.1.2026.11.30.02.50.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:50:19 -0800 (PST)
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
Subject: [PATCH 10/10] arm64: dts: qcom: sa8775p: add the Titan camera NoC node
Date: Mon, 30 Nov 2026 12:49:55 +0200
Message-Id: <20261130104955.1288089-11-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
References: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: UYjwUomWYRTrJ1U0lS1xY1at23fAJX6Z
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX5qm5qA47q43C
 78RdJouBAi+KiEA7BaOVH5x7fCllidbsj4iqAcgi6kpDlX5VAmuTolMEVjfzHUmlVmjbKWLa9EA
 ZQt+ktr1p1GUzH+YO3r2h+S+dSBVopU=
X-Proofpoint-GUID: UYjwUomWYRTrJ1U0lS1xY1at23fAJX6Z
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d54ed cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=GqJqK0DqGAcY9q4-nOMA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX5fwdusq/+qTT
 Gv8rKz7Pvhy+YDCi5Y7U0X9Bb5z0x+bK6bFCTxACpzCICW3iTFdpsFPVTWHHFhIPKvrerau6Jn7
 0sEo5QPsygI15ZdhIf8JbluJphnkA1+wiuk7qGexSjGV+gvh5WVNm4/bfx1Mk+SEow4DsS10YwK
 ipIS1gYCB7evpnxUOear4MhzrEkSfaNvsNX8HTjyXxcbDX2PvlmrvKNhP0t6OD2SyCQCBS7xNvn
 k+qJ7lvfComAJm4rLxYFm+eSH7e1CE9HAXunupEd8fNE4XYbzoP8+O7gfwoNp5kXQlWNTg8hHa+
 2m40xLrkVWEwEKwj+EATN0Gdxs0QNo9/qjt4bYSGfguhqwGhbDx4hvkra8CUcs/4Q3YPbaVFiJn
 DYZ0nOz/XBK65JqJSE5zxr6UQ/gpXLsWkiOU8nB9KzixohKNu2WV/YMEwpMGzKftqrew2Q8s051
 vOWXMRhMzs0EdlKIaZg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042

Add the Titan camera NoC node. It registers the camera NoC
interconnect provider, so the camera clients can vote bandwidth on
their camera NoC ports and on the camera AHB node.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi |  6 +++
 arch/arm64/boot/dts/qcom/lemans.dtsi        | 58 +++++++++++++++++++++
 2 files changed, 64 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi b/arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi
index 91c97a55f278..ad7463a701ba 100644
--- a/arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi
@@ -3,6 +3,11 @@
  * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
  */
 
+#include <dt-bindings/clock/qcom,sa8775p-camcc.h>
+#include <dt-bindings/clock/qcom,sa8775p-gcc.h>
+#include <dt-bindings/interconnect/qcom,sa8775p-rpmh.h>
+#include <dt-bindings/power/qcom-rpmpd.h>
+
 #include "lemans.dtsi"
 
 /delete-node/ &xbl_boot_mem;
@@ -21,6 +26,7 @@
 /delete-node/ &pil_video_mem;
 /delete-node/ &scmi_mem;
 /delete-node/ &firmware_reserved_mem;
+/delete-node/ &camnoc;
 
 / {
 	clocks {
diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/qcom/lemans.dtsi
index e298747c06bc..18148e1582e3 100644
--- a/arch/arm64/boot/dts/qcom/lemans.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
@@ -3348,6 +3348,64 @@ cci3_i2c1: i2c-bus@1 {
 			};
 		};
 
+		camnoc: interconnect@ac1a000 {
+			compatible = "qcom,sa8775p-cam-icc";
+			reg = <0x0 0x0ac1a000 0x0 0x9400>;
+
+			interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&gcc GCC_CAMERA_AHB_CLK>,
+				 <&gcc GCC_CAMERA_HF_AXI_CLK>,
+				 <&gcc GCC_CAMERA_SF_AXI_CLK>,
+				 <&camcc CAM_CC_SLOW_AHB_CLK_SRC>,
+				 <&camcc CAM_CC_CPAS_AHB_CLK>,
+				 <&camcc CAM_CC_CORE_AHB_CLK>,
+				 <&camcc CAM_CC_FAST_AHB_CLK_SRC>,
+				 <&camcc CAM_CC_CPAS_FAST_AHB_CLK>,
+				 <&camcc CAM_CC_CAMNOC_AXI_CLK>,
+				 <&camcc CAM_CC_CAMNOC_AXI_CLK_SRC>;
+			clock-names = "iface",
+				      "gcc_axi_hf",
+				      "gcc_axi_sf",
+				      "slow_ahb_src",
+				      "cpas_ahb",
+				      "core_ahb",
+				      "fast_ahb_src",
+				      "cpas_fast_ahb",
+				      "camnoc_axi",
+				      "camnoc_axi_src";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>,
+					<&rpmhpd SA8775P_MMCX>,
+					<&rpmhpd SA8775P_MXC>;
+			power-domain-names = "top", "mmcx", "mxc";
+
+			operating-points-v2 = <&camnoc_opp_table>;
+
+			interconnects = <&gem_noc MASTER_APPSS_PROC 0
+					 &config_noc SLAVE_CAMERA_CFG 0>,
+					<&mmss_noc MASTER_CAMNOC_HF 0 &mc_virt SLAVE_EBI1 0>;
+			interconnect-names = "cfg", "hf";
+
+			#interconnect-cells = <2>;
+
+			camnoc_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-300000000 {
+					opp-hz = /bits/ 64 <300000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>,
+							<&rpmhpd_opp_svs_l1>;
+				};
+
+				opp-400000000 {
+					opp-hz = /bits/ 64 <400000000>;
+					required-opps = <&rpmhpd_opp_nom>,
+							<&rpmhpd_opp_nom>;
+				};
+			};
+		};
+
 		camss: isp@ac78000 {
 			compatible = "qcom,sa8775p-camss";
 
-- 
2.25.1

