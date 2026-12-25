Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216118;
	b=h7J3R7xZEqr0TYcWQGm85Rrq9Vj36ujnHDfbes5xNZf6cVtLVerGjE2SS/TpYKCmPP9b
	 D98QX2JUko4wHNI/zDzNox1fFeK6k1bIYOMgFyrAljGBfu81uCJbFQDWle5njGyB3K2j/
	 2tWe3BMM2hLrIMrnFpeUSZ8wvdyuHcDg+FR2YhEilcODIrUGc0gM7FqN2USbTpGhRa2Sl
	 CNS1lkK022ExeX5Aq9FwWc/NxtaQD75gAAahEd+c5cnnM4qdVJkIoG7r8KAw3VhagnrH0
	 12ABssS3RS/cCqdqwi8fve2JeHw53r6Lfhxt97b7qd19N3H0T38ukAUWbWPzaYs1mbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216118;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=uTRYqS1IIilmzohjcrbrFH9Yjm7xJANoS0z7NpJmt78=;
	b=iaQzstND3dK2lJzzh+QpFoJZEhf7UeyebXQ0v5ey8BoeHyGr0U/kzJnW8bKyCMy3V7dx
	 St40+i9Wb8RTfn7i7/T0ELB8FTGytGeg6hVcTK4aYNOMgCHHDd1bpT7sjJCORjrABs3d3
	 lwcc9z7udCGn76S4SgR5OuIJttCUzmEMwMyS/L4bxeGRKULbVOsXHjrJwS1ti7FZWOx+K
	 A8ZJQ3bN3C5q+IthRCSKFnHdfjyYqBeJYeWMoz3dhoHQicTm42L29evFczbQmf8E0Sg1E
	 SRh8O09sngPXE8WkOOB2+xvUl21T+vwUVczE+7pX41Kkr3FIbGYI7PICYNGnsLJ7r8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ntPBMVoG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V163Ea01;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75878606A33E
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 16:28:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75878606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ntPBMVoG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V163Ea01
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPG1DcD776679
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 16:28:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uTRYqS1IIilmzohjcrbrFH9Yjm7xJANoS0z7NpJmt78=; b=ntPBMVoGQ6/B7fg3
	UCS5OPDxxkdQuOp55BponGZVgTuDKhw6nK0nobsasPk3r1lvvC5m7TTI/3//zVzM
	/OSOdcH2GeitWbMv1npu715qyCkUQ7iT/H0A3TN7ouLjiHidGNR7hZ3iOgZgZjIq
	EmAeKqwC6GpoBGj1MtEj/LVFGFj1RSSTOGiONRoBpPclDKImwWGiItuL4f8Jrip1
	BU8IZN/CcgdvT/rYZgsUmbHMlOGj4uY54bS/qYsgVlI0cg6C27zqdrLPsjLfF+a6
	RbPTTNPzb+FJNVxDPWubxIRRVXT7fjt67EiY6tN7mvItMcD38janoWt8eaTuyuzu
	4EIPwg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk3v94pt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 16:28:35 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38ab6e9c69bso1457689eec.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 08:28:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798216115; x=1798820915; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uTRYqS1IIilmzohjcrbrFH9Yjm7xJANoS0z7NpJmt78=;
        b=V163Ea01GryIBd6K62c9i3pG9SHvq4ZbqMuFY9wYNVmGRpGsBhZJQuT8tLGaNlyAg9
         RaJjwGbZ03dLfvQT0SQ7f5WAtkBAvO2qZCEU1FiWFGh/Kz8zScm0lhPcB0ZRzLg/vQdR
         zjb5M4HM0MhSt7q577DDqrv37UMA9YGOQmL8MZUgAXXVSlWchkk8hqJrh/kEyhrnN9C3
         BKOCl0IMqyyh8w5jmP4ACKzf6TpXqo2QfKZvhdcwc1vubElHSxQkkn7g3RACzDyvtiPn
         UXQueuIpXPVdQQXDajLW5KFK08qXGMIJ1nWLlP4W1/DXqSP2+zMFlbMt8f/pzQJrBxVl
         0/gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798216115; x=1798820915;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uTRYqS1IIilmzohjcrbrFH9Yjm7xJANoS0z7NpJmt78=;
        b=dGvMoBQJUh2RbP3t9hn6A6WnCO9R8JnmHJolEMyvtZ8VjmgSAP12/OEP+jUj5E3r4O
         KOHJKgr5JIfa4mI31BI+OS3TPCnkm8bz3IbX6TsgwwYXeCbtreQZUGy5APWaxl90aHxZ
         CdrirqKeVAti0PWFse0lwD24I6vnOVqH5PuJ2/OvYG6RgF5PubtMrkh5YBxEAkw1Tlkh
         iwmdwVuBuyHhtX15ZlbhUft2udlzQ6whILVikxsZ6swNnggDJZF2z+ZvoqOWMWcLl3qV
         9H9uZMba4EEgeXdd8opwvCduuJLuFj+5GudfACmCxtman8fBjoP8nCdYoIE/yJ0bXLHv
         FVBQ==
