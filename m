Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022765;
	b=M1vnLnJRRLNO737LUqz7SNI6oKV68j/CHNgcgZhknQeRF9tPW9aOQx41TgUT4XMAhlDU
	 XBDVz9RkUmEBeTw4KOm35cm/c32WfT3T/aQLXSSqzvjKub8UUcTnnxE2Mfhcdoqr9pSTS
	 yVG/4uEilc+CQGPatJutqnuOyf0S31BqITl4xj0WwXoQxYtGCmHx6wvzsseBey6HD7gyn
	 tHe606LjBzOAG3Jlpyu3PYK+sK1GkcUpLJILY9jhEfoHjyn1BxlQcvaztZ3cjkykwgBp1
	 MpaBBbZggeTzitmjymGH2jsqTpqEpjZoJaQtf5rOB/CndRIe5wQNw95NwXHpM8P0FLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022765;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MHg02cCZ8SQHa35+KIAMmKEgpy9ziFZMdZcydx5Eq24=;
	b=mEe6eyWLCaQP2wwyvjMfZoTjbtXgQd+RQ9pSAc//yf+wDFluROX/+WZhUSHhFtefoqCb
	 nS5ABFpCS1/S/7SGek1C19YX2ytl420POf9N0ADUirKQCSTSyLk53az36+BmqsIQKCqNG
	 oclSrXuLi0y+BLxELuiPbbXMPAeNXAn+AyfBXQA4oa6IhNfJpSr9MXw9V7CftuAuWfp0v
	 gje6eREKAbfUwyiFOF89LyZbK9eJsogBD5KyQCPynZFt+Ng9hyhmy2617UHRDm/y5Cn8z
	 Vl/xfGt6LbWfrCLUFBhxPnW+lxuzI9RHWDSD00c8vnZE4T7IT7aG1lxzAKQP5II0Glw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="KLzqJ/Ew";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YJO4Ga40;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B706606A699
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B706606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KLzqJ/Ew;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YJO4Ga40
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GHkV3991667
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:12:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MHg02cCZ8SQHa35+KIAMmKEgpy9ziFZMdZcydx5Eq24=; b=KLzqJ/EwGU1818YS
	oQravTHIvj8j/WvlMD8ZkEipSnM+etzkpW/sS4uyV/4em8ExaEJ70OFdroLiGO70
	lhP1SywKMdzN44+RsQ1qJzpvbwvpHtm+eVDZpPl5I0mD3XmYm1rBSlL5+QHe8Dyk
	2SBjCOx5dHtjkAnIoYRigJBKcExMmJmM8m10wwnoeXl9Ai0TbS1e+XRI27IbJfRq
	o0gi/sGt6tDkU+15isGn2UGWZ37pUuaJCbEJbXRugrpADTVTz0WCVkYC/81k0sFL
	rH32Z9klZ8bz+6qb3uRFPmK7COiZzlwQdt2v+AOtQWf25ywn9EO32y6B3sBzhoNJ
	5Xalyw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1ru06-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:12:38 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8a079256596so7181799b3a.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 23:12:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796022757; x=1796627557; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MHg02cCZ8SQHa35+KIAMmKEgpy9ziFZMdZcydx5Eq24=;
        b=YJO4Ga4076E9y5dt212QVyAOxFpdrdgP+DvsuDE0YEgqGmZ4RDcAJGMUrq2LQXq1p5
         N215clbJ30o+l1D9kkC+c2PptV8A3fWHOPIrD3qyOWji7zyvTHVFqrC2su/CnTn15x5N
         i09W6psoh8/sPQNa/bbTDt+j/ZK5bArJ7hAKQT3gNW02sx9Rq/SIfkb8WTbQzwULNdSx
         V0BW7dasAHiMcNIUzkchuUhNqPYoMho7I/mE9liejQt2iHPvMA1EXnsPCMiSj4T1AnjI
         bvH+o6WNlyO0NUUuMC/0tObUsbeE80YZA0RM9V7it7dYvtQ5/SESd1cRvKSO0+XzGumq
         2jJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796022757; x=1796627557;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MHg02cCZ8SQHa35+KIAMmKEgpy9ziFZMdZcydx5Eq24=;
        b=jCG3QxZPA847lrP46DkOCOZGK6vY2oW4NE9hL9/oRTnwrCttM+qfrhSaWX5pQIUfet
         ifSGzFOhztQXwtOzWmAW3R9YdFOAn7G7aba8uFwKbDXS6G4R07ArxxhklwbC8tcSMGcI
         ODPvI8TRTgRbbSQ5PPAH6y3Sq/WzF62G43PwBiyXbvlZGE+MxE0sHWKjX9PoIHi2M2Ew
         /aSbRoxHCvLfvqIg/lGFMHiX4uvnfi09XYXJIZlbvC6i5ZRn/iMdkTwh6wn86IgW2mSu
         m9rhvXE/B16hC4MFSI/XgDLsKOJQNbelaVBj3v8QX03c308C6GOwmi7bBMObFB028bqR
         ELvA==
