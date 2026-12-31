Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704350;
	b=uUQVscQyaNq3zIXluK2MCTqEM4MvWNb0z5AlCtrXH+edlWF/s1DGBLRSFtk9LMQaE3Iq
	 TYsgyhSplBCx2CUZH/lIDDMC/22IPWo9m/dAOaAx2C5fQmLkmr98zfTWRQMsKnCGnIqHn
	 vYgCHv9CDpBpzXwxyyJ3BZzBGda50kkgar8RSN/A/B98vtNTWtpiRdDF4uqJyAkUCS0vt
	 y6GFG3kAfLc2NmpZffpcF2I89IHXSNP8YysyX11QIQu6ulH6pZLKRNzwxeuLdym7nPvb+
	 y97tparpb7xAybhkWUrkPHPp8Dr7nP9537avSUaCIEktprA6GSitx+gT+PiYxbOdNRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704350;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=thAKtyLJ1xt1cn3EYJQEgEGx0Mj3/yhi3v6hZrT+a9I=;
	b=v3JLdcEP5++oH6SIP0PKnYsuwAdneNwp3MRx7XqX7UUXxxmDdydZkRxmUdVxf2V71Da1
	 GyEka8orQjyvSe6CK4M2VV81DHDiKaA4OfQe2oh2ZmWhyCv1qrvARtVsradZbg2P422YQ
	 /w5e5I/6YZuNoM6adFuzS/jFAgBkZ2WICOdUARfVcCWVx/dmq+Yr9X0lyqJycLK/Py+p5
	 k2lJlHZqr0/dE8u96W2lvwHS6sGEP6Mzn6KerAiO0p8N44kJPuH60VsFXD1/97+qZ4a1a
	 pkeq7aUQi4AxRjI3n78FEdTsUeLYWx/0gDndJqlOemyaNrgeHG0Q6xj6FxCnRKeEQCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RKLaIxXs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QesAIQKT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0D1C606A685
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 08:05:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0D1C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RKLaIxXs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QesAIQKT
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV5trQD2264213
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 08:05:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=thAKtyLJ1xt
	1cn3EYJQEgEGx0Mj3/yhi3v6hZrT+a9I=; b=RKLaIxXsDP0/Zr0YYzwCqIAAvv8
	fBfdTWHW/zIhYjvbYlo6TVsBAvsGPRrX4E6CB7zi5bMMuRGmu751KpaChokUIwPJ
	XjCRJxH8Dr8nBU0lgx9fp4xIKDIj/zNcjDXFfMvfwBZ9XN+TxbM0RHiTtgKwS0Wc
	wMnkGW/307jk+eoVvVGu3PQPQ7rVh8unwgh9d7968KNV6pIKpX7N5AhQ2wiufc6f
	lXndOeTeF1VjpBe2eCHycUAaAVGqoM/nYY2LGIeamIUOGcWVqzbbt1iKuKbGhR6a
	BOUyDM9ZPWdTGBQGJvuSu3KTmXvuRLzf1YtWA5v+vnbnEBfPDV4AmlOVNCw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m6t8sy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 08:05:49 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bc7656575bso4328185a91.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 00:05:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798704349; x=1799309149; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=thAKtyLJ1xt1cn3EYJQEgEGx0Mj3/yhi3v6hZrT+a9I=;
        b=QesAIQKTsS7YGNZADooaurAmRcCIPvkbDEvPD9bNMBIAAh2rmbWPPdSFRtZKZB2nSz
         xm3T6kihLsWUHm29Q6dAAyF98wT1xRENQXUtkJYKCogtswg0ix3729b+PAYIfTRpik04
         eVDouSGHtUaKa99P1c90wlo7FJwjqZhXOKHzAaTwwlKXiXq6EewgIltGQ6RyHXweawrS
         FFf2Zsj5TssWdV3t5C5UEznGeIErMHwPleylDGeO6aPru2iCO1FIE8/sd52uwsn+aCRe
         sS6FCcL/cY8pl5S1M9zrSELtpGAqu+O7VZ+NhrkVuEj6/0HAd9KdjsN6ud3ASQelwrcu
         BtxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704349; x=1799309149;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=thAKtyLJ1xt1cn3EYJQEgEGx0Mj3/yhi3v6hZrT+a9I=;
        b=qfCujmf7xgUiGyetUhrNmHchq8pFUy/COmtbsQ0nP/xoBQwSOS/+surOKTyzRiwwER
         dMRObc5dcdm0eDJbgqowxu/70zLb79GvkwyNZpqDJuvGtNUgwcDvHNWo+YK4i4e5Ln/O
         3aVifYqlArFbeiF1xIodlQ8bZD/WM+KasgWD1jhMy5SoXM26z7rLmry/MBpvho83QEWc
         nYKwjSHT8C7OGeEBnkRV7Gg2mPJs6ablUKgVB3y1y0NqRDQlxO6jek6OHG1/0Q5xC2C7
         wUJHAF4fp+TA1W6NNzONxb8ZyfVMRM3rftb65LLVASuNmOnIxrgP562pPa9EjAVZlFVt
         62JA==
