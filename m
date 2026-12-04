Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370847;
	b=0EWWtAijD55DYzq+Jx5uxKhSXR/MiDyOZRMwLKGuzpjXs4lMQ/7ics+yZ/3ie86O9+L9
	 pwAROvRT6pXGfja24IQk1A8eJmeWJ/67UEGUwmX9W/YcBGhlKfQKBHj4BhUxh5yeivOUX
	 mbTudUADW8EDVKCHHhzTTQ2/KShA90LjYAJSFWme0mrDsDTj+WBnMaWPK0cL3Ia+oNuHB
	 ycIiF8m3dbIxzgWy9ven/jg4uMO/7OlWFf7HOVbD2pLTCEiEFhuh/Ww4Vs5PEVMcMMJNu
	 q/P6qqrXoXeLywSuDfWuED3N3I6IYmI434YM/Am5KJskP75jkBGVm47dJ+YZ7M9SB4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370847;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jvOmRzBc2E2DL7LurF4orQJ93jhH5WtzLIai0AH5lSk=;
	b=F3mVlyCZtpB8+aMqZ53+JzlU4IahLhv7nc+n8FN8KS9DwbpJh9pSJnzd7poIAScFXYiH
	 CQXlrHc75ypeG+rYQhG0qnJzNFXIhgjJ6hkfLSVxAhn5jTlYJtf7dCfRsTfA1AJ3Yu3zj
	 uY8gFCCdjs3vOS7bO32SHw5ZYjlS7e0M6g+qegeVV1fITMgzWBg6NroAEXeCI7tdvELYf
	 dOLxAwb2hG7ctfb6NefGXe0dIeNORod6CzH8+GpDtL9/gLBE/8ClSyTuh/i3N1+VdmkOb
	 b/m91IX34mhOz20sP/v0lCVlYHJu2vTwzptkJho1QMSOPTvVwxxxzqF8zUYIKlKD1tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hemn1Vuh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KK38p8q1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C977606A68C
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 07:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C977606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hemn1Vuh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KK38p8q1
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GRdV233099
	for <linux-arm-msm@vger.kernel.org>; Fri, 4 Dec 2026 07:54:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=jvOmRzBc2E2
	DL7LurF4orQJ93jhH5WtzLIai0AH5lSk=; b=Hemn1VuhGWT/CKjO2FbUHJxPSxn
	gLnSMKmwwfTf7H3IX7F25h8A7v8dyLQhMjqwg+u/bkp9xD6oCW2ObUVlwsglm8Rr
	KIvroy9PtHGKTJ08T8wyZTEANBuHVneMmb3Zg7Cptj5xaejI1CG7gRBl1Y4bbV7w
	xaIojRiMKoX5Q818WF/M4thSjD8940LHj+62PG8Bs+ty+aH9h5Zqm8l3MseJ0sEB
	mKUL/5D5ZtoX2tF9Pc8bjufJ/KvLmC2Ril9QaZu2HyvjE3Tv96ARtAEZ6HIHDeFw
	/5revHjrl17ByEDUMkFyUsMwXjT+Eyxfyic5k9Z9r6eDt0CSRkeCJwsTcgA==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7r0e6y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 07:54:06 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99e0b2d9ba4so503837241.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 23:54:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796370846; x=1796975646; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jvOmRzBc2E2DL7LurF4orQJ93jhH5WtzLIai0AH5lSk=;
        b=KK38p8q1yQpK4nWDYTY4KjTST3CLM30Qrm8ZkmLH2CZFF4fye82yha1VnhVcXniHyN
         Xk1T7wFivaA2KqUxmSByLOo3Dfei5oBrffhVqY7NkOw7/N5KfLUh1tPo5aKV//gfXkMG
         IZ/pqOlaRxbjowy7UHg3o/8QuAhRFdv4YRlDJgpnkcTEUobiwGCKt5H5f45nDJZhB5q0
         qAesbAEM+89AmTdLl2YBSi/jXI2Npgxc8z2dHONekPUHdJnKB76fwWiLnQQf9at1Mtx/
         w+w9i9xT96/WYxhbnRZGbPCTWUYfewR6JEdWPHGwGy16BPIX9MF8Lq6A5Ri13rqRqiv7
         HtFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370846; x=1796975646;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jvOmRzBc2E2DL7LurF4orQJ93jhH5WtzLIai0AH5lSk=;
        b=jkoZLu0pjOxYUy/NW88F9+HpaCEAtHIK3G7Sd/oAsTAM1verpAxvViEeuV98FApnH0
         gNN9HlmmzSjM2MNwTGCs7tNm8NZulZDdmHvctolg9se8mY70XYmDfUS+EIYjNQ1wEP45
         gqL7Ug/yANTGL38okjQ9g1u3i0MoV4VWstCNBHZ9MU1m1JOnOIyW1Hm38MIigjSoimtu
         AgIfsiaQRCHY0kU1jNKJ2jrfKT82vAVO7fyYina2ni8YI7aBovUnpcZNpVBqojZIFzC9
         mEXZrCARPmk0aXjYhAOqELb3Etq9IJ5Ygq8wvzaICLnWdAb+9FRbHI+iJaaGsGRk+fs2
         IuSQ==
