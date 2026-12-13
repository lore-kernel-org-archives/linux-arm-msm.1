Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148535;
	b=VZyB8gTOxwMsomRihu5bgE1TYEov/I8/gBswoQnEGnBzp/KsgI4CRHYeflquu/3Cn6cR
	 Jb3WHCwvAqYrlELlZrZLQbBwm5CEyIkDaIS97pu9EFYovHDUSNODSVF/Ay+I8SNemUfj6
	 AFoQ+Qse2qH+S0qG8AfTpmFzxbyh3SaVZuywmO2Be0V/meDcfWaA9AjI7j85lTb4D15Zc
	 n3JtVK558PRVzLmi+qu2okCyTxe9D7vpiKsW9yep3q3zKO6vrnOSRBAtwr2cvk8sgvzPi
	 kuO28ogYwWG5LBFXlwNsbWMLeYlCLHEgS5ab/pEitMJ4Has8splqQrxRGXXHhpyJkeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148535;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9dxW42biVBH8Uj1UcpkPIxMef562DY0K7QM+cDiHDJo=;
	b=o5Vwq7foDbRvwVQeo+ta+9c4kV7hkXF3QgiDy8WilUiN3tZTpz87U3KCai7fKGoJ6S1H
	 KsRM89BbKAunxAD80BjX8INVxEsJhit0a93cgp6oEeULFfcLouDgEI/pYKXpxgw1H6qOf
	 u2+H/6dv7yvuj9u3ruDctEX+7MJ5jcJfWAYuu82kqU+RoaCT/4Z4GvVqlx1Xgn8IxnZxu
	 ZDDNUCxMvmf1Z3OoJU7PszRCVIGGM1xrxm0gAHr91oqjitZmKSVSRXuVXBIiieMjDfoR3
	 ICmD1N7c8g2APKvATzxccd9gwwLL+DqtivETqjR1IwacdNnNTrRVjeZ/YbM1Q/WUuVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PDAGxnOC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OqF9KsGT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C09606A690
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1C09606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PDAGxnOC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OqF9KsGT
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCNsxdK296548
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9dxW42biVBH8Uj1UcpkPIxMef562DY0K7QM+cDiHDJo=; b=PDAGxnOCSBX5CdWn
	uZRtW2Ww7E8wePIXXy+Qx7PEeRYWOwFF4qOuNEFwQykWR7deSreu634MvsFsfz5r
	IPWj2Psamu2OGqtQ/Fh8sURIWazPy4an7kBP9jC+H8eeyLAH0LojBli3uyxS4kNS
	pdANXH0qYVHmSyr4SFlLpiSP2dcknT6FwxFfYYTvXEFHPzs0kkOFw4f3D3PNa2Lz
	RmWi4v+62D1mDshXvoNHXbMaMDUQv3LH5l9PKj1B185+s2m7jqcF7+bFLDtUuUCk
	5Ggx3M89qH836bUnXqePMKZgSAcStZGq8MggTms65UEFSk+X6awsILd4ono4hykb
	LSm7ZQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygta9yr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:33 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-382af5cfc58so3165733eec.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:55:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148532; x=1797753332; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9dxW42biVBH8Uj1UcpkPIxMef562DY0K7QM+cDiHDJo=;
        b=OqF9KsGTIOfg/JYX1+0xvC4BgG/tETewm+5CYs+M5vbdzkS5OOfF1J4vOChkbEUMKY
         i+ipUyiFZwXwXzeJVKQBnKnSoWqcLMGW55B2m/4kgNKVPHhBVqdNEUI/el0F+G+P8F04
         OpAaF58cm48hK0JLfAdqmP6LD/PwCKLrZcmrwQA3YYQlbsHitX4zy5/2sl1aNcsaKfpB
         02i3+g8WLjFxpek9fEzJPE4MKuNNB/AAUDQbQKEQLRGdfOSmWDWyQZuATv6btOWnNbio
         Ri3AGU+cDzqD4F1qB2JXTMZzuIIVAxLvGRlxGhWQIsAA7rcleNiKC36hNRdS+I6P7cWe
         E8uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148532; x=1797753332;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9dxW42biVBH8Uj1UcpkPIxMef562DY0K7QM+cDiHDJo=;
        b=nud+Mgbi2aadrIPPHRJ7Y/vkDRhDJFjifL4kCDsiLfVZnV/6MFnW2U1Qo0Vgbdknfp
         2bKeSniwq97R9TgyxwNCzdyhRNcLVAbgbLse71MMgYdlyoPAGxKCPoIj2JmwrjiWvkHs
         AfnWz415nnkIRH7lglxvvUR4A/ZjnA2db1f3d32ukvN8PxuHYtQWS5YES2yNMMjkFf7W
         b1PszMDFHI5YLNDfsbQXlq235hsbF8AF7118mvHx29PoVw/6eZ9i9+HhL+A8ZlT6a9Rr
         AEF/uuhr4UkhWq6j46LGphfl/wvzUWSuWXMmIB+ro84DfqeY6/s0bmLZU2+6g9yi+QWv
         Tvcw==
