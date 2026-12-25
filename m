Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216138;
	b=p9gPea+Lqh4MrD6r6GV5cuucrJxx/i6KuqVr1qeGcdpmuXsK35w0J0nG1wgB+GCT9k2D
	 AU8kQsPA4eCZZQXoHHrJGbFbH8nKLWlNLGaBr6iCFZCWKWLLyVnIDW+L+sCVo78Id3WmR
	 hNOSHAD/Av7ZJXfA6pZEddlzdHLJdBCcaGlCiQQVZGlUzZo+J7ggAEwF3/0ItdU8Rw0wq
	 X6bKG/ZBxEReQYttOIa5/+m53mz7PilgqMq3d9TzzuH+YduERYkHjDIzT5R8Fu8jKvBcc
	 vy98TnUidAwQAF66/S/+2aFnp+tbHY7ied+l2mIWtpUGc7sz0Ia6V/BQv/ZTGBbSKAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216138;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3hNYhibyptxZJiSa2Nju9tPl/b/8MHh6PR6jUUBHKPo=;
	b=vneSH35esuOagq15C8X9nYh66j5+gZqzstzMSDCFwc4JCTR+eYMidBjTye2Kv6ErCeY4
	 xLdTuULgIhi5WomTH9NYtCw5McJjYgqKrXghjcrQQUJ46q1BaBAYTgbDKGYY6p5S+3ugf
	 BIp8f7CyVLvsIEB8Q4XUzz11rRqSAGowY0PPV4rf5R4Y+GC0ltLDqNaHEK691XXQuQWZd
	 UtbzoGHBFSI0ITbKUkKd4GYEz5wviCEXcNVxWdX3cO0NsiTOlc76xweUGezKlaP7Q7AQ8
	 gzBbN6gBdQbHdEmirueSBFpsUcQzdlAMItODN3rFWzqg0Zay2SutF/h3rP+gsgBRE6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G0ULCsq3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kaObbQoC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F034606A32A
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 16:28:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F034606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G0ULCsq3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kaObbQoC
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPG1JmO1736502
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 16:28:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3hNYhibyptxZJiSa2Nju9tPl/b/8MHh6PR6jUUBHKPo=; b=G0ULCsq38hYvBeIO
	NPxX2C3oY63H8ba7uJTeEh9oG+o8Ya4xDAd1uy87jBY5gIxRL+ke7nUTBtvHaM0v
	5EU0QxYjprOGTa5kGn6OPYoc5jGgkY1x891T2s1z68bFfJtTuhw3nVgnomk3cBbC
	leBC6aq/+clDcHC4RIqsWFxjkvA8Ou8NagIJdsEt7f9jVJwvgyQYk7F+Hg1tbR0l
	l1rseZLckU9Me4lEU25aPZ+MyOSZHiaeGAt4soGNRbuRe6qyWY4gRgescIZ71qYP
	lYpLZq8/vPqrNsznZHJl1oTcGY5Q7Q7w2nWJp+Y5QjpCO9PSnZKbp0UmEPdqGPTk
	VV/5CQ==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk3wh451-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 16:28:56 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1c68ac7feddso9459212c88.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 08:28:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798216136; x=1798820936; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3hNYhibyptxZJiSa2Nju9tPl/b/8MHh6PR6jUUBHKPo=;
        b=kaObbQoCVUQLdvUuu22I44/Z4ckvjSG3FOnsFUbJgwLRcK7ksJBLxp9jOI+jCpoOuU
         9w9aRgjaudv5Lg3Ck1/TNKQuGT/GjTYbHGkP18hkQXyi3VhgBunvMBtKH0ZSvR3x0283
         4OPoyK+QNNHFcq93xfiue8T2a38VsGEctc+CNjMR+YzKQ9JORmnsYEoCqmurT2zR9NJF
         doBqVnencWntA110Y0eXIr+L54LzjJY9pjiy/dMnHB1XRExAD7Om9jKNy6IdSfkURGIj
         m0tH+yFo1koVA8GDc0Tm2wKiUqND/Uk3BIHATmzvdboL1Rs764cb4BM7U+JD4knRBnNT
         uPog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798216136; x=1798820936;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3hNYhibyptxZJiSa2Nju9tPl/b/8MHh6PR6jUUBHKPo=;
        b=ejfzzp5QowD/mAqPSjiYnUK+2XkpNEL5e7mT44QeQgv7/QPiFXUScgE85A2kVngvhM
         YHNrgUv3RrTGxgoVhBZCgYnCzoBfnKPtP3MHZtfiB7pcpHW/yKGYtoig5G+AUOVX1idD
         L3/E55XImUs05eg/pCoRPZYSYP7JCEZO8tXoxXzH1bSA4csDqv6voz0aFSIoMV5lGmP3
         L7sPgNFZk5bmb82WofcY0X/hAgwI09kfvncXvmfcFtULx/CWbMfLdekGNSU0SyoKdXAu
         QS5JFC6mldY7ebSO+i9A5LL552QkwD4W8S0acPzFHPaXaemFyUxgkYhu6j3OIcnaWOZw
         Zmsg==
