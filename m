Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906037;
	b=f6P6bi2p7dYxZY+P9cP5p8HChEKRxWOdZ8WeevQd74Ll/3TWS4ZlZ8HaNUGQbNoH0lSO
	 o6IgVaoSEbYMgNOxmrZty52PZ7JnugYqk6f4XN1YnKJrDIvY/EeyqGiSx7YFSikabigIT
	 t2KakIh/srpXc4NDKFLBvRG4z1eXL1bx/WS5rUnh5w3em7Qmr6diC+1n+Mq5d9HRap8Mu
	 vz5zTU5ZpxTpyPIZlaX5prEGSIrs9F4EjjPpPcnvKFfDaEdGDe4X8ErcVb44v472SsRh9
	 s9T6ExddkxvH23gGhmHrF/MGoBL9ssMk+OhKPx0w7oaA65yTt36I+r0469G7vBouJ/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906037;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=gTZaPh0bLtTVUDYls9N3d3ZVCntulRoh6Mx+g95FHeI=;
	b=zjMFYzryhpzIXeM3yMQPGWUic0Oa6skHdCIebrutYGg7mbVkZh9wbZTx3fWSLyYHv2cY
	 YzZ7U8uEDFc06qZxXDTFT6NxuVYmccQQYiOron8UMEuFzLTS2PA7Av5ddfHl6qEyPpRSR
	 sSA5z0Mzt0aZGtWHd+RyvAM6ZVz+JBOasgTJdwHocTQ8EF/UKK5mYmSfRirG9vtquJOKq
	 4IvzTdZIuX96nPLYWrzlxnnwDKcSzPYx43SYOyNhTC5z5TQFuFgPzu5t9ID7Dva3sV8KW
	 QhkMgLRRnDkqlepk1Xxviiw7vpNmAyobPk4Jpvez0wqcAoa/7oMGsAJr1A/5BZdq9dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VwCh7bDY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g5p83YNP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99CAF606A6AD
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 12:33:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99CAF606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VwCh7bDY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g5p83YNP
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7OBPv3749388
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 12:33:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gTZaPh0bLtTVUDYls9N3d3ZVCntulRoh6Mx+g95FHeI=; b=VwCh7bDYe3+jhWeB
	DAWHlLHhHRuyK9fS2q7KGzk+0V8DlCW/5T86CUtXxdUFVIbygX4qiQ1rM4FT+pei
	ItCc0LsewKmZgasXMMCze77JESF//OUGzzjfYnRszTNTDZGRPEpxD48dZ8VhaHqf
	/qoScdjT1u6lbCIS6e/EbViF2bn7ieEadR9iJg2Yl3uQYM0bQiSdBGSVfNIDMx40
	7NmbslaWlPBkEVrYZpnAqebMgw7WvNI5cHk/mjYcKB184weFrFTZRB9Bwc2Kj9ni
	qI6okvsn9eYif1t/k+QEXw1asxtQ+IVhFkubDB5PNQ9eVTiu9NgnH7EjZwq/5Ggs
	345p3Q==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnph4j4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 12:33:55 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55bb7f70b06so16105071cf.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 04:33:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796906035; x=1797510835; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gTZaPh0bLtTVUDYls9N3d3ZVCntulRoh6Mx+g95FHeI=;
        b=g5p83YNPUE3IGYeCYTI5D+jXGgJrmi8UUaci3CLNczNcvipjfTFus+uG8VNvbRVSCv
         7/KY1VrNqE0M0FDF8Sv3RlqHXQP+NezUMjWgRmZSnJGW48CkVf3fWPALLtjoVnKWSWA7
         VjRaWwyTq7YpNdWEGRINmcy+qSRNTvorKWPjMYUuKWOMnCxE4oUup1YmAHyszvv0ytWb
         hmQe75hvRglfDRggMwkWVJeZ6jA5JWM3ACeySC9yEL7xMiTrt6RiMDFbrBFZKHu9v3IQ
         pnwa4ZZxqgUc6BpTGRLuIY1l/OyLW9yrSb2nk0VZz5QLLbgg9Sf9Mxceffdvc5+tb3D6
         1gwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906035; x=1797510835;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gTZaPh0bLtTVUDYls9N3d3ZVCntulRoh6Mx+g95FHeI=;
        b=UcgJ1DgJkoaWIATEeeovwzL8aLBG+X4cwN5hyLomp6Txv/P+IM2UHCowjwJZowFo2M
         step386tOMF/Dp8S7i6szSRkUDCB+W+xO+ajIJRPSyOBb8pln9XySuG1oHuq7mCp1KXj
         pxWKf8BtM72/ZblxKMBoFDXvCONTkitZ6Xps/CGK6qwv3KU/SHVEEhxNtHPe+Zk9zFSr
         N9vx7EeAlK++n0jpKlDQ13D6UIlVuThVugAkbU8MuOF3kiFMS8Pt6l3myBzvbckwpElD
         9FqmjTzbLi6RyyFUJKTipJ0tDaTwp1PE7E+shky+j46mBbfTMW1ZV/kooq9Of+ppVSxx
         IbEw==