X-Forwarded-Encrypted: i=1; AL+hErGkeJ/opnUz9etfimGVIpp80cPtaBQIo2/wo7884cRiOZ3VGJhGI/xykvjCpKP91/W8QTgFJkSqKiCqfc9R@vger.kernel.org
X-Gm-Message-State: AB4q+uEFdj2fFl7YcNuUxIIPO0/h1U56fIiC2RhgsgtBlwKOndKBK2Bd
	LthuYZxNt+28vXxOzjDV1MpBQhbSyEPnzsudvsV10ui7uoVpPDMnNBoPgB+MVYV5Fq2DKxlI4Bm
	LOPCCJ8xKQolTAoafG0fe0LCrHUXDDFnn5ORHNShnefw1a992fJQgjccf3iDT8i/XssjC
X-Gm-Gg: AZFdTZf7ov7rVzYXwmTnRLt5YTU3DfITWQTU0eZTbCbXUzqV+V5ZY9Tm8pmcgybIvl1
	CxxPheM+4wubs4ZWZ9uTmB6H92bjvvPhFrPli9bVmDG6ssu5s59NVOrTxiIGi+zn/VH2WW7GPBI
	oWjDTfPAisOzUrl0WjA9HAPT7SZQB5ILuZfiqQbvXTXTldtevvjvHMSTgbbJ8uuoqsQLKxnDNl3
	ZMf+sIG6/rH6xceDcA2IxGUeDHJotg+QSKR6IAJBsNmsLMwPjg8XWuHp0A5i4lcROx54WMEsJ98
	lcZR12I5OArKDZ85H9ZNRaMQWdUikmIdyA1DUs/mmQdF14CXQaL1Ihp9wQ4I2JHqZi70N1utLGG
	C7HmRqK4lanAZ7kG0OuQnzxhTMbvI1Q/VgEvomIx6ffXPvHY0RAL7swNE8M8xCHyagl10lF05m+
	UT4BI=
X-Received: by 2002:a05:7300:6d08:b0:386:688:7f25 with SMTP id 5a478bee46e88-389f634421cmr4667636eec.18.1797148532315;
        Sat, 12 Dec 2026 23:55:32 -0800 (PST)
X-Received: by 2002:a05:7300:6d08:b0:386:688:7f25 with SMTP id 5a478bee46e88-389f634421cmr4667614eec.18.1797148531771;
        Sat, 12 Dec 2026 23:55:31 -0800 (PST)
Received: from hyd-e160-a52-3.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d7677sm28588755eec.18.2026.12.12.23.55.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:31 -0800 (PST)
From: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 13:25:10 +0530
Subject: [PATCH v4 3/4] soundwire: qcom: unmask a wake IRQ masked during
 system sleep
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
Message-Id: <20261213-qcom-swr-system-sleep-v4-3-1f94cd0d842d@oss.qualcomm.com>
References: <20261213-qcom-swr-system-sleep-v4-0-1f94cd0d842d@oss.qualcomm.com>
In-Reply-To: <20261213-qcom-swr-system-sleep-v4-0-1f94cd0d842d@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
        Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797148517; l=5003;
 i=gopi.kanala@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=14uGSksPZRCIW0mKhKr05RfaIULjC66Q/Jo99kndgwQ=;
 b=4/HH5DeK7KSnTJIuwHVAl9HrNdgGexS5sPQFBOPMKtRtgOeoFJSdr1WPquKipjhYFFopkF1cf
 QBeGAtOo4XwCOtwsl/nexArIo58pVl/trjI4RuW/6I/7DS9dsGhcAov
