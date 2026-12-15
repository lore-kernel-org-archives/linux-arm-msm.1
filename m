Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329257;
	b=5EbGSRadKjehvpk4WbeWRc7WsAe47g3tSu2KblbFE46FfCSqYQyXEznDIOY5P8G7MJnG
	 FqwW9Ux3a68sUDhrfxmryiyfXBXqIgW8MhZGzKKvE//R0lGf14SFSmPMwS5GIznpT6A/k
	 IlC2vhax5VotLxAtMahMPFsl4kDzINE2kJ9jrVMns/h/oTOUyvF22/HMEjt49Q1U2oGnU
	 PEyz/OkFvuCL9xsAjR+Zcm/QuVc4gNQcBbrBCxYFQ1j8hU0aQN3G0utS0bBNQX2zhYbLW
	 5OFKxGp9H2FDaPUbh+XryCHbWoXYahGWaH0XpfsHjPSZ3Lb1ljLrudtY5VRN2PL+qNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329257;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4xmIhRpQ3ry//8BNPAlm9UzJQk779gp0PxIIFCYLt6M=;
	b=k07nz4jja7xWeESpQKepTFhBylG9Yln27hGDLJAm4W2SISu2DqZD7S2iuYeYuKPZmkD8
	 C7moJ08jCuhqBdtoGR/+hRqazdFzw6APoebnIA2Gat3TyWfXBlVo6PX1be7dM5pQUA6cc
	 8/ezUeiQHilKqHqggr+74Nc57FKFGecMAwylxIXEguL6db7M9mhnELVewq8kK7x5VSDUd
	 43d9hTS3NaUspoqdldG3nva7GUgLo762I8J/S2PGDF7vF8TOG4dJT5YdWGEr9r/4mnMnp
	 bhcWZ6C4boRq5O9yO3pN9IO4T324I0BLhcmZEfqwZ4K6guy7l00b5vEinurnFZt7G8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=djnohWTR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WyY8UMZu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F6C2606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F6C2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=djnohWTR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WyY8UMZu
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF5Y23g4029563
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:07:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4xmIhRpQ3ry//8BNPAlm9UzJQk779gp0PxIIFCYLt6M=; b=djnohWTRqvLdWccm
	Fv+PIhjoZ43ZDcb2JnZ67TXmelBpQqmSvnuOvjjU6B1+rxDUXQXz+Y4wm7qtUbHj
	HDwmGQQWo4V0lenCtm/Y+2IoEMuVD2pDqvNHElV0LfaSrCQbLA5rDz2JoPscSHne
	3zr/oJEZjdi8JxJpEa7IZyfwtOPCVa6tI41r1Q3Gf/kaMwOe6Jf0GsoloQ9BcugZ
	kt/r8mK6GQs8s6hDmecr11lAcvhCMXUnUmsokhf/p8b6yPn4a7kGnCszouMielJI
	4ft/fZ7AaBz7qUU4kliEXpXR6THLCgGmCb7lfzmFMlSjL5MuD8AlokB+Km4t2YaS
	huF8PA==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh09578-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:07:36 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921e1950a0dso9672176d6.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 02:07:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797329256; x=1797934056; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4xmIhRpQ3ry//8BNPAlm9UzJQk779gp0PxIIFCYLt6M=;
        b=WyY8UMZuHAAOhcxU5fT/GYW4TkptDXX+EM+QFfNTZuN+MK5xti6KOE725WYBis3Uoh
         VuO4IC9wmm5sj9D4AWJn6G90v7tr9dckwSanHIgOmsw5pX5qLH11+fSv0MwJ+ph7MWKt
         Q9uygTus6fb3iu3BESYEEYFOKE+JfWDTvjFAUmxFIqSzN897VrLV4CggenSyhZnai5SS
         tBSMCTOBkKYEXKAu5YM21wTZdeVKX67IV7BYfm/7ieEdNd7OV8t+g0QrTVJElwXFnvjh
         pXj7teQXtNAZbJxU+Otkt48Inop0aRXdsCAWtWiqedSmiYNTBIGoVxiiMVzkhDiodn5J
         frlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329256; x=1797934056;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4xmIhRpQ3ry//8BNPAlm9UzJQk779gp0PxIIFCYLt6M=;
        b=WbrXks451zsKM5gF4a6WQwrjxvY/tisHD8UOAF4CffO+M2UJHRykR8IuZDQhS31yrO
         c7/fYJ9+k8Z1jYtY9Cco6B3UCbLbl/39+yZVuJDvJA66daaoHpvLJGqBHNt/jjKoRyjw
         EAJ3jyJFsJu5Xlk1YiCRp/wmbzbrZ3SbPbn1HqdmWZvnUiR14fhtvKVXq0jOVsjYMZge
         3eFPD+7uq8pEir8D32pGN8BMlEL5yXsWKucGOkSESDxIeS2UQe0/s9DPtArNs217vF68
         OMizjaW3TRc0ig1MFzUT+0fYWxIZDBahhzMg9qyr0Um/ffnSyYFZS16nNaPNM3CE5Ty+
         8oEA==
