Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797841774;
	b=AQDAevmyQ5MObYEHZ/AS4+w0Mg9UXNGP6yLhzjS3fa77jcBCFrriswB6ooZj28pVSG+Y
	 16myhJ2I89CsVOPXX6jVqzBijQLCJG3StOk6tPAy60EZ6c2N6/FMF/LvcyHVIlUlTA0Dp
	 gEdEssO6c1TPmLqQroEQMG20ZVWhJKXGtFKfkHWuPCSBzuegisYV8vd/CJJepNkZ9ruPq
	 J82GONnGKJ9qiI48sdMpT8qc2T1efLzJKyqoc5PB9itA4jPkXuSjTtZlqTAUB5sjT63b5
	 xx8bWhI+GMRJFulxHnf+WaRPfI8L8P+G9othF9+87rkLiQuOEI81LOmO1BCR9SGLtsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841774;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=i1PEwToiax/f7+40tf7bk4L/ZoeB3IzH3cnqrOz1bGM=;
	b=QYz3YH758rBWUeW3DvicqcUqj4RHG5wwgxYCByMx/wWhEE30UUtK9k0vjanYRyoGEtNV
	 SXIcD+HuQoiE/EMTiRLyxQgU4nzsVc8iyLL1YKkRG/n5BvKGFr7pcEC9GESCi9v31oGTY
	 PCi2sL33JmiGqZxriKAe6zuGlNx+Zo7VEZFYsrqhkt1cvZLFj0VU1R9M/oXgnPgDWZjH1
	 HWRf2zkX1+WsQ035ldq6IxU0TSjaAEZv6drs5ZZbKAhLZjaD4RhnLgUi1gRld2YcQNhGp
	 zqzYMR/wNqBXjU2OL2AD7xXN1P8QpscUpc7FqLCkRPKSM+YNyG2OaPkyNJtXfUPgkzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kbSDSirr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DL+KM2xi;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A537606A335
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 08:29:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A537606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kbSDSirr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DL+KM2xi
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pFGW4097363
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 08:29:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=i1PEwToiax/f7+40tf7bk4L/ZoeB3IzH3cn
	qrOz1bGM=; b=kbSDSirrcRanoF9c5/BOw3zd9TBLRGRegapOl4Dki8Oloc9+dFe
	J6D4mb/AFHOgq40Nyu86CFJ2FaFUFljN4ugTHsJPdsRwYqvV9Ljkss6Bw9nlqR7I
	/C9Zt32sc1l4ZepwmNr0adQtLpKKHJESMaKbvx6RATttOGYQec4R9fPoE9qk+nKq
	uRHbVgT9C1zq+r38izv+TpbGoxmKbBIBzWu4kEmGsJ6qIzFgYfrbVMnhtWufwcEq
	RrnDCDPunBAsEwUh/ywcdtXSEzN0blufWLFSas9Gyrf+CyvfQNmjFkXrYGi75kJT
	BBOdXiphGKUQR2pEiscBkkik4b31EUV3l+A==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpyuj06g6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 08:29:32 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1383723dfddso5412187c88.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 00:29:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797841772; x=1798446572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=i1PEwToiax/f7+40tf7bk4L/ZoeB3IzH3cnqrOz1bGM=;
        b=DL+KM2xicjYEnmtPG8ujgHjwis/9Kfr7NiTC+EWkuZY6DlsuURfjtU3qQwGOZPfZY0
         Gt11sIfMjFc8MjmT6FGyl3Eu1iZK1RyYe77At4QPF7LmhsLOAYDsvo2Jt2YgRmxh2dIf
         lAhXDT0w8UbkcOyFZD2QLECeDqmi2uZWIKXWV+U0xpCuw35W+qfcKZ/bCjmLGgzhjID/
         fj/EJacmh8iLNGcq3hE7cOFq+vQLT8BzRSTB62DfGaS7smFQheNxLO+QxIADEa3gv+hJ
         tifl37VxiFGM7Hnm3p5A2+Lq4HGO2BKXyMjz+6JtcuEWQ+YGJuMUiUU9zNSgg1FI5D0+
         /ivA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797841772; x=1798446572;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i1PEwToiax/f7+40tf7bk4L/ZoeB3IzH3cnqrOz1bGM=;
        b=l93iL9RWP4k4XfK+yp05Fly0d7nDlBehdFqtzIKTR7Pu2VYVn/GZgSLrOLYl9KjAPx
         W5j9Nlx7+nuxlP5O6JPaSfbSVq+co1q3VIxEByxKLXykaqGQDsOU1fGTYre3uN1AMEED
         O39GYEjtaspVnBjCQep3gKVqxzH6z87fXtXRowYlpFwj4qJ4i7HNf/dyyPvNclMqDcuG
         acdcsyktC3zvQOYYK0CyLGqJMJGlw3+MYUzKlEOHZcl6ijcYl3EMduRUyNuHthgAoueN
         zd0jpKsQ9m5jX/6W7vHHhKfncudf1zlZ34GpHkPZmY5Yf9YI8Pe9VSi6mEAg+KJHTo0F
         SsLw==
