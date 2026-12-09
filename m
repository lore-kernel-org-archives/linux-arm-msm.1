Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806860;
	b=dC5G7QgEH1USirsl6iiZtbd7/CZPcFN5TJF3bYVPpDmhA4B4aYBIKbB4d1htpU6crlXA
	 UzC23Q9NUC2Z5atEVfQLq1wN/qLyzIt9aCPOaYMKTuA9/4u0CNKkBV7wQmyh9wSu9283B
	 q79zocTBh6A/0vXTeDnkCg5WReUXdJ1PDnxqtnW8Goh4b+hCTRg93b6G2GE3ifi5vIElv
	 lbbtwe+L1+2+WWkEI0zpzpFlMDas5fLpQjI3cHLjxcaCHyurPMnt8S8n+t9iZI/0PjVOk
	 TpIZdSAgGCX0Vz3hmSk8Spr5HC8ZJmWhHdR2GNZJsmi4fvk2uy0YAyLXiEl+lBU4IMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806860;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZtrfsCS2kCSzoZG4RtH5cD+mYQVZOwWDeniH2aDoLZY=;
	b=tMo9PVuzIDiz1Gh148JH3v+nJCjAafDEo9RzEe2RITEAslM2hHylDd2Xz7smfAN3tl/m
	 /DCTUUW8ZGuFrT0sHpLSAVLcQ0/RL7oBfh/wb/iZDV59LYmsaidpBaiwbOu7npL9wAoVq
	 7OUDLoAXxYBUu3stvTktNg4MGjCyny7IxAGM2W5cJULicKE7ErhLlMcRpfCYn0sSQq/GI
	 +Cn0AkVieQnxA94Up+CczfIFRxxDSlAPkLpTahyb5XPe7jGf4SLhhsYz9NqCD2X4Cup9B
	 k75k1coX9r2Knw9F5WIAQLDxrak5s3Wkx5RWKfxVNWVDPZ3VJfKSE5ZZbJL2YIg60Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FcPQ0lfr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=feH4CLhp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7902A606A330
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 09:01:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7902A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FcPQ0lfr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=feH4CLhp
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97a4aT030928
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 09:01:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZtrfsCS2kCSzoZG4RtH5cD+mYQVZOwWDeniH2aDoLZY=; b=FcPQ0lfrtdAL24Aq
	Dqfx8AF7BFxlXV/Xb1fTSO+bvF5iiivWa30iButFUyqwRqMpUGhs4nNDAm1F7AQI
	ksgER5Cz9WP/lPNXw9jolMMMTGWOJ3FTr7iJpmP9W5K+d2h15JymPGPUguL04STi
	WtJ62p/KEDK4PhSVjeiEgFH6f/b9cztrFBz/15m69AkB3lUtw/z6SWVi2+NF/zEG
	eYoizQQYciz072jSWcnJuUe5CALzksnIdbiZzksU1SUJLj3B/18o+LZs2ylKGkxV
	nsnxZuoFyqULvSldw4rEvTMZFRPGOdrLa90l8zWKSj/wmEH674lFfb4qvTykSvcz
	PpsLUQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqbv2tax-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 09:00:59 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f398eed127so8112605ad.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 01:00:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796806859; x=1797411659; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZtrfsCS2kCSzoZG4RtH5cD+mYQVZOwWDeniH2aDoLZY=;
        b=feH4CLhpJvUuLId5z3VGP8wqs1aS48HTr6T5t6L0pIFZVlJYdbWQjP8AecfMxxM2mR
         D5GKS0NaUZYmTxjw55gWZuPwKiN6T7J9WHRt+HwbL7ECoCeR2QoH+DBQi7lDWNpj5bKf
         wYPhMALZL9w2c8CmaelZxCljwJixXLJSO3UMor8IZvzSkZyIOcccSPZ8HZF30S5Z6AES
         8gK2LZ+uiybHPtk7b1Vcei5TJpg3tRFdK95h3mYwTmrMroc0mSTj8v1L71mtEZeXUouD
         f8q2UvymcXXLs56eMFlbHbTqnF1QV1qhP5s8TX8eTx3LaEWzATrVC7r5gc34qiPGPuHy
         qe6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806859; x=1797411659;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZtrfsCS2kCSzoZG4RtH5cD+mYQVZOwWDeniH2aDoLZY=;
        b=Skjv8PDoQqGJGsQfpkhjt+pTZ/0RgdJWDZ6DdhOkeLGJxU24M6gDQ8Zgr79/vMQ2BF
         sxJqFO/bd48gKZDFPGngK1+iTLcGnkHxRlnYgT1iGWRRibu37OcSsIXttVcEKtR1L7Do
         PnTnf1yWag16bfPgmGDQVpeAy4KkKZLrrakg8Kb49yR89hIRissDeiGrqYxI4GrAFyBw
         ZEpyWrXETY7K6ixrannlxtkVjRzHjnmZI0xDztBljbz6bJLXK+B9yYpoeDT0MttNcXvH
         caoF3jKBein0JvY91s4IHW0B5P4WsxR7TJF2FwS7TxeuHOSJlzD8QaZ64JrrQXnWcRjh
         DNWQ==
