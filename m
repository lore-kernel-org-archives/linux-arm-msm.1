Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639764;
	b=yKRQK5HFjPQFiWuoIzb7Z7m7+ZICR0+rHXcQ45NM1nxERHziQ2E7cIleIskKBq+izRtu
	 tJA8ddmDNN2vBHMUMB8RBPA2RkapWT+kBFAbTyhmwW7CHZ2lK9Dze/8X84xq12nKuIxEi
	 1R1Q0F9nWTMJE2IEf4h2TOxYy+3P5yB4s5aXsziJOAtEk2oyAyZeWUvk05ChLFPnTjH6v
	 hvvirE8URAUIdcV+t/e1/rSqfYAdsHFA6NHstCmUcCy67k5zD7UTT5bIXOZ6WF7NPTpio
	 DLUsNEUJ/2T9liOOwSlLqn/trUtvbJp3PKhehdrb+HGjv+agtM+MPzSh2ifCTAv2mZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639764;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CMu+4sNcycUT5CnUqF3KtqutlNif+dkNaHKxWZ4EVAc=;
	b=WcjJGgd3PDxp8pjwODFRPlKtQvBnbmbX6nKbTB641IQ382xdAbKYMN5n1dbIzwWU/TTM
	 l3FfUbdvBIYRuzh4xsHg7QBZrE0Na5zKWwW58b5/MjwFJk63IhvSL1rfmy7pni5B0Y+nI
	 Zp+A8rey8jym9gOnLo84YbinJtF/t+JnbGP6uX+b31GRHflLZCjCziMzOaBmFlh9R/C3w
	 2pI0J8WWlLODUUlBbwDcsKE7tfNB1uhg0P7yslZEDfzPkuWUYWp2nZ0teQdp4mq05ohuX
	 0dbxeda/3GolwEDVNmRiCFv3MCz7ttcEurRqGEZGvDP/pt5jE6R1ZoSbgehUZ7lfkOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KUGyURHv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZjJxJ5FV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65661606A334
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 10:36:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65661606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KUGyURHv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZjJxJ5FV
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7APvkA3779366
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 10:36:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CMu+4sNcycUT5CnUqF3KtqutlNif+dkNaHKxWZ4EVAc=; b=KUGyURHvr03LW2yu
	a/CrA3iPw4ATH68LnQAmWVUe0Ecj5sWFgyp9+ofPASIlWv+ttI/QO9NpEMEQ4F3s
	AwGWXmMkrDNVVfK1tY1JeAyMijCkdiL/ldq1NcaIT2jdyft5i0i/a65nY+fWk4u3
	DE9/8/Gy7o4aSUQRXzMLEYVJ5JKyb9qSSD3yFh0PRSXFP6vJb7KMFokr5NLX3G36
	ECjpSip9PQaRYs8xH3Pys0lveEGPAqOPG4yN+iJAP6mvYBMbiOTxz77/4lIv5UeW
	BoLZLjAPXMgQmQGIxrymFXDCa19L9ADYKjmQxVFXeeIzee3OiZevzKsumlWRbart
	e9xPbg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbn4y4pp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 10:36:02 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f03a137f6aso31224075ad.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 02:36:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796639762; x=1797244562; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CMu+4sNcycUT5CnUqF3KtqutlNif+dkNaHKxWZ4EVAc=;
        b=ZjJxJ5FVZRHvHvC3jWF1QWPrk6EbKbC5ekwGu0JezdP41Hk8jIo0ui/+biCYztn1ud
         38jWGERnCjhhYsGj4ocvhLtWvJiNeE16yf5y1TVwakUFr5yDsiTqKm9KhFASf8uZtYKE
         +/7IQKmW5XqAGgZ5Qs3rQ4/zVCs1Mz5n7CLkzSBqlm2F6B607rpRNS74GS4JNM3sjO5t
         MFx7M8o0Q+5mgyl5TJLubJkRuTomBg4vLsoKuQm417UeMoW8Chz4VLVN0CzR7Pi67XMi
         9GBqKTeW55G6tBsZeUEHZWVg5wFKu6JCHJl1rQDNdgqYF4wMe21yDfT6IoKGUAZP3DSo
         EfHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639762; x=1797244562;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CMu+4sNcycUT5CnUqF3KtqutlNif+dkNaHKxWZ4EVAc=;
        b=OdNeR7GandvvMxJ2lWWnR8QYrXYvRbmRW7HDXsv+7zjm2ZVov2zpWOxp6mB8NRp87z
         RF4WlYaBKWExceNFmzmW+sI12JVMcoD4MrKZ0VzLz+LUIbBu3hOhTduLdSiRnu6vH0ON
         gLdPRGMKcpv+T+IQVnwPitTwuLMoly9TLP9dbGszSgPlMiyINfiQrVdo1Hlb8qA3asNh
         Rpav7I86LAl7ICIa0/PHT/zwznjVM7YJ5RHweCpCYfgoY9Y5rtpJwmWKq1qA3GcrBJWN
         bCwOmhosyoyg4junetL7MQfJtMd0afFG6/TwdK7NenCveKBTw1Rq4YJYv0wEKQyO5+FW
         +PFg==
