Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004616;
	b=XrXmGp3MxDosPy+2FIUbuYxgOSBudb5XXMOdjt32nK03cFWfDg+olSrXDzowG3zqMI8Y
	 bukkfHcQ5B7yVDUw3pgcFYwXzodDPf9kC2APXgtm/ZeOgm8qoB7llDhwTKtb7cqwQqD6B
	 BY8NB3DmOaMy1z+mLEc1L0GOoAxJPh2DAZx8Ss1yRjpwex5KTHdPXr7NdwYDFufCnFOlR
	 P5cJw8yI0TlwLhPdUy8ycGKgo/qSJqhMN614p1O5eFFXG7AecxJncRBhiI+64zPrz+/WN
	 U6yOZ+M2orw+9g8Hm2+f8kdXPvt7U9GzrsKd2BeK1nwkkNSGMmQIaqviu3Hl+lgQmJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004616;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pJ4nCsxephVdRVu/ma1CqtuFgwfWk9CE8qIrfogWOL8=;
	b=4EFwsYNdPbt+ZyXDC8LBa+Lg4iCWcaLpv58B4O2u8OqGMAntz+5iK0PvovHjzL72seOn
	 LAIOxNraSAK1Ls5/wEoAGxCgPM2/7ume5TocMELFIVOl51MiNukcpcydxa7H4SsImCTAG
	 sAiiAZB3hPIpe4mgIsQtiZNCCbZdrodBlAHhGc5Ma5tgVCkGwpc14ZX6fBL7zFr+jv0dS
	 xI6GAi91TDvKIo9ZAl2g2WuLneSYfh4J7VwQ+odidxmeD5GOUk56LSdI8ULJsmjGaj95C
	 m+Ya/qCK9tOBO3CNeyhZD8viquz4bRFebAJ8SMDdUaTfbimIn1ysmNz4+FR/Y9faAJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OwyXLA3G;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GvsLe4vk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE8D8606A337
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE8D8606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OwyXLA3G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GvsLe4vk
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41ESY1349536
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pJ4nCsxephVdRVu/ma1CqtuFgwfWk9CE8qIrfogWOL8=; b=OwyXLA3GWJ5rhQAU
	VDeKmQxu3OI7saGOEXUBdbGprvhl9yAwCAZvj9F2D3VxRC/VykDSXo+scqlpRSft
	KDlJNFutoW3aM4YrrHd4lR7ujMSaF7S93mFMKEuvTuECTIzSVvGCHB8D25u/FuJb
	WaY7o7F5wMo529K5hHAi4ilVrcqCh/ZIiGzvP50TcvfJrQydrs7Mf+qpqA3cjM2D
	PdmHK01mpoemrH4vDSr6EznedDdTXIfrQkHB7ksVWoYPSLf98gIzAAMjbF2HihP0
	c083pEXw1TuI7e92FDDcjV+Sf4/GSLVB/lDYbDvF9LLGzp+VyI8HxVWiIldfY5Zm
	xqiKwQ==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr0bg9jrn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:34 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1c04a487203so1607667c88.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 21:43:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798004614; x=1798609414; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pJ4nCsxephVdRVu/ma1CqtuFgwfWk9CE8qIrfogWOL8=;
        b=GvsLe4vkZMMDeMfZlJsrScpt1BquzAMZeX8Nz9rU22Q23PSwqcEAVikTGMsaJqsFX1
         ArGXXBZJVZmifKdURNLDbF8fiLatuPUXU+sp8mmL8tCrSqbC2RhLwJ8ocxMte+ZNi4J3
         JU6SBrdOLd4yyvf6GVKl4AQHQAYPiI9xxZ56JvScddbwQWe8pli2f5nuNvW5zbdHS936
         1tiT+Fpo53Nx5NnmKuX54qRAzj2pqw8vvPsjTgY7d93fYTZaRB371vW3uF664/fsMkT3
         2VMjLAq6D4AvERpBo7mMjgTXUAATUOBI6vJY9rg8pNi7JolQDmjB7/5rW0P+YnlEGOpK
         BPww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004614; x=1798609414;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pJ4nCsxephVdRVu/ma1CqtuFgwfWk9CE8qIrfogWOL8=;
        b=JL0f/h5mjhYU21YwzmeUmN44Na7iLWzJeSHRplyeU7PBM+k1pCif6HA9Sl3AmqlFeA
         UWI6uiod5ZG6iDjVjcyTlb+vkyK7bRDgiuf1VXRBYiihWNCI2ub/035vpYJJ28yp0zO7
         q8q20nM/CMfLXRnF9ihOK6oSvczWEvz5tBbBrWiuWccFPC0EhK75OrHyZFQcOeaigaoJ
         Cp2kyXTPD/f7pd3KdeDCCthjSgwWHD0tluWOQE7rneXhopCvPsAfNsQjZ+SZovuHDwL2
         QisgTbd+NUBb/y4zZuTSw4vXxLUuWXkRQK3BrgxwA/a7A8DraTrXPVYaH6mn6LBul08k
         sdcg==
