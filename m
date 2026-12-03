Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316826;
	b=OO1fSRb7pNwaif4X1M0UYBIs3AQWHFOK6Tnx8sGHZwVyCXSRBBZEcGuOj44+HRkS5TYn
	 y9WlPnQhu18M2IYMADcjhu7zIwDOtfadtNF3h4i9A9KWrUG9MvYtFQyGwSiTZb3t8m+RN
	 9K/70fqSm+tQncjXnrlHpuq36PtKGsgO0HYoRZ4AGa+ckFHoz3z2BkqyjWckWSQZhSxgf
	 5HBi3nxtIxU4YdCaZHbE7i9X1LvdeV4yUmS6YGGXc57k4n2uqVcTSXAOcUAUmaST0wMFV
	 LSrm66tM+t1ZqdV3e7g7WmsqS2Os2bshJ6cmnbhphmSYNSX7NwKewIkDPMd14HX4ErA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316826;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=l5WBA5ntHOAeMczy7K9w2eGPvODg5117r8Gq7MkqDsk=;
	b=Tw5OqPGekZdLj5LEFGdFw/fQUNlJO3ibvnJMr5qhOvHwG3KZJdGaLB59IiJUnuPGxQNP
	 yWvgWQc2fNxhu+IKgd9PxeJi+41BWq6yJsZKDbPFUOoq9GpFijRpCbsep9rHfOPLQ8p/M
	 6OvC957uwcRJgSTpN2ma6KJo6t8GaKzzBNnhbC4TQwx6ajIV0ZrTUH3Nd1yGsJBMSpxli
	 Iw+nvmFmsN1rfUqXaQ9hLGJOVZCj2t6QvonyC8czvbbBwbVxsMvJjqUrpz1FG8oxeF+7v
	 jGt1On0M01jBiTWroCS9kH5omfecnxiL0dPpTHUSjtppq0pRANEBAaIjmsDy8zlM9BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K444wa4J;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="hN3N/HBK";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C9AE606A6A1
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 16:53:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C9AE606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K444wa4J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hN3N/HBK
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmUcV953821
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 16:53:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	l5WBA5ntHOAeMczy7K9w2eGPvODg5117r8Gq7MkqDsk=; b=K444wa4J1d868i/7
	QJlEGvp+7nKw817WrIdwmfuZhH2LiLpqvhq+ETtoRhVnnq5UAskxxhBwNLjSWTmY
	5Xol2C2D2ogkI12JLc6LRJKrs5goccc//Dp0BrziaF1HdIwygZJqyiXWMx05Ij9d
	ZYpITAiLzXZ6aTwDlV4cPCoITpntFZuwtM3YLZmYxMr2BY3MfNxPJwx+VLRe7vKL
	30jOd8GcVfBODlaRfLSHOsHRsmyFuQN3Srhn9/7Af90pRifj2JtndjW37Pe2QKXW
	QWQnPH92lfxT3jo+iAHcaSqlrLjLW3A0Z8kth1mjPh2pGus2Zw67aJh/GYq5DViR
	opUlIQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6cnsqmb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 16:53:45 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a759abf35so172073685a.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 08:53:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796316824; x=1796921624; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l5WBA5ntHOAeMczy7K9w2eGPvODg5117r8Gq7MkqDsk=;
        b=hN3N/HBKdrdRwBYd+rBQOMXZBvhSA2NMwu++iNJnSBazf1JcaFv9Xdylps0rtX45/U
         T2BtNUX95NwtBfjBAlrLjNUVMzsVpAlD1+KnL1tXIAA8ta7BmVF1wgmDi4GFsEpFKTuv
         Roj10D0X7E2HUE/875m/Rnj6cinA8N7BxW7JN7YA6QbC37dT0LkxeprRH6DIWZitwPSy
         VE8Rt6l273dd9YIvys1k0YPLaRZ5YQw4KyR7LGKttOyrNvif5sQDKmckS72bVaOCKAzt
         6WSY/qzI3o3B3FLjGcYttef10j8cqrhs4TaIysr4fTli/k5uiKbUn/06ZTp4Mrlo5hxL
         CN1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316824; x=1796921624;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l5WBA5ntHOAeMczy7K9w2eGPvODg5117r8Gq7MkqDsk=;
        b=friud/SAGxRb+MyHwIcvOfrEE0Nge9Gp9qcBVxmqYZNL8N6uN1It5uPtoN2bmwyKex
         SOwN6VBfp2qKlEkbriSdJvOOmcKjNd2xJiKHvd/zLS3KDAhdMzBo5Vq2AIucvjJUF6yl
         EPQLVUIk4Fs24HL5hjRpyGaLRF+BorIZfJal/gEdq/c9gtaSKN9ILQq01Tr/3UZD5ssf
         9CM18FiqvuP/AKzab4hGD9iMxgADuVvUho98YBalvY9BVhAxFN0e+VwFmmoBoMq539kb
         h7HOCPFK4Hg8M/pZUJTfrYYlJxxfwPtIuXwRf9X53HxeVh+e99EH4DJzY3/heLQve27c
         Dyag==