X-Gm-Message-State: AB4q+uGZjoqYztKG7cZzvB1AyJi62oBgJ5RXdSLz9b+X6ilwX+stPVIT
	pxBPiTgivRgZEXDNWqLcFOTbqLsUHFQ+mZykHlAN48lEOZHf7CnfvLQ/r84Xqm7p1+EpphnC/8b
	1kjhferL5zR7FheTST7Ng058bNSywiulmasBmIOfjfvcN76o/L7RQEZy9iqT5jJgDKe9N
X-Gm-Gg: AZFdTZcyIHN5KvtnWd1okRP0dCHKtjNs4fPvAM1zM0NrDxebNB9xHfhH//D3R+s0PaN
	tRqU0uf2n9O78+osQyQ7VhsQF1VG5qjasu+upjIMfUlEfJG88cqSfg1kWjqZgc3On0ABH9Vj/nm
	cS5NfLYvDinwxnYpjEl5xdteuhPFMow7w+vwoOy3dT6AT1aslQ3Cxhpcl4OCNcQFk5SH/4WCG/9
	6J6IbLMqWqqi2QMJ60X8QYT9VOewhR0RuTCQdbXjWHIYSTgKBDtBc/HMUodIYM+lcZSHUC8U7HJ
	Cs+HuWVhtHWX5Nn5KAIPTlbavlDflzNjfe+DQSkfKWimBdyN8LznlGA8OGtLPmfarPcUC+u+wbg
	2BDqeAXEBE8QoMdzZhCQi4hzohK4jAfYBuPclIBN1M6eahKCCJAThmOcpfD6J+6O6iJbqkaN0Pi
	zrCOadKgVylYaAtzeBeT727PQn8/EMDy8t+4U94tWswpws7lA7V9CKizFOfHno
X-Received: by 2002:a17:903:1b4d:b0:2f0:22fe:65e5 with SMTP id d9443c01a7336-2f1ba231805mr95634715ad.60.1796639762027;
        Mon, 07 Dec 2026 02:36:02 -0800 (PST)
X-Received: by 2002:a17:903:1b4d:b0:2f0:22fe:65e5 with SMTP id d9443c01a7336-2f1ba231805mr95634465ad.60.1796639761554;
        Mon, 07 Dec 2026 02:36:01 -0800 (PST)
Received: from hu-ajainp-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7960dc9sm48736065ad.58.2026.12.07.02.35.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:36:01 -0800 (PST)
From: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 16:05:34 +0530
Subject: [PATCH 2/2] remoteproc: qcom: support named secondary GLink edge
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
Message-Id: <20261207-glink_support_secondary_channel-v1-2-81c225fc3dc4@oss.qualcomm.com>
References: <20261207-glink_support_secondary_channel-v1-0-81c225fc3dc4@oss.qualcomm.com>
In-Reply-To: <20261207-glink_support_secondary_channel-v1-0-81c225fc3dc4@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anvesh Jain P <anvesh.p@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796639749; l=5711;
 i=anvesh.p@oss.qualcomm.com; s=20260313; h=from:subject:message-id;
 bh=3TGVu4BewtnVFpbZefkC+2/ROH1CdCV6sTQT2sT2Ggk=;
 b=0MmKk90juxfrLXl3A/CZLUqD8ppZEIfaN0tRNgpkHzeeGsryfktIMCPTjUT9szYj+JovbF5hu
 jkot0InMjoGCGMRG5oahvSqut7rtTNpjxN4S5qFGvwacrRcqkzHq9/U
X-Developer-Key: i=anvesh.p@oss.qualcomm.com; a=ed25519;
 pk=8o9EG7gkPe2Er9y9UVCx8MTdcFCwU8Pa54hBZPuduXE=