X-Gm-Message-State: AB4q+uErA7OVPj3tiSD4fRKEWIPYb2QGU5qPTyeWZSbJVoFeRjGi+Vcu
	+8LpSobzGW+RMTz8VLdR6H6kpVhO8ybWprlLWO+xCy3FgHhWgxbuk1GUNEQGn5NoFQB6TONiFeV
	/4/kWpL+AxUwCOi/ffVUgTc4CUGDzUHWCEw09PmmQf2MjwNRUCu17hyTbiOzyNAnS5Qy1
X-Gm-Gg: AZFdTZdNE678k6k1YKjvOPZ0q6u7zzg4ueBJDVLy9twNgQc3OEh0JcPVVbe6drhhE9T
	ye/KZHPIl2fpZNEa0NeXSR6bIs5HEZzqURU+gzHq2/+HiqGMKYK2k8TWz0kvoySOgIONp+6G5f7
	6ip74AO/7Dx9ZWO5H78C3B7+MHQs90/h8Zdy3PkWyPfXwJ+LXatDpwMg1XAPWC/psX3zl2SVeBR
	XUuzI7/ro6p9dYNWbTV7vqqeUspVUCbw6eurk5xgq2Q53Pb7v9CUjfF8dQJD0cGLjLMC56qNqBf
	Jm3ZBTE6yO8t9fcUUjHr4eQFmfCVMGiJEKsm77E0UYfqKAYtDXKEZe+TPH/8fq2SfVoACJuT97G
	f+VIHrv2E4v75+omX5dXcYy47/oCpW6QK3i5QVuN9QOmRbbQbHmy6XHI82osBEIYDj/al83M7NX
	qm
X-Received: by 2002:a17:903:985:b0:2ed:f9c:3e5b with SMTP id d9443c01a7336-2f42c53a0c7mr21091135ad.52.1796806858938;
        Wed, 09 Dec 2026 01:00:58 -0800 (PST)
X-Received: by 2002:a17:903:985:b0:2ed:f9c:3e5b with SMTP id d9443c01a7336-2f42c53a0c7mr21090635ad.52.1796806858433;
        Wed, 09 Dec 2026 01:00:58 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5932sm11963775ad.12.2026.12.09.01.00.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:00:57 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 14:29:34 +0530
