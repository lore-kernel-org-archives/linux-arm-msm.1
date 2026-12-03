Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316830;
	b=kkvO+pYK3n1cZJZzyFS9zuhuvusydLqNQQ1biIcePFjsSEskWFcDxbvcUOdnyoLDFIH9
	 kQ9WENT10ch4snwXVlXk/vvfbbF4EYIc94jOvpuSebOYNoCQ+zLUXv6xPt7kheFJdtybT
	 gy2en40DU4G1fYrJB5u/KIn5y4N6qgJ6FkMrjvO3QllfE3B1xruNWsDy2ZdBgxroQvaSB
	 j8r+Rt2GmJPCtrrNfPOM9MgHLYG5ptd5gPWUCjXCXwkBuMdHvP47tPN3qHwWmd29jNsxR
	 gbr8z/rnYd0jF9iIO5SWvllRgSCk3QgKmPFYPd116nMF6ClrK6jo0XmSyvlV/GISBLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316830;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GooQ3L9XZXoCVxo5mmAJMLT2ANqJQJ/bB4X7SGKdHqM=;
	b=zbHCrZ+iNxOEPsM0tnpQuZllNOQDXx+7R3BKZNul8lz9MvYw8OmkJIxYuKCri+m03JbY
	 rYVGp1j1p47qILbe2OHByY3Isp3K5SqhX0c7HQPJj86NbfEfEtlZ3CBD9RrzKDYB/XeG+
	 IA2LerNUdO02eH91XkgBPdHpLYvOX99rUJZc+XJG49hW+jTwBem/N8525w2P7TD186lsM
	 WS/vBe0RQVioH8UvutBRxne//dfOTj1GDTjN86a1bqvE8kHisohkyour6VQjEw22yZZcq
	 3TBAeQ0LlRdGMP6TI1mRTQ5CmnjhULb192esxMEPdJVlEzAsgE09ScFPXhPI655LMUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OJxpHKFv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vw6mrqQ2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 105ED60A261B
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 16:53:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 105ED60A261B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OJxpHKFv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vw6mrqQ2
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmRdO4074268
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 16:53:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GooQ3L9XZXoCVxo5mmAJMLT2ANqJQJ/bB4X7SGKdHqM=; b=OJxpHKFvj5XJQDUv
	3WW0SwYdv43kDnkmzCDdkV+Bcu3mqLptle40/qDNEBJcWPLjU2lDXP3CE/fVQd9P
	fmKChfYqtH82vSRnoT4/IpPQi1ynGzr0q6oK8S6U3m4Pa+CbS0byyZuKfqQ5/LGJ
	k05kQWL3cCsvoAJxxg8OdMZZUuFugnxuPLj5Y2bwDdYT2zIptcGF2lYzO38Gixya
	zqy2KJCY8UyN3+shMUMqhfCXtjYJ+XLRjalm7nF8J/HhutaF9EHabg3LAx3aSgvK
	iXQ4h54ZahGrdlTHNafKuJuaNo4y62aGYs7zWAyB0B3qolbkuskJ3g5KrX+LOwL3
	N3NWUA==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y7ayaa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 16:53:49 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99f110f1ae9so801310241.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 08:53:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796316828; x=1796921628; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GooQ3L9XZXoCVxo5mmAJMLT2ANqJQJ/bB4X7SGKdHqM=;
        b=Vw6mrqQ2lfm7YWUg+hm2s5kJ+jxLWw54K0mjHjaaepLllOBjluXZLhi5DvLOLt1ji5
         ueMGcdEpZ6b/g+4niDCFwMW9wjYcr23f1t4uAQXUt7npxAhGT1ypL3e5DNqi4avNyzmZ
         QBBmKvZoGXbOCzPEowAzPZWu73T9KIAuUpw3v9V8D/4fNfG95m+FZbIGSPsK6tZH7bGs
         804XNndwLHWx0oP9mxUGFenjk2pgBUwpbvws6AxYwCDeObm4wISRlRjhdyJlOluowEfU
         y8KJZvxYcoWMVVtjiDoNIi7/rV3aM7rm6rscf1br++01JsmxGO78Mt6nPIpQGVJGlPtf
         eByQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316828; x=1796921628;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GooQ3L9XZXoCVxo5mmAJMLT2ANqJQJ/bB4X7SGKdHqM=;
        b=HDif0YdTNVKG+57/OVbCDABLRRzEOgAEsB5J7Ydi5we+y5p0kJCqp2fFDtLLlRYXNg
         gDUJlsYjAgsJNtu06xGwJX8ovBqtad221LsxPOjrOs6TGBBVPI9tjbnJX1hrhBuEe1T8
         qML/I7rmPDprUB+ztIvtCj5h33p0zmqPmdkrROTc3IXmv+ID35+t4Pw/hNsKWc909axm
         8AJycOikmUuhd3y3Q5mUmML0uQxMNXIlt0Wwv9Ci4VOYrJ7Ep8v6Wru4+83jGky2pU7j
         h0FoMGdCIWgE5PvQPohWiaJqB0W+FuW6YdXPiMCd47CKWr2c5d1VDp9sf+Mp4P5VrN2o
         2zYQ==
