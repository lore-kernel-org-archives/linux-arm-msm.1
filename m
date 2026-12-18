Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608608;
	b=x9R46nmwqkk0/MM1ghrfS9gf04fReorJLkkiaJmcFiJwFlkoFIr6d0yOb53bNcwlo4TC
	 y5bWG04aePc5XekKyyPXpuWmH4adCPnJWM1tmbJ8b9iq/rVEPs6ntDhtIg3LWv49YhDna
	 8h9D65xldiwKD1MH3w37buM5NsOyYH9ByhMld2V1/rN2UpwYBGtq2DUQjC+zerQlXGUzr
	 g1vbpNUtuGuJ5P2ZpUHBRIP/Ltqt+p/VJvQZK20tH5hxurc0ELJ/xr4P46uDhN1Z1gkdp
	 W6ItEfvJSbAZDekvNFsyCTR0VMMQ+SpUCcYAiGfX17KFmG/TCUJ/YGUf3pXKVkggIjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608608;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FeEFvqx8DbujDNxjJKvHhCRxokIsJzkLgQdFE4FRhJA=;
	b=XJ6jzaQGsBD6uUHjeCfE7oGyA5Ar6DiUo6F3CMmBw6w2sQVBd4zApJBa9NnIhUrJTg8A
	 4arT4dGiL4ri6ckAe6u73r1BqLB403lFyYQpMJqdEN45dKYdQuCmc3zH2snYTjSYUhc6t
	 +gZgE4RvasyVfkRYcf/DEjnKO8YbotqgOOjUYv1fxEwDnPzrDlhx8rZNjxN7H0f9cb8CL
	 14l+5nWnniajRBVe2GMIi08X1NaKbEFMAk86cviIRYIRp9eQUFtX2UhX6G92g9mX5Bb/l
	 0KiQ+neFOuGXz/99qLDAlr9wzz9oN/BVjFpnFjGmFHX8/VaD7nKTIDQW+NxdL2Tfhdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zu9B7qL4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Ra/LskqP";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C488606A331
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 15:43:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C488606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zu9B7qL4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ra/LskqP
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEbkCd4129478
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 15:43:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FeEFvqx8DbujDNxjJKvHhCRxokIsJzkLgQdFE4FRhJA=; b=Zu9B7qL44tIN4zMf
	G4enuMhaW5i/sXdzVNKBVHoaMQlFn4o9w1RfqCgma9MiR6jxKqb050H/ROqESSvH
	SWBvGO7PUJrMMZXHDOS6eCYkMcbyr6yls2l2MPx3c+/kAWqUdmo6PpoMrtZQiVVf
	bhn72zypDtabQwcefgIcDltMDQ0SZL4dzbg3YubvMBHC0Gzgs/yUwefQrRxn0vXH
	UPJ3sqwEhIFARTqAaKJkWQkDIMEqMUc1W/ChRvXMT5dajRJXelzNEi/YQTkEVN6d
	jEei0swZVxzugOV9gDGLC/TGjM4HKQHh8jPEK7lN11ONUByVDeHlOHXGOflDAIV5
	6DtY1g==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyeaa5kb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 15:43:26 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e119cacab1so1476346b3a.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 07:43:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797608606; x=1798213406; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FeEFvqx8DbujDNxjJKvHhCRxokIsJzkLgQdFE4FRhJA=;
        b=Ra/LskqP77K9RO2su/72lizxSDsAYAKL2H/fJG0PFgivT2ic3ffx1VjMeJpUyL71Hc
         nDi9ieP5/Z5udF2ydcEPQYISikkMX6eFkom6q/YXxzS/hUiwmAnFv+b4mu31ELt6kPCN
         y5s23xX4WVIioC97gFUAoYFsXyy33g0ufJOddF1a+/eR14GcFmWgFHzG888SxlL6VseK
         cqJwBOma84adHGKpQ7Leqhej4TCxroIe/hv3jvVzEoVSPdKPtgA7XnED0nEhQtlre4Iw
         TuVyRb3LBKVpMVmGPhyNJLug3WFmzZ8NC1EolYLqCZ9OARvsqxqsq/9MvwmKpyNnJzp5
         OqfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608606; x=1798213406;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FeEFvqx8DbujDNxjJKvHhCRxokIsJzkLgQdFE4FRhJA=;
        b=PVLe5+cGg90RaObwo6bK9LLYqD/k/Jca2oSGYXb4hwp9YeAFX64VWHHRzRhXE+jWOs
         rYBGXK62rscMGwxdOogn4tZ5VMsRGtBhoZm5/i2tEcW53BWQDxMZpGv2mWpUnlcwghpX
         I057u1KfHMjX2PDSKYtcYD4DsRXFIabwYKyI7KMQQY3y9+Yw2FadUj5md529Q37qosj1
         qFRS2CpETUjgLk3p5wPku7Vh478pGUPmoipX6Jnr4vE1Q1XdZaeoA+RfZZjSEdXNdL5v
         /goq//t0A25sL2DrkXyj86dVWBOXPPpkf+1ISjzQDb5WnwL70vS2MA3GUpihyN7ykY2t
         ML2A==