X-Forwarded-Encrypted: i=1; AL+hErHn/BVSY9KRdnmpPYXlC+ZnGqoHHK59cXd/P3VitPP4/q6ocWT0oLF/bVwF5VoF1xahNdzHxTnAloYkCsLn@vger.kernel.org
X-Gm-Message-State: APuU4Z8pyXY3wx3fptUvRr2J9+IN2YA6qYAfMkzdKEK1wKI42q4MyZiw
	gu7Q/9+gK8wumWQKSaGpuCMle/Ezd8OstfPJfyofV4gwHHvmDltH2c0rDEjkk2cl5rg2tCd6hZf
	dxZ9Re/wkFp0qloFaNNjt6yUATpPmNGCvUAKsO86jRt5Ca2LnPs8bF9jhix/hgAC3urY4
X-Gm-Gg: AZFdTZci2IGt4dQiTQOcfxCMCVUPS9EGqH9qAZpdoA0bT6Gdy+kJWOND6si1jKyPkA3
	EsXf4OBXcDESvLUFXfiViZ5yfOe2usAiLgItMohdc4czt16Xsaw6U5yOxN1hdjlL/WY5yPN2p+6
	dj32BomXploOGOAyxqvIwvn8qR944VVhBm7t0prfCsskGucbb3EZ8eSpcxIplgfZKOS2ImvAmuW
	9p8TnyvuMkiKF9zINC8C8zUXkXkDFDcjxTBFUChaNtg+kYzdgEX++ncbgybYrX6pfY62/s1mrxa
	I4OfbsLpfn0pSwCYnxD90N7veJojAnmIVEBljG04knbxSAscMGdHPrHZYSNMF8C7chOatEEPBOf
	2/XbqZJRE5pwkMiII4r9oQpIZzmqtSNvirGNcLDguzAmUNBeiYEsSUPqSSF1AzpImWpEkmwh2
X-Received: by 2002:a67:e7c2:0:b0:7c1:9286:296f with SMTP id ada2fe7eead31-7daec8068dbmr801257137.25.1796370845717;
        Thu, 03 Dec 2026 23:54:05 -0800 (PST)
X-Received: by 2002:a67:e7c2:0:b0:7c1:9286:296f with SMTP id ada2fe7eead31-7daec8068dbmr801232137.25.1796370845236;
        Thu, 03 Dec 2026 23:54:05 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm3994328f8f.41.2026.12.03.23.54.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:54:04 -0800 (PST)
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
Subject: [PATCH v2 10/10] arm64: dts: qcom: sa8775p: add the Titan camera NoC node
Date: Fri,  4 Dec 2026 09:53:39 +0200
Message-Id: <20261204075339.4077387-11-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX9Y9b3riNQM3P
 VtXU7U5yzOhz+/hd/+O5KUBJA96oyt4Cca9chb1eTCir/8MX2B4x374xB37zVWbbXBGpU62XeGX
 jW/0SJnMPkfO0Dk/ybj67GEIx/HWzCA=