X-Forwarded-Encrypted: i=1; AL+hErGZQB0TsxSE7Kunqk3XR4fSMCh2gAivJluqFDz+O7xCZL6Ov+rc+RM54A730BbtAYyGvSD+okIyWnlTKas6@vger.kernel.org
X-Gm-Message-State: AB4q+uGuW9CtYDDfsJ+dhEj9ObBY1T3gPYW0H1L8DCXei5vYl2MlyRjP
	4JoqnSexGtDlNH4hN0rnyTFASv15D+SW5anOo0ocuVMQpHkC0Kqtx6/xM6u1YhLtedUHDUhBvrk
	7c3QNoiSkrpOv5dqoTCrWp9k4ffKuD6S5VKhS9AWgjCH8+WndvNHDgQPWAIYu5orpkbau
X-Gm-Gg: AZFdTZfxhV7r698gFie3A5v+19OQoBg9TLJfvSFeY/1WU5eXvaOGXOU321PXLsD/jmv
	LIWgyP8lrjAplnCdS+lTBH1ovffYAuu4zCkq9jZqyRsnxcykivznAYud9j5nR/4booRCe9C9naI
	+NHS87+KTzvR4aJQoZMxvUUojs8Ms770qXQFcUJhfQSVC2U2qMl/TIX35FqkPesL+Soc6qYZ0DE
	n64dN/zpkkES2jx+vUXUr/uMR8tj2iqqpg6Nb6jR7faxX/DlHp1pYiPgnYEeQjoyW5m7qnbahtT
	z8M/yrhur79751Ox9ibcPFXypkZC+3jorOp63eFMAgKdb8DoGta9d+Eb9pthnDcr7N2E8o3lJgS
	rjWqy1Emk3lv0eBpIiOfqDJIdG+GTAVZPp9wnGlAvbCmssPqt0ZQpJulgtHyh+wNHZoqqndkCYd
	kYCGyGR6L0jfMVJJ8=
X-Received: by 2002:a05:701b:4660:10b0:1c1:506b:6f60 with SMTP id a92af1059eb24-1c9b94deeccmr10247619c88.28.1798216114549;
        Fri, 25 Dec 2026 08:28:34 -0800 (PST)
X-Received: by 2002:a05:701b:4660:10b0:1c1:506b:6f60 with SMTP id a92af1059eb24-1c9b94deeccmr10247608c88.28.1798216113989;
        Fri, 25 Dec 2026 08:28:33 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm59840220c88.1.2026.12.25.08.28.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:28:33 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 21:57:41 +0530
Subject: [PATCH v2 05/11] clk: qcom: clk-alpha-pll: Add support for CRM
 based PLL ops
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
Message-Id: <20261225-cesta-sm870-dispcc-v2-5-236c24399aea@oss.qualcomm.com>
References: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
In-Reply-To: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Michael Turquette <mturquette@baylibre.com>,
        Stephen Boyd <sboyd@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
        Maulik Shah <maulik.shah@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfX8xntW671Jkzn
 tjiJYk2CZG6HEZh87PV13orDuW3eSY43cknhUv6Nzuqy3hY2qb7buy8tBxZ9+LFPnxXQLPI4wRb
 PGfEBd8/K1uP7ndEGg/vuDTIgh+feXw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfX8EdLB4mkvwy2
 VvZgudAJGOhK1aaPa6H1n3RkuG2E0Bkhqor9mfeH3mTHGXLy6oXzNhKGIxIcAoi3twrw6bomoqp
 GQuUgOIfac38X1LnaWWcGJ9GCzoCww94R1HOlEag7ShkJq5rlRJxgZz4HdgTGPx8V4QRDpuyaPm
 cmnmfO5YVMc7QAOcMGLeOeqku02byAsFjcyFF+4Z0GmX3CqJdRPQuVtf8regJvQK/Klh6QfLNaZ
 eriJHgET3OLdu/IroCj/ZRLwWJwUmww5B9TL8ozAawwTKaNGVdTe4+n98a0CH55ZKlybKtwnQbZ
 yqrlI27sO7x9F9hoY2R6OqXT6aOkQAyKNQiS0oA/QdZp9j0QjLMXQRyBNl+4N/lZUHjq0BYBEGp
 rZCzkG739o7SQuSD9upnyzAlu3bZKCJm3bVSNZ3GAWGYzcdPfjXCrbwYseEWxVCJjo4ku7N6Gys
 mjtKo1ZsTCKcSp71nDg==