X-Forwarded-Encrypted: i=1; AL+hErHa6fWFsFHGDNhw8wNMFsYkOr1aNddeeXlFHbr8udcPhzJdwdV+ViBL7htNUHE6fE6GRkiHbGSpaggGQLg3@vger.kernel.org
X-Gm-Message-State: APuU4Z+hgYruY68bMeWrpGk8+dVAyRVbnLvtD+FrRgS7ax3F3TikJvsf
	KCtg+Or3LHnBNc2jQaFGSZ7wCPJeXvEo6t5goT5H/qFSFGMjjVsZfuyAeOnuJGMXobQWI1yZW2t
	XNUV/VgrnhUW/Oq88WgfU1lzoR2fc0Z7vsl/mzfNF5LViz71CyyBc82lh/mxATl4S1bcz
X-Gm-Gg: AZFdTZf7JfUwEnXs8KS8T9rGYD9kwrJGOfgYGXO30m0R1m2fTvjOPgnQbCNGq3xgJcc
	6xZT6xlM8uNgYiqfW6Lb5wETCwFrEqDJvdCKKxpJmR4PLGE+Lcz+qPSMggJVTvsTHF1Px5Lgjj9
	I0ipqXmtdRnsi3sNWCRs2XH91dpBQPwZjyEf+M1znbmQhD/lvRajBld6Nw0Y9MWm9FHpcRtcp36
	6Xw+C36vNBPKm0FkK1Ad4gNOD6uiGR8rhd1vDr99JXGCYEXMeuj10pQK4NFPyDBUHkZYCCi+q/X
	yNi5BHrixQJIDkbDEljNZhaFFhjYk43wMGgHljMR0t9nQY7kkt3oYOEgDfp38IkqUSuL81lTIdZ
	tQ19SiiRQ7HNHreExLS7YFiEhhq+BEtoswaT1aUT1V0sm0/pu+6oDFCwArxELnptvyKB+yGysXm
	ltBZZbXnYQ6ySGpz0kemEKPSwgXlpvUoE9SrA=
X-Received: by 2002:a05:6a00:1ace:b0:8b5:d6be:3ded with SMTP id d2e1a72fcca58-8c87b9cf672mr33429152b3a.10.1796022757203;
        Sun, 29 Nov 2026 23:12:37 -0800 (PST)
X-Received: by 2002:a05:6a00:1ace:b0:8b5:d6be:3ded with SMTP id d2e1a72fcca58-8c87b9cf672mr33429130b3a.10.1796022756739;
        Sun, 29 Nov 2026 23:12:36 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343f726sm17842394b3a.36.2026.11.29.23.12.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 23:12:36 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:11:32 +0800
