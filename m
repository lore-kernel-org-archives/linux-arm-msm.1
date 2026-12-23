Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004642;
	b=oZsDz+6c7aWIz24nlaMRMgROX9yMgqHtv/VhROMmd11TMbLQM4ZpxUr4BwDcVsQHXZxd
	 rI7KKg7z9HFAqdwj9toiC8Ipk+wzGPRsXYE+8qpQNrR5luQxnnUgKmZgSSLkwY6V2Ookf
	 wi/XM8MdKX+D2eIEd0kQrz1SHZQeipqlId51KF+dESGmVntuaQQH/7+EpqzxdHT5fhoKV
	 UM0urw6z5leFYJWOdlI0HpjLe0Uh7hP8LvVZjn/gVBcFrOpeYssgrGA4TctFZ1F/2bBFa
	 RsRjfI2aDbvPHjNW+Cjpxz7y243M27kk+cCqfw9Px8T0p5I0P6jnW9uDqM8Ky0Hsc4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004642;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=099WEoQHu+FId7WG1jX9r9isIPg4aA/Td3Eofk6Ccfg=;
	b=qjWTQBgoKJn0zsEAlVCloLPz6qRTXRHHYL6OueKQ08iUHcj/jQTF8q1tcSPi3rlVzWiB
	 NwHD/o34QpCPENcaEW67RAshgrUlPZbrUK1QDxJdLt3elCBerb6LnswnEvBaAdLXkmnV0
	 AUXAfIkG1ncIyGm1UA30pjzwF7fp8y0gwOqlNIxmLpEzI9qst3vqkXuWQ9Q1NfDgum1sG
	 ydkAiqCN+lfJafH6hOAG4ahk6ASJskH7uJikmDJW32TqKiZB4iNFvf6jtaUy92IMP0hWz
	 rbkBQyZTsWUm/QJOtSyw89ASmdUym+Y7NqgELNGMdk6PLqKyMpFdi4aV0vfbvWU9b/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TlQBmhcZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hRrtVeic;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD36B606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:44:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD36B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TlQBmhcZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hRrtVeic
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41KCE3597419
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:44:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	099WEoQHu+FId7WG1jX9r9isIPg4aA/Td3Eofk6Ccfg=; b=TlQBmhcZpM/w4KDn
	0nWHL64eh6VB0OT9wTSXgoJXH+BpxUxatyOdsYPVDIxgglRUm7R8QX4hShZ40XOl
	t52EO2WO5Z8SXN32Y0ixlI0Tg9fCWxZk9ExX1+vH8WFI3andQdLlfvaCIJnOwHA6
	2V6s1UgF0RTjVJpGgt/Aq7K8v3SveYubc3nXtVO7oxUzv3s0Sippi5AQPeNg9lgS
	m/v/quzTSIyUEKsXDjumuZIavMQxDthbWKmdeRORpzmfTBaGIz+0mmUU5zhXzWS5
	UICW/4GVCvsdmxZF53pEgT0JSxyYPOAJV2UR/Ui0IOvMdTxuS9C8gOkraGIodOl0
	uZyF2w==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqtmqtx0m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:44:01 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so335690eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 21:44:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798004641; x=1798609441; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=099WEoQHu+FId7WG1jX9r9isIPg4aA/Td3Eofk6Ccfg=;
        b=hRrtVeicuvWl06VtF94flXZ57Ai42tJBPh4mmIT81stLXcb11PSgAZVkzfBDIOa11S
         t8QcyDuUAxcARcRDk9Gd6sM8aT5S5IEPP4SyQ0A6NuEuaKpTcZMKVLi9TE2baSTQchhK
         55Xcg1XSKU/Zr0YlLasIMAKtBio2OtXG+4wz1K/sKDAAze6PTGM9PS5McxuLmsMjPIUH
         IuebP2C0JRcfQ4WxUdP/nu9Dj42LUDcuwlGbwa0vPMvmT4ae9c6KMc9m7/zatVn2kCPu
         jnFvCcNJNkJ2QrJJAY7++jmxW5pqg4SmaA1orc+ZimikvbKjeg3aAPv3jZtt5bndnsxV
         8dnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004641; x=1798609441;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=099WEoQHu+FId7WG1jX9r9isIPg4aA/Td3Eofk6Ccfg=;
        b=IWYpjyOIxBZVRahOBXaWcTWo3u+39tYKLd2uDdYV72RdF/4YSj/t+KR42zvdSZF94d
         ECGXS2jUnkIUIW0aMIRCKceIV/dbkMlEqJnEu5QjiBV0eCNTweWtqcaWeRv7kNUnbJVg
         a9TorDrXmPctPBDXUr/+wXwLnw9CbP4hPnTTEBYGNM8kNEtzEVeUizYngbLL33Gsdy/Z
         3NaTbdyESnmOTwsgXiXFgmmpexYjeRLI4MLSWnXW5cYRjRSMQBcnQzYUnRZRXVV9ZZ5D
         Pbja5LlP3PWa8TlYzD1DBDlyzc2X78GWERQ4cYV3vfov9iINNB/+H4FYkHmrZSKXafze
         hkdA==
