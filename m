Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704346;
	b=4KRjOmsoXLaFXsgEXse7kxqq1enTeDdHtGJ46d+eQ45mwd83lwAxxeKPvbPgSyXYiH+7
	 uWK7JZswwy1bZPi6cvk/AMFrcD5mZZfebCf4L4Wwacxm0pT5OLYCxaQ3Ol/e1kEAsiB/a
	 DpsGKhoI4Je40Lc3NQ8Z0gPoOil2AiXEUBfX25+hfTqtFT9hXUtXc5AtWyjw/B0rDY2CA
	 bwWf+qEzsSzBzJ6Lfrofvfz/Ane78S5R49G0rYwFS+cGpjtnF24EQn0MLZ80j0lV+Ocd2
	 kQuZNNHuRQchI0E/tD0+Jg/YBu/41SG3Ms47RDJ2bOxkhgpaGaQT/5zI+ala1QprLHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704346;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kBhY4zCjHF9JEMnFG5SLCbuBN6dCQzahBXflWTgmrAY=;
	b=3ptECsM/HJ5G72lRsuXJ6+2032+a5UfB8AFncT2phFvvmv7Wc1kbvlVZalKvQqM4rD+3
	 hSk7UA4XDVt7NEuVMyvxFc/6YmOYKlL+Q8aTS0Y79Hg7EPZSBgEyqH1W3WcF+f3Bl9hAf
	 X3e11V3aEw3Hm1hjRBcIcXxLFp8nVxTKu11Vam75JNVD29xSq5LCNeLmQns+BKKB+XL+C
	 vc0xVtGzHItBRng+D2drkRkmnTuS+rpxG8FfM1UHQ16rMxte5WzOcJzEoIOAkFpntuKFt
	 x3V6GwdBlE/5dRne610gy1KJUN5Mk+AEikS+7WjYjNZDQNnwdOniMWPdoo81brG/aFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RptnWPUP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TurjG8eH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3571606A31F
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 08:05:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3571606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RptnWPUP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TurjG8eH
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV5tmK3026595
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 08:05:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=kBhY4zCjHF9
	JEMnFG5SLCbuBN6dCQzahBXflWTgmrAY=; b=RptnWPUPnEddwOsoG3uZGJ/RMSS
	N2aM25zghRX4k/sge1KgqCPTsvBa4U0SN2iXSa8pS/rmIcMZM/cAOXxbN3E8Zyln
	z6gzgidUi06fQYYpxRU+6BAnIqJUu8zqVgEpUTmBz35+2SoGFry7/M6NYvhcsUNP
	fR0g+VVP6pS2KXxRJbKIMuKrc/58SghBJxbP5Hplk3lCS6ZYxV2iI86OWLVxFNp6
	54HI/k7eDk2Ec9voRtZobQBnjoNq3Tfl7usy+WfVyeeUnbBvRIfQx8xO9lTBF80d
	QSnKkVohXTFGAIjMjnJ3mI8bztTDpRvlcuTQEQCWQjWYiBvSDPxSuj+7ggQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwe7grpjs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 08:05:44 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8eab13d75efso4536660b3a.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 00:05:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798704344; x=1799309144; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kBhY4zCjHF9JEMnFG5SLCbuBN6dCQzahBXflWTgmrAY=;
        b=TurjG8eH7Suolj2NTF+j4RYfvPYaho06pghaBTbQuQzgxkvqPpR+VA7phISTexu68S
         PpmLu6AyXwjOAW/QFvuGRIbdSNREO+XAi4IVGpw10J5e6vvl27XsqF3ldnzHhDKrgnTX
         AllI8t4AY1q2E5eEm5VsA0BwfjSk0Be3dNzrzFrxCarwmMfdnduFIY+Wu9DvmqUVPbbs
         MQ4oJjLraUjSBq0Gbwn0V9LqGtZ331OxSG0neXM+mOWgu3kDlfDKYoD3CYWcp7Pm7MCd
         vK6p82GlUZO1PPaUbay0ntSAYoTXEcehtT9pEX+O1rvqbUPDk4FvB04Lzd9yey2lL2sA
         qxyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704344; x=1799309144;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kBhY4zCjHF9JEMnFG5SLCbuBN6dCQzahBXflWTgmrAY=;
        b=NTrNOsBsuh10cgCSqIi6r1Xu7Z2JyR9udojPTeNP1l5tZ7pofeMCZuHVcCug4wHufG
         Doq5BRg+oXKcKEfS+l+CzkynpW6G3Ty5ZnmQ0D2Cf8mvvh5ZS0XKTAVufvzy1LOi3fbZ
         GNowUC6eltEGwnyWmi8dkW6zT2DEpmTmun2WS7gsokxhNbwJd+IndUFuwa3oGL/QHN/t
         QwMFPYBy+psAwkAWwRtoaL1CSSJwdA1y+ME8VeWjLwZjqsXWrovpzZ3uAqgs29yrzuXb
         3dLgARpWRq+7TrJYG1tkStKt9iE34w5XuNgmczsNdqVaGd25IPN+7TpVS8wRWFe28NaV
         5xcQ==
