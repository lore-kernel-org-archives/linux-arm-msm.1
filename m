Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796486378;
	b=gcJAAvQDusnqzO7Ge59c/xiCXxha0R2DZkjIGW1oAVwzg8dux19CnhHs25T+o42GkRMy
	 sfyQuyiSlu95T/zde/EoECZegmIh15mx3wdvjxNsxq4oR5YKWCtQO/j6SIIpppaXWSm7W
	 bFXh4j31hRXZy6CYU3wZmKvuUp3kWYdv+8XtbOSnk6xo+RLNydH46qQ5YnQkKKCIzJqdR
	 CQ+5qkvjdT2RBZ5ce3BbRxajs0BQiy1GSgQ9ng8Hu/sa4aZGXzb+QqZgekOtRjYOjadZd
	 2SnjWD9CXVoPnwRbwGvmn7seWMXBzy2ipW/pF4sEWklnp9ccbABXcC9fQAgzv+Yhvkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796486378;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qu1la2UjmDtASwzm0WB/dfwyDY7ECcHo30z2DFPfr8s=;
	b=CCTu06z3fGrmyu/4/1TM1QPLzYqMdIMKEEFnaU7eYj+6GbgTTvPMGcy+MS8UpNp0++sB
	 xlQesbXbY131Q0K6bc8XGq0dD8zxKHKyRcjKjSptg18zJdUUISTWUZoA+sXYXI9M3wGf7
	 3QOLkLEXLhBq4wTpgmEX+gBG+1SjBHu6N+eWqy4HLygM1j3YGm6+Pxw1saDTpBWZnEIDa
	 nXHfhjP6we9FbNC8kmIvEEsolj+AkB15/72F9pu7hcasW/waS/ArfTNgxBDjuBRCZ6GsP
	 YjXmlrO5LWGBdK5oZRM5qauMWDo77jWrKytOnXNGRA228QuSEsctfrv9awJo26IAffQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JRKwgIr6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FI9moYVc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A120606A332
	for <linux-arm-msm@vger.kernel.org>; Sat,  5 Dec 2026 15:59:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A120606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JRKwgIr6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FI9moYVc
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5D5tPG2622371
	for <linux-arm-msm@vger.kernel.org>; Sat, 5 Dec 2026 15:59:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qu1la2UjmDtASwzm0WB/dfwyDY7ECcHo30z2DFPfr8s=; b=JRKwgIr6alwN4SYU
	NtHVD7f0sscysAwHzvsR3qSIlvfnvSHwf1YTDgpcn9PSSMVPSrSDCZvgIu9+8Fjo
	IWmcUivytK4qVNUnnAXFopZyTKC8wiELXx86o1n5g7YfIH3m8U27ii8ZeyE00QAV
	/T/+TxKCX31ugcydEuNF1qfPzpP6nxYHfWW1H+FsAKL7nt6kPsvSugDV9U5Kl/42
	8SX8Xh9jj3gIVJg1rtYpFw/2dYlJBuCwz+js1earS3lNbF+A+RX8n+DAyEl0/vwY
	1nXoLym6THo4hw4kXuBlNw4VNZAy85oSGgdJbv70/yqrWtL4DXV/foTSs+akcX2y
	kgjdeg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbmwsbp8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 15:59:36 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3425098ae4bso3384094eec.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 07:59:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796486375; x=1797091175; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qu1la2UjmDtASwzm0WB/dfwyDY7ECcHo30z2DFPfr8s=;
        b=FI9moYVcRcvaBIm23T9O3W2zPEp2YtbniZ5IjrMNju8nff7LZm/38f2OLxsnvqzpO1
         e13j3Lm8SBXuiEyo2Rd277DoVL39tEqInBWsb1LzMyKakEjBc9ZBfdsXU3xKA2CV+Gqi
         7WSX0KbneyfUROXy9EzYn2Gn7kPJIOZVK1ZZPlT7xN4f0xmh3QtD8hTOYoeohC/xMi5h
         blX/9O6S7U7O5667Lif+zrZMbWMvuRY3CsUN5+ykRi1q58xVglICZp55qJDcG+0VmRQb
         qjN7+OSuWq3SjA6oPaUT31hic+WBXAsrOyEe8qYCrg1jK7r/y3ENXIufRAvAlvu2SRT9
         uD/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796486375; x=1797091175;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qu1la2UjmDtASwzm0WB/dfwyDY7ECcHo30z2DFPfr8s=;
        b=ayJsCVI14hjRi7HQzTlVEyBos3VFHWCkIipj2NgRtD1z8YEpd0uo40/OvCdxlEbMdI
         Aeg5P1Z9msVoa78mTeg9iUf2HbQ+CYp7TlhR3wNk/Y9z1i7qdFZ5JcgvaBBk7qO9lMQm
         ga+fYYioUEtLKyUrCbZO81tJ5NPrIi4PKLMKZahUuUACl6ucGXpcLYSLurh9/Ary+7rU
         IJks9GZF3tGXoe1jlIqyYO/xO+D8i9XtJTLJW9w9gqgbwGiMEnV01soIaBm9hXurgzFQ
         DWDN7w6HJCMMaJZ7h+YOHmvkCrvFOk3VNKu2BvhPqI7nfrZaG658l8q39KnH1NMEJjqd
         HKlQ==
