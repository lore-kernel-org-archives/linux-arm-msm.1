Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345522;
	b=mPprit2exR1L9dryy5ZJCi/gtgI0TmQT3ZuslVMhulHXpJRcbhdS/Ob8Tfw+DbxlDZkm
	 j4SQxp7x0TY15aeS5Ko6ABGj4FV4WPR22TCp7pWFpdsBo8mKPbaaQcW918DwdBsHDlgya
	 IxbrI4jMaK9iaexKFe1Wv9Wbj3ErioJzPdAs6x288tZDVLM26LSCykoSob//n2VwjyFLl
	 5sNlFNTCX7AkvZow4CaIv0woPpLohooxilmDK/tLYeHM+eJlTFP+rYfXH7oPAx5KEnRho
	 /hqM9sc0fJVpJRrfdy4EfWUoPSKCACMx4Ap379TuB2xZjP7t/Pw1qqinnm3IviiPz8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345522;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MEUNnepu7On2EVOvKN1c0RDh8FvomX8zt/nprv5y/vg=;
	b=mgXTTr6SSx2t2tCJCLInn81MgzPgUvhGDsk1RqBd3pMR+QDsJH5BpKTV0ozwkXkoP1M3
	 rdybDRLhnVqzqD1Nahwra4z/NTvj6JXv1agINKjPP2Ai/M9jB+KwzTw/nvqwKVuJF6Rm+
	 Oq8PKuSTyDoQl9k1yjd0io/tfC2+OXUdGDZAY+5Yyc2bixXa+21zel3ml3J5zgWshFjHM
	 86m4qSMqviWEj776UU89w38Fa2DzQnrV73sA0qPMMH0qM7m2NOB+37zGdG9vA6Ie3OOVD
	 RRmstTm56ga6h2jMCufDxWnujYW+mkqfzv/bWoxgiWXlqzG5hYYgDCFKofv7juyz+qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NqpQW1sf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MqST6NLF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C81AD606A33C
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:38:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C81AD606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NqpQW1sf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MqST6NLF
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1bro4090807
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:38:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MEUNnepu7On2EVOvKN1c0RDh8FvomX8zt/nprv5y/vg=; b=NqpQW1sf7Y8btwGO
	7sWN5JQ9ch2yIhJ/TzTDOA/NZvGE+0PZxSP9k+8a42LAhWxQn54qJg+htIUj4kvo
	c+mZrH/F4D8GHZb1u3F/lbDtl9+rutCM/3DI4MAuPegIZ+6B+cF74luzL7RRjAkl
	VB98ENAiYpJ+1pxs6r3fuUOwi8a1PNTZ6q7/h8uCs3dspgR9Q7c6ULU79wDZtTca
	Zn/0kGDMmkeJgwp+EDQ/wF1ZfbMcfBhS/CjpfHAsk15HerAIxTIKgTePbPHgGt4v
	ntN1LwwSB2G6kR/oegPJi9UWaHDR05j7AmVJvSr6ox6uc6LRrV/wDmfMPkhjP763
	28N3xQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sbuun-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:38:40 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e009724a28so1010040b3a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 06:38:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797345520; x=1797950320; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MEUNnepu7On2EVOvKN1c0RDh8FvomX8zt/nprv5y/vg=;
        b=MqST6NLF+84LRZSDQoVr4fHQsgs66CNJvR6N2rIXxss3BV1kGGIkJkTFw+pyOQGjSy
         EL1EEM6GRiZan2HpME9gNrlSNbyOuExKeKpiuPRwHB9bVi9lodMNogV+ovXpd8gzy9n7
         2rnbSf58jIu/IoRLld6q6+63sdWoP8s1zDq+LRMshYJl5RcWhUbSz0bgvHpJI5s38l8H
         hpEm7IeA6+Vvbkzu5ueycwT79R1lGSSEzvrSGOwkZCeQGckqxQjYV1nE0UIT14BvXEgi
         hW5Sa1XYKo6aXMOm5fNlBwrhAtQWu5Hv2d8Zw6uKmMKFoTAf72JWccK6qRiaN+EClGM5
         evAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345520; x=1797950320;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MEUNnepu7On2EVOvKN1c0RDh8FvomX8zt/nprv5y/vg=;
        b=vg3jz3ICz5uIGS/8ouzZ7QPys3oa+kaMxh+1FiZBsiJd/rBPvc0fzbJTVhofbwf5yD
         wy23JF8+mZqIWUsDoCWDz0dotAoPG7eVL+Y0bSu8LiD7DN+Th72IFVTKKnhJCwe6YQsb
         LgBCDW341b7M2qsDseRmiiR/pwwyTYSfr+iwMdu8u09G92/74noGRNReB8O345R74oPt
         Y7dVmK+Xk4Va69ji2k/nV0bvly1bpJXhaBHM1OVq3j9RPiT4+fvebmWFAxyCrZjlvF8a
         l5XQe6LbO7lKXfanV8UhdeqMWOx+fuYBTM7eB+vBlx21JTz6XC4CeK0QM7fkpu/gaq9R
         Qi+Q==
