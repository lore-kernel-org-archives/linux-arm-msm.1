Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370843;
	b=z5FxrUfXAHi4pot7sJQzCqj101UsyFfZKiHLE550xdSewSZ8LeyBu/VS+d+C+nIZJzT8
	 Isximf8T+oOo2OFA58iXhQdKktYMBDi4DLQfsOxfm2LgB6QSVHaCkU/GfxM6QRIdcDx2K
	 IIF2wU+YH828TNpWYpxW/pT1OsSr9vafrSviA05R+mseZip0tKHi2iAJVwixEIL399OrT
	 01tHeJpO/DYfzETLvDAR+qNmsjbBPolxwKLt3eDkznlrSGAzFtVRhFAFlBvZuAh/He1IO
	 UpI4BAZN+8AuermFWJTX+p19fua3n/Ag9gav8Rpg4e9EH9ZFNTXVjgfq28J/smZvR8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370843;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Nqk1AK56p7WyvSp3guswzCwGFAIGdiseRsn0GuJ3gng=;
	b=gIdW5NpUfEvlgQE0s9yMkF8jIZCDaC6SCSzWpf6OhEXt5B4uamzzC1T6HzeP60VptKO4
	 Ulia3fNa+GMpbOH5OPShC8fwz4GA6h4L6HdXgBDy40B2bI7qSYoGEm1PTQqu1GaIPBsbu
	 6cxzspNDJkngTxfijfkRmP7ZFat2nCUVVg23KDIRQ6tWXeJYD4N++XKurvT+m0nyBWzxo
	 g+rGi6QT8vyT84xLSTrE0C6t3YNJ6YxtdWsZfWWxuc9Hv1p1bdvfdgcIVDID7A9iQfB/f
	 vXHBg/NMm90VYZefZEH8MHbeAhB3exU4mBvjntJYeS5rWCi+qyZqode3zfn9rxyc0Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PwxXB2df;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hy7tNo2M;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD9F160A2613
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 07:54:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD9F160A2613
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PwxXB2df;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hy7tNo2M
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GJNm232946
	for <linux-arm-msm@vger.kernel.org>; Fri, 4 Dec 2026 07:54:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Nqk1AK56p7W
	yvSp3guswzCwGFAIGdiseRsn0GuJ3gng=; b=PwxXB2dfeYFPSLWHZ3pTBe+myD8
	E71khtht6BJh8cIOeHZE7Lah5DfrOrtkX9caetxS307zMB54cp/+Rd3AxcryLPEb
	Usqz2V/Ncx7/R0B98/4qHonebiifwyEjLF/NsXW62mirLyiUdnjW5Vz0TPxp+OMC
	0Ep7YCWDdDHAa0nZ2YkjeLM7bi7pKTA6CXKR/PdGziYLzn7DdS1jsWr/It2QJ+v9
	gr3s/+TiWjOm6agO72VgwAqzLqPOX8IBvhbM0fM/WHPxNNqhJ/ndpFp7NQJGHnQj
	bIqgDkiX5pnTbm7gWh56GvtW/g/EXcnBku7sNYuX/+62fLnWb8UJX8vkMIA==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7r0e6c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 07:54:01 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99c47fe8cacso470887241.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 23:54:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796370841; x=1796975641; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nqk1AK56p7WyvSp3guswzCwGFAIGdiseRsn0GuJ3gng=;
        b=Hy7tNo2MWCike+2PIASvu/y+5jMMgxlj3tA2y3pUoA+SWNK5WbRFNtwN6CHEOSdfgl
         7y1A0kSE6ThjlmHVKk5UrjxIXVGeTwLcWjn0YHCnRpQPQ96R0ZyLXkVfsWEkEbZaNazy
         1j/mVDu3bnsJkFnMFbIhAg/UMSGCJwHN8j7lMQh590zn+FZRDpntTAomK45oPwxV4vBx
         XdJ/lt2IjQ9e6tBRGMNHJGnIs4JuJ6dqE1rXi7VP92mkj5gmvfvoMA6gbhSfIj470Xzc
         ErVD8uFNvwptLQqs/n/tHTLB5dJwn6/vdXR954L15gh2w4D7Nih7+jamhTZrbypJEHO1
         bsLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370841; x=1796975641;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nqk1AK56p7WyvSp3guswzCwGFAIGdiseRsn0GuJ3gng=;
        b=ofF5gzJDt8mo7QNL1JB5LXKZYM4EjaJCAg9ex5oZ7ZVO+/AyNH9FeJB22Ly1KkOL7a
         dbxqlGSNLnQk/GMRDWAxIsxPO5irTF8WTtu/UmalPFR0HzG5Vuv50qYMpBAyxotCRGw8
         WyeZuG+V/smY29r8qc/LgDrIEpdKOZ1oC/hc0aAMQklSx9DT0tLSpjGAr+8F2KPW/0ay
         8md38k504PpCelJhr/rhfVm+uxVeZX5TtHtR8OWHq63RgaRgnNBGCyEXgznLOGcWFfio
         ZyUOsNoV0mXcUn/7igT4sYB9/EIATN2D/GuCASwMZZxCj7TBrMEluPqJz6JnLafBadBp
         20KA==
