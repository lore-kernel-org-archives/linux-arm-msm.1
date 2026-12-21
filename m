Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871750;
	b=BiJacLyQHw+BG/oESAOf3Z+1riwvvRKwPLKHRm3vPeL+NusqYvBVaWEXC5frbxW4MIqA
	 nO4f8p/SlvSqeoCvolf12pYNqv51AAdrQFWfR0/3Cn2IewfK3GpnxfNCgmUJzaCzKW0g6
	 ZdeBrJf+wDgBDxJj0Q9uL4p3iMSka82HvnL3GgJVJsgHIt4hKN06hHfC3rFXTnzHn0x7/
	 ICaTCsGFhSU0fUGuBgfJgchW1HaDN+vSU1f2lvnHmADx4l27vEqT7tKAo4neJT0Jc7UyT
	 r1q/Ir/rHYtADpmCGxbuCaTp98Nr/9FM7NOTVaDlG77tIuArqdIcEbuR+/od30yUdlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871750;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FeEFvqx8DbujDNxjJKvHhCRxokIsJzkLgQdFE4FRhJA=;
	b=wt5+XGzEkYrmYVAi4SAUdpHy3dnsLaz1BjRHXpbUCJLzKZU3V2PlPkw7xgbLEbgMQ+SI
	 VI4gxo0lNDakAEsS0h+TNJH0M6eVKPKZWPEE135AG0yE44RNt0keMb1q5fx17R+QA6x+0
	 lJsioWTJDQwWOmZ8f17FZShwjZrd6OMbFpLZ4hndldNgLsj4SsBYV7V44N1XemtP4kdYn
	 wXZp3FX3QJh0ozizefg3k//AF9qQWjjgtxuu/tVnUv213Xw0QXQg8BIIuT9RXvPYP7ucR
	 3IuQlVhuTWOVvNOUSsnzkt5SjimSQdzdb/12LnppxVhnvh62D9WSETAGU94xsX4x2wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BxUqxCYK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PvmYsv8f;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E8DF606A333
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 16:49:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E8DF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BxUqxCYK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PvmYsv8f
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFQbw73455393
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 16:49:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FeEFvqx8DbujDNxjJKvHhCRxokIsJzkLgQdFE4FRhJA=; b=BxUqxCYKAa1edmgh
	dFJsPoB10kRypJzUBn382URmMcyvu/2GBtB2Gm+dwuYpyy1orak2N8kPpJI0wWTV
	hAOAZNU5QawxD/pQEQREJLIhXzQ7uP7fhVU7rYngJPF2aDCr1hewWbmsvMiinYZx
	O7m10CDbIpbd9x/66jaBtQGV7XfX70dz52fddFKBXoX0Aa5uoUKwl2WLXS/Q3/8j
	77JJ4LfNQK2EjgvCvYGE4fyoa/0zRz5sY/KrZRW0kXbdBLRMlP1NdcpSpfvp8e5z
	6KlAXlB9as1S1LmZyP4S1CfsK7OdDWiSdbOHyMoPh1pmNtENS58SfPnX+0xmRycg
	d/1RFA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jt1ks-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 16:49:08 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f7622d0c71so2701615ad.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 08:49:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797871748; x=1798476548; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FeEFvqx8DbujDNxjJKvHhCRxokIsJzkLgQdFE4FRhJA=;
        b=PvmYsv8fiWu9QV/AmbiY/i3PLZHtIhj7DW8WMIttHpkkyPNGPQgxc9WbWnTA/kcYDj
         9tfqdO3TLTP/gHX8h6yhpuvDI3lDqexo4gvu+pVUyj8au4Hj/h57U6pX+tyFSc6mn4i0
         TiItuAlbcNu3O1juJ+hgcfvlBrHHbNFnMXKuVnQpihQa6vRP7IVQNUJHxpft9+Qvi1Lo
         wNIGwp7qdGK4+JjAHTUWDiN/dnp+4lXZOruH76NcjCWt7VRnchLJU604RLw//4rdKdvK
         FSJN5XTP4xpQ+zkIkS1e4lUbL6wvaX7CpqCoGT8ggpCSfs5VjpzpPKxtvgiNyNLuQSA9
         xEMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871748; x=1798476548;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FeEFvqx8DbujDNxjJKvHhCRxokIsJzkLgQdFE4FRhJA=;
        b=hEFkecUzwSj2UuV+DxK7Pz9aLJ1ZZqJ0kA0HeG60C0dkkmNY+oyzFVNepH5lGvXn3T
         Yl3J/hq8tutgOu0a4NG454yjbLNj+LtoEiuf7XDgtNbS3XuYnJKUr6egwGPVgjIDPtJc
         fBFuDYhAg398nLXQUXGm+sgSRPKH8H/8wE+6k8J/2Wg2794srBKv+sLHVoHM2oy/t/w7
         0I60B+nt3w78a0etDBWJBD+GtnF9O31w/8V9OAkWuS3jRtfscSRxImkq4AW8TKPdOhOl
         v8klfrvM67nVKQCnkeiOaAJCLKznJ4WE3VJ7yJnCEN5VYDLvivx2bh54c0ArvgHUJr/9
         5zpA==