X-Gm-Message-State: AB4q+uFgAHS9181gp1dymt2f9Jsw2J2EiTurvzkF9+qLZJSjhm29pAPf
	jrW0qyogKFmJZBwYpmA7nRnyz178UuBXoR5RivnA/D+HjUuVdeaLwzVwMSstNrIAYIQ1XAdeYko
	Da9SK1FmqGqhoHcKlq389S6wANJKR9hGhaSYsHUymKJPWh0rsgmATSxOGBxcOozCdanoe
X-Gm-Gg: AZFdTZeG+lxbck6ia4UkYxBxNDtNgjkmo5LSz/uKQD1wj/JzK6InE3B45uIsfzM7E2w
	LE08RgFsTqCXx0JUICxeGYeKtdmThIwOAoWYF5fmtimnx7sCwQ+LmZfqfw2oM/NJ6byc/4L36R/
	zjAnI/4faHZeN9/YEi6fydWlwGiJc85hqjD1RZ7zz8QyGAAwCQ53YYmohqO6URvFpMZlGjiZW7p
	E/qQbHbqzby7FlUJh/Cu8WQ6na9thNmFQDdqINDFg29d8SlozpjkJHSSkap3QnowXc1Scema3mR
	eLL/J85GswenS8vTGoBDCb0EKKpfNqUsva7RIP5Np4POcEyzM0UKELBXBOX+yyVkXX4bLz3B8Tu
	FcwaBBKbEsWVE/OHhsKiItZCymPoqyQ7ziEUrnYIM63FcjJLWb0QUfmSnkUcdtGcGlwCe5Ek5Og
	n6O3MFPO5TD2DpRwTYkL8=
X-Received: by 2002:a05:7300:80d6:b0:386:8d2:929b with SMTP id 5a478bee46e88-38b1fc8a879mr5413823eec.23.1798004613600;
        Tue, 22 Dec 2026 21:43:33 -0800 (PST)
X-Received: by 2002:a05:7300:80d6:b0:386:8d2:929b with SMTP id 5a478bee46e88-38b1fc8a879mr5413791eec.23.1798004613072;
        Tue, 22 Dec 2026 21:43:33 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm39193983eec.1.2026.12.22.21.43.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:43:32 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 11:12:55 +0530