X-Forwarded-Encrypted: i=1; AL+hErGzDyF07XK2HVIV7AbgbEULo5EoJH2fXJjoeV82x08qgtPqyJyaU+ME6jINCNf3oxDUJucp6Qs8rKWttdck@vger.kernel.org
X-Gm-Message-State: AB4q+uFwW2n/Jz8dT+pb6vCfBlLhGwont5xPnEvl4qjBa3SsQRPK0Uvf
	bd4yGOgkz295OdKUmb9gHmx+CEl/JzrZyTXsNvSQROve95x65unBWzwEboeoHGZqxPGdX7wJAuQ
	dcS/vHzW/a1lrB113m6Pt5jXmd6kuLaBQ5/4d+htc97FESQXhyLu+TCsMQ/0sxQ23XmcS
X-Gm-Gg: AZFdTZdnQ0B9TlGgIEbYxyYaCdyC67CVNAQaDruAVZ0yPc32Ndz+0heD0Pr4ujy1eKy
	+dd0MBDlw2x5Oj/TQfSYImdyQ9Wm1odcxpTgFExwzrsS9dZNKkiH2GLbZskSy9Zxu8fVvEPAytm
	oAsh3UQy5R9pskaDuIjfrKl24b9fSjG85xRpkt+e/wRndRiYSSIk4pPMzzIkWa+ZGzW/N/jIPLc
	pYx3eriZAklulG7351N7bgMCosmRggUyV3cdTVjAgmjeVKRoti2wj7abmMqoNyXVEjvZDSRQ2GJ
	36NM5ph4jjzs1pqLyPB+NsCrB0MQYxVAv0UpHydyUaOA28V0XMPme3fds4H3JcbT7ZR8KSLMfyG
	7skwDU4nz7MR9YK7AKhYo4/TZPDBfcseItrbonPggaEgNDi5/YaIehhekv9O7nwLWW9VWaa0Yjg
	v3P+mGEyVw/YTugg==
X-Received: by 2002:a17:90a:ec8f:b0:3ad:ce34:f63c with SMTP id 98e67ed59e1d1-3b8ea002fb7mr7670219a91.30.1797345519771;
        Tue, 15 Dec 2026 06:38:39 -0800 (PST)
X-Received: by 2002:a17:90a:ec8f:b0:3ad:ce34:f63c with SMTP id 98e67ed59e1d1-3b8ea002fb7mr7670177a91.30.1797345519236;
        Tue, 15 Dec 2026 06:38:39 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90bc98bsm15292878a91.0.2026.12.15.06.38.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:38:38 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:07:55 +0530
