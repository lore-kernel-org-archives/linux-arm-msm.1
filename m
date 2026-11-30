Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796047924;
	b=gR+66IrTlo7WrKjVTskYhfsLTrdYDUPRIOXz05KFU7l+atgH+nARY8ppR2nxhRGW3kSY
	 LFcuA4L6suOpv2xmO2wRwPJCA1CbZzN3AXOt/NVC60/LHCI7wF0wLctKfTlpga6CPhrRS
	 pYkTzJtob2e1O04GI6FGPjd+UNh4WKTqeu0WBc5s35/15XgM4qYmpITBthGxiwlQ38nYj
	 BGOfAz6dSORv+pq3+NShPOuY4t6lM0bz10XFJk4mOC8Q7j5ctNu4w+2UWJMiJHif7RFw8
	 3oHJvJdVjxkLHVD7zH9Icu5w3RrB9oixfLx8oESPqR/10IBYU4yKXMPnNVOOuiG8q6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047924;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YpIE8coLkWlBPpUgrpc+x562DHBdGP5QcbIC8AOs0GE=;
	b=SrwpOiyAunQph/mBsTBKZP6fF85vBEhKaiJ+pZ2Rq+plBkKdMCjJODE+iAvA55GSH+0k
	 WQYukWpsRZ5qbSMybbBKX9DrlnpC1xzLwhu0O2nohURFIG5WlEGybYOXIVRmfKIADrzDu
	 k5Ws/CuWONFn8t3qJQWYVs+is6UpXOLvZFmptJdO+Y48YBiVzIG12Dcf6aYGchYmZbVms
	 MZ8NuEXMn4bET+RLCMH/nshp3fAHBLD65qfWBE6C3Ynd0qwbS43pyDzCrwnsWWHCD6aeA
	 MXjPkHHAg5SREWcMD57tWSQQwEP4klYYah5MbISPpYNA4uFUsu4uJgGjMQVGr2ncM9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="K1koHPD/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UIEZsBHN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49546606A327
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 14:12:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49546606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K1koHPD/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UIEZsBHN
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8H9K2763918
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 14:12:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=YpIE8coLkWlBPpUgrpc+x5
	62DHBdGP5QcbIC8AOs0GE=; b=K1koHPD/NxCOqk1DjibFKk6nc02K4AGLbZnwdu
	z5SAwzQCLzk6tdEXtmGDbgu5OTSghdPkf6cKjcYaCachrNOp95QOIG+8s2qoLU0+
	tY5XrQEfyjoXFw/sN78hgDs+WGjpJ/ZM7UZRTkDKcWstg/P8XE79k3bm/sCsA8ta
	c62DJTzz6+2fnvZSGIytVR4sYoxBTZqFQNbhDSs88mpht+Lqu4O4mqKgPByhjpPf
	9ZxyUJQPqHvnYxmChtUl7BogZkP/m1VDSwe4Sjq/tS0yYQtQ0wrWs2glBynBT2Mi
	wjvtEjYR2arO+8OJxnodEXJbL1M82WZI8r5xub90r4im944A==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndsc6x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 14:12:03 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3869865a304so10799046eec.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 06:12:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796047923; x=1796652723; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YpIE8coLkWlBPpUgrpc+x562DHBdGP5QcbIC8AOs0GE=;
        b=UIEZsBHNN5ZrPtoKaGWV+fnivvapt4yi6wfePt43nv4GnWotjl8Za6R5rIgwEJNaSG
         pQntRKqviQO9CQpHm6nBIqMViDSFh16freO7w3FfvwAmH/+ZYf1c6Nt4DFVBr1qWWnE4
         EU/2poUfB9LFZryTgep8T/cZeUykdQ0nVdsy7lxn4/e+DlmB2HFH9LeUlWXJDvy+80ey
         pCf2fInpGEbPp3m2pd+sm/rn7TU1a7sDo9fGztlKewc4InOHDR+GOXJ17nae6M3gWNIb
         5wzuECEka0sr3cQSbxYHVdyYheV7uKZZ1ZmU+ev2TRxgr0gpiU0Myd5h8HaFQT2OEqxn
         g8iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796047923; x=1796652723;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YpIE8coLkWlBPpUgrpc+x562DHBdGP5QcbIC8AOs0GE=;
        b=EI3ugkaOMHuRXlztr3xI9TP3ayTCLCw+0t623pdCbjaeO1OQF4APzFlGkrA8guT3AV
         JX38uMmjlVKQaPpJua7OCKTzDGkuiEq/PuLhrWXvCZ16wYI1d8RhsJbQy+P688Otl9le
         pdYd+qF1jN4OVgMg+P3oA7902rDmzfyaQjp2M6NhSZHfaDun0R5AaEpf5gh/wa0r/mIp
         vUF4AxzBkf0hK33hZHM+ZuaX5k+tLyOiTr5Ku8xoHbspmy27ltk95+gFA03DKbnTdMKN
         xJ3rJYlZd6WY5tJvVfm2DhF55+pviZIrhdleBBOIL8SIPn0JJfq3D1wBRUHP37Im+OXd
         Km0g==
