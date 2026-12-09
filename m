Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778338;
	b=Ltv5M3k3/L6mQJ+T9FZ1mRHzCqlpfkBAJxvcGvMA/IGrBQ+fhZt2x12oX8C4Heh6u6q+
	 OffZOVw2qGyGRAj6f8swWNPuksJ+aloP5qbcuXWDUVDEtthyqXfeTeItAJFJ7Y+ygJUYZ
	 zHsqWR8r8Uk+yX8ZEYqmQPgpk0CbtEm6WrCJYmIQxWRAgEaHNOZxbJaGkTF222bTGsbo1
	 PnxVEOigL+R1pa/tlG1o0rEvi3v2B/v+a1QlWz4Wf6tlV5hjG8N1bZhtHsKYUEBMHQWEf
	 fPp/X1YZ2awWVZcX3Uv1eKRgFofqvG9yTw+2cjgDJ5aZMw2HJSPbUSrxKnwhVD3Lgag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778338;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+KheulUnNlUyOwwN5mFswa+1ABb1+4hgh+1DPi1eYgY=;
	b=oQ3pnQCJZ4MSam7JXvph6EldX6MEaTz83Ix+ht7Pdf2OM43rWqsqM6CHiWnoso5RQesr
	 qo3B3YV29dEk8kQN4CBPVlhXOu7GMAEIkKVCZST+X3hsatFEWukFO4j7wBvV40wwhfJb8
	 RxZUYFfZnOhP18OhntSxw0SteULOjO22vYcMpFqOZlJ4XRqY0m7iBM8kAoCpS79BBbt3F
	 NlY5mZ+ZxYs5E0iI7ulQegk0GmjKl18sxvngPr9/e1aPcnnUxWTxgI8Z9dSiR/uWaQJWz
	 2JeFVR6XQmtq1nAMNdLEQUcZa3oVUoU7dqiuAflq0VE7xEbxMoQnT/SBuSDKS0E5cUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hrw7yHuc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ShozidUP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E3EA606A69C
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 01:05:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E3EA606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hrw7yHuc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ShozidUP
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8KkEKN3325700
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 01:05:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+KheulUnNlUyOwwN5mFswa+1ABb1+4hgh+1DPi1eYgY=; b=Hrw7yHuc5tg0oYn+
	mGyAT6M697k8/kQdgbi2dJXmhnMVxT/s2SmSCeUVQE0GJPTtC53XMv1YGtTlxckR
	Zu89j+YZyovKNQZ8ZIs1kZvnUL1ByV9Y5Q5d86o90+izecBnW8YkNxTas9ogGwg1
	Vp77dJEQocJ7WbertRWDxq5mTQQOYqjv6RgWOBObZ+LfTWlcAlUeaEVJoi/klnCB
	kClY7Y9bIUnj3hHopwJjOr+CVwHLM7M7xJAvC80kukFBFo3qJdwBZ3TOnLm48X3g
	FzHOiUOh3H61nxGcnCOK1HAy/vXSYCPcquNF8slzahxn7sM/gvGvHkbGmBC3C41v
	oB9udQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerfh100a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 01:05:36 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-30c58d35c0aso89063eec.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 17:05:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796778336; x=1797383136; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+KheulUnNlUyOwwN5mFswa+1ABb1+4hgh+1DPi1eYgY=;
        b=ShozidUP5HwMiHEeJPsQzX6nN+IVbIvQx4VZpi6jtBdx/hr3CW1w9aGk3QDa1W+gLg
         ha2Z2rS7j92qCvoYmyO2iZpfaZk9c1tvuhiB9zKzOEQsNbXAgEWIFbZHanhbARWLHpX3
         Fwe9fx5HiQHcLvEMaw/d4QN3oIKdSd3MO5F0MuiQonFW+ll8tOl34RXlQQEfMdYvseMi
         Li1+RLC9CZKeYYEeJw9aiw3dmk+TRHlKU+2vSdlMsAkpb+AFXznkHsOfaDCZhrPq31sS
         2zDmBNMfzXzW4tI++KL4ARk2HIUidplVOex5sYo04K9sd+pCvMuRiKU4GfOS+HNPSXJ3
         MBaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778336; x=1797383136;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+KheulUnNlUyOwwN5mFswa+1ABb1+4hgh+1DPi1eYgY=;
        b=TqhwskzX1DglRiCO6EXVyeCFh9lFmuISgeXa6v9GgYpX4THRKok9MvbUtfwyEySCx+
         IdarHmjVFFSWWHm31ikeQ9i6ehNh5Py1IFSCH294/PLb1gcIWVF70v9x20i8aJs7c4Fb
         s1yskvO3bwIzoqYQ/T7xkUHmTvg1SpjFG18opUf20YuYNOwS4SS9FVhrAbjmpkyAB2Jx
         F0glEHz62On5n2DeNhsbVB1ERRkf7uDwRlw58sIIM8H5PjWN7Q9ofvGeGPRG+I6pONLI
         hqt3YstISeM/03EQn1dORjjq+jxJdZaoogeKizsTr/PHp/1oNMRelJACpDjxOb+ocYdU
         aQpg==
