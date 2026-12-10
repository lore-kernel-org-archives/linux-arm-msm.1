Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871861;
	b=Sy/E2EsziWJyqCRREWBuuIUveO6RiXXJPvFtzVKXIz0EpgE+T6OzQQreiELOU9kYtVZj
	 Qelp0wYMHNhVpUYAszEsLSM0E4/bBIKZFuUSgoJg7DHvDMPCnE9VwfV7pvGsOXrHBghcX
	 eU+6ICzljX/OohCeSqBEkij7CVkDXpeNyMGMufRUVALchuL/PU21zOhQKSbIegoT6cIli
	 9lMC15d5j/n8w5Kq680D3eLyOlwBKnIODhEj8P+zzkKfgoRk2vq9f/lgL7ctT07TASrmH
	 axy1hex6aiW2KnuUsfBG1LknIWjbqP4UKJgRLFha44hXGLKeB+r6ydpPo+CrK+tNXfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871861;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KgjeEn27b6ONNPe818MzH8cdwHA3lIoxsAHIalsa4pE=;
	b=YHPWkMpTZxHPugGCRu0yGv0Oez+0WvioPPbqHudSo/Rqb4AJEfaihrbp7i0WTdortt2G
	 YY50uRUHPBotW66yMj+pPSnkN4esrXh9QqV9grtfL+Qhl6/sG4sWsD7L50f8Vy4jsiw6r
	 Ua+MiMwGd1Hm4cQOmMbZyx17tQFfmAu3tIT88ONXniDXKjW6YYsKahlA3NMaRCWWHKn5V
	 Tz2y0f58QWJl6Y93Eb/MPtBGmtkZi0nHOS6aLl4WjVXFXx3L0pBGmm/U3/ADJPN/gBexH
	 2g8KnLKQmMfT0i6K9h88+7vMY1g5iSYkjbevefYYR4wNqfZr+TVkGd4j8RQ6NBE4q5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=galtO61C;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MgGDeK7l;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33DF2606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 03:04:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33DF2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=galtO61C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MgGDeK7l
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9JeTDO3562734
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 03:04:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=KgjeEn27b6O
	NNPe818MzH8cdwHA3lIoxsAHIalsa4pE=; b=galtO61C8vLMXMgampHjtatnt7u
	WSaxwANPZ4LGxKs3U98lba52MltU2npWHxdDYH/ESksTc8YNopOdHXjHY8jVrhjT
	iX2qpM2Jjo9VZXUcER/N0kNRmLo+ozYgcVMTzjyWUP/YRhrAeLh8wezm2WHFImaw
	835vBNasHYZ371eblO2Mau1HVzav9csm5cpdxeChgYvkotTMXG4UkNWvTiIidJm+
	OUMsYsfJVm13tt7LMeumiNMKKF14H1erRvf8CmbwyKOvr/so4ofsmdWtBFpeEoqe
	X1puu0zk3IbaRo2hM+/hsKMdgOKDj0U/W5t1mqw27j2RfwAvvrZ5Pn7nYlg==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfdbpsaby-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 03:04:20 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5b37993ecso4499309c88.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 19:04:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796871860; x=1797476660; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KgjeEn27b6ONNPe818MzH8cdwHA3lIoxsAHIalsa4pE=;
        b=MgGDeK7loaZSvAqNn9rEqxzfhrnJlpLQ8XCdylRnKTpP1OZKbBY3ItZBuDNyaNlZau
         hsseTd/matjVEeRk2U3fnTvEjA367bUkISyDgUqdWxHQbaJzgH8IeeeNwVltT1oZjc2d
         FUscnaoIylt0N4hHzL1TQJ0pzb+rLs8soGxmDFDx3ZoelkL2htBJHoD2ZbEguEpdLmpr
         X2W98/bVFDn7Ar4z3pHy/cvgS7C/XZ/iB3na3t2eIHdpF9bQggHkxHwn2HWrYj6bgew8
         sykOjDzonbAqhtA/vo+zCnEZGwE7qBgdQgEpChk2CaddSCL+X3bjbUx/3ZWP7Re+S4zr
         JayA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796871860; x=1797476660;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KgjeEn27b6ONNPe818MzH8cdwHA3lIoxsAHIalsa4pE=;
        b=af82KVecMA5pTiLzrLQuQR6w7v5UwwpgmDFgvsnqnOtt5uTWFZyRQnzN9XTc+43sz+
         2zcz/Xt1hq8hB+k4hrtmGePvYVLGBRz4EOXLgjFoc3+Rh93kurQiyUkRYYprZtuFyR80
         OBTEynLUBA/mqpfeCZggPerTFexpnlew8aLLRw/bWH0uHS0kgdAjFKWnkebCN8Ao5oWN
         Sk/8heWxXahNiZrZ1W/Y9vXM/t0QMz3J/RTUMfZdeAnO0ccGlvZwgY9+BLfrzGgVWkdV
         BKYZ5LFCqP7E8LDaA0Vv3qXoRAhHFgFO1qwCYM5zRpXGKug9cBppyOuGBOFody/IUM8N
         2ZLw==
