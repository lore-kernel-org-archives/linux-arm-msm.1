Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797221628;
	b=LdSdzaHjbjukqsiwN0Xasvl/NluuX0X83Eqe9ThvnJwBp5pIWkPykcq1fbred44jRc/7
	 m7K661jbKlIO99gHdSO1aAkEPEXMriTQqAn+9gsg7TaBIFHuG48BVNeAMmu1Taq8E3han
	 MgXUONQ89iSCl2ituLdvP6+SXlTG0gKaB2ijieePV01MU2J+K7uyZsGddxrEUWYjDDudo
	 qAJTUgTlrAw5C0Ue0IIkNi8xdg6ASQpC+14pOMIwSVoyp2QIPHtoT026QwJpQ3eUxMsw8
	 ur4mkprM8xk1IdYTV72lJsLMWEMcxNRCSWnYd5iaDYgwlvWMEwReUGpFjKPB13OXE3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797221628;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ANl/x++uK4KjRQMaDcubp2sv3wuyQzDUSeQ8wj1cYZQ=;
	b=5hiFD+dJADenNdxMS6h/nglcHOJuYYspeer5sWxLqcGJAsKb1TaDkLRF0RKa3wfTnOk3
	 aHwnOwfsNMrdsfhjP7MVk1XsfdspQjUJooYko0uZzKt6I/c77uozcdZbUsIM2FmeMt+n0
	 OXavBdzWT5AuKrUtEM9HxDZbhg+AtFT3TJQdb9ftP6Oz35DR4l8nfWYT41/5+64Mvfyhy
	 b8qiyJXQkuNSVYDA3aUltElljSiJLuwzSaIONeB5SY1ZJjnoHA7gx4uyOIuPbwwUnzADZ
	 A6dnF6udgwc9eYOW0+S+KJiN+l2qhK1dGSUchjdeG9P11Zs/gmziiWC6p9o7zzzSdgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lKgaHFL1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ggMfoKD7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EBF9606A32D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 04:13:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EBF9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lKgaHFL1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ggMfoKD7
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3f9dO052560
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 04:13:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ANl/x++uK4KjRQMaDcubp2sv3wuyQzDUSeQ8wj1cYZQ=; b=lKgaHFL1nk+NKkW5
	DbEhP41oofvZibBIph1docMowWBvBRLDshaSYO1Cu0EiZ/YZzkW16+qYHbdeSkc4
	eQWGGPX7fzRBJzjgKoItx0w+9z4U3Omp3OBXXRxmb9Fk/6GunPIO+p5KR319Ilxj
	4BrFs5cXJkm7Qx8ZdZ/vvXtxA23WkoircKnZ53RyxCliUptQmYkeUeH+slzmhB8U
	x+7X0LIN9Se/MiQziv5q62o5GxEXQuS0fl5hpOeUObceuUlSTSXEF7F22kJf19Tc
	++8p9Qx1Ho/baKRNOfpMF4E244pV9/IYU35gXifretis1rCUSvYxSSYCt7HmHaMS
	xS6aJA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj349vk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 04:13:47 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-30bcb065bfdso4250346eec.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 20:13:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797221627; x=1797826427; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ANl/x++uK4KjRQMaDcubp2sv3wuyQzDUSeQ8wj1cYZQ=;
        b=ggMfoKD7RwvQO4FcVMO9AusNZ2a2JFtbQPX3zsrRiIcyoqHKIIuJF1FMC6XNNuRQhC
         zX58UfLVRGM756IvXApOS0Ev2UdSPqS3JbkVPvcAPeZ138NGv0BrN+uQ/git9yRyLzIB
         8jbpbzxle12wnuSMEB2qcSLlqfF+lvVpVBZFHTH8WOhGqaIPvc83xt3KLZl1wp0p0t+p
         x5z69b8Y39QbWB9NL5CEg/ecmVmYgYn7C9FD2wCdHpXcnGfdgOSDgclXxiNXJmuMeIph
         lGzi0d1C8h8sijnPAhirvtzrWZGk9fri9rX6hQdnx9E99ze5wlrTNxHvwDCwTOH+U7tC
         WujQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797221627; x=1797826427;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ANl/x++uK4KjRQMaDcubp2sv3wuyQzDUSeQ8wj1cYZQ=;
        b=M6LnRfPdjRzav90BRq/l8SS+HMOUYtKm+OBBNY6SgYkLWKnb1RlbjZF1HJHqt8w8hy
         /SCvQZ42+zq2bmXYhrRBtrISLau6SQ9AelTR6PmTCY6cGAZhc/SIGk/dvQgwzZGe7Ep2
         eeq2vvDDAZ006AXiB03Uw3dj83OAJvd7t2OG7InKAxKf5628//Z7wIXfsb8tAuVWkCJg
         Y7aZHUgs9hUk9+JUWNH5+xGGxi/XA/JQP/dmVV9vjciE6FjS2a4Q0/t8mAP2+G8Xkny8
         z6kszpopigejDLDpRIwh8E4oVz3SZ7d8JliKUcRT0KSQuiHniKObMAU88WH2MN7BJX0Y
         sYag==