Subject: [PATCH v8 7/7] mfd: qcom-pm8008: Tolerate missing interrupt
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
Message-Id: <20261215-pm8010_i2c_support-v8-7-bcc15d4e5c75@oss.qualcomm.com>
References: <20261215-pm8010_i2c_support-v8-0-bcc15d4e5c75@oss.qualcomm.com>
In-Reply-To: <20261215-pm8010_i2c_support-v8-0-bcc15d4e5c75@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797345478; l=4642;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=bzuras7slVysESv2t+Dvtqwt02xmmwE+qu9M3jJa0No=;
 b=CroDZ4na4hUxO3BtX2z6N3u1j3vnEwLx+rmGpS9QAAD1SEiMnlSm/am1vb3hW/tHCRWV0CxFM
 YSR8/WJCLGuAiE/swwQP6wXKJw+NezFJRoSrwKG5JJyUext2U5oCbH4
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfX6w8TzG5idsBL
 3xubGuujCcJ64y7sdNf9qqz9g7EvwdzMDlcvNKaRoL+ITevYz0KRc4ocYx0rZaHt+N4YqaF3GkL
 O/E26m+yXAC2REsoPhRhKj76NugCGgQ=
X-Proofpoint-GUID: OqiWEx9EnI6kbOlwiLQko6GydZiqpyIb
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b2150f0 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=lbcZtXRpr0qBkvjFNboA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: OqiWEx9EnI6kbOlwiLQko6GydZiqpyIb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfX7T9aLTstbkXV
 Awa0pC7gL7/X2+w5iOLg85l/wnXync0On95RBj+CrlfisO8F00yKPrjOAYvFQm89MoT+BtrJO/g
 ShIqgFajB1MjWjqIj8uOz1iH4yJnzaVhMQ6+AJ5FzsQuUmzjD7fiA+WNoZZXUddBkiC2q9UTRS0
 zxtipAqnV2jNNBBlexAYsinqBRr+z+mCO5waPr9BWV0Rq8lIv/W5UcAwq4TkMX2lvjLIXvQR9vt
 bcdQQj+pW2r7O4byQl11m3abo6KoGFUMotxkvUP3Yi1xcJ9TZgKx3RfOXZCHxd44pZgEgaYM4yO
 Ddqzqtiei1iu3Kjed5z/eBN7UfUvEMzRSNMWHgwXkp6Bsnk20F7+BoEBqhvqgoAUX1C10jLV3M9
 uT1Fq/Kv9atrmiTzzEFt2OgT/gab/T9O6W8O6uC3VC64C7KU0erp7f9gmm9Mkz+j+M2v9jM6U8Q
 NAjmwj5WtLYpf2lVxtg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150058

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

PM8010 is often wired up with the interrupt pin tied to ground. Only
register the IRQ infrastructure if we have a parent irq.

When there is no parent IRQ, also skip adding the qpnp-temp-alarm MFD
cell and its IRQ resource, since that cell depends on the IRQ domain
created by pm8008_irq_config().

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Co-developed-by: Dhruvin Rajpura <drajpura@qti.qualcomm.com>
Signed-off-by: Dhruvin Rajpura <drajpura@qti.qualcomm.com>
Tested-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com> # Glymur CRD
Tested-by: Burke Cates <burke.cates@gmail.com> # ASUS Zenbook A16 (UX3607OA)
Tested-by: Christian Cortner <ccortner@gmail.com> # Asus Zenbook A16 (UX3607OA)
Co-developed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 drivers/mfd/qcom-pm8008.c | 82 ++++++++++++++++++++++++++++++++++-------------
 1 file changed, 60 insertions(+), 22 deletions(-)

diff --git a/drivers/mfd/qcom-pm8008.c b/drivers/mfd/qcom-pm8008.c
index e127b6fce849..968af642a934 100644
--- a/drivers/mfd/qcom-pm8008.c
+++ b/drivers/mfd/qcom-pm8008.c
@@ -208,6 +208,14 @@ static const struct mfd_cell pm8010_cells[] = {
 	MFD_CELL_RES("qpnp-temp-alarm", pm8008_temp_res),
 };
 
+static const struct mfd_cell pm8008_no_irq_cells[] = {
+	MFD_CELL_NAME("pm8008-regulator"),
+};
+
+static const struct mfd_cell pm8010_no_irq_cells[] = {
+	MFD_CELL_NAME("pm8010-regulator"),
+};
+
 static void devm_irq_domain_fwnode_release(void *data)
 {
 	struct fwnode_handle *fwnode = data;
@@ -215,20 +223,51 @@ static void devm_irq_domain_fwnode_release(void *data)
 	irq_domain_free_fwnode(fwnode);
 }
 
