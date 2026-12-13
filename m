Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126756;
	b=1rRtfuxOpxNtoNu6YP8vInZMgoTOtkyd0SnSZTqBo5+zeinrCa9djHihhIQT1mzkLqNX
	 9mecmmX/EHweABv/ZMZHcZlx4vUZ79hwwiVQO6ZpPL0IJDfJR1xxeZS4KrOo31IWNDjl8
	 u8f5FW3HBO8pfuBNdKN0dmdroawy9cZo+nwQ3qvisQDId11LP7Jv0eOLHrytWlPs7b4QY
	 2xZteAXRCqEDrueVZq/XKyLNxqQEgUg8HiG4Gezg8k5zlAbGE8KFY0YAUevR0FpLNlsdJ
	 C1kveeTnRvR/IVqfEenwgXXAArm+7qc4glV2PjJm4G3QTsm3fQgB4SLE8ibk1yKqYcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126756;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lX1IduYIDNXehF/VGRXXUa0dYRQeg7B14oEmzSF+Opg=;
	b=U3veGa43V9XT626SioGKf2ngPXNfxZ4nIxapv8mKCdYAU6aNMJ7k8nHhEljvWs4b0olp
	 SRhINs5DZcf5PRSO8UMrZYxK8bkJqyfWsJU5FIHwpa7Z6vBMvJVWtrYO2r97HfyFR5peT
	 jvVQ3A9HqXkLMELkRM52IIM4JK7V6ptAgP4xgA9B08A+0cxaAzptGLW2+dXi6o5nXiWFq
	 BEsiThsTykFJTKIojgPAqZ0qxWbUztL4A7EcQXTHfX52FA4vrUN12rBzLs6yy+ln0Zgg3
	 nL9xNBuPfp61LtzJhGWSDIxCvk4H4GKh5rtN3eTA8trQyVjMmvyfNjkeosn7iwpi/bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WYyTmmUT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P9ATjK0c;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC690606A33C
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 01:52:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC690606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WYyTmmUT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P9ATjK0c
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaEgA3859349
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 01:52:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lX1IduYIDNXehF/VGRXXUa0dYRQeg7B14oEmzSF+Opg=; b=WYyTmmUTNO44umLf
	kb8PyhYXq8nx2odaR6ICjDiXLORdChZwTpBGvHAeP4p6P0UHk28opYEhBSrWzSMV
	9FTmclYbqajuCXrzaZfIgeGAn3xGOOGlrW8dtdwkSNYs5bSbEKaP4LpV3hE+W+wf
	CfZQ6WhYj9d+hhmur+iEX+JbSEv5n6HjgmQ6BuxJWLJNMlAxCMnQT2JSHHzt392H
	DYqMJqZC0nxzLwM2JetBfHX5cKSAlIlQNrapBvt1kHH2Fu4RjtJHygTh5U88EpWq
	RavgA4SeWmIozpaSJE16Z1Yj528HT2VX/tRHgi+0ghtIlFKsf9JvWihlokgWRyIz
	czYMjA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygd9ssw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 01:52:34 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55c950b47ffso37032081cf.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 17:52:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797126754; x=1797731554; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lX1IduYIDNXehF/VGRXXUa0dYRQeg7B14oEmzSF+Opg=;
        b=P9ATjK0cdyixAw6c4Fxu/bzoYzVGgAmDGVjs6p0YkYJI/a1MEnYKqyd35fgfiiQUMI
         DIAz860ClYVEjLCNnCywnp0YVPN4YY0hV7h8BoHSblMPYCD/6GdFOLy77ooYRsJ2jXaz
         iGrhlsqr4JTipQH7F8kwKjWLbyQ3yQJzJsE8exwBj+1OVu31cwwTRGSSUEzP26Fi4GpJ
         BquhgnF/CUhD0BS9Me8vBjjbddyUu/eTNgLB3AP46cZePRc8ocUx2g5C5b70SLrea1tt
         faxj7kIy4wDAAvfm8Y2Qrd9WAVt3k0E0zIMRohNDx2u5wv4s4gF4Bi39wiEZzKdYBiJs
         35MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126754; x=1797731554;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lX1IduYIDNXehF/VGRXXUa0dYRQeg7B14oEmzSF+Opg=;
        b=Og6/9csBmHYJh4vNrEZPe8QYMoN9xan3bxJqa9Ss1oP6PBgV73IATRsx2tjHIAQDey
         prKVtxz8QTVzzPc1OtlXAnwQC2AT55Z0V/P78wg/7+YEJCHp+iqMJjtvuZ0CunLcHoTw
         tpLx2BHtV3JDRp885XDXXjFAS6CA339IX15aGPrkCDElR8QAPDLtfcpJUs5uFWqlpNIJ
         Pqcu/n+pUXjk2V8M9BWPMiDC38UzXPSAgpfcQEW7Kdkqj8M6PC/rrZG4Zf2QSfk81Fp6
         fxMCXJinjOZ9VhB6DPRvbh9T43QCi+Vt3hhr78BVn0ydA4Bd9hf6UaYi2dHGRxsIk5o4
         +lFA==
