Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908927;
	b=yOWjY1IUugkxBoUPQdBgrODZ7r0lpFDISTCQLpL01t4rHGoM8XgpUAK3FNjRDML9gb7N
	 sbl+/3o5ML8bFMkax3qRlfZaw4Af9CoTOtB57sMh1/NCfbvJJ907Ce81Jn/edoYNpX4DF
	 gbG03L140sH/VUMzXUKy0qh6r3Wf4ma9iBmKOjHLgb3vCSzXNO24wLtS0yCloWT40/M2k
	 l9ndmjKiOGvxYnCYd4DjKtOOxjbndWx3fcjjIWDS/86QiuaVRpHOtFiEsixy3urEsLPuq
	 aK6gnenvU9Hv9RM+tPS9iP21NjyCjYrwnElbABqv6TmRCx10vhthgegwO6Rm/zR9fXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908927;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0+q+/ZFN6FjZvEXdtX1WBRB/WhXlvZEynzg7vcOsVUQ=;
	b=AHyRL5bAzNerrdjLSt7ZfajiIYqKAMNEyaW/nl4ywurZA1kzLu6rD//rDpCepqr4bC92
	 MbRLQDFGj8LGEsR1FN/vy78tmX6elR4Y7D0DMojBeqvW1yzEd6wWf0aF50z9PynFEchWb
	 bbM8x+Ohnp7DG6AyE24BAguxne0aHoExQ28zK0sxCo9+IQx7d+IRQCdVwN29vBANmyRAa
	 7e6BzkPw+oGXfmBtPdWUorb3aQh4H9M9hBtLyGd3a2Po4pMRUTDV6ZuwHFIszmshNwvjD
	 R0X5hgpD2T0qLJZcX4/4lTrUELcsg3iWBscIAGJHzoXbi/UyPtvlQVlk0ADNPLx62rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VGp5jaoM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="aEz54S/B";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0571606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:22:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0571606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VGp5jaoM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aEz54S/B
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BACh7Lr098015
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:22:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0+q+/ZFN6FjZvEXdtX1WBRB/WhXlvZEynzg7vcOsVUQ=; b=VGp5jaoMI3k0otXz
	z/+RzA3vMnKMzztFhmlaO22lc2TTIwSOTXCmV5mML/dAeDQ6CZE2775dzXuTSOlq
	cfwHk8WUSV4eFcvOv58wD+L5MwLABleJ6N4TXTf2e1WEWadLosfBuSBgqGtRVly2
	d1PKDA5bGJtDLNRHDUUEr8iKFw0BdAmJQNTAz0mvpvqsNdXcEqykTkLJgelxj9fe
	NyM4khtdOmseAp9VbfLSM6ey28lVobCvtr9csxAt19ATvyH+W2AcaTslwZV4pvWV
	vzOWLiVSXE+OWkWJvOX5SO3mIP03yuovZKgS5xtRbtDRyte9zgMIoewCw8jr8/I9
	Y9+qxg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnghay9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:22:05 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e411381aeso39357561cf.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 05:22:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796908925; x=1797513725; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0+q+/ZFN6FjZvEXdtX1WBRB/WhXlvZEynzg7vcOsVUQ=;
        b=aEz54S/BiV9h1lp8ylx0vshaTeNtob5mqW04IqfI2xGprSN/GsXR2Tftpja5QIqiIq
         LrDQuYshaT/Igq9/Mc1XgVx8JU2uVxYrZfAdboQcbIW/Zl56AGFy8rTNPOj7ZrTGU6p8
         q8a5chuI2NDuv2AedPIMgeLDYqaLTLY64NKIu8tYo/0C0iHHRSHYKzQUOgFCF5IDxias
         nXanzvQJwkLsu2ayaH2MzWlKnQtdZXAbHCEhtrcHlPl47vfyOKJ5R5Hj8SKYU9g+eTV2
         8b4BvWhVDvwDYrrwrOozPc7QOX4Rig2np+QDMXsQL9EidZhbhkVQP+J3bton1kpreMkm
         3CDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908925; x=1797513725;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0+q+/ZFN6FjZvEXdtX1WBRB/WhXlvZEynzg7vcOsVUQ=;
        b=HIfVQ3kqiZjR3RO6RHPbo+JafNFYltXavgp/oR36CCPl9qZH7fnSz8J+00sv9SJBGK
         GyQgT2Qg0EDkoTxgRQrLX+plRmseM848m4ZrGuAc0kxxGMZPNYWV6vS/I1/z2L35iFlk
         8w0vGzSnd5RmWO803luiIVHDwcCAJgSxzI70aB2pyRx1eC81uRolG7eXab730YG08aTc
         PW9IhoRF/5SA6Yv3D1YabBLPYZAev/NaAkBezBjz22qJHwbCOYzjI7EAwSygmYw/T2RX
         qteTUSVDjTnU1mbC5br94YEWNXMUgdE1WOdidLJViSQR1Oca+K7uIxt1AphcJBOjTFF1
         sFSA==
