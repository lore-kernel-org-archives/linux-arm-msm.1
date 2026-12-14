Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247642;
	b=sn1Rh+2nrsbHeSStXTEiIGaeT4oBtnM5kz/xcEFlpRBnB/NrU0WeIDiijCtfqS2ckPUx
	 yLL9IV5GDF5Z/kQCfuDnsh7yMlk0pEt4PYMW+GGf5DWbRgSeUQEshGzl5RzxJvdz2sLFX
	 KO2OTs7nC0t3Qe/v7wvaUzzkiT60szwBtXvHjAxqsBPpZe3SAGuX5cTZjOA5aZRl54d7x
	 VQwMBi7YrNQRQt0UAe4Kz/0RYFvSL3mkYgIBSvhcvArcq8Ho1Oj9q5qomNaJCPnv87Bam
	 h0NMawh4wx/1Ukeg28pzKoLSvDOKgiHJZ/yTqfnx7DWacu17wgknIHRofNOdVkFXIlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247642;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4AfqUT5Fnhh/yf74zti7F0yiLYfmWlJqiD1yhuLrBUY=;
	b=vQ4dnw+CjE//R/eu0HR0mAcYAzarh/NJlVl/pIu2KZ3IZMd6PoZ6LXpBw3wK0p3uKCUy
	 lrHOYcdCsz1oXsuG+vSGiZmp9poaeBu9u22BG2LoBG5n0Oct4Z4vcELm5ERcXPMUXW2/x
	 1KvYwbA/KdYs+HpO1K6Dnu42OFz671/bMFfJqRZGcYZDW5Rwh71bd1920xVGVVLH3tgKC
	 zdYNJhVI/FQ2Gkv9esAlSiFEzz46vumEkjOQLXYYTjFuI1qOFDFEUNGNFghft0ydEBbXp
	 6UBVeTEhHkvuBXpA+4aXywE9dMiS/DP6IWLSLicmNldkLWqRkAzI+rOGUjiaNdPnlmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Uae92kjZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fbY8vuho;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ED67606A6A6
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:27:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ED67606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Uae92kjZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fbY8vuho
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHPfP3927340
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:27:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=4AfqUT5Fnhh/yf74zti7F0
	yiLYfmWlJqiD1yhuLrBUY=; b=Uae92kjZLLsDPzDT1/Us7bRr9sn48T5PCLIaDv
	oVgeMC1936EQ9GUDe+Vis4MMhZcEUMrqHUN6EV3Z8DPJSlcKBQwC9CkE0zs4O9SV
	nSvyZAGLc2l2KVVIsztHFQTJPfAncGqLzQcPoswyP16CjkCgGl8tFU9BS/O2wAxN
	1r0s7Sf3C5M/IAfN1RCsh1I8LzNMMVFODChqctSll3mEUhcTliFV/XraKy1cPYCm
	vpPD9x2y90j892VcQAGxOrPWsYnBChiaYKY6ayj4YBWuPConh0FUib4x+eOXd2nd
	KvDq3tSfuC6Skeyv9NuM6JlyXNuIPxg2wvY92Z3ToeeadSmw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegcg8x8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:27:20 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e798e36558so1640607b3a.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 03:27:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797247640; x=1797852440; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4AfqUT5Fnhh/yf74zti7F0yiLYfmWlJqiD1yhuLrBUY=;
        b=fbY8vuho3VrCBeWBKpbdNO390m8zqKuGuU7S3rLKOoWgcrm5p5B756XTBOdywZkhk2
         ttKaEw7zWyEVFQHnRFXcm4oGSgyamUOmwP7xEhZbQ0EONk326ShlMLLOSEH5TjharxSs
         6ew97N0CwvliFRJzkaP86gZ9pvIUJmSXMw1wT2B0RP68fO1mTmlFBcT9ZsKbKDuJyQ1V
         MlKGsBzWBMqy4Pz6KZSesr4FFEqmDicWiXBrdRJymPgmzjgbp16XlgTospa3m0oh6o/z
         7F0x4u7nMR9ar5lkFs7N07fiwidjeAMYijuikBCh6DboAIx86FURkYmrSCbqtfW8Au6h
         oZ/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247640; x=1797852440;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4AfqUT5Fnhh/yf74zti7F0yiLYfmWlJqiD1yhuLrBUY=;
        b=DMUIr0a61T6AXEJ/5WEHmcF7LFhUnptMlU7ELeyKxULbnMtf7iNXZ1XVZfwvHgzdx7
         Iz9SRVdfzEYoQVHQ/IfbeH2q+gCccBNtz8T5bABtUJ+QCbkKnB5MhIJPPSlNfMvtEtmV
         ejTTlq0Oj/DzWJF+718HZ9pKilXcD9Wl6CEFhdwimAD0O/Pbdt9J2TaAzVRgm4ylKxXc
         tyoiyowud1xO4dVn5206TATGwcwTSC/Yj3QxjXtIELc04Z3K6lH9lgaisDT5usCVXznK
         y+Qjn3YGxCaMVKnrH/MXIDKpZF2t/vfdAQwu4kO/cJuGzlnuhAaPNI/GxzWsgjBkbx53
         nSxA==