X-Forwarded-Encrypted: i=1; AL+hErEkENKHq1L+Fx0/Jew3w7QOoqRjB9O7KdKO3+d3gwB9lK0A/l1BK21QIIjMkRbVc1fpUQkOeol1ykODJafj@vger.kernel.org
X-Gm-Message-State: AB4q+uF4H80b/DMcJls7zPM1gRulWCOiu5JyqocABfrWjG8wbXApzLF+
	YNYOGzI+U/mw+HfejoIOjBJWVV25YnyJSAC3Betl4QdHi11a1v88pgFHxbrAmpCuefCQ90hh5MR
	paSwn/m/OW1KvZfp1VwR/E3oUsAHusdKCkkuwjlrIRwl45CKhs5uzBRIV0gb8FGqHDJdP
X-Gm-Gg: AZFdTZfOLCuB6ZqBx4Y+vnmf1P4QG46NeRDEyrwh7cgV9FgsKlL/A3lKsxD77aWZKKG
	nE2BYGmoBWys1bhpcgj7n77jrYH6uSLLjf+Z43Q0F2MoVMIkHiMqMvX1nmVJgSyn6nk5tej1PUS
	cMBpxo7SuNvzVvaKRS1XScItqyp4DXWxDjY33Ycfnd06RzDaj5XrS8Ku1dCRUS2ertGj5Je9LsC
	YJRYuAj8+6hieta0I/lATRDPa7gajv/wJ3nblvl7Xi2N4tv0l+KDHNv809i2r4keWV31u6iRCxa
	9X3v7gC2c9d8Jxyv+1Q2o4ExlLJom41ipSXpNolQSW0IyLe/Xy98pIk2yZysLKNNw24HvEYewxR
	yxesEl2UDum1PIxEY8yKQdgVp/SfZHTBIgk2s3dt6R5X0W/Ax1QtB4e9cKim/Yt7OvAMAsAGP/T
	Z2+morLOZO0F8VFqw9pQ==
X-Received: by 2002:a17:903:98f:b0:2ef:e864:e0fd with SMTP id d9443c01a7336-2f58cb3020bmr55761135ad.5.1797871748089;
        Mon, 21 Dec 2026 08:49:08 -0800 (PST)
X-Received: by 2002:a17:903:98f:b0:2ef:e864:e0fd with SMTP id d9443c01a7336-2f58cb3020bmr55761015ad.5.1797871747567;
        Mon, 21 Dec 2026 08:49:07 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ff7bfsm48988945ad.37.2026.12.21.08.49.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:49:07 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 22:18:43 +0530
