Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326402;
	b=f+tP6ZAZLAWtUpPbTyC5ebSqc5tQN01GB3A03AnZh4GB89+kLEevh1zOmsX9c7HJmCFw
	 hXwjeK7ZX26IeNrXOoBOeudaFhF32jXM5W2VUJqwvPzBzinwcxC2NLR7Nh8dkFSESl8Cs
	 MF+y2WN7yz28uGYY+0F4h1/EKPfV1CRufRxEHrG/4hgjZLltPzA2A+h7+QHsYO59bI4pG
	 hiyh9MIVp0yMQCgg2SXFLB7g71g3YMp3FiRQFz2njpZ6Rg0NNXzIZHfh17ulFx8WySSox
	 310DSGsY19tRh+ZxZyvQlv70TVTxS3sxD+abhn0DAusBcI4WW6M2L7UbCNe9tHrU21g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326402;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KlYPUALPXVwcnMtOD9gWLEwRW4u3m6g/S8v3TOIB0ek=;
	b=l6wNYFZ+90bUJacf4odjVGbO7Ly2/hKLw47Nb+upBy5C2d6FLPCKbJdef36eP+9tt3so
	 gXlkAlxWgTYRP9SGZ6+GcE2NTse44SmcqUHDAMVx+Rc2UdhcNZtRbQjq9RJFtyg45Gy84
	 fMNpMLVZHWNeQ4q6aXE4zrIUYxQlx/MGyqF5uwqmhPsOFO01SSLxQIxP+zCyRoyA+gFoY
	 ESobw1OCq669jCduhkl/f9Aul4+JKb8lqCOKysuYWbyXHsQIDuyfq277ayBKrth4hJch3
	 cdRwrkGYeZvwwzOT0xEXAiCOQtfVSmfOG99O1N6Lw202SuUFmTJJ9qafE04UwrkJ6MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PF3U29zB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JmznAZmU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7922606A686
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:20:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7922606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PF3U29zB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JmznAZmU
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF5Xtag4029511
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:20:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KlYPUALPXVwcnMtOD9gWLEwRW4u3m6g/S8v3TOIB0ek=; b=PF3U29zBzygljm3w
	uBh/ymGvThsRzXncwY3URWJKBRospqow+z6yrnQn7MNFE6zOe7Ixz3QtoZvcfJ5L
	KRe+QRNeEf0POIzEO8WHnBpG+4Ni85ZdIphki5tOch3fNjv9OeISXldEl7A6DjRg
	k8m+xNQe2mmdfLqXZSVtGX1Ocky9BS4Ss4lKtaiCwJ+pib/NvByqe7GOegthqd6E
	BSZx+Pbv/JIchimhKivi1aZWf3fz6GDkUQg72yvUFXJzPYdbhKpGEoPDkPUFlhx+
	waUgWsqRQ1OW4pC13TP9g6Pcnpv83j1UIPyNpKXt8uQy69OHa/oZNnkWM3psQMLu
	rO7lsg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh08w0a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:20:01 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5363b06bcb2so7846761cf.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 01:20:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326400; x=1797931200; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KlYPUALPXVwcnMtOD9gWLEwRW4u3m6g/S8v3TOIB0ek=;
        b=JmznAZmU3yezRYhg7TdMI1UpFdjXFSvbyR6yIWnI9A0q+ILXchhSXPSBnNgp5YXlZb
         3cvf3Pl5bQO4/QMgVhKtwUJmnrlvXhOmPiby+f4EucMiQ8mkowob3HZJzJl1X3/CR1vZ
         T12UsOfx1m2k3QfDKRAWfdli21YaZY3++8qUle/tCSf2zdPT4fzjURIk6p385NP8rXBl
         nkgRXLPrD8rOlA0s1ah5s4MLuS6/VbDS36czotQpxKC7Pq0hYm/99xSESRq7OMgySqj8
         zycEvegsx8K0L8QiGqevjpqCdO0mrq6aCvl0lf2Tjns0G7NVPAL8JRbTmvXRSC1ZTANl
         tBig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326400; x=1797931200;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KlYPUALPXVwcnMtOD9gWLEwRW4u3m6g/S8v3TOIB0ek=;
        b=ySQFo4U3obKRK6v6n4JB4Nz0S8m47oR82jJtIlge7XywhO5S3J21IlHqNaesAL8nph
         piYV2PTiSI4xMTQdkS1xaKA3Cs/cXk6fGIKLZhPRbNlabNJJGXAWveVNVk6+w9yxkDMJ
         eheJ7Th+QAnEa41rKiosTOfNTXMn8SZFmNGYDOE5zN6wiCWGDuyYTlVqhtjWWaAzfHny
         2UqVrtR2sVjGruRWPs3YBNGg3mY2JJ2UTqfHQciFJsoScSUswc5A/joPMEIAZgkt/7M2
         yv0zUTum3XhkjwgqrxdXqPoJeGb6GLa28L056/3uXKuaSUqhBe5M7QawqfaaUOfvTQC0
         qImg==