X-Forwarded-Encrypted: i=1; AL+hErHN1TZpZccxAtK01PCM0rbSsfg3f7k/uO2SwvTKK06/xallK6t5C1Q7QwV6t0Wg3JerBV4n62M5rF8nALOG@vger.kernel.org
X-Gm-Message-State: APuU4Z85o6eE9z87qYyno7+k48QA6rqIbiYrqUaz9wYSQVyCTEc6ltMn
	ErBq8Bfig38dRUFWzc7V33fkxuOEO99UnYnfTc8+rAmeSXAxBjde/LcWSUIzo/6b/lrNtksxrf+
	Uyfgb9XfRVGh524yQlkz4Si+7dE4RIK2r5uT4qitGJgOYen+U/GGxTtZT2epQH6RqAHl7Mh0l6v
	aSQNo=
X-Gm-Gg: AZFdTZcscPTJ8A2kiMyELoxPQKWH1fU0GELG/VYRhWtBmueM5B44BhZ2I4KAQK/SVdE
	X+Fn+Z4bOjR0Ji9R6AQJipI2lT7PNQsfiqyk8Uj1ywEzsthANeBGM44SoxPUDhfCuPB4JbpaXYn
	4Byi7CYlAbcZ3nVK1HRVGwvMlZXkmSnlNRWKHvPdWHZ3CffKqCioetwdkVNjbun9IRr2wvmEdxX
	HjpfSpWL7z2Dk6+UpO1oFXh2w0TiW4Fb79GIHUs1FAcmobvJHEcvn2z7JmvMS1pOD/YlSjaEKZ6
	L5id6Rw7C+4zHzNBbbp7qNiGTzGuEzQzoydoyKx5EduuT8hMC5sTrjZHCreXO2aC6rm0kONSzEw
	fUco9mKsBW6Q3dHbbuPRzvPtIqbsONN5VwaUZ99ZGu9XUP+K0N1JLh/W2WlnLqMfh9wwXkLoblt
	dYZoL7vgFBo14U4mgchceNwlCyWtVyVjufvia1Y78vhw1ishr8ukobuu9Wgj4Nf6y01hPvV8BV0
	T9X3fXHrIODDGbr/Qi8eIesxLaK
X-Received: by 2002:a05:622a:40c3:b0:55d:2e33:a614 with SMTP id d75a77b69052e-55e8a8d926amr33828131cf.3.1796906034904;
        Thu, 10 Dec 2026 04:33:54 -0800 (PST)
X-Received: by 2002:a05:622a:40c3:b0:55d:2e33:a614 with SMTP id d75a77b69052e-55e8a8d926amr33827781cf.3.1796906034399;
        Thu, 10 Dec 2026 04:33:54 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1be4dd2esm53704295e9.10.2026.12.10.04.33.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:33:53 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 13:33:47 +0100
Subject: [PATCH v9 7/7] i2c: qcom-cci: Build command words with
 FIELD_PREP()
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
Message-Id: <20261210-cci-imp-v9-7-2c876d45ebe9@oss.qualcomm.com>
References: <20261210-cci-imp-v9-0-2c876d45ebe9@oss.qualcomm.com>
In-Reply-To: <20261210-cci-imp-v9-0-2c876d45ebe9@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfXwvSRSqCGssGW
 eJJSHEIQTIpURmHnCyPnYxMVG1W/WQTzVUpa1FbGyK+jcEojWUq45B9Ogg59Sizq40cbj749T9z
 5JXRbJmy9DrX8iMqxKqaVTKCAYusf8ZZWpO0A+3LobCxtI7ncrmEa+JXJ28GWMKaVDps7fR/RTM
 WqXXsangBwB/w2gA7oEY+/8phMETozfO9i6ejxHiWh7APxocFofvIj71p17UQn6YmuyeCs6DCHO
 qgnouWxW3kKR2h1h5Nb/ll/NS3tnu49hfZ7dGCpUafFHuHELLSI9d6A9aEPRkE43IOyv46kyPO0
 qGbsCjWQ+8SKtxWGZhpMG9NdP26GlzvlcWcJfRyN/1m/oJb+k8zV2MH+ZXmNYEWhrwfOXvKLB66
 j3byjQKRivcmqpx3VIBr/KBcxqAc6QCfpyhanZNgeUUDWToR6lRsrR7rmqDHG4sdYQm2U65oXy6
 Vwx8RnrWh5p3WSAyakg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX5a61Rr7Gfb8u
 UQdIuvDcMCPjDQGQHjSIdH8NEtMyuBwizJDbnD36OEwN533p2sciD82Pr0S02fPowlivPI/Rgp4
 KEKHuzxu24trhKbhwWhC3H2K3DDgRW4=