X-Forwarded-Encrypted: i=1; AL+hErGylnOYqDj9cm35g7LLXrGZu3Cns83C3ZsErHJ7CEySyqryEup0oxsLQKnPxz4lyRPbLn1iDtC0TGjptG3q@vger.kernel.org
X-Gm-Message-State: APuU4Z+6JiEsv3101ddDfkGk9bpNCSn1nX0523sYr78jICbUAEmrvfYi
	hwIfcQNzE/4ZlHmi/2EEwUw07Nbq0CojmJ/YN9fWOKE1+YhZjAvOLfPXds+2DkuwCWuXB7YMkqH
	vjzT8ygnRzX2l1Wc8Dwr5m3ZQn0a1gOhcgKiRd+0x1ucXyCYo7RRdeTAail9CWi7BTSG6
X-Gm-Gg: AZFdTZcI4rHR5VFCF+jexOLr82vUpNo2Mpp8tzL+L00VVE3t0QSSRIJlaJtCth6Rusj
	hI0KyjAe9lZkZBIYVtS+D/d5TRCRYMl7RzBRdUa3sLr2QG6QJ7O2teap0vjnjfkD7dK1qDS+aKk
	8KaLgcEPXAOm5F8WmsYDI3R3a2TBq2Jlk9oXes3Skbeuyb8v9X+mwhoIaCng4BdjGEfcXNlCCYt
	wIyjVUK7vHv2+ZjA43JZRTzWIr4KPV3o/zCZsDfdUugSls24vfKSJt3yYlMPGWcN4E/PcSRBhiE
	HXHYc4b8i37IxdTCLeYxTAHLztfm/9EqjtykpCjGkvXxVTdwcoC9MetKA15oHE3Na0oeXD/NsbC
	N8D8kYpSj+k3AjNzMBKy9ioX9/Vbm4jw5opLHzX4MsgDCnZohf3mQYhJs5tN9EzcK4jlYVmYmbZ
	t1UJsT9YqiLsk6mYN2SofAyeEz9AFJoHjwj3Ql8NLjyW6FGLt0OyOJuX6ptV8AA8VSDNpKhzNUC
	XJ1eWHNI+AAyk9Qq2pui7vplYCS
X-Received: by 2002:a05:6102:5043:b0:7d2:d9c0:2e96 with SMTP id ada2fe7eead31-7d73967a571mr32748200137.31.1796316828419;
        Thu, 03 Dec 2026 08:53:48 -0800 (PST)
X-Received: by 2002:a05:6102:5043:b0:7d2:d9c0:2e96 with SMTP id ada2fe7eead31-7d73967a571mr32748166137.31.1796316827778;
        Thu, 03 Dec 2026 08:53:47 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm179348f8f.41.2026.12.03.08.53.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:53:47 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:53:41 +0100
Subject: [PATCH v4 06/14] media: qcom: camss: csid-gen3: Fix the RDI
 timestamp controls on Titan 690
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
Message-Id: <20261203-camss-hw-ts-v4-6-c271022b4b0d@oss.qualcomm.com>
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX4j2ujQ7ddhne
 h3hRawzcbNI+Rm7qF2zY7LYy7qoeCCz+UCDGun+WXRqlIBbOcM6L+bVAjPuEiSzJnL1t/AaBfji
 qr46thr/XbEQ1qGUn20S73Eu40REyp+38lWOLOfaJLE36520Wb33VSB9nPYmNuzPTGndpIPP+vM
 u0223NuPJwhssosDcF7S3p5ZwvAgaU3WOs3gugb6zUcGQPVsBgTirvcB+L//OJ4RVEYi082PY8L
 6gUF/oa8ToN/TbTuOa+IDWb5ueBDt2ifmVfqPJoQV99hw+zCsPdMg2KEHawurbIlAlNoOd+Y7IE
 H11tbUuPcbcsuoKdqiTIK8Co0yooMDVrY0fUJ5lPxEisJwx9uRGK1L/2MarNkOedYgxhKr5MwSj
 xMj5qMMaoWdzxe5VIYWdveo7VpOHzPUx7V9OUWuNSGrGuKhrGXk4AAflxNTv9h6VlEW5orCQk7W
 j31/7bo5QujyxGOdwGQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfXybUVZaWH0vIL
 8+ijbOejgWQV4QSTw62qpfQxvr2G29yR7j86BMnEoOOZFMpcUlvVX+ORumtD1/muA1aYtoEpHIO
 u3njL1KwHZVp/Mvw1OT9J44/+pxbegg=