X-Forwarded-Encrypted: i=1; AL+hErGmk19Hc410qxqQCTwjqv7eQDRv6iYmu52wdTa9o4KPyyg9uTjCXYC5kPyUfcohwMDmZeT0nkzB4mO1aIX6@vger.kernel.org
X-Gm-Message-State: AB4q+uFlk5P1bKL+Ng8azbft47Cc6ySQtOmyvondElTLF/n6B2c0W5YK
	3vsmE2DU4MEOUlYnXGVgbZkx/o4bZf21ADgLiMb9S+eed64OFGsvwzfVcFYB0WaOznH+znAEGWe
	oC7P8eRPpIZYmEMQM4RYAGz2ldTsoi3PFiY7yca3BB41VPy9fI3x6bXxNTMtaNsXxuffO
X-Gm-Gg: AZFdTZfdpVRTQw1l7teO5H9gdwHfoygDQdT4cErtvGppVHXkjbs+tet5r/uh4KNK0UY
	PQJwLDxLvcHpWME2caa4buauwtbqwfcK2wGL829kHua1Cltx4cY/GUNOxVGISl9kPig1puZeFDP
	KBp1tNUMYAfQxUoSdEgfJcBxgyUUjBoWA43LF+P30W8/d/QfzAhF6rml5losA0tjIIjVWt/ujTm
	dYlzk9i+mWDkaVefb5YlQp/U/qNp1ehAsWbslc6pTF+GfBS2oBvonqGSZWpynhAdUDICnYUwU4P
	IGwF9XstXbXZeH8gi5vjQ/moPP6ncfRMTcO8y0fiteiFxnBOxdioWbHVjJrons5+60CcWlfxlow
	bsim1m06Whj2tG/4rSuFFso7l5F7aKrrqlmdgaIl6cgyXwzce2bwscTxRvhLO/UsHm/HDLpUz45
	oeSspnF5j4YK3d8y8=
X-Received: by 2002:a05:701b:4185:10b0:1b7:7983:6afb with SMTP id a92af1059eb24-1c9b7bc8346mr12280413c88.21.1798216135631;
        Fri, 25 Dec 2026 08:28:55 -0800 (PST)
X-Received: by 2002:a05:701b:4185:10b0:1b7:7983:6afb with SMTP id a92af1059eb24-1c9b7bc8346mr12280398c88.21.1798216135179;
        Fri, 25 Dec 2026 08:28:55 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm59840220c88.1.2026.12.25.08.28.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:28:54 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 21:57:44 +0530
Subject: [PATCH v2 08/11] clk: qcom: common: Add support to register and
 control clocks using CRM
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
Message-Id: <20261225-cesta-sm870-dispcc-v2-8-236c24399aea@oss.qualcomm.com>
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
X-Proofpoint-GUID: Q4BQ4urZlElJLmsxuqFVd4wBxfUYx7t-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfX8mCrHqS2USsO
 S6GeSDSxnDdGIAQi/FJm8N3EMRxekJW1+PDZG8C3hfLYsateOmgrJevip1TGk3cPlcdzHSy3GZx
 X9pHfcMLNH4VHD5WjuilVMYZ1e4uzX7usL2/vC64XDlkGy6UyiZ/uEQT4d+U1XVowSId4nfAchi
 ogmDyWHBFRSUsyzwmhjfH+RFRLNvCdljBLZAsLs/d63V3QRPoVNC4y20vmUIxzKnnKRvT7qlqcq
 ktSp9swZFwnyJDSw2DbclKudhcyF0Zg5uNPLFKjIq1WkeAJ7e77S5w1+nwuyDsABKE3+vcN0PaT
 w3ST2OWNq0j7S82JBYQu9e+Zmg9M7cGxAXBgGUq8pVqTDqF3mwuubQO30XUgLbECJ2uJLfIxpW6
 oqWpQjUQc3oVbN67vjrDofEz2ntMfhe094PddwuDf7mWC/7lOVfAhscX2+ClXpjlOeDJUP+Dbzq
 wGmHb4eJw/IPXRFWRtQ==
X-Authority-Analysis: v=2.4 cv=R5OWitRX c=1 sm=1 tr=0 ts=6b2e99c8 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=BZ6vxNvidA0H8-9MRDoA:9 a=QEXdDO2ut3YA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-ORIG-GUID: Q4BQ4urZlElJLmsxuqFVd4wBxfUYx7t-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfXzFGXXHKUMp2S
 tHSe0AFDHACN8BlMfwb/knLyayeSd54+chcvt7a4OTI/suBogNPhQiD7Uzd4mIlrYnGwtjcXlE1
 5CLx68TsQooTrRqEM9aDjsLIamLOg94=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0
 clxscore=1015 malwarescore=0 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250065

