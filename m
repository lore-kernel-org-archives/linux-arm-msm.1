Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042185;
	b=zJpC9qDiQ8IgcGURg1K4gVQGifJI6Bps34ixbyPeUOAMWxg6wSsJswJLtgCDTc6vRIf6
	 JSiVa4rUjAsIpTwLof/iV8YYHQxmcoTSlCHmPyD7t5hLp14eHPbz+j8tuqZgPxha8jw8z
	 AH93szmYxMJI1svzgLyLYVj9OS2Js6TDwe7cqdtKiZnz8Yx76LLqmo3kHxTDW9t1/53mO
	 b6sq5Stl/QwirZcGGgOIk0vjysFU1XiWr1JMjAvu7WvWVtWkMuaQsxQfmAap3d1+K6PWu
	 AY2r7aNW6EiB6pxTKD+jBdXZNsuUudqGk7Y1bQayGLzjYVFHuPLvq+LJG4vF7Ab7AfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042185;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=M/fZ0ePKdNC8OvcCpDuvsmeRjw2dAL87pAvQCh9eSig=;
	b=DDEQz51ov8RqNDZyzgovDTLTHmSJEedOiNB8yMKhUZJGt/DYqnvmJlqZZHPruIdzcGk+
	 VYQW2W3K6NV/VFlJU5yxoD83snofjSEuPrynH/v0ztjc6jepiyi55N7+3wfjAE8N+hnMP
	 r49VavQmGNoTQu1J6IelyTkRCmoVM1NeQ1h1f5Sf6RIZbH/Js1twLk4S9+sXmEupkfnWE
	 3ZD4mhQ0XdeSTVom2AjjqGG0c1j676i+iB8m2sW9T1T1qdkbc2Kh2RqAIj+hl5cGCretx
	 +Xg/LFUt3JaX9ZbHmr6M004jhFbwvEIEMD8n2adDSl4xAHr8t3MDdGog5L/AojMTIVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aPNkuj2O;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=faRzUG7X;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEB4D606A327
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:36:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEB4D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aPNkuj2O;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=faRzUG7X
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V4fD2004181
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:36:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	M/fZ0ePKdNC8OvcCpDuvsmeRjw2dAL87pAvQCh9eSig=; b=aPNkuj2OPbGgKnSP
	tLEk0zKqh0KQF1rHtoTeXeoh3K7hWf190Z8HJg3NFWGiKjpS5SsfxdAaThf4zc66
	+HCUL49EBSxezwPrdaLWU+JJ3W25UTWgXXd2thGuir3zD2pA9+pERGWBfgij0oSh
	KmtbnqtLnNjCjFGr4wMXonmZjg0YKmlnmsLiAuMU4iSJgwYjIfSuOhbId2htCfOS
	JdgrjFQb+0QFoTtxPy2SXhYia5MaIdv7iB125RsF/tuAysygoZ561SqPoCn0rqh7
	UsxC/VwVa0Xstqn7cHU20/d4d4/wAzi77BpsdiiaKERUrnaN5pi7rtmQ1UVup8pQ
	nLhCvA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477hb8j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:36:23 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so6943656a91.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 04:36:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796042182; x=1796646982; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M/fZ0ePKdNC8OvcCpDuvsmeRjw2dAL87pAvQCh9eSig=;
        b=faRzUG7Xp0IcKFG5p0fMVuJzc90OHiwdBOS3fLreTFScy8NY3Z8dG0y1AtJuCHVzVP
         AX2k99zrhVDWtatOLwgyT3rnkhUsmID9VfiJaUnc5cwSHgNxdrXYWSavgM7DhzoTJTrG
         n8kaqyLXNXXawlPrP/mwsVo3C/yRWBGdKtsOYMoxK/E/3BP0yBY8jnJZsQ1SS4wht7iN
         w3gPUMA27tK1lu+ADLPRX6KNGt7LCjNWUZk/pNiZaeWQsX9DpZrXuhU1oCX5tMJNi+i6
         jI0fSG18FM6zXze03Vb0OWXshiRNSOlCIBelp4t6EVGzQ6AsLNby9gkTvQneYvPUaU+T
         gIpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042182; x=1796646982;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M/fZ0ePKdNC8OvcCpDuvsmeRjw2dAL87pAvQCh9eSig=;
        b=qUDFbdkvsoMzfY6RMBABMp+aA5+bH+ijsqoRn9aGgbqHBmV5d0uigqZzS9VkT4wGoq
         /N6W5SmzfE7A4D03DQSS5vnLb9FFHnz5PfapTospOEu23Ozp4esdx4G5VtPauZlaAiDa
         UlTlb5bgL8bZisiH/5Ja4ryyklKlQERIs9sDGhEHNuQzuJGt8dMC7Al/W8Olg2HviPcl
         HwjO5oZVMlP5uQ7uPKgxkw0IRtjPJuHUzCmz6o1mJ1n0Mi8jqyjC4oVFkvtAsp87o2Mn
         vCdh9FncjuG/SJREoNuTgsXNAHOrFeTKSSxAatOPUL0+PqiY6Q3VDx6hIPtl1Zmi0C3M
         62Xg==