X-Gm-Message-State: APuU4Z8lcIOb+Qx2bQbYL178cqeICMLvFhL2Z+tOpxR4QYQzzE8Ue025
	D0qewd9pqXuDq0HAo6dCqU7JlIPMxURbSZkNZJKix2PCmA3h9T2C1gpP8Bbzg6Ho7r7ubyLVhRY
	NCkoRrN+SbnhR3klXTHH7LFf18sC5D+m/SeiEy+6CeEaeaG5lv7l1497+oGmqeMMvVNPj
X-Gm-Gg: AZFdTZf+PmXF1Bfo8K0Juo9kTr0HAPUYyq0dq1K6wPvOmFymiKmcxrapL3SYFQsdMrk
	4pvZ942afTraseELyO/ctfO/w16E3iroFlZDhtF4OLDk7y4V0spYF5Msen3YSCeLqE5Qh2KUCKz
	g5CA5M5f8Y6PYrEvTCrnWFvDAIc7NwzI6VnY9G5/SK/C9/35cmsp+0B7CwDIOcTiLVDNTG17Pyq
	jKv554kicqy0ra0pXrHs85lODkEckY31NgAcZmiwUmBegwM3J57sR1YsblUD00LzWaV1HQVK/zR
	OHkgmZkexO7xISJtGvSjKrPlQ61gUeyndO7ep4UKOJduTEO7LtN8Sz0x9mNyud3MORxPUYI7AvZ
	f60JFaXaNWVxlTtD3OIRoGefNgAsvitvh6JJcF3YNCSq3ANH6XuNfulg61vi3q1j9664AZnj14y
	Vn419BtmkzUZH+qsZs6IENlVbWXe7P1oK2p3A2LwPY9sRTTl26x2gOamVcjhDpGA==
X-Received: by 2002:a05:622a:e155:20b0:535:70b4:3f83 with SMTP id d75a77b69052e-55ea9e1a39fmr34057381cf.73.1797126753912;
        Sat, 12 Dec 2026 17:52:33 -0800 (PST)
X-Received: by 2002:a05:622a:e155:20b0:535:70b4:3f83 with SMTP id d75a77b69052e-55ea9e1a39fmr34057201cf.73.1797126753438;
        Sat, 12 Dec 2026 17:52:33 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afd0e58sm400085e87.51.2026.12.12.17.52.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:52:31 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 03:51:38 +0200
Subject: [PATCH 2/2] pinctrl: qcom: Warn if requesting an IRQ remuxes the
 pin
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
Message-Id: <20261213-rb2-bt-fix-v1-2-2921cff85262@oss.qualcomm.com>
References: <20261213-rb2-bt-fix-v1-0-2921cff85262@oss.qualcomm.com>
In-Reply-To: <20261213-rb2-bt-fix-v1-0-2921cff85262@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2166;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=jImz7f4DxAYvCuH8RhVdk7S24swTIBF6FbQhyNM1OFw=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrHfpWBdCnsfE7S7lzTS9Og+KWEwvQUAcip+O4y
 C/krugxiy2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCax36VgAKCRCLPIo+Aiko
 1YzYB/9rDbcjCGZfdVt6FqlMMnQn+0gVhQrVprOFasOoGyFekjDkGl1gxbkV1dWEnFVRxiq7Ms6
 U1EK1iQeImuxxOiShzqrIdIHdmWUKvnlTmNcoBxPtvRVLzZ9z6Qa4KTPTy9gcGhWuy9LiG0G4NE
 5dsHXdxCtqJisp8MhqsdSiGybGKImIqQN+Ez1k85BVZKj3CVEpmK+oWbLzCWXNhByVAyKRt9A6d
 zVZQGdr2gdzBw+yNxEote2javch2LMbUg4ENN2G2H8H3dz9n4moULsnDvZd6kAavONYwdVP4O2z
 EIjsJyLqlXDiM4DD5lghE0iv5c9MFmQpAlRt3uXk+VWJgkp9
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX8Xtj2T2bRpmH
 86DiA30lDFzjI4rNKD6jpV7nG9nJGJYSdYmXmMAkm6gqIE6aQPiT66WI3pg/oAyqLKLd2lhZzk7
 KPaHKyGQ5RWgJZyGFD28h6Wk3NKs6UL3miIaa6xwYndkvU7vsw+hzGPAqZxRF0YRAMc/0neWPB+
 Vk0SjsNr7vqqV9u66+YQj3mLfPtVy3cXGHJEUqbXg7PlO9BBJDjR3C9/fVF44motIhH8BsQTgN0
 Ozhzjs3S06pKleuVM7CokrNjdFseNJJH2Wz5aV0scl3fQSXvWeOpaY4C7mC3YtMh6J1xA7k/2r1
 vUnUJjTqBS9NYfHS9ut8o6mc2xAO+gzzWxR0E57/ph8TD78rgpadKnqYaS1T7u3UnG7YUsKtpj4
 ob3BDhDqEIK4+YfLwCw9GYm3IQoZc5yhSK5c6jKKyXNs/Wjkxev2x7+itO3nAz03tNaeFQwyNuQ
 IeafN27NYlw2TNEjygw==