X-Forwarded-Encrypted: i=1; AL+hErEkGrKZ57BOxptC5pQzcRMgx9r27In3g5QvdtIV0d3zxhPjySzhUETUR0rvE8Dkk4G6kvgFWsVFds1BitmB@vger.kernel.org
X-Gm-Message-State: AB4q+uFoBnhAleq70ioWvW4rk5eklLp6NmIOfTycQoAL7n+4WvQxpC1X
	rx5YUUlQE9JztCRTf7gPrG+06q7Li0fXHsYxwO8pkacX3fYvhy4hyj3sSTxu3puYfqci59k1dqb
	SKgPrYWcGcD15VqztjPPTxv3DwQP8Kn1+VgXMq/BiGEw6FrseQVp5A54twxSu2FDLlOkk
X-Gm-Gg: AZFdTZfIGc1OvZnsqA0wL2U40HTzMOYCLrCTSQ75Tvb2ZgF5BIf4nawzp1FNGNRZQ++
	StU4++Fn5I3Ag7OGbbVMMBiGM7ILWhdj8N5yU4H8eqDmzuNCq/3k7aTmNH3+ZqwwHdBNqPcH/FE
	82Lakl+VQjmoVwHCakOZhuRCcXfHtjgPsUXqSQ6DfxBhn37wHaDBABL5gcZ1gHWguVt3wZgCvb8
	ROwhSibgl1tDJNvcEKZiUu3CVJKK1z7BQ5UJSqwudaMW4Ss5jM9m053k1fauvEtpkmr29hIjc40
	WM1rZ4a4Mj8OhuCkMXMROtMkw0JASKzD4W+Oc7Z9J3E7GqRgjq5xCYADd2s4sqhvxaBbuKBK1NH
	jz5mu2kWF3r9UMDI8k3XETAOKqJjRwwgpdyc0/UkUD4F1q4MOqZJN1n+JACsyo9JUkySQiieT26
	coN+sPo7gZMTNhPgrSYVCH34hYw626WMygVg==
X-Received: by 2002:a05:7301:fc83:b0:384:cea9:a109 with SMTP id 5a478bee46e88-389bc938cbbmr1472043eec.0.1796778335326;
        Tue, 08 Dec 2026 17:05:35 -0800 (PST)
X-Received: by 2002:a05:7301:fc83:b0:384:cea9:a109 with SMTP id 5a478bee46e88-389bc938cbbmr1471976eec.0.1796778334639;
        Tue, 08 Dec 2026 17:05:34 -0800 (PST)
Received: from gu-dmadival-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef97905sm1812657eec.16.2026.12.08.17.05.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:05:34 -0800 (PST)
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 17:05:28 -0800
Subject: [PATCH v4 3/3] arm64: dts: qcom: mahua: add iris video codec node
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
Message-Id: <20261208-mahua_iris_enable-v4-3-5ad2ebd6d2a8@oss.qualcomm.com>
References: <20261208-mahua_iris_enable-v4-0-5ad2ebd6d2a8@oss.qualcomm.com>
In-Reply-To: <20261208-mahua_iris_enable-v4-0-5ad2ebd6d2a8@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796778330; l=2765;
 i=deepa.madivalara@oss.qualcomm.com; s=20250814; h=from:subject:message-id;
 bh=W+5RJI8DRq6JDaltS+rv3VzyXibPNg46h1TA5gJGFN4=;
 b=vIgk30Utp+36LZN0qDkREhEiP84IOjnTGyHsSUE2HSpUvXWftVkFqP1DZvNFjElJSPs9szcvU
 7CvTIavbioGDDvDwQOb650nO5/lo4N1XrbTm4Xr8ZATS80KE9B4OhIp
X-Developer-Key: i=deepa.madivalara@oss.qualcomm.com; a=ed25519;
 pk=MOEXgyokievn+bgpHdS6Ixh/KQYyS90z2mqIbQ822FQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwNCBTYWx0ZWRfXwv1e6ypqZbIv
 Dj5BxfgcdtCVu1zILx97hFNxwXH5A2DqX/t9spgY1hPqOdF+j6iKqLm8bJTwP65aYrsyyOON9qW
 /h8a5VRkvCzycVJPeuFmmZYFP4aPHn8gw+8TxYPdsYErys/+J96ZbCwicPuDMFBxKFEMb4TEGCM
 pRsB4fH8ucONrkQW2J8ajQgj86V04eccTz886yUyi6ljaPW5bKrM62u+fe7D6w5QvjqDZEw+fTD
 F+IPhqWN/I0hEr7xNOWp7hlHY/rd2UM+SVkVOel9NJLK3ZIfN+gFtfPcrulvPSqe6XMcIhwMr00
 WNRkwNVOOvs9R/b4d/NfuANoIg8wEVDFg2EerzQ95rtx/gdhbaGUByjzOvCO9OGzFpemtCN5QPV
 n2fzBdx0OeHA0eOAm4D7B7aidHwV13cFgGCluuXdvHrMEtY6tIaGhW3SCh2aydpBOau6+Bzn5qn
 qezI7Lne99Se8TDMUYA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwNCBTYWx0ZWRfX+0nPgsXIIRCo
 Y8CgDJTJeVl61jZeAMEusqSFjLiOa33v3oS5/cmxzO97fydTa5+rqKTAFdKn2ej4wADqmR02ODx
 XrgV2uHlKOV8s1Tc2MfCQZaIPnV9Lbo=