X-Authority-Analysis: v=2.4 cv=bIaDs/+Z c=1 sm=1 tr=0 ts=6b12719e cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=nNIQ5QJUbnKX6EULQ9oA:9 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-ORIG-GUID: WcNIHxFEzFEmDCwF_vjy_xgt43O6ivr_
X-Proofpoint-GUID: WcNIHxFEzFEmDCwF_vjy_xgt43O6ivr_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX73Q3kEzHgJEz
 01bubebKF39a0p7rzyG9ZoNs5k/a8oWY45ktS8FYr/JrAOQX6qT3sgrCQtzh4ytIgmlXV6PnNCu
 j1oiXYEnO8padLMB8m+OFD8vl1esWW8LY+hPYWyGuucJsKrO0C+qA0dTvIzpjSkfg7nVD9Z6y1r
 w7z62wRq0qvG1aWMlkOd37Co6d5/xSlFxMq07Ng63B+NvcjrLRfCE1MTabU8VN5LrQbeZ7C916b
 ock0eAcNj2D1lr4uwfk4gut5VMmPHaoFYrvimRWzNThbBegwsF+rDNxvZ84rszcUxOk0TkGwtW8
 Yc35KeqAIzyceYJw/A+JCfwTb+g9edF6kyIfgK4o1+iRNhBFdQbm9o7Ncmjl6Zqp/zzu5qSTy+3
 W/BwLlNBtJv0kz87Db3IcLMxo0vIDHie+dlRaYYU+wGByjoc+dWDBhhoVXaz50RJl5VZjTBVhzq
 mvp3Z5xfMzNADToNK7A==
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
 arch/arm64/boot/dts/qcom/lemans-embedded.dtsi | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
index 0be39bb9de1e..308c05cd6d1a 100644
--- a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
@@ -2001,6 +2001,53 @@ videocc: clock-controller@abf0000 {
 		#power-domain-cells = <1>;
 	};
 
+	cam_icc: interconnect@ac1a000 {
+		compatible = "qcom,sa8775p-cam-icc";
+		reg = <0x0 0x0ac1a000 0x0 0x9400>;
+
+		interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+		clocks = <&gcc GCC_CAMERA_AHB_CLK>,
+			 <&gcc GCC_CAMERA_HF_AXI_CLK>,
+			 <&gcc GCC_CAMERA_SF_AXI_CLK>,
+			 <&camcc CAM_CC_CPAS_AHB_CLK>,
+			 <&camcc CAM_CC_CORE_AHB_CLK>,
+			 <&camcc CAM_CC_CPAS_FAST_AHB_CLK>,
+			 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+		clock-names = "iface",
+			      "gcc_axi_hf",
+			      "gcc_axi_sf",
+			      "cpas_ahb",
+			      "core_ahb",
+			      "cpas_fast_ahb",
+			      "camnoc_axi";
+
+		power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>,
+				<&rpmhpd SA8775P_MMCX>,
+				<&rpmhpd SA8775P_MXC>;
+		power-domain-names = "top", "mmcx", "mxc";
+
+		operating-points-v2 = <&cam_icc_opp_table>;
+
+		interconnects = <&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
+				 &config_noc SLAVE_CAMERA_CFG QCOM_ICC_TAG_ALWAYS>,
+				<&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+				 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+		interconnect-names = "cfg", "hf";
+
+		#interconnect-cells = <2>;
+
+		cam_icc_opp_table: opp-table {
+			compatible = "operating-points-v2";
+
+			opp-400000000 {
+				opp-hz = /bits/ 64 <400000000>;
+				required-opps = <&rpmhpd_opp_svs_l1>,
+						<&rpmhpd_opp_svs_l1>;
+			};
+		};
+	};
+
 	camcc: clock-controller@ade0000 {
 		compatible = "qcom,sa8775p-camcc";
 		reg = <0x0 0x0ade0000 0x0 0x20000>;
-- 
2.34.1

