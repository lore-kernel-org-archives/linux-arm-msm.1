Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796705352;
	b=XR49n2zvVOkGisu1drsfwNPUwq8n0+EZXMH/h7KtD6heyvWBDMOaD3dedx5DJZTshhol
	 Prr9bIuEQMyPJt6NjrA5Y68m0kUyHza0cMd16TdYkVJt9D4gQhe2pbKN75Kz9/Ps0lHvR
	 um0cKBkO9WCQpldMpzS77zzZE9OOGZToFyC3pEvsIQMHAn0XvRi0GUfC2OwOhxgE7PtDJ
	 wWyT07nYkPNmSj6ZcAJn6bhN6xOGrFg2H9mM1zMJe7fzrJtktdDeijU8FImgbwiIKehCb
	 CQd+BW8Pjc/2MuLl/c+iT7O4k5IxpHCDajS+CQhy9qOXc38qHVCwrJqqQmIyz5lMyPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796705352;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=szfvk/Rb5IRTiUjCVcYNxMSMjS51cEv+arId+4wHrJg=;
	b=a51W4qP1ZWL+FX5SprV2FJ5YbgQygDhEXYhXA/nBWO1Uo/3ANh2SvywCwA3q5nbuMKgR
	 v9gPWYG57Ebjs8FiFBRoJ4RmAweWqB+9KWSdoA48z1eR3hWaL3YesmahgxYH1xr9SQXlV
	 I8E7te9bDyR2cIVlMp2g2HtuEyVUpm2KvyJu9HUbMFDQ0jJABIydXJOYIdsROHCMXF2eB
	 8+3useO/rUagwMDt5yNCBkU+OHTE4PJEW2aTLDK9H45pxdH0PjdmFEafbhbWj6e+fafqc
	 DIEMeVpv9fHTO/srD746Cpl/N/D6EGB0OqQZnvDv9TK1XU/3eeJNvXqvnVvkRpE4btg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nz7BVjjK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HVUvCA2i;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A06D8606A32D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 04:49:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A06D8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nz7BVjjK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HVUvCA2i
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDLI61299488
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 04:49:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	szfvk/Rb5IRTiUjCVcYNxMSMjS51cEv+arId+4wHrJg=; b=nz7BVjjKSuGmc6tQ
	QJpI45BVa+1heKrNN+TaqeZFqTMXv30T9Z+HH/N9UGw6oCoLY2QGJSX3e3hMOZVr
	XNvFXFceflHCxb3mKFZV3e0S+RYax8DY85RY2fvJl4yliFDlsvQakJaaiwlRFxJT
	3CBpYbBbUXwjbsG+oBcWwuIKYlw24rZUS5HcRrmWRq8Z8xWMvTO3j32Rp2iXcAiO
	R+xA2Tvt0de3Dl6/NmFf8ePi970xLZRXptzzxPF7o8xSCyAK9IeWNiJVrz1qj6lm
	GocEwlFq3RKCiqyw8kBs5BNoRI48hsD1sW3sn1tamo4hR6EHIeXJ8eN5fcwHQyiF
	apIpbw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduewc2th-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 04:49:11 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38355b03cb8so3083258eec.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 20:49:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796705350; x=1797310150; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=szfvk/Rb5IRTiUjCVcYNxMSMjS51cEv+arId+4wHrJg=;
        b=HVUvCA2igDUNZYBeDh8of+vkFXuv227KrYI5n2EqxV5JFSVBP5FQiWhrDKfWolRjbS
         dzeLpAUMhLKqZy5BoLwDUETk06zskzV3Q5z6GzxBz7cjq/2qU88jJV4gI4ycvRKNGoiy
         t0thMXvH7Vk1mOxjLXcgFp1wSaYEd1FbBr6zW9lLeUoI5NUjXCCtq/4+NN7NALJO2kyn
         agl3GAgaHQN3k3PVb7cFRtS718YUs+Mv8Q0oNNJqqOqfccrnln8Nl44EESR+PLTMHZQr
         x3sALPiLFiCuIltZC+pLQcg/cUTd3haHa5qa6DXTjiZkl9EdrcGk3tszrvrmPa5MDZt7
         aqDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796705350; x=1797310150;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=szfvk/Rb5IRTiUjCVcYNxMSMjS51cEv+arId+4wHrJg=;
        b=gBGdoLBnHaIniOKpQJWjMKVehcnGlWRQpKeiCNl3jCxJ+c5vx+5HxaQItubZqa8bnN
         o40Q0rM6xuC+joZU9SISneyF5/k4YVt/ox8cR2GVpi6bePQ8b8vwrXkzLhOn2ccdEh9A
         g/Hjr7EkKNrLslrZYAb9DPnMSWjgbRCQbNgri21R3UN32zo0CUFaNoHHl3Jzn6/+NI1C
         7vBNoJ5a1VENUJ5VUqYeCLXTiSZy/vwN0bPtfCBJwJIS+rKtmegcG2gizmbyyBMTczNY
         ah7zshTLTZ6Flz5HVchZs22dDlTuskUB6NDUuUXV/gJaCoHLBEOL/LDgZhKbjY2aldoT
         otRQ==