+static int pm8008_irq_config(struct device *dev, int irq, struct regmap *regmap,
+			     const struct regmap_irq_chip *irq_chip_desc,
+			     struct regmap_irq_chip_data **irq_data)
+{
+	struct fwnode_handle *fwnode;
+	char *name;
+	int ret;
+
+	name = devm_kasprintf(dev, GFP_KERNEL, "%pOF-internal", dev->of_node);
+	if (!name)
+		return -ENOMEM;
+
+	name = strreplace(name, '/', ':');
+
+	fwnode = irq_domain_alloc_named_fwnode(name);
+	if (!fwnode)
+		return -ENOMEM;
+
+	ret = devm_add_action_or_reset(dev, devm_irq_domain_fwnode_release, fwnode);
+	if (ret)
+		return ret;
+
+	ret = devm_regmap_add_irq_chip_fwnode(dev, fwnode, regmap, irq,
+					      IRQF_SHARED, 0, irq_chip_desc,
+					      irq_data);
+	if (ret) {
+		dev_err(dev, "failed to add IRQ chip: %d\n", ret);
+		return ret;
+	}
+
+	return 0;
+}
+
 static int pm8008_probe(struct i2c_client *client)
 {
-	struct regmap_irq_chip_data *irq_data;
+	struct regmap_irq_chip_data *irq_data = NULL;
 	const struct regmap_irq_chip *irq_chip_desc;
 	struct device *dev = &client->dev;
 	const struct mfd_cell *mfd_cells;
 	struct regmap *regmap, *regmap2;
-	struct fwnode_handle *fwnode;
 	struct i2c_client *dummy;
 	struct gpio_desc *reset;
 	unsigned long pmic_type;
 	const void *match_data;
 	int num_mfd_cells;
-	char *name;
 	int ret;
 
 	match_data = of_device_get_match_data(dev);
@@ -255,6 +294,19 @@ static int pm8008_probe(struct i2c_client *client)
 		return -EINVAL;
 	}
 
+	if (!client->irq) {
+		switch (pmic_type) {
+		case TYPE_PM8008:
+			mfd_cells = pm8008_no_irq_cells;
+			num_mfd_cells = ARRAY_SIZE(pm8008_no_irq_cells);
+			break;
+		case TYPE_PM8010:
+			mfd_cells = pm8010_no_irq_cells;
+			num_mfd_cells = ARRAY_SIZE(pm8010_no_irq_cells);
+			break;
+		}
+	}
+
 	dummy = devm_i2c_new_dummy_device(dev, client->adapter, client->addr + 1);
 	if (IS_ERR(dummy)) {
 		ret = PTR_ERR(dummy);
@@ -285,25 +337,11 @@ static int pm8008_probe(struct i2c_client *client)
 	 */
 	usleep_range(1000, 2000);
 
-	name = devm_kasprintf(dev, GFP_KERNEL, "%pOF-internal", dev->of_node);
-	if (!name)
-		return -ENOMEM;
-
-	name = strreplace(name, '/', ':');
-
-	fwnode = irq_domain_alloc_named_fwnode(name);
-	if (!fwnode)
-		return -ENOMEM;
-
-	ret = devm_add_action_or_reset(dev, devm_irq_domain_fwnode_release, fwnode);
-	if (ret)
-		return ret;
-
-	ret = devm_regmap_add_irq_chip_fwnode(dev, fwnode, regmap, client->irq,
-				IRQF_SHARED, 0, irq_chip_desc, &irq_data);
-	if (ret) {
-		dev_err(dev, "failed to add IRQ chip: %d\n", ret);
-		return ret;
+	if (client->irq) {
+		ret = pm8008_irq_config(dev, client->irq, regmap, irq_chip_desc,
+					&irq_data);
+		if (ret)
+			return ret;
 	}
 
 	return devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO, mfd_cells,

-- 
2.43.0

