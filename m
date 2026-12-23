Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004627;
	b=kr0SmC0rW4vioQUAREHqcDrVzSJ6phXX0HKdIU16XgaUozpsuDQSZevGbB8XA3AvD1C8
	 AYXp9U+TrkMAQNj/G6/UHqYFx0K9ILN1uG6Gtrct5QSbs1Gw/B5kJaxhmUH3Wf9n42EmT
	 BA5+GoR6RvP6U+Eq572AFNwU5SQlqnEbMUnPh1l2cGgzoaubVBpTeIHrmZRkhBdA5t6zk
	 pVgm7YVSVw0Pq6x+SksiSS0GE7JZ4GsmCplxYyVx3fSbAmLd+8RbV4KGDOjIrHFfmiklH
	 oKc43VZZbFKexREiBSWHblHatcIYCFNHV/dA64NNQDYZf4NAWBKABt0YDorwZ0cFUJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004627;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2bOFWYypQwH5Y/sylijKg1f0eDS88cWdaYm2W3EzrC4=;
	b=Eu3dYQBjwY4wkwy1FEArRubnAAcV0XJgQ38I4zdKjzB2G9Ry6nv4EODtIEzE9uD2Sjeh
	 Luj+QDLpITWIAwOTW5KfypswWVvLg1a1l4th4qSfsRynJJwrPICpgOsdjy/rjKs0paL24
	 K5SOkflOI6TPjuEWLohuB6nCvwU8708wdIvHX0SitLznFN9G+PsR1UZQu6d1AEqZuY77F
	 tOLsgpPSbg1HvBmEFafU+NAkaAQctEFN4t2NyzYF9GiCiH4ljL2WzBx8O3qs+dqWjLxVr
	 wCrCXzsyqFAfTk8LRiUIC/nzSD69aBhg1vkQ9FvbMIzgfi3RVi8J3hjjTOD5KKwNmjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F7fkuxez;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=arwLf83n;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1778606A333
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1778606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F7fkuxez;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=arwLf83n
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41RPE2528465
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2bOFWYypQwH5Y/sylijKg1f0eDS88cWdaYm2W3EzrC4=; b=F7fkuxezcXbYitW8
	2yGRdKc0+fzpK/O5gQqYZ5a12PWy4L1bR3nRiDchomMXd8dHpr2meZvJZ3Br81jG
	hw6jq+LcMKiQJI2fbAOgz1xVY7C/mHk+ztzvo9o1ShvqgyY+7p/FOBiXSEtxPip4
	AIXOc+qTSAfQMvIkUo4aDkGfO7iKm28m/LUDyLCivu1B2bcGg0usPyWpohgb1CMO
	aZWK//PRpCaNEreRcTdvsFQAHNOi7ogk7DlMQNggQQZ6gRBMAUffVy1x8cvb1YQQ
	o/qz7I++wMvFFzlQrCcRH+h8K/pYL5ssD81LeEPyzcxwS1aO2mOsjTAy4IDkQVSz
	5nZcCw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr0dufpa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:46 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38acecf9349so3985962eec.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 21:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798004625; x=1798609425; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2bOFWYypQwH5Y/sylijKg1f0eDS88cWdaYm2W3EzrC4=;
        b=arwLf83nDA3ibHs52hxk13nGPLTUGRwUrx3yQ9WQ2GupTn37cWjnq4z6NqeGPXD0mQ
         /qumFjS2TA+91cOrSlaheWmH5LgSBS+qkk7KILOTtdOOtdmb9hfBa8JWWMxgHfsh73KM
         zy1H132NNjTfJlMqBJUOvXPfdYd41CU20eNfKDf3ha11pgx8Ps/BM+9w0xtNWR6GzZx7
         q8n2taVB0EjUlcF09p5GkWFK075eKSVienCHDZcyrON7CsxyCMKxqa43/tPpGs0PAX7T
         VAKsD7u0j3W7Q7luKY3ulv6+OGVPKHIGWJShJ8TCmttrO173UuPpKeACGBE+4poWNOFG
         C02A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004625; x=1798609425;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2bOFWYypQwH5Y/sylijKg1f0eDS88cWdaYm2W3EzrC4=;
        b=ygclQSxclWqbMvJEu5Zf+1WTZkcnYDV5mu+XvYUrENXfcSLxSaVCTBgK4uqnUBWTVw
         +sknWB5lOdthdr/TBkwAfVn4oRncLEZlempzbPKZytntYPJAC/bUSsTHW0swGhYExDF8
         ePDxZxy8uLhU+sx1197JGA/h/B0WFioOYpbv2pMQP+63vMq3qrTaMUDGS9FkMxuEX301
         v0+wzMSdo6pER8opWEkI8d99JDs5I/w8FohEsKSK6i1BkLqSPMymUgCbwjCHNubT3TEH
         sLAUgEoLaqnzUfhcGAttB0syvS86f8D3WYZyeoZjUCYVHFAAyo2ZIQwYFvMIR/eTfvoh
         hOUg==
X-Gm-Message-State: AB4q+uEzbr81QkmPbkd6YoAzZoM2bAHORrtEdd1loIrdD2ECxhN1jChl
	r+xLkt3OVJtv31TOA6SpbhoNmN+0qOD3WC0AJk2w7GO1cT38Ip+EK2pL02oktJaAXMleIlZwm9I
	hEKKn9wb2RTEVJ1ag2nCg5Oc0zp5iZLMDL+PImdI+MxYCurj8XRhb9XOtSLEO723fDEc0
