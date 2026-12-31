Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798688576;
	b=XWfupUcX6JGtcaA1VZ4+5fNOonJq2KHYqY8aejSzwp3JXU6UFr1kQpxjEP1/6/SEjLZt
	 mM8QxwCWsXlQ5CuTlIcIWQzlSikihiyS2QwK4VcU2z397neGkmYos2fGb1Za3iqURxLKs
	 r9drUrqkzHwg6kn1hbkz2LLzgeeDbvGocR4IcSQIF3Yu1e1MxJFIM6jF2EiBeiXM6v1Hd
	 J65rV4OtqqMJssCcn80eyzh/HMz92GQReHbQR9VIw7Zoex+RFJ3+Y0jh7XEByEoby1OV7
	 cx2jwCoyiFxu2q4yOKMojMbmfpcWPGGdP7iDr2+LlB2Jk/1+EihgqyxaZZIF8keigRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798688576;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CknAT8Di0Ttx3MF1Iyk2lgsjjroB+lHnqpW37wxy5/4=;
	b=kObHtDzcLtlAPfobUmB5vRcY5zzacd5JwKXUlvKfw29MJ3liFhqPZPp/f/AjIpYx9pwF
	 maAnsO4eXD83avdrHOkrLv2kIqPMSKpSKJlrFLUWjZcsDO1bMXACVaGGNiGTJwDnhOZor
	 +hoMnyo2mE3z+W/l0KAZ3guk16/thhxmQDHYUJzWOwaHNpmuBkicK341r224M+LDxW7ER
	 Cc17ZIcZFVt8fI8xeAwU0OmxHHNyaRQiH6q7WI99fZRYsrrZjuOXLbpGt/qkZ7TZ8FxPA
	 4L0PoYGKIhFAcJjbHnJhE45rO1CFAM+/Ng8I/by8CcYVP2jpZdAhtXNvlBmsA9kumZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bhNBrPza;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sc23CU8P;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB338606A687
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 03:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB338606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bhNBrPza;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sc23CU8P
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV26fSW4012970
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 03:42:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=CknAT8Di0Ttx3MF1Iyk2lgsjjroB+lHnqpW
	37wxy5/4=; b=bhNBrPza6vPgnp/sr1R80kL5a0cWYRnf5Q+LHBoatg+Lh60p0lR
	lSbQ6SqvVjvtoHmUP3fN28oCZb6vrXyAmtQJ4LiSyOIwFkUkAI9BIGyXzCmDNGDE
	rhRwmGzQZqEGpF+E4QSrTWzLNOvBnUEgWrYP+2BJHe0UMSiWo1uJlZdd2Y1XxSIi
	HDr5SLzAu4PDjUEW+b5xuaAVQhPgDBvzitRXdaKqq/Xbu7hw08HOhK36EfcGb0Rr
	FNOeoPArJr2Lu2AFee81HYcEWxqWjqrQyl6GqeA6jFrfLWknx7xpwWdj+E4Wvr3Z
	MK8vgDBUGeNppfL4bhZzPii2CT0QYPhjsFA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvsa43m1d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 03:42:54 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bb6edcff86so10434349a91.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 19:42:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798688574; x=1799293374; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CknAT8Di0Ttx3MF1Iyk2lgsjjroB+lHnqpW37wxy5/4=;
        b=Sc23CU8Pz8kptvuUN47njzQVBZIEZ8KxBh1n2I+WUmLkcyK0XVzjTogzFpdhR2OiTX
         Kvx0iHARS2seYFQfxlJL7iDwCAzICglHy1JIve8esb0267Q14FEU8BfE69cDuvbGYii9
         3FQXWGb7gAPgrx2NN0q2bR1kTmJXqKF9RDGpA/xojclKzFN33K/4+/5XdKKiZHqsvI0T
         bdiKxMW371+A5Dy5/JxdZDxx3ce89iF6D3FVLYYSU0vTaGuAzXQQd0qs2CDYJKoiys+U
         L3AnyuIEGSkRDUXr4+/8EhaJoUHMUit4zGXeCRGllN4SOML4M7J+a80ckM3VfAvmKiM7
         PMUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798688574; x=1799293374;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CknAT8Di0Ttx3MF1Iyk2lgsjjroB+lHnqpW37wxy5/4=;
        b=1mzof99FyrW+Yo4QiZHSdnywMZd3FfOToybodE46JLfYNNYTzR1G/FcoLu0BUj0cDT
         kQYbxPjixXB0UR0GlEepczfxxC9KIUzCLioORLItaFjzc8nXmQduF68qH4FL2TC95M2i
         5LPvwFAdj7yGuWNsSSow64YQ1TPFfYxN39Zzu8tB8GFGqLuNcN5VaggcC4zEGZmC88P3
         FUcGm8n+0IFnWP9b87vn+WDn+iQoXcEZEbdpzmbq3ZKsgX0h/k4ycYrfqyjhQkQDLjff
         VwhW13Mgh08PE5DdUKBWGa8AKGXe0t7M1OSAUGr7iwAQFoPGksKNaF4XCXFN73yU4b0+
         9brA==
