Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004620;
	b=0Lv0e3ag6+RP1T3lns5JE2DpDmiroa6SU1yNBhPIDTtb4JKFJwibH4yE46uinWEMFlAl
	 ZrHxolWHAWINjl05/BDmbDjGrH6vT12WRb2kqDm4OdRnPqZYlGU6uBjtSfBrY31umIAm6
	 UAqel+QYZ2qA2q/UCwr1ILr/FC2YWp+u4eummwxdNUK4xDs8N/KTR7GUlJeBgHu0L+1nc
	 jqFpVr9z5z029+6h2LOkUfoduZZnQXsX4+XRcBJMuieJTguIHErywJ5/LMCbKLXNplxrG
	 0t5oBcueRUsXuIm6ZmyLusDb/94bzQQ0rtQLxkm8O/kYQG1S1wzobCJzq4d8XM5npHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004620;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OFhdcfXcuw4hFQR3BK71piGtaOQ+myiCM6L97bdhtxU=;
	b=iKroCl2MUgMOyTl7yE2/B2VG7r/1fbXhhUsKgnImzuupOLKhKlyWPVjcV3NFOq024hyl
	 U77Z5oIyoESsAE5fI+HxxRecxrTDqkIx8fDkkKU5Cg6YZWvTHivGWs4N/15d1R5A6H+W+
	 yVCRHvJH8LTo54dMHKTdvTINl9+diAw6S2ILyEqojHmiduLh26diX/DZaSUXkLpG9ijXc
	 YIsOBWaS7EEaQruDpHPtcVGsj2F8HTx/wGpfNIlYj0tGNnhAqKAC2/tjxw+IjtC3Q3hsw
	 S/PEXGeot0tJBBN3VO5wsgcr0jx8qk95gfx5cEptQllgcmPkP/2ppaSUsZdldcMEDpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ht9H7hix;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Fv/P5YvM";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EA81606A339
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EA81606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ht9H7hix;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fv/P5YvM
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41orW1116830
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OFhdcfXcuw4hFQR3BK71piGtaOQ+myiCM6L97bdhtxU=; b=ht9H7hixtV4FomJl
	74wTaE6aNhH9Jfz1IqSndv5iJwmfaQY+lSvFV2pjRFT6L0krfmrS+ih1QbaW7LQv
	RwC+nD11obaAu2Zau1krPTJFHbCnzkSm8+qQ7nyTQ1t3xkIxmC98Xt5qLWEALYSr
	6pPOj0yfrOBCykxcLoeGjTEi0b8WcFDTHTzJh4uHgGlPxJG49S2J2H5yCZX8Qx7a
	5Bk/hF2WhtNX7RUfJLx+w5Qx9uFwIp61nr9YSrgzBLycLU7jcX1EsjGjZTiO1Oa4
	tNzbcq4cWdNMkqDkS1um4UvCuLA81MPMUXD4F7FSDn5jij6sIoOYZrAc5e67v8GU
	KbuwLQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujb2pn8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:38 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38aad61c18cso5142757eec.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 21:43:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798004617; x=1798609417; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OFhdcfXcuw4hFQR3BK71piGtaOQ+myiCM6L97bdhtxU=;
        b=Fv/P5YvM5/lmakj1PydU9/hHpDbx41Bevp/TeBKKbH5OGa73E9padohVuF/2U3vhTa
         OZoQi1lOtmWte9LmityBnm1pbMIO/ukkWoT5yiXt8EeOI9zHIVvfFD/voonI4ZcJ7Xoi
         oBp2VOLvecuOIeidzvtV75vuRN4Ob2rPXRNCx+VkXQripEXyO21YnbTueHvUV/ISHNvV
         1rW7BzZQC3+4qMpMRg6ZTL/qt96YsDOhGLHe7XjHRlOkQGU2/LI1DtLdEfOdyOZmFrSc
         aArB5P2m4oNVXSA6gNqNTkLkbiSO4UJ1SqrfE22liJhvHiQ8qtKwAoZ5HXbJpPcNFwJX
         pt6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004617; x=1798609417;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OFhdcfXcuw4hFQR3BK71piGtaOQ+myiCM6L97bdhtxU=;
        b=I3s4+j3Xsyew9AQVEGEqBH2XUC4Ml8kDeow+Ykty6ic1pg8XlNPCWUgqXyg8W6x0uQ
         T1CfR+08lneUko3m/PZrTXo4rcnkCVqWKshw9Oiv/uMs2Fonk/olF+MWovM5LxHA+UAP
         7Z6hJ/ESwS/R0Kpd5Br2uG+Rpcskki2xTWo8KmwmULc1ZgD8b/V6xKDM11oyLhEdpQV/
         dx9r1DlQcti18+oEEACej3JURwD20RAcbYHPTY0eC2I9nEkNgPqnKA+xRX5dBsrqW1ix
         KcKMUbmPOUHntWNrQBnaoAUoRelWKGVQG2ezy9B/0Q+MQNbXsg0dixkI4rmPaFeVaxob
         gvuw==