X-Gm-Message-State: APuU4Z945p27jF2TotQ0RqlVfrIN+Hzu8ZWMfxn8EO9zeJqgYmSKdE5L
	oq5zP2OIIr/wGiNJvvoBtWNk5WxAZ+kM3kz9uMuyzDJfAHelqRgc3dXZpMiKa4JWpWqFaN5yElX
	n+09LPBH0ngxbqqtG68vX40VaFD6UI6QnUrPVWpPoXtDs/gPSQu8o/PiCTGqgk3KP2jSKnpdUKs
	AJ
X-Gm-Gg: AZFdTZf2OTVgiqHzPcqEHHWEZ8qyeo/kaceqvAH6En3MfGgA6W0gQNg33iSkOm1bOJT
	3hzKUcOs+DXMwCv+IR7LXtTomDR36JuL3hAIihfF6sNRnp9nnktPoqFYurQZZyWPT4Pvsc6MDw5
	K71ZMV5iNVQoVgtSdQWrmIunbsy2xjhanjuO0EyjN7LNjseBvcinI5D7F434ZADsBYmY1XkjRQt
	ZHgNcCuawwoGefrAZfpXQc59/RaFdMLTJpXQFnBW4P5zL5CWBKHsaasG4Wa9jy1li74P80DWUaa
	nzvoy7fNgRBOcOeA1h+x+WKOdCAg6ukhwjM9xsknzC6JjcBPU+OPvRzKK0Qc9RH4eDIekuaQmPm
	e4fV7RLUriCG8CuUoErPqFjfFhcFzlM12NPloSI6zIeQfT2+Ipr+NAVHUkVdvuryHTSJT3KHzAM
	WyinpSco830zag+hjAT/DAI0qO0v9HcDZC1cg34VCu3vYGAK4UZ99tBq7N3H5ILnWXXZSTT/nO
X-Received: by 2002:ac8:5e09:0:b0:537:59b4:3338 with SMTP id d75a77b69052e-5602fda3d02mr32775691cf.25.1797326399823;
        Tue, 15 Dec 2026 01:19:59 -0800 (PST)
X-Received: by 2002:ac8:5e09:0:b0:537:59b4:3338 with SMTP id d75a77b69052e-5602fda3d02mr32775121cf.25.1797326399163;
        Tue, 15 Dec 2026 01:19:59 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046b0d9sm308978e87.83.2026.12.15.01.19.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:19:57 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:19:50 +0200
Subject: [PATCH v2 2/2] pinctrl: qcom: Warn if requesting an IRQ remuxes
 the pin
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
Message-Id: <20261215-rb2-bt-fix-v2-2-4917e6ff4a5d@oss.qualcomm.com>
References: <20261215-rb2-bt-fix-v2-0-4917e6ff4a5d@oss.qualcomm.com>
In-Reply-To: <20261215-rb2-bt-fix-v2-0-4917e6ff4a5d@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5748;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=zR3Ff8++ccaJdY6DuUxLZKjQosHTjasN+z4Rc51snvQ=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7Yim+WdhLz3Uj7JzhqizgnimrVHPBk996vM/K0jsGxx/
 9Pi7d6djMYsDIxcDLJiiiw+BS1TYzYlh33YMbUeZhArE8gUBi5OAZgIZwgHw1y70hQ3c53HK1pF
 H1kHPyr2fDx7n+9CkUPlvI+O8a+VnHxjV4TcCcs1/gYMzl82ztzOHjFhC+tFtfQZv/2jr538Lzn
 xRuzO12W+Rvlrnhku42pvYZz/WvFSnPTfgrc5Go/+SPu2TPo46cdrXdOVDtoMNYKCqooVvhKciY
 YsXG9fF50OPfOjLUGibFni8xbb+qtnbih/Pfxrn23cG9dXYgpVZ58IT5cWipRhvPrX8cCPDp3Og
 qN7Xt8VmKm+Uuzj9Pce7qE3K3OKVdSmBvjme71ptVN7zdy5vfzjgYUO5YXd6hmZ3JPLxMU2W4gG
 R/Ylv08NuLZj9Qw2+a47TgWtLXJzX7TxzZnNvZq5XywRAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfXz7JU7W7gmC3/
 ghckcD06yVdXXqINInFr9h4VwZqMsWXtJNbmpNV+mah9aslpTeKqDFsKYpUfq9pkQom6kDXcbiw
 I+oRj3pPpkfCfB69CYLMSO5hpmZsmnS1V4wOwMrWhZ8KWxhL5eDNM1q4dpF/etmHGyv/ybG5LnJ
 4UsWciciqcqY4RyJGs+0U1kqEcp181RbQZFJT3E0oQUOeW2p0ky3MR52dNjf2tBA8M1E0uJDaEx
 /ULBAnuOua3MTRWKgIGkn3CAHF8tHLPQ2x9/auBfez/AkRniY7kP/4IXJvptrEjLKRWJDeFiEQk
 p6FZZKIX4MaAQ0DWwuqJAStRAK88NXbGFpz+bgdgCIwSJRIegLXo+FT0qaEVkK6yKCqBnp3YMTy
 Kgx51OZ3anvjJxxljuPk2g4HQqvpb0hNfGosGrwXXQGnWoqpB4K9VF2LZMbHHJ0sG8mXNdIYrCR
 y0rwJvkpcN1L+VcKXeQ==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b210641 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=r289kPQgLYlRFqxxtFcA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfXy5wTjMwpifJp
 7MgTJ8nGHbJWMaUZn38Fe90CynZpZhK23spU3tqxtO8ofeM+BHudigWlLqZ91VFvH8xh0x6XKz7
 WhnT5wdmmeBMRSuZOjNaf6sLqOPbp58=