X-Gm-Message-State: AB4q+uEfOHKgjz4Y6zcrVrAjesTRTir8duJcVNNxfmY51zgGIihKMYv7
	bTXZi7UBQI3akRfZARF4mHangnUV3BfJIBP/634o5THp3lyHF/AOVij2WSkQ6kL95Ev5xDwLukM
	hhwferdpiSyndJavPY8zX5c9QQfdPL+/Hsw11huc0tt5pCxbCR/Vv+yHc1PlFwmmSLBtI
X-Gm-Gg: AZFdTZfmqXs4HiOgcDygNstlpcFlhVKfABOqndZV/BfaqG/UBDcsOw/3yiz7zHg2b5S
	otz+59x4vXePvjLQ2YhAZ9aCu1hufd0vXVPHS9zUlKoARx9NXjsSupf/YIk6eCdWizVU3P1adjo
	W6TesFnDEdKAoyHXqx6T/GjrINwiWD6bHArgW1jGTKOAFwSkQKlV9H0S/wHKRap0Dn/kI0KctK+
	6Pfsk8UJRWjz4wjbaRXAE/TyXZ36InN9TOl/0Oc6//uKEZnZ3VhYdTif9xxszbbFHjWEE/SXd5s
	5WIh04ZbU7u2eIcjjjUDFXaamlo7rf+nL67pemU9v66thB4JhfIsr5s0Xxz7E/HuIbUa8wcNOfm
	wGXNu4cRot5jzSgo7CmUN/FIft3u+RlStpitM8/aY+6WwYfgos3dgMVGTDA9SFqfQXwZa7eo8UT
	JjlA7asGWDMvvyLIpuGYp5KOO4c/N5tHMpC9kjB88RsiOVHAALZ60nUrwgA+ejFgIBZvYD/6R/P
	PYXRzD728m/
X-Received: by 2002:a05:693c:42d9:b0:386:b08e:4b7b with SMTP id 5a478bee46e88-387521cb325mr12648012eec.29.1796705350454;
        Mon, 07 Dec 2026 20:49:10 -0800 (PST)
X-Received: by 2002:a05:693c:42d9:b0:386:b08e:4b7b with SMTP id 5a478bee46e88-387521cb325mr12647977eec.29.1796705349948;
        Mon, 07 Dec 2026 20:49:09 -0800 (PST)