X-Gm-Message-State: APuU4Z93eU79wQECpvwOtVl7wabsq5SdKR6eE215Uv7xZ0l2wxEHZKaD
	quStIcyKBCUT9gkQ3uDNYU5EnQalB0jxzJh3+cxLfGH4a4889qG8kaMiTRr8nPsM8uKCMpDpSHn
	UUq+/q9drV7LolPL75Eo4Ckp23XGdYvgzH1QIUc+RqOg5TKiTZy4XelO69QipVkweyRLl
X-Gm-Gg: AZFdTZeEEnEPpaenboByERl4kXBJAknXWgtorolmPlL1hnpGWGN/J3wLncvw+v3QKow
	dySZzBrywweHxeZgQr+PYQGqVB1y1tuZr5COhkYMwRpm5oeHq6tK0bBL45IjzIv3PJT6M0w/4iC
	owtrYjAs3YAWEOseK4nPCeVa8YZBbO9W+QYV9wNnlyMbsdVL5tB/B4T5HteHHDrdAN9lyzGjxlN
	a/K3czUSBIYmUqLs2m/yxTR0RQ8FGMZiO9C/7Pc9k6b/+10oPTENbu7zuvyLud+ADu6gYBoyf0Y
	MJlMTwYzvcKVAsvuN9A96fsUnCz2Sg64rAyOXYXIMOJutAjaTCjxaj3yBMWnYvPHlMj7+2xUn2N
	j+FJnE74NcEXrr4RSqrJ0mDXz1N03HjdHOwEtf37A/ilI08J395KEz28VQ4yDV7ABtnJN0pOLUb
	tA3hKKvA8ga8kl8Q3e1fYfwOjz7A==
X-Received: by 2002:a05:701b:2415:b0:184:992:c9ec with SMTP id a92af1059eb24-1b621bde548mr3927516c88.38.1797221626553;
        Sun, 13 Dec 2026 20:13:46 -0800 (PST)
X-Received: by 2002:a05:701b:2415:b0:184:992:c9ec with SMTP id a92af1059eb24-1b621bde548mr3927500c88.38.1797221625981;
        Sun, 13 Dec 2026 20:13:45 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622146e01sm19741811c88.9.2026.12.13.20.13.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 20:13:45 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 20:13:37 -0800
Subject: [PATCH v4 4/4] soc: qcom: pmic_glink_gio: Create RTC consumer once
 the service is up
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
Message-Id: <20261213-gio-framework-rtc-driver-2026-10-12-v4-4-0de36b8ff895@oss.qualcomm.com>
References: <20261213-gio-framework-rtc-driver-2026-10-12-v4-0-0de36b8ff895@oss.qualcomm.com>
In-Reply-To: <20261213-gio-framework-rtc-driver-2026-10-12-v4-0-0de36b8ff895@oss.qualcomm.com>
To: linux-arm-msm@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-rtc@vger.kernel.org,
        Fenglin Wu <fenglin.wu@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-17187
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797221620; l=3991;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=r2mRfFnyf2Dif7zWqJ5XLODpPT5XsmC19eO8cysmhUc=;
 b=B+LuxepXo7aWPIcnsOWFkxf3Rgo00BZ2v7wZ97A9lpFsCkel5oJI7wvbTY69iZeZ3qlgioISP
 AtsChEqy7AxBLXrHEtntmFqERR5Y82S1S1bPp6GI4zaEVwdvSl7agUV
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Proofpoint-GUID: SBK8rzlvtMwyn5bNwxFmg_q_-PcE3VWy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAxNiBTYWx0ZWRfXyw5r1xaTI08J
 /OI7LYdeaf0z2c6/6JU4AI9kCXUM50AMajIJjxl+qpYxgOpdn5IpA7+wobeZKbPCzBYPHMCUjCt
 Xp9Ok5RxGrtoyDNF6BGmMGYEERyPFpEbWMNMwM5rHK0kolTk51thvC+XCQs4ZPYDeiLZWAPWv0H
 5JWuxhqajXGPyE9OGMax4H6wRmrzKq4UoY3YBQy45fRz/7hsDKDepWWUYxYVDlwul2lpjRyqh13
 t/RLpshg2vIde+dT+nMzQ5wG5ME6HIOmAtHocQf+/jVYJ4Yjb0AsGWJEu4nVIpViyxP9YJHU0gz
 a06JIDN78Ufj2os9XCqIAxNAPnZXgLHiy7MRT424hbd2Rp7ELoJtOSWUK4GSxmcTHKk81R4zd5i
 W+cFx0ZYEAdnJx0W52WIMfGxSNbIzDsPVPQekOCCQMZvtnlyhIs2Gmvr/GxGtAsa06x8ltcZCaO
 +WyKV+mUgESMm19Ur7g==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1f6cfb cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=UtWU2CFeWAXV7vn0gRIA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAxNiBTYWx0ZWRfX0CWGnK1RkHRL
 eSR3oPleClo80fbPseqglo3gvtR3mCFSHEnt/uh5O1RKdVCMOf2DZCQ/y69ESx3KIO7WznNYplL
 aF+3MPrEW31SXG74pie7DO51ymyy4pg=