X-Gm-Message-State: APuU4Z+48GbVQ/WAERLaNGCHValVghrWcLwd6UffcBxUhZVAzcYxyXv+
	6y+pO0fxid5ma8qyjATFZ4vySpqzvqs6XaenV+HsdnFktFLah2zmvsAsenenD8tNx8DZ6I/usyI
	3Jp9f6TtYwPQRatDn7ujsYb0D/Kz4iCTv6C6EfdF5Nkn4OoguO1ssv3WNQxpz+yNtlcJx
X-Gm-Gg: AZFdTZftiS9vAHLhgBbHz/JYDt0ByN3tnm0M+gQvwvyeHxgH75h0dSURuCcOugtaB+Q
	aBE+lJe7G0WKRbKv6wIYxCQM90dxuBDIeZBEqCTbz2cqd8EOVVzYEIxf6/6z/xcQQBml3gWkiAu
	Qw5YRIsOz6dPKBzH/w6ynGbNKck/ipmeIpj9vm+RpdBJ5N7QoUMQiqL2+XKXpjA/ve3hRf1KjF0
	hwNaFcKhevfNKx+OwjHyuu8OGZOHZx2klz7ATZ+M02yj/A39M2t3cEfZTaSrwd9UAvaue0+Cj9e
	RKOmpy59U4gJeX7xaW3Vsg/xED4ivIslDstjEiCR+DRhTFnteFgrHVvSuF0qSYMmfEwcXk0NqSR
	xJAINA8cGJNOnh8GfBdZqyFngi74g8Q3K3ZkoLyq+jcmTg+GuxggewJYVPYkt96hKgVpguxm+OM
	4YeTtU6RQ=
X-Received: by 2002:a17:90b:380f:b0:3ad:1da4:2ddf with SMTP id 98e67ed59e1d1-3b41cb0cae0mr29537199a91.51.1796042182278;
        Mon, 30 Nov 2026 04:36:22 -0800 (PST)
X-Received: by 2002:a17:90b:380f:b0:3ad:1da4:2ddf with SMTP id 98e67ed59e1d1-3b41cb0cae0mr29537165a91.51.1796042181821;
        Mon, 30 Nov 2026 04:36:21 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b217a5bsm25665550a91.0.2026.11.30.04.36.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:36:21 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 18:06:04 +0530