Add support for helper macros to maintain the list of CRM clocks in a
clock controller. Add support for qcom_cc_register_cesta_clks() which takes
this list of CRM clocks and update the ops of these clocks to CRM clock ops
only if CRM is enabled.

Co-developed-by: Taniya Das <taniya.das@oss.qualcomm.com>
Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/clk/qcom/common.c | 48 +++++++++++++++++++++++++++++++++++++++++++++++
 drivers/clk/qcom/common.h | 19 +++++++++++++++++++
 2 files changed, 67 insertions(+)

diff --git a/drivers/clk/qcom/common.c b/drivers/clk/qcom/common.c
index 5eb28393bf38fc846038e3105e6b60de7c75626e..9989410360e8824543ed1f0c9b79df89a7df7d8f 100644
--- a/drivers/clk/qcom/common.c
+++ b/drivers/clk/qcom/common.c
@@ -16,6 +16,8 @@
 #include <linux/reset-controller.h>
 #include <linux/of.h>
 
+#include <soc/qcom/crm.h>
+
 #include "common.h"
 #include "clk-alpha-pll.h"
 #include "clk-branch.h"
@@ -270,6 +272,42 @@ int qcom_cc_register_sleep_clk(struct device *dev)
 }
 EXPORT_SYMBOL_GPL(qcom_cc_register_sleep_clk);
 
+static void qcom_register_crm_clk(const struct crm_clk_data *data)
+{
+	struct clk_init_data *init = data->init;
+
+	switch (data->flags) {
+	case CRM_PLL:
+		init->ops = &clk_alpha_pll_crm_ops;
+		break;
+	case CRM_RCG_CRMB:
+		init->ops = &clk_rcg2_crmb_ops;
+		break;
+	default:
+		pr_err("Invalid CRM flag for %s\n", init->name);
+		break;
+	}
+}
+
+static int qcom_cc_register_crm_clks(struct device *dev, struct clk_crm *crm,
+				     const struct crm_clk_data *clks, size_t len)
+{
+	int i;
+
+	crm->crm_dev = crm_get(dev);
+	if (IS_ERR(crm->crm_dev))
+		return PTR_ERR(crm->crm_dev);
+
+	if (crm->crm_dev && crm->max_perf_ol) {
+		for (i = 0; i < len; i++)
+			qcom_register_crm_clk(&clks[i]);
+
+		return 0;
+	}
+
+	return -EOPNOTSUPP;
+}
+
 /* Drop 'protected-clocks' from the list of clocks to register */
 static void qcom_cc_drop_protected(struct device *dev, struct qcom_cc *cc)
 {
@@ -503,6 +541,16 @@ int qcom_cc_really_probe(struct device *dev,
 			goto put_rpm;
 	}
 
+	if (desc->driver_data &&
+	    desc->driver_data->crm) {
+		ret = qcom_cc_register_crm_clks(dev, desc->driver_data->crm,
+						desc->driver_data->crm_clks,
+						desc->driver_data->num_crm_clks);
+		if (ret)
+			dev_err_probe(dev, ret,
+					"Failed to register clocks with CRM, ret: %d\n", ret);
+	}
+
 	cc->rclks = rclks;
 	cc->num_rclks = num_clks;
 
diff --git a/drivers/clk/qcom/common.h b/drivers/clk/qcom/common.h
index 046644f584356845fe34f80513476518141da709..6f935c64f92b9862015ecfe02b2a10c8347447c4 100644
--- a/drivers/clk/qcom/common.h
+++ b/drivers/clk/qcom/common.h
@@ -38,6 +38,9 @@ struct qcom_cc_driver_data {
 	size_t num_clk_cbcrs;
 	const struct clk_rcg_dfs_data *dfs_rcgs;
 	size_t num_dfs_rcgs;
+	struct clk_crm *crm;
+	const struct crm_clk_data *crm_clks;
+	size_t num_crm_clks;
 	void (*clk_regs_configure)(struct device *dev, struct regmap *regmap);
 };
 
@@ -84,6 +87,22 @@ struct clk_crm {
 	u8 client_idx;
 };
 
+struct crm_clk_data {
+	struct clk_init_data *init;
+#define CRM_PLL		BIT(0)
+#define CRM_RCG_CRMB	BIT(1)
+	u8 flags;
+};
+
+#define CRM_CLK(clk, flag)		\
+{					\
+	.init = &clk##_init,		\
+	.flags = flag,			\
+}
+
+#define CRM_CLK_PLL(clk) CRM_CLK(clk, CRM_PLL)
+#define CRM_CLK_RCG_CRMB(clk) CRM_CLK(clk, CRM_RCG_CRMB)
+
 extern int qcom_find_crm_freq_index(const struct freq_tbl *f, unsigned long rate);
 extern const struct freq_tbl *qcom_find_freq(const struct freq_tbl *f,
 					     unsigned long rate);

-- 
2.56.1