X-Gm-Message-State: AB4q+uGMoGMMP6YkF3b1Ej5g3ABzygFOmetCQWQ4jo2Jp+IQBrCFC4aH
	HUicOJwORdszuDCqXQDLB/Gj3XBa5a3SjUg119CsrB/omc0oLUAvPY2+lMJtHkvR1fmYBv4Gbxc
	bKWyxLExjRbE5KiIhddXB8itwCB/xLyXRASzq1Q5T+elAOwfpyRRHt3tfaNKeSGyAVNvK
X-Gm-Gg: AZFdTZfCoiVOQJHUTdPrNLPAJTW825zfpeKpCS+JSuFJnSvQD28DHS29lVwNtlSMx8x
	l2JEnjfPL1xKyBQAkBmqDXgSzGHWvaBPmOBRWmziGfdZmQwaixubjTqm/RE8t85qR+VD2aFbDPD
	2Swe77oECEWepxgg45+OGWpVBGtqivG19Aa8CB7Xxo9RpuXvU8NhCdeYqVhLHPoNyJfo452Dsud
	vUxsDnat2vVyaEa9ALE4Vt10N6LeIUTOuhxmlrNi0p7wIk/C0lOu+Qd24EpGBfbBcMXA0bgV1Oh
	X0Iq4IM61ooR07cc1RkuzM6iuHQr24ha+pKQ9mvCncpH4XY5lufFr9Bx4h/M0tQ7CFtfJJ25ppp
	sowktzisBcHj6cCm+g9ND+CCRXh43nMiTSMoKD1h3/tqaoKzkhUll2hacn1XmWleUT77yjkkULT
	Xzcusab/KlUP4tRPLUiJs=
X-Received: by 2002:a05:7301:578e:b0:389:aca9:1cb8 with SMTP id 5a478bee46e88-38b278395a5mr5602401eec.28.1798004640616;
        Tue, 22 Dec 2026 21:44:00 -0800 (PST)
X-Received: by 2002:a05:7301:578e:b0:389:aca9:1cb8 with SMTP id 5a478bee46e88-38b278395a5mr5602374eec.28.1798004640030;
        Tue, 22 Dec 2026 21:44:00 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm39193983eec.1.2026.12.22.21.43.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:43:59 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 11:13:02 +0530
