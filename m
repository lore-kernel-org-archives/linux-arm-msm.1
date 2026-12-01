Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129958;
	b=VKMKq6TR+rmXQgDl0Jd2xYhGh9rrqeAhtrwv9lnjG44sFrVJMkneO9Txcq/fdyppHX89
	 g9xuA+vL25z6OqUIbv4khE+VV6fMwY+Vxw83ICMCLHrZxnY/hH6jAXLY/ctudqg6TF66x
	 6uf9tGb0h/9qXZt70tpnFaveE8QyvAXKfKE6+wOENtA02zUFdPk/EPyu6S5qg7Y99917y
	 N98nYzZox3QuCmljULGr41Ke55k693qU8PjeKf8JHUCfly+U1vrTkqz0quGGvynWI7sx+
	 /QZ5P65Phy4nmKzyfO+NdgCr1NbKUNIzjxGGbfU4ttfDFN9g25iEja22014bwkEaIww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129958;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=x685zBtDNvLEuc8gsWHGvK7k2ciuKtWOm/39KCuj5Go=;
	b=qNpzQP7G/fqZcayQk64/VDexAtbkPJyP8tETRZaz1zjACgDNSZOQh4t2TfZFxiSadlg9
	 hU+qItLeQYS0B2LC4Y3t9ohXu8VAqIu6A16WMHlLbHLIgxWKxQzr1kh8lFvsAuoSStTFA
	 43YWwFGdSPH693VYArsxL0LP013z8St+SWFgZSSw0PFDP5Dc8EueSZ0Jjf9yiU1UepTMZ
	 bTDI8p5luQpQ7PpJScoxyIboRF65tU3WDJw7sJ0+227qWOxote+QZaFk4F7cUz3VpGuVQ
	 8GV9z2Ks6la0nM+btI0GiWlfIkAfJBL3XNCmivGvaV3Yd8QzdOWlTscTx2EOHp32Zpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c0uKlQvi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=icRMoMLX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10876606A327
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 12:59:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10876606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c0uKlQvi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=icRMoMLX
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQbvG1379148
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 12:59:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	x685zBtDNvLEuc8gsWHGvK7k2ciuKtWOm/39KCuj5Go=; b=c0uKlQvi0bzffRD/
	RG9QehsOSnBb+Q48JVsJiGETV7p8UgsyEbIKq0e8BDej37aO3pXELJOJgEkyq0B/
	r6WJtw0m+UoSC6BsRagb9OKiLPbmqK0EJru+qFqv6QqH5tSOL9D1nSnJ2wUQjzs5
	kexfquY1pLcR/2MNKv+2iw+QF7PKg/8HrOTZ2iWeHOPZyhV9z640+0Di9I6yXMGr
	MEs8lcZ04Cka+Hlaoysi9Q8RkBbiJD48kQ8pZKPYxGbWQpX1mBWaF8Agd17N1Neo
	BkVdLmGN0BoW0cmp4sprFZAjYa0lyilR0GXKebyofwk5QgN064JHZMAGyPiWarBc
	pkhmmA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbkd08-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 12:59:17 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8b69b8c6dd5so11491246b3a.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 04:59:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129957; x=1796734757; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x685zBtDNvLEuc8gsWHGvK7k2ciuKtWOm/39KCuj5Go=;
        b=icRMoMLXcWFKHVpgYO3HbAVP2sUnfKdGCEKUmgWI9Nbd21h0H85PYVWcNiQN5rMdfw
         kkHVmqbVLEoD2oiCk+1vZW59tLDycqIaETTWcGOa8iJSXCiFYj1Nf30qJn0mymmYrTeR
         IgkRllWrlTQG5YbZnO0sRnD8vEuy6CpxAduvOHrbEKIxQD5AjNDoa+i8bCuLTuY6GCFc
         KeNUEmsZf5HPPfxmV3ET3HEdrkv8iU8EWTMXISmOW4BaUjOoMrYSwvVtlvB9pHuy/CHZ
         2gQsl1gNki6uSnYhzQkAzFDjXfLbDkLa7dxEqUtsdbugPYnklEZVUu2yNUsYRUA4kywK
         qMZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129957; x=1796734757;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x685zBtDNvLEuc8gsWHGvK7k2ciuKtWOm/39KCuj5Go=;
        b=myOTppEcmFRYZYGwQWFwKh816KMJwaxhD5KgwTRpQlMywP9Ikp0UV9h3i0IilHo0wg
         s+tSPM2ok83RhlfJercmeqSmMEA/LADT3yLkL4qA6pQihSTSQr3E/9D3EaM4cDyG3B2E
         fK7XCjUUXDoO8GDL+SMc69ziURwLLV058XGvIvp0pLbqMWtbWK/ERSuIDcnEvXXecjO3
         rVCpzEKW0TBWx/DPaspSOS11w+RbQcLmsmtxyM/KrQn/G9H3OLbVNQeyGJL5y8wzDsHD
         rWg8zWg8QGTqdiipDPfajUq+YFVLnwKCLJLAfB7nYy9+UibRRA5KHKkjDW5Ld0PKRbaH
         PoRA==