X-Forwarded-Encrypted: i=1; AL+hErH4GU7n7XVi0O3S2wREs3CkyQMYPx6y2p8tmoQkQmtSJoTr77BKJZdz4e4SwcFsu1gvOkbZ9eXfazXBnbY8@vger.kernel.org
X-Gm-Message-State: AB4q+uFlPgUlUOwR1P3FVtgmJZG5StYmbI9jCOtUyNDHOpcVjm5NWOT8
	OVHJd0Gd720z9FIg7IjXhtL6jD1b62LM7OGfeD+z5Csccg+auMct1nHGVIXuCUn4MiegZkaEVvT
	T2jKaqQIbqFE8LeEpF3o9Ft4Mh+ocNWRYv/7Mc/gQGwCrVeoNNo9iLn77l2XvLDylQSRV
X-Gm-Gg: AZFdTZcHoiKc0BWLcr7uLI6YPbmfcrRgDgKWQcEtiyQXMBbxBltRZCl2GKdtuiHwq0M
	aup2OHd1w0SIEv+fRaTBB6+NeRWp76EBaImGPtxTW9fKyJUQnZjgWM7WH5NeZOp7P5yv7s5q8Hv
	nFytDMGPaaUzL6fvMBH+9HoIrLtrQK/m4CzfQ1kBiZOTq1hB8Wnhad/X+Drvd7WsAvC0JZU5gzK
	cwc6l+lZwapWcLOa7TbY4BFdMQstaHHJaldD5P67DaoMg4ZQfwM2j3d/o+08tGNd61rNyG+lbg5
	y3u8rwg9/SljZmSZ4sYzh6JODEhzKNGBZZ3mYFfgw0VDCANDb4MtdUAMGWS2DTWYeRFTVPkIhzY
	rrf0p2ik/YOVSiwom80FvKBG7tc9j1q7H4ObzcJcIT6MToqE5IICFVmWWKySpk5zQt0ktlXglI0
	ILWDYQQ63A82RKJhm7HOErJd23uxa2GDS1vxWJV/apza6DCFfiCR4pyH0=
X-Received: by 2002:a05:6214:3a8a:b0:921:2840:9ff5 with SMTP id 6a1803df08f44-92423b3fcf0mr25973366d6.9.1797329255288;
        Tue, 15 Dec 2026 02:07:35 -0800 (PST)
X-Received: by 2002:a05:6214:3a8a:b0:921:2840:9ff5 with SMTP id 6a1803df08f44-92423b3fcf0mr25973136d6.9.1797329254762;
        Tue, 15 Dec 2026 02:07:34 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924269d6111sm7282006d6.7.2026.12.15.02.07.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:07:34 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 18:06:53 +0800