X-Gm-Message-State: AB4q+uFpZs9dx7tTALJwLe67BprrMXRDhvYcmWaMXT0tu6Dr2138lEEP
	ajplPSAHM/3Fs77aITORod6F1zKkqzlK4qNQ4Ulsd6PTIRJa1icLGWPZztvdXI757QSwT0Uum9Z
	8PIcDOw7LlDkXVbb8TCemGxJutHOzWRNMXnBL4xabAHoK9vgfzF0MQub5vszUirlG/89rQ2yxCO
	Jq
X-Gm-Gg: AZFdTZdRdR7CpbW1SbTxxhF4dlI9To4yGQxI17zJV92x+9DCgH+lEz4tLLXW0Z1NEl5
	l849QNiF1Js77ys4kuhJcoc8s6WaSFgnemKL7OyLcdB5aC2ZFFy/QHT7gSs3HChNL8ROSQewDDY
	2TWLERuep4cbv1aT1jqUos0G+HubfIaITVufz797SFuIuety9Q5YMHaJ0JGgt6xH7Ry4nHm1Ik1
	LpFYwBnp0Pih/HCceopX0iWZOAl+0KcpJ9LQ7aRY8kngwMcwjFHcIg//emid9A5mxsOCkvukCOR
	XRrw6+GdPSmkSpShrUPiQTpA8b7SHL9Y27m6TkQL/KlKcJdg2IP8EPKNGOa68zWxwTx/Mi2tfYZ
	VNQU47lojXqZBb5hTDJTjY8ttXStbAQ9P5/5N0Es0BmZBnpybQ0iygqyufwwLoeTSVmTukBsPC3
	6VMMy7SGg6b0jTnTDICGw=
X-Received: by 2002:a05:7300:2302:b0:377:678:2309 with SMTP id 5a478bee46e88-38b2790fa5fmr5907362eec.15.1798004617372;
        Tue, 22 Dec 2026 21:43:37 -0800 (PST)
X-Received: by 2002:a05:7300:2302:b0:377:678:2309 with SMTP id 5a478bee46e88-38b2790fa5fmr5907321eec.15.1798004616774;
        Tue, 22 Dec 2026 21:43:36 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm39193983eec.1.2026.12.22.21.43.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:43:36 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 11:12:56 +0530
Subject: [PATCH 11/22] arm64: dts: qcom: monaco: Use per-data-rate PCIe OPP
 entries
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
Message-Id: <20261223-qcom_pcie_opp-v1-11-972210baf487@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798004571; l=5728;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=BRCDs2eSH49eKFPHEjvXYWbDolQ/oQvrZ6DGkwP53o4=;
 b=yXatrzQCmkjwB/7h7FpJo4qBbG50dAtS36m79y/IFp7G97h6EczqsBln2YXu0DNBKvafOWIaA
 LYWaVCrBXbXDItsNxoK1COT0joBvKq7KExU4BsZMspgWMHMjRFyEo7J
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: HLJGbzUUiLw4eAnO3U-XxF3WZkornlsA
X-Proofpoint-ORIG-GUID: HLJGbzUUiLw4eAnO3U-XxF3WZkornlsA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX5eYpGHKG6W0j
 WOCzI579Im9S8WBJbYDgXlgmz75p/J5VNRYta1sP2R5xaU/HY36G9toTumJap7Rj6lMwdDZk+25
 dnlpCauWZOC/UaISYTWoQF76SunfrBo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfXxTKGkcEE37pA
 pJiOfaZxBbI4ZQfJiUUvNZ/1i66P3wwZfppF22T9GleKHPVuIUwam9pewSTwONTOosCa1+vI6Of
 0aobrNclFEcZWiyne4MhVdOECGvhQMwBltJUS1BoUx2qfiorGBdrNfgLNgNl2ceFg35lFIGhu+k
 6Jmsp28z8tA+0mUKb45oQJm/Vs4IESn/dqr7d9W19QtvP34whRXEuOlTf/Kca+dTb6nLZ23+wv9
 J17U0MBU64D5Cs/BwG6VnHve6jNDhKaFeDpuspoXWHNVjzR1ucHxtpPD8zPFX83Nxysga8ssvQJ
 QlGu2xO9Der52U17S7ULVfpuKHrDH0aLsqEoksxgsbGWWoarVy0Kmha3+t8BA/J/Y31g/R3ToUz
 kfM9epg3WqpEY+a9D0zBoRdRjd1M2J2MBkF5XHf81bKdCsUMzLFWlM50Z/RQRDZMugBXSB1aFht
 XlyChpPZ1CLNN+rM/mA==