X-Forwarded-Encrypted: i=1; AL+hErH9bUMmOd9sIA+DIqyRibqmvSgDik5YnDO8Yn5mJPcqjduo9BFHJpzXPjzWxOiEEhixsg/J2pKXrYlK1iTJ@vger.kernel.org
X-Gm-Message-State: APuU4Z+hPtZye4d4yfrpmiB1hOskmakHb5jeeOrjV6A3naS2Y5fWp00W
	rWv7/d+CPOUv4caw/iaeW4I/rxrLELPrn1JjBHLLlug5ppesbWzjHmGTIxxR/2QvMAwnF+5U/Da
	rYHaOFEuJqNAEeeKUkxIwzI9Jt94CCJ9bFAhk647yprglnffikx4LdcXtfxo1ej9xVxVpGmRj51
	ZE5Lg=
X-Gm-Gg: AZFdTZcpbK44ESOJOJ3DXcfOoD69r8WIwonmax3qUL70UCpTtD/OikLYQS1Cqqk4ois
	JkJ4iaslkRDKe29paszRWy3n0bjSKyZ59VUG3opKEbhwA0J0SyfhIQYjtLmC4t9avpLHlv8Vmz7
	l/kUhLBFyGRIktbIqUQHYGX0EF+y+a+mQ4TT7e6VVrokmOXcVnW12Dd+4WdswMY5VFllb2kMWXe
	QTHt126Vb+2eZaYcC34yvzTJUiydnm5DZufYFJfB84y9Vd9GpuPjtddqUj+U2Znc/uPx75+/23X
	xghgVwjnjt5hMINUeUYGY6heUxFpycMC6CJ+gLlQZiCeY39PrSE8ND7InK9efrHA+JX0X2LZHWf
	sYBmmO0a8xOO7bus8vfTJJTWBnAcZD3/g9PGNC1KA9LhpvqF/vBWvGqEmsT/InKx9esji6WhVqi
	HfTGjJUWqE8R1XJWz9MGJIIXUBjO8tCsIJ472FOFdZnpHKzBZAd7pBDHm9qFtKvojE/hVUSm6+n
	N+M2/0/g13j5V84oZ6tcsej5TDf
X-Received: by 2002:a05:620a:29ce:b0:949:8bd1:15d with SMTP id af79cd13be357-949ba9b3e0bmr8691353485a.26.1796316824411;
        Thu, 03 Dec 2026 08:53:44 -0800 (PST)
X-Received: by 2002:a05:620a:29ce:b0:949:8bd1:15d with SMTP id af79cd13be357-949ba9b3e0bmr8691346485a.26.1796316823729;
        Thu, 03 Dec 2026 08:53:43 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm179348f8f.41.2026.12.03.08.53.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:53:43 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:53:38 +0100
