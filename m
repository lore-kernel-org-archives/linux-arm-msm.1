Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796283754;
	b=Gy/Q1/mCW1e9c4qc494e+JGUD1/7YNN58U7/sd1Nhoy6ISjVLNN1g4PUhnaHdZXZTJqB
	 5kxYP23s7PCKkIJG/j34TyGiqNbHsRjBTJqDrJ1GpT160QE1nqMqmjmbrvxD98Ljr7BIQ
	 7zIon1p4XQf07n+ZfDAASax4N0aefR1f6rIrJVsDBw5xUPqukhZw8IRcBCxadLwPs8Qt6
	 bybLDIz3TegSM2YJmXU58+ntnNCLfKRg20XcISfB53Q3b7sql+eyvxyUDZR9jt3kU8P8d
	 pMBI1mdfs6oBikj+Kn3YC6DCI6aphMEBchie2aN2dyeKAgeMwtcnapwJa2Ue+v5wo0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283754;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nNQ2/fSTKFnixY6jexuxy9g+xRH0aAX+4fMa9KO0jQ0=;
	b=aJX1sihzFglyj738LCYt3BBWRcMjfsjb4F8dqgNIUv1xhASJUmQCru6koZMERfecfeSM
	 mtvW3dEjuGhu64QXiDW+HU38sdqei5cU5hQPLu96Ah3MQqleLRjLC7Oh19YoQFjUOvkhK
	 WvDm84NA3OcKBQ0MrO346chjGK9Gg0lFrORAuQ8sihVLOX7UnnD1uidcAbtToTiqqyCcQ
	 z2YbFjYeBOBhnd9bp8JFllNceZwz5dYewxw5YFT2W5YnUJCGkTKBLLMsMjx4NT8uk14Gv
	 kCdAMfsO+WLbFGx+FtNhg8d/K05Yk2EA6XHZOIZg8N8+Z+4xo5TgTNlmfzVFWEQiMCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dGrXujiF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HNzSn0R9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F284F606A333
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 07:42:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F284F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dGrXujiF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HNzSn0R9
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36jujf2205452
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 07:42:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nNQ2/fSTKFnixY6jexuxy9g+xRH0aAX+4fMa9KO0jQ0=; b=dGrXujiF52iuvgbU
	UwFr2PjcXKR/PHbHZ2mbdqVAb/Hu/qYiUcNsWHJp1tUv2qvnjszfbc7BnQEJyJfJ
	/rXAQ9zzVnd2RGskfJYjlxrazHqM4dhi5KIhS1xofuzle3gUC7h7b5a0IhS0T4iK
	026xWuPpxQUsfKbEb8Q5wbdYSiwThyr1/wz6ILVsI6eEGjwccWNxCuxZ0V7SmlHh
	3ceLXVR84yRnoLfkOGPeYDHXdT7i65i407aLeTDEWFeo2NNjdXe4cpv5kxbQHBaF
	teLrxmPJcc4nnNFF8Zimee1hJDrQ+30jdUf9ckYSiJjC5ZiIP8SMJRI+wPLE72Wj
	3NPZcA==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28g8hvp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 07:42:33 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8b69d1f2a18so656368b3a.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 23:42:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796283753; x=1796888553; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nNQ2/fSTKFnixY6jexuxy9g+xRH0aAX+4fMa9KO0jQ0=;
        b=HNzSn0R9tcyKmL7KEZukYaupgVK+7wSnOWa6e2h6vaH5CJGVr88Gy5JBhDr8zCMsWa
         YLdVQCslUd950bGvnwex7F61wNlB2ZEl4FDGcl/a8huSts8YA6auU6g9IcEfM0bdayTK
         s9ZjVcTfSucGk8cd0CHJVVH7TSzanp2EaxJn80On82mRTmvdHUea+GVPIXYduE+LT9rh
         vCRI8+tQmemwXIIpGsmDTx8ALaU5MTbSUWYKYB9xwK3vQkCF/bUTJsNGMLailUgyqXi4
         q5YsIq4+d3m5zSJd9lCIkJKBSDTP4+FetozqxOdELF1Snu1NvBQWiXP+XLr0loK6Ewls
         35ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796283753; x=1796888553;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nNQ2/fSTKFnixY6jexuxy9g+xRH0aAX+4fMa9KO0jQ0=;
        b=UbH59PDdQI8jB+Xp1EbUVSs0KF2N4zi99mIctOlqbACRgQYonbAKTscd3kL9UArtEo
         jEsN/bmAPUvWY87YnIaTPzf1yRy4u5tRtYSYOPR3znP2+MJWtN4zx7w9FcHV+MsCUJWz
         FEYyDdSUCzFogEYQhVr1Higtx8JQ768b4H3OXZ0D5ZA8fpkGQxRt59qoHI27Tev0VH9h
         FcCi7mzJjQrK1sElGmqWNsclIwUELF6vnLUWrWj7WokL3S+QHQ5lxKTRxMBA9jlrKx4I
         kLJnf3H6rPqNmO+j3vPEHCA2slDpwrhdrGtK456semWM6CnprNiagT9qnij8Df5miiYB
         NsgA==
X-Gm-Message-State: APuU4Z/Pxy71gNBCry+xxszK5sY02MkgQ7NICoN/u822usJ9rSs1DSLr
	4ssAPfzclTc8JXu90Hj/nf6eKDfeTDwAivglOxF/G2JSGt/HRetWfQ3KN7H4orVj5ZDtYW1kKJQ
	8taG2BdHPRvcJnKggLsjBC2qPWrHmt4uDuwyBEPd0uyKk6bZDa2r/7Q6AOjXAC9/TojvC