X-Gm-Message-State: APuU4Z8YuRjHncSEIrzas16BcSHyLzLKnACp48DdgTXjhhgB1j21Bqwe
	WjY2LjAMIKP+hB8ezjX0wlSGHi2ZRqQICCKdfXf8YMaMVeat07XPA3RPMnlQa3wP3yvXf9akaUI
	+LgsNTPWO1CsdoBkk7HBslojziiOlwkAMGMFDCe7dVKtMcmsLNZ9eAVWJvHh0PcqbwxFp
X-Gm-Gg: AZFdTZehqSTgyL3RTwNvJI0GztzPoCLsKv8ztd2SzcN0BpEnGxa3s1WjjjEHqi5wAjh
	1oLPkiqXnQhLRuOnYeqA49KBDYSGAvUcahoyH6KcvF2wNClbBxQmteF8umW+C9kvdDvCLsKp9ZH
	5ybMt9VHo3P1yxyIvH+qJfCSY/OuBtg5dMxwyl09NGaGGYZG/iW0d7sR6lZSmx/uVBZBjLsTOzJ
	Wgay8sCT+nt9lEsatZKj5NSGE52m/Y3W2zHPz80FJcVwFvezW8n+duv+6eCeVKYXLOaGmMzB9z5
	gtR7CWkf2UNp+yYKMA+rJvqvP89kXx8omorl70HgodNjN59NYQWx2AfxeLiv1YVhBu6lV2UK58d
	3sLOBIV+/lnasK2l5V3Vt7jtIza5VfM+tQ75sRK7ctDSYTxG93RlWdG7CKrZES88LzE0iLwmwGp
	A=
X-Received: by 2002:a05:7300:5994:b0:386:a915:8b97 with SMTP id 5a478bee46e88-386a9158dcamr31660593eec.27.1796047922664;
        Mon, 30 Nov 2026 06:12:02 -0800 (PST)
X-Received: by 2002:a05:7300:5994:b0:386:a915:8b97 with SMTP id 5a478bee46e88-386a9158dcamr31660535eec.27.1796047921966;
        Mon, 30 Nov 2026 06:12:01 -0800 (PST)
Received: from [10.213.101.15] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm27226504eec.4.2026.11.30.06.11.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:12:01 -0800 (PST)
From: Pradeep P V K <pradeep.pragallapati@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 19:41:52 +0530
Subject: [PATCH v2] arm64: dts: qcom: mahua-qcb: Enable UFS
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
Message-Id: <20261130-mahua-qcb-ufs-changes-v2-1-35d6b0650d23@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIACeEDWsC/4WNTQ6CMBCFr0Jm7RDaaJu68h6GRWkHaSJUOpZoC
 He34gHcvOR7eT8rMKVADOdqhURL4BCnAvJQgRvsdCMMvjDIRiohpMHRDtni7DrMPeMvw2hcR9o
 2jfQnD6X7SNSH1757bQsPgZ8xvfebRXzdf4uLQIFaK2u8MkTqeInM9Zzt3cVxrItAu23bB8/m1
 qnBAAAA