X-Proofpoint-ORIG-GUID: D33dUTqvvxKU4B_-BHOs3OaHpiIb71D0
X-Proofpoint-GUID: D33dUTqvvxKU4B_-BHOs3OaHpiIb71D0
X-Authority-Analysis: v=2.4 cv=FYCiV5+6 c=1 sm=1 tr=0 ts=6b1dfa62 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=pQDFJbUlvU5G4JvW8dAA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX0+94HaJHpZaD
 PFgC+fvPb/gAwmZL0OWhrm8QoZ2GCvEV42YeXzKyDkqBTggQeJZCmx/2t9nYCg1iVPiS5FfLBwC
 +MuijE8eHos1jIStYtssI7VEt8LbCec=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130007

Requesting a GPIO IRQ muxes the pin to GPIO, even if pinctrl has assigned
it to another function. The pinctrl core isn't aware of that, so the owner
of the pin silently loses it and can't get it back by selecting the same
state again. This broke Bluetooth on the Qualcomm RB2 platform twice, as
the wakeup IRQ was stealing the UART RX pin.

Warn if this happens, so that the remaining users get fixed. Once that is
done, such requests can be rejected.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pinctrl/qcom/pinctrl-msm.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/pinctrl/qcom/pinctrl-msm.c b/drivers/pinctrl/qcom/pinctrl-msm.c
index 7230780ee8d2..1cae855b8525 100644
--- a/drivers/pinctrl/qcom/pinctrl-msm.c
+++ b/drivers/pinctrl/qcom/pinctrl-msm.c
@@ -21,6 +21,7 @@
 #include <linux/spinlock.h>
 #include <linux/string_choices.h>
 
+#include <linux/pinctrl/consumer.h>
 #include <linux/pinctrl/machine.h>
 #include <linux/pinctrl/pinconf-generic.h>
 #include <linux/pinctrl/pinconf.h>
@@ -1230,6 +1231,21 @@ static int msm_gpio_irq_set_wake(struct irq_data *d, unsigned int on)
 	return irq_set_irq_wake(pctrl->irq, on);
 }
 
+static bool msm_gpio_irq_steals_pin(struct msm_pinctrl *pctrl, unsigned int offset)
+{
+	const struct msm_pingroup *g = &pctrl->soc->groups[offset];
+	u32 mask;
+
+	if (!g->nfuncs)
+		return false;
+
+	mask = GENMASK(g->mux_bit + order_base_2(g->nfuncs) - 1, g->mux_bit);
+	if ((msm_readl_ctl(pctrl, g) & mask) >> g->mux_bit == pctrl->soc->gpio_func)
+		return false;
+
+	return !pinctrl_gpio_can_use_line(&pctrl->chip, offset);
+}
+
 static int msm_gpio_irq_reqres(struct irq_data *d)
 {
 	struct gpio_chip *gc = irq_data_get_irq_chip_data(d);
@@ -1241,6 +1257,9 @@ static int msm_gpio_irq_reqres(struct irq_data *d)
 	if (!try_module_get(gc->owner))
 		return -ENODEV;
 
+	if (msm_gpio_irq_steals_pin(pctrl, d->hwirq))
+		dev_WARN(pctrl->dev, "IRQ request remuxes gpio%lu to GPIO\n", d->hwirq);
+
 	ret = msm_pinmux_request_gpio(pctrl->pctrl, NULL, d->hwirq);
 	if (ret)
 		goto out;

-- 
2.47.3

