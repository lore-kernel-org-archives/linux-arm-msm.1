Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693052;
	b=c4ndNj/qY3+7FaWBdlaiBoXmdScNbhN+Hpp01YggC5hArCDhP/+v9Qrlf6JnJ0JJztUH
	 37RhJpyHG3CbooWEJwrkEp1ru+aCQFOCoYxqdvpyoXMZKNQcvBtbidVj+z9InTHsB5MNg
	 orXPmd82tCI51DV23u/sLH/OAtmNhSTMG0DcIwr1Xp7b8p9jlR2cAIJEz7JxXJoc8Dlfs
	 Oufok5ca6YdJ5B16ARqF+B1ZrNzNMuwRepr8d+3nWQaWrgREjqhLsghxJeYZ3ln6/PA8w
	 j0gkgiKGNzL7F5O7ug67tBjX9fh8zZNODUG4G+TPLq+ITJau3QJ4AdSKIVKJX2FXKCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693052;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=N2Fvxbuax+PF5bOryOLOH92daN+s3PiMvU7PQ+nU7Yk=;
	b=nlIaqbrgxQtLgq3WJ7Qqhf/MgTPRLVMKnlsa+6v6ufd2bL6KP+jO1XmID+oMj6gsT8tV
	 cv+qokq02cHvn4eY9Pi3WKlZ6rKw8Z9tytrNcC5OxCQGW2vEUEkwsikzCTAJiFRly6zsm
	 gYbmxc+q6wQv6sY3b8PnlwsNSK+Qatmr9HfPmGnh2pKjN/Krzp7aZkB8NBguY41Kh80f/
	 brnOKs8Wc2wBo+YrXjW0MJkKM5DP/lc1hfuNFmpM96WZVM4+EDd3tJJdi9QYiFr2c4H8M
	 LakfTvUdT+dPS3L4aOMkVAkTSC4jxzUVxfBV2Bd5+8hkhP3rba17weLY9L9Bez3DsWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l52kf7Mz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kkEuMK0K;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 793AC606A684
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 04:57:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 793AC606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l52kf7Mz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kkEuMK0K
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV26f5a4012948
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 04:57:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	N2Fvxbuax+PF5bOryOLOH92daN+s3PiMvU7PQ+nU7Yk=; b=l52kf7MzInW48d4V
	cV9igyeDGQ14jT18YK0G7LIdWn9jddx4hlREb9JX8b70pTlIq9bmfAPEclGBry1U
	lvlFkQPeW5XHnllJPv8zvOEpGis/dA8u3ZrFCeopm9iiVEyAFZzJdBh8NuSPceDL
	Dl6H1lP+VFFVeGiPevnmTCPhQV2Z0sDUVobahDYxfkACVZCGEalyu/fYgy2DoDwP
	Xtf+CdmQnNluPWIKz+Ld0cInGCXyjREU8BxMM2qZdgAYgLQWJbOnMz6BUHNE1m0u
	WExEdsZjSJEabhWas7AWyBva25XlkXOG/KA3rlqqmmVqH47JyOkI7yGBBEow4pFJ
	//abLw==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvsa43rst-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 04:57:30 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce19537cccdso3511207a12.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 20:57:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798693049; x=1799297849; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N2Fvxbuax+PF5bOryOLOH92daN+s3PiMvU7PQ+nU7Yk=;
        b=kkEuMK0Kbjdw5u0jvvNGsg+MRpFwvVPTqYxsTZYim1cSOMYqoiCW4ka+kSMUkyq+AR
         7MlMMnr7bjo+ksI4yfy9gn7A8R4+FaNDaQj8Nnngt51keTUjQJKcA067+6ByFJFFdI8Y
         g9oZFCCh9WjDLpfvOgupyrFFqJF92wo9guR/Dan5OZqhPvEuRcw8hmVA0J+0QJmYbI3H
         27ThyUJo9hVnClrcm9WGrLIR4M/ioNWo/ATnNlxvp4PtIMTaKyqPtqoO192ePiS9kBqO
         s8MeabA7vRs8Su4ozqwqg2kLCFLwJvql1Pjs/Vw35ZDL/DuL8VJsM4ktSTIRR3xxGFmz
         Zl4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798693049; x=1799297849;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N2Fvxbuax+PF5bOryOLOH92daN+s3PiMvU7PQ+nU7Yk=;
        b=nGNTVmImjGpbQB0IkzymD61cmmEMjkg7Yuhd1mALUYtdRp7tP7zOX2z9RdHK04d9XU
         RB4RcBaq/VRvdFD3RbrLxQ/cjZ2H/ZfbJ1psCGmbQnmkjo4PWjEiLQRi3WRiKUtAuyxN
         W/064gCX8e+3yyZp/39KmzCVuBf6cvvU04MhxpTaAM2M3R2eF13jYa7iw9vjce2/GLXo
         fFfKncoSfgIZxfYhZ1mwvn3BYg1y5voSh+piLwVwztUbuZwdTec1zyXMzSZoam49pVKJ
         XPNNOPhurkVW2GVRK4svkssV2uezxKIzFsgtUFPW9CBXOCAc12PjlXDLAyLQ4kHvGIJR
         2U2Q==