X-Forwarded-Encrypted: i=1; AL+hErH1HzztTbZQUJ3kBqqULj9WWIPwbQPqFR2z5fkx2K7GxVURgPuyxfEGB7QpF/vTcpdIFUztj09pgs5aLB0v@vger.kernel.org
X-Gm-Message-State: APuU4Z/bMCWWfD87KayG28IBka7i3Fro/tqInas7UiR0N9xcStzQ7TZ/
	B1O0dyaNuPPeAoLnuP9i/FJtGcUptqzKGLJrs2CPRnBtRYEobiwSyqIu2D4JNVezDZtRNttzDBg
	txe5ikXyA1vv4JVGn0CeE5Hu+oC5d3Q2RMj1T3RQROdA3fdo8t6Pv1f33OlMQ4TnHbmzk
X-Gm-Gg: AZFdTZcX4gKdleidN9QClmc357eAeQcZOkmkvJHrorWHt6HUQz/Q1aavaK82R/fC7FU
	8q4knPDPUn/xPBxxAHid5kDkD1gYVD29/nxLEMbl0ICtmY4MoA3Ck5ION8UP+o7mKkryF+2SPlM
	+gm77efr4hPbPGBqNTSjCfJdST9d0pLCabgknW7ZUJfc8g6Wu0S2h1BpcPoe8cukSifosHJsFHk
	CAEpTs+xNBIWfm8rwo7FMDmTCM1b+Uqc3Lerv3m4TDwOSm6EQw6hee23UhvrgiCoWqaso022iVz
	NQz4cM3kZrAZV6hKK44vK5pDLvaBmuU6EVNlNKD8fcuQki+Ev90+4RGCcMgVY38xPtyAU8v/blp
	QtnGDEido2py+YxJx9pbO/3bp3jIcQZJ01fgOVXO07UqGMnm9jMJSCz8qinmchfUq/g6XA/YUjE
	TihuNPVUbVudbhZbK8kjxUdkwTRm6ATOZX
X-Received: by 2002:a05:701b:2041:20b0:177:9a5b:a89 with SMTP id a92af1059eb24-1b5fe8c1378mr4424078c88.29.1796871859811;
        Wed, 09 Dec 2026 19:04:19 -0800 (PST)
X-Received: by 2002:a05:701b:2041:20b0:177:9a5b:a89 with SMTP id a92af1059eb24-1b5fe8c1378mr4424058c88.29.1796871859243;
        Wed, 09 Dec 2026 19:04:19 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm28560747eec.3.2026.12.09.19.04.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:04:19 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Deepti Jaggi <deepti.jaggi@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH v2 1/2] soc: qcom: socinfo: Correct SoC ID for Nord SA8797P
Date: Thu, 10 Dec 2026 11:03:57 +0800
Message-ID: <20261210030358.754233-2-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210030358.754233-1-shengchao.guo@oss.qualcomm.com>
References: <20261210030358.754233-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAxMSBTYWx0ZWRfXy3WEhrbiQd+k
 ov61NmNximDvIRSaid2uSsDLxWlRFy8hpvBPG7D17rHqAYl/RhWP3AskTj/OmYLpnm2ggQtfwT+
 y+qV2tq2U8hc3NANhcTa4Sf1E9lrHDA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAxMSBTYWx0ZWRfX4JN9/EsjTgB+
 mMZ4F/N/nKnPonmFizbLSjCtoCJ8kAq9F8iwlsDza0PXBvl/0HE8Q24jUKG2HiR1vukwTCgiMHA
 aeUM0zA9QdaH/W6H7HthwzrBoh+ZdEJVIM6Ifihm+qZ29K7bWw2v5+sAUoqW/kEVkjySbetSS8U
 LF6lO0pvSDkLq6nLV3WmgYKroh+2pdvQCJXbvh1JNrK0sbgXYChfcQey6vxk7pLHugMx+KDCGDg
 nL2MG9ET2wQp+7IkRRwwcZT6dDRv+w+hnLNPuJTz+k3MKZN9fYmTq4lZzpFpYPcwky+CPN6mWlk
 CFUIJcXOwPCSlmCGZZxJbWBk6K6/fG6gwbt+o6OltnYkEellc9IrPvUcwkGglHF9GTx+pYIhUPa
 Pd5TwGmFTtuwz474KRh17nwJcIbrTEfrKm2DBRvY/8E8NZljjgAUJRa9x6xd2dN1GJa7p7GmMJt
 8duXIs2JNVP40rfFVKQ==