X-Proofpoint-ORIG-GUID: NBfmrPsPIYbtWjJHBnxxSr-fqm3rgQo9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfX3Tr4ieKENXnS
 pw31Wz9kPlrBzWPC97X01JkBpmMP2gFONpyL80h7vjVzRSNYRbh23K2c1xu2k0Jd/lePAUJAK25
 n2hUlLho66XKDECAfaK+sSFTgvKxGg8=
X-Authority-Analysis: v=2.4 cv=QvLLTlyd c=1 sm=1 tr=0 ts=6b168c12 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=ukydbnL9IrNDGH0I4cQA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: NBfmrPsPIYbtWjJHBnxxSr-fqm3rgQo9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfXwfikZsI0U0A2
 kXDEnQguyIC5BO4dl6ejs8EIXGQuiz6UK0s8UmqO0JJSPWEQ60o+9CwFRKhuvm1L4Y9xoGM/Bry
 1wNzYpyJ4qihDe07mIg5OdMLEHgw2KL9N5gXmacTJBYRE/aJz8fh9mbcsrpxaerRvrSpJIa+sa/
 83/CaDh1oTaX/b2pkjQgQjEEzjSR3rKI0kODqKkFs0tBX5PTN/H3cn5oVVEYlsqtMbfIBQ6Vcdl
 s1e2/PkgBe/y8JWqwHUrFDPpn6x4ytpPgiqlN5MnNu9arq1TU7oBdQJFb39zFbVq4IF+QV3nzUA
 qqXpzRAEmq+k6cp7T5lv/77zVblEOpQ0xNz0OeBVvHgRkx/vfOMHk3etuarPiTGtAWJj+8fdX3f
 F8yd8SlhmHwc4YBUTWiFh+7ge4HBlqRniGr22f1ATyObu1YxY42Ur2hZa3atDu98zRyR6yY1glp
 vPnO/XCMaPLIla8dCbg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 phishscore=0 spamscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070032

Add a helper that registers a GLink subdevice from a named child node,
while keeping the existing glink-edge lookup unchanged. This allows a
remoteproc to register an additional GLink edge alongside the default and
have both edges follow the normal subdevice lifecycle, including cleanup
on probe failure and removal.

Signed-off-by: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
---
 drivers/remoteproc/qcom_common.c   | 38 +++++++++++++++++++++++++++++---------
 drivers/remoteproc/qcom_common.h   |  2 ++
 drivers/remoteproc/qcom_q6v5_pas.c |  9 +++++++++
 3 files changed, 40 insertions(+), 9 deletions(-)

diff --git a/drivers/remoteproc/qcom_common.c b/drivers/remoteproc/qcom_common.c
index 5294e327f158..460e298f60b1 100644
--- a/drivers/remoteproc/qcom_common.c
+++ b/drivers/remoteproc/qcom_common.c
@@ -237,18 +237,12 @@ static void glink_subdev_unprepare(struct rproc_subdev *subdev)
 	qcom_glink_ssr_notify(glink->ssr_name);
 }
 
