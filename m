Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336560;
	b=Ky6nb33TZUXe/z3k52Y0vOjfTa6qaSnSo7kKKjMCPmugssSD+iv/LOS2AxxkgE4pLNhE
	 Ivg2imH2AOwCJHJas6aVY9brUBcgnQPzkINb0ycOUuvkOtIADDGb2fKANZs0yTFYnyLp5
	 PtV1YQmmrK8ZhDl34mW+ppu9pCcQYVI8iiltfY1Nu7jUBNJqVMoxsZy+IqiALwkzolDYW
	 ucTUHDrdKt0UoDn/xqCpjjtSTsHjINL+uxMpci/Du8bCkFvxluO1vIhvRd/a+TQfUhqNi
	 +B1GR8MnSQLU3Ui6IXTBG+GxAhJWmY//l+t49Q4BAoIb6sUr6JxNv1a00clS0/oj3Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336560;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=T/4snHVvljyzV52GqeQmRm9UI5Ht7Bbs/i0SqoKTkCI=;
	b=AIxDG3Llct0UcAQiEBA9867qBeeaaiuhDneZuIyi8B2KuBhErf7aG2LJGzZagRVqb8y/
	 H8q1P10zR8rHk6IDyz6TnHB+wUieMGytZqcuOs9j3wVL1FZK8PmUki5PW8tANhEqQpn9D
	 /jov6B2Yj7olRTUqyB2CP9MYlNLqWn0lTm5sbyP/M/DSRuKIPtoeUxGIypmgOAFuyguqC
	 my/IE0wK/NxveqhrQ7DhJvXSsuwwYSP21nrUKKDdLei95GWOHaXLbMML0D6WuIf+Qih6W
	 QowhxMu8WnlYcXPu8+g4bvhR0adsqkbPYiXQTtuYfrMMFt7dFpymG5Qf8uzmB7sHBLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D9XWFN4p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ec8fyXnX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4F12606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:09:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4F12606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D9XWFN4p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ec8fyXnX
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFBZL2r1749267
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:09:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	T/4snHVvljyzV52GqeQmRm9UI5Ht7Bbs/i0SqoKTkCI=; b=D9XWFN4pieBq8JOU
	Dehqdna3ltGT39ZmIz4FDTsU1437RZdwfgo33LQDG7y5na5hTqRDVnsd1B4RAZyo
	afTkyNWD4ODeWXS7MhkXXP/3nJEBJGffVIxdgFPEJYm9qmRLwL7HRz4IaBp2RhOj
	FvYCQTSdGHm7r30/c0NK9+n7VCYR5BQFklgSz312oZ74OBf6UNNcKMUOwxBsPs7i
	K1ITwVo3dHCrTWxych2Zhe53UaN/8kQBgNf1aiEyTtvmCPqlmCmGL9Dq3DfRqdlH
	Tew7Dup8xohqrqKQxSkxoNm49zvl1l3FX814K0LR8gbPhelkNGCx60p57G/u10HF
	G9ktig==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma1fe1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:09:18 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so972380a91.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 04:09:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797336558; x=1797941358; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T/4snHVvljyzV52GqeQmRm9UI5Ht7Bbs/i0SqoKTkCI=;
        b=Ec8fyXnXdGovGo3GalptTBWHNP4BZjge/9g/v6KT9YRo9A7ogVB54E54DULYpmAVNf
         wvdI3d02jtaiCZpl61Ckr9q+YZbBPnqryJoNayIqgn/g7wG8KRRI/IRU52vwPZXkSqBy
         tFJWqgiiPcKAkO32OYgo3zMyq2N6g0OeOnjfqcm/vLtq+wDb41BtulghNLEgzIvrHiYt
         /VBm7hoAS4/c7LFw48xDqA+GKmT+qx/sf1dB+kkyMGvfLJT0huDMC+PPtbSBRyYYcPy6
         0wy3DFMWsO+8MOrDZsEaJPkUHz7wf3+IJgKTXfNo8eFffnk147Rqq+I90SVtt8A/PqRA
         Wq0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336558; x=1797941358;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T/4snHVvljyzV52GqeQmRm9UI5Ht7Bbs/i0SqoKTkCI=;
        b=oYifHnItR9OS7wKAgJSHdf2/YLTkbewzY7l8DMp4WzZmXSHnmBd3z/cxVo1lAOuUsN
         yhC6GN1k3O+AO48lFZVtNXo1+ZJeH/D8D8v0Jko/GEBCNz0VsKOkFylC892W9LbOvR4t
         CBv9yx2B9vgcqV+JKuw6btIEVgn/WB9NXpdX6JvgkGL6t4UY7+yuUolOlZ+ywf51R44U
         xCGmd9fpmIjVnvaC/9n557TqNXQX077WJFsRMiuGf2VvQ9cymQh+GFCBsg6Pj7gtpxes
         fE9I8GqikAFXczcKXxVXjdTZAC2p+woprPxS5BJXdKJG0g7ZNeTKPrYlgcOnMd/PgR2r
         JctQ==
