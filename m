Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004611;
	b=Uubn4b6/ykOB4O0PTcWWXE53M/P4PRvC6tIDmBu+3WhNd6oM/g0EwBrV+xWPS0E9fOJF
	 S1XYPuFEjWUhKmk+kz4N1rDbbxw8qn4xk94KkpprnEc5QWCktIEpGK4rS+0MteEUxeNLC
	 pq9IgspTSVFv6UEiFuH4I9yzZvS8htdXn/gYWroO4MAswAWRRhUt9nrcatOYDFZr8zGUw
	 tT9HjNumJFfsV95ArCSgdZUg7xi/kyk+xz2oICyUeqsEYCQQt3Ub+wTud+8nwVYdpBFyQ
	 y0+YSXZ6bCGS3RC8UfNGWgc9IWQ6MnmezlrWCaUow+cZSSmaHxCa5NPRnXXIEQbN0ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004611;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=LEhn5VspnqvfMxYYUZI7oCl50mugU49mB/8PEfjxYFU=;
	b=XY0vNdxMtvnh6XPu6xtRYT+I+cCjlM7X/CHrQup0uqWUTtRrEi08IBkTRBhl+KuZ+3Q8
	 8WtTzGDNkcyvTsFc/6zpoAPCc6zupN3EBB9fWdSQSCgl0/mgdvGro/9azvf3y8JQtgNza
	 lQLv7frs3gyuqt/tbGxiTBGEwWYK0/kDDF2kBM0NBjQHqjm+GMLs6RcP6EPwNEcnm8uM9
	 RHy9/UMi2EfDjRgrIkfcMHPbbcmvvhQfPfdzYIxkHKYe86gqNc1AQZcTv6UIeQU56/KWi
	 g2pG/b/k5GjN+qrjBfk4V/FxKJGfqFBAgmSLihJfuRq3s9yU9Sevb7727h04wV2596Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SBJLY7mw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BqW9ciHm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74601606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74601606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SBJLY7mw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BqW9ciHm
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41K7q1584859
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LEhn5VspnqvfMxYYUZI7oCl50mugU49mB/8PEfjxYFU=; b=SBJLY7mwwFXFn6v/
	xQpyxYbxv0aBR/SkvfRQMAWvsHXV4000+uz14lvQbbdEFjR1v0OPEVYi+OiGHjRD
	UlD8puENQCTcNkHLA0i2nT41Rbfd7T4r0Vj9te2VWV37pETf5+urzudf0e4fhWEk
	bzLQdJzak1aLYrKow72SLszgt5N+CaufxTnp8DWXKErRT2Gy9rLs00D7iVI0FtbW
	c1JMJCEdc5uRPsnG3w2Z59bckuhCoDDp82oHYWgavus7C96RmEILluGnzpuANrDm
	imV2ag53q63pnD1Wb/+SA3FQGFb2H9XtrKozrLLmb2EdYOi07THZaenTlKMUOG+x
	W13BZA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqwaca7qj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:30 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38aa8523538so1534892eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 21:43:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798004610; x=1798609410; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LEhn5VspnqvfMxYYUZI7oCl50mugU49mB/8PEfjxYFU=;
        b=BqW9ciHmvGpj1+Z8LQe6vQuRqDQxBNO1tuTgDJ3KJU9ike6eR1WOBjBr3QakVxinQX
         ALb8yNotWQg52CJgk3iEYRCEdKTm8pqd9Ft8Yi3UHRJYz2SxmyVDC0IdLwo+z/t/qj4u
         TnIEBq8N6ejml/N5gOFuTK01UyuiVeIix+GjTdaJQKfjEDDBKIYaySzcspidMt1EkOZ1
         SE0lRX3CD64PrjynU1rjza/3JIjXjc1Oy3LIGWCx/SyeLXQxA2VHNNtb7RPwkaxpc81C
         9YmU4IAho3tY0gQoQcvd3uX/creWsTI5p4+zoXely3eoMuY5jvNB49ecJ+XKjkrkBv1O
         3/4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004610; x=1798609410;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LEhn5VspnqvfMxYYUZI7oCl50mugU49mB/8PEfjxYFU=;
        b=rnbw332DPP9UR9VxMubI/vxJshdgYbopUmV72F3YiIjaZkeI3pcgzRI+9XJt7ynXT0
         SRXXG1YxOLOrp4VSxhyo6ZmmOMP8KL6XjKu5vCsU8z2FZK2/O7Zc5iMV+57ghSZV8S/O
         PTQP8Opnrx7RZpfxRXZ0dnFf85g3Y4FNN5MV4DtVSBQeEGR6To2AbVLN5cuBM7Pezvdb
         +xr0OoP4QNrpili4En6IBE5jLN11XCThOuU8cZLFnBxZioqj1qSlklvuU1rq7C6V/xxP
         pGHyd6tqxR5ViTFCjudoFNwh4Wh0/F5x411okTiu+qgJBSKUDWXWAIUa7zwBwYR1PqnA
         +Xxg==
