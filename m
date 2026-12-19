Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678863;
	b=Z1vMFz1U3qV2/g84/cgTSZKRLYsqSWkfkYfIm7b5w/IrSlB5JjkE3F2nHbPssOEgKkQG
	 K4gTErw8HkuriNJC/PH4kOetMb8W5Rnrh3Ksm6eDavtHKSYhpDfNrkI4Milb32Xka0Qx/
	 yS9Cvztc3/qNcVD7JQCQywrrsyj+4xRyXaWourPb5i+mN6k6F7vEv5M/xycEhTrBfRDno
	 oQVh6Byna7VMka2uakJy9F+iSuPu3/RTGWQKg5YxJZCefpSjdQKjE7IchOlHU1cp1dadN
	 XgXOp3/RntQ6E99W0gXxg084JEZWzbD816UMA0aT4kFbpfH8RMx+9FFPJUXS0RlXXHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678863;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wuvKCMQCLdQO4+ZhYumoQ0Yy6OjxzG7Y+R9zyGZ90Kk=;
	b=c+/H8+TcNj6VkAtD99AjfeZYJyxAumA+rXl0xGiHUBhwFhfjuqmrldF5ZDXiskE01hgx
	 1bXECsYykWDXHA4gLG5DwicFssFguu0jdMdVoV0JSwEyXwiDrFnOm6E6pdbaJ6LvxJ351
	 kiJ4f7XcZHF8MoimQo0j14uAWO6rjAqmgKfdeuN00NJSwfdMeGp7LllDV2KCnZ8O4kVJo
	 xaG/f8yj/UDsTmhfxrPLpnDfIyO9kM8YyQoiwocEUWqNm/gONU/4+Kb1Wv3z5SfBbSHky
	 VUugrlZ2Ltf9wY29l2mWSR7Ec0UjystNu/Ll7pRcs8na704TfevN35uLQh/4oX8wvQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lBM3RdqZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IQ7o3hiI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F5B2606A336
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:14:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F5B2606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lBM3RdqZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IQ7o3hiI
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u5bO954990
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:14:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wuvKCMQCLdQO4+ZhYumoQ0Yy6OjxzG7Y+R9zyGZ90Kk=; b=lBM3RdqZTiipzRx3
	9PfHzwb3LC16O/Bw5YJL3PKmmqeU1NNZtTvzDEHeqBd6W0LIdjL7TWtwIkI6z3ti
	Kxk503+vFev2E+r1hvAkvR7R83GsxfmBp6HOdpU+cp0BESL6/WYjZL+UFVxtbuNL
	v0q8Gqxym5rpZwq6lUOwsl6t4O7hrwldVyM8ApsUFN1ANRklqW91o2FnIpLnrszf
	zDexWqUUZmaKgr9dO7YWr9iDt9dLeZNLtEAbVqQtUBRLUoltaKPZ48JLlCBCv2y5
	sP/3yXQxTLJ8rgAHLnNkCQTMhSgYAqM7FbirRL/3KU1HEqlfTrKWW+3GwSJQ0N8H
	6LSf4Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hrwb5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:14:21 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f3969a2a7so511864485a.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 03:14:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678861; x=1798283661; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wuvKCMQCLdQO4+ZhYumoQ0Yy6OjxzG7Y+R9zyGZ90Kk=;
        b=IQ7o3hiIsGBtoiFCczIEwza+PgOWiyD4vIwA/TctD42wOvW97uFFuRrNJtrDUEXDQ0
         uNF6LQSdZan1h0j68/hQsxlwHqqTeBfFlmdW55Ohe0N2xtxzgFxwd2VfU5fHXqPzdKi+
         HGQFElc3WrUWsfN9o/30Q41CHA9BrXAbHpJVl6ZFNGL6swHA3Cj0Rvr8k2mfcDL0/6fw
         fuXHF5OsQw9+qBH6yfOyXi1Xx4Yul92I4FoO7yxT7hRoo8KkiqoaYxge00GG/EGlqDv6
         wvAqSXAhg4/uPXGEyR++ZWLLzFrocL+ljjVc1bHTy06Jd2pL/UwugmrxwLn49BN9bt+i
         hLiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678861; x=1798283661;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wuvKCMQCLdQO4+ZhYumoQ0Yy6OjxzG7Y+R9zyGZ90Kk=;
        b=ofwe1UdL+cev6w1TPB69BpkWqGyIfkjkPcwzCne4B+R13na00sEet7oSe4lJqqIN8j
         7X2WliCvMS/GL7EAJK68Iz5RgtXhwZhurlXxTsT/OcDNjF3PuzlDKnYVYIsq3maadiHh
         dUbgEIkms/dGnlk7lFWUmApTfazNimCu/qht3oXHtkK4WmcCWE8epGehNd75aQRuVXWM
         hbUXYeKD4vS1j4v8TE+g9xFoTDSEo7v3XdlUmbcOYmKTovUwoOdkCMkjzlGA/DpqOVf5
         CqVVp9ABb3KTURP5avYdaT5PyaQBqDyEYqPujTcFgeLe4+YBKPeOAXmB7NavXJz4MyMN
         oN4A==
