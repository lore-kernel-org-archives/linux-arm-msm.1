Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720535;
	b=SBQEFokwikNJ/EctOY3ZoowL+XC6fN2STTA3XUIeypVPMkCY+vAS84EnE4ShpD2Gf97r
	 HlP7RNmzeV4jWPQHLaTUk1+ZUzaJxhLSuPxRfmjE7IAABvKjw4EbEmnxfQ6ahpdKXe5az
	 D4BuFc3aqhjPBGbDAU42WcWlOZElm3qpuQC1aoCUl4ubJjgFl8JHp2bWGCqJJT87/JVGj
	 eP3793xK6GwftPFFb4+4Dy3hylDEr9fq0VS2CGqdMbOjes0bMvikvJZcAVKMlCO9YSDQY
	 F2xhU6F7TiEqMqyZZQ5iWWCN4XehkXFgXHMagd1LP+srW9zC3aU1RHZhoNc8Kvbft2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720535;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bGzWQfO6NnQD/EOxDC4FFSNCzB0yJWsTElg1r1EZPts=;
	b=l4aVmKYtt5BwKS+1PP2CEdFVzVd4rMKbLNI1fWEDLlqk0sTv9MFRvexjnjHnnxqeeTMS
	 6ki7ekzY6oUmEZet+9ymwfbBko7YDayXKtx+VupYjxQQP2Z9mKNK/fpOhRRghyZ28rKoD
	 ytFqS72A0F16LVLm94DRlZqbMkJ434Ino2ysFlft0a0ZbPjdlJhRyK0Ewvf6OdOoH2wU2
	 z5u2+CdPW3miWZ33z7Szt9ABkoXLEwpE6ajDQtsOZz7ynukEobtCTihsusZvq520AClu5
	 6+4nYt1cYi3VW6fE795KQDkj4zBAKgTl5C0P7Rl0Z95/eSL9qaLwWmxT4rAkJYEqHzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pfBHEOKQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=erjHi7+L;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45EA3606A684
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 12:35:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45EA3606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pfBHEOKQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=erjHi7+L
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVAtHqA2014868
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 12:35:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bGzWQfO6NnQD/EOxDC4FFSNCzB0yJWsTElg1r1EZPts=; b=pfBHEOKQevUnkCEh
	vM8mjz4mmYCaOTGfWz72OkGpmn/8oXQbqXg499dD/iDI0etBvY2sbWq4vwxt5wyR
	mXhi+XPsSxO/ePMsVem9a0N5sLQIyLzRmUkv1UYylHOEtDzPREn2KnDqIdgNqSRo
	OL0nqdE3CBxsjH4XdOUkqp38F7jbCgV354mf1Z9q/dXHyh26oE6iPnf2IGhFLoUc
	l+bub+SLjI3oNF6QiPiyfw0xjl1rSyIcHP5BVe0DRWB89wJqxF5kBCjIuLzUxPy/
	Vpn8cpdDrs8m+2hsB7KbhDspyTufRM+GbRL2P5MUAFGUcmqbMG3IcoSdhQkCw6A0
	lyavJg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m1tuqy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 12:35:34 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8f2283d705fso4226128b3a.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 04:35:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798720533; x=1799325333; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bGzWQfO6NnQD/EOxDC4FFSNCzB0yJWsTElg1r1EZPts=;
        b=erjHi7+LYJlgLM6PdQdSZhVIe133+nPfwZyBW77GouL+U/fHnsrE1t1nM4tDKIOKNO
         Egg9YyW+TOnhn4n39rZkGWZwbkhYIxm5zkZ2JsTyTN71+dQF/tyL67l4jzxkK6leOO+P
         TW1wtlx80M/JmyhzenO4M1F11jLPpOs78LiZ5joyBb7ga9+B8/25vZwg39H7RC7Zh7Th
         cFjQezws4Mc1Tyr6/7TW5CKQjdnynxzpBxavSUzo4me7CoMQqt3b/0vbd68+WFygGWXo
         gaQdj7EG2xbTox1LTab8cmme8Zy5HdJzxhEgEDZfKfYTmIWuhzDqNCn+GvcgqmKirzcQ
         GORA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798720533; x=1799325333;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bGzWQfO6NnQD/EOxDC4FFSNCzB0yJWsTElg1r1EZPts=;
        b=jnybjfNunBGWKKK510NmOb8Sw6sj+uyH8Sl2J/MuPXZfhxJg0osKtz8sD8jAH9e3J9
         LbQ1hCpNBvItI38t8ejXfLWeBzqbXM1caN6XV3ZJBzvRHBPaDy/jY3C+RccQKjlj23gW
         i69aKGBPfU2dSeePTWrALGlogpFgKAXG/Si3mDTsK8B0BqZA4EaVjC0/G8OPkSTbO0wd
         mcY1w3MKFyFz3hqk7vCA/G5qLk5EzSb7xgEY6/wPCtxjpNnpNvbPHv87zXu+Hjtcqgwr
         cYlZOlfjuWIxnCLDR8b1WrcLLls3C+vGs1Rcm1/ULB4EtLkIg70ZXb51L8IZKod3r0sZ
         x2Tw==