X-Forwarded-Encrypted: i=1; AL+hErHRHkkLAn6PiWgPOCLsg4Zx3JnYv8+F0MHcRJdq8CooX3fRKg6rLYFO04TbiaU+qzLO3LF5vEV9E35OIQjI@vger.kernel.org
X-Gm-Message-State: AB4q+uH/gtotkrIPnQ4bK/XCK6Wed2um5NaBZcoZYFRU00ZKG9UrdhQG
	XrVqJnGKT9Yu5giWPGxQ+aRnc0qhfBaZan3PqCkMTtSuoMh8Lo0eO4mxg48q02C/rJpnJhl+CZZ
	V5SbIRh8fJo8GSUqT8Vr+Af69SH+pJxOnnsobqBxqsmRZWZ4EsjUe4Uz/285ejYPA1q+nGBa/46
	nZ
X-Gm-Gg: AZFdTZemSjjxt+ls9hryQOEe7CjnNcbKwQyFIzVGtDXU2K0o8KkAqAI7KvsubFl8dRH
	cDfJtHhPSjL+myMN23rlZWKJzydcXZLj5WO/S2K7FhQEapdCxmU/uWhmWqCBuUoEQe5jRwm66A3
	WDRkMYA5DButz3G+RXkrTeOejbYsXaqdaMwAd5QyafKJrpBZtgGIbBekEfyc6QEpSerk4Fvl/Ns
	ewvV7hmmSPJ6Wv2SJTz+PnrjFA4fc38H6O7EbHTUP21jMSa0zJ/2iTLyxB+1t3/TkSw4LcUzqJx
	uUHKVxe3VOloABmx2NIKAlYNvGgTisVCTOHH9ssdk16cihuV/OfHDiO2knUjhL5KJ6bVnOMYE6k
	qPqYKJzNRJeGitTsnbsMYwRCjZFnOwTuBgp2WzCMJ7rghbiJTr24KocUHUYT8+Q6fCzHbA85vvR
	dwvlvbsurqw2699+xm
X-Received: by 2002:a17:90b:1c8b:b0:3bb:b6bb:5c9b with SMTP id 98e67ed59e1d1-3bbbaebaee0mr22467592a91.2.1798688573581;
        Wed, 30 Dec 2026 19:42:53 -0800 (PST)
X-Received: by 2002:a17:90b:1c8b:b0:3bb:b6bb:5c9b with SMTP id 98e67ed59e1d1-3bbbaebaee0mr22467568a91.2.1798688573009;
        Wed, 30 Dec 2026 19:42:53 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm12606859a91.7.2026.12.30.19.42.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:42:52 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>, stable@vger.kernel.org