X-Change-ID: 20261129-mahua-qcb-ufs-changes-9cbe7a002d5d
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        nitin.rawat@oss.qualcomm.com,
        Pradeep P V K <pradeep.pragallapati@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796047917; l=3144;
 i=pradeep.pragallapati@oss.qualcomm.com; s=20260911;
 h=from:subject:message-id; bh=LR/0ZXCzPSDEdTPPIcrRCCiAbCiSym8GTi4YrqIRtMg=;
 b=LOTV7j+ezyLoiTIbPZS5mgyjtNUlH3vMz3WsZdJw8EEKHO5wga3BFMXToUXWbpz0tS5zjx2dB
 NQdJnamgOPtCGmO/GGGOFxXrC7QTRtyqi6XctTkQAhkLPZ11JeLXazZ
X-Developer-Key: i=pradeep.pragallapati@oss.qualcomm.com; a=ed25519;
 pk=uyRUsge8nQMwf3iW/e/o0U8z9nWLCMm1MGKxEftztic=
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0d8433 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=k9jzdvGWDvutgEp3ezQA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: fL32YYr73IvLfS9Wo4oIburMhjFIwEuV
X-Proofpoint-ORIG-GUID: fL32YYr73IvLfS9Wo4oIburMhjFIwEuV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1NiBTYWx0ZWRfX8LH7H6ptqTPs
 ue11ve75SM7GtSY6vKyGun7IkL00QCj+51sDfgQjMeHP0qMGMV/+mT+IFNmU9S6/GHrYjyh9kke
 ai9Z3FmyLEDXro5op8H53hHVLGze0Ek=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1NiBTYWx0ZWRfX82dvlyDp9+fE
 0i/C1JNKfM0k+we7/pjSIh4QmGdZOJ8OLYFt/flRRdMxB29XkQGCqJG2Vb2CQXywEcebcQ3to4H
 O7EKZ7bro24aOSQ0YXWt5AG2YEsKej4S+uO1iD3xrwgxpbCaiQqOY9fkcWeoMtI3qGpMz9RA8cM
 pGYRHSlzaE6NF6oZuyH/cWmzM8tbcRcK1swolmx1UE1pGd3QBIEfZe6M3Xr4TbTvcCbwZ6guErx
 apf49Gp19x5ygTDIiPC6CDCT8zGSaNSfYKZMNb7/Gth6TZqyP9Lp5fDHUi6IxHZ0GDPr/HTVCsD
 W9obkzeo6M9FS4YfjET87SeiCRxq7v6DdZubhbtVJY+MdMVYqfSRuxo7isBb1rC/AUWZS3QQuSy
 6wQ3zDAJgxMmWToTOcQp0P2PK0LAHXD9zbGwKfGSZB7kyfvrvO32Ck37k/r4irXzB5l8L5/vcu+
 3/HWxH1TWWlDuNiUPcw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300056

Mahua reuses the Glymur UFS configuration without any changes.
Move the UFS controller and UFS PHY nodes from glymur-qcb.dts to
glymur-qcb.dtsi so they can be shared by both Glymur and Mahua QCB
platforms. Also update the UFS PHY handle for the symbol clocks in
the GCC node.

Signed-off-by: Pradeep P V K <pradeep.pragallapati@oss.qualcomm.com>
---
Changes in v2:
- Move UFS and UFS PHY nodes from glymur-qcb.dts to glymur-qcb.dtsi [Konrad, sashiko-bot]
- Update the commit message to reflect mahua.dtsi change [sashiko-bot]
- Link to v1: https://lore.kernel.org/r/20261129-mahua-qcb-ufs-changes-v1-1-776a9d69ee64@oss.qualcomm.com
---
 arch/arm64/boot/dts/qcom/glymur-qcb.dts  | 18 ------------------
 arch/arm64/boot/dts/qcom/glymur-qcb.dtsi | 18 ++++++++++++++++++
 arch/arm64/boot/dts/qcom/mahua.dtsi      |  6 +++---
 3 files changed, 21 insertions(+), 21 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/glymur-qcb.dts b/arch/arm64/boot/dts/qcom/glymur-qcb.dts