X-Gm-Message-State: AB4q+uGTYUzOyC4g9NWQBPMQ59EAnZg1KKU5FssZTRgTcjJkrQ21WgLV
	BKSsF2RH4J1uk62tttz0TCs1ysBuWFlld8wQylyOaizuUCXkHc2pBAz6gJA1MV9mhz31CY71NXG
	4lwbRGbXs3m887wqOQtTqgfPmh8D9i9/tHqDwQFrY6YvGpS4l3I7txpQXdzQgu4mZFM8f
X-Gm-Gg: AZFdTZfX721L9HKmyJPf0lSdt5xVqxqrrcphPoWM2loMjzJo2prxrRhVxShUE+cQw72
	ICSvTxxRbkIsIaSn8S3PH6lg166oSNfize61hsoolYEQbNc6rZq43qXNhPhkgYw8HMaptecVpUX
	zdmG8T4asApzmhKiihuF+oyHwsn/bUplMg67ucotZwwbHvFa4PMlizIN6PWzzQFGHodrNwDoK8f
	M9vOh9/hHpVFrze0BehvCoFgioxUhawPgZaiH4nrGnFwLupW8N9csaYoH/uFoMig9hfPZlO0udV
	ZhoNgX/F4jORTxvhVdYQ0oU7kRnqOd7n3Ckv6hRW7I/BsG7fLbRUpafi20pSchN+nIYB2OnEgrw
	u1vYE60b5b1V5KoNYHDcTDszpqWsNdgKhdyihE8F4c2LrnDETtmdFHH0f6Z3yuSx3mRg7kUrKgQ
	VTfIts8VuQO0XEhI+uFX4=
X-Received: by 2002:a05:6a00:4107:b0:8e0:6d07:f113 with SMTP id d2e1a72fcca58-8f274e27282mr23437082b3a.56.1798720532991;
        Thu, 31 Dec 2026 04:35:32 -0800 (PST)
X-Received: by 2002:a05:6a00:4107:b0:8e0:6d07:f113 with SMTP id d2e1a72fcca58-8f274e27282mr23437061b3a.56.1798720532516;
        Thu, 31 Dec 2026 04:35:32 -0800 (PST)