X-Gm-Gg: AZFdTZcl1c85nRWB703cLHlDao4Ii66VTA0aBNFeeCbCTzIudS9uq3zzMdeb4ZeLjLF
	IIaI2fK2ZvCnN3SC40yaokq5lCUXVL7/2VTXGUGfTXKvtrBR8OGtfISZaQTZlyULNPtUMhLzPuZ
	Ogv8Spvbr2/QBrL403F9qhYYe+TgDOkE4ZzeHezv/+XvrKJBiBgAiDbntmMk7b0eKVWTXjPMOCz
	1R4ZUkg/Q3pm24kyK2kZbQYEHJOev1QzoG5LaN/8w04Gw1YEQZAHIFTnOCmCyp/yZG9Uewxt/At
	WFaG8ILqTL+XhK9z5dAEVHXsysWH7T9gn1y312C0qsDc/Wo/L862v6MYN4xzvPvKmkwwV3qDecQ
	l0oQmfFX2kIiNXEZ3RG3FOoQ09NEqZkw3ETrkXvQ3nF80WXXU1C259+gRSXHStMzyF9XXZi2VxV
	Hh
X-Received: by 2002:a05:6a00:ac86:b0:8a0:2882:852c with SMTP id d2e1a72fcca58-8dcce84c99dmr862460b3a.51.1796283752832;
        Wed, 02 Dec 2026 23:42:32 -0800 (PST)
X-Received: by 2002:a05:6a00:ac86:b0:8a0:2882:852c with SMTP id d2e1a72fcca58-8dcce84c99dmr862446b3a.51.1796283752276;
        Wed, 02 Dec 2026 23:42:32 -0800 (PST)
Received: from hu-nandam-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45756sm23357959b3a.27.2026.12.02.23.42.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:42:32 -0800 (PST)
From: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 13:11:05 +0530
Subject: [PATCH 3/4] soundwire: qcom: dispose IRQ mappings on controller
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
Message-Id: <20261203-ak-gt-soundwire-qcom-mmrole-rework-v1-3-046ce68c8b0e@oss.qualcomm.com>
References: <20261203-ak-gt-soundwire-qcom-mmrole-rework-v1-0-046ce68c8b0e@oss.qualcomm.com>
In-Reply-To: <20261203-ak-gt-soundwire-qcom-mmrole-rework-v1-0-046ce68c8b0e@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
X-Mailer: b4 0.15.0
X-Proofpoint-ORIG-GUID: NtdqTXq0QCgzBRUbROhgCw2-URcVuAwv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzMCBTYWx0ZWRfXyV9t9FsyPKWU
 qSprVeWsymqqDYxq7HJQfkgIrkz+2iiFKIrVGvia4o6K/s0h1RG/UOw5of5i4W7tuRCD4x0y8gP
 6RE3/SAo5AbpFeixfJ/Gc/fZ8efw5qQSQwyl2q+YIv7F9AtwgW94UpBwLvPVfCIGpy1d1eDzaiz
 ORRXbH58HdEhrVbkhP6bno6EcKsYhu2o28fAWpze0ixCZqP4kaeegkH8Dr8asThSqxJTkLgJcEn
 0BLvI+tMaquW4IRhZU5tnH6qoqdswxIUGurcKEmS3t6GBgGjSOHZt/c6UH+2YFp8qsWrY2wUkrz
 MXQro+DuB4t+fubEl+XLWTYJiaosrinroAQqQMNJ4kpL4OdBIeX8azOzZLhh8PkcvMIZRwAVN6e
 HJYLIAMmfFeGFvtKvnq5fgkxSlrRSEXDea6Mze5edb9gamzug3KA/cyzyASzOZl2Yd6++fM7V45
 8eLhJjTTjhrLFUCKGUw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzMCBTYWx0ZWRfXy4k+AyLQwgf0
 omrrKVu91hKQ1WhV8wZXv7CdMXO3a9y8GlVMaaamrV/cdtQP0XK8kRAcCImMuKywTYrKg+wq7Z5
 3SWzgRd2su1zpBkU78wMZ9+0rOx1uHY=
X-Proofpoint-GUID: NtdqTXq0QCgzBRUbROhgCw2-URcVuAwv
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b111d69 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=r0fF262oFzmbX4sZGd8A:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030030

of_irq_get() creates an irqdomain mapping that persists until it is
explicitly disposed; devm_request_threaded_irq() only manages the
interrupt handler, not that mapping.

During an ADSP restart, repeated controller remove/probe cycles leave
mappings from earlier controller instances behind, on both the
primary and wake IRQs.

Add a devm_add_action_or_reset() disposal action right after each
successful of_irq_get(), so a later probe failure or a normal
remove() disposes the mapping exactly once.

Also reject a 0 return from the primary of_irq_get(): of_irq_get()
never returns 0 for a valid IRQ, and the code was treating it as one.

Co-developed-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
---
 drivers/soundwire/qcom.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index d23d6ec56fed..b1656412ffab 100644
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
+					(void *)(unsigned long)ctrl->irq);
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
+						(void *)(unsigned long)ctrl->wake_irq);
+		if (ret)
+			goto err_clk;
+
 		ret = devm_request_threaded_irq(dev, ctrl->wake_irq, NULL,
 						qcom_swrm_wake_irq_handler,
 						IRQF_TRIGGER_HIGH | IRQF_ONESHOT,

-- 
2.34.1