Subject: [PATCH v6 3/3] arm64: dts: qcom: nord: Enable PCIe controllers for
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
Message-Id: <20261221-nord-pcie-fw-dt-v6-3-373b2dc73f48@oss.qualcomm.com>
References: <20261221-nord-pcie-fw-dt-v6-0-373b2dc73f48@oss.qualcomm.com>
In-Reply-To: <20261221-nord-pcie-fw-dt-v6-0-373b2dc73f48@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>,
        Rama Krishna <rama.krishna@oss.qualcomm.com>,
        Nitesh Gupta <nitesh.gupta@oss.qualcomm.com>,
        Ayiluri Naga Rashmi <ayiluri.rashmi@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797871724; l=4624;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=1Uv070F6oNCi4l0ZUTmnZacpkOd9yojyCmbLbgLzLUc=;
 b=TWIgX2uIkfbl4AAF+br8wRhsRghafEIKSjhcOK2wldiz/Xkuzs1E+Kr+Ve6Xqw7o1MLApWj8G
 r5d6v5fsy9iB6Yz7a54UOQ/Pxs/OahHAl6zW2EFMSz1U9ycdIBfhynQ
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-GUID: 7Txxw3udDycpsi012OxKR0SM_f6dXuHb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MCBTYWx0ZWRfX9o+bmVuw5tDF
 6fUMiz2G6/7eXECW0qX72kPjCwkvmQ4VT8Nm4gxlBfo7tlob9i9IlWtXI3TjTfOSTOX6DWEkd/g
 RfMW2BbilB6wU50FADVnNNUfA4XFDDc=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b295884 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=d-EAOaGyia6xhvSxxZ0A:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: 7Txxw3udDycpsi012OxKR0SM_f6dXuHb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MCBTYWx0ZWRfX+TNSldpNK6dg
 uMJtsjkYNSRYkaNU6adZnbyG0nBEjxNDRhrLdArUtMs76p4Yp1bIRRK2lv2qi76c5Z7eno37MzO
 iLKDnQsTNJED66YhdjrZYzwiotPgYsyw3lZlXO4aZZ6tOxTKx3PYikmhW7r9tOkYSnj4WE4sYbE
 4qXK5Z41vAVCb6ttxzpHXoVYk7HrGRLTWhnoLOu/vjplvjbEKQJwV9djY68USGOSnK+sT8Iy02Q
 oYWZqk74g+D8DmhRO7ha07jDjKnxzENH/ImocEeJ92DLaTzGjPynybA4pV0rDO8vNbr2LU1m+5R
 PUU+qCZHuqL+JE51glaySCsQ8KtH8bM5IbQlgViw5Y+ocI9lpIIHXtynVifn8u9XpuJJbzvAYzB
 utaXPcmEq4oOL9iirNTR4AsmMlZ5JK6VgS4sq4SwbhI/Xpa1eBTksu6TNjpng7aPApQ9SzZZh0K
 vl2MeQ+YWS6qHBLWENA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210040

Add GearVM-specific overrides for the Nord PCIe controllers and enable
the required SCMI power-domains to support PCIe controller enablement
on GearVM platforms.

Add a 64-bit prefetchable memory window to the PCIe ranges in
nord.dtsi, shared by both the embedded and GearVM variants.

Enable PCIe0 and PCIe1 on the Nord RIDE platform.

Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
---
Note: The GearVM PCIe nodes override the nord.dtsi nodes in place. The
node names keep the unit address of the PARF register base from
nord.dtsi, while "reg" is replaced with the firmware-managed ECAM base,
so they no longer match. This triggers W=1 dtc simple_bus_reg warnings,
which are known and acknowledged.
---
 arch/arm64/boot/dts/qcom/nord-gearvm.dtsi | 36 +++++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/nord-ride.dts    | 16 ++++++++++++++
 arch/arm64/boot/dts/qcom/nord.dtsi        | 12 +++++++----
 3 files changed, 60 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/nord-gearvm.dtsi b/arch/arm64/boot/dts/qcom/nord-gearvm.dtsi
