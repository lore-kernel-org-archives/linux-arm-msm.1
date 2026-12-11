Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985842;
	b=LlxaCt7Ln6N7uc+eoJCaexKXeqGhpUA3BHqHyhd8HkBBTMF03T84KN6kHhNxMD0bOikH
	 UKF4RPfr63+CUgijLnds/QRW/qSiXiv+mokCmNPXPvpvCaWBnQnHZ783tOVTnuiz4A+m2
	 sZdV8Y/P5O/m3XLj53N1sbfADVISLMVmM97Te6Ywu2l+BsUNLLalqW7GUS4rvqSPGU26D
	 wdmp7peR6u00l988+g2Mqp8yBdu17v8V3Qf0l6butJE3CfQ+V5SPvH99DOXdraqd2Pehr
	 EzH+2xMbQaA2Irjm14yvBiTV5vYhbjquhbCoWkQuJTrNqpAXkHL+pTIBtmwUIRYElxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985842;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dm/9WzR5GDr0fvCa8AJyB0uKbZ4BpsJTnCVouRgnzJs=;
	b=psIacoYU7m65Q/rYpzCd+2Cn4volU7cZNjBN5s5aXG3Ud/D33Oed4yyjj+j2/agkgnVV
	 ZMF6Ngf59bg8qXNUZYA8gejgqJFLy4yDjPBcyAXVr6LJKPcwYZ26m74Gu0f4XAzxJXSFG
	 abx+j0hlAAWelr5MEL/B0U93YeYpSNv1h3Xktz1Rtpv8RIH85TGJC9rEj/LJlTJ2UFBNm
	 6/2thxAHC/vMiwsOVLFMcm60G+9E34pBqw45e/vMZSlLm6peMsHENqO7raB7yz6zLz8nw
	 DfPARd/itKiZrT3v0fl5PMlNGOQxz55BR/KRtJqKzJQCvD58VLllNVb+a4JF2V0KTLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lMtrJFbV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HPvqUfaM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0778F606A32F
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:44:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0778F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lMtrJFbV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HPvqUfaM
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p46b1483769
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:44:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dm/9WzR5GDr0fvCa8AJyB0uKbZ4BpsJTnCVouRgnzJs=; b=lMtrJFbVPOhrZX+A
	S0HQNmF9TaA5ra+CevBxMDJ/nvDtcbAuBpOJq3gWEYpcecegTiAPrVnm7bSeaDoj
	ywl677as5PmoQnjt91ZRhY33KGK9CGP1wnbq9DVy2c+hC4RkYs1Oso0KOcHyPTRP
	BjWehSXCnZIjRpEn2GVUdEvohnxSrn+/MIxm2K1wWIfyQVfAQFvBtQYFA/ZbhVmJ
	3h8xpeYu5IO7LqzE4aYJF4WCQoQtrYOi5cf2mqUg3dzGFKRommu+Vb1JRYsmKeXg
	Ftihqxtp5Gyq+eJ08KGDaNTmBmNbmgcL/GEgBvL0ntlFsMraJ+mVlf7oTFvqHS/l
	lyntDg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukgwrs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:44:00 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f19a986336so6772835ad.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 02:44:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796985840; x=1797590640; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dm/9WzR5GDr0fvCa8AJyB0uKbZ4BpsJTnCVouRgnzJs=;
        b=HPvqUfaM9pR6vH/ms6ewRgsfzFi+mgPJqvnnMC4iRQn7Ad5QfePk+ET1FnAWyPt41n
         QG+hr54RjcnBmUg/p0Gp+p2q3Cz1s8hUzxRqFaUOszqqjyPsbhgZA6Uu/b3jO57QYeFs
         kou3UuqG15wKzJ/uz43Ap0g6TPdPuEj2r/qL52q2/SaZ8HuQPhKHdHoKBPsjDL3jaGVe
         KJbWeQG6+D4zq9/e8muPG86WJwCqaKHWRZ5sX3nBKxfvCf3vRh0MBGspy1AmXNntCZ+g
         rinO8KOPtXgqcDcM09oqKx2T2fvCC7nOMXWg1LuGSI0/axbwtmk6CQnSCSAITbahGVWs
         g7vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985840; x=1797590640;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dm/9WzR5GDr0fvCa8AJyB0uKbZ4BpsJTnCVouRgnzJs=;
        b=S7x5PxVJvIw73r4ptyF05FP6A8IkfNAIXVPfMD4g4gURKrvwEeAbMhdqjOq3nBCLGa
         3mGHBSWiwUY1Wt4PRyhkToEYpp0PPkDb6wO2IYX+CfUPwm/+elNbw70ETC2x9AsN8scH
         KpdPUYIT/eZn4lxVk9ZHWe1fM0qO0Ft8SywlK1ZSWhCvlarQI5kMAmFnyCdcR1A0Xm5K
         YNiLaz1YJSsl38u1AjB5hNakF9YxLhdMhxJOAIhdMuC70rqqaTNOb4vNxOO/zYTRxwCQ
         HWNcTOPbl3Ik49igWwnbRA5GETR7hfXb+kXTmJoLZfZASk4EsKkC1EW9k0NxNBofHxbZ
         DwMw==