X-Forwarded-Encrypted: i=1; AL+hErEjtUYTV8OfZf+xztSSZyItI3M4CGMvAOeJSB2051r5PmEJ70LK6ijMEaWek3XeRW8a/lGAjEmgL8l9edxk@vger.kernel.org
X-Gm-Message-State: AB4q+uGzyZGdJs9VPwVEoYkYi0sBEhQ4E7xZ48S94SqR72TXOeSqEb/F
	fzE090BmRwAx9NebJuhhyF4McHo46+QV/p/zhLgQDDUSyGKuESoswuYxZ9hnZt8VF8wMbDUjItw
	/FiJHmWZ48ttrtnjhFg1tPRGs8mBgqJcNrDk6+yccm/cQOk/e0Xi0OiC0Oleo9bX60ZBc
X-Gm-Gg: AZFdTZfvKOhoHbCQsJc3EDAGTACEYhNM6gDjMbDpaNLTkLGoF8l5BYT1ZV+d+TUwvuQ
	NaTmkzivqlYoVZp9b7goiL3OhbovuxRjyEunm0nDsZPaMTqGFMmuUouZqIhvnhUuxBaA6gaPaeY
	QCCptlnd1CsnLxiOfDb/qzkYrMIGqN3O6FNC2qVsA1eAQ/WCrLx1+ucRkxaL6Q0vhPgQotNVUJg
	oQVZ1JvyrystcjWxHuwNIDjGhFFIZXSxYK4lpcpGrsZK/93G3+p2Z10B6XraCIBblvTQNcPnuUR
	LsSOtBjrexBkhj6Q/DaYcnLD7Dq1+su/lTxnqNKP5DwY7JtiqRQp4aM06EuBUl0Xw8bzdshg8A0
	vEm5ZdcWjjEoF8L/2QpCWhmZlGGEciM06x0wHA4QMEswLL5fJ/i3IXFaWBqtjwvp1Zjc9USWXC+
	1oC60qRos9OX3nH9Oj3ydtIHUfVIqhxowBXZSZ1QNa4t4=
X-Received: by 2002:a05:701a:cb8a:10b0:1b3:b3de:9228 with SMTP id a92af1059eb24-1c14f468d48mr6699931c88.8.1797841771937;
        Mon, 21 Dec 2026 00:29:31 -0800 (PST)
X-Received: by 2002:a05:701a:cb8a:10b0:1b3:b3de:9228 with SMTP id a92af1059eb24-1c14f468d48mr6699899c88.8.1797841771368;
        Mon, 21 Dec 2026 00:29:31 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm22520562c88.1.2026.12.21.00.29.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:29:31 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Sashiko AI review <sashiko-bot@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: [PATCH] arm64: dts: qcom: lemans-gearvm: Drop duplicated reserved-memory nodes
Date: Mon, 21 Dec 2026 16:29:18 +0800
Message-ID: <20261221082918.620548-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=A4/5rKWG c=1 sm=1 tr=0 ts=6b28e36c cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=rUCRJp1dR4LrH1ovfQ4A:9 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyMyBTYWx0ZWRfX4xR1c/Hy4xj3
 VRmPB0pHb0qay/96/0eNPlrKnpX5YIMHujocBfo9foptQwlMF+zpblPI8F2alm/nnMIWQ8sOnGh
 rLAdOyI2hzyTuCDX7FfQdDx74YZ6xt56js78HILGa1WY89IdmCduHrZKdvUNtD/E6WgdI003Tah
 HxQ32ZDHpTbGQpjcXpKqcHTNgB+VSmxBbN+r5KpnLPBF/12+4LI4Y1HinRuH0K94KbFI/hDjGel
 19+YJAtG+9NUkTNX43sKtPD1fJPCIRvLbb/IyeA8GeHTOXLoPQaIMbj+myrjMdRteggPqjQDCn8
 SwQn6nGpPVNKGe62ZaYJXNDjwa8THaP88NwXccpCvhrMygVtxQvu+w1VjS/lzkaf3u/zNWAuY20
 uRRG4knEcDvvZF40uN79DwFGYo01RyxE7Q3Qm8/QYFMR6cXD2g8jQbAK0pz8flE4o7D8jGX6RTR
 y7mPs7dXxbOVmTnQcmw==