Received: from hu-kathirav-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm49525446eec.8.2026.12.07.20.49.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:49:09 -0800 (PST)
From: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 10:18:43 +0530
Subject: [PATCH v2 2/2] clk: qcom: apss-ipq5424: fix 'ipa' typos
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
Message-Id: <20261208-ipq_clk_changes-v2-2-0af7caf96086@oss.qualcomm.com>
References: <20261208-ipq_clk_changes-v2-0-0af7caf96086@oss.qualcomm.com>
In-Reply-To: <20261208-ipq_clk_changes-v2-0-0af7caf96086@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Georgi Djakov <djakov@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Varadarajan Narayanan <quic_varada@quicinc.com>,
        Dmitry Baryshkov <lumag@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Gokul Sriram Palanisamy <quic_gokulsri@quicinc.com>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>,
        Kathiravan T <quic_kathirav@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        linux-pm@vger.kernel.org,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxOCBTYWx0ZWRfX4gIuh3UJ8/Md
 x5cKG8eCISuxrD13L36lILfqGACSZPUUN/2SsSvhwgCT0NTF5zQYVAam+W8GhIQdVgVYTv/kREA
 TQ7gHSv1FqcGGdDa5WmMpez8seYBMm0SuwzweUHGpsWG/id/byuQVvMICoHm+ddqMFi9ucOapQy
 WP1RHNSDLoptkzcnPhCuwOjoXIfKw6p011pSZjWfWVcHO8rMUQycV9JkV3TScslRdIxnz7VgLY0
 IX2comh1epH0vlR7x6de4tkK2+tLIYCCR3DaVBFQ1SkqI9Jn2PvYvv8ztf6FAvt4wuEBwBtZnSy
 2tNObJTZhrbna1tybr+cg8mV4Web/TsNH9lyKcfVQ3MoMIRQn236VUmlQe1mWBuESR4TeeGvgCO
 FsrV4qSneFzBTze5KsAtGZh8HQjpiQqAm/iMNkgbcx/D3a/Tu9GVd6EEzy+wbyF1V/KPT0VVJct
 94UW0ZNlUGKrs8fNgqw==
X-Proofpoint-ORIG-GUID: _7xN5KeH3P9xVY6FQkndUGeE9u18kAdD
X-Proofpoint-GUID: _7xN5KeH3P9xVY6FQkndUGeE9u18kAdD
X-Authority-Analysis: v=2.4 cv=EYhd0/mC c=1 sm=1 tr=0 ts=6b178c47 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=G9kK3WARaQJXF0m7GhYA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxOCBTYWx0ZWRfX7HrGYhjwMwFQ
 3kX5UcedQd4cPP+7ia7/MpydkSst4PAKoSk2BadiVOLeaN571b28msk7oRJjP78e21Nk8hWZWsH
 Je2VeLgESPUaFVPuCOw4MdnQ42LHags=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 priorityscore=1501 adultscore=0 impostorscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080018

Replace incorrect occurrences of "ipa" with "ipq".

Compile-tested only.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
---
 drivers/clk/qcom/apss-ipq5424.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/clk/qcom/apss-ipq5424.c b/drivers/clk/qcom/apss-ipq5424.c
index efc9e08614b3..403ecd91981f 100644
--- a/drivers/clk/qcom/apss-ipq5424.c
+++ b/drivers/clk/qcom/apss-ipq5424.c
@@ -205,14 +205,14 @@ static struct clk_regmap *apss_ipq5424_clks[] = {
 	[L3_CORE_CLK] = &l3_core_clk.clkr,
 };
 
-static struct clk_alpha_pll *ipa5424_apss_plls[] = {
+static struct clk_alpha_pll *ipq5424_apss_plls[] = {
 	&ipq5424_l3_pll,
 	&ipq5424_apss_pll,
 };
 
-static const struct qcom_cc_driver_data ipa5424_apss_driver_data = {
-	.alpha_plls = ipa5424_apss_plls,
-	.num_alpha_plls = ARRAY_SIZE(ipa5424_apss_plls),
+static const struct qcom_cc_driver_data ipq5424_apss_driver_data = {
+	.alpha_plls = ipq5424_apss_plls,
+	.num_alpha_plls = ARRAY_SIZE(ipq5424_apss_plls),
 };
 
 #define IPQ_APPS_PLL_ID			(5424 * 3)	/* some unique value */
@@ -228,7 +228,7 @@ static const struct qcom_cc_desc apss_ipq5424_desc = {
 	.icc_hws = icc_ipq5424_cpu_l3,
 	.num_icc_hws = ARRAY_SIZE(icc_ipq5424_cpu_l3),
 	.icc_first_node_id = IPQ_APPS_PLL_ID,
-	.driver_data = &ipa5424_apss_driver_data,
+	.driver_data = &ipq5424_apss_driver_data,
 };
 
 static int apss_ipq5424_probe(struct platform_device *pdev)

-- 
2.34.1