X-Gm-Message-State: APuU4Z8/SQKlIUCfdmA0uNAXa9pIrOeW+33t4Gmq5j0E976jy75N823E
	lTAJIUa8LDrMtM4f3VHD0drinFQ+GDPx+8UqsjNvlmK669XmQBqe4IROuiB2hFpN6Nd78EUEVZa
	LugGaC+rRnB3ZMxVRhQ5Ck5SJz+0Nq0KbUCfRZ0EdNRFRTlKmh9HVHrobferEbKYAMNiy
X-Gm-Gg: AZFdTZfV3b1+2ujck119A3SIlOt5i3DNXiehaa9ZQKrrYQzZ46e6SacviAR/v5I6yqE
	YwPgl5WuajfvYiVo+8BYK/iWXy2YA/c7d7xgt4arOqvXHoF7IRnMYL8eXWXEHoQpsk6FgKxP0pn
	YcWk/b+0UG6/7Il0ueqVqvBEMKG4dWlXVWxmdRLz7hG5C6KiWVdEyf4ILFvmv+4gdytFYg1dHkg
	P77Pt2nbmrPsTQJPmI1am2+vALRe5jpnrhC2TsOFaXrMl+1NgpI0uPmtj+heQOetCtGGgxOlqPh
	ZPOxZzQYCRNrqEdDC1RX+uEuiHQG9i2tiOExrz47UGGHt6eR8IHsnKt57VskiTViRJdbWreDIXx
	KfoarId/1sw09fEJjOmlhIWED9doYUIAfpg6qHLD+919ndQG0pICu5PyV3hvGfSOq5pJjBeFG49
	X1Ki/VNVW+JtZFHIOLV5esFUeZwcQHiuZcDewCycd3Ub27UzdWOcSj6zH8dTYHlw==
X-Received: by 2002:a05:622a:4d8c:b0:530:fd73:6c22 with SMTP id d75a77b69052e-55e7d6f2216mr84634781cf.0.1796908924894;
        Thu, 10 Dec 2026 05:22:04 -0800 (PST)
X-Received: by 2002:a05:622a:4d8c:b0:530:fd73:6c22 with SMTP id d75a77b69052e-55e7d6f2216mr84634131cf.0.1796908924157;
        Thu, 10 Dec 2026 05:22:04 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b045865132sm12370581fa.27.2026.12.10.05.22.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:22:02 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 15:21:56 +0200