Subject: [PATCH v2] pinctrl: qcom: lpass-lpi: Keep the LPASS votes while pins are in use
Date: Thu, 31 Dec 2026 11:42:40 +0800
Message-ID: <20261231034240.2253853-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxNCBTYWx0ZWRfX1ldJPY2B0zfM
 Q4YXN8xCFwyD/+UMKUI23SHCBOOpo3NurcsjBYBjOIDA01s5onLew6YFmnQ6MIC19Qp/ejQ/4mr
 oMTh/oxG1aX3MW/1sXbl0W6gOEzqaUyTkaq8mDC+biqdgIsEF364A8F+/PXQ3Ocdyr2nCCzOTMI
 j8LQfWImgtPm2AVapjo/hVr9apVG+SX/4Hn5mmaw9CZW0TdfiZZGQGn4ga/oVWdCsmSxy2UIV6R
 LyO+pDUOj0CQO4nM6w8Br3MwqwRSR7lJg+oenzEJZ1unmON2NfBn2ASdx29tTMdZ4sBW0pBDxpj
 /muB7ep6yNeQ4VMwYJCCG0/zBRu9vXtHOTCYMJmiFzB6ntnrrtj43EqY7BLgjnRrAQCOvEMoZwE
 UFY4WoTZWM0m0asyaWPmzbAFT+f9hOWR1zT64WFYMndAMnuNQPPk8Nqh/OtyMbkLymO1tKz4Zcr
 h9HUxfsB8wJSciOlBzg==
X-Proofpoint-ORIG-GUID: l1OhdUdB64uN8DgcZNr9PL2njd5oiyCJ
X-Authority-Analysis: v=2.4 cv=GN2dgeNK c=1 sm=1 tr=0 ts=6b35cf3e cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=zreCsX0ivM1qgspWaB0A:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxNCBTYWx0ZWRfX5BetJZCcdRIV
 QQ4JfM6giyk2lKSXcwyQMHw5+FfCj5u+rkN3mlqoyMjQWIaIw9cKwZ9FueNuQTf2JfKm0NjVZvI
 HIwV6c5MqpjjVCijNnx4y+WpX50YQUo=
X-Proofpoint-GUID: l1OhdUdB64uN8DgcZNr9PL2njd5oiyCJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 clxscore=1015 spamscore=0 phishscore=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310014