X-Forwarded-Encrypted: i=1; AL+hErGDw2qGgdr0mccQ+JyAqu/e9d6FxhTCv43GTP6qlp3xD+RVIKQ+IyJggrdkD2K45M4TkWC2c+mctde8jqjP@vger.kernel.org
X-Gm-Message-State: AB4q+uF0LRWpsEleQNobmSk7c2b4wdT53+3E3D1PpzBr3OUapcIla/lu
	Ws/YYEqX4LBv3RAX5exhpBlAWYgOjtg8+dEzUDQeupjAzRUu8Taie/dERLQogERgh/0e/AOTTHq
	yVXJO95PJAwm8CJCmHwZDHn9r0HaCAIXLoNaqGtd0oH+yfzf0ShKzV/6xg4uCd6EDhT+o
X-Gm-Gg: AZFdTZcVRvjfop6EvLLTMQGEB/qcKchffWITJjlyTzyjSOfHR/L2/jOOxDQR4CJIX0F
	qwWfN4nMRrxsExkfTRv/ZEP7fMQ+9+H5FP6NDoE/9XsruTV1aq+IL6+6uoKUxI7L4ZDFSskwMlV
	E0/6q7lZzvEmAQ40ggtglFhJiwSiEWZWrQuZ+KJGgTp5DVgDwEqWz8uZyn10j+p1gfIp9xjDgc+
	qFd7uW1OiyL9R/jQsPj0JHohbxDrzvGMLntJaRhUXns6lpfBeMgMd7cuV+E9rLnyiXU8I9Tx66B
	bA6farhkc8Pdq7Dz5sw01v1JX9oi9ZvdS2EWb5mRFi90Y38cC0mMo75JJm/DuX0NJmbJk5wCSgi
	5DOXw9Uz/gSkZbVBIoJXUs/4pVk/Fq6htrbJshJ2W8rcjhTKZpJ/sqR6blCTQTMfTU51rs0JHwr
	fAhxcFlZHEbXqFV5BCgQ==
X-Received: by 2002:a17:902:e741:b0:2ed:101c:480a with SMTP id d9443c01a7336-2f47bc3fc60mr23380365ad.37.1796985839840;
        Fri, 11 Dec 2026 02:43:59 -0800 (PST)
X-Received: by 2002:a17:902:e741:b0:2ed:101c:480a with SMTP id d9443c01a7336-2f47bc3fc60mr23380215ad.37.1796985839364;
        Fri, 11 Dec 2026 02:43:59 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9ab420sm14648575ad.61.2026.12.11.02.43.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:43:59 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:13:15 +0530
Subject: [PATCH v4 2/2] arm64: dts: qcom: nord: Enable PCIe controllers for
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
Message-Id: <20261211-nord-pcie-fw-dt-v4-2-f32bd46fb9dd@oss.qualcomm.com>
References: <20261211-nord-pcie-fw-dt-v4-0-f32bd46fb9dd@oss.qualcomm.com>
In-Reply-To: <20261211-nord-pcie-fw-dt-v4-0-f32bd46fb9dd@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796985823; l=4623;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=wXioOEDCnWqOo7Icu3J1WAKyjfngGlaHwnEkvpl8YUU=;
 b=CUt7UNbXK/+GoEILtKmC9nN6jIYBvG8DPFHhbb8UnH1b+ULmP0tDROSJdnfPUn3Tkubr7via/
 MHCabz/IwUcBnDJ0/6ai4LJw64MG+pUdJ9hvZH+i9LQSEVBwrvh+7Cz
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-GUID: jI72y23s3N2NugGJZgoKQFQquj2ocUsi
X-Proofpoint-ORIG-GUID: jI72y23s3N2NugGJZgoKQFQquj2ocUsi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfX9lST4PTTNsl0
 erFquJVapDBfVmlyRyc81Aq/WjOynZsbKGpuL4lp5E3cTlwhO9bodmeiWIAd1mHQDJQNxrBEwoi
 mg+SO6OS1A3s0EGR64k22zaeqp89GkAqgn6r2Bm2qfRTI59ZKMHqDRf5xuiwMj/f7Sq+MkYXnCd
 gNfhfROjWlhh7sGj4Kz0pgMJ1wEii7nnN0vhfIVHqrsJH3a96Ky5NF5SIoHjgMkUJhX+rEORAvq
 wUPK/s8Lm5WyuZhachkmDBqky4MPTCUaX8DOn07/M8LOGV2b7O0NoRviN5f3NeEfQj16J85ASI5
 1zN9xz627gDh6aMfW6Mlf35iRsdcc9pUx/Qrhupvif5IRtJ5+gTMB9qHIoe5W0w44QNMCBNpIjJ
 B9miOLVXQj9KcnOMGmZ4eZRpGoVe2Qgqf7YeL+AcsSUy+vwueC71w6ELLibasrcsH9jw427kK9s
 UJ9FHH+YzHv713H9/bA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfXydqmFm1cWodN
 i/rvoZqhC9zhRFJ22duNmE2FWssdCMzHUxAbbUkygIA1OW43Hl+8yK+TcYEhDqYj5NkOvspWEMo
 MxHApsoXbxI/djkcg+KvW4G9yDkbZTM=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1bd3f0 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=miBUnQUdkwZbh1AYBkAA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110042

Add GearVM-specific overrides for the Nord PCIe controllers and enable
the required SCMI power-domain to support PCIe controller enablement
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