X-Gm-Message-State: AB4q+uFQ/gbwgk/BawV/9z84Vy8VkTMiY7gkBBvshKTysCeZoGAOqbPY
	hQhuQk7ksgwl7JsegSrj4IAF4BhRbi/FbxnXYYGx33ntyqPMCQGJOqAsihWtlKQ3cgwM3EPShdw
	G+Jc2vcaPmcs3lroYYwky0xbq7XVGBAXO25/s2hBKYZnwY3VunwpA9HrVuRVJeWijZV83
X-Gm-Gg: AZFdTZcuVhX9T2b5U7vWriB65HO/F7AXcwbR+QVaGzaq92Pc2TnNZ/RlG7RexGNDK+Q
	qf2r7TmsG9tO4yRpo1mPCy6ZoC/llh3l1SnPXsZjRSru8yHWm4+7xhwcoQdZyOll1m00d/dnd7R
	4rDPD4IpTlgv8FjzA/xEgRa+BHLxBCZ+bRYkXGIe8DtmJVqHoJDT8E3203mIKtQHYfCMX7Vpkee
	lqdJIm5/B2e7ujWXSbVwXoMHMnaGQOxKLBtC7ZeJB7Pzbt+l+EvHPDRg3OLn+sUBTHvA2ln3Mal
	qEJffaHpWdlb0cJBOOz1lez7JjMrtznQ760RgnlSyKiR0oy1jugrgoc9wjfpJiFRt5meXx3gBCP
	9mrNI5XYYmbIe2wEF3krs9+0zIxqXCpMw+ZWVtl8tclY+GYFk53+HzCpVYLdqJofoRh48Pd0WDN
	ugJ46SALw6Woobo1fAn7Y=
X-Received: by 2002:a05:7300:8c2c:b0:383:f646:9feb with SMTP id 5a478bee46e88-38b181e6c60mr5659890eec.2.1798004609849;
        Tue, 22 Dec 2026 21:43:29 -0800 (PST)
X-Received: by 2002:a05:7300:8c2c:b0:383:f646:9feb with SMTP id 5a478bee46e88-38b181e6c60mr5659843eec.2.1798004609110;
        Tue, 22 Dec 2026 21:43:29 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm39193983eec.1.2026.12.22.21.43.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:43:28 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 11:12:54 +0530
Subject: [PATCH 09/22] arm64: dts: qcom: sar2130p: Add OPP tables for PCIe
 controllers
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
Message-Id: <20261223-qcom_pcie_opp-v1-9-972210baf487@oss.qualcomm.com>
References: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
In-Reply-To: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, mani@kernel.org,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798004571; l=4367;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=W9pTKJmecsjAWu5j9ug/hYS2V1xPcHr7p32tu9WX2Bk=;
 b=/vp+aAuCI0OjN0lfAdCR3aYs7BBcWgKNGE3IwQiun573EKuzau73TV3S/MZee5xI9AzT9G+iq
 v3nPRiUkVokCuqDHxY6STiG5J29CYxAdVXL0sWTmZa+PPidzxiiLcFo
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: Apeot1ipSVS1g4g9qJlojbsrCQ0l5rYE
X-Authority-Analysis: v=2.4 cv=dqZOmFg4 c=1 sm=1 tr=0 ts=6b2b5f82 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=xTuWgevKKEmUOcCBws0A:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX4IJHEKYgcS35
 6e28fmFpRoA3k0QUeeJ54JZhIwiQ8rPnWJw++QgAe3kh4nKp/BjkV4PqvXaHnJqeK+BsOvZMJYS
 RcV6C6sH2N4C4KMX48fpLv745E3MLqpWAuqbVkaOEd42Mb6MsZGOeDMMOEyJ+/wVfuhPfygN8E4
 1Vc+kjwCSy+cEszc0/8ma6233CPalBx08h/bXjJoj23dXz1O4x9HKmG1M9gMVEdXV58ahmT3DR6
 QpXUTAo83jz27+g3HO9syBW2GDesefZNsfX5aLZKEEN7C4PeHrGa12UfBzQV2OCLxi1equ9sQnO
 J7sNQBR/uVhSxjp7moLnhpTcC7rfBuQWhyi56n2gMRo+IHXUL1VnErb7oGhunDSi9dzqEqy1TKO
 lF1b8jJMNLT0n4bdsm4HWHMLOsSAXHiaZPXkUKoFDwYCE3aFVu3QRFy6Zx6WHM8390mz0C/J0Ca
 /5iOCLUbxLMm8d3riYw==