X-Forwarded-Encrypted: i=1; AL+hErG+4QvEYyItzQ+vv/SZJx3uyQDtazryqi4oDUYowwrNCZJbAko5KkXX9i/g10uRmnU/oh1HnfREK3Qt4fAR@vger.kernel.org
X-Gm-Message-State: AB4q+uGjTV643Rb8UWgXdaFlQXXEewNnPBJIz/JkPXpA10uvcnw0cCG8
	6RTlJaybKrvvUWqW/AB8TLf9WkOqaYVtIBylaneNiBId7vp/fch2jyI8+RKNh9OXqu0/jbaKSq1
	XIN6VHtWtQLE6i63qHAbnkKSdpI+jdUq61hhr8P7UyDCEIVmFWRpXuJI7XiCdGPihC64/
X-Gm-Gg: AZFdTZdBbhdQS+s/Tdd9sZv8/nXrgVvSz7ZMLUWrHVR5ufTYc4+C6Ryyit1cg96mFRo
	OLzOX13+q1OlYwHuRp5PwTuEwgfP3gK7IeZKrguEAizYVaYoUnSd8U/9EzB5Hb9m3q26HGV5Dj1
	mdOl1EKLYQrvQaT2Uk4dXjB4qrMhf56HXC3WRlGpzS2QIdlmvde9/Ns5c4FgDgIyqHq/lomGZiL
	iG9NCJX9BMchVuduq7FbrwFNaSpy2mvdOQWnrCLvnAVf5duC/QssMXKh6ucDZV3y7aRG33EqRlw
	IRnHLWgmnjtuc0oKs8AvfzLCEpxEFu2WC3W8ZlgF8xJxW7GhEZFReLHFIk/WBTC6ZczH3aXUSeq
	q6lVU8xi9MhSQj1BRy63xv+cr6c6y4gnOuck4XaxbAGwmbd26voaj7+nW4SYsVA82rVWQ1zk3+L
	epNp7FzGnFy2WJp8zEfyc=
X-Received: by 2002:a17:90b:5550:b0:3bc:20b:323b with SMTP id 98e67ed59e1d1-3bc020b3384mr18324301a91.23.1798704348226;
        Thu, 31 Dec 2026 00:05:48 -0800 (PST)
X-Received: by 2002:a17:90b:5550:b0:3bc:20b:323b with SMTP id 98e67ed59e1d1-3bc020b3384mr18324277a91.23.1798704347679;
        Thu, 31 Dec 2026 00:05:47 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm26437748b3a.4.2026.12.31.00.05.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:05:47 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v3 3/3] pinctrl: qcom: lpass-lpi: Restore pin configuration after LPASS power collapse