X-Gm-Message-State: AB4q+uEatrJ2O/3G5sjDVWk5rA0LhNA7698C0wqwQ2Wxxxb0MO/uIQWq
	muWVtsBPHOmS5VJXTFFIVWpPFWcuzAvoL2UHtXwgc3/Nq45Pf25ozYmoPXSdyPdI23O5WCsV9rp
	nbQvddPWmR3mFZVn7EffETjW1an/8lV7BrT1ui/Y012zhWa1npkXX3c/Jyl52VomlmVTb
X-Gm-Gg: AZFdTZe1Kay6Lqs6QdCiYt5LX3+ntVpAghbX79eTFPHU4Jf6tJyg62zaTu6Akmwl95A
	ClOY8CWnTmlR+sV7yseOuiRF755qrhuAOsFLzHlhAOwwa763yo/Pj7MKy776TLPo3alAS9KzkcE
	UsKHenEgp2Hdl2yxThAeDNueWx6sbiRd87Ig2zA0twGKWb1hQ2TuwzmfxptzQChiYgyc9ssc7AV
	cuu0G+Z2mtuZQL6e5rFI7qu/1KkgccJKLAqMNgJe7Y717yWMrk6hL0smhkYn4/mSjOTiGZNu3xl
	dl+ImVYo3++QuC5PUt29HITu+BYXx2vTPcL1XnJQo/ca9tpyGlu+Q5AC48zukJ8cZCOZZHHGagW
	UEZoIzlNRCu5S97MsZz2fYk+uVhg7ICIFW98nDxyKhPPq+N0YbW7T42xz/Zrhh8wY18UHn8vCAC
	nRJksdN/R7
X-Received: by 2002:a17:90a:c56:b0:3bb:bfe9:5884 with SMTP id 98e67ed59e1d1-3bbbfe95c2dmr16380061a91.7.1798693049261;
        Wed, 30 Dec 2026 20:57:29 -0800 (PST)
X-Received: by 2002:a17:90a:c56:b0:3bb:bfe9:5884 with SMTP id 98e67ed59e1d1-3bbbfe95c2dmr16380050a91.7.1798693048739;
        Wed, 30 Dec 2026 20:57:28 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc28525b77sm15942909a91.2.2026.12.30.20.57.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 20:57:28 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 10:26:29 +0530
