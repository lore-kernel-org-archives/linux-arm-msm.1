Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985054;
	b=OnA7E9Xw8A9fJYfPhvSwuWOJmZU8H8CfbpB5BKX7+hko9qbAhp1FCg5j7BSVfrn8Ykq+
	 nKYBw/z4mj9sVFn7r7lCrBFfGFbgpGKqReluvupo/UHTbM8NJ0r2HbOiCcD+ggzOhufAS
	 iegCh5PHIgfq0lWJ/3eWKLXCalrn5vlGxMI9tTCS+BJVNxd2W33iKOKl6NwupT/tl5o7a
	 YyTN08fmIRA2YrL38poAAI4r61ryiQuLzkTKhe/aQ0WUjgDbA4Dx8D0J6/BxUDaSxzN5J
	 D25KKwE+VEFmhNXA4dRgRJn7z0B918rAPms0sannnKsBDR+Qd+zaeRzie5HY2GgHOuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985054;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9IH0vGEEuT6yfZgt2XLd62gyuiiO4CXY9nBvIgin6ZU=;
	b=dy6yrKEoK5SZF76izOTiXZ+8dO8tpujLkfMrIsLVyr9cxswVpdafrtsqov+g5y7XGrH8
	 yZfZ6OqK5e4W1QapApVBI4i9/aoJZmd0UcKrsocz2DP4NT/r71zKeqm2vsynX3bR3N5mL
	 JCj1qIxaztjcS4O/GV3SfdY5eJSkMdKFNzrjL4me9hcYwJ5o9WSMV2/JAjVhoj33csFPL
	 46aFURcBQ/O5l/P+2dQ6WjpaN4EPkQ5qM7wmnf5gJ/uw5x7R3+6/xVkNhgM1kniWfVYYE
	 7FR+0U7FN2Q0V2rgRhwW2ddBs4xEEksBRnzoNfKzio8swQgjVJPENnmBFWeYdS63UMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lNHdPdnL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nardk6kA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EBD8606A336
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:17:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EBD8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lNHdPdnL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nardk6kA
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKb0UO368903
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:17:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9IH0vGEEuT6yfZgt2XLd62gyuiiO4CXY9nBvIgin6ZU=; b=lNHdPdnLBqpmeVy3
	mVIv1Adj70XwJH00pnHdO/ZVx77m3Lkycna0hOkzdmoJelZyCH78BB6bOnrj7Cin
	KVKTaW0Jpz/QKPaCatxMKCj8N1g2jZUT2eiZtzunZUYbKYBLan9u7xiRNM25HxXl
	rRXAuOhMl5oP/BqwmYPinAmcENcXzpVvdZRLyw1qgFweMgdnLUZBKJAnvPRzTZlX
	Llmk7CTIWy5Wh4j/yboiOQyXpDY0iXhiL0B/c6DittUsIOVtC2FiAWj5mBC1lqNS
	7AElzFWDiV4JZZME0XmB199vB/j2KMLYTbFlCoArrhZF9strah5HUkjjwwgSe/Di
	kjlm5A==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr0bg8jw0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:17:32 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9523d235933so181271785a.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 16:17:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985052; x=1798589852; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9IH0vGEEuT6yfZgt2XLd62gyuiiO4CXY9nBvIgin6ZU=;
        b=Nardk6kA5C4qfZkWV4ABGqelMn9qZ/i0fXc7zpidGTRUKdIysi2DecxRKxZghGk2ny
         OekKO0aqZ0xjhBOSI23eBTiRku72jtucOmjIkPqVQtw4jJEZSDTwV2oKwUO+9K5t/Fw3
         z6MHIT+zadlK8J88AkTYhMqc4NZy91YdaCEDKpCZSqikdAt2kBaGiIBgQ1Cvua7A9xqN
         ZJNGT/lA9IxZetbR9SVpbrymIqwamNxQC75NxHSxkrRzVOrlNbBUrKa3xAAbQvmNm9hu
         29p1Ao8mi3bu/cRVUheMEXkqm4iq1WefbsRHtdKAVH/P6HVZ+jaIkkOJ36WuKoUD2kNH
         D88Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985052; x=1798589852;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9IH0vGEEuT6yfZgt2XLd62gyuiiO4CXY9nBvIgin6ZU=;
        b=rtuwl8oUCpSS6fiL50VbQCN6AL0hZcvmF/8QDNt96C48SE7IYIqzBSossVpjq8bP3u
         uDIlag/PicVPlAPWGN9SsPM312bUjUeUXjPla3myBsKiccO/eaFWlvOCxyVtCLRG1zuI
         tiECbjafvszB3TpNR79733ReLGqgPCv5Foi/WWkLbHURZgJLyhK4WENNLFvhzT0Vni+U
         vAr7FJYFKPGo+bIg1YdJMn3xhLGLBpOuZgIz8cfjZ5aRm+nJ/Um5EMFRxlWAQfKI2ftg
         YkxooaJGTwq0Qy/BSnJLzaB/lGHuZmaZRnjzrgpJ6wlq2VHkiQiR2wSLPCc4Ts9cyCSl
         eO4Q==