X-Proofpoint-ORIG-GUID: SBK8rzlvtMwyn5bNwxFmg_q_-PcE3VWy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140016

The GIO RTC is exposed as the "pmic_gio.rtc" auxiliary consumer device
of the GIO framework device. Create it from the init work after the
PDR service comes up, so the transport is ready before the consumer
driver probes and accesses the GIO regmap.

Since the consumer creation may sleep and runs outside pgio->lock,
serialize it against pmic_glink_gio_remove() with a mutex that remove()
holds while setting @removing, and re-check @removing under it.
Otherwise the init work could pass its first check, let remove() bring
the GIO state down, and then still create and probe the consumer while
the parent is being removed and the transport is already down.

Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
---
 drivers/soc/qcom/pmic_glink_gio.c | 43 ++++++++++++++++++++++++++++++---------
 1 file changed, 33 insertions(+), 10 deletions(-)

diff --git a/drivers/soc/qcom/pmic_glink_gio.c b/drivers/soc/qcom/pmic_glink_gio.c
index ccc0b9a54ca2..d6433af6e909 100644
--- a/drivers/soc/qcom/pmic_glink_gio.c
+++ b/drivers/soc/qcom/pmic_glink_gio.c
@@ -11,6 +11,7 @@
 #include <linux/completion.h>
 #include <linux/device.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/regmap.h>
 #include <linux/slab.h>
 #include <linux/soc/qcom/pdr.h>
@@ -103,6 +104,7 @@ struct pmic_glink_gio {
 	struct completion ack;
 	atomic_t alert_pending;
 
+	struct mutex consumer_lock;	/* serializes consumer creation against removal */
 	spinlock_t lock;	/* protects the transaction state and flags */
 	bool pending;
 	u16 pending_opcode;
@@ -113,6 +115,8 @@ struct pmic_glink_gio {
 	bool service_up;
 
 	struct gio_write_req write_req;
+
+	struct auxiliary_device *rtc_aux;
 };
 
 /* Must be called with pgio->lock held. */
@@ -310,12 +314,28 @@ static void pmic_glink_gio_init_work(struct work_struct *work)
 {
 	struct pmic_glink_gio *pgio = container_of(work, struct pmic_glink_gio, init_work);
 
-	guard(spinlock_irqsave)(&pgio->lock);
+	scoped_guard(spinlock_irqsave, &pgio->lock) {
+		if (pgio->removing || !pgio->service_up)
+			return;
+
+		pmic_gio_set_state(pgio->gio, PMIC_GIO_STATE_UP);
+	}
+
+	/*
+	 * Create GIO consumers after PDR to ensure the transport
+	 * is up before consumers use the GIO regmap device. Hold
+	 * consumer_lock and re-check @removing, which remove() sets
+	 * under the same lock, so no consumer is created once the
+	 * transport has been torn down.
+	 */
+	guard(mutex)(&pgio->consumer_lock);
 
-	if (pgio->removing || !pgio->service_up)
+	if (pgio->removing || pgio->rtc_aux)
 		return;
 
-	pmic_gio_set_state(pgio->gio, PMIC_GIO_STATE_UP);
+	pgio->rtc_aux = devm_pmic_gio_add_consumer(pgio->gio, "rtc");
+	if (!pgio->rtc_aux)
+		dev_err(pgio->dev, "failed to add RTC consumer\n");
 }
 
 static void pmic_glink_gio_alert_work(struct work_struct *work)
@@ -457,6 +477,7 @@ static int pmic_glink_gio_probe(struct auxiliary_device *adev,
 		return -ENOMEM;
 
 	pgio->dev = dev;
+	mutex_init(&pgio->consumer_lock);
 	spin_lock_init(&pgio->lock);
 	init_completion(&pgio->ack);
 	INIT_WORK(&pgio->init_work, pmic_glink_gio_init_work);
@@ -490,14 +511,16 @@ static void pmic_glink_gio_remove(struct auxiliary_device *adev)
 {
 	struct pmic_glink_gio *pgio = dev_get_drvdata(&adev->dev);
 
-	scoped_guard(spinlock_irqsave, &pgio->lock) {
-		pgio->removing = true;
-		pgio->service_up = false;
-		if (pgio->pending) {
-			pgio->ack_error = -ENODEV;
-			pmic_glink_gio_complete_transaction(pgio);
+	scoped_guard(mutex, &pgio->consumer_lock) {
+		scoped_guard(spinlock_irqsave, &pgio->lock) {
+			pgio->removing = true;
+			pgio->service_up = false;
+			if (pgio->pending) {
+				pgio->ack_error = -ENODEV;
+				pmic_glink_gio_complete_transaction(pgio);
+			}
+			pmic_gio_set_state(pgio->gio, PMIC_GIO_STATE_DOWN);
 		}
-		pmic_gio_set_state(pgio->gio, PMIC_GIO_STATE_DOWN);
 	}
 
 	cancel_work_sync(&pgio->init_work);

-- 
2.43.0