Received: from hu-mchunara-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246252457sm27129217b3a.22.2026.12.31.04.35.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:35:32 -0800 (PST)
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 18:05:10 +0530
Subject: [PATCH v8 3/4] mmc: sdhci-msm: Add Device tree parsing logic for
 DLL settings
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
Message-Id: <20261231-sdhci_dll_presets-v8-3-e74ed06bbc97@oss.qualcomm.com>
References: <20261231-sdhci_dll_presets-v8-0-e74ed06bbc97@oss.qualcomm.com>
In-Reply-To: <20261231-sdhci_dll_presets-v8-0-e74ed06bbc97@oss.qualcomm.com>
To: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Monish Chunara <monish.chunara@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-mmc@vger.kernel.org,
        devicetree@vger.kernel.org,
        Monish Chunara <monish.chunara@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Sachin Gupta <quic_sachgupt@quicinc.com>,
        Ram Prakash Gupta <quic_rampraka@quicinc.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798720512; l=3576;
 i=monish.chunara@oss.qualcomm.com; s=20261028; h=from:subject:message-id;
 bh=iWWFEnBE771QaHlnMVAhfZw1Ov9k5CfG8jTYG+0kEjc=;
 b=re+f97ATh0vA0Q25IHHDnNmeKaV249iBIAUDnV/k5Vj4lHrvWEPxtHGxfonwzwETsqNK4fIsa
 RcOlEr56dTUCf0wa6zispusxwB9BTMVUuLuVH1UYPpM/5McNMqQp46S
X-Developer-Key: i=monish.chunara@oss.qualcomm.com; a=ed25519;
 pk=R2RFu13c+46gfzaTikqwEg+aoiYYnnwa2sLE2QOs+lY=
X-Proofpoint-GUID: SbeEYhKjRLbjw0TNKCmyDtdq3_QpTdu1
X-Authority-Analysis: v=2.4 cv=X+/Hu2Te c=1 sm=1 tr=0 ts=6b364c16 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=at_1g-YjuaRH0cmTjh4A:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0OSBTYWx0ZWRfXyBFzfWngoE0x
 D0ahCelcHUKNdZ/04PzGPHhMDg26ZXrtDZizChJrFXKeQDCWJnjPgVIBtzpSXwuHz4vQLgaoJ5i
 YXVCrH8kxlaDqTo2zrCNQg3iHU5jcatl0hQZbSshw/pyYutcD9hxH0uMvtQt/24rVZKiFVi2K1Q
 q9Ew1IfflaLA/D19b6ffHFdQnUzJFwEDNf0KEH+u6Ta5EVeK5lP0DmOsrQ+guAZDOLkw1NI6bGn
 s/wlW8lIBwUOOfjKAeDZ/lYYqZvaaedEZNvurL2CAU/lbxOjap3lNl9+vKxmJ1DtmsLZu5TqrL9
 ZDLn66J6TDBV3xSKhKeET9ucDT1Laj247vt59r5YY5i6NNCFg+vhldicXi8y640rMyKqNrGjowg
 ut20r4Le17psX9wRZwDs65VVIVHSDYNEdvmW/tMTrrmHlSSyjGEvbYsTLCUhke2q9nQQVHLzX6D
 23iq/17NiPrKYGDcK/A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0OSBTYWx0ZWRfX+qo0DfgQ4cfm
 eyEM+Tvnp2a3kK77Iy2+bwcIP9ZQ5vcSYPCi+fLi0Bej0/fB343G/HzGeNpuS0hFQPt4quodKbm
 pp1AXqanPEY8hFqm6iG5kDoH9y9PfM4=
X-Proofpoint-ORIG-GUID: SbeEYhKjRLbjw0TNKCmyDtdq3_QpTdu1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 adultscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310049

From: Sachin Gupta <quic_sachgupt@quicinc.com>

SDHC instances with the newer (artanis) DLL need five DLL related
registers, DLL_CONFIG, DLL_CONFIG_2, DLL_CONFIG_3, DLL_USER_CTRL and
DDR_CONFIG, to be programmed with board and instance specific values,
separately for HS400 and HS200 modes. Programming only the single
qcom,dll-config and qcom,ddr-config values results in non-optimal data
sampling on such instances, and CRC errors are seen in HS200 and HS400
modes.