Date: Thu, 31 Dec 2026 16:05:20 +0800
Message-ID: <20261231080520.2256719-4-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231080520.2256719-1-shengchao.guo@oss.qualcomm.com>
References: <20261231080520.2256719-1-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 5Bc94mqUzgzB1ihbNITGOfRVSsx6DHlm
X-Authority-Analysis: v=2.4 cv=G/uJgNk5 c=1 sm=1 tr=0 ts=6b360cdd cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=p_4j4v65j4RaC9jSUEAA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzMiBTYWx0ZWRfX/kLSQlLgpZcD
 YjethBeWh4dlEHOppoF0DM3vP/cZ7CqrJrzsq6H+cb1B9eRoN9nxuu8mmEkgo3YemLNI1Lbo2/c
 rsMseHfxqaJwamzNdhZ1Pyg0MIMw8o4=
X-Proofpoint-GUID: 5Bc94mqUzgzB1ihbNITGOfRVSsx6DHlm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzMiBTYWx0ZWRfX+1N2E7sBoUnr
 4CPJCMzVBZM1EAraEEorcjmX5gZPresPRpCVUYIF1V8bLhbdcGpau/z8TQPZv7/DNtTojpRXzx3
 etvR3NMG2mes52wZ8RaXoTWD0cD6Tc33WOCSVXbFrisYgM/KzARZvobdm0iW47SzRXFYObmaoMQ
 FnuvEZIVJHRc1aDDgzQaGKDh0hZvH2yIpJP/etTM1eXpeqidR8mpqhffgyS4AV+eQ708RoR936f
 55oNwIZeGG0V65W7dhk1Dd8BbXkK2WyW4yZuNcb6Toxtn3BQIVSHipxtYP32GBkSmZlhkAqvZ2Q
 UTmHSXqoIWHG/C8cyyRQOW5KV0eYGKwhlc6F/l4i+MDiKPYpYgn466p2r9cJpKZW8KstfTADjMe
 rxF8j7kcfooeH8CKVos3QBWOs9+nGPSqhqXdXEY0Du5c9qdeJKCDyZJphYb76PjIG2/1L70odFe
 hS7yfy1BbwOhX2VIiFg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_02,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 adultscore=0 impostorscore=0 malwarescore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310032

The LPASS LPI pin controller loses its register contents when the LPASS
is power collapsed, which happens whenever the audio DSP is stopped or
restarted, leaving the pins in their reset state. On the Lenovo Yoga
Slim 7x, this disconnects the speaker SoundWire buses and holds the
WSA884x amplifiers in reset, so the speakers stay silent after an ADSP
restart.

Keep a copy of the programmed pin configuration, value and slew rate
registers, base register updates on it, and write it back when the
registers no longer match it. For the slew rate registers, which are
shared between pins, only keep the fields set through this driver.

Check the registers on runtime resume, which the consumers trigger
through their device links before they resume themselves, and, for a
pin controller that stays active across the restart, from the LPASS SSR
notification once the DSP is back. The pin registers stay accessible
while the DSP is down.

As the runtime PM callbacks now take the lock, initialize it with
devm_mutex_init() before enabling runtime PM, and take it in runtime
suspend as well, so that system sleep can't turn the clocks off under
the SSR notifier. Depend on QCOM_RPROC_COMMON when it is enabled, for
the notifier.

Tested on the Lenovo Yoga Slim 7x by stopping and starting the ADSP
during playback and while audio was idle.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/pinctrl/qcom/Kconfig             |   1 +
 drivers/pinctrl/qcom/pinctrl-lpass-lpi.c | 295 ++++++++++++++++++++---
 2 files changed, 266 insertions(+), 30 deletions(-)