Subject: [PATCH 1/2] misc: fastrpc: Place SDM845 SLPI session buffers in
 their SID window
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
Message-Id: <20261210-sdm845-slpi-v1-1-b6060bab638a@oss.qualcomm.com>
References: <20261210-sdm845-slpi-v1-0-b6060bab638a@oss.qualcomm.com>
In-Reply-To: <20261210-sdm845-slpi-v1-0-b6060bab638a@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4910;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=JlZGPGAIJg1E412Sl+Ps72WPxpq5cPjdpqSrGgbmFM4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrGqd32jYOsTIijHkr7YzeEA0yssiNC8GbUEqws
 nGvw0ss3XWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaxqndwAKCRCLPIo+Aiko
 1QFjB/4xr9fMxeWtKK5edX2RNfrJy6GKgWZMWqu9+CNPn9zgje8UMb+Qv+vcYZ1hQD9xZ5EuU9o
 TPZGBpZR7Zlw7mJ+pCYA4NYowiNnnmxsMn99UwnZD4V3elD7z7zJXXHLNM2etmilLi2XhF8HJg5
 Pjw0vo3QvdGf1gXnNdmxu63HbAfqBvGil2fJdpdF2xpAKzjeoLSD+RcEK3f98xDNfXR5C02eY+1
 gt7xYJCpC1wbMB4PNrud7YEes2tBzXyIhhOvmg0x2dHpx0NkdUa8JfqatUltT46MHgV5Kps5gI+
 RPLgx0G50GnhVzaUoXoEFdCLwAJWsHEEfdE80YvJJ85QlRHM
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: 9jkTmb7Qz5b0vyViwlULHiplBOYBbEkx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1MyBTYWx0ZWRfX5pxg66tiegC5
 nIkbLylLEx6OVG6TL5UnFRpfzOSpV1v3v2DJy6u8YwedSdRF0sUbjQh0nsY0wbYR1wWo6ZTfsIr
 QD4h4zfqJVj3s2FPvm9HwnI4N/NfCqg+pJ4wunPZSDXP51qzqvk4Aw39+ucYcGy3aFq3r8dMNBV
 xpw3bZ3kmBX17+pK/2cdSQ2+kGPIH8ctg2tL8R9Z4SI1KRYlOHkeMBh4TB7LXt3sNIJBq6aLczb
 xHI/ZllAvVo1jMC2uAByd1zVcK5TOV6NNu2zMqzgZR1YwTJdy4f3mmkz54JBpsKut9MEPJTBXa+
 AlUQyKtvg/2QwvrT+ET8ofmCZ/uAEkWuoDmugSXf8hG7R/4ObjLE3IV4pxoG5TKLxg0lvljec2y
 M4X3HmIMzI2a8WXMki/ehmN/pnX6NabovQlp5g7VU484dHSnEvGil75Ftv04UOxwDv1BdFECubx
 DW28rkxUwh/S03uexMg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1MyBTYWx0ZWRfXwhI8pnnEwANP
 CxC4775EG6JH+XXufRNqXv50x/MAoQ+anmocr5wQ3VxvXmnceRZgcyMtbTUz2VsTIJBxEpkm3yt
 dztbc7kyMgdR3iKlO2MY2G6tsleI/NA=
X-Proofpoint-GUID: 9jkTmb7Qz5b0vyViwlULHiplBOYBbEkx
X-Authority-Analysis: v=2.4 cv=S4ZMU4sP c=1 sm=1 tr=0 ts=6b1aa77d cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=nGn8wzwZRQoCXGdgne0A:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100053

The SDM845 SLPI selects the SMMU stream for a fastrpc session from the
session ID in address bits 32 and up (SID 0x7a0 + session), but unlike
the other DSPs it does not strip those bits before the transaction
reaches the SMMU. The driver maps buffers below 4G and adds the session
ID on top, so every access faults in a translated session. Without the
bits set the SLPI uses its default stream 0x7a0, which belongs to the
hypervisor and only reaches memory assigned to SSC_Q6; anything else
there is a fatal fault that resets the SoC.

For the SDSP on SDM845 set each session's DMA mask to the top of its
window, (sid << 32) | 0xffffffff, so the IOVAs already carry the
session ID, and stop adding it on top. Each compute bank has its own
stream and domain, so the session keeps a full 4G of IOVA space.