X-Developer-Key: i=gopi.kanala@oss.qualcomm.com; a=ed25519;
 pk=4bCmbkbT6dfZt13k29qAL6yx8zUQ6p+yOdkRBH8lzXQ=
X-Authority-Analysis: v=2.4 cv=FayiV5+6 c=1 sm=1 tr=0 ts=6b1e4f75 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=7iRS2XvEUwQfyjusTkQA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX1nxkUKfbU1Av
 KQlwSyvH7Bn2V+sye/9ffBZTiRBhHgoF9f9BJWc5qDYoRKYHKZLFh6AwamleNVM7i3v4yv+xEKk
 OuN+yNaXVpsHC/pbKHp/kZ8ZRcKtUreJViEE3ysfAUCyWGc29iVfaGXGI4LO6zwqZ2BxPcQu4W/
 3wLMlUgRRl//61DvpMkgjUURo2KsecvzB8Ymynj72Ug4ZL5/vquc6uvuf7K6dAL/K5Ye1uPCj/u
 lodStziSkuxSmtqZNJ71CJRDwG4sOk+AaXiDEK/VndRSza17YDkz8XZuusxoS5T2MqD1pR1rrbr
 IRB8oEXQElNiFzkY/TGUeuHbtSXgwlCW3aUmklQgrOUiTOOHG7BmuGE/MNVaVXUNdhMvDnp9P1W
 eXfDRj74dpySgVXM5QTINpo8XbGJpNirs2OuNefgtoHv+FlUgLkZ2fFiRD1mXgboJnC1ATGFEkZ
 1qeGR7yyYRIdeA+VaWw==
X-Proofpoint-ORIG-GUID: t7nz1YNt-jke-SrR5QmjxGN2edkGVzi0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX5Zz+aGwc6s9b
 PCGwqmuFlL/EZrNjzK0u4wOoQ9Kag71FlcQfY02YH84K+Ldeh68RGBh/BmxlZvkkre/mUjcWjQE
 coR9pt5GrNZfSnBAmdYwjfbOANfzqcA=
X-Proofpoint-GUID: t7nz1YNt-jke-SrR5QmjxGN2edkGVzi0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 suspectscore=0
 adultscore=0 bulkscore=0 phishscore=0 malwarescore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130031

The wake IRQ handler cannot resume the controller while runtime PM is
disabled for system sleep: pm_runtime_get_sync() returns -EACCES and
the handler only masks the wake IRQ.

The PM core disables runtime PM from suspend_late to resume_early, and
device interrupts are resumed before resume_early. If a peripheral
signals a wake while the controller is runtime suspended across system
sleep, the wake IRQ fires in that window and gets masked. Nothing
unmasks it until the controller is runtime resumed for another reason,
so the wake is never serviced and later wakes are missed as well. With
a WCD93xx headset codec on the bus, jack and button events are lost.

Add a system resume callback, which runs after runtime PM is enabled
again. Wait for a wake IRQ handler that may still be running, and then,
if the controller is runtime suspended with its wake IRQ masked, unmask
it. The peripheral keeps the data line high until the bus clock
restarts, so the wake IRQ fires again and the handler resumes the
controller.

The handler and the runtime PM callbacks check whether the wake IRQ is
masked before masking or unmasking it. Do that under a new mutex, and
make the runtime PM status check and the unmask in the new callback
under it too. Otherwise the unmask can race with a runtime resume and
leave the wake IRQ unmasked while the controller is active, and the
handler and a runtime resume can both mask it, which leaves it masked
after the next runtime suspend.

Fixes: 04d46a7b3837 ("soundwire: qcom: add in-band wake up interrupt support")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-240601@kernel.org
Signed-off-by: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
---
 drivers/soundwire/qcom.c | 46 +++++++++++++++++++++++++++++++++++++---------
 1 file changed, 37 insertions(+), 9 deletions(-)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index 7c505586aac4..7ca2613a65f6 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -233,6 +233,8 @@ struct qcom_swrm_ctrl {
 	u32 ee;
 	unsigned int version;
 	int wake_irq;
+	/* wake_irq mask/unmask lock */
+	struct mutex wake_irq_lock;
 	int num_din_ports;
 	int num_dout_ports;
 	int nports;
@@ -778,6 +780,20 @@ static int qcom_swrm_enumerate(struct sdw_bus *bus)
 	return 0;
 }
 