Subject: [PATCH 2/2] arm64: dts: qcom: nord: Enable PCIe controllers for
 GearVM variant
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
Message-Id: <20261130-nord-pcie-fw-dt-v1-2-117d03dedb1c@oss.qualcomm.com>
References: <20261130-nord-pcie-fw-dt-v1-0-117d03dedb1c@oss.qualcomm.com>
In-Reply-To: <20261130-nord-pcie-fw-dt-v1-0-117d03dedb1c@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org,
        devicetree@vger.kernel.org,
        Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>,
        Rama Krishna <rama.krishna@oss.qualcomm.com>,
        Nitesh Gupta <nitesh.gupta@oss.qualcomm.com>,
        Ayiluri Naga Rashmi <ayiluri.rashmi@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796042165; l=4221;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=zpBcya9bqjoSz0sUJhiwfAIRpuf+Xu7HARDRREeZElo=;
 b=8XoCq4PVae6dUVGEu485cJay9eZM1U14/SdXpVIG46ovxYdrmxJAxVIKAn0pUZLJ7ZH/bFv2l
 H+VFY4YAWqzDcogx2RM4rohrIUqK+j7hReh8JlL9zGflw3YDGP6/5sJ
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-ORIG-GUID: mhcPrucre7CSLpxca1iIuLFqT3S6Z0u7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfX970cCWqg6cfv
 SidO23ijfYNOd0chh38hSY01FSFzmhT1OOE4ASyVQcEwKno3gD8/K1n7R8DRfNd9IOR4TO3cZYH
 RjHA+IoqZjWpQH1xAEkf4ANIZudrYZQ=
X-Proofpoint-GUID: mhcPrucre7CSLpxca1iIuLFqT3S6Z0u7
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d6dc7 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=Dv8W6xrcSC06CWUxo5MA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfX9580k974K7ta
 +TCG68Fc6ecZKqnUDJIvLR0XetqOy6yuRTCLMZ8h36W8RhiVAu+GLKxen1pQ18O/VI0087QERpz
 C3P0POigcgH6KhsVQ7UJCS7UN9AW5585EZ7Gc5eObI/aB3PA40NjACmE0J0e/Xp3sxKLWtSt+gE
 gMAj5HZxiM7popaVkFKKJfYCWhZzwJ0WAdIW1OZyRMRR+cKwVSXnKGGJJIoYckd69JKFrilBY/v
 bDDXozTglYZ2at/AtMzraTTCN7BR2EZ+V5MzdWf3Y5U1ebYqgXzI6/Fo4XBf0gjW3wcPe9BqWa1
 Z+AMGGnzNMalF1FiuxiTPfzk+W4eAzY41fba51YRt+rqLWxsdQXIANmXOrtSEqz2Uov6xMnuoFd
 zfZWws1/o+8xvstwgDStB7+mng6lRpWCwCs5KcSzxZHQmjSFZbpfbgo8UPCivZtZCvHeGoNfidL
 Mq4RQsU6jXrUYaDWzUQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300050

Add GearVM-specific overrides for the Nord PCIe controllers and enable
the required SCMI power-domain providers to support PCIe controller
enablement on GearVM platforms.

Expand the soc@0 identity translation range to accommodate PCIe host
bridge resources that reside outside the currently covered address
space.

Enable PCIe0 and PCIe1 on the Nord RIDE platform.

Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
---
Note: The GearVM PCIe nodes override the nord.dtsi nodes in place. The
node names keep the unit address of the PARF register base from
nord.dtsi, while "reg" is replaced with the firmware-managed ECAM base,
so they no longer match. This triggers W=1 dtc simple_bus_reg warnings,
which are known and acknowledged.
---
 arch/arm64/boot/dts/qcom/nord-gearvm.dtsi | 48 +++++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/nord-ride.dts    | 16 +++++++++++
 arch/arm64/boot/dts/qcom/nord.dtsi        |  4 +--
 3 files changed, 66 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/nord-gearvm.dtsi b/arch/arm64/boot/dts/qcom/nord-gearvm.dtsi
index 5514f9a6f49f..b71f48e09d51 100644
--- a/arch/arm64/boot/dts/qcom/nord-gearvm.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord-gearvm.dtsi
@@ -2098,6 +2098,54 @@ &i2c20 {
 			     "perf";
 };
 