X-Forwarded-Encrypted: i=1; AL+hErExCOKS4BQyGWGtfAWDaCGXTv7pcy7QPyjCAQ5NRveHespkHB2WyYbxsZE1OPhebLwUh9Xz0MnEjKoNt8sP@vger.kernel.org
X-Gm-Message-State: APuU4Z82ig2qtyjUMxOlqfo/25KoVJRwYXvIBSHZKWlNuxo4Dc/NkD9J
	FFkiu3Nq/sBagS7d/Qvw0Mhv4yp6FuBn2ZEVTrB7t9SUb/H/TgA+Rpl18ZyUh/50JFBAbJUOEJk
	n7SgqbrbbyK+keyKDzWpbONdVSoDLLxcK2O8svMu9kZTWxal1AQpf660eNBBHuYiPt+Fy
X-Gm-Gg: AZFdTZet9tOExJkM0hc8BLEmWBYoOYcL7OU8mYgY84nf/prWjEi1QMAlhg7smPDq1VQ
	pYw0wD3R+nPv3jBcGDnXh6nu0/XC6Srnnrd57vTfz1ZyUvk7TA91mnfD1zfoHMRw5O+M9OiMRGY
	ibSY4n9Bq7L4t8QjaOEhRHFF/n3zxWZyZ2qin7YshLehJHIGAZb2Mk5eyMQZD21xPjXDTTYvIvP
	kSXelAUjHDeJrXCveMVlf25CaREK0WfvghYN1BblR0HTlzV0zwL5he6Kz2LOO4dBDIflpu7I6P3
	j9/fDNSTvrX4q+XIVGE2xBWE0MwkiMGEy9dTvLR+NQQNYI+8Y/8rnPDFFy6QmyBhxg+Ym72gA5K
	g4OD1FVTq0raNHV714ngtsx2FI5Q7ALUsW921bR/ysQbM2Y+Ak9cr/tFwBg2bALFHaBREpoKJ
X-Received: by 2002:a05:6102:1481:b0:7d6:3d9a:4da2 with SMTP id ada2fe7eead31-7daec8184cfmr838518137.26.1796370841033;
        Thu, 03 Dec 2026 23:54:01 -0800 (PST)
X-Received: by 2002:a05:6102:1481:b0:7d6:3d9a:4da2 with SMTP id ada2fe7eead31-7daec8184cfmr838494137.26.1796370840556;
        Thu, 03 Dec 2026 23:54:00 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm3994328f8f.41.2026.12.03.23.53.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:53:59 -0800 (PST)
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
Subject: [PATCH v2 08/10] arm64: dts: qcom: sm8250: add the Titan camera NoC node
Date: Fri,  4 Dec 2026 09:53:37 +0200
Message-Id: <20261204075339.4077387-9-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX5CcV6pt09Aun
 zzn3P/ESAn6Ex5sdFrmUdiX49bQvqE4cYqe4V+aH7xqD0ViCqqO6UFvmdJ/tfkmDndV+/8vG5uH
 0ei3eX0OOe2Q3zlDdIbcHxV1dZrODvA=