X-Gm-Message-State: AB4q+uG+XTD22eDH1HgFLoTeiGEgMc2B7wXz8GSw0WmEQa3wFSQUuyFP
	ZrUNDxMKiSMefi39+mkUbBBHpiaLcSn5fFSziO68wG3Nzo+4HS9oWSkf8akYZdVI+ekE3sOO0xY
	c9K0PvHcNK6wk6Di+OCObBcD+X9UNqWEIaPDE4QK+oiLpHEcogs5Bp0ebFnn/Sevl4jAP
X-Gm-Gg: AZFdTZeyx52gUuA3B2ypJMjMV+nvLjQOdNSNDxL4BNDAXe2MLHVlRIYZUJZPPD3K818
	hrZbFWbGmcQFNNkwa8n3ebN32mwojv1I5QLckvnECVgGxrq5knmYTqNWvc/ZWhy+OdyCuIiMTsM
	jn3MX/ouLTSejhlZUDBmX/nxGETIVuDg7b4JnNMKywtq1ynohHtwp2YPbuMDE/ZIP+14Vfseq6B
	Ppr0kIT4+ScKAI7hsg6C16c9b+oozWH75GkEikWcS4OJpSYlR0+qOJPr8dloJpG79PlRFdf0ji8
	MwB3DNfZJ1bxAZ+vgkXk0D+/wtA3eoQ5IoksS1WrXvPOeHlVpTCY4/RvCgPkq3Sy+aQ+t0xx7Qx
	PcTTznnPFgrjaWJC30pvgRyvp4niA5R3kKa/IUjLpleXOMQiyF63j7y8hLd4Aybn+4F2qYx3kwe
	Fk2bw5bIrqnTeagfsVJ/Jb8Q0poq4G2d5DMbu4WXIzyzt2DA9tloeoL53ETJxhsDAbCmuFTZMQ
X-Received: by 2002:a05:620a:19a5:b0:94c:a02e:77d5 with SMTP id af79cd13be357-951ddbab5efmr267708085a.30.1797678860524;
        Sat, 19 Dec 2026 03:14:20 -0800 (PST)
X-Received: by 2002:a05:620a:19a5:b0:94c:a02e:77d5 with SMTP id af79cd13be357-951ddbab5efmr267705985a.30.1797678860070;
        Sat, 19 Dec 2026 03:14:20 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be48b258d4sm4102631fa.4.2026.12.19.03.14.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:14:18 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:14:01 +0200
Subject: [PATCH v2 6/9] clk: qcom: mmcc-msm8996: configure the PLLs at
 probe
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
Message-Id: <20261219-fix-8996-venus-v2-6-ad8a4f82ac14@oss.qualcomm.com>
References: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
In-Reply-To: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5657;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=b2yxYltp7xsOQyj9oHuuX1dN7bFhYDWMI5Txsq7KLC4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJmb46YeZ8uewTAyy20rAMOosiZARM5UnkQtyH
 FDgpHSICT+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZm+AAKCRCLPIo+Aiko
 1RwtB/wMnFZPKO+TA8RlGBJO3cxn/K06lHVPdJQCZOFaoome9oLNRhz8mKCcZ3LCLYydRZ8SUev
 o24n0E6LO8KkQaaERH+e52gXN69NNRYS6ekiy5kyh9o38vpXH0AqSI1/R8LLzawzzFz16JQ6cw6
 1/jS8E8MmFKeFoXAYYNmYBWS9bPBP1KZ/mBjDg18GjlTV/0iPRj3zfQTCrMqlsr93VBKknUEBqs
 UydJRI4c2SSTvJx+U1YJySe/f7sNmbn0cDmvddzPD3yYtgEQlWqHrt9Vw2l5IMB8URNaXgjTw1x
 c29OMKFvQvpoo1eQzVClJEXV6kbS88tgxIfV+lvvnK1mW9IQ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: gKSiqY3EpuF0h2hWHsUxsoSKbLunIj3I
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX51lun5CtgWp7
 2IHtBhHEn+yPfg42jmnc52tHm/vD2VKIUePMRivpseZdsOSdfy3jQzbpFle2b4eTSHFnRT8/Ydv
 B725jUkkNXiJjlZ9mVNDwIsHE6x40aM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX7KX8tuwbMWtD
 Y4h6X15LnDZgNwqGB1lEqOdtZptI9gJ7njFfbeIPgbvTiIXc7H5heaeEH+z5/V0JJbj81YGd/aN
 T+9ViX5U2Dz8a5c+uNDoeRJjFqlzjBSgUR/ilRW3HaX/+xFScUHU38dQ7QMJ8wuDbpms4ZvN2dz
 Vuy7HG6ULrAMrFs0m2PvY0fcwnjUrtIX+EuoTVidVYQBP9MkB6fH7hrgwiJOgd39gjXZhEDzHh3
 6kFGLFETIVp+s4TX6B1lsVPNSIT+kc7Rdi5xLWlqyXcT26TyHep8EIYjvSgYIvyR33qHc2g8Wu+
 IaHsYSxXaV5hEGgYu0Fxv1CTkC7siUhksbJ2yhUkn/TEZtu3lkGxe27s2em0Wcn4yagIkwoKLpV
 xJaqjviHr6gN8Kso2IcxlqO/WLvjdHWl9n5caELw5xK18syI0eb46kQGoXFtP2DDOZRaEgwgT2I
 q4LiroLGso9fh1qWu6A==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b26670d cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=Z9XiR4DQMJZfOkI_vTAA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: gKSiqY3EpuF0h2hWHsUxsoSKbLunIj3I
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