X-Forwarded-Encrypted: i=1; AL+hErENHtwezppCX6SeUCkFlgoXg3lxrc4cdVP0bxKe3z4f4SYLx9PVU06nnMyK9AcqN5EALP56ooJpvUNWo5IF@vger.kernel.org
X-Gm-Message-State: AB4q+uEpGw+N+dHLP+mTP4TiBAYCuIaL37ss9ch8+D4JjTDwv/Cb7T3H
	0AtrNrqv58BPotVNEiSqzCpq15bVYe+ap6FrS7W9sq16rXsmXxVAE4AxaOSIdr/b0N31MDi7Uzb
	dOXOM7yRomsDnXMpEsHQZljYccASaVDOlAKxDn6mSwY8jJVbmnxiI/zr6IqFq4ExX8dD4YbmjC4
	oY
X-Gm-Gg: AZFdTZeS0zmPjy5sZfZ8I8HaLvoYfRMSTcUJTyX2Afhz4QsdWDleuFSN9XY+DfcYYjC
	IMLQ4NA8KkD4kCeLyAX0+Ft8x/+VBvWcFLoIFABfM88YFVxy29osxe/LP5BKYmAblwNc/Cix3wk
	fU1BBCXe01YJ0W9LJ47h+NF+clTiM6xaUdLAPm0xaV/dg6LnWljSnVdtuSaqaFer860aClymyo/
	XR3k4UbnScFqqt2RXR5yBwP44TcRNpgSP0Sooi93GXemIUQQ/NT5zcsR/5lrIAJUkjq0A12UMYn
	gb2vMVDyKRnmW5UYNYyQ4k9Wv+4BiatPgakSf01kL4j+y0eE0ICn3jjSwYex2WLroYsppu3Jlx6
	NZlcouyfKXPavBj//dUBuF7K+JEsrAJUf3/8/bnBckwlZKafZ1tB6AX2PdKMPLXMGZXhPabJSxj
	a79YvVm6glJNG+xbq4pT6I13P5FTmgYmeBQ+2HZfcwSWqqMvDKduj+CTs+ByWlAwL+PCn4Ca7W
X-Received: by 2002:a05:620a:450b:b0:94d:5ad3:f737 with SMTP id af79cd13be357-9562d1841bamr677437485a.25.1797985052323;
        Tue, 22 Dec 2026 16:17:32 -0800 (PST)
X-Received: by 2002:a05:620a:450b:b0:94d:5ad3:f737 with SMTP id af79cd13be357-9562d1841bamr677433185a.25.1797985051830;
        Tue, 22 Dec 2026 16:17:31 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:29 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:16:57 +0200