X-Gm-Message-State: APuU4Z9GZpaj138VkuQd2101C279qdJ97XoZ1ybXpWFXMTnM3LmS/yAC
	cm0s6sl8F3KN0gBZLOaqJaQN5SfiRsC3wxz4RbZHhRVQ9ECBpE6ORaDswQMpEBNUBE05gBi4PCR
	pzBCycu7Y7wyjAsEmYoZQSCnaH5EVRKBHpWWgQsdrQzzjR/tmpZ0J1bOQUqm/lBqvO0Ut
X-Gm-Gg: AZFdTZeU0CoRk9DIMdqyI1HHOjs235FYXc75gKR7u69usyynF922SPWMVfBT17Dk8gC
	r7m9oMArhihtoySGtz2BGeHeErZqMJT7gIZO/5BsPNKPkX+I1PS4K8F/HRZzaFwOntML9jPh9MK
	cQyut/dOGLVQVCtkCQiADuqY/s7zTrT/60ztw1NnKG/4U6tBCkMWvfiIWk9qPwlmMqvWblWIVGB
	b3XpueHc7qAcfimXtUYx1CfAXo9G+Rn1Ew8/Z8wKsU0yY9uVKJSD8oOWB2FlAEykxjQgT89CXEf
	2HFT6a0f3AJjSjIJjwcQ4zf1tUk7bcz4oMRM131eaTKfR3FTewVa/H/E1CusxbqCbbXr36mQBDr
	yo6rMwIDBxqYNqakQM0mmbtFpz9NhcJPxwYnqDfW+SCm2SrfFDN3/+bjOpie5Wv4E+i0V1JVMVi
	00NBYg
X-Received: by 2002:a05:6a00:10c7:b0:8a5:7006:1ecf with SMTP id d2e1a72fcca58-8c87c671b53mr40597918b3a.39.1796129956540;
        Tue, 01 Dec 2026 04:59:16 -0800 (PST)
X-Received: by 2002:a05:6a00:10c7:b0:8a5:7006:1ecf with SMTP id d2e1a72fcca58-8c87c671b53mr40597884b3a.39.1796129956083;
        Tue, 01 Dec 2026 04:59:16 -0800 (PST)
Received: from hu-gouravk-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87420be40sm19539289b3a.57.2026.12.01.04.59.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:59:15 -0800 (PST)
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 18:28:55 +0530
Subject: [PATCH v3 1/3] arm64: dts: qcom: nord: Add iris video node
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
Message-Id: <20261201-nord-iris-dts-v3-1-70f2111338b8@oss.qualcomm.com>
References: <20261201-nord-iris-dts-v3-0-70f2111338b8@oss.qualcomm.com>
In-Reply-To: <20261201-nord-iris-dts-v3-0-70f2111338b8@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796129947; l=5501;
 i=gourav.kumar@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=vHmgWEdDm0hzPKWzOJqpsWztFMUNxB4Eas/hCMAR540=;
 b=ESBrKowoOhM8f3l4a/uxhLOE8EYuUBHC0k3S7C9TgdDHILtRzO3gzNZjzp7DWctacFTVZEvxD
 +Bjf0annQdPC4TnMZqgWX+DzPqL+U/4eVyz6seyNk+lifKSk4nNOTKk
X-Developer-Key: i=gourav.kumar@oss.qualcomm.com; a=ed25519;
 pk=pp/OfJjGYucjyEYKqArAaVDesbfWZ44Dom+QtAdDZ8E=
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0ec4a5 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=IeKFQqzfzBrc--Bm3zsA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfX+9V+pz8SiH0b
 ALCVSz/9XWMa2x8QxfVd06BaYcBfxf+XNWC/gEZ4lPwj/xHSn2WZKbiBpijhh0Hb31x4YBeXW+b
 8Hem/zicZjE9DWoVcS/2qWCdqVPKP6g=