Subject: [PATCH 07/10] arm64: dts: qcom: nord: Add Adreno a735 GPU and GMU
 nodes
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
Message-Id: <20261231-nord-gpu-2-v1-7-e21650131973@oss.qualcomm.com>
References: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
In-Reply-To: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Shivam Rawat <shivrawa@qti.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798692990; l=5167;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=Y/OSNgo/5fFNR1wIjIKW7NSO2CDPQc7pnuBhfd4AdDc=;
 b=EkbqTEXr1SNo2uQQyf2LP1FBskfxG2U12vSBu77WBjtvg7Hi69fEpRcdxK0PLpjdStNtx1b3m
 l1ZwBy8iT0yDDPwHtwHa50bi9Schkg0Oy1aRWgNLrh5/WbjHVmPYeXI
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX5o5uRhFDhu+Q
 CFn/AVyAeoR8EYcXYlraxPo78tRm+g28XpaDJ4JIAatCBApgelK1Qsu9ZNeVzL2ipNOmeiufPnX
 92gD2mFmJXiYuWdgvFh5Hcbpc3AxinjfUwCo5J+ZK98SFZx3RxjPpE8HTO28u8VkrTHFosxbbsc
 rUhO65A8gxBMiRG1tcD6DlCQXOfdcDBlDI+icyO8vKPuVYk1PQq/XdN7IhLAQBrnVOz8g7ow7Yi
 SELPLi/FZFyr2/4156cYEIVYQgI8MXyW3Og+DHI4crHvQ3ou6IUfqmkOc6hn+1t5YaQXdHuVLmV
 9ZCeMqbELAsemwSCya94jUeV44wwB7wHS0u/e3dhSZoXfJKu0lSOpo9GuVxImGtERGQBVXBBflE
 PPJt4FuWQYZn+5oPpAKU2F7aGm+xZ7pVtinYfAA2mVVdtr/4iH7D3rCz9Trt0eaOwVEeG7MWpPP
 3kjsVJMTuCpdUsVJw6Q==
X-Proofpoint-ORIG-GUID: BL_r-2wQITTOXjuAFBFIGRhftLf7x81d
X-Authority-Analysis: v=2.4 cv=GN2dgeNK c=1 sm=1 tr=0 ts=6b35e0ba cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=AGp2h_xQ9cyXOqCarAoA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX+xCJlijWBCJ5
 wEJiHGlz+vNtBghfi62ALOVsDW/09MvhMo16TexusEO1fs+m83KM0hsZkf7n2AmKVQsF945t+do
 te1HaeFN45F4uFBKQiox5ke8R6xnTqE=
X-Proofpoint-GUID: BL_r-2wQITTOXjuAFBFIGRhftLf7x81d
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 clxscore=1015 spamscore=0 phishscore=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310019

From: Shivam Rawat <shivrawa@qti.qualcomm.com>

Add the Adreno 735 GPU and GMU nodes for Nord's second GPU, with
register maps, interrupts, IOMMU, interconnect path, OPP table and the
zap shader region. The GPU sits behind adreno_smmu_1 and the GMU is
powered from the GPU_2 clock controller.

As for a753, the SoC-invariant properties live in nord.dtsi with the
nodes disabled, and nord-embedded.dtsi adds the clocks, power domains,
interconnects and OPP tables for the Embedded variant.

Signed-off-by: Shivam Rawat <shivrawa@qti.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-embedded.dtsi | 103 ++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/nord.dtsi          |  43 ++++++++++++
 2 files changed, 146 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
index e364af8780f7..52a06594fed5 100644
--- a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
@@ -155,6 +155,109 @@ opp-1000000000 {
 	};
 };
 