X-Proofpoint-GUID: oZZX4TwLeU417ExdcHf3NPRoFEnZBO8s
X-Proofpoint-ORIG-GUID: oZZX4TwLeU417ExdcHf3NPRoFEnZBO8s
X-Authority-Analysis: v=2.4 cv=Wv++otfv c=1 sm=1 tr=0 ts=6b18a960 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=2ggMmf_gxUOvV-BHYncA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015 impostorscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090004

Add the iris video codec device node for the mahua SoC, overrriding the
fields clocks, power-domains, resets and opp-table reflecting single core.

Signed-off-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/mahua.dtsi | 77 +++++++++++++++++++++++++++++++++++++
 1 file changed, 77 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/mahua.dtsi b/arch/arm64/boot/dts/qcom/mahua.dtsi
index e7141f8c9e0d372aa30f2ac1ecdc5941d249311d..f87f651d7bcc544a94c5c02e3c23be78dfb3d651 100644
--- a/arch/arm64/boot/dts/qcom/mahua.dtsi
+++ b/arch/arm64/boot/dts/qcom/mahua.dtsi
@@ -150,6 +150,83 @@ &hsc_noc {
 	compatible = "qcom,mahua-hscnoc";
 };
 
+&iris {
+	compatible = "qcom,mahua-iris";
+
+	clocks = <&gcc GCC_VIDEO_AXI0C_CLK>,
+		 <&videocc VIDEO_CC_MVS0C_CLK>,
+		 <&videocc VIDEO_CC_MVS0_CLK>,
+		 <&gcc GCC_VIDEO_AXI0_CLK>,
+		 <&videocc VIDEO_CC_MVS0C_FREERUN_CLK>,
+		 <&videocc VIDEO_CC_MVS0_FREERUN_CLK>;
+	clock-names = "core_iface",
+		      "core",
+		      "vcodec0_core",
+		      "vcodec0_iface",
+		      "core_freerun",
+		      "vcodec0_core_freerun";
+
+	power-domains = <&videocc VIDEO_CC_MVS0C_GDSC>,
+			<&videocc VIDEO_CC_MVS0_GDSC>,
+			<&rpmhpd RPMHPD_MXC>,
+			<&rpmhpd RPMHPD_MMCX>;
+	power-domain-names = "venus",
+			     "vcodec0",
+			     "mxc",
+			     "mmcx";
+
+	resets = <&gcc GCC_VIDEO_AXI0C_CLK_ARES>,
+		 <&gcc GCC_VIDEO_AXI0_CLK_ARES>,
+		 <&videocc VIDEO_CC_MVS0C_FREERUN_CLK_ARES>,
+		 <&videocc VIDEO_CC_MVS0_FREERUN_CLK_ARES>;
+	reset-names = "core_bus",
+		      "vcodec0_bus",
+		      "core",
+		      "vcodec0_core";
+
+	/delete-node/ opp-table;
+	iris_opp_table: opp-table {
+
+		compatible = "operating-points-v2";
+
+		opp-240000000 {
+			opp-hz = /bits/ 64 <240000000 360000000>;
+			required-opps = <&rpmhpd_opp_svs>,
+					<&rpmhpd_opp_low_svs>;
+		};
+
+		opp-338000000 {
+			opp-hz = /bits/ 64 <338000000 507000000>;
+			required-opps = <&rpmhpd_opp_svs>,
+					<&rpmhpd_opp_svs>;
+		};
+
+		opp-366000000 {
+			opp-hz = /bits/ 64 <366000000 549000000>;
+			required-opps = <&rpmhpd_opp_svs_l1>,
+					<&rpmhpd_opp_svs_l1>;
+		};
+
+		opp-444000000 {
+			opp-hz = /bits/ 64 <444000000 666000000>;
+			required-opps = <&rpmhpd_opp_svs_l1>,
+					<&rpmhpd_opp_nom>;
+		};
+
+		opp-533333334 {
+			opp-hz = /bits/ 64 <533333334 800000000>;
+			required-opps = <&rpmhpd_opp_svs_l1>,
+					<&rpmhpd_opp_turbo>;
+		};
+
+		opp-655000000 {
+			opp-hz = /bits/ 64 <655000000 982000000>;
+			required-opps = <&rpmhpd_opp_nom>,
+					<&rpmhpd_opp_turbo_l1>;
+		};
+	};
+};
+
 &lpass_ag_noc {
 	compatible = "qcom,mahua-lpass-ag-noc", "qcom,glymur-lpass-ag-noc";
 };

-- 
2.34.1