Subject: [PATCH v4 03/14] media: qcom: camss: csid-340: Report the hardware
 SOF timestamp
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
Message-Id: <20261203-camss-hw-ts-v4-3-c271022b4b0d@oss.qualcomm.com>
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-ORIG-GUID: uKmm9bUp-pfQ3lFE59ja_xTCz5JIJj6Q
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfXxjAzXyNMA5sR
 OeCgSVXTK+NGTPSJSvPSZBIRZFar6t1jQFLRpqYIa29DrfufZLhakxHE+9VGpLEO2Q1sbSbiaVt
 2tmD8zs4Z4XILpEqsBXSKYFeYgKDQR8=
X-Authority-Analysis: v=2.4 cv=drBOmFg4 c=1 sm=1 tr=0 ts=6b119e99 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=q_A1cxkaZBfKfFhyi8QA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX3qa+WGQZxAbs
 pZqYDA1k15oZxLDGs50tu0zopNQE45fNXL5i5Gu562dzBqrSqoTu1p7gqa0JT72q4mSADsAlfoi
 pPshkieN6aVPcN19doQBJa7oPz6CITIf6+cA9hlz1WpYLoAcBQbUIUpP11QE/AP3DyHtcahpCDr
 SSCwzDZWj3Z60Qd1iqxv9o9pbd47DM4nTyEpWqslkRVyPoabI6UcStqa42a3Sz7h1wBc4SSmsT6
 JuAJwwS5Hh+Y6bY7phfisFRh/62KDUQY/GBaeva+/LgGMR43VjrnPoA1V9jK4FFYlW3+ySZAs8t
 OY2xmKTe+LnnVCzvz3YT3DUFiBruFK6ev0H3Uu5sHg7sa9czXpT3IRlWPe/mvkMu8fBLb9qOq+w
 hT7R2MTuxWSIHzEgQ3SHREoX9VTi8M08DuHALp0j5UUlo45+ESqFr9B/XOGkL3bGzsZ620m+U7A
 Q7L/v5yzoGaSwOkPpzA==
X-Proofpoint-GUID: uKmm9bUp-pfQ3lFE59ja_xTCz5JIJj6Q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030067

The CSID latches the global timestamp counter at start-of-frame into a
per-interface register pair. Implement the sof_ts operation to
read it, so that the frame sync event carries the time the frame
actually started rather than the time the interrupt handler ran.

Measured on QCM2290 that removes around 36 us of delay, with ~8 us of
jitter, from the timestamp userspace sees on a 60 fps stream.

TIMESTAMP_EN is not at the same bit in the PIX and the RDI layouts of
CSID_CFG0, so replace the single define with one for each.

Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-csid-340.c | 37 +++++++++++++++++++---
 1 file changed, 33 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss-csid-340.c b/drivers/media/platform/qcom/camss/camss-csid-340.c
index 42ff629ce410d33f21930ee56d714f41911cc077..ec4b1d9a86fcf08c2ceb12b4c4c2b85b5c7b8e51 100644
--- a/drivers/media/platform/qcom/camss/camss-csid-340.c
+++ b/drivers/media/platform/qcom/camss/camss-csid-340.c
@@ -49,7 +49,8 @@
 
 #define CSID_CFG0(iface)					(0x200 + 0x100 * (iface))
 #define		CSID_CFG0_BYTE_CNTR_EN			BIT(0)
-#define		CSID_CFG0_TIMESTAMP_EN			BIT(1)
+#define		CSID_CFG0_PIX_TIMESTAMP_EN		BIT(1)
+#define		CSID_CFG0_RDI_TIMESTAMP_EN		BIT(2)
 #define		CSID_CFG0_DECODE_FORMAT_MASK		GENMASK(15, 12)
 #define		CSID_CFG0_DECODE_FORMAT_NOP		CSID_CFG0_DECODE_FORMAT_MASK
 #define		CSID_CFG0_DT_MASK			GENMASK(21, 16)