This relies on the IOMMU DMA allocator handing out addresses top-down
from the mask; the DMA API has no lower bound. A reserved-memory
iommu-addresses region can't express it either, since the compute
banks' parent has #size-cells = <0>. Check every buffer and mapping
against the window and fail it instead, so an address outside the
window can never reach the SLPI.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 49 +++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index ea0adc8f8d75..ba56b7d507da 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -340,6 +340,8 @@ struct fastrpc_channel_ctx {
 	atomic_t ctx_seq;
 	u64 dma_mask;
 	const struct fastrpc_soc_data *soc_data;
+	/* The DSP emits the session ID bits as part of the address */
+	bool sid_in_iova;
 };
 
 struct fastrpc_device {
@@ -377,6 +379,8 @@ static inline dma_addr_t fastrpc_ipa_to_dma_addr(struct fastrpc_channel_ctx *cct
 {
 	if (!cctx->soc_data->sid_pos)
 		return 0;
+	if (cctx->sid_in_iova)
+		return iova;
 	return iova & GENMASK_ULL(cctx->soc_data->sid_pos - 1, 0);
 }
 
@@ -387,9 +391,23 @@ static inline dma_addr_t fastrpc_ipa_to_dma_addr(struct fastrpc_channel_ctx *cct
 static inline u64 fastrpc_sid_offset(struct fastrpc_channel_ctx *cctx,
 				     struct fastrpc_session_ctx *sctx)
 {
+	if (cctx->sid_in_iova)
+		return 0;
 	return (u64)sctx->sid << cctx->soc_data->sid_pos;
 }
 
+static bool fastrpc_in_sid_window(struct fastrpc_channel_ctx *cctx,
+				  struct fastrpc_session_ctx *sctx,
+				  dma_addr_t addr, u64 size)
+{
+	u32 pos = cctx->soc_data->sid_pos;
+
+	if (!cctx->sid_in_iova)
+		return true;
+
+	return addr >> pos == sctx->sid && (addr + size - 1) >> pos == sctx->sid;
+}
+
 static void fastrpc_free_map(struct kref *ref)
 {
 	struct fastrpc_map *map;
@@ -533,6 +551,14 @@ static int fastrpc_buf_alloc(struct fastrpc_user *fl, struct device *dev,
 
 	buf = *obuf;
 
+	if (fl->sctx && fl->sctx->sid &&
+	    !fastrpc_in_sid_window(fl->cctx, fl->sctx, buf->dma_addr, buf->size)) {
+		dev_err(dev, "buffer %pad outside session %d window\n",
+			&buf->dma_addr, fl->sctx->sid);
+		fastrpc_buf_free(buf);
+		return -ENOMEM;
+	}
+
 	if (fl->sctx && fl->sctx->sid)
 		buf->dma_addr += fastrpc_sid_offset(fl->cctx, fl->sctx);
 
@@ -1007,6 +1033,13 @@ static int fastrpc_map_attach(struct fastrpc_user *fl, int fd,
 		err = -EINVAL;
 		goto get_err;
 	}
+	if (!(attr & FASTRPC_ATTR_SECUREMAP) &&
+	    !fastrpc_in_sid_window(fl->cctx, sess, map->dma_addr, map->size)) {
+		dev_err(sess->dev, "dma-buf fd %d mapped outside session %d window\n",
+			fd, sess->sid);
+		err = -ENOMEM;
+		goto get_err;
+	}
 	map->va = sg_virt(map->table->sgl);
 	map->len = len;
 
@@ -2495,6 +2528,16 @@ static int fastrpc_cb_init(struct platform_device *pdev)
 		dma_bits = cctx->soc_data->dma_addr_bits_cdsp;
 
 	spin_unlock_irqrestore(&cctx->lock, flags);
+
+	if (cctx->sid_in_iova && sid) {
+		u32 pos = cctx->soc_data->sid_pos;
+
+		rc = dma_set_mask_and_coherent(dev, ((u64)sid << pos) | DMA_BIT_MASK(pos));
+		if (rc)
+			dev_err(dev, "session %u DMA window setup failed\n", sid);
+		return rc;
+	}
+
 	rc = dma_set_mask(dev, DMA_BIT_MASK(dma_bits));
 	if (rc) {
 		dev_err(dev, "%u-bit DMA enable failed\n", dma_bits);
@@ -2773,6 +2816,12 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 	secure_dsp = !(of_property_read_bool(rdev->of_node, "qcom,non-secure-domain"));
 	data->secure = secure_dsp;
 	data->soc_data = soc_data;
+	/*
+	 * The SDM845 SLPI picks its stream from the session ID bits but does
+	 * not strip them, so the SMMU sees them as part of the IOVA.
+	 */
+	data->sid_in_iova = domain_id == SDSP_DOMAIN_ID &&
+			    of_machine_is_compatible("qcom,sdm845");
 	data->poll_mode_supported = soc_data->poll_mode_supported ||
 		of_machine_get_match(fastrpc_poll_supported_machines);
 

-- 
2.47.3