Subject: [PATCH v2 5/5] arm64: dts: qcom: nord: Add CAMSS node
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
Message-Id: <20261215-nord-v2-5-eba48ff9413d@oss.qualcomm.com>
References: <20261215-nord-v2-0-eba48ff9413d@oss.qualcomm.com>
In-Reply-To: <20261215-nord-v2-0-eba48ff9413d@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797329219; l=7548;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=2LQyXVXgz5pavB4K2OlPHV2Eqis9lA6v7LSoBlbb8bE=;
 b=Fv9dzFRTg2Q6/HjCyV1MhczAJYW6Jeb2nsHpHou2VcxsYzK6igEftexfeMgUliglqnhAct6dP
 nv2PqJaCl0eD9dSH+4MBth2e1m/4i32yA75vzowEaVWwh+ZHBNoc3kb
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfXz4fkkQB/GBnF
 oDNx44rfqaM0BATVsL0fT4RepX7xrWcCCX370KymWDqMFOsSxVqRis554FwrQ9C1UmBgov2P91m
 oeRk4n/F+nxvzL+sYLzbEb6vwvkU0bMc7TZxKllBZqnCyjVkYFY1/BSoXo42Of1e8UOf958VCSj
 IP5UYABIICXoZfUKG1xm7LCJfqo8bECw2/WbVfGhdjnqxsl1ezsUmz3V6RDXjOP4EpxclokyCuN
 Bp+yoMSI6dFYVH84g+jx1fIhsX4w0Hn8jw6/HFAreIbMdE9dm46QCG7Y2pYzQZk1+DfAVQKuLI6
 Q1OfGFOvyJ/1hupTzKpQVd/rJIOVuy0UNdQw1OC+Yi62UQCpNKGPJeD/GW95Nd84Em84JwGKWGx
 1RY1vb4I1lzNHlNV2QgneGgmRCG5Q0PSxv5PbRVBPQfwm6IFuUk5yQrziMZo7UIg+VKXPUdhSEP
 U29EjDRbRtb56vX55zg==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b211168 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=kkLlAChnYlIXSh4V868A:9 a=Ko_uHqB6ZBNgDQer:21
 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX4X6edRwDsJD1
 Vh7r50tpk/rCZtAGHnlYTFezwD57nRdMGI4f6Df7BCChTm55FUw72f2H5hrMqFF0mb3jQvBBx1f
 sDlp7d4SSAe2tEHGJ+XyI9thuHqnctE=
X-Proofpoint-ORIG-GUID: wN0YZTT5Op6dQ_BheGdQefQ89m3YCkH6
X-Proofpoint-GUID: wN0YZTT5Op6dQ_BheGdQefQ89m3YCkH6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150040

Add the CAMSS node for the Nord SoC.

The camera subsystem contains:
- 3 x TPG
- 3 x CSID and 10 x CSID Lite
- 3 x VFE and 10 x VFE Lite

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-embedded.dtsi |  63 ++++++++++++
 arch/arm64/boot/dts/qcom/nord.dtsi          | 146 ++++++++++++++++++++++++++++
 2 files changed, 209 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
index bedbdac1dbde670a6aac2e5dc3af2127f9dfcff8..cc819564e7a29fc6be1a47cf1ddc9fc266aecc65 100644
--- a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
@@ -68,6 +68,69 @@ &bwmon_cluster2 {
 			 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ACTIVE_ONLY>;
 };
 