X-Authority-Analysis: v=2.4 cv=bIaDs/+Z c=1 sm=1 tr=0 ts=6b12719a cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=Hf3ziJuzjxKbxx8xgMMA:9 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-ORIG-GUID: RHvoERLVc_tDVI860xEN-uJqb_JmFkBl
X-Proofpoint-GUID: RHvoERLVc_tDVI860xEN-uJqb_JmFkBl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX/XaZzsU687+w
 NcvEpFeFu8aHzzWQMU+HK4kBV1qV/tu0N3i3pyUe64ZKAoSGfSQkbPirKqGzQ7ml5QIO8wYS3p+
 yuQZTJBtLVHlLAmP4+3ulpULfWMKnqDu01mjyz/xAOqo7/W6UMYdGuaLAxs6RessvaNE4F2zyjU
 lS3ApCOOoEbPu4NccrrT+hn7QsmokEqSpJcAQCPTa731JaFmw+3fS1x4CisQBH/gCGm284LSWiH
 sQ/PIvGL5hnJzCRXNbD7o0iVjNlRDBc1WNRNX8I14rRiLvpysmTHBTISFuWKUj9vDwGpDi/seYv
 yd6IKUswInVhAa4WFLpTEcEMSXDSXmloZP4jMvJYGLx7h9GtPnA6RNOyWtIFeg7oIf8Vxn6uOVR
 FIjAPwtTunixR1YUkoOVgyAMxy68rAJCCveznm8IP2SHq9ldrQDqKv/AAxOLNh5QsW3dOezNXcV
 WVKfJytjgoy1SaDHacQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 adultscore=0 priorityscore=1501 bulkscore=0
 impostorscore=0 malwarescore=0 clxscore=1015 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040031

Add the Titan camera NoC node. It registers the camera NoC
interconnect provider, so the camera clients can vote bandwidth on
their camera NoC ports and on the camera AHB node.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8250.dtsi | 50 ++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8250.dtsi b/arch/arm64/boot/dts/qcom/sm8250.dtsi
index 992284e64d38..a8ed6d9847b1 100644
--- a/arch/arm64/boot/dts/qcom/sm8250.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250.dtsi
@@ -4407,6 +4407,56 @@ videocc: clock-controller@abf0000 {
 			#power-domain-cells = <1>;
 		};
 
+		cam_icc: interconnect@ac42000 {
+			compatible = "qcom,sm8250-cam-icc";
+			reg = <0 0x0ac42000 0 0x8000>;
+
+			interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&gcc GCC_CAMERA_AHB_CLK>,
+				 <&gcc GCC_CAMERA_HF_AXI_CLK>,
+				 <&gcc GCC_CAMERA_SF_AXI_CLK>,
+				 <&camcc CAM_CC_CPAS_AHB_CLK>,
+				 <&camcc CAM_CC_CORE_AHB_CLK>,
+				 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+			clock-names = "iface",
+				      "gcc_axi_hf",
+				      "gcc_axi_sf",
+				      "cpas_ahb",
+				      "core_ahb",
+				      "camnoc_axi";
+
+			power-domains = <&camcc TITAN_TOP_GDSC>,
+					<&rpmhpd RPMHPD_MMCX>;
+			power-domain-names = "top", "mmcx";
+
+			operating-points-v2 = <&cam_icc_opp_table>;
+
+			interconnects = <&gem_noc MASTER_AMPSS_M0 QCOM_ICC_TAG_ALWAYS
+					 &config_noc SLAVE_CAMERA_CFG QCOM_ICC_TAG_ALWAYS>,
+					<&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>,
+					<&mmss_noc MASTER_CAMNOC_SF QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>;
+			interconnect-names = "cfg", "hf", "sf";
+
+			#interconnect-cells = <2>;
+
+			cam_icc_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-300000000 {
+					opp-hz = /bits/ 64 <300000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+				};
+
+				opp-400000000 {
+					opp-hz = /bits/ 64 <400000000>;
+					required-opps = <&rpmhpd_opp_svs>;
+				};
+			};
+		};
+
 		cci0: cci@ac4f000 {
 			compatible = "qcom,sm8250-cci", "qcom,msm8996-cci";
 			#address-cells = <1>;
-- 
2.34.1