Subject: [PATCH 17/22] arm64: dts: qcom: sdm845: Add interconnect paths for
 PCIe controllers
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
Message-Id: <20261223-qcom_pcie_opp-v1-17-972210baf487@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798004571; l=1705;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=D4puFPIP3HQQDbiNyavYH1XnqyJiRFhTsL630FEdxOE=;
 b=SAkiMdcyi2fwgv9mb/mUnVND6pzQh2DjQiXAlLd/y9oieCYslD8zBskKhnVRdSXfBrCfZls35
 KBZRHzsGVAoBNhdSwQqFumMQBtK/pckF0Sv/S/qMjE2oVz/UcT0p1v9
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: oYlWBVcF8jOpTYkm5CPjcixhuNRzaVaI
X-Authority-Analysis: v=2.4 cv=S+NMU4sP c=1 sm=1 tr=0 ts=6b2b5fa1 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=_k9ig2nQFDp-gxZIyLcA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: oYlWBVcF8jOpTYkm5CPjcixhuNRzaVaI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX8KvAPvG+iv0W
 AjbQA4ob5qfBLlekemhVtzSE/tl/s0aWBY24Z2YTRQPXbtl3KLnwj5D7MwVIiCiFJS4v7LCRyCq
 mV9KUTgo3/QzrzqvXP23Pkpu0ucIE1I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfXz3qhjtyLsXcW
 0uZhbZZApwuQs8vuZymXNFPKPYxK6Xk5hRs++efDgT8ldkO9EyNHFJTji76NKUDX2F3AodJE7uX
 Rr5F1wOyvVFFt43GG8igZP6Inse685Tomb40G4X6swFMocp8+EZV4BxzvOv8vUtv63Sih1kKqld
 owD2c/9k7oYyyGHP7fNbg6QxouBHG9oVkIwF3zv/oepd1mPlOH43/z8fF+dqOHT2ULjL3o9An52
 SNZBVGvVIHBqyvdND6Vh+ml6cwffBhw6B47rQRDxI/JFvesg+P97PjLO/FrTE0pxWA+qqOvpKbV
 kzj5AhFwni62E0l1bOvq0TV9JUsQ0eaNzYk86BKGug/AeXZuEM1ea48uNIzRNLMkwpDtx1hG5qq
 ma9glf4tFeODvyeyzS7wgy6SrfurSENp+5SCvjh+aZR7tQqmnO3HE4PAtKxBDw8BdpYFENNywC6
 1tyX0g9NnGAOzAPx/cQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230020

Add the pcie-mem and cpu-pcie interconnect paths for the PCIe
controllers on SDM845 to describe the bandwidth paths between the
controllers, memory and the CPU.

These paths allow the PCIe driver to vote for interconnect bandwidth
based on the negotiated link speed and width.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sdm845.dtsi | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm845.dtsi b/arch/arm64/boot/dts/qcom/sdm845.dtsi
index 844b840bc546..ca706f5a5f38 100644
--- a/arch/arm64/boot/dts/qcom/sdm845.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm845.dtsi
@@ -2390,6 +2390,13 @@ pcie0: pcie@1c00000 {
 				    <0xe00 &apps_smmu 0x1c1e 0x0 0x1>,
 				    <0xf00 &apps_smmu 0x1c1f 0x0 0x1>;
 
+			interconnects = <&aggre1_noc MASTER_PCIE_0 QCOM_ICC_TAG_ALWAYS
+					 &mem_noc SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
+					<&gladiator_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
+					 &system_noc SLAVE_PCIE_0 QCOM_ICC_TAG_ALWAYS>;
+			interconnect-names = "pcie-mem",
+					     "cpu-pcie";
+
 			resets = <&gcc GCC_PCIE_0_BCR>;
 			reset-names = "pci";
 
@@ -2519,6 +2526,13 @@ pcie1: pcie@1c08000 {
 				    <0xe00 &apps_smmu 0x1c0e 0x0 0x1>,
 				    <0xf00 &apps_smmu 0x1c0f 0x0 0x1>;
 
+			interconnects = <&aggre2_noc MASTER_PCIE_1 QCOM_ICC_TAG_ALWAYS
+					 &mem_noc SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
+					<&gladiator_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
+					 &system_noc SLAVE_PCIE_1 QCOM_ICC_TAG_ALWAYS>;
+			interconnect-names = "pcie-mem",
+					     "cpu-pcie";
+
 			resets = <&gcc GCC_PCIE_1_BCR>;
 			reset-names = "pci";
 

-- 
2.34.1