X-Gm-Gg: AZFdTZeyFnTqJoD+TKJvduT0xa0tJ+TJ3fqr4l8Nrn6eIslaMpy9WIgkh6W3hA5jMYh
	d7DPTMGs8iHwKsd63oOlQehL4s8JW18JRb6fOFlxNsgLf1jIcrWU/htYsC1HKeOL0/pZoQ95r01
	pUAqLQcfrXo3pziyLX2iy1mjBSsSUJ+t5yLT+9CCnar7zkkeiDWWy71cYOYTzanK1SxB74v3/nb
	8+woKH57NLH8yVDqnHM+1xPqqy7J1eBcewe3Qun1gfqBMXjylE8/D5AtVWZ6rEKa0TAmQdjrIpj
	SLY/lHfpMfDPnivxcr3NguJqGQ4POW/8/pPh1f0PqRxlO5D52A0hKeMVdPkb+At4zL8JEPqpR1b
	uhMtM1q8KjZ5IIgXQ8F1k6xHM/NeAFZsBdyjfYFX9UiLGjMWw+zPESFavIMFx0lzBJ3mrGFtlcC
	92gYnu8akCyv39ZNJB8Eo=
X-Received: by 2002:a05:693c:2d91:b0:38a:3dcd:159e with SMTP id 5a478bee46e88-38b2795c505mr6271014eec.31.1798004625360;
        Tue, 22 Dec 2026 21:43:45 -0800 (PST)
X-Received: by 2002:a05:693c:2d91:b0:38a:3dcd:159e with SMTP id 5a478bee46e88-38b2795c505mr6270970eec.31.1798004624721;
        Tue, 22 Dec 2026 21:43:44 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm39193983eec.1.2026.12.22.21.43.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:43:44 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 11:12:58 +0530
Subject: [PATCH 13/22] arm64: dts: qcom: talos: Use per-data-rate PCIe OPP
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
Message-Id: <20261223-qcom_pcie_opp-v1-13-972210baf487@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798004571; l=1286;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=iJ/X4ErSM/U1rdlQJHtzimAdpNbv/EQmKBUW3llk51M=;
 b=3Ns+1SNnxaRzYuSoWfd9PKc+4nTQuCCph3Tj7EWDPnHN2EOU9C8V2+ctw1wdZjDdPmqhggztP
 5TvTRtVJ6y0CO3jyXlb8EcGb6AfEV+AFj2HzR+5CuLpSKreweqqfGRJ
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: zVTxMDafHuA7wdkN8CHMgxVX6xW_SNm2
X-Authority-Analysis: v=2.4 cv=Lq0HWXdc c=1 sm=1 tr=0 ts=6b2b5f92 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=_k9ig2nQFDp-gxZIyLcA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: zVTxMDafHuA7wdkN8CHMgxVX6xW_SNm2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX/ai/AySe05NS
 /OoiP6VqE0z+8i836on4s+EfT6iIBGa0T0/rc42l5ckUwbxWSo5Kp7Wc/hmukg+1GR+LxMdUkJw
 ltNn2mA3rmC9683tSwHYz1enceioWj4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX76etYrSOKMla
 eXGcL/ewDRq44El7V0t6t3UfFFbDOpqOKL3LNeX6q4ZkqmvCxLwBJc2RLsBzVTv00KV/MsQS14z
 8RzbWQnIlG+izgxFnOm5+KfUHpawPevmhOYsvBX1GM3q43rCL7dC0/37seQns/xtAyaxZGiAeWS
 RrWMGrqR7yyV4054+1rwLy3LF/rSkIamilqWGycmsacHd2jwKeuK8wb7rY+Fg0WcyZzWdvNyBce
 1I6+KnL8Pm21LlaPGwSK+2A1+oS2orLZuOysJTzkGacVjas+wv5U/ZvGdfxqbgQ48PChWfeLBHT
 Z54OOjlHENwCScc5k9GJHZgVaRtkRQfV2bHpRIcp4Nq67MFzVaVoPEPNcb1L2lF+WHmQUAaubtJ
 8rGRAXf6YJZ/5BqYHwnznJHqX9otcgxoyap/rKUxDHOYzmAaZe8VnNNghYA+jDsEwBrAx6gYXYE
 hgdd48hFxGNiJqS/e3g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230020

Add opp-level, set to the PCIe data rate, to the PCIe OPP entries on
Talos and suffix the node names with it.

This allows the driver to look up the entries by data rate. The voted
power domain performance state is unchanged.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/talos.dtsi | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/talos.dtsi b/arch/arm64/boot/dts/qcom/talos.dtsi
index b14952b57d6a..b8313c84bf27 100644
--- a/arch/arm64/boot/dts/qcom/talos.dtsi
+++ b/arch/arm64/boot/dts/qcom/talos.dtsi
@@ -1377,18 +1377,20 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
 			pcie_opp_table: opp-table {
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
 
-				/* GEN 2 x1 */
-				opp-5000000 {
+				/* 5.0 GT/s x1 */
+				opp-5000000-2 {
 					opp-hz = /bits/ 64 <5000000>;
 					required-opps = <&rpmhpd_opp_low_svs>;
 					opp-peak-kBps = <500000 1>;
+					opp-level = <2>;
 				};
 			};
 

-- 
2.34.1