X-Proofpoint-GUID: lSj8UCw2P_9pksx8XW95ofkNrLOJvtOZ
X-Proofpoint-ORIG-GUID: lSj8UCw2P_9pksx8XW95ofkNrLOJvtOZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfX1BfFuM03Erz/
 qZE09czrkz4BwTj5Gvelwg8NQm1wdABRAsck+67pDeJ0N73W1UOafVre+tfvo7UTAo5YI2GSzRz
 hPCbE/qpxSNKXOU9PXo66NK+YJECX4T/GtcnDxlND0ocbvkfaL3wFuNQDDrXrM1BeyYxdwuAzd2
 lLw9WMDuqVZbn2L59PJ+E3O94evfyS5qKKbAOKb2f/JA4fJlEztq+CdfQOmhpCMkChS2icmABrX
 tlkMQ2h3ktm0mUlz38bNwC7V4DVy7HQ6Yqsv1thDE6n1wbX0oK+7E54GTwZEQkzM2259Epmg6ED
 Fdzu3zlpSEknhwG+de679suVbKWpTHCq2PrsIpZMfKS+RFSp4LoN4R3XZnokR9N0d7jNx9/gXOg
 j2EX9dlxQXRzf5n5mY5KOPng67WE8ONxyy7Wdz10OOc2aXcJ10NQieuh2TQSk/u8UBOrfxog5+Q
 cbp3BFHEhW/UvgbIblg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010051

From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>

Add the iris video codec node for Nord. Nord integrates the Glymur iris IP
and reuses its resources, so the node falls back to qcom,glymur-iris and
uses the same clocks, resets and power domains.

The OPP rates are derived from the Nord video_cc PLL0 rates (720, 1305,
1440, 1600 and 1680 MHz). The first two clocks of each OPP run at a third
of the PLL0 rate and the third one at half of it.

Glymur has a single video interconnect master, while Nord has two, MVP0
and MVP1. The iris binding has a single video-mem path, so only MVP0 is
used. A separate vote on MVP1 is not needed, as the MMNOC scaling depends
on the total bandwidth requested by all clients and not on which video
master carries the vote.

The non-pixel streams use the stream IDs 0x940, 0x944 and 0x960, and the
pixel stream uses 0x943.

Describe the resources common to all Nord variants (registers, interrupt,
IOMMU streams and DMA setup) in nord.dtsi, and the resources controlled by
the OS on Nord Embedded (clocks, resets, interconnects, power domains and
the OPP table) in nord-embedded.dtsi.

Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Co-developed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-embedded.dtsi | 88 +++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/nord.dtsi          | 28 +++++++++
 2 files changed, 116 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
index e6d0bd21744e2..8af7d13b30eee 100644
--- a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
@@ -380,6 +380,94 @@ &config_noc SLAVE_QUP_2 QCOM_ICC_TAG_ALWAYS>,
 	pinctrl-names = "default";
 };
 