The driver never programs its PLLs. Their rates come from the
assigned-clock-rates of the mmcc node and their remaining settings from
whatever the bootloader leaves behind. On the DB820c the bootloader
configures only MMPLL0 and MMPLL1; every other PLL is left at its reset
state with a zero L value. Without the assigned rates the first clock
switched to such a PLL kills the board: when the display driver moves
the MDP clock to MMPLL5 the kernel reports "mmpll5_early failed to
enable!" and the SoC resets.

Program the PLLs at probe with the configuration used by the vendor
driver, which also sets MMPLL3 to the 1040 MHz that the video clock
frequency table expects on v3 and MSM8996 Pro silicon. MMPLL9 is
programmed to the 624 MHz the device tree assigns to it today. MMPLL0
and MMPLL1 are left alone: they are voted PLLs that the bootloader sets
up and may keep running, as on SDM660. A PLL that is already locked at
probe is not reprogrammed either, so that a bootloader display using it
is not disturbed. Device trees that assign PLL rates still override
these after probe.

Fixes: c252659770db ("clk: qcom: Add MSM8996 Multimedia Clock Controller (MMCC) driver")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/clk/qcom/mmcc-msm8996.c | 84 +++++++++++++++++++++++++++++++++++++++++
 1 file changed, 84 insertions(+)

diff --git a/drivers/clk/qcom/mmcc-msm8996.c b/drivers/clk/qcom/mmcc-msm8996.c
index b8dd374df2e4..fb29118edf28 100644
--- a/drivers/clk/qcom/mmcc-msm8996.c
+++ b/drivers/clk/qcom/mmcc-msm8996.c
@@ -139,6 +139,17 @@ static struct clk_alpha_pll_postdiv mmpll1 = {
 	},
 };
 
+static const struct alpha_pll_config mmpll2_config = {
+	.l = 0x14,
+	.alpha = 0x55555600,
+	.alpha_hi = 0xd5,
+	.config_ctl_val = 0x4001051b,
+	.alpha_en_mask = BIT(24),
+	.vco_val = 0x2 << 20,
+	.vco_mask = 0x3 << 20,
+	.main_output_mask = 0x1,
+};
+
 static struct clk_alpha_pll mmpll2_early = {
 	.offset = 0x4100,
 	.regs = clk_alpha_pll_regs[CLK_ALPHA_PLL_TYPE_DEFAULT],
@@ -169,6 +180,17 @@ static struct clk_alpha_pll_postdiv mmpll2 = {
 	},
 };
 
+static const struct alpha_pll_config mmpll3_config = {
+	.l = 0x36,
+	.alpha = 0xaaaaab00,
+	.alpha_hi = 0x2a,
+	.config_ctl_val = 0x4001051b,
+	.alpha_en_mask = BIT(24),
+	.vco_val = 0x1 << 20,
+	.vco_mask = 0x3 << 20,
+	.main_output_mask = 0x1,
+};
+
 static struct clk_alpha_pll mmpll3_early = {
 	.offset = 0x60,
 	.regs = clk_alpha_pll_regs[CLK_ALPHA_PLL_TYPE_DEFAULT],
@@ -199,6 +221,15 @@ static struct clk_alpha_pll_postdiv mmpll3 = {
 	},
 };
 