X-Forwarded-Encrypted: i=1; AL+hErFTFOQA2NsVnpa+GNUPEnLbRhJozHUF5PCF8wvlVi8RJ17fHHiYOMI4ilvd1FAGTJll7Mng4vg6I8BprX0Q@vger.kernel.org
X-Gm-Message-State: AB4q+uEI3DaMmNZEKq2TOtrlH+IKGqBwzXWeFzGHA4j7mzEn0IbSsGZz
	EvCz/8uH9tXIaV0PU5JaS4/OIuz+a1tXkIBwnYfRNCCCGG+hqkHeNArElu3QYFpLASkP2rhKc4q
	oUFhMcbApz0JBZqnnYYmYHJ5z5uT+aJw2mw7/lXEObpWbEwbJzimYTW2NFKSpbmj5QWh6
X-Gm-Gg: AZFdTZdWyloUOYrVvnAvpMWx8krYw58+EEmVSy7qYMg/OwufMZG3Wo5u6/iQa1mXkdq
	z+IOj4bnjJQJMNV7RGHFZMZZXYrjJjh1UcehyrT/9IGIKzGDKs/o2mIHmpXR3qd+PzmHrWObAh7
	7/dumhxtDFvIBgX8JnutbNxZKoEfzEFVn8Yf9jTS8WlZYVXxK7mxO6lXSs46GANPxZzhrwGSsWX
	n0yiW9DwEVzzEgdlKlOCVFhgnbebqXhQqu4li3YoPQ+dkDTTT+LzYBi0m1iNBBXQSpOh5/b3RyT
	/TGx3lOadiaNmgcpMhofuVh1BiYYVrP+vs42mjQLd8uQs4wLpPk1iSgrO1vmGZiYH2lcehhdlDR
	HnorBYzhJfB5x7VbvWiBY25l8FnPhtFy4UuYcc9eY4NrDmEfmS47MyCwRLR3ZaDcgcfMsLh+GPT
	TXhuE=
X-Received: by 2002:a05:7300:c00d:20b0:385:7045:1736 with SMTP id 5a478bee46e88-38742da913cmr8648020eec.19.1796486375117;
        Sat, 05 Dec 2026 07:59:35 -0800 (PST)
X-Received: by 2002:a05:7300:c00d:20b0:385:7045:1736 with SMTP id 5a478bee46e88-38742da913cmr8647989eec.19.1796486374554;
        Sat, 05 Dec 2026 07:59:34 -0800 (PST)