+&iris {
+	clocks = <&nwgcc NW_GCC_VIDEO_AXI0C_CLK>,
+		 <&videocc VIDEO_CC_MVS0C_CLK>,
+		 <&videocc VIDEO_CC_MVS0_CLK>,
+		 <&nwgcc NW_GCC_VIDEO_AXI0_CLK>,
+		 <&videocc VIDEO_CC_MVS0C_FREERUN_CLK>,
+		 <&videocc VIDEO_CC_MVS0_FREERUN_CLK>,
+		 <&nwgcc NW_GCC_VIDEO_AXI1_CLK>,
+		 <&videocc VIDEO_CC_MVS1_CLK>,
+		 <&videocc VIDEO_CC_MVS1_FREERUN_CLK>;
+	clock-names = "core_iface",
+		      "core",
+		      "vcodec0_core",
+		      "vcodec0_iface",
+		      "core_freerun",
+		      "vcodec0_core_freerun",
+		      "vcodec1_iface",
+		      "vcodec1_core",
+		      "vcodec1_core_freerun";
+
+	interconnects = <&hscnoc MASTER_APPSS_PROC QCOM_ICC_TAG_ACTIVE_ONLY
+			 &config_noc SLAVE_VENUS_CFG QCOM_ICC_TAG_ACTIVE_ONLY>,
+			<&mmss_noc MASTER_VIDEO_MVP0 QCOM_ICC_TAG_ALWAYS
+			 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+	interconnect-names = "cpu-cfg",
+			     "video-mem";
+
+	operating-points-v2 = <&iris_opp_table>;
+
+	power-domains = <&videocc VIDEO_CC_MVS0C_GDSC>,
+			<&videocc VIDEO_CC_MVS0_GDSC>,
+			<&rpmhpd RPMHPD_MXC>,
+			<&rpmhpd RPMHPD_MMCX>,
+			<&videocc VIDEO_CC_MVS1_GDSC>;
+	power-domain-names = "venus",
+			     "vcodec0",
+			     "mxc",
+			     "mmcx",
+			     "vcodec1";
+
+	resets = <&nwgcc NW_GCC_VIDEO_AXI0C_CLK_ARES>,
+		 <&nwgcc NW_GCC_VIDEO_AXI0_CLK_ARES>,
+		 <&videocc VIDEO_CC_MVS0C_FREERUN_CLK_ARES>,
+		 <&videocc VIDEO_CC_MVS0_FREERUN_CLK_ARES>,
+		 <&nwgcc NW_GCC_VIDEO_AXI1_CLK_ARES>,
+		 <&videocc VIDEO_CC_MVS1_FREERUN_CLK_ARES>;
+	reset-names = "core_bus",
+		      "vcodec0_bus",
+		      "core",
+		      "vcodec0_core",
+		      "vcodec1_bus",
+		      "vcodec1_core";
+
+	iris_opp_table: opp-table {
+		compatible = "operating-points-v2";
+
+		opp-240000000 {
+			opp-hz = /bits/ 64 <240000000 240000000 360000000>;
+			required-opps = <&rpmhpd_opp_svs>,
+					<&rpmhpd_opp_svs>;
+		};
+
+		opp-435000000 {
+			opp-hz = /bits/ 64 <435000000 435000000 652500000>;
+			required-opps = <&rpmhpd_opp_svs_l1>,
+					<&rpmhpd_opp_svs_l1>;
+		};
+
+		opp-480000000 {
+			opp-hz = /bits/ 64 <480000000 480000000 720000000>;
+			required-opps = <&rpmhpd_opp_svs_l1>,
+					<&rpmhpd_opp_nom>;
+		};
+
+		opp-533333333 {
+			opp-hz = /bits/ 64 <533333333 533333333 800000000>;
+			required-opps = <&rpmhpd_opp_svs_l1>,
+					<&rpmhpd_opp_turbo>;
+		};
+
+		opp-560000000 {
+			opp-hz = /bits/ 64 <560000000 560000000 840000000>;
+			required-opps = <&rpmhpd_opp_nom>,
+					<&rpmhpd_opp_turbo_l1>;
+		};
+	};
+};
+
 &pcie0 {
 	clocks = <&gcc GCC_PCIE_A_AUX_CLK>,
 		 <&gcc GCC_PCIE_A_CFG_AHB_CLK>,
diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index 56778dd444e4e..e3fecdc21d7ed 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -2371,6 +2371,34 @@ pcie_smmu: iommu@9980000 {
 			#iommu-cells = <1>;
 		};
 
+		iris: video-codec@aa00000 {
+			compatible = "qcom,nord-iris", "qcom,glymur-iris";
+			reg = <0x0 0x0aa00000 0x0 0xf0000>;
+
+			dma-coherent;
+
+			interrupts = <GIC_SPI 174 IRQ_TYPE_LEVEL_HIGH>;
+
+			memory-region = <&video_mem>;
+
+			#address-cells = <1>;
+			#size-cells = <1>;
+			dma-ranges = <0x0 0x0 0x0 0xffe00000>;
+
+			status = "disabled";
+
+			non-pixel {
+				iommus = <&apps_smmu_1 0x0940 0x0>,
+					 <&apps_smmu_1 0x0944 0x0>,
+					 <&apps_smmu_1 0x0960 0x0>;
+				iommu-ranges = <0x25800000 0xda600000>;
+			};
+
+			pixel {
+				iommus = <&apps_smmu_1 0x0943 0x0>;
+			};
+		};
+
 		pdc: interrupt-controller@b220000 {
 			compatible = "qcom,nord-pdc",
 				     "qcom,pdc";

-- 
2.34.1