@@ -61,6 +62,13 @@
 #define CSID_CTRL_HALT_AT_FRAME_BOUNDARY		0
 #define CSID_CTRL_RESUME_AT_FRAME_BOUNDARY		1
 
+/*
+ * SOF timestamp of the most recent frame, a pair of registers holding a 56-bit
+ * counter value, the low 32 bits in the first and the high 24 in the second.
+ */
+#define CSID_TIMESTAMP_CURR0_SOF(iface)			(0x290 + 0x100 * (iface))
+#define CSID_TIMESTAMP_CURR1_SOF(iface)			(0x294 + 0x100 * (iface))
+
 enum csid_iface {
 	CSID_IFACE_PIX,
 	CSID_IFACE_RDI0,
@@ -108,6 +116,7 @@ static void __csid_configure_stream(struct csid_device *csid, u8 enable, u8 port
 								   input_format->code);
 	enum csid_iface iface = csid_port_iface_map[port];
 
+	u32 timestamp_en;
 	u8 dt_id;
 	u32 val;
 
@@ -125,17 +134,21 @@ static void __csid_configure_stream(struct csid_device *csid, u8 enable, u8 port
 	 */
 	dt_id = port & 0x03;
 
-	if (iface == CSID_IFACE_PIX)
+	if (iface == CSID_IFACE_PIX) {
 		val = FIELD_PREP(CSID_CFG0_DECODE_FORMAT_MASK, format->decode_format);
-	else /* RDI is raw, no decoding */
+		timestamp_en = CSID_CFG0_PIX_TIMESTAMP_EN;
+	} else {
+		/* RDI is raw, no decoding */
 		val = CSID_CFG0_DECODE_FORMAT_NOP;
+		timestamp_en = CSID_CFG0_RDI_TIMESTAMP_EN;
+	}
 
 	val |= FIELD_PREP(CSID_CFG0_DT_MASK, format->data_type);
 	val |= FIELD_PREP(CSID_CFG0_VC_MASK, vc);
 	val |= FIELD_PREP(CSID_CFG0_DTID_MASK, dt_id);
 
 	if (enable)
-		val |= CSID_CFG0_ENABLE;
+		val |= CSID_CFG0_ENABLE | timestamp_en;
 
 	dev_dbg(csid->camss->dev, "CSID%u: Stream %s (dt:0x%x df=0x%x port=%u vc=%u)\n",
 		csid->id, enable ? "enable" : "disable", format->data_type,
@@ -184,6 +197,21 @@ static int csid_reset(struct csid_device *csid)
 	return 0;
 }
 
+static u64 csid_sof_ts(struct csid_device *csid, unsigned int id)
+{
+	enum csid_iface iface = csid_port_iface_map[id];
+	u32 lo, hi;
+
+	/*
+	 * The pair is latched on SOF rather than counting, so it can be read
+	 * one word at a time without tearing.
+	 */
+	lo = readl_relaxed(csid->base + CSID_TIMESTAMP_CURR0_SOF(iface));
+	hi = readl_relaxed(csid->base + CSID_TIMESTAMP_CURR1_SOF(iface));
+
+	return ((u64)hi << 32) | lo;
+}
+
 static irqreturn_t csid_isr(int irq, void *dev)
 {
 	struct csid_device *csid = dev;
@@ -233,6 +261,7 @@ const struct csid_hw_ops csid_ops_340 = {
 	.hw_version = csid_hw_version,
 	.isr = csid_isr,
 	.reset = csid_reset,
+	.sof_ts = csid_sof_ts,
 	.src_pad_code = csid_src_pad_code,
 	.subdev_init = csid_subdev_init,
 };

-- 
2.34.1