X-Gm-Message-State: AB4q+uEJKYyJiI9Sc1uqnMrP/vi2LQryMriHKrD9sxJto/5ViYW81GUF
	i+7IAHtX+M4GRBlsEt0hSUmDHv7urimoJQ3GPGVoYGlfS8CGbhGF2JlSNraMssDdLu10ebZpacs
	la0gSxPxX8WZaVRqbUdsrSQkUaoePdAgbuz5ZVSlKXTrSBXBRwWH1qO/Ki7wb/r5AUC+6
X-Gm-Gg: AZFdTZfKye/vXOZRk6T//0SUKWmrHjFpPsiBbaZ5UuHtDp6I3v3vNVn+daOKmeJPeJY
	KmnxAOIH15L2R1LqpIH7cSjVqBEwVslRu4K7HtephpO9LVuxgIYWBMGNLDRumh8FH6h0rekLK5d
	d3alBUu5KnA4LOHHAjh5SF1pJWJ4mikDepwRa1m7qhuMVqwJtaEflBf7iAHkdg1LCj/cvKL2LmB
	RaI894RWUNiJwa/HcQEOjY9NWj3Mr7WjmM+kETOo6acKfRRGAxE9MM83AU8TD13rs9vk3SoqOc4
	D7gFtRUrs8Z8ue8jQH+UEen+8uhnvcCm4jJrUvuUr38+o+w8bPRzSburokntyXree+loxMgmLSm
	dAUFSC3XKywVFfuQ5h3kYO9Xu60UmNfG9z7n9lMeqUKq9pvNEYbwiq2WJUq3r1e1RHYPjI32/+F
	zeIWqPVzMv46V0
X-Received: by 2002:a05:6a00:188b:b0:8e0:caa1:f44c with SMTP id d2e1a72fcca58-8e93f1db6f7mr4108543b3a.0.1797247639148;
        Mon, 14 Dec 2026 03:27:19 -0800 (PST)
X-Received: by 2002:a05:6a00:188b:b0:8e0:caa1:f44c with SMTP id d2e1a72fcca58-8e93f1db6f7mr4108517b3a.0.1797247638583;
        Mon, 14 Dec 2026 03:27:18 -0800 (PST)
Received: from hu-nandam-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea3f8149e0sm2916834b3a.0.2026.12.14.03.27.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:27:18 -0800 (PST)
From: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:57:00 +0530
Subject: [PATCH v2] soundwire: qcom: dispose IRQ mappings on controller
 unbind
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
Message-Id: <20261214-b4-sdw-qcom-irqmap-v2-1-e536d60c78db@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAIPSH2sC/x3Myw5AMBBA0V9pZm2SKurxK2KBDmZBXwkS8e8ay
 7O494FIgSlCJx4IdHJkeySoTMC8jcdKyCYZlFQ6V3mBU4nRXOhnuyMHv48Oi8a0umq0XGoJKXS
 BFr7/aT+87weGv96UZAAAAA==
X-Change-ID: 20261213-b4-sdw-qcom-irqmap-38d965860f70
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
X-Mailer: b4 0.15.0
X-Proofpoint-GUID: 2fV7ANO4EOQ_DTvIYjGs4rgpy5A1pPp_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfX8L91KOR5hTS0
 68hHwuves671xk2ZCnmAeddTULu3Vj5CcYLPySN/BW2ZqEuz0dABBYhcS5Ha18Ud4m6nixxUKmF
 GnQTHxxoRrjHSmTMi8+vAqDxSx7e2hHTbbh1sHVGo0xNZvH6ah9bIRYYhhy8hDBuUnWysp+8Iuq
 JexP2l2Fhkyh/iQWljJbh6Z37J0oQsOmZi7X8nNyetyzfziJ7Ci1g/xMEAB2+sLi/R7U1aFUlhh
 DEmS50tDbVu19nDN06lvfc5++aAFgzk249Q9W5tLe3AJRf/86otWEOFm7O9erVG7C/kqOglwMEC
 ubGWi5zyfpsI1hwhB8Xq/IODBgK4HRIYyN160KbnKvAr83wp+bU8QdV84woWms7RLSStav+VGjC
 a5KHhu7WVX1pz8IFXsbMNGAaw888TIQs3WUtf9lVKNiysw7EVFc4kmJ4ZrURqY4hG+AVcF6KNTP
 EkRQI6+FtekobKZG7nA==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b1fd298 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=I6HCaOIcj0fMFP5vUBYA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: 2fV7ANO4EOQ_DTvIYjGs4rgpy5A1pPp_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfX4XsmpJtnEK4Z
 g+IHg+Sh5rYJu16KQG8CoeLjbcwFxDCLRpgZAxP7IF0VhLRbX4YzKGImOqoiuO6OCqqtItKiZDq
 +DEFER46V05hAllCzsf6kbj+ABTzzE4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140045

of_irq_get() creates an irqdomain mapping that persists until it is
explicitly disposed; devm_request_threaded_irq() only manages the
interrupt handler, not that mapping.