+static void qcom_swrm_mask_wake_irq(struct qcom_swrm_ctrl *ctrl)
+{
+	guard(mutex)(&ctrl->wake_irq_lock);
+	if (!irqd_irq_disabled(irq_get_irq_data(ctrl->wake_irq)))
+		disable_irq_nosync(ctrl->wake_irq);
+}
+
+static void qcom_swrm_unmask_wake_irq(struct qcom_swrm_ctrl *ctrl)
+{
+	guard(mutex)(&ctrl->wake_irq_lock);
+	if (irqd_irq_disabled(irq_get_irq_data(ctrl->wake_irq)))
+		enable_irq(ctrl->wake_irq);
+}
+
 static irqreturn_t qcom_swrm_wake_irq_handler(int irq, void *dev_id)
 {
 	struct qcom_swrm_ctrl *ctrl = dev_id;
@@ -792,10 +808,8 @@ static irqreturn_t qcom_swrm_wake_irq_handler(int irq, void *dev_id)
 		return ret;
 	}
 
-	if (ctrl->wake_irq > 0) {
-		if (!irqd_irq_disabled(irq_get_irq_data(ctrl->wake_irq)))
-			disable_irq_nosync(ctrl->wake_irq);
-	}
+	if (ctrl->wake_irq > 0)
+		qcom_swrm_mask_wake_irq(ctrl);
 
 	pm_runtime_mark_last_busy(ctrl->dev);
 	pm_runtime_put_autosuspend(ctrl->dev);
@@ -1901,6 +1915,7 @@ static int qcom_swrm_probe(struct platform_device *pdev)
 	ctrl->dev = dev;
 	dev_set_drvdata(&pdev->dev, ctrl);
 	mutex_init(&ctrl->port_lock);
+	mutex_init(&ctrl->wake_irq_lock);
 	init_completion(&ctrl->broadcast);
 	init_completion(&ctrl->enumeration);
 
@@ -2091,10 +2106,8 @@ static int swrm_runtime_resume(struct device *dev)
 	if (ctrl->mm_role == QCOM_SWRM_MM_DEPENDENT)
 		return clk_prepare_enable(ctrl->hclk);
 
-	if (ctrl->wake_irq > 0) {
-		if (!irqd_irq_disabled(irq_get_irq_data(ctrl->wake_irq)))
-			disable_irq_nosync(ctrl->wake_irq);
-	}
+	if (ctrl->wake_irq > 0)
+		qcom_swrm_mask_wake_irq(ctrl);
 
 	clk_prepare_enable(ctrl->hclk);
 	enable_irq(ctrl->irq);
@@ -2200,8 +2213,22 @@ static int swrm_runtime_suspend(struct device *dev)
 
 	usleep_range(300, 305);
 
+	if (ctrl->wake_irq > 0)
+		qcom_swrm_unmask_wake_irq(ctrl);
+
+	return 0;
+}
+
+static int swrm_resume(struct device *dev)
+{
+	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(dev);
+
 	if (ctrl->wake_irq > 0) {
-		if (irqd_irq_disabled(irq_get_irq_data(ctrl->wake_irq)))
+		synchronize_irq(ctrl->wake_irq);
+		/* a runtime resume masks it under the same lock */
+		guard(mutex)(&ctrl->wake_irq_lock);
+		if (pm_runtime_status_suspended(dev) &&
+		    irqd_irq_disabled(irq_get_irq_data(ctrl->wake_irq)))
 			enable_irq(ctrl->wake_irq);
 	}
 
@@ -2209,6 +2236,7 @@ static int swrm_runtime_suspend(struct device *dev)
 }
 
 static const struct dev_pm_ops swrm_dev_pm_ops = {
+	SYSTEM_SLEEP_PM_OPS(NULL, swrm_resume)
 	RUNTIME_PM_OPS(swrm_runtime_suspend, swrm_runtime_resume, NULL)
 };
 

-- 
2.43.0