+&pcie0 {
+	/delete-property/ num-lanes;
+	/delete-property/ reg-names;
+
+	compatible = "qcom,nord-pcie-fw", "qcom,pcie-sa8255p";
+	reg = <0x50 0x00000000 0x0 0x10000000>;
+	ranges = <0x01000000 0x0 0x40000000 0x0 0x40000000 0x0 0x100000>,
+		 <0x02000000 0x0 0x40100000 0x0 0x40100000 0x0 0x7000000>,
+		 <0x43000000 0x50 0x10100000 0x50 0x10100000 0x8 0x00000000>;
+	power-domains = <&scmi5_pd 0>;
+};
+
+&pcie1 {
+	/delete-property/ num-lanes;
+	/delete-property/ reg-names;
+
+	compatible = "qcom,nord-pcie-fw", "qcom,pcie-sa8255p";
+	reg = <0x48 0x00000000 0x0 0x10000000>;
+	ranges = <0x01000000 0x0 0x50000000 0x0 0x50000000 0x0 0x100000>,
+		 <0x02000000 0x0 0x50100000 0x0 0x50100000 0x0 0x7000000>,
+		 <0x43000000 0x48 0x10100000 0x48 0x10100000 0x4 0x00000000>;
+	power-domains = <&scmi6_pd 0>;
+};
+
+&pcie2 {
+	/delete-property/ num-lanes;
+	/delete-property/ reg-names;
+
+	compatible = "qcom,nord-pcie-fw", "qcom,pcie-sa8255p";
+	reg = <0x40 0x00000000 0x0 0x10000000>;
+	ranges = <0x01000000 0x0 0x60000000 0x0 0x60000000 0x0 0x100000>,
+		 <0x02000000 0x0 0x60100000 0x0 0x60100000 0x0 0x7000000>,
+		 <0x43000000 0x40 0x10100000 0x40 0x10100000 0x4 0x00000000>;
+	power-domains = <&scmi32_pd 0>;
+};
+
+&pcie3 {
+	/delete-property/ num-lanes;
+	/delete-property/ reg-names;
+
+	compatible = "qcom,nord-pcie-fw", "qcom,pcie-sa8255p";
+	reg = <0x4 0x00000000 0x0 0x10000000>;
+	ranges = <0x01000000 0x0 0x70000000 0x0 0x70000000 0x0 0x100000>,
+		 <0x02000000 0x0 0x70100000 0x0 0x70100000 0x0 0x7000000>,
+		 <0x43000000 0x4 0x10100000 0x4 0x10100000 0x0 0x80000000>;
+	power-domains = <&scmi33_pd 0>;
+};
+
 &qupv3_0 {
 	compatible = "qcom,sa8797p-geni-se-qup",
 		     "qcom,sa8255p-geni-se-qup";
diff --git a/arch/arm64/boot/dts/qcom/nord-ride.dts b/arch/arm64/boot/dts/qcom/nord-ride.dts
index 1af4117d24d7..3892830cc58a 100644
--- a/arch/arm64/boot/dts/qcom/nord-ride.dts
+++ b/arch/arm64/boot/dts/qcom/nord-ride.dts
@@ -45,6 +45,14 @@ &scmi3 {
 	status = "okay";
 };
 
+&scmi5 {
+	status = "okay";
+};
+
+&scmi6 {
+	status = "okay";
+};
+
 &scmi9 {
 	status = "okay";
 };
@@ -241,6 +249,14 @@ trip1 {
 	};
 };
 
+&pcie0 {
+	status = "okay";
+};
+
+&pcie1 {
+	status = "okay";
+};
+
 &uart4 {
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index 56778dd444e4..1841cc651c63 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -1034,8 +1034,8 @@ soc: soc@0 {
 		compatible = "simple-bus";
 		#address-cells = <2>;
 		#size-cells = <2>;
-		dma-ranges = <0 0 0 0 0x10 0>;
-		ranges = <0 0 0 0 0x10 0>;
+		dma-ranges = <0 0 0 0 0x100 0>;
+		ranges = <0 0 0 0 0x100 0>;
 
 		gpi_dma2: dma-controller@800000 {
 			compatible = "qcom,nord-gpi-dma", "qcom,sm6350-gpi-dma";

-- 
2.43.0