X-Gm-Message-State: AB4q+uEUUfG+VDaatpSJt/a7YhAhYjaW94bRU4+BlNha2WuPocfaTVjv
	N6YbclEBRM5cgWLAOJQaQRc2iyAh07eDRtivkuhDWqIygI8aU9OSQ9t1nguyI1H0+KLhFV2+cQ1
	vBgsH++2RdBAvuR5smU7LAq06KRBp3dGusSTJOzq+6PpMUoVDb3lqCmcd6UqsSQ3x4vTZ
X-Gm-Gg: AZFdTZcVwjFH0yAMUF2Xaj1tYGw4pMMwIKw5kCmjP61OCSUxqn+ziXvu8hn+s956odE
	Qf7owaxsXU2KbPz2AkG5J7KjFp5NEkjiux4Ww5cMUMUjvUdVbBb+0Zt4WNgOT/EoN364sCI81Jg
	PbAuNHwSCuqfr2nlrABYPPn3D+pe0AwZJt6SlakYl548I+hkTF7RSFEVWC9tprEKUkZkSyBXLRI
	NQ6VofK4DGzSP19xToe1nyzzK1jysW1ixoZTZiGoSny1YMTzlv0pfrG27oqd3uBrtt/Fb4u2+lV
	eSeOFSWPSraGjgO1hM015LWhRMBdFVslZY+tapZpYathpe5hWuMJrc/wtPS1GNbBLG10UPJMnDd
	3tUC2Q8xldD4KqZ210XMh7fkY9HBKtdgW+Bb5GfLeTUvhrWBLpvRYJXeTUHgvoB1P+jxI3Nyujq
	ijhuY=
X-Received: by 2002:a17:90b:398f:b0:3ab:a3ee:33ad with SMTP id 98e67ed59e1d1-3b9312e9baemr2240783a91.22.1797336557702;
        Tue, 15 Dec 2026 04:09:17 -0800 (PST)
X-Received: by 2002:a17:90b:398f:b0:3ab:a3ee:33ad with SMTP id 98e67ed59e1d1-3b9312e9baemr2240753a91.22.1797336557215;
        Tue, 15 Dec 2026 04:09:17 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4acesm3716665a91.7.2026.12.15.04.09.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:09:16 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:38:50 +0530
Subject: [PATCH 3/9] arm64: dts: qcom: hawi: Add camera MCLK pinctrl for
 Hawi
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
Message-Id: <20261215-hawi-maili-camss-dts-v1-3-7ab989575adb@oss.qualcomm.com>
References: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797336537; l=2017;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=idOq45cx/3l7clg/lKNbGWg5k+THMo8wfJ3lc7GIlP8=;
 b=zqFouD5kEZc7by5oPYy28A2ZWB1c+CceXXly1Yq2KpxJz5mbCKv6HaTjIBWaipk3gZfx14DK7
 1T3yEuBfiTYAa91RWxJCjlmAvIZjHmwNBLXT/P7AsVd8KAmTo3YNm/5
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfXxx4uDsHT8DXV
 QVWLxV35+Ue1Y/HnRsnQovNaSWbXXtLQiYJu8xRX1a8Msbjl5t4BU801VyofrTyEEet50SHX+AS
 AQokFxm8pLqykAdkX+G7MhlLfRFIq2E=