X-Forwarded-Encrypted: i=1; AL+hErH/9f9w/7+Ag94Wl33Qrbo4Z1+c9zOG9E/viAR0bUOyCarOE6gtmWNkbXiI8SVpIcY8dsyU7bqoYpCasma7@vger.kernel.org
X-Gm-Message-State: AB4q+uEccoewcfPLt49XR+3hqos3GAreaKwvrWmnOVbLeVZfkcgiOVMM
	0F3t/9ovaGSNJpIL0EkblR0699tXqRehMlW240SeTiqlA/UM65LaTmvBWVUZ2UPk7IngI8MJIbn
	obbvGkpMkImv8Jqas2KN05YrPbQVSbs2rFLQtZK7pKOZ9O6+fwy9aNTteQGMiKj4CYXoW
X-Gm-Gg: AZFdTZeWHILLINrPper5dPFi07aA0kvMkA/4vV58gTkX4O4tvEqfNFQLc4Ea0AOnxK/
	ZcxQEy2oikaIMdnHb/4VQ/9wBHj7y2uRDetteGR+39uA0oFnAjxe5HHoUWJ3nWd0sVDlGXkQWDs
	CWzxXRR2aQiaFk8u4ok/ucdAiJv6rlGE4X1mO2t2F9+9aG4Axuy5jSD+yeFYXRlLdh0DXR1Aobp
	QJ6vXoKTx4xLJ+8ftICD0VzA1pzaObIGw7JpnS6SW4fjxVD4zk4YB16m2NBhRxZSxPqm7UHT45/
	I94jTl5nKgiw6ZfmvPSWP26rsTQJruqBb0LecLX8LSytuFQhQGqGlJfixsb1Mzb+Ie7MvRYGgh3
	eT/dGmVzYytcDnt5YcBWC0JN5xMjGouurmnMbR14Dny8jjqCRoUCdn2IuP+vgn8wGGhqO8lScjK
	0MSCOWBQNf/OPjgex0bg==
X-Received: by 2002:a05:6a00:460f:b0:8f2:3b32:669f with SMTP id d2e1a72fcca58-8f23b3267c6mr1253317b3a.6.1797608605541;
        Fri, 18 Dec 2026 07:43:25 -0800 (PST)
X-Received: by 2002:a05:6a00:460f:b0:8f2:3b32:669f with SMTP id d2e1a72fcca58-8f23b3267c6mr1253290b3a.6.1797608604892;
        Fri, 18 Dec 2026 07:43:24 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c0b2sm11012414b3a.4.2026.12.18.07.43.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:43:24 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 21:13:02 +0530
Subject: [PATCH v5 3/3] arm64: dts: qcom: nord: Enable PCIe controllers for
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
Message-Id: <20261218-nord-pcie-fw-dt-v5-3-972d331ef5c5@oss.qualcomm.com>
References: <20261218-nord-pcie-fw-dt-v5-0-972d331ef5c5@oss.qualcomm.com>
In-Reply-To: <20261218-nord-pcie-fw-dt-v5-0-972d331ef5c5@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797608583; l=4624;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=1Uv070F6oNCi4l0ZUTmnZacpkOd9yojyCmbLbgLzLUc=;
 b=EdxHiqGXMyofnrmT67oZBLe4NgGIbP7q4Hg3TNdDBS6uvURefY7uTL6lyFJ1oJfgZ9GlFMB26
 81MqXEca3zvCppnicSR9zGrME/pgHGNnzUpxzlLuhWred2xdgSBWqmm
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MiBTYWx0ZWRfX/e76GSayPGLy
 LxrkswKxukboRnRAIllkwvHRtletCBl/29EWY7qzSXTO++dZj8hykiYwYtpM+bA1OFLBkQtG1uv
 cZOxkEA41wA0LiAF4YriT/uVNP9yWsQ8tea2F8u29oRdxPycerUyYSO3yLYxMytANKXmvWaYr8X
 Ft6mMIVGATZGuxNmRmP8hsqXTfjYBdVXyScl4VQfVsmdNVuE+HdosghlO//Sdo/C0X92fm6RhiL
 PjTiITZWUuzCDAyoASt7kJ8WCQnAeKuoHkm0sbJGGeKJgxsE8sDdD1mVpYKnuFO4sRDqFJwGw3k
 t/IgN1OpbL+JhMDaSFnMGFJj2W3Du0GbqJ72EfcX1j3o5OjagS21tTWgZFwhB8eP82rZCybiY+t
 T5UNeyzbwEeuZlvCMdf8XG3QgCmex3hz0YScRwxZcirNUdbPdPkeksdXD44y+zmnMntDoPN+6LB
 6AWH1cYfiNC3k7MhD1w==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b25549e cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=d-EAOaGyia6xhvSxxZ0A:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: bnO4ndYwPyvAMdS-YXwmL1vWx9HpfmTh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MiBTYWx0ZWRfX8i6HpkWtHXJC
 q7VYOOirf3EoRaNx1JI+p7hjCqkiRjOOd4ZF3G9Sgtr3iAO7ne7CN94KOgN0vhi0Op4qGcF577u
 JVoJ9ozHyHgX+Shi/d1hFgc9OWtZzj8=
X-Proofpoint-GUID: bnO4ndYwPyvAMdS-YXwmL1vWx9HpfmTh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180062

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