X-Proofpoint-ORIG-GUID: -Y-TsqEkGn2MreaZgnCfyOc6oZwvWC1x
X-Proofpoint-GUID: -Y-TsqEkGn2MreaZgnCfyOc6oZwvWC1x
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b119e9d cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=bcQctLKMNhu4RQlVDfUA:9 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030067

The RDI timestamp enable and strobe select bits are programmed at fixed
positions in RDI_CFG0, but Titan 690 moved both controls to RDI_CFG1 and
narrowed the strobe select from bits [9:8] to bits [1:0]. On 8775P and
8300 the current values therefore land on unrelated fields of RDI_CFG0
and the timestamp latch is never armed.

Pick the register and the bit positions per SoC, and program them with a
read-modify-write of their own rather than folding them into the
RDI_CFG0 value, which is where they no longer necessarily belong.

No functional change on the SoCs that keep the controls in RDI_CFG0.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 .../media/platform/qcom/camss/camss-csid-gen3.c    | 23 +++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss-csid-gen3.c b/drivers/media/platform/qcom/camss/camss-csid-gen3.c
index 6a538d825f78be5cf64691c351149b0a8fa68c3d..5dce6f722d05817f43341d22560cbe32def08cf0 100644
--- a/drivers/media/platform/qcom/camss/camss-csid-gen3.c
+++ b/drivers/media/platform/qcom/camss/camss-csid-gen3.c
@@ -80,8 +80,6 @@
 #define CSID_RDI_CFG0(rdi)	(csid_is_lite(csid) && IS_CSID_690(csid) ?\
 					(0x300 + 0x100 * (rdi)) :\
 					(0x500 + 0x100 * (rdi)))
-#define		RDI_CFG0_TIMESTAMP_EN		BIT(6)
-#define		RDI_CFG0_TIMESTAMP_STB_SEL	BIT(8)
 #define		RDI_CFG0_DECODE_FORMAT		12
 #define		RDI_CFG0_DT			16
 #define		RDI_CFG0_VC			22
@@ -103,6 +101,17 @@
 #define		RDI_CFG1_PIX_STORE		BIT(10)
 #define		RDI_CFG1_PACKING_FORMAT_MIPI	BIT(15)
 
+/*
+ * Titan 690 moved the timestamp controls from RDI_CFG0 to RDI_CFG1, with the
+ * strobe selecting which event latches TIMESTAMP_CURRx at bits [1:0] instead
+ * of [9:8].
+ */
+#define CSID_RDI_TIMESTAMP_CFG(rdi)	(IS_CSID_690(csid) ?\
+						CSID_RDI_CFG1(rdi) :\
+						CSID_RDI_CFG0(rdi))
+#define		RDI_CFG_TIMESTAMP_EN		(IS_CSID_690(csid) ? BIT(4) : BIT(6))
+#define		RDI_CFG_TIMESTAMP_STB_SEL	(IS_CSID_690(csid) ? BIT(0) : BIT(8))
+
 #define CSID_RDI_IRQ_SUBSAMPLE_PATTERN(rdi)	(csid_is_lite(csid) && IS_CSID_690(csid) ?\
 							(0x348 + 0x100 * (rdi)) :\
 							(0x548 + 0x100 * (rdi)))
@@ -188,10 +197,8 @@ static void __csid_configure_rdi_stream(struct csid_device *csid, u8 enable, u8
 	 */
 	u8 dt_id = port & 0x03;
 
-	val = RDI_CFG0_TIMESTAMP_EN;
-	val |= RDI_CFG0_TIMESTAMP_STB_SEL;
 	/* note: for non-RDI path, this should be format->decode_format */
-	val |= DECODE_FORMAT_PAYLOAD_ONLY << RDI_CFG0_DECODE_FORMAT;
+	val = DECODE_FORMAT_PAYLOAD_ONLY << RDI_CFG0_DECODE_FORMAT;
 	val |= vc << RDI_CFG0_VC;
 	val |= format->data_type << RDI_CFG0_DT;
 	val |= dt_id << RDI_CFG0_DT_ID;
@@ -207,6 +214,12 @@ static void __csid_configure_rdi_stream(struct csid_device *csid, u8 enable, u8
 
 	writel(val, csid->base + CSID_RDI_CFG1(port));
 
+	/* Arm the SOF timestamp latch, whichever register holds its controls */
+	val = readl(csid->base + CSID_RDI_TIMESTAMP_CFG(port));
+	val |= RDI_CFG_TIMESTAMP_EN;
+	val |= RDI_CFG_TIMESTAMP_STB_SEL;
+	writel(val, csid->base + CSID_RDI_TIMESTAMP_CFG(port));
+
 	val = 0;
 	writel(val, csid->base + CSID_RDI_IRQ_SUBSAMPLE_PERIOD(port));
 

-- 
2.34.1