Received: from hu-gkanala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm22107520eec.25.2026.12.05.07.59.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 07:59:34 -0800 (PST)
From: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
Date: Sat, 05 Dec 2026 21:29:07 +0530
Subject: [PATCH 1/2] ASoC: SDCA: add jack ops hooks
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
Message-Id: <20261205-b4-sdca-wcd9378-jack-v1-1-60ec9bff39ea@oss.qualcomm.com>
References: <20261205-b4-sdca-wcd9378-jack-v1-0-60ec9bff39ea@oss.qualcomm.com>
In-Reply-To: <20261205-b4-sdca-wcd9378-jack-v1-0-60ec9bff39ea@oss.qualcomm.com>
To: Charles Keepax <ckeepax@opensource.cirrus.com>,
        Maciej Strozek <mstrozek@opensource.cirrus.com>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: linux-sound@vger.kernel.org, patches@opensource.cirrus.com,
        linux-arm-msm@vger.kernel.org,
        Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: PEcQsD6-SJXxnFE0vWXQxkP1_dN5j95t
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA2MyBTYWx0ZWRfX1bPVMPnU7VJx
 VBx5hXgg5b0PcHJkSM6QMRGJ15w5KMIlpCcw2kPpRsZYOh4IKJevL72cf9fb6fQJ91P5N5X0Lix
 H/cs632KANyqwFejotVPp3n/4YyI2bw=
X-Authority-Analysis: v=2.4 cv=ToJzFzXh c=1 sm=1 tr=0 ts=6b1434e8 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=SpvCp4hkCmD7gCoL4I8A:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA2MyBTYWx0ZWRfXxkcgHCUV8s8n
 CfYBnxALp3Okiguq/lwol6MukT8W1bcnkZfemnnBsu9S1XdL/RKg0f9ny0KGtqrI2L12FC0hujE
 Z9pfPylgU6aMx11TSfAqYWBiJ87v3y3pMfOiq4smXxGfhj8/HbFoTJJlJkxNhROB2KKLavnT7oe
 WDxzq/b43myR+8++1TY+KH38OjV98jd+QqCrrss67awPRQJC0rS8xjcUbikYm0UgVjbwvOSkqMb
 ohgKrXwXTXn7QeZ7AhCy2X7/zykFJ2mGzdth/LzvvbnYub1rRy+t7avYOoMoUp5cXCjo3aU0QDj
 gO3dYFYMXjoVhVo/U/Thr4lBny82dCmuhlfj7y1AAWn/OIcocwCCns7MS7h+6IffH2AL2m7JT3E
 IYqDzsJp1CPcJLKsBYDTUY8k9rjYvtZDguxVdH/7WxPTkJXXeqVEQn6BUj9+QhiqmhZk0MVFJCf
 YYRqw/hIGhWIcLhA5pQ==
X-Proofpoint-ORIG-GUID: PEcQsD6-SJXxnFE0vWXQxkP1_dN5j95t
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050063

Extend sdca_class_ops with two optional hooks so codecs can defer
enabling their jack-detection hardware to a safe point instead of
driving it from the static init_table:

 - set_jack: invoked from the class function driver's ASoC .set_jack,
   just before the jack is registered with sdca_jack_set_jack(). Some
   devices must not have detection enabled before the machine driver
   has finished registering the jack, as a detection interrupt raised
   while the card probe is still deferred cannot be reported. Enabling
   at this point also means the initial state read by
   sdca_jack_set_jack() already reflects the hardware, so an accessory
   present at boot is seen without waiting for a transition.
 - post_jack_irq_process: invoked from sdca_jack_process() on every
   jack interrupt, after the status has been read but before it is
   applied, for devices whose detection hardware has to be
   reconfigured after each transition.

Wire both into class_function_set_jack() and sdca_jack_process()
respectively. Failures are reported with dev_warn() and are
non-fatal, since a failed hardware enable should not prevent the jack
from being registered.

sdca_jack_process() runs at Function level and has no typed route to
the device-level sdca_class_drv. drvdata on the SoundWire device
belongs to the codec driver, which embeds sdca_class_drv in its own
larger private struct, so reading drvdata back as an sdca_class_drv
only works while that member happens to sit first. Add a core
back-pointer to sdca_interrupt_info, and an info back-pointer on each
sdca_interrupt, so Function-level handlers can reach the owning
device's ops without touching drvdata at all.

core is optional: it is assigned by the device-level driver after
allocation, and callers of devm_sdca_irq_allocate() that are not
sdca_class_drv users simply leave it unset, so sdca_jack_process()
tolerates a NULL core.