X-Proofpoint-ORIG-GUID: 7Kx1LVQeGiOHt71HwyhXR-iPP16Puwp6
X-Authority-Analysis: v=2.4 cv=QtbLTlyd c=1 sm=1 tr=0 ts=6b1a9c33 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=aws9h2sAfGIhmysyGwIA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: 7Kx1LVQeGiOHt71HwyhXR-iPP16Puwp6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100049

Every command loaded into the CCI command queue has the same shape: a
4-bit opcode in the low nibble followed by an opcode specific payload.
That payload was open-coded as a bare shift at each site, which hides
how wide the fields actually are.

Describe the fields and use FIELD_PREP() instead. No functional change.

Suggested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 966a888e6daa084d05dd8dd2b5236edf90e57037..41d69b1c4203c2db76b13445d18ecce26807871f 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -88,6 +88,11 @@
 #define NUM_MASTERS	2
 #define NUM_QUEUES	2
 
+#define CCI_I2C_CMD_OP		GENMASK(3, 0)
+#define CCI_I2C_PARAM_ADDR	GENMASK(10, 4)
+#define CCI_I2C_WRITE_LEN	GENMASK(7, 4)
+#define CCI_I2C_READ_LEN	GENMASK(19, 4)
+
 #define CCI_I2C_SET_PARAM	1
 #define CCI_I2C_LOCK		6
 #define CCI_I2C_UNLOCK		7
@@ -472,7 +477,7 @@ static int cci_validate_queue(struct cci *cci, u8 master, u8 queue)
 	if (!val)
 		return 0;
 
-	val = CCI_I2C_REPORT | CCI_I2C_REPORT_IRQ_EN;
+	val = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_REPORT) | CCI_I2C_REPORT_IRQ_EN;
 	writel(val, cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, queue));
 
 	return cci_run_queue(cci, master, queue);
@@ -493,10 +498,12 @@ static int cci_i2c_read(struct cci *cci, u16 master,
 	if (ret < 0)
 		return ret;
 
-	val = CCI_I2C_SET_PARAM | (addr & 0x7f) << 4;
+	val = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_SET_PARAM) |
+	      FIELD_PREP(CCI_I2C_PARAM_ADDR, addr);
 	writel(val, cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, queue));
 
-	val = CCI_I2C_READ | len << 4;
+	val = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_READ) |
+	      FIELD_PREP(CCI_I2C_READ_LEN, len);
 	writel(val, cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, queue));
 
 	ret = cci_run_queue(cci, master, queue);
@@ -529,7 +536,8 @@ static void cci_i2c_load_write(void __iomem *loadq, u8 *buf, u16 len, bool burst
 {
 	u8 cmd[CCI_I2C_WRITE_WC * sizeof(u32)] __aligned(sizeof(u32)) = { };
 
-	cmd[0] = CCI_I2C_WRITE | (burst ? CCI_I2C_WRITE_BURST : len) << 4;
+	cmd[0] = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_WRITE) |
+		 FIELD_PREP(CCI_I2C_WRITE_LEN, burst ? CCI_I2C_WRITE_BURST : len);
 	memcpy(cmd + 1, buf, len);
 	iowrite32_rep(loadq, cmd, CCI_I2C_WRITE_NWORDS(len));
 }
@@ -557,9 +565,10 @@ static int cci_i2c_write(struct cci *cci, u16 master,
 		return ret;
 
 	if (burst)
-		writel(CCI_I2C_LOCK, loadq);
+		writel(FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_LOCK), loadq);
 
-	val = CCI_I2C_SET_PARAM | (addr & 0x7f) << 4;
+	val = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_SET_PARAM) |
+	      FIELD_PREP(CCI_I2C_PARAM_ADDR, addr);
 	writel(val, loadq);
 
 	do {
@@ -571,9 +580,9 @@ static int cci_i2c_write(struct cci *cci, u16 master,
 	} while (len);
 
 	if (burst)
-		writel(CCI_I2C_UNLOCK, loadq);
+		writel(FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_UNLOCK), loadq);
 
-	val = CCI_I2C_REPORT | CCI_I2C_REPORT_IRQ_EN;
+	val = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_REPORT) | CCI_I2C_REPORT_IRQ_EN;
 	writel(val, loadq);
 
 	return cci_run_queue(cci, master, QUEUE_0);

-- 
2.34.1