X-Authority-Analysis: v=2.4 cv=KKrPn1Fo c=1 sm=1 tr=0 ts=6b2b5f8a cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=hNZP5i6h11z2s_4BSHIA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 malwarescore=0 suspectscore=0
 impostorscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230020

Split the shared PCIe OPP entries on Monaco so that each link speed and
width has its own entry, with opp-level set to the PCIe data rate.

This allows the driver to look up the entry by data rate and apply the
power domain performance state for each speed. The voted performance
states are unchanged.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco.dtsi | 118 ++++++++++++++++++++++++++---------
 1 file changed, 90 insertions(+), 28 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index 35fbee63d4c6..917de20a5793 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -2350,46 +2350,68 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
 			pcie0_opp_table: opp-table {
 				compatible = "operating-points-v2";
 
-				/* GEN 1 x1 */
-				opp-2500000 {
+				/* 2.5 GT/s x1 */
+				opp-2500000-1 {
 					opp-hz = /bits/ 64 <2500000>;
 					required-opps = <&rpmhpd_opp_svs_l1>;
 					opp-peak-kBps = <250000 1>;
+					opp-level = <1>;
 				};
 
-				/* GEN 1 x2 and GEN 2 x1 */
-				opp-5000000 {
+				/* 2.5 GT/s x2 */
+				opp-5000000-1 {
 					opp-hz = /bits/ 64 <5000000>;
 					required-opps = <&rpmhpd_opp_svs_l1>;
 					opp-peak-kBps = <500000 1>;
+					opp-level = <1>;
 				};
 
-				/* GEN 2 x2 */
-				opp-10000000 {
+				/* 5.0 GT/s x1 */
+				opp-5000000-2 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <2>;
+				};
+
+				/* 5.0 GT/s x2 */
+				opp-10000000-2 {
 					opp-hz = /bits/ 64 <10000000>;
 					required-opps = <&rpmhpd_opp_svs_l1>;
 					opp-peak-kBps = <1000000 1>;
+					opp-level = <2>;
 				};
 
-				/* GEN 3 x1 */
-				opp-8000000 {
+				/* 8.0 GT/s x1 */
+				opp-8000000-3 {
 					opp-hz = /bits/ 64 <8000000>;
 					required-opps = <&rpmhpd_opp_svs_l1>;
 					opp-peak-kBps = <984500 1>;
+					opp-level = <3>;
 				};
 
-				/* GEN 3 x2 and GEN 4 x1 */
-				opp-16000000 {
+				/* 8.0 GT/s x2 */
+				opp-16000000-3 {
 					opp-hz = /bits/ 64 <16000000>;
 					required-opps = <&rpmhpd_opp_nom>;
 					opp-peak-kBps = <1969000 1>;
+					opp-level = <3>;
 				};
 
-				/* GEN 4 x2 */
-				opp-32000000 {
+				/* 16.0 GT/s x1 */
+				opp-16000000-4 {
+					opp-hz = /bits/ 64 <16000000>;
+					required-opps = <&rpmhpd_opp_nom>;
+					opp-peak-kBps = <1969000 1>;
+					opp-level = <4>;
+				};
+
+				/* 16.0 GT/s x2 */
+				opp-32000000-4 {
 					opp-hz = /bits/ 64 <32000000>;
 					required-opps = <&rpmhpd_opp_nom>;
 					opp-peak-kBps = <3938000 1>;
+					opp-level = <4>;
 				};
 			};
 
@@ -2528,60 +2550,100 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
 			pcie1_opp_table: opp-table {
 				compatible = "operating-points-v2";
 
-				/* GEN 1 x1 */
-				opp-2500000 {
+				/* 2.5 GT/s x1 */
+				opp-2500000-1 {
 					opp-hz = /bits/ 64 <2500000>;
 					required-opps = <&rpmhpd_opp_svs_l1>;
 					opp-peak-kBps = <250000 1>;
+					opp-level = <1>;
+				};
+
+				/* 2.5 GT/s x2 */
+				opp-5000000-1 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <1>;
 				};
 
-				/* GEN 1 x2 and GEN 2 x1 */
-				opp-5000000 {
+				/* 2.5 GT/s x4 */
+				opp-10000000-1 {
+					opp-hz = /bits/ 64 <10000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
+					opp-peak-kBps = <1000000 1>;
+					opp-level = <1>;
+				};
+
+				/* 5.0 GT/s x1 */
+				opp-5000000-2 {
 					opp-hz = /bits/ 64 <5000000>;
 					required-opps = <&rpmhpd_opp_svs_l1>;
 					opp-peak-kBps = <500000 1>;
+					opp-level = <2>;
 				};
 
-				/* GEN 1 x4 and GEN 2 x2 */
-				opp-10000000 {
+				/* 5.0 GT/s x2 */
+				opp-10000000-2 {
 					opp-hz = /bits/ 64 <10000000>;
 					required-opps = <&rpmhpd_opp_svs_l1>;
 					opp-peak-kBps = <1000000 1>;
+					opp-level = <2>;
 				};
 
-				/* GEN 2 x4 */
-				opp-20000000 {
+				/* 5.0 GT/s x4 */
+				opp-20000000-2 {
 					opp-hz = /bits/ 64 <20000000>;
 					required-opps = <&rpmhpd_opp_low_svs>;
 					opp-peak-kBps = <2000000 1>;
+					opp-level = <2>;
 				};
 
-				/* GEN 3 x1 */
-				opp-8000000 {
+				/* 8.0 GT/s x1 */
+				opp-8000000-3 {
 					opp-hz = /bits/ 64 <8000000>;
 					required-opps = <&rpmhpd_opp_svs_l1>;
 					opp-peak-kBps = <984500 1>;
+					opp-level = <3>;
+				};
+
+				/* 8.0 GT/s x2 */
+				opp-16000000-3 {
+					opp-hz = /bits/ 64 <16000000>;
+					required-opps = <&rpmhpd_opp_nom>;
+					opp-peak-kBps = <1969000 1>;
+					opp-level = <3>;
+				};
+
+				/* 8.0 GT/s x4 */
+				opp-32000000-3 {
+					opp-hz = /bits/ 64 <32000000>;
+					required-opps = <&rpmhpd_opp_nom>;
+					opp-peak-kBps = <3938000 1>;
+					opp-level = <3>;
 				};
 
-				/* GEN 3 x2 and GEN 4 x1 */
-				opp-16000000 {
+				/* 16.0 GT/s x1 */
+				opp-16000000-4 {
 					opp-hz = /bits/ 64 <16000000>;
 					required-opps = <&rpmhpd_opp_nom>;
 					opp-peak-kBps = <1969000 1>;
+					opp-level = <4>;
 				};
 
-				/* GEN 3 x4 and GEN 4 x2 */
-				opp-32000000 {
+				/* 16.0 GT/s x2 */
+				opp-32000000-4 {
 					opp-hz = /bits/ 64 <32000000>;
 					required-opps = <&rpmhpd_opp_nom>;
 					opp-peak-kBps = <3938000 1>;
+					opp-level = <4>;
 				};
 
-				/* GEN 4 x4 */
-				opp-64000000 {
+				/* 16.0 GT/s x4 */
+				opp-64000000-4 {
 					opp-hz = /bits/ 64 <64000000>;
 					required-opps = <&rpmhpd_opp_nom>;
 					opp-peak-kBps = <7876000 1>;
+					opp-level = <4>;
 				};
 			};
 

-- 
2.34.1