X-Proofpoint-ORIG-GUID: Apeot1ipSVS1g4g9qJlojbsrCQ0l5rYE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX+uEfaVxKwf8c
 24D4iCJbhs+3lh/0kulotzxHtgf7/RqWPYNBD9b78QHZmy/rmfdk5pKxEfJdGMzCZPAuSXfdt3E
 59hUq3ENKjXrUfq5GFYqugbTQdI0BD4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 adultscore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230020

Add Operating Performance Points (OPP) tables for the PCIe controllers
on SAR2130P to describe the supported link speeds and widths along with
their corresponding power domain performance states and interconnect
bandwidth requirements.

These tables allow the PCIe controllers to scale their power and
interconnect bandwidth requirements based on the negotiated link speed
and width.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sar2130p.dtsi | 108 +++++++++++++++++++++++++++++++++
 1 file changed, 108 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sar2130p.dtsi b/arch/arm64/boot/dts/qcom/sar2130p.dtsi
index cc4077005e66..f30bfb7ddafc 100644
--- a/arch/arm64/boot/dts/qcom/sar2130p.dtsi
+++ b/arch/arm64/boot/dts/qcom/sar2130p.dtsi
@@ -1283,6 +1283,8 @@ pcie0: pcie@1c00000 {
 			linux,pci-domain = <0>;
 			num-lanes = <2>;
 
+			operating-points-v2 = <&pcie0_opp_table>;
+
 			interrupts = <GIC_SPI 141 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 142 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 143 IRQ_TYPE_LEVEL_HIGH>,
@@ -1339,6 +1341,58 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
 
 			status = "disabled";
 
+			pcie0_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				/* 2.5 GT/s x1 */
+				opp-2500000-1 {
+					opp-hz = /bits/ 64 <2500000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <250000 1>;
+					opp-level = <1>;
+				};
+
+				/* 2.5 GT/s x2 */
+				opp-5000000-1 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <1>;
+				};
+
+				/* 5.0 GT/s x1 */
+				opp-5000000-2 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <2>;
+				};
+
+				/* 5.0 GT/s x2 */
+				opp-10000000-2 {
+					opp-hz = /bits/ 64 <10000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <1000000 1>;
+					opp-level = <2>;
+				};
+
+				/* 8.0 GT/s x1 */
+				opp-8000000-3 {
+					opp-hz = /bits/ 64 <8000000>;
+					required-opps = <&rpmhpd_opp_svs>;
+					opp-peak-kBps = <984500 1>;
+					opp-level = <3>;
+				};
+
+				/* 8.0 GT/s x2 */
+				opp-16000000-3 {
+					opp-hz = /bits/ 64 <16000000>;
+					required-opps = <&rpmhpd_opp_svs>;
+					opp-peak-kBps = <1969000 1>;
+					opp-level = <3>;
+				};
+			};
+
 			pcieport0: pcie@0 {
 				device_type = "pci";
 				reg = <0x0 0x0 0x0 0x0 0x0>;
@@ -1401,6 +1455,8 @@ pcie1: pcie@1c08000 {
 			linux,pci-domain = <1>;
 			num-lanes = <2>;
 
+			operating-points-v2 = <&pcie1_opp_table>;
+
 			interrupts = <GIC_SPI 307 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 308 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 309 IRQ_TYPE_LEVEL_HIGH>,
@@ -1465,6 +1521,58 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
 
 			status = "disabled";
 
+			pcie1_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				/* 2.5 GT/s x1 */
+				opp-2500000-1 {
+					opp-hz = /bits/ 64 <2500000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <250000 1>;
+					opp-level = <1>;
+				};
+
+				/* 2.5 GT/s x2 */
+				opp-5000000-1 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <1>;
+				};
+
+				/* 5.0 GT/s x1 */
+				opp-5000000-2 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <2>;
+				};
+
+				/* 5.0 GT/s x2 */
+				opp-10000000-2 {
+					opp-hz = /bits/ 64 <10000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <1000000 1>;
+					opp-level = <2>;
+				};
+
+				/* 8.0 GT/s x1 */
+				opp-8000000-3 {
+					opp-hz = /bits/ 64 <8000000>;
+					required-opps = <&rpmhpd_opp_svs>;
+					opp-peak-kBps = <984500 1>;
+					opp-level = <3>;
+				};
+
+				/* 8.0 GT/s x2 */
+				opp-16000000-3 {
+					opp-hz = /bits/ 64 <16000000>;
+					required-opps = <&rpmhpd_opp_svs>;
+					opp-peak-kBps = <1969000 1>;
+					opp-level = <3>;
+				};
+			};
+
 			pcie1_port0: pcie@0 {
 				device_type = "pci";
 				reg = <0x0 0x0 0x0 0x0 0x0>;

-- 
2.34.1