X-Forwarded-Encrypted: i=1; AL+hErE/C016b6Pl7yU1IPNJm0yqup/NZnKsdu2kBBWHuQ5Z8Z4GgTV9luOidFjtRxPx/KZibS0eTAZxyqBMOkfj@vger.kernel.org
X-Gm-Message-State: AB4q+uFvUrv1MUB2QuGKmsQDNOFwueJbSciI6gzmkhQA4F4/DWs1Y06c
	NAQZ6kgDb6bfHYjjFD1IVumrfUidwQtIcGSpFBbfY9y+Th5kYTOTP6hJoDcmucINIUDe5GCWdml
	u/sPQE9SsIKPwZvMYs+GZFgzHJLk/sy8TfzCoKYHWKqrb8PP5KXuGlao0GfFfXFZF6aWl
X-Gm-Gg: AZFdTZe6WdskcCoh924pn/6mH3M9B2R5/wCVktq5ZozTHbn3oX2dc29VKQqKDYa2zyx
	i1VB7e0qhL2VICyFczpmIulagHTYFR6Ah7GmzQtyK0z7pBqBuql0zzaE3BIJl1nW6YBZTn19LWx
	Vb9EJ0aQKYcFD++gCq/Je1WWIkOLF2V0MJv9WBDudLoqbr4uAgkDtwn85OK+YhewuyazPLN8jgx
	jw1fLanAqpHh6fjqFuSULjc6+nvo4gg1qQoacZ7ppd81i2OhB5YwXq4va2pqRE4Qydnrm+rSKQ3
	SC4Aal+3ETZ2SrExnGc8efNEe0wdZmg79RGHFjg1ayVZ3HWUNTpjdU9Sin1Bbug9WkXokVyeKGe
	txnLtyUxHgWgd1J0FJXkz9jJISYS5BOkliK1kpiLzUCuhvE56+A5bSwaWC5Vz4nh8/50bV2spAc
	B4ceU4eT+xSfHY4x+9lSU=
X-Received: by 2002:a05:6a00:3409:b0:8e2:eb7:35b3 with SMTP id d2e1a72fcca58-8f274d98b14mr21500047b3a.28.1798704344008;
        Thu, 31 Dec 2026 00:05:44 -0800 (PST)
X-Received: by 2002:a05:6a00:3409:b0:8e2:eb7:35b3 with SMTP id d2e1a72fcca58-8f274d98b14mr21500033b3a.28.1798704343511;
        Thu, 31 Dec 2026 00:05:43 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm26437748b3a.4.2026.12.31.00.05.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:05:43 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>, stable@vger.kernel.org,
        Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v3 2/3] pinctrl: qcom: lpass-lpi: Don't mix up pin numbers and group indices
Date: Thu, 31 Dec 2026 16:05:19 +0800
Message-ID: <20261231080520.2256719-3-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzMSBTYWx0ZWRfX2kzwmL2BaEWT
 +DBoT7+aJhZe47uYf7JTCUn+iruf6fD8QGECbL5/saJB2BLJ1p5FURokdqWpgEl+D/K6xZpDR/t
 PXoA8vVe66vSI4z+Kbh/KAdHLh3Ep9Q=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzMSBTYWx0ZWRfX9AInTPIKqImu
 2vPzVykRwasVBGId0LVCeJBQkyaCKbs/J/nIMClwDd4j2HMZRr/vvJRpM7aUIR7AzFYa6uwCWt0
 0YB59dwhZMaFW7YB8XwwixgoJqPwcxsdofakyokWfj4XQeGUeBx/pSbFbyM1Mkaqg85CNkOshBD
 9xr2QIWqxf0rxwchy5hBu5Dm3sipBv2rruwwsRjHWhC9jDssWrCHAdO9eAfFmX7njIkzDnQPIv8
 69QNgE/wTWT2L/+ID1o9igVF4q3/AvMMGubeb3aXmDVCTlXs8z3Uoaj8Bw92lqVb95BayDZriIT
 uyoqMTNE/jswvil5ZjlJzR7wQx+Dhrys6aYTxz0BglrUsEZY2g2Je48e3P4V7VHXCozSz88NHzs
 zF0uqTiLZkDAXweya2CNlf+4XJGsFa625B/026Ha3GAQkJuQyVd1VE8OmL45T3JY7Ip8mvMO/7u
 Gcp9Z0YUXse2ETgmw1A==
X-Authority-Analysis: v=2.4 cv=d4hgWhjE c=1 sm=1 tr=0 ts=6b360cd8 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=GX1ubD9WeORT7HqlTqoA:9 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: 6fQyjua8720CKEpIAeJ2kK3LgzZKoG2F
X-Proofpoint-ORIG-GUID: 6fQyjua8720CKEpIAeJ2kK3LgzZKoG2F
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_02,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0
 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310031