Subject: [PATCH v7 11/11] phy: qualcomm: qmp-combo: Fix error propagation
 in qmp_combo_dp_power_on()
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
Message-Id: <20261209-glymur-phy-v3-v7-11-f4fbde8755a0@oss.qualcomm.com>
References: <20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com>
In-Reply-To: <20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Bjorn Andersson <quic_bjorande@quicinc.com>,
        Johan Hovold <johan+linaro@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        Jeff Roach <jeff.roach0@gmail.com>, Luke Macken <luke@phorex.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796806791; l=1753;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=ooOLxcsIy/zKtIeC3wnQ/bPNpzzPP2k7rsFz2aQ9xrY=;
 b=GwkqMbw7nonOKBuxmVYaMPP21o3yLd/eaX3oVK4K15IVzhysw1z5D5rB7SjDdA2plGKNRYEgN
 XHQTJdct0qCBDEazoAtwHiwf+vNkK7P3mbZiw8KoIAplK8E4WyYr/F8
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-GUID: IVat1QcCO8T744Padtu3PZ3FZn16sEnA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX8Vad9NQPd8BA
 GXCRh69wuVwWDHDoU3+IEd8R/a50ayaG4QyemqeFSoomtsczktczrac/43fPc/k5DFzWf2unyNd
 S+SGvIJpwf1VIhHpEm1ZiUMIMIM5s1Yl0OhEODSaqdllAGSldNJ85FyoeEmFv3pmyST209bbRqk
 c82rmeO3MzQju7N90Uwcp7o4/7HjqjfvHCH0YQtj/hDyNhdPrHlLW0+OVDjZMdQS9gkQ0DcPaxX
 ewg+Pbyt4bCX/2/9afKUy78jO3roEEOHJ0ZsviXnStC5HSMA2lpLYqnwDo8nw5Wshl+SheZam+I
 XaCArGbMAYAQFnHfMTDD48t7DHHZpS2BMXRGaJ1HhMMIet8GHYL+pMDtWvzzSEZyDc6HKdxGMGn
 5BeuYj5XoahF93iLTxsgD1S2tjNg8yj91xIwj0IiCoxOfv12l6t08cRIjfYpR3jBxpaULbUPYJ+
 VgB2O5DaBKFIhhTuuWA==
X-Authority-Analysis: v=2.4 cv=G/CJgNk5 c=1 sm=1 tr=0 ts=6b1918cb cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=uxOsGGhB1PPybffeXOwA:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-ORIG-GUID: IVat1QcCO8T744Padtu3PZ3FZn16sEnA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX67XKXLvZONo+
 haWPe4s7VbW0/g6HN772fUGmI9gkB+QBKPe6voe3XW1y41g6xUHGmeQ+g651pFGeb7rBSVYO2Sn
 i1ZGr0PMV92kcXsFq5f+YqHE9i1X7gk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090032

The configure_dp_phy() callback can return an error (e.g. -ETIMEDOUT on
PLL lock failure), but qmp_combo_dp_power_on() was ignoring the return
value and always returning 0.

Capture the return value, skip setting dp_powered_on on failure, and
propagate the error to the caller.

Fixes: 3ade3ede57a00 ("phy: qcom-qmp-combo: separate USB and DP power-on ops")
Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index c3ea5f55e944..0ffd7cc74e58 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -4421,8 +4421,9 @@ static int qmp_combo_dp_power_on(struct phy *phy)
 	const struct qmp_phy_cfg *cfg = qmp->cfg;
 	void __iomem *tx = qmp->dp_tx;
 	void __iomem *tx2 = qmp->dp_tx2;
+	int ret;
 
-	mutex_lock(&qmp->phy_mutex);
+	guard(mutex)(&qmp->phy_mutex);
 
 	qmp_combo_dp_serdes_init(qmp);
 
@@ -4433,12 +4434,14 @@ static int qmp_combo_dp_power_on(struct phy *phy)
 	cfg->configure_dp_tx(qmp);
 
 	/* Configure link rate, swing, etc. */
-	cfg->configure_dp_phy(qmp);
+	ret = cfg->configure_dp_phy(qmp);
+	if (ret) {
+		dev_err(qmp->dev, "DP PHY configuration failed: %d\n", ret);
+		return ret;
+	}
 
 	qmp->dp_powered_on = true;
 
-	mutex_unlock(&qmp->phy_mutex);
-
 	return 0;
 }
 

-- 
2.34.1