X-Proofpoint-ORIG-GUID: lVHiyPpz7L824gkHG0EK-CB3krNOyJr_
X-Proofpoint-GUID: lVHiyPpz7L824gkHG0EK-CB3krNOyJr_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150036

Requesting a GPIO IRQ muxes the pin to GPIO, even if pinctrl has assigned
it to another function. The pinctrl core isn't aware of that, so the owner
of the pin silently loses it and can't get it back by selecting the same
state again. This broke Bluetooth on the RB2 platform twice, as the wakeup
IRQ was stealing the UART RX pin.

Track the pins that pinctrl has muxed to a function other than gpio or
egpio, and warn if an IRQ request remuxes one of them. The flag is updated
under the same lock as the mux register, so the check can't race with
pinctrl changing the state of the pin. egpio is treated like gpio, as the
pinctrl core allows such pins to be requested as GPIOs too. Pins that
pinctrl hasn't claimed aren't affected.

Once the remaining users are fixed, such requests can be rejected.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pinctrl/qcom/pinctrl-msm.c | 63 ++++++++++++++++++++++++++++----------
 1 file changed, 47 insertions(+), 16 deletions(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-msm.c b/drivers/pinctrl/qcom/pinctrl-msm.c
index 7230780ee8d2..793a525d61db 100644
--- a/drivers/pinctrl/qcom/pinctrl-msm.c
+++ b/drivers/pinctrl/qcom/pinctrl-msm.c
@@ -64,6 +64,8 @@ struct msm_pin_state {
  * @skip_wake_irqs: Skip IRQs that are handled by wakeup interrupt controller
  * @disabled_for_mux: These IRQs were disabled because we muxed away.
  * @ever_gpio:      This bit is set the first time we mux a pin to gpio_func.
+ * @func_muxed:     Pins that pinctrl has muxed to a function other than gpio
+ *                  or egpio.
  * @soc:            Reference to soc_data of platform specific data.
  * @regs:           Base addresses for the TLMM tiles.
  * @phys_base:      Physical base address
@@ -86,6 +88,7 @@ struct msm_pinctrl {
 	DECLARE_BITMAP(skip_wake_irqs, MAX_NR_GPIO);
 	DECLARE_BITMAP(disabled_for_mux, MAX_NR_GPIO);
 	DECLARE_BITMAP(ever_gpio, MAX_NR_GPIO);
+	DECLARE_BITMAP(func_muxed, MAX_NR_GPIO);
 
 	const struct msm_pinctrl_soc_data *soc;
 	void __iomem *regs[MAX_NR_TILES];
@@ -178,11 +181,9 @@ static int msm_pinmux_request(struct pinctrl_dev *pctldev, unsigned offset)
 	return gpiochip_line_is_valid(chip, offset) ? 0 : -EINVAL;
 }
 
-static int msm_pinmux_set_mux(struct pinctrl_dev *pctldev,
-			      unsigned function,
-			      unsigned group)
+static void msm_pinmux_mux_pin(struct msm_pinctrl *pctrl, unsigned int group,
+			       unsigned int i, bool irq_request)
 {
-	struct msm_pinctrl *pctrl = pinctrl_dev_get_drvdata(pctldev);
 	struct gpio_chip *gc = &pctrl->chip;
 	unsigned int irq = irq_find_mapping(gc->irq.domain, group);
 	struct irq_data *d = irq_get_irq_data(irq);
@@ -190,20 +191,12 @@ static int msm_pinmux_set_mux(struct pinctrl_dev *pctldev,
 	unsigned int egpio_func = pctrl->soc->egpio_func;
 	const struct msm_pingroup *g;
 	unsigned long flags;
+	bool stolen;
 	u32 val, mask;
-	int i;
 
 	g = &pctrl->soc->groups[group];
 	mask = GENMASK(g->mux_bit + order_base_2(g->nfuncs) - 1, g->mux_bit);
 
-	for (i = 0; i < g->nfuncs; i++) {
-		if (g->funcs[i] == function)
-			break;
-	}
-
-	if (WARN_ON(i == g->nfuncs))
-		return -EINVAL;
-
 	/*
 	 * If an GPIO interrupt is setup on this pin then we need special
 	 * handling.  Specifically interrupt detection logic will still see
@@ -220,6 +213,8 @@ static int msm_pinmux_set_mux(struct pinctrl_dev *pctldev,
 
 	raw_spin_lock_irqsave(&pctrl->lock, flags);
 
+	stolen = irq_request && test_bit(group, pctrl->func_muxed);
+
 	val = msm_readl_ctl(pctrl, g);
 
 	/*
@@ -254,8 +249,16 @@ static int msm_pinmux_set_mux(struct pinctrl_dev *pctldev,
 
 	msm_writel_ctl(val, pctrl, g);
 
+	if (i == gpio_func || (egpio_func && i == egpio_func))
+		clear_bit(group, pctrl->func_muxed);
+	else
+		set_bit(group, pctrl->func_muxed);
+
 	raw_spin_unlock_irqrestore(&pctrl->lock, flags);
 
+	if (stolen)
+		dev_WARN(pctrl->dev, "IRQ request remuxes gpio%u to GPIO\n", group);
+
 	if (d && i == gpio_func &&
 	    test_and_clear_bit(d->hwirq, pctrl->disabled_for_mux)) {
 		/*
@@ -269,6 +272,34 @@ static int msm_pinmux_set_mux(struct pinctrl_dev *pctldev,
 
 		enable_irq(irq);
 	}
+}
+
+static int msm_pinmux_set_mux(struct pinctrl_dev *pctldev,
+			      unsigned int function,
+			      unsigned int group)
+{
+	struct msm_pinctrl *pctrl = pinctrl_dev_get_drvdata(pctldev);
+	const struct msm_pingroup *g = &pctrl->soc->groups[group];
+	int i;
+
+	for (i = 0; i < g->nfuncs; i++) {
+		if (g->funcs[i] == function)
+			break;
+	}
+
+	if (WARN_ON(i == g->nfuncs))
+		return -EINVAL;
+
+	msm_pinmux_mux_pin(pctrl, group, i, false);
+
+	return 0;
+}
+
+static int msm_pinmux_free(struct pinctrl_dev *pctldev, unsigned int offset)
+{
+	struct msm_pinctrl *pctrl = pinctrl_dev_get_drvdata(pctldev);
+
+	clear_bit(offset, pctrl->func_muxed);
 
 	return 0;
 }
@@ -289,6 +320,7 @@ static int msm_pinmux_request_gpio(struct pinctrl_dev *pctldev,
 
 static const struct pinmux_ops msm_pinmux_ops = {
 	.request		= msm_pinmux_request,
+	.free			= msm_pinmux_free,
 	.get_functions_count	= pinmux_generic_get_function_count,
 	.get_function_name	= pinmux_generic_get_function_name,
 	.get_function_groups	= pinmux_generic_get_function_groups,
@@ -1241,9 +1273,8 @@ static int msm_gpio_irq_reqres(struct irq_data *d)
 	if (!try_module_get(gc->owner))
 		return -ENODEV;
 
-	ret = msm_pinmux_request_gpio(pctrl->pctrl, NULL, d->hwirq);
-	if (ret)
-		goto out;
+	if (g->nfuncs)
+		msm_pinmux_mux_pin(pctrl, d->hwirq, pctrl->soc->gpio_func, true);
 	msm_gpio_direction_input(gc, d->hwirq);
 
 	if (gpiochip_lock_as_irq(gc, d->hwirq)) {

-- 
2.47.3