+static const struct alpha_pll_config mmpll4_config = {
+	.l = 0x32,
+	.config_ctl_val = 0x4289,
+	.alpha_en_mask = BIT(24),
+	.vco_val = 0x0 << 20,
+	.vco_mask = 0x3 << 20,
+	.main_output_mask = 0x1,
+};
+
 static struct clk_alpha_pll mmpll4_early = {
 	.offset = 0x90,
 	.regs = clk_alpha_pll_regs[CLK_ALPHA_PLL_TYPE_DEFAULT],
@@ -229,6 +260,16 @@ static struct clk_alpha_pll_postdiv mmpll4 = {
 	},
 };
 
+static const struct alpha_pll_config mmpll5_config = {
+	.l = 0x2a,
+	.alpha_hi = 0xf8,
+	.config_ctl_val = 0x4001051b,
+	.alpha_en_mask = BIT(24),
+	.vco_val = 0x2 << 20,
+	.vco_mask = 0x3 << 20,
+	.main_output_mask = 0x1,
+};
+
 static struct clk_alpha_pll mmpll5_early = {
 	.offset = 0xc0,
 	.regs = clk_alpha_pll_regs[CLK_ALPHA_PLL_TYPE_DEFAULT],
@@ -259,6 +300,17 @@ static struct clk_alpha_pll_postdiv mmpll5 = {
 	},
 };
 
+static const struct alpha_pll_config mmpll8_config = {
+	.l = 0x1b,
+	.alpha = 0x55555600,
+	.alpha_hi = 0xb5,
+	.config_ctl_val = 0x4001051b,
+	.alpha_en_mask = BIT(24),
+	.vco_val = 0x2 << 20,
+	.vco_mask = 0x3 << 20,
+	.main_output_mask = 0x1,
+};
+
 static struct clk_alpha_pll mmpll8_early = {
 	.offset = 0x4130,
 	.regs = clk_alpha_pll_regs[CLK_ALPHA_PLL_TYPE_DEFAULT],
@@ -289,6 +341,16 @@ static struct clk_alpha_pll_postdiv mmpll8 = {
 	},
 };
 
+static const struct alpha_pll_config mmpll9_config = {
+	.l = 0x20,
+	.alpha_hi = 0x80,
+	.config_ctl_val = 0x4289,
+	.alpha_en_mask = BIT(24),
+	.vco_val = 0x0 << 20,
+	.vco_mask = 0x3 << 20,
+	.main_output_mask = 0x1,
+};
+
 static struct clk_alpha_pll mmpll9_early = {
 	.offset = 0x4200,
 	.regs = clk_alpha_pll_regs[CLK_ALPHA_PLL_TYPE_DEFAULT],
@@ -3610,6 +3672,21 @@ static const struct of_device_id mmcc_msm8996_match_table[] = {
 };
 MODULE_DEVICE_TABLE(of, mmcc_msm8996_match_table);
 
+#define MMPLL_MODE_LOCK_DET	BIT(31)
+
+static void mmcc_msm8996_pll_configure(struct clk_alpha_pll *pll,
+				       struct regmap *regmap,
+				       const struct alpha_pll_config *config)
+{
+	u32 mode;
+
+	if (!regmap_read(regmap, pll->offset, &mode) &&
+	    (mode & MMPLL_MODE_LOCK_DET))
+		return;
+
+	clk_alpha_pll_configure(pll, regmap, config);
+}
+
 static int mmcc_msm8996_probe(struct platform_device *pdev)
 {
 	struct regmap *regmap;
@@ -3623,6 +3700,13 @@ static int mmcc_msm8996_probe(struct platform_device *pdev)
 	/* Disable the NoC FSM for mmss_mmagic_cfg_ahb_clk */
 	regmap_update_bits(regmap, 0x5054, BIT(15), 0);
 
+	mmcc_msm8996_pll_configure(&mmpll2_early, regmap, &mmpll2_config);
+	mmcc_msm8996_pll_configure(&mmpll3_early, regmap, &mmpll3_config);
+	mmcc_msm8996_pll_configure(&mmpll4_early, regmap, &mmpll4_config);
+	mmcc_msm8996_pll_configure(&mmpll5_early, regmap, &mmpll5_config);
+	mmcc_msm8996_pll_configure(&mmpll8_early, regmap, &mmpll8_config);
+	mmcc_msm8996_pll_configure(&mmpll9_early, regmap, &mmpll9_config);
+
 	return qcom_cc_really_probe(&pdev->dev, &mmcc_msm8996_desc, regmap);
 }
 

-- 
2.47.3