Subject: [PATCH v2 4/8] coresight: tmc: move trigger_cntr into its own
 attribute group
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
Message-Id: <20261130-introduce-qcom-qecp-feature-v2-4-dff9ae87327b@oss.qualcomm.com>
References: <20261130-introduce-qcom-qecp-feature-v2-0-dff9ae87327b@oss.qualcomm.com>
In-Reply-To: <20261130-introduce-qcom-qecp-feature-v2-0-dff9ae87327b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>,
        Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
        Jie Gan <jie.gan@oss.qualcomm.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796022726; l=2246;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=MIBfbsKccMiueF3KZvIt5FSi7AzfOgHA8XFBa5M3i90=;
 b=g0tQU9TnZIr3q3+3shpzinhAgTy8cw52gpIPPo5Kd9bxpJ3ABDAn+WADu6pCjBydbNyNhtvhs
 CNHRkHqITURB/B3I7kad/5UHBRqjH5a9uDRYC5jBXOpX+krlt7NrRtr
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d21e6 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=DZ_xrzPcl-DwYl4aPPUA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: Y2FJYm7XvB1ekUlMv8jlcctZ7O4ZTv3P
X-Proofpoint-GUID: Y2FJYm7XvB1ekUlMv8jlcctZ7O4ZTv3P
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfXwWYHbpDAzzp9
 Z2Ha+yzkI82xAKIFEGJRrs96pOdPG8XeaUX9BVZybgA6AXDMRUW9UGPoa8Zx8XU+kZOnKsEh8+3
 gboTsaDHGH3MhlNmVTcv1+g7s7Dbl4ZiZ+4Ty1XaeKqj0CNcQk/1qox+D5oX5pD1BvUSQMqFErC
 mwc2OH67O+CBeNgmAB2+ynDKvsQ7ew2UH4I0lvuBLIjRiHLoQ2BEoRqCUGGkvI4pSaz4LDcWOJP
 ezFTqnqzUPAbXr/ykRu5T6tYq23P/kw+8783yNK2Zp+BPmpWZhvLCYz12wV+3WgWck6xwn84ofe
 A3rc44BOVciWXf8OQSrgosMdvpT7ed+kf+aP2Mx7gyy8Ept0a52qd/ZwUsnSMWpBUW8dost+KZN
 M1kZeJqLmewZDPudOuphunIeshFjQk1apcG+yf/t9gC/N0Tuab9aOgpIWiVdFBHYW3xl60+vj3m
 dDHkkIqqXeZstEapv5A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfX+Y1FAOLNQb2w
 GaEilpCXzj88ggNSDIQCrKoC0GSt5muUAvXixCEGGJp0c9M1AeEN4i+HUXUFALVDN5fCNYBo4aO
 C1qGcybPbloD+lhA3Cifr81V4eEJPIM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300028

The trigger_cntr attribute sets the value programmed into the TMC_TRG
register when the TMC is enabled, while buffer_size and stop_on_flush
are consumed when the trace buffer and the formatter configuration
are set up.

Move trigger_cntr into a separate unnamed attribute group and add it
to both the ETB/ETF and the ETR group lists, so that a TMC driver which
does not program TMC_TRG can expose the remaining attributes without it.

The sysfs layout of existing TMC devices is unchanged.

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-tmc-core.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-core.c b/drivers/hwtracing/coresight/coresight-tmc-core.c
index ad2c99eae5ae..2361bb3d652f 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-core.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-core.c
@@ -559,7 +559,6 @@ static DEVICE_ATTR_RW(stop_on_flush);
 
 
 static struct attribute *coresight_tmc_attrs[] = {
-	&dev_attr_trigger_cntr.attr,
 	&dev_attr_buffer_size.attr,
 	&dev_attr_stop_on_flush.attr,
 	NULL,
@@ -569,6 +568,16 @@ static const struct attribute_group coresight_tmc_group = {
 	.attrs = coresight_tmc_attrs,
 };
 
+/* trigger_cntr is programmed directly into the TMC_TRG register */
+static struct attribute *coresight_tmc_trg_attrs[] = {
+	&dev_attr_trigger_cntr.attr,
+	NULL,
+};
+
+static const struct attribute_group coresight_tmc_trg_group = {
+	.attrs = coresight_tmc_trg_attrs,
+};
+
 static const struct attribute_group coresight_tmc_mgmt_group = {
 	.attrs = coresight_tmc_mgmt_attrs,
 	.name = "mgmt",
@@ -576,6 +585,7 @@ static const struct attribute_group coresight_tmc_mgmt_group = {
 
 static const struct attribute_group *coresight_etf_groups[] = {
 	&coresight_tmc_group,
+	&coresight_tmc_trg_group,
 	&coresight_tmc_mgmt_group,
 	NULL,
 };
@@ -583,6 +593,7 @@ static const struct attribute_group *coresight_etf_groups[] = {
 static const struct attribute_group *coresight_etr_groups[] = {
 	&coresight_etr_group,
 	&coresight_tmc_group,
+	&coresight_tmc_trg_group,
 	&coresight_tmc_mgmt_group,
 	NULL,
 };

-- 
2.34.1