X-Proofpoint-ORIG-GUID: WcFjtq46NKyvmBDFIFfL-KKegnIL7pCM
X-Authority-Analysis: v=2.4 cv=ZYKIpcVA c=1 sm=1 tr=0 ts=6b1a16b4 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=7hvOKoLgy14yJmyOurQA:9 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-GUID: WcFjtq46NKyvmBDFIFfL-KKegnIL7pCM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0
 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100011

SoC ID 690 was added as SA8797P, but per Qualcomm chip info that ID
belongs to the QAM8797P/QAM8397P Snapdragon Ride module SKUs of the
Nord (NordAU) SoC. SA8797P itself is the default chip info variant of
the family with ID 648. As a result, boards with these modules report
a misleading "SA8797P" as machine in /sys/devices/soc0.

Correct QCOM_ID_SA8797P to 648 and add QCOM_ID_QAM8797P for 690. As
ID 690 is shared by both QAM8797P and QAM8397P, name it "QAM8x97P" to
cover both.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/soc/qcom/socinfo.c       | 3 ++-
 include/linux/soc/qcom/socinfo.h | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/soc/qcom/socinfo.c b/drivers/soc/qcom/socinfo.c
index 1b18f3d7c061..37e6964639cf 100644
--- a/drivers/soc/qcom/socinfo.c
+++ b/drivers/soc/qcom/socinfo.c
@@ -553,6 +553,7 @@ static const struct soc_id soc_id[] = {
 	{ qcom_board_id(SM7635) },
 	{ qcom_board_id(SM6650) },
 	{ qcom_board_id(SM6650P) },
+	{ qcom_board_id(SA8797P) },
 	{ qcom_board_id(IPQ5321) },
 	{ qcom_board_id(IPQ5424) },
 	{ qcom_board_id(QCM6690) },
@@ -565,7 +566,7 @@ static const struct soc_id soc_id[] = {
 	{ qcom_board_id(QCS8275) },
 	{ qcom_board_id(QCS9075) },
 	{ qcom_board_id(QCS615) },
-	{ qcom_board_id(SA8797P) },
+	{ qcom_board_id_named(QAM8797P, "QAM8x97P") },
 	{ qcom_board_id(SM8975) },
 	{ qcom_board_id(CQ7790M) },
 	{ qcom_board_id(CQ7790S) },
diff --git a/include/linux/soc/qcom/socinfo.h b/include/linux/soc/qcom/socinfo.h
index 1241a26008b6..764eac66c74a 100644
--- a/include/linux/soc/qcom/socinfo.h
+++ b/include/linux/soc/qcom/socinfo.h
@@ -170,6 +170,7 @@ enum qcom_socinfo_feature_code {
 #define QCOM_ID_SM7635			636
 #define QCOM_ID_SM6650			640
 #define QCOM_ID_SM6650P			641
+#define QCOM_ID_SA8797P			648
 #define QCOM_ID_IPQ5321			650
 #define QCOM_ID_IPQ5424			651
 #define QCOM_ID_QCM6690			657
@@ -182,7 +183,7 @@ enum qcom_socinfo_feature_code {
 #define QCOM_ID_QCS8275			675
 #define QCOM_ID_QCS9075			676
 #define QCOM_ID_QCS615			680
-#define QCOM_ID_SA8797P			690
+#define QCOM_ID_QAM8797P		690
 #define QCOM_ID_SM8975			707
 #define QCOM_ID_CQ7790M			731
 #define QCOM_ID_CQ7790S			732
-- 
2.43.0