Since commit b719ede389d8 ("pinctrl: qcom: lpass-lpi: Switch to PM clock
framework for runtime PM"), the pin controller drops its LPASS clock
votes whenever it is runtime idle. Its consumers being idle doesn't mean
that its pins aren't needed: an idle SoundWire controller stops its bus
clock, but expects the peripherals on the bus to keep their state.

On the Lenovo Yoga Slim 7x, the SD_N lines and the SoundWire clock and
data lines of the four WSA884x amplifiers are LPI pins. Once the pin
controller has runtime suspended, the amplifiers are found reset at the
next clock stop exit, with their device numbers lost. Enumerating them
again doesn't always succeed, and when it fails, the speakers stay
silent until the next reboot. Keeping the pin controller runtime active
avoids this.

Hold a runtime PM reference from when a pin is first muxed or configured
until the driver is removed, so that a board using LPI pins keeps the
votes as it did before that commit, while one that doesn't use them
can still drop them. Drop the reference from a devres action that runs
once the pin controller and GPIO chip are unregistered, so that it is
also dropped when probing fails after a GPIO hog was configured.

System sleep still releases the votes, as commit 55d571be69fa
("pinctrl: qcom: lpass-lpi: Force runtime suspend on system sleep")
forces the pin controller to suspend then. Without it, the reference
would keep the votes held in system sleep as well.

Fixes: b719ede389d8 ("pinctrl: qcom: lpass-lpi: Switch to PM clock framework for runtime PM")
Cc: stable@vger.kernel.org # 7.2.x: d4a6257af491: pinctrl: qcom: lpass-lpi: Move dev_pm_ops to the common driver
Cc: stable@vger.kernel.org # 7.2.x: 55d571be69fa: pinctrl: qcom: lpass-lpi: Force runtime suspend on system sleep
Cc: stable@vger.kernel.org # 7.2.x
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
Changes in v2:
- Drop the runtime PM reference from a devres action, so that it is
  dropped on probe failure and can't race with remove() (sashiko)
- List d4a6257af491 and 55d571be69fa as stable prerequisites, and
  explain why system sleep needs them (sashiko)
- Link to v1: https://lore.kernel.org/r/20261217034527.259113-1-shengchao.guo@oss.qualcomm.com

 drivers/pinctrl/qcom/pinctrl-lpass-lpi.c | 37 ++++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
index d855fa3bb3a6..e68c37913616 100644
--- a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
+++ b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
@@ -40,6 +40,8 @@ struct lpi_pinctrl {
 	DECLARE_BITMAP(ever_gpio, MAX_NR_GPIO);
 	/* Pins in gpio-reserved-ranges, possibly protected by the firmware */
 	DECLARE_BITMAP(reserved, MAX_NR_GPIO);
+	/* A pin was configured, see lpi_pinctrl_hold() */
+	bool pins_in_use;
 	const struct lpi_pinctrl_variant_data *data;
 };
 
@@ -121,6 +123,30 @@ static int lpi_gpio_get_function_groups(struct pinctrl_dev *pctldev,
 	return 0;
 }
 
+/*
+ * The pins need the LPASS clock votes even while all the consumers are idle:
+ * an idle SoundWire controller stops its bus clock, but expects the
+ * peripherals on the bus to keep their state. Keep the votes once a pin has
+ * been configured, by holding a runtime PM reference. Called with the
+ * device runtime active.
+ */
+static void lpi_pinctrl_hold(struct lpi_pinctrl *pctrl)
+{
+	if (pctrl->pins_in_use)
+		return;
+
+	pm_runtime_get_noresume(pctrl->dev);
+	pctrl->pins_in_use = true;
+}
+
+static void lpi_pinctrl_release(void *data)
+{
+	struct lpi_pinctrl *pctrl = data;
+
+	if (pctrl->pins_in_use)
+		pm_runtime_put_noidle(pctrl->dev);
+}
+
 static int lpi_gpio_set_mux(struct pinctrl_dev *pctldev, unsigned int function,
 			    unsigned int group)
 {
@@ -169,6 +195,7 @@ static int lpi_gpio_set_mux(struct pinctrl_dev *pctldev, unsigned int function,
 
 	u32p_replace_bits(&val, i, LPI_GPIO_FUNCTION_MASK);
 	lpi_gpio_write_reg(pctrl, pin, LPI_GPIO_CFG_REG, val);
+	lpi_pinctrl_hold(pctrl);
 
 	pm_runtime_put_autosuspend(pctrl->dev);
 
@@ -356,6 +383,7 @@ static int lpi_config_set(struct pinctrl_dev *pctldev, unsigned int group,
 	u32p_replace_bits(&val, output_enabled, LPI_GPIO_OE_MASK);
 
 	lpi_gpio_write_reg(pctrl, group, LPI_GPIO_CFG_REG, val);
+	lpi_pinctrl_hold(pctrl);
 
 	pm_runtime_put_autosuspend(pctrl->dev);
 
@@ -625,6 +653,15 @@ int lpi_pinctrl_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	/*
+	 * Registered before the pin controller and GPIO chip, so that it runs
+	 * once nothing can configure a pin and take the reference anymore,
+	 * also when probing fails after a GPIO hog was configured.
+	 */
+	ret = devm_add_action_or_reset(dev, lpi_pinctrl_release, pctrl);
+	if (ret)
+		return ret;
+
 	pctrl->desc.pctlops = &lpi_gpio_pinctrl_ops;
 	pctrl->desc.pmxops = &lpi_gpio_pinmux_ops;
 	pctrl->desc.confops = &lpi_gpio_pinconf_ops;
-- 
2.47.3