+&gmu_1 {
+	clocks = <&gpu2cc GPU_2_CC_AHB_CLK>,
+		 <&gpu2cc GPU_2_CC_CX_GMU_CLK>,
+		 <&gpu2cc GPU_2_CC_CXO_CLK>,
+		 <&nwgcc NW_GCC_HSCNOC_GPU_2_AXI_CLK>,
+		 <&gpu2cc GPU_2_CC_MEMNOC_GFX_CLK>,
+		 <&gpu2cc GPU_2_CC_HUB_CX_INT_CLK>;
+	clock-names = "ahb",
+		      "gmu",
+		      "cxo",
+		      "axi",
+		      "memnoc",
+		      "hub";
+
+	power-domains = <&gpu2cc GPU_2_CC_CX_GDSC>,
+			<&gpu2cc GPU_2_CC_GX_GDSC>;
+	power-domain-names = "cx",
+			     "gx";
+
+	operating-points-v2 = <&gmu_opp_table_1>;
+
+	gmu_opp_table_1: opp-table {
+		compatible = "operating-points-v2";
+
+		opp-220000000 {
+			opp-hz = /bits/ 64 <220000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_LOW_SVS_D1>;
+		};
+
+		opp-550000000 {
+			opp-hz = /bits/ 64 <550000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_SVS>;
+		};
+	};
+};
+
+&gpu_1 {
+	operating-points-v2 = <&gpu_opp_table_1>;
+
+	interconnects = <&hscnoc MASTER_GFX3D_1 QCOM_ICC_TAG_ALWAYS
+			 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+	interconnect-names = "gfx-mem";
+
+	gpu_opp_table_1: opp-table {
+		compatible = "operating-points-v2-adreno",
+			     "operating-points-v2";
+
+		opp-265000000 {
+			opp-hz = /bits/ 64 <265000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_LOW_SVS_D1>;
+			opp-peak-kBps = <6075000>;
+		};
+
+		opp-360000000 {
+			opp-hz = /bits/ 64 <360000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_LOW_SVS>;
+			opp-peak-kBps = <6075000>;
+		};
+
+		opp-467000000 {
+			opp-hz = /bits/ 64 <467000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_SVS>;
+			opp-peak-kBps = <6075000>;
+		};
+
+		opp-622000000 {
+			opp-hz = /bits/ 64 <622000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_SVS_L1>;
+			opp-peak-kBps = <6075000>;
+		};
+
+		opp-679000000 {
+			opp-hz = /bits/ 64 <679000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_SVS_L2>;
+			opp-peak-kBps = <8175000>;
+		};
+
+		opp-750000000 {
+			opp-hz = /bits/ 64 <750000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_NOM>;
+			opp-peak-kBps = <8175000>;
+		};
+
+		opp-849000000 {
+			opp-hz = /bits/ 64 <849000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_NOM_L1>;
+			opp-peak-kBps = <12450000>;
+		};
+
+		opp-923000000 {
+			opp-hz = /bits/ 64 <923000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_TURBO>;
+			opp-peak-kBps = <12450000>;
+		};
+
+		opp-1107000000 {
+			opp-hz = /bits/ 64 <1107000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_TURBO_L1>;
+			opp-peak-kBps = <12450000>;
+		};
+	};
+};
+
 &i2c0 {
 	clocks = <&segcc SE_GCC_QUPV3_WRAP0_S0_CLK>;
 	clock-names = "se";
diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index ca5cc3d61a6e..4f3b18f78fdc 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -2433,6 +2433,49 @@ ipcc0: mailbox@9007000 {
 			#mbox-cells = <2>;
 		};
 
+		gpu_1: gpu@9800000 {
+			compatible = "qcom,adreno-43030e01", "qcom,adreno";
+			reg = <0x0 0x09800000 0x0 0x40000>,
+			      <0x0 0x0989e000 0x0 0x2000>,
+			      <0x0 0x09861000 0x0 0x800>;
+			reg-names = "kgsl_3d0_reg_memory",
+				    "cx_mem",
+				    "cx_dbgc";
+
+			interrupts = <GIC_SPI 690 IRQ_TYPE_LEVEL_HIGH>;
+
+			iommus = <&adreno_smmu_1 0 0x0>,
+				 <&adreno_smmu_1 1 0x0>;
+
+			qcom,gmu = <&gmu_1>;
+			#cooling-cells = <2>;
+
+			status = "disabled";
+
+			gpu_1_zap_shader: zap-shader {
+				memory-region = <&gpu_microcode_2_mem>;
+			};
+		};
+
+		gmu_1: gmu@986a000 {
+			compatible = "qcom,adreno-gmu-735.1", "qcom,adreno-gmu";
+			reg = <0x0 0x0986a000 0x0 0x35000>,
+			      <0x0 0x09850000 0x0 0x10000>,
+			      <0x0 0x0b370000 0x0 0x10000>;
+			reg-names = "gmu",
+				    "rscc",
+				    "gmu_pdc";
+
+			interrupts = <GIC_SPI 707 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 697 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "hfi",
+					  "gmu";
+
+			iommus = <&adreno_smmu_1 5 0x0>;
+
+			status = "disabled";
+		};
+
 		adreno_smmu_1: iommu@98a0000 {
 			compatible = "qcom,nord-smmu-500",
 				     "qcom,adreno-smmu",

-- 
2.55.0