+&camss {
+	clocks = <&camcc CAM_CC_CAMNOC_RT_AXI_CLK>,
+		 <&camcc CAM_CC_TOP_AHB_CLK>,
+		 <&camcc CAM_CC_TOP_FAST_AHB_CLK>,
+		 <&camcc CAM_CC_TOP_IFE_0_CLK>,
+		 <&camcc CAM_CC_TOP_IFE_1_CLK>,
+		 <&camcc CAM_CC_TOP_IFE_2_CLK>,
+		 <&camcc CAM_CC_TOP_IFE_LITE_CLK>,
+		 <&camcc CAM_CC_CSID_CLK>,
+		 <&camcc CAM_CC_CSID_CSIPHY_RX_CLK>,
+		 <&nwgcc NW_GCC_CAMERA_HF_AXI_CLK>,
+		 <&camcc CAM_CC_TPG_CSIPHY_RX_CLK>,
+		 <&camcc CAM_CC_IFE_0_MAIN_CLK>,
+		 <&camcc CAM_CC_IFE_0_MAIN_FAST_AHB_CLK>,
+		 <&camcc CAM_CC_IFE_1_MAIN_CLK>,
+		 <&camcc CAM_CC_IFE_1_MAIN_FAST_AHB_CLK>,
+		 <&camcc CAM_CC_IFE_2_MAIN_CLK>,
+		 <&camcc CAM_CC_IFE_2_MAIN_FAST_AHB_CLK>,
+		 <&camcc CAM_CC_IFE_LITE_CLK>,
+		 <&camcc CAM_CC_IFE_LITE_AHB_CLK>,
+		 <&camcc CAM_CC_IFE_LITE_CPHY_RX_CLK>,
+		 <&camcc CAM_CC_IFE_LITE_CSID_CLK>,
+		 <&camcc CAM_CC_QDSS_DEBUG_XO_CLK>;
+	clock-names = "camnoc_rt_axi",
+		      "cpas_ahb",
+		      "cpas_fast_ahb",
+		      "cpas_vfe0",
+		      "cpas_vfe1",
+		      "cpas_vfe2",
+		      "cpas_vfe_lite",
+		      "csid",
+		      "csiphy_rx",
+		      "gcc_axi_hf",
+		      "tpg_csiphy_rx",
+		      "vfe0",
+		      "vfe0_fast_ahb",
+		      "vfe1",
+		      "vfe1_fast_ahb",
+		      "vfe2",
+		      "vfe2_fast_ahb",
+		      "vfe_lite",
+		      "vfe_lite_ahb",
+		      "vfe_lite_cphy_rx",
+		      "vfe_lite_csid",
+		      "qdss_debug_xo";
+
+	interconnects = <&hscnoc MASTER_APPSS_PROC QCOM_ICC_TAG_ACTIVE_ONLY
+			 &config_noc SLAVE_CAMERA_CFG QCOM_ICC_TAG_ACTIVE_ONLY>,
+			<&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+			 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+	interconnect-names = "ahb",
+			     "hf_mnoc";
+
+	power-domains = <&camcc CAM_CC_IFE_0_GDSC>,
+			<&camcc CAM_CC_IFE_1_GDSC>,
+			<&camcc CAM_CC_IFE_2_GDSC>,
+			<&camcc CAM_CC_TITAN_TOP_GDSC>;
+	power-domain-names = "ife0",
+			     "ife1",
+			     "ife2",
+			     "top";
+};
+
 &crypto {
 	interconnects = <&aggre1_noc_tile MASTER_CRYPTO_CORE0 QCOM_ICC_TAG_ALWAYS
 			 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index ed6ef7bdc49610a4525be5a9f3f367ef6ed1bffe..a96db90b2aedef2291088c50bf8d8ed381205b15 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -2439,6 +2439,152 @@ pcie_smmu: iommu@9980000 {
 			#iommu-cells = <1>;
 		};
 
+		camss: isp@9b32000 {
+			compatible = "qcom,nord-camss";
+
+			reg = <0x0 0x09b32000 0x0 0x5800>,
+			      <0x0 0x09b38800 0x0 0x5800>,
+			      <0x0 0x09b3f000 0x0 0x5800>,
+			      <0x0 0x09c32000 0x0 0x2000>,
+			      <0x0 0x09c37000 0x0 0x2000>,
+			      <0x0 0x09c3c000 0x0 0x2000>,
+			      <0x0 0x09c41000 0x0 0x2000>,
+			      <0x0 0x09c46000 0x0 0x2000>,
+			      <0x0 0x09c4b000 0x0 0x2000>,
+			      <0x0 0x09c50000 0x0 0x2000>,
+			      <0x0 0x09c55000 0x0 0x2000>,
+			      <0x0 0x09c5a000 0x0 0x2000>,
+			      <0x0 0x09c5f000 0x0 0x2000>,
+			      <0x0 0x09a92000 0x0 0x400>,
+			      <0x0 0x09a93000 0x0 0x400>,
+			      <0x0 0x09a94000 0x0 0x400>,
+			      <0x0 0x09ab1000 0x0 0x1c000>,
+			      <0x0 0x09ad1000 0x0 0x1c000>,
+			      <0x0 0x09af1000 0x0 0x1c000>,
+			      <0x0 0x09c34000 0x0 0x2000>,
+			      <0x0 0x09c39000 0x0 0x2000>,
+			      <0x0 0x09c3e000 0x0 0x2000>,
+			      <0x0 0x09c43000 0x0 0x2000>,
+			      <0x0 0x09c48000 0x0 0x2000>,
+			      <0x0 0x09c4d000 0x0 0x2000>,
+			      <0x0 0x09c52000 0x0 0x2000>,
+			      <0x0 0x09c57000 0x0 0x2000>,
+			      <0x0 0x09c5c000 0x0 0x2000>,
+			      <0x0 0x09c61000 0x0 0x2000>;
+			reg-names = "csid0",
+				    "csid1",
+				    "csid2",
+				    "csid_lite0",
+				    "csid_lite1",
+				    "csid_lite2",
+				    "csid_lite3",
+				    "csid_lite4",
+				    "csid_lite5",
+				    "csid_lite6",
+				    "csid_lite7",
+				    "csid_lite8",
+				    "csid_lite9",
+				    "tpg0",
+				    "tpg1",
+				    "tpg2",
+				    "vfe0",
+				    "vfe1",
+				    "vfe2",
+				    "vfe_lite0",
+				    "vfe_lite1",
+				    "vfe_lite2",
+				    "vfe_lite3",
+				    "vfe_lite4",
+				    "vfe_lite5",
+				    "vfe_lite6",
+				    "vfe_lite7",
+				    "vfe_lite8",
+				    "vfe_lite9";
+
+			interrupts = <GIC_SPI 601 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 603 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 431 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 605 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 376 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_ESPI 19 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_ESPI 17 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_ESPI 15 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_ESPI 13 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_ESPI 11 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_ESPI 9 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_ESPI 7 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_ESPI 5 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_ESPI 22 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_ESPI 21 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_ESPI 20 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 606 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 377 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_ESPI 18 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_ESPI 16 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_ESPI 14 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_ESPI 12 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_ESPI 10 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_ESPI 8 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_ESPI 6 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 795 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "csid0",
+					  "csid1",
+					  "csid2",
+					  "csid_lite0",
+					  "csid_lite1",
+					  "csid_lite2",
+					  "csid_lite3",
+					  "csid_lite4",
+					  "csid_lite5",
+					  "csid_lite6",
+					  "csid_lite7",
+					  "csid_lite8",
+					  "csid_lite9",
+					  "vfe0",
+					  "vfe1",
+					  "vfe2",
+					  "vfe_lite0",
+					  "vfe_lite1",
+					  "vfe_lite2",
+					  "vfe_lite3",
+					  "vfe_lite4",
+					  "vfe_lite5",
+					  "vfe_lite6",
+					  "vfe_lite7",
+					  "vfe_lite8",
+					  "vfe_lite9";
+
+			iommus = <&apps_smmu_2 0x1401 0x20>,
+				 <&apps_smmu_2 0x1460 0x00>;
+
+			status = "disabled";
+
+			ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				camss_csiphy0_in_port: port@0 {
+					reg = <0>;
+				};
+
+				camss_csiphy1_in_port: port@1 {
+					reg = <1>;
+				};
+
+				camss_csiphy2_in_port: port@2 {
+					reg = <2>;
+				};
+
+				camss_csiphy3_in_port: port@3 {
+					reg = <3>;
+				};
+
+				camss_csiphy4_in_port: port@4 {
+					reg = <4>;
+				};
+			};
+		};
+
 		pdc: interrupt-controller@b220000 {
 			compatible = "qcom,nord-pdc",
 				     "qcom,pdc";

-- 
2.34.1