index 5514f9a6f49f..c528c7e07d64 100644
--- a/arch/arm64/boot/dts/qcom/nord-gearvm.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord-gearvm.dtsi
@@ -2098,6 +2098,42 @@ &i2c20 {
 			     "perf";
 };
 
+&pcie0 {
+	/delete-property/ num-lanes;
+	/delete-property/ reg-names;
+
+	compatible = "qcom,pcie-sa8797p", "qcom,pcie-sa8255p";
+	reg = <0x50 0x00000000 0x0 0x10000000>;
+	power-domains = <&scmi5_pd 0>;
+};
+
+&pcie1 {
+	/delete-property/ num-lanes;
+	/delete-property/ reg-names;
+
+	compatible = "qcom,pcie-sa8797p", "qcom,pcie-sa8255p";
+	reg = <0x48 0x00000000 0x0 0x10000000>;
+	power-domains = <&scmi6_pd 0>;
+};
+
+&pcie2 {
+	/delete-property/ num-lanes;
+	/delete-property/ reg-names;
+
+	compatible = "qcom,pcie-sa8797p", "qcom,pcie-sa8255p";
+	reg = <0x40 0x00000000 0x0 0x10000000>;
+	power-domains = <&scmi32_pd 0>;
+};
+
+&pcie3 {
+	/delete-property/ num-lanes;
+	/delete-property/ reg-names;
+
+	compatible = "qcom,pcie-sa8797p", "qcom,pcie-sa8255p";
+	reg = <0x4 0x00000000 0x0 0x10000000>;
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
index ed6ef7bdc496..a877b388faa8 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -1894,7 +1894,8 @@ pcie0: pci@1b80000 {
 				    "mhi";
 
 			ranges = <0x01000000 0x0 0x00000000 0x0 0x40200000 0x0 0x100000>,
-				 <0x02000000 0x0 0x40300000 0x0 0x40300000 0x0 0xfd00000>;
+				 <0x02000000 0x0 0x40300000 0x0 0x40300000 0x0 0xfd00000>,
+				 <0x43000000 0x50 0x10100000 0x50 0x10100000 0x8 0x00000000>;
 
 			bus-range = <0x00 0xff>;
 			device_type = "pci";
@@ -1965,7 +1966,8 @@ pcie1: pci@1b88000 {
 				    "mhi";
 
 			ranges = <0x01000000 0x0 0x00000000 0x0 0x50200000 0x0 0x100000>,
-				 <0x02000000 0x0 0x50300000 0x0 0x50300000 0x0 0xfd00000>;
+				 <0x02000000 0x0 0x50300000 0x0 0x50300000 0x0 0xfd00000>,
+				 <0x43000000 0x48 0x10100000 0x48 0x10100000 0x4 0x00000000>;
 
 			bus-range = <0x00 0xff>;
 			device_type = "pci";
@@ -2036,7 +2038,8 @@ pcie2: pci@1b90000 {
 				    "mhi";
 
 			ranges = <0x01000000 0x0 0x00000000 0x0 0x60200000 0x0 0x100000>,
-				 <0x02000000 0x0 0x60300000 0x0 0x60300000 0x0 0xfd00000>;
+				 <0x02000000 0x0 0x60300000 0x0 0x60300000 0x0 0xfd00000>,
+				 <0x43000000 0x40 0x10100000 0x40 0x10100000 0x4 0x00000000>;
 
 			bus-range = <0x00 0xff>;
 			device_type = "pci";
@@ -2107,7 +2110,8 @@ pcie3: pci@1b98000 {
 				    "mhi";
 
 			ranges = <0x01000000 0x0 0x00000000 0x0 0x70200000 0x0 0x100000>,
-				 <0x02000000 0x0 0x70300000 0x0 0x70300000 0x0 0xfd00000>;
+				 <0x02000000 0x0 0x70300000 0x0 0x70300000 0x0 0xfd00000>,
+				 <0x43000000 0x4 0x10100000 0x4 0x10100000 0x0 0x80000000>;
 
 			bus-range = <0x00 0xff>;
 			device_type = "pci";

-- 
2.43.0