The driver assumes in two places that a pin's group has the same index
as the pin, which isn't the case on SM4250: it has no group for gpio24,
so its groups 24 and 25 are gpio25 and gpio26.

 - lpi_gpio_set_mux() addresses the configuration register of the pin by
   its pin number, but the value register by the index of its group.
   Muxing gpio25 or gpio26 to GPIO as an output for the first time then
   reads the input level of the previous pin and may write it to that
   pin's output, instead of keeping the current level of the pin being
   muxed.

 - lpi_config_set() looks up the slew rate settings of a pin, which come
   from its group, by indexing the groups with the pin number. For
   gpio25 it uses those of gpio26, and for gpio26 it reads past the end
   of the groups.

Use the pin number for the value register, and look up the group of a
pin by its pin number. A pin without a group, like gpio24 on SM4250, has
no slew rate control either.

This was found by review and hasn't been observed on hardware.

Fixes: c2e5a25e8d88 ("pinctrl: qcom: Introduce SM4250 LPI pinctrl driver")
Cc: stable@vger.kernel.org # 6.11.x
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-273074@kernel.org
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/pinctrl/qcom/pinctrl-lpass-lpi.c | 34 +++++++++++++++++++-----
 1 file changed, 28 insertions(+), 6 deletions(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
index e68c37913616..f4237cc357a5 100644
--- a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
+++ b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
@@ -110,6 +110,26 @@ static const char *lpi_gpio_get_function_name(struct pinctrl_dev *pctldev,
 	return pctrl->data->functions[function].name;
 }
 
+/*
+ * The group of a pin, or NULL if it has none. Pin numbers and group indices
+ * differ on variants that have no group for some pins, e.g. SM4250.
+ */
+static const struct lpi_pingroup *lpi_pin_group(struct lpi_pinctrl *pctrl,
+						unsigned int pin)
+{
+	const struct lpi_pinctrl_variant_data *data = pctrl->data;
+	unsigned int i;
+
+	if (pin < data->ngroups && data->groups[pin].pin == pin)
+		return &data->groups[pin];
+
+	for (i = 0; i < data->ngroups; i++)
+		if (data->groups[i].pin == pin)
+			return &data->groups[i];
+
+	return NULL;
+}
+
 static int lpi_gpio_get_function_groups(struct pinctrl_dev *pctldev,
 					unsigned int function,
 					const char *const **groups,
@@ -178,16 +198,16 @@ static int lpi_gpio_set_mux(struct pinctrl_dev *pctldev, unsigned int function,
 	 */
 	if (i == GPIO_FUNC && (val & LPI_GPIO_OE_MASK) &&
 	    !test_and_set_bit(group, pctrl->ever_gpio)) {
-		lpi_gpio_read_reg(pctrl, group, LPI_GPIO_VALUE_REG, &io_val);
+		lpi_gpio_read_reg(pctrl, pin, LPI_GPIO_VALUE_REG, &io_val);
 
 		if (io_val & LPI_GPIO_VALUE_IN_MASK) {
 			if (!(io_val & LPI_GPIO_VALUE_OUT_MASK))
-				lpi_gpio_write_reg(pctrl, group,
+				lpi_gpio_write_reg(pctrl, pin,
 						   LPI_GPIO_VALUE_REG,
 						   io_val | LPI_GPIO_VALUE_OUT_MASK);
 		} else {
 			if (io_val & LPI_GPIO_VALUE_OUT_MASK)
-				lpi_gpio_write_reg(pctrl, group,
+				lpi_gpio_write_reg(pctrl, pin,
 						   LPI_GPIO_VALUE_REG,
 						   io_val & ~LPI_GPIO_VALUE_OUT_MASK);
 		}
@@ -284,9 +304,10 @@ static int lpi_config_set_slew_rate(struct lpi_pinctrl *pctrl,
 		return -EINVAL;
 	}
 
-	slew_offset = g->slew_offset;
-	if (slew_offset == LPI_NO_SLEW)
+	/* A pin without a group has no slew rate control either */
+	if (!g || g->slew_offset == LPI_NO_SLEW)
 		return 0;
+	slew_offset = g->slew_offset;
 
 	if (pctrl->data->flags & LPI_FLAG_SLEW_RATE_SAME_REG)
 		reg = pctrl->tlmm_base + LPI_TLMM_REG_OFFSET * group + LPI_GPIO_CFG_REG;
@@ -323,7 +344,8 @@ static int lpi_config_set(struct pinctrl_dev *pctldev, unsigned int group,
 	u32 val;
 	int i, ret;
 
-	g = &pctrl->data->groups[group];
+	/* The pin configuration groups are the pins */
+	g = lpi_pin_group(pctrl, group);
 	for (i = 0; i < nconfs; i++) {
 		param = pinconf_to_config_param(configs[i]);
 		arg = pinconf_to_config_argument(configs[i]);
-- 
2.47.3