Subject: [PATCH v3 03/19] iommu/qcom: do the secure init before enabling
 any context bank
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-3-4a3c5e71e61f@oss.qualcomm.com>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
In-Reply-To: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2264;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=/mPwe3Re7kjkt4Dgi5gME3Wcm4Fz83GxsMYGc+cbyHY=;
 b=kA0DAAoBizyKPgIpKNUByyZiAGsrEv7I/yL/wRoBor2Bki5+AP39Bt81sn5cc2Z9gaRJVyLH4
 IkBMwQAAQoAHRYhBExwhJVcsmNW8LiVf4s8ij4CKSjVBQJrKxL+AAoJEIs8ij4CKSjV5lwH/j5j
 Jp3JW3vs4AXONGIWJePNJ3S7YS+sQGqQpM1g83A0S9bWouxeflghi1UTmm+bmNvtvZKzwiDwzsZ
 OfkUKM9seAp6V19aoQIw4bmBsCve3Wea8j1IASghz2DpsB+gOfc7fHQETzv1HUZUJmkie/Oghid
 Z1ZhejIKNKyO/CT6RSjmt7VmTfdi9LdIdCHP2O7cLPrkmxI4yE9UcR9IKg58AijgyKDq+2+uxAl
 Oej1fwkvUGIcTqCt0UgL/jYVo1EsA+/NkWjUQsOSl7I20cKFt7LrYlWSLifDhA4qS+HhJ0lyW+c
 XhOxAvXGJU2hn5Vjy//nfRZmiPQGeSu1iAoQnRQ=
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: iWy-72fdpcQKI-shPAb70DdWzSuhxd4N
X-Authority-Analysis: v=2.4 cv=c/0+0h9l c=1 sm=1 tr=0 ts=6b2b131c cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=q-q68KgVEASYoFKMSU8A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: iWy-72fdpcQKI-shPAb70DdWzSuhxd4N
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX+5q/7DjXro+A
 aaYz2WQfahPcwRZJQ+Tr53VNRuhZEAgok9DrsA6T9++3FjMhORtfieg65a145J+JNCSJD11je63
 dLoUocf20ocxmtA0NuvOKz0YGhoM//E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX6JKM+yFlXrJm
 yS6GGyelkBy+Gf1D1T389rwxaCTGgO6PC2oGEBcA9yYRr8tz4K9NVjuykYuSFYOYp4ZhE3pEzb6
 lJ6XbKvUZOcLLuvlqcEcq4UcZmGRr2enhhNHZp6GaA1t43p5ECqv/SmFPXxPT7U4lN+DHZwDxTT
 aus1Ck3zZ84zJXtcCtoHxouV4bJF+4d2bNfCfj9wbZfXXBL9zO8MUVTP7a9ZB6hwLBcYLYeiNSz
 waUnjbDsAgsRQ11vp8FFrAGxhaEgnz6tosCpIg5MlBWvEbZzYBQGquuS8R0ddAua4gl4w+7QOGx
 1w72oqzTTipKOAPBDGVbxOLPhqMMTJ0SfIiaknCZEgGMFEmPuddyOOxskxRRliBQmO239bqm1hj
 Bthk5AE8GCP9D9HWYkfZJAVS96XCClCE2dgwywOgkTA8G9JejL4SfpWa2deKyUPokszxv2s0YU0
 g+usXh/9cAQyGtOWfLg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000

If qcom_scm_restore_sec_cfg() fails for one of the context banks of a
device, qcom_iommu_init_domain() frees the page tables, but the context
banks programmed by the earlier loop iterations are left enabled,
translating through the freed tables, with ctx->domain pointing at a
domain which the core is about to free. A fault on such a context bank
then passes the stale domain to report_iommu_fault().

Restore the secure configuration of all the context banks first, before
allocating the page tables and programming any of them, so that a
failure leaves no context bank enabled and no domain pointer published.

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 7ecbf659c626..8e2fb0fd22ff 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -238,6 +238,20 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 		.iommu_dev	= qcom_iommu->dev,
 	};
 
+	for (i = 0; i < fwspec->num_ids; i++) {
+		struct qcom_iommu_ctx *ctx = qcom_iommu->ctxs[fwspec->ids[i]];
+
+		if (ctx->secure_init)
+			continue;
+
+		ret = qcom_scm_restore_sec_cfg(qcom_iommu->sec_id, ctx->asid);
+		if (ret) {
+			dev_err(qcom_iommu->dev, "secure init failed: %d\n", ret);
+			goto out_unlock;
+		}
+		ctx->secure_init = true;
+	}
+
 	qcom_domain->iommu = qcom_iommu;
 	qcom_domain->fwspec = fwspec;
 
@@ -254,15 +268,6 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 	for (i = 0; i < fwspec->num_ids; i++) {
 		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, fwspec->ids[i]);
 
-		if (!ctx->secure_init) {
-			ret = qcom_scm_restore_sec_cfg(qcom_iommu->sec_id, ctx->asid);
-			if (ret) {
-				dev_err(qcom_iommu->dev, "secure init failed: %d\n", ret);
-				goto out_clear_iommu;
-			}
-			ctx->secure_init = true;
-		}
-
 		/* Secured QSMMU-500/QSMMU-v2 contexts cannot be programmed */
 		if (ctx->secured_ctx) {
 			ctx->domain = domain;

-- 
2.47.3