Signed-off-by: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
---
 include/sound/sdca_class.h           | 13 +++++++++++++
 include/sound/sdca_interrupts.h      |  8 ++++++++
 sound/soc/sdca/sdca_class.c          |  2 ++
 sound/soc/sdca/sdca_class_function.c |  8 ++++++++
 sound/soc/sdca/sdca_interrupts.c     |  4 +++-
 sound/soc/sdca/sdca_jack.c           | 10 ++++++++++
 6 files changed, 44 insertions(+), 1 deletion(-)

diff --git a/include/sound/sdca_class.h b/include/sound/sdca_class.h
index 794a756472cd..073f122633e2 100644
--- a/include/sound/sdca_class.h
+++ b/include/sound/sdca_class.h
@@ -26,10 +26,23 @@ struct sdca_function_data;
  *           DT/non-DisCo platforms.  Called once per SDCA function with
  *           @dev pointing at that function's device.  Pure data source;
  *           performs no bus I/O.  Return 0 on success or a negative errno.
+ * @set_jack: called from the class function driver's ASoC .set_jack, just
+ *           before the jack is registered with sdca_jack_set_jack().  Use
+ *           to enable detection hardware that must not be active any
+ *           earlier.  Enabling here means the initial state reported by
+ *           sdca_jack_set_jack() already reflects the hardware.  May be
+ *           NULL.
+ * @post_jack_irq_process: called from sdca_jack_process() on every jack
+ *           interrupt, after the status has been read but before it is
+ *           applied.  Use to reconfigure detection hardware that needs
+ *           updating after each transition.  May be NULL.
  */
 struct sdca_class_ops {
 	int (*populate_function)(struct device *dev,
 				 struct sdca_function_data *function);
+	int (*set_jack)(struct sdw_slave *slave, struct regmap *dev_regmap);
+	int (*post_jack_irq_process)(struct sdw_slave *slave,
+				     struct regmap *dev_regmap);
 };
 
 struct sdca_class_drv {
diff --git a/include/sound/sdca_interrupts.h b/include/sound/sdca_interrupts.h
index 3b30146e21db..fa53ccf27b79 100644
--- a/include/sound/sdca_interrupts.h
+++ b/include/sound/sdca_interrupts.h
@@ -16,6 +16,7 @@
 
 struct device;
 struct snd_soc_component;
+struct sdca_class_drv;
 struct sdca_function_data;
 
 #define SDCA_MAX_INTERRUPTS 31 /* the last bit is reserved for future extensions */
@@ -23,6 +24,7 @@ struct sdca_function_data;
 /**
  * struct sdca_interrupt - contains information about a single SDCA interrupt
  * @name: The name of the interrupt.
+ * @info: Pointer to the interrupt information that owns this interrupt.
  * @dev: Pointer to the Function device.
  * @device_regmap: Pointer to the IRQ regmap.
  * @function_regmap: Pointer to the SDCA Function regmap.
@@ -40,6 +42,7 @@ struct sdca_function_data;
 struct sdca_interrupt {
 	const char *name;
 
+	struct sdca_interrupt_info *info;
 	struct device *dev;
 	struct regmap *device_regmap;
 	struct regmap *function_regmap;
@@ -60,6 +63,9 @@ struct sdca_interrupt {
  * struct sdca_interrupt_info - contains top-level SDCA interrupt information
  * @irq_chip: regmap irq chip structure.
  * @irq_data: regmap irq chip data structure.
+ * @core: Optional pointer to the device-level SDCA class driver owning
+ * this interrupt information, letting Function-level handlers reach the
+ * device's ops.  Left NULL by drivers that do not use sdca_class_drv.
  * @irqs: Array of data for each individual IRQ.
  * @irq_lock: Protects access to the list of sdca_interrupt structures.
  */
@@ -67,6 +73,8 @@ struct sdca_interrupt_info {
 	struct regmap_irq_chip irq_chip;
 	struct regmap_irq_chip_data *irq_data;
 
+	struct sdca_class_drv *core;
+
 	struct sdca_interrupt irqs[SDCA_MAX_INTERRUPTS];
 
 	struct mutex irq_lock; /* Protect irqs list across functions */
diff --git a/sound/soc/sdca/sdca_class.c b/sound/soc/sdca/sdca_class.c
index 7676c9624349..c0fb41af9425 100644
--- a/sound/soc/sdca/sdca_class.c
+++ b/sound/soc/sdca/sdca_class.c
@@ -119,6 +119,8 @@ static void class_boot_work(struct work_struct *work)
 	if (IS_ERR(drv->irq_info))
 		goto err;
 
+	drv->irq_info->core = drv;
+
 	ret = sdca_dev_register_functions(drv->sdw);
 	if (ret)
 		goto err;
diff --git a/sound/soc/sdca/sdca_class_function.c b/sound/soc/sdca/sdca_class_function.c
index 1f0b5954a948..7f0533671263 100644
--- a/sound/soc/sdca/sdca_class_function.c
+++ b/sound/soc/sdca/sdca_class_function.c
@@ -214,6 +214,14 @@ static int class_function_set_jack(struct snd_soc_component *component,
 {
 	struct class_function_drv *drv = snd_soc_component_get_drvdata(component);
 	struct sdca_class_drv *core = drv->core;
+	int ret;
+
+	if (core->ops && core->ops->set_jack) {
+		ret = core->ops->set_jack(core->sdw, core->dev_regmap);
+		if (ret)
+			dev_warn(component->dev,
+				 "failed to enable hardware jack detection: %d\n", ret);
+	}
 
 	return sdca_jack_set_jack(core->irq_info, jack);
 }
diff --git a/sound/soc/sdca/sdca_interrupts.c b/sound/soc/sdca/sdca_interrupts.c
index 2c3f16093969..d871c7d6b8a0 100644
--- a/sound/soc/sdca/sdca_interrupts.c
+++ b/sound/soc/sdca/sdca_interrupts.c
@@ -648,8 +648,10 @@ struct sdca_interrupt_info *devm_sdca_irq_allocate(struct device *sdev,
 
 	info->irq_chip = sdca_irq_chip;
 
-	for (i = 0; i < ARRAY_SIZE(info->irqs); i++)
+	for (i = 0; i < ARRAY_SIZE(info->irqs); i++) {
+		info->irqs[i].info = info;
 		info->irqs[i].device_regmap = regmap;
+	}
 
 	ret = devm_mutex_init(sdev, &info->irq_lock);
 	if (ret)
diff --git a/sound/soc/sdca/sdca_jack.c b/sound/soc/sdca/sdca_jack.c
index 73f8067906a9..8c9ca3b51d27 100644
--- a/sound/soc/sdca/sdca_jack.c
+++ b/sound/soc/sdca/sdca_jack.c
@@ -19,6 +19,7 @@
 #include <sound/control.h>
 #include <sound/jack.h>
 #include <sound/sdca.h>
+#include <sound/sdca_class.h>
 #include <sound/sdca_function.h>
 #include <sound/sdca_interrupts.h>
 #include <sound/sdca_jack.h>
@@ -36,6 +37,7 @@ int sdca_jack_process(struct sdca_interrupt *interrupt)
 {
 	struct device *dev = interrupt->dev;
 	struct snd_soc_component *component = interrupt->component;
+	struct sdca_class_drv *core = interrupt->info->core;
 	struct snd_soc_card *card = component->card;
 	struct rw_semaphore *rwsem = &card->snd_card->controls_rwsem;
 	struct jack_state *state = interrupt->priv;
@@ -82,6 +84,14 @@ int sdca_jack_process(struct sdca_interrupt *interrupt)
 
 	dev_dbg(dev, "%s: %#x\n", interrupt->name, val);
 
+	/* core is unset on devices that are not sdca_class_drv users */
+	if (core && core->ops && core->ops->post_jack_irq_process) {
+		ret = core->ops->post_jack_irq_process(core->sdw,
+						       core->dev_regmap);
+		if (ret)
+			dev_warn(dev, "jack post-process failed: %d\n", ret);
+	}
+
 	ucontrol = kzalloc_obj(*ucontrol);
 	if (!ucontrol)
 		return -ENOMEM;

-- 
2.34.1