X-Proofpoint-GUID: OzZFshdMAXQW4QxNbojERLj0RJKj0xeO
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b212dee cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=LoLYTzTP-NOuDkKnZLgA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfXxANTLtE8/mlw
 tUl8em3VuxWcLVj0/miRLvusxuIEnuUOcrD8r+D4Y8Ft0bhGPqMQJ8790rLPtaGcfolBSRV8GJW
 mQ3qYBnktyLqH8VNlOW589rnUAujxMFuggOSWNbeWGTyZJguzhWX7uJI54nrtD1JNfA7o1henD4
 duIjGI+FVca/pI3d1gAIDPERcZWPY5cyDyauhrkOR2psHHcf1f9aFj1b7hgAW5R28nxyklrHNGX
 4Wxwq72hmRJ+HdtLvncB2zGj8LFm+xY5nHTt6tdaa5L0Tea8IHINQcO8BN39tcJuW1ypkl6I+o+
 kzTZXeEyFwJFiZwFqWoLnF6qFbtHtxBc+Nr3yrdoGKPz642qkQSF2iOQjRqCB6YU9nVwDOq7lBp
 2ag0Hix7sE5NWG5PaUMBxIiPIbWbyW0Y+79xEJLR8rVnzOKOnIZCGeqf0ySB7nv3XuO+AdHCQ7t
 7QQJFAyTH+TfltLzVpQ==
X-Proofpoint-ORIG-GUID: OzZFshdMAXQW4QxNbojERLj0RJKj0xeO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150048

From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>

Define pinctrl definitions to enable camera master clocks on Hawi.

Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hawi.dtsi | 56 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qcom/hawi.dtsi
index e5ab183316a5c037236a29d0a8cd6f40b9ee978a..ed6c7e52ccd43ac3b9d12eb1f9aadbc2f9301c40 100644
--- a/arch/arm64/boot/dts/qcom/hawi.dtsi
+++ b/arch/arm64/boot/dts/qcom/hawi.dtsi
@@ -5416,6 +5416,62 @@ qup_uart0_default: qup-uart0-default-state {
 				bias-pull-up;
 			};
 
+			cam0_default: cam0-default-state {
+				pins = "gpio89";
+				function = "cam_mclk";
+				drive-strength = <6>;
+				bias-disable;
+			};
+
+			cam1_default: cam1-default-state {
+				pins = "gpio90";
+				function = "cam_mclk";
+				drive-strength = <6>;
+				bias-disable;
+			};
+
+			cam2_default: cam2-default-state {
+				pins = "gpio91";
+				function = "cam_mclk";
+				drive-strength = <6>;
+				bias-disable;
+			};
+
+			cam3_default: cam3-default-state {
+				pins = "gpio92";
+				function = "cam_mclk";
+				drive-strength = <6>;
+				bias-disable;
+			};
+
+			cam4_default: cam4-default-state {
+				pins = "gpio93";
+				function = "cam_mclk";
+				drive-strength = <6>;
+				bias-disable;
+			};
+
+			cam5_default: cam5-default-state {
+				pins = "gpio94";
+				function = "cam_mclk";
+				drive-strength = <6>;
+				bias-disable;
+			};
+
+			cam6_default: cam6-default-state {
+				pins = "gpio95";
+				function = "cam_mclk";
+				drive-strength = <6>;
+				bias-disable;
+			};
+
+			cam7_default: cam7-default-state {
+				pins = "gpio96";
+				function = "cam_mclk";
+				drive-strength = <6>;
+				bias-disable;
+			};
+
 			cci0_0_default: cci0-0-default-state {
 				pins = "gpio109", "gpio110";
 				function = "cci_i2c0";

-- 
2.34.1