There is no hardware register that identifies the DLL type, so the
presence of the qcom,dll-presets property is used to determine it.

Parse qcom,dll-presets during probe into per-mode DLL settings and mark
the host as having the artanis DLL when all ten values are present. Fail
the probe if the property is present but malformed. The parsed values are
used to program the DLL in a follow-up patch. Hosts without the property
keep using the existing qcom,dll-config and qcom,ddr-config values, so
older targets are not affected.

Signed-off-by: Sachin Gupta <quic_sachgupt@quicinc.com>
Signed-off-by: Ram Prakash Gupta <quic_rampraka@quicinc.com>
Co-developed-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
---
 drivers/mmc/host/sdhci-msm.c | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/drivers/mmc/host/sdhci-msm.c b/drivers/mmc/host/sdhci-msm.c
index 364786d95661..3e7bca263516 100644
--- a/drivers/mmc/host/sdhci-msm.c
+++ b/drivers/mmc/host/sdhci-msm.c
@@ -277,6 +277,15 @@ struct sdhci_msm_variant_info {
 	const struct sdhci_msm_offset *offset;
 };
 
+/* DLL registers which needs be programmed with dll-presets. */
+struct sdhci_msm_dll {
+	u32 dll_config;
+	u32 dll_config_2;
+	u32 dll_config_3;
+	u32 dll_usr_ctl;
+	u32 ddr_config;
+};
+
 struct sdhci_msm_host {
 	struct platform_device *pdev;
 	void __iomem *core_mem;	/* MSM SDCC mapped address */
@@ -285,6 +294,7 @@ struct sdhci_msm_host {
 	struct clk *xo_clk;	/* TCXO clk needed for FLL feature of cm_dll*/
 	/* core, iface, cal and sleep clocks */
 	struct clk_bulk_data bulk_clks[4];
+	struct sdhci_msm_dll dll[2];
 #ifdef CONFIG_MMC_CRYPTO
 	struct qcom_ice *ice;
 #endif
@@ -314,6 +324,7 @@ struct sdhci_msm_host {
 	u32 ddr_config;
 	bool vqmmc_enabled;
 	bool non_cqe_ice_init_done;
+	bool artanis_dll;
 };
 
 static const struct sdhci_msm_offset *sdhci_priv_msm_offset(struct sdhci_host *host)
@@ -2654,6 +2665,23 @@ static int sdhci_msm_gcc_reset(struct device *dev, struct sdhci_host *host)
 	return ret;
 }
 
+#define DLL_SIZE 10
+static int sdhci_msm_dt_parse_dll_info(struct device *dev, struct sdhci_msm_host *msm_host)
+{
+	u32 *dll_table = &msm_host->dll[0].dll_config;
+	int ret;
+
+	msm_host->artanis_dll = false;
+
+	ret = of_property_read_variable_u32_array(dev->of_node,
+						  "qcom,dll-presets",
+						  dll_table, DLL_SIZE, DLL_SIZE);
+	if (ret == DLL_SIZE)
+		msm_host->artanis_dll = true;
+
+	return ret;
+}
+
 static int sdhci_msm_probe(struct platform_device *pdev)
 {
 	struct sdhci_host *host;
@@ -2700,6 +2728,13 @@ static int sdhci_msm_probe(struct platform_device *pdev)
 
 	msm_host->saved_tuning_phase = INVALID_TUNING_PHASE;
 
+	/* Parse optional DLL presets from DT */
+	ret = sdhci_msm_dt_parse_dll_info(&pdev->dev, msm_host);
+	if (ret == -ENODATA || ret == -EOVERFLOW) {
+		dev_err(&pdev->dev, "Bad DLL in dt (%d)\n", ret);
+		return ret;
+	}
+
 	ret = sdhci_msm_gcc_reset(&pdev->dev, host);
 	if (ret)
 		return ret;

-- 
2.34.1