X-Proofpoint-GUID: CVoBWucvf6pNJFcOrPfTBavdkHlbDFGZ
X-Authority-Analysis: v=2.4 cv=AsV7T+9P c=1 sm=1 tr=0 ts=6b2e99b3 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=iwuYTDIbXIfiucFFzfsA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: CVoBWucvf6pNJFcOrPfTBavdkHlbDFGZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250065

Add clock ops for PLLs that are controlled by the CESTA Resource
Manager(CRM). For these PLLs, CRM programs the hardware based on
aggregated votes, so the clock driver does not need to program the
PLL registers directly, but can still model the PLLs and expose
them as parents to RCGs in the common clock framework.

Co-developed-by: Taniya Das <taniya.das@oss.qualcomm.com>
Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/clk/qcom/clk-alpha-pll.c | 7 +++++++
 drivers/clk/qcom/clk-alpha-pll.h | 3 +++
 2 files changed, 10 insertions(+)

diff --git a/drivers/clk/qcom/clk-alpha-pll.c b/drivers/clk/qcom/clk-alpha-pll.c
index 7e8c19218a955660ee88a549d1e05a3e4f65f8af..4843855ca66d7c34b6fa3e7cba8cfc5ee3597cfb 100644
--- a/drivers/clk/qcom/clk-alpha-pll.c
+++ b/drivers/clk/qcom/clk-alpha-pll.c
@@ -2,6 +2,7 @@
 /*
  * Copyright (c) 2015, 2018, The Linux Foundation. All rights reserved.
  * Copyright (c) 2021, 2023-2024, Qualcomm Innovation Center, Inc. All rights reserved.
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
  */
 
 #include <linux/kernel.h>
@@ -2610,6 +2611,12 @@ const struct clk_ops clk_alpha_pll_reset_lucid_evo_ops = {
 };
 EXPORT_SYMBOL_GPL(clk_alpha_pll_reset_lucid_evo_ops);
 
+const struct clk_ops clk_alpha_pll_crm_ops = {
+	.recalc_rate = alpha_pll_lucid_evo_recalc_rate,
+	.determine_rate = clk_alpha_pll_determine_rate,
+};
+EXPORT_SYMBOL_GPL(clk_alpha_pll_crm_ops);
+
 static int alpha_pll_pongo_elu_prepare(struct clk_hw *hw)
 {
 	struct clk_alpha_pll *pll = to_clk_alpha_pll(hw);
diff --git a/drivers/clk/qcom/clk-alpha-pll.h b/drivers/clk/qcom/clk-alpha-pll.h
index 3be0a708a3add9a31defbacd3427bb14b0f23ad9..8701e992a209e7eac3900c596b8bf1f3b7c25c3c 100644
--- a/drivers/clk/qcom/clk-alpha-pll.h
+++ b/drivers/clk/qcom/clk-alpha-pll.h
@@ -2,6 +2,7 @@
 /*
  * Copyright (c) 2015, 2018, 2021 The Linux Foundation. All rights reserved.
  * Copyright (c) 2023 Qualcomm Innovation Center, Inc. All rights reserved.
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
  */
 
 
@@ -227,6 +228,8 @@ extern const struct clk_ops clk_alpha_pll_rivian_evo_ops;
 extern const struct clk_ops clk_alpha_pll_regera_ops;
 extern const struct clk_ops clk_alpha_pll_slew_ops;
 
+extern const struct clk_ops clk_alpha_pll_crm_ops;
+
 void clk_alpha_pll_configure(struct clk_alpha_pll *pll, struct regmap *regmap,
 			     const struct alpha_pll_config *config);
 void clk_huayra_2290_pll_configure(struct clk_alpha_pll *pll, struct regmap *regmap,

-- 
2.56.1