index 3242f8ffbba5..42eca6c7db07 100644
--- a/arch/arm64/boot/dts/qcom/glymur-qcb.dts
+++ b/arch/arm64/boot/dts/qcom/glymur-qcb.dts
@@ -12,21 +12,3 @@ / {
 	model = "Qualcomm Technologies, Inc. Glymur QCB";
 	compatible = "qcom,glymur-qcb", "qcom,glymur";
 };
-
-&ufs_mem_hc {
-	reset-gpios = <&tlmm 250 GPIO_ACTIVE_LOW>;
-
-	vcc-supply = <&vreg_l17b0>;
-	vcc-max-microamp = <1200000>;
-	vccq-supply = <&vreg_l12b0>;
-	vccq-max-microamp = <1200000>;
-
-	status = "okay";
-};
-
-&ufs_mem_phy {
-	vdda-phy-supply = <&vreg_l1c1>;
-	vdda-pll-supply = <&vreg_l4f1>;
-
-	status = "okay";
-};
diff --git a/arch/arm64/boot/dts/qcom/glymur-qcb.dtsi b/arch/arm64/boot/dts/qcom/glymur-qcb.dtsi
index 7173ab5bbeba..b3f0883ea009 100644
--- a/arch/arm64/boot/dts/qcom/glymur-qcb.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur-qcb.dtsi
@@ -472,3 +472,21 @@ bluetooth {
 		vddrfa1p8-supply = <&vreg_pmu_rfa_1p8>;
 	};
 };
+
+&ufs_mem_hc {
+	reset-gpios = <&tlmm 250 GPIO_ACTIVE_LOW>;
+
+	vcc-supply = <&vreg_l17b0>;
+	vcc-max-microamp = <1200000>;
+	vccq-supply = <&vreg_l12b0>;
+	vccq-max-microamp = <1200000>;
+
+	status = "okay";
+};
+
+&ufs_mem_phy {
+	vdda-phy-supply = <&vreg_l1c1>;
+	vdda-pll-supply = <&vreg_l4f1>;
+
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/qcom/mahua.dtsi b/arch/arm64/boot/dts/qcom/mahua.dtsi
index e7141f8c9e0d..9478a0b5f178 100644
--- a/arch/arm64/boot/dts/qcom/mahua.dtsi
+++ b/arch/arm64/boot/dts/qcom/mahua.dtsi
@@ -122,9 +122,9 @@ &gcc {
 		 <0>,				/* QUSB4 1 PHY RX 1 */
 		 <0>,				/* QUSB4 2 PHY RX 0 */
 		 <0>,				/* QUSB4 2 PHY RX 1 */
-		 <0>,				/* UFS PHY RX Symbol 0 */
-		 <0>,				/* UFS PHY RX Symbol 1 */
-		 <0>,				/* UFS PHY TX Symbol 0 */
+		 <&ufs_mem_phy 0>,
+		 <&ufs_mem_phy 1>,
+		 <&ufs_mem_phy 2>,
 		 <&usb_0_qmpphy QMP_USB43DP_USB3_PIPE_CLK>,
 		 <&usb_1_qmpphy QMP_USB43DP_USB3_PIPE_CLK>,
 		 <&usb_2_qmpphy QMP_USB43DP_USB3_PIPE_CLK>,

---
base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
change-id: 20261129-mahua-qcb-ufs-changes-9cbe7a002d5d

Best regards,
-- 
Pradeep P V K <pradeep.pragallapati@oss.qualcomm.com>