-/**
- * qcom_add_glink_subdev() - try to add a GLINK subdevice to rproc
- * @rproc:	rproc handle to parent the subdevice
- * @glink:	reference to a GLINK subdev context
- * @ssr_name:	identifier of the associated remoteproc for ssr notifications
- */
-void qcom_add_glink_subdev(struct rproc *rproc, struct qcom_rproc_glink *glink,
-			   const char *ssr_name)
+static void __qcom_add_glink_subdev(struct rproc *rproc, struct qcom_rproc_glink *glink,
+				    const char *ssr_name, const char *node_name)
 {
 	struct device *dev = &rproc->dev;
 
-	glink->node = of_get_child_by_name(dev->parent->of_node, "glink-edge");
+	glink->node = of_get_child_by_name(dev->parent->of_node, node_name);
 	if (!glink->node)
 		return;
 
@@ -265,8 +259,34 @@ void qcom_add_glink_subdev(struct rproc *rproc, struct qcom_rproc_glink *glink,
 
 	rproc_add_subdev(rproc, &glink->subdev);
 }
+
+/**
+ * qcom_add_glink_subdev() - try to add a GLINK subdevice to rproc
+ * @rproc:	rproc handle to parent the subdevice
+ * @glink:	reference to a GLINK subdev context
+ * @ssr_name:	identifier of the associated remoteproc for ssr notifications
+ */
+void qcom_add_glink_subdev(struct rproc *rproc, struct qcom_rproc_glink *glink,
+			   const char *ssr_name)
+{
+	__qcom_add_glink_subdev(rproc, glink, ssr_name, "glink-edge");
+}
 EXPORT_SYMBOL_GPL(qcom_add_glink_subdev);
 
+/**
+ * qcom_add_glink_subdev_named() - try to add a named GLINK subdevice to rproc
+ * @rproc:	rproc handle to parent the subdevice
+ * @glink:	reference to a GLINK subdev context
+ * @ssr_name:	identifier of the associated remoteproc for ssr notifications
+ * @node_name:	name of the associated glink-edge device node
+ */
+void qcom_add_glink_subdev_named(struct rproc *rproc, struct qcom_rproc_glink *glink,
+				 const char *ssr_name, const char *node_name)
+{
+	__qcom_add_glink_subdev(rproc, glink, ssr_name, node_name);
+}
+EXPORT_SYMBOL_GPL(qcom_add_glink_subdev_named);
+
 /**
  * qcom_remove_glink_subdev() - remove a GLINK subdevice from rproc
  * @rproc:	rproc handle
diff --git a/drivers/remoteproc/qcom_common.h b/drivers/remoteproc/qcom_common.h
index b0e7e336d363..5d0acbf30e0a 100644
--- a/drivers/remoteproc/qcom_common.h
+++ b/drivers/remoteproc/qcom_common.h
@@ -48,6 +48,8 @@ void qcom_minidump(struct rproc *rproc, unsigned int minidump_id,
 
 void qcom_add_glink_subdev(struct rproc *rproc, struct qcom_rproc_glink *glink,
 			   const char *ssr_name);
+void qcom_add_glink_subdev_named(struct rproc *rproc, struct qcom_rproc_glink *glink,
+				 const char *ssr_name, const char *node_name);
 void qcom_remove_glink_subdev(struct rproc *rproc, struct qcom_rproc_glink *glink);
 
 int qcom_register_dump_segments(struct rproc *rproc, const struct firmware *fw);
diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index a0807615b0e7..1b11341d69b4 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -153,6 +153,7 @@ struct qcom_pas {
 	u64 region_assign_owners[MAX_ASSIGN_COUNT];
 
 	struct qcom_rproc_glink glink_subdev;
+	struct qcom_rproc_glink glink_subdev_secondary;
 	struct qcom_rproc_subdev smd_subdev;
 	struct qcom_rproc_pdm pdm_subdev;
 	struct qcom_rproc_ssr ssr_subdev;
@@ -1279,6 +1280,12 @@ static int qcom_pas_probe(struct platform_device *pdev)
 		goto detach_proxy_pds;
 
 	qcom_add_glink_subdev(rproc, &pas->glink_subdev, desc->ssr_name);
+	qcom_add_glink_subdev_named(rproc, &pas->glink_subdev_secondary,
+				    desc->ssr_name, "glink-edge-secondary");
+	/* Both edges share the same subsystem SSR notification. */
+	if (pas->glink_subdev.subdev.unprepare)
+		pas->glink_subdev_secondary.subdev.unprepare = NULL;
+
 	qcom_add_smd_subdev(rproc, &pas->smd_subdev);
 	qcom_add_pdm_subdev(rproc, &pas->pdm_subdev);
 	pas->sysmon = qcom_add_sysmon_subdev(rproc, desc->sysmon_name, desc->ssctl_id);
@@ -1324,6 +1331,7 @@ static int qcom_pas_probe(struct platform_device *pdev)
 deinit_remove_pdm_smd_glink:
 	qcom_remove_pdm_subdev(rproc, &pas->pdm_subdev);
 	qcom_remove_smd_subdev(rproc, &pas->smd_subdev);
+	qcom_remove_glink_subdev(rproc, &pas->glink_subdev_secondary);
 	qcom_remove_glink_subdev(rproc, &pas->glink_subdev);
 	qcom_q6v5_deinit(&pas->q6v5);
 detach_proxy_pds:
@@ -1351,6 +1359,7 @@ static void qcom_pas_remove(struct platform_device *pdev)
 
 	qcom_q6v5_deinit(&pas->q6v5);
 	qcom_pas_unassign_memory_region(pas);
+	qcom_remove_glink_subdev(pas->rproc, &pas->glink_subdev_secondary);
 	qcom_remove_glink_subdev(pas->rproc, &pas->glink_subdev);
 	qcom_remove_sysmon_subdev(pas->sysmon);
 	qcom_remove_smd_subdev(pas->rproc, &pas->smd_subdev);

-- 
2.34.1