diff --git a/drivers/pinctrl/qcom/Kconfig b/drivers/pinctrl/qcom/Kconfig
index 707067b9251f..c2661b7f0514 100644
--- a/drivers/pinctrl/qcom/Kconfig
+++ b/drivers/pinctrl/qcom/Kconfig
@@ -57,6 +57,7 @@ config PINCTRL_LPASS_LPI
 	select GENERIC_PINCTRL_GROUPS
 	depends on PM_CLK
 	depends on GPIOLIB
+	depends on QCOM_RPROC_COMMON || !QCOM_RPROC_COMMON
 	help
 	  This is the pinctrl, pinmux, pinconf and gpiolib driver for the
 	  Qualcomm Technologies Inc LPASS (Low Power Audio SubSystem) LPI
diff --git a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
index f4237cc357a5..746fc02e1f19 100644
--- a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
+++ b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
@@ -20,6 +20,7 @@
 #include <linux/pm_clock.h>
 #include <linux/pm_domain.h>
 #include <linux/pm_runtime.h>
+#include <linux/remoteproc/qcom_rproc.h>
 
 #include "../pinctrl-utils.h"
 
@@ -40,6 +41,26 @@ struct lpi_pinctrl {
 	DECLARE_BITMAP(ever_gpio, MAX_NR_GPIO);
 	/* Pins in gpio-reserved-ranges, possibly protected by the firmware */
 	DECLARE_BITMAP(reserved, MAX_NR_GPIO);
+	/*
+	 * Values programmed into the pin and slew registers. The LPASS loses
+	 * its register contents when it is power collapsed, e.g. across an
+	 * ADSP restart, so these, and not the registers, are what updates are
+	 * based on. Protected by the lock.
+	 */
+	u32 cfg_shadow[MAX_NR_GPIO];
+	u32 value_shadow[MAX_NR_GPIO];
+	DECLARE_BITMAP(cfg_valid, MAX_NR_GPIO);
+	DECLARE_BITMAP(value_valid, MAX_NR_GPIO);
+	/* The slew registers are shared, only restore the fields set here */
+	u32 slew_shadow;
+	u32 spare_1_shadow;
+	u32 slew_mask;
+	u32 spare_1_mask;
+	/* The clocks are on, so the registers can be accessed, under the lock */
+	bool clocks_on;
+	/* Restores the pins after an audio DSP restart */
+	struct notifier_block ssr_nb;
+	void *ssr_cookie;
 	/* A pin was configured, see lpi_pinctrl_hold() */
 	bool pins_in_use;
 	const struct lpi_pinctrl_variant_data *data;
@@ -69,6 +90,30 @@ static void lpi_gpio_write_reg(struct lpi_pinctrl *state,
 			       unsigned int val)
 {
 	iowrite32(val, lpi_gpio_reg(state, pin, addr));
+
+	if (addr == LPI_GPIO_CFG_REG) {
+		state->cfg_shadow[pin] = val;
+		__set_bit(pin, state->cfg_valid);
+	} else if (addr == LPI_GPIO_VALUE_REG) {
+		state->value_shadow[pin] = val;
+		__set_bit(pin, state->value_valid);
+	}
+}
+
+/*
+ * The configuration to update for a pin: what was programmed, as the register
+ * may have been reset since. Called with the lock held.
+ */
+static u32 lpi_gpio_get_cfg(struct lpi_pinctrl *state, unsigned int pin)
+{
+	u32 val;
+
+	if (test_bit(pin, state->cfg_valid))
+		return state->cfg_shadow[pin];
+
+	lpi_gpio_read_reg(state, pin, LPI_GPIO_CFG_REG, &val);
+
+	return val;
 }
 
 static int lpi_gpio_read(struct lpi_pinctrl *state, unsigned int pin,
@@ -172,7 +217,7 @@ static int lpi_gpio_set_mux(struct pinctrl_dev *pctldev, unsigned int function,
 {
 	struct lpi_pinctrl *pctrl = pinctrl_dev_get_drvdata(pctldev);
 	const struct lpi_pingroup *g = &pctrl->data->groups[group];
-	u32 io_val, val;
+	u32 io_val, out_val, val;
 	int i, pin = g->pin, ret;
 
 	for (i = 0; i < g->nfuncs; i++) {
@@ -188,7 +233,7 @@ static int lpi_gpio_set_mux(struct pinctrl_dev *pctldev, unsigned int function,
 		return ret;
 
 	guard(mutex)(&pctrl->lock);
-	lpi_gpio_read_reg(pctrl, pin, LPI_GPIO_CFG_REG, &val);
+	val = lpi_gpio_get_cfg(pctrl, pin);
 
 	/*
 	 * If this is the first time muxing to GPIO and the direction is
@@ -200,16 +245,18 @@ static int lpi_gpio_set_mux(struct pinctrl_dev *pctldev, unsigned int function,
 	    !test_and_set_bit(group, pctrl->ever_gpio)) {
 		lpi_gpio_read_reg(pctrl, pin, LPI_GPIO_VALUE_REG, &io_val);
 
-		if (io_val & LPI_GPIO_VALUE_IN_MASK) {
-			if (!(io_val & LPI_GPIO_VALUE_OUT_MASK))
-				lpi_gpio_write_reg(pctrl, pin,
-						   LPI_GPIO_VALUE_REG,
-						   io_val | LPI_GPIO_VALUE_OUT_MASK);
+		if (io_val & LPI_GPIO_VALUE_IN_MASK)
+			out_val = io_val | LPI_GPIO_VALUE_OUT_MASK;
+		else
+			out_val = io_val & ~LPI_GPIO_VALUE_OUT_MASK;
+
+		if (out_val != io_val) {
+			lpi_gpio_write_reg(pctrl, pin, LPI_GPIO_VALUE_REG,
+					   out_val);
 		} else {
-			if (io_val & LPI_GPIO_VALUE_OUT_MASK)
-				lpi_gpio_write_reg(pctrl, pin,
-						   LPI_GPIO_VALUE_REG,
-						   io_val & ~LPI_GPIO_VALUE_OUT_MASK);
+			/* Not written, but needed to restore the pin */
+			pctrl->value_shadow[pin] = out_val;
+			__set_bit(pin, pctrl->value_valid);
 		}
 	}
 
@@ -294,9 +341,9 @@ static int lpi_config_set_slew_rate(struct lpi_pinctrl *pctrl,
 				    const struct lpi_pingroup *g,
 				    unsigned int group, unsigned int slew)
 {
-	unsigned long sval;
 	void __iomem *reg;
 	int slew_offset, ret;
+	u32 sval, field;
 
 	if (slew > LPI_SLEW_RATE_MAX) {
 		dev_err(pctrl->dev, "invalid slew rate %u for pin: %d\n",
@@ -320,12 +367,38 @@ static int lpi_config_set_slew_rate(struct lpi_pinctrl *pctrl,
 	if (ret < 0)
 		return ret;
 
+	field = LPI_SLEW_RATE_MASK << slew_offset;
+
 	mutex_lock(&pctrl->lock);
 
-	sval = ioread32(reg);
-	sval &= ~(LPI_SLEW_RATE_MASK << slew_offset);
-	sval |= slew << slew_offset;
-	iowrite32(sval, reg);
+	if (pctrl->data->flags & LPI_FLAG_SLEW_RATE_SAME_REG) {
+		if (reg == lpi_gpio_reg(pctrl, group, LPI_GPIO_CFG_REG)) {
+			sval = lpi_gpio_get_cfg(pctrl, group);
+			sval = (sval & ~field) | (slew << slew_offset);
+			iowrite32(sval, reg);
+			pctrl->cfg_shadow[group] = sval;
+			__set_bit(group, pctrl->cfg_valid);
+		} else {
+			sval = ioread32(reg);
+			sval = (sval & ~field) | (slew << slew_offset);
+			iowrite32(sval, reg);
+		}
+	} else {
+		u32 *shadow = g->slew_base_spare_1 ? &pctrl->spare_1_shadow :
+						     &pctrl->slew_shadow;
+		u32 *mask = g->slew_base_spare_1 ? &pctrl->spare_1_mask :
+						   &pctrl->slew_mask;
+
+		/* Keep the fields set here even if the register was reset */
+		sval = ioread32(reg);
+		sval = (sval & ~*mask) | (*shadow & *mask);
+		sval = (sval & ~field) | (slew << slew_offset);
+		iowrite32(sval, reg);
+
+		/* Only this pin's field, the others may not be set here */
+		*shadow = (*shadow & ~field) | (slew << slew_offset);
+		*mask |= field;
+	}
 
 	mutex_unlock(&pctrl->lock);
 
@@ -397,7 +470,7 @@ static int lpi_config_set(struct pinctrl_dev *pctldev, unsigned int group,
 		lpi_gpio_write_reg(pctrl, group, LPI_GPIO_VALUE_REG, val);
 	}
 
-	lpi_gpio_read_reg(pctrl, group, LPI_GPIO_CFG_REG, &val);
+	val = lpi_gpio_get_cfg(pctrl, group);
 
 	u32p_replace_bits(&val, pullup, LPI_GPIO_PULL_MASK);
 	u32p_replace_bits(&val, LPI_GPIO_DS_TO_VAL(strength),
@@ -613,6 +686,9 @@ static int lpi_build_pin_desc_groups(struct lpi_pinctrl *pctrl)
 	return ret;
 }
 
+static int lpi_pinctrl_ssr_notify(struct notifier_block *nb,
+				  unsigned long action, void *data);
+
 int lpi_pinctrl_probe(struct platform_device *pdev)
 {
 	const struct lpi_pinctrl_variant_data *data;
@@ -669,6 +745,14 @@ int lpi_pinctrl_probe(struct platform_device *pdev)
 	if (ret < 0 && ret != -ENODEV)
 		return ret;
 
+	/*
+	 * Taken by the runtime resume callback, so it must stay valid until
+	 * devres has disabled runtime PM.
+	 */
+	ret = devm_mutex_init(dev, &pctrl->lock);
+	if (ret)
+		return ret;
+
 	pm_runtime_set_autosuspend_delay(dev, 100);
 	pm_runtime_use_autosuspend(dev);
 	ret = devm_pm_runtime_enable(dev);
@@ -698,31 +782,31 @@ int lpi_pinctrl_probe(struct platform_device *pdev)
 	pctrl->chip.label = dev_name(dev);
 	pctrl->chip.can_sleep = true;
 
-	mutex_init(&pctrl->lock);
-
 	pctrl->ctrl = devm_pinctrl_register(dev, &pctrl->desc, pctrl);
 	if (IS_ERR(pctrl->ctrl)) {
-		ret = PTR_ERR(pctrl->ctrl);
 		dev_err(dev, "failed to add pin controller\n");
-		goto err_pinctrl;
+		return PTR_ERR(pctrl->ctrl);
 	}
 
 	ret = lpi_build_pin_desc_groups(pctrl);
 	if (ret)
-		goto err_pinctrl;
+		return ret;
 
 	ret = devm_gpiochip_add_data(dev, &pctrl->chip, pctrl);
 	if (ret) {
 		dev_err(pctrl->dev, "can't add gpio chip\n");
-		goto err_pinctrl;
+		return ret;
 	}
 
-	return 0;
-
-err_pinctrl:
-	mutex_destroy(&pctrl->lock);
+	pctrl->ssr_nb.notifier_call = lpi_pinctrl_ssr_notify;
+	pctrl->ssr_cookie = qcom_register_ssr_notifier("lpass", &pctrl->ssr_nb);
+	if (IS_ERR(pctrl->ssr_cookie)) {
+		dev_warn(dev, "failed to register for audio DSP restarts: %ld\n",
+			 PTR_ERR(pctrl->ssr_cookie));
+		pctrl->ssr_cookie = NULL;
+	}
 
-	return ret;
+	return 0;
 }
 EXPORT_SYMBOL_GPL(lpi_pinctrl_probe);
 
@@ -731,16 +815,167 @@ void lpi_pinctrl_remove(struct platform_device *pdev)
 	struct lpi_pinctrl *pctrl = platform_get_drvdata(pdev);
 	int i;
 
-	mutex_destroy(&pctrl->lock);
+	if (pctrl->ssr_cookie)
+		qcom_unregister_ssr_notifier(pctrl->ssr_cookie, &pctrl->ssr_nb);
 
 	for (i = 0; i < pctrl->data->npins; i++)
 		pinctrl_generic_remove_group(pctrl->ctrl, i);
 }
 EXPORT_SYMBOL_GPL(lpi_pinctrl_remove);
 
+/* The bits lpi_gpio_set_mux() and lpi_config_set() program */
+#define LPI_GPIO_CFG_MASK	(LPI_GPIO_PULL_MASK | LPI_GPIO_FUNCTION_MASK | \
+				 LPI_GPIO_OUT_STRENGTH_MASK | LPI_GPIO_OE_MASK)
+
+static u32 lpi_gpio_cfg_mask(struct lpi_pinctrl *pctrl, unsigned int pin)
+{
+	const struct lpi_pingroup *g;
+	u32 mask = LPI_GPIO_CFG_MASK;
+
+	/* Some variants keep the slew rate in the configuration register */
+	if (!(pctrl->data->flags & LPI_FLAG_SLEW_RATE_SAME_REG))
+		return mask;
+
+	g = lpi_pin_group(pctrl, pin);
+	if (g && g->slew_offset != LPI_NO_SLEW)
+		mask |= LPI_SLEW_RATE_MASK << g->slew_offset;
+
+	return mask;
+}
+
+static bool lpi_slew_lost(struct lpi_pinctrl *pctrl, unsigned int reg,
+			  u32 shadow, u32 mask)
+{
+	return mask && ((ioread32(pctrl->slew_base + reg) ^ shadow) & mask);
+}
+
+static void lpi_slew_restore(struct lpi_pinctrl *pctrl, unsigned int reg,
+			     u32 shadow, u32 mask)
+{
+	u32 val;
+
+	if (!mask)
+		return;
+
+	val = ioread32(pctrl->slew_base + reg);
+	val = (val & ~mask) | (shadow & mask);
+	iowrite32(val, pctrl->slew_base + reg);
+}
+
+static bool lpi_pinctrl_lost_context(struct lpi_pinctrl *pctrl)
+{
+	unsigned int pin;
+	u32 val;
+
+	for_each_set_bit(pin, pctrl->cfg_valid, pctrl->data->npins) {
+		lpi_gpio_read_reg(pctrl, pin, LPI_GPIO_CFG_REG, &val);
+		if ((val ^ pctrl->cfg_shadow[pin]) & lpi_gpio_cfg_mask(pctrl, pin))
+			return true;
+	}
+
+	return lpi_slew_lost(pctrl, LPI_SLEW_RATE_CTL_REG, pctrl->slew_shadow,
+			     pctrl->slew_mask) ||
+	       lpi_slew_lost(pctrl, LPI_SPARE_1_REG, pctrl->spare_1_shadow,
+			     pctrl->spare_1_mask);
+}
+
+static void lpi_pinctrl_restore(struct lpi_pinctrl *pctrl)
+{
+	unsigned int pin;
+
+	/* As in lpi_config_set(), set the output value before enabling OE */
+	for_each_set_bit(pin, pctrl->value_valid, pctrl->data->npins)
+		iowrite32(pctrl->value_shadow[pin],
+			  lpi_gpio_reg(pctrl, pin, LPI_GPIO_VALUE_REG));
+
+	for_each_set_bit(pin, pctrl->cfg_valid, pctrl->data->npins)
+		iowrite32(pctrl->cfg_shadow[pin],
+			  lpi_gpio_reg(pctrl, pin, LPI_GPIO_CFG_REG));
+
+	lpi_slew_restore(pctrl, LPI_SLEW_RATE_CTL_REG, pctrl->slew_shadow,
+			 pctrl->slew_mask);
+	lpi_slew_restore(pctrl, LPI_SPARE_1_REG, pctrl->spare_1_shadow,
+			 pctrl->spare_1_mask);
+}
+
+/* Called with the lock held and the clocks on */
+static void lpi_pinctrl_check_restore(struct lpi_pinctrl *pctrl,
+				      const char *when)
+{
+	if (lpi_pinctrl_lost_context(pctrl)) {
+		dev_info(pctrl->dev, "lost pin configuration %s, restoring\n",
+			 when);
+		lpi_pinctrl_restore(pctrl);
+	}
+}
+
+static int lpi_pinctrl_runtime_suspend(struct device *dev)
+{
+	struct lpi_pinctrl *pctrl = dev_get_drvdata(dev);
+	int ret;
+
+	/* Not while lpi_pinctrl_ssr_notify() accesses the registers */
+	guard(mutex)(&pctrl->lock);
+
+	ret = pm_clk_suspend(dev);
+	if (!ret)
+		pctrl->clocks_on = false;
+
+	return ret;
+}
+
+static int lpi_pinctrl_runtime_resume(struct device *dev)
+{
+	struct lpi_pinctrl *pctrl = dev_get_drvdata(dev);
+	int ret;
+
+	ret = pm_clk_resume(dev);
+	if (ret)
+		return ret;
+
+	guard(mutex)(&pctrl->lock);
+
+	pctrl->clocks_on = true;
+	lpi_pinctrl_check_restore(pctrl, "while suspended");
+
+	return 0;
+}
+
+/*
+ * The LPASS is power collapsed while the audio DSP is down, also when the pin
+ * controller stays runtime active and isn't resumed to restore its pins.
+ * Restore them right away once the DSP is back, before the other listeners
+ * and the consumers run. A pin controller that can't be resumed yet, as its
+ * clock votes aren't restored, restores its pins when it next resumes.
+ */
+static int lpi_pinctrl_ssr_notify(struct notifier_block *nb,
+				  unsigned long action, void *data)
+{
+	struct lpi_pinctrl *pctrl = container_of(nb, struct lpi_pinctrl, ssr_nb);
+	struct device *dev = pctrl->dev;
+
+	if (action != QCOM_SSR_AFTER_POWERUP)
+		return NOTIFY_OK;
+
+	if (pm_runtime_resume_and_get(dev) < 0)
+		return NOTIFY_OK;
+
+	scoped_guard(mutex, &pctrl->lock) {
+		/* System sleep may have forced the clocks off meanwhile */
+		if (pctrl->clocks_on)
+			lpi_pinctrl_check_restore(pctrl, "across audio DSP restart");
+	}
+
+	pm_runtime_mark_last_busy(dev);
+	pm_runtime_put_autosuspend(dev);
+
+	return NOTIFY_OK;
+}
+
 EXPORT_GPL_DEV_PM_OPS(lpi_pinctrl_pm_ops) = {
 	SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend, pm_runtime_force_resume)
-	RUNTIME_PM_OPS(pm_clk_suspend, pm_clk_resume, NULL)
+	RUNTIME_PM_OPS(lpi_pinctrl_runtime_suspend, lpi_pinctrl_runtime_resume,
+		       NULL)
 };
 
 MODULE_DESCRIPTION("QTI LPI GPIO pin control driver");
-- 
2.47.3