During an ADSP restart, repeated controller remove/probe cycles leave
mappings from earlier controller instances behind, on both the
primary and wake IRQs.

Add a devm_add_action_or_reset() disposal action right after each
successful of_irq_get(), so a later probe failure or a normal
remove() disposes the mapping exactly once. This mirrors how the
SoundWire IRQ helper already releases a peripheral's mapping in
sdw_irq_dispose_mapping().

Also reject a 0 return from the primary of_irq_get(): of_irq_get()
returns irq_create_of_mapping(), which yields 0 when no mapping could
be created, and the code was treating that as a valid IRQ.

Fixes: 02efb49aa805 ("soundwire: qcom: add support for SoundWire controller")
Fixes: 04d46a7b3837 ("soundwire: qcom: add in-band wake up interrupt support")
Co-developed-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
---
v1 carried four patches. Three of them are dropped here, so this is a
single patch.

Changes in v2:
- Drop 1/4 ("don't touch registers when the iface clock is not live"),
  because the same fix is already on the list three times over, from
  Daniel Carter (v6, carrying Srinivas Kandagatla's Reviewed-by), Lee
  Jones and Jiawen Liu. The liveness predicate used in v1 was also not
  a sound one, since clk_get_parent() keeps returning the parent after
  clk_unregister() has swapped the clock over to clk_nodrv_ops, so it
  does not detect a departed provider.
- Drop 2/4 ("disable runtime PM on controller unbind"). The missing
  pm_runtime_disable() in qcom_swrm_remove() is a real and still
  unfixed bug, but three independent fixes for it were posted before
  v1, the earliest on 30 October, by Lee Jones, Jiawen Liu and Birk
  Skyum. Lee Jones' version is also the better one, because it holds a
  runtime PM reference across the bus teardown, which closes the
  asynchronous-suspend race without opening the window v1 opened,
  where the driver's debugfs register dump can still issue MMIO
  because pm_runtime_get_sync() now returns -EACCES and that is
  treated as success.
- Drop 4/4 ("reconcile a retained peripheral after controller
  re-probe"), because review found two real defects in it.
  swrm_reconcile_slaves() overwrites ctrl->slave_status, which makes
  the status interrupt handler's change detection skip a peripheral
  that attached while reconciliation was running, and it does not
  maintain ctrl->clock_stop_not_supported, which both runtime PM
  callbacks consume. It also programs a device number without checking
  whether another peripheral still holds it. Correcting those means
  changing code that the normal enumeration path shares, and the
  platform that exercised this patch, where the controller is unbound
  and re-probed across an audio DSP restart, is no longer available to
  me, so a reworked version cannot be tested. It will be sent
  separately once it can be.
- Add the two Fixes trailers for the remaining patch.
- Link to v1: https://lore.kernel.org/r/20261203-ak-gt-soundwire-qcom-mmrole-rework-v1-0-046ce68c8b0e@oss.qualcomm.com
---
 drivers/soundwire/qcom.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index ad28a0fa345d..c13914703ba8 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -1825,6 +1825,12 @@ static int qcom_swrm_multi_master_setup(struct qcom_swrm_ctrl *ctrl)
 	return ret;
 }
 
+/* devm_request_threaded_irq() frees the handler, not this mapping. */
+static void qcom_swrm_dispose_irq_mapping(void *data)
+{
+	irq_dispose_mapping((unsigned long)data);
+}
+
 static int qcom_swrm_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -1879,11 +1885,16 @@ static int qcom_swrm_probe(struct platform_device *pdev)
 	}
 
 	ctrl->irq = of_irq_get(dev->of_node, 0);
-	if (ctrl->irq < 0) {
-		ret = ctrl->irq;
+	if (ctrl->irq <= 0) {
+		ret = ctrl->irq ? : -EINVAL;
 		goto err_init;
 	}
 
+	ret = devm_add_action_or_reset(dev, qcom_swrm_dispose_irq_mapping,
+				       (void *)(unsigned long)ctrl->irq);
+	if (ret)
+		goto err_init;
+
 	ctrl->hclk = devm_clk_get(dev, "iface");
 	if (IS_ERR(ctrl->hclk)) {
 		ret = dev_err_probe(dev, PTR_ERR(ctrl->hclk), "unable to get iface clock\n");
@@ -1950,6 +1961,11 @@ static int qcom_swrm_probe(struct platform_device *pdev)
 
 	ctrl->wake_irq = of_irq_get(dev->of_node, 1);
 	if (ctrl->wake_irq > 0) {
+		ret = devm_add_action_or_reset(dev, qcom_swrm_dispose_irq_mapping,
+					       (void *)(unsigned long)ctrl->wake_irq);
+		if (ret)
+			goto err_clk;
+
 		ret = devm_request_threaded_irq(dev, ctrl->wake_irq, NULL,
 						qcom_swrm_wake_irq_handler,
 						IRQF_TRIGGER_HIGH | IRQF_ONESHOT,

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-b4-sdw-qcom-irqmap-38d965860f70

Best regards,
--  
Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>