X-Proofpoint-ORIG-GUID: bMFdLbz-sf5FVCDKwM3pF6cu35-8JPj_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyMyBTYWx0ZWRfX/xN7dQe8bfzi
 FHUAvKBit4eSuutS7zjzUYlNukd91N9lStLZ+566GqXORPQ442UFq6HW8asLGbGptD+V4gMBKHU
 Pt1xYrjsO//pMOQBu+3IvdaSgGQAZ0Q=
X-Proofpoint-GUID: bMFdLbz-sf5FVCDKwM3pF6cu35-8JPj_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 adultscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210023

lemans-gearvm.dtsi includes lemans.dtsi and extends &reserved_memory by
label, but redefines nine child nodes with exactly the same definitions.
Drop the duplications.

No change to the resulting DTB.

Reported-by: Sashiko AI review <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-191976@kernel.org
Reported-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Closes: https://lore.kernel.org/all/e889490e-a2ad-41b0-94b5-4602dd70ab73@oss.qualcomm.com
Fixes: c1ef028799fc ("arm64: dts: qcom: Add device tree for Lemans GearVM variant")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi | 45 ---------------------
 1 file changed, 45 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi b/arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi
index aaa8d96dfa61..796cf687b317 100644
--- a/arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi
@@ -2460,11 +2460,6 @@ audio_mdf_mem: audio-mdf-region@ad000000 {
 		no-map;
 	};
 
-	firmware_mem: firmware-region@b0000000 {
-		reg = <0x0 0xb0000000 0x0 0x800000>;
-		no-map;
-	};
-
 	hyptz_reserved_mem: hyptz-reserved@beb00000 {
 		reg = <0x0 0xbeb00000 0x0 0x11500000>;
 		no-map;
@@ -2854,16 +2849,6 @@ shmem63: scmi-mem@d003f000 {
 		no-map;
 	};
 
-	firmware_logs_mem: firmware-logs@d0040000 {
-		reg = <0x0 0xd0040000 0x0 0x10000>;
-		no-map;
-	};
-
-	firmware_audio_mem: firmware-audio@d0050000 {
-		reg = <0x0 0xd0050000 0x0 0x4000>;
-		no-map;
-	};
-
 	firmware_camera_mem: firmware-camera@d0054000 {
 		no-map;
 		reg = <0x0 0xd0054000 0x0 0x2000>;
@@ -2874,40 +2859,10 @@ firmware_reserved_mem: firmware-reserved@d0056000 {
 		no-map;
 	};
 
-	firmware_quantum_test_mem: firmware-quantum-test@d00f0000 {
-		reg = <0x0 0xd00f0000 0x0 0x10000>;
-		no-map;
-	};
-
-	tags_mem: tags@d0100000 {
-		reg = <0x0 0xd0100000 0x0 0x1200000>;
-		no-map;
-	};
-
-	qtee_mem: qtee@d1300000 {
-		reg = <0x0 0xd1300000 0x0 0x500000>;
-		no-map;
-	};
-
-	deepsleep_backup_mem: deepsleep-backup@d1800000 {
-		reg = <0x0 0xd1800000 0x0 0x100000>;
-		no-map;
-	};
-
 	trusted_apps_mem: trusted-apps@d1900000 {
 		reg = <0x0 0xd1900000 0x0 0x3800000>;
 		no-map;
 	};
-
-	tz_stat_mem: tz-stat@db100000 {
-		reg = <0x0 0xdb100000 0x0 0x100000>;
-		no-map;
-	};
-
-	cpucp_fw_mem: cpucp-fw@db200000 {
-		reg = <0x0 0xdb200000 0x0 0x100000>;
-		no-map;
-	};
 };
 
 &scm {
-- 
2.43.0