Subject: [PATCH 10/22] arm64: dts: qcom: sm8750: Use per-data-rate PCIe OPP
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
Message-Id: <20261223-qcom_pcie_opp-v1-10-972210baf487@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798004571; l=2359;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=XYHXlCGIHMBPD/ZyLJJ2ziiKrXbkxKW1zLTYmJ8nfRs=;
 b=PlP2AYEfEze/KQxVq1PjQVhpQHXPFoqQhNPP1r7MGIgFRR92Oy2dZFWFrfqvtL4C2MM78/AuX
 xw4h95DlUXeBx/e+XIY2f1SurwMQdMcyp7G7sXdIz3UL0q7cDZOTLGP
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-ORIG-GUID: r1apQhNdu8gwJ4xd0bmnH-FBMxoPrcBz
X-Authority-Analysis: v=2.4 cv=c/0+0h9l c=1 sm=1 tr=0 ts=6b2b5f86 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=bvY3E1ByFFb03tV5gjAA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-GUID: r1apQhNdu8gwJ4xd0bmnH-FBMxoPrcBz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX2ZsAjJL1T5j5
 JtVnWvl/7WGyOZuQDdDty3WhC/WusLPHz3NbyqYJKBfUhM2ez7jW6yfw31lSIneICvZxFc2XlPL
 8i4JmhH3IE5hAANqpqdrHv5tX0FEn6c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX9k6gfjZ1LU6G
 XBFwSpEgD+dbRLnR+bb7tZxC+9YIsiZlaRBAHzVaMRHuK28Xqm+rjMaCMSUQxlyIP4lt2ME37ze
 BmdPgG9YZr0SVf8kU77ALOtdSuSrwQ+5nhm5EhdGcwajtdZ7GwRGCEwWX5GuGoZF9YTsVfRaia5
 MWJ1soPsNUhvpprtIjeqwuHb+y2EsYxhA6qgFdicGobylwSZuyvKJs6HLs9JTtIdbO4OLk7jzI2
 gDqEHE6ZIEGg80b7BI9a6eaJ4JV3quNQaaOIWK38WrJnUgqhKJYOLgK2tZfTmbOZQKtCeBuCRQF
 A/bUPn63Aj3EiDDt/UAsmgyKWFPmTyvQraZH+U85+yb9T+Khhl0S65E+MRrESPCkLdPdmHmYmXr
 JwoX40MPhULUR4EwK0dBLFWZKb1LMFkMW4QjTPWcB3O33j+EPM2765BelU86SirNYJtKgm2g5R8
 qifVZkwdriMlYSRbxrw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230020

Split the shared PCIe OPP entries on SM8750 so that each link speed and
width has its own entry, with opp-level set to the PCIe data rate.

This allows the driver to look up the entry by data rate and apply the
power domain performance state for each speed. The voted performance
states are unchanged.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8750.dtsi | 34 +++++++++++++++++++++++-----------
 1 file changed, 23 insertions(+), 11 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/qcom/sm8750.dtsi
index 0d493359408b..ed03ce34be21 100644
--- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
@@ -5818,41 +5818,53 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
 			pcie0_opp_table: opp-table {
 				compatible = "operating-points-v2";
 
-				/* GEN 1 x1 */
-				opp-2500000 {
+				/* 2.5 GT/s x1 */
+				opp-2500000-1 {
 					opp-hz = /bits/ 64 <2500000>;
 					required-opps = <&rpmhpd_opp_low_svs>;
 					opp-peak-kBps = <250000 1>;
+					opp-level = <1>;
 				};
 
-				/* GEN 1 x2 and GEN 2 x1 */
-				opp-5000000 {
+				/* 2.5 GT/s x2 */
+				opp-5000000-1 {
 					opp-hz = /bits/ 64 <5000000>;
 					required-opps = <&rpmhpd_opp_low_svs>;
 					opp-peak-kBps = <500000 1>;
+					opp-level = <1>;
 				};
 
-				/* GEN 2 x2 */
-				opp-10000000 {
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
 					opp-hz = /bits/ 64 <10000000>;
 					required-opps = <&rpmhpd_opp_low_svs>;
 					opp-peak-kBps = <1000000 1>;
+					opp-level = <2>;
 				};
 
-				/* GEN 3 x1 */
-				opp-8000000 {
+				/* 8.0 GT/s x1 */
+				opp-8000000-3 {
 					opp-hz = /bits/ 64 <8000000>;
 					required-opps = <&rpmhpd_opp_nom>;
 					opp-peak-kBps = <984500 1>;
+					opp-level = <3>;
 				};
 
-				/* GEN 3 x2 */
-				opp-16000000 {
+				/* 8.0 GT/s x2 */
+				opp-16000000-3 {
 					opp-hz = /bits/ 64 <16000000>;
 					required-opps = <&rpmhpd_opp_nom>;
 					opp-peak-kBps = <1969000 1>;
+					opp-level = <3>;
 				};
-
 			};
 
 			pcieport0: pcie@0 {

-- 
2.34.1

