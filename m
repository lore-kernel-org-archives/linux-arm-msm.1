Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108558;
	b=bpv9JuNBRBAXWsscUsip91r3Ynjt/aQigV9Sg554mQ+Vtlbvg2LlPHom+LsM+woq9p0A
	 rBoq6lrVnCS1zfJvRyboxRPPc8Vhx1JwPOip4/rLWlM0Ohz1ALksJKt7ZPbcivCRSr6MI
	 K6TRlZnaUFxGihcQsi/j4TSxZLc+IVibS16Ym5cEfb2Fj3gsFVOgnJctncYocUc+sy++b
	 KFk7oBM8HTI+cfPGPj36Mp76FtS3s7rTo0xF40RKGcjq9HQ/AwYLRP0KphE5iT8m1Wjfk
	 NR+x+RfUs3l3EiCs9IGWsExssqx/MDvSDloa4JzcteZhFpjHjB973KTpEn+C/wtxNeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108558;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PoWZCUUdoMXNIUf4ZPWZMxsMXAAswoeH6iBeFHDXsJc=;
	b=qE462LljH+jQ3VkwUZfwKNoiQaBj+yCUowFXrRdML1Qb8o6aOyj0gRzcmHQUjgn1FuGT
	 88CKnUKEeYnu/B3KRmMdWYLgBvtZBVEQfQpqSmYrht1T55lQ5NjDPcvRU6dKtiznVX7fG
	 Pp/+CKjKD+kZgFdNyMc7XnEqsN3056eQTNyCIhBVhAeSQXyFM9yCk4uJcnJGA1U0KEiKw
	 tLzQ8HVelnFhQrprwc5+Fxld7fQb2Ii3X2tpu2RWbbMVHY7WPYvtNAkV7VHfnIxWf+4nS
	 O21GtCKf82jgofls/1mh+MoeXnqkDTmETF76sGIfwHtQelHxKms2Y694KKaPTOyxd7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SQ69ZkP0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="NJ/Hj9GZ";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53E58606A32E
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 07:02:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53E58606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SQ69ZkP0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NJ/Hj9GZ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12KoWY305515
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 07:02:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=PoWZCUUdoMX
	NIUf4ZPWZMxsMXAAswoeH6iBeFHDXsJc=; b=SQ69ZkP0nJvzkEMqCc/kyUdm8qs
	RiozdA2+FBxjmhkQryWJro9rGIbjiU7DlXrtyfxcFohAGSejN83FiyJzm+sbBPsL
	Wq+0dkBo5fc65Vj9q+xtKNKEtfe/Tvx13FXZKQi4GpKmi9IgAuJxzwc/fkIVZu15
	HccJAkThm6cObZB5rVli2PQ1b4avbrAgLB7P+zkyih+agPh8vkT0PQyrxWVpljRq
	INZetXEq+UWUo1cziA2xVU2CjFsMX9S69U/GBbXCl0qh8dGus1QVYJhaJn92kkly
	XP2pH+kgErrmcoYbZ6JVNLuWIKDc3jFII4dYddgDp4gXxjw7iz1OnjTMKrg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbhwgm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:02:37 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0717e54b0so88068845ad.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 23:02:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796108557; x=1796713357; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PoWZCUUdoMXNIUf4ZPWZMxsMXAAswoeH6iBeFHDXsJc=;
        b=NJ/Hj9GZFyo5IuNMe9zWdlJyeRd8+De1QuFCHsi4tc63IcO6oVBQhd5XLVj0EtO7Nu
         2KodsJv1QqNndvzesghp/akt+HBr4JYwm9SPF/Bq1pc86KMFICfiafAv/SuPD7bHprdR
         2GmOgeggtmhUymk9HDEzPOTuJHBwsopwkVazBpeDMcX9vi1fMu7kcLMMrxKS8EvfoiW2
         97ffSwReojCGicjGEcsk41xto7Kp6OOJnlwSWxvcWjfc/9OAKQlCLbeetdOG76h+24fF
         Aeo1iEGHgkOpfFrTOCmBX7xCh9koGy6mFBh/aabuH1FNYHDnEdbuvQn+UhlcHBck1V+G
         OSfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796108557; x=1796713357;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PoWZCUUdoMXNIUf4ZPWZMxsMXAAswoeH6iBeFHDXsJc=;
        b=baauhNgtpfc2+DfDBrp7VEn6247iR9zwCcVa1drTbiQUOJX2pge5vcICKDyH0YuoD5
         T6U+zTZ/aTZqu4I+ocjE0menYwV8sfC6wFglIzjFzO1dFc31/VsBZRl+M80HVYznxs19
         W/veLnu+xH3H2Yxakk7W3SoQP7xZKphHKyiir+QvNi3l/UwWuViKP9ik4+aHNCErpsAn
         bBj6kMwPBSftQfK6ZJfLPzBhh9X2IrnhKQC8DGuCwkzzmMg58zGYC4BSuTcBRRXiVAJQ
         xR+qxRx+qhJKIdtMNvwnq2vPhZqsWT2uzmxBJx0XG8MgZ8jOWEJ+lyZqkIF8KaaBLqXc
         +3qw==
X-Forwarded-Encrypted: i=1; AL+hErH9bESYkbZB05s2adFfbtZnA6TnJ+NLLlb9hS9LiImKGKVw9ZX+/5aTaujtHhnk6SP4qqjZBPuOTkMc300S@vger.kernel.org
X-Gm-Message-State: APuU4Z/7IBJwg5mJ/FjfThVCA+BSuT5oCKSh5VjF4hNw1WDMpTfMAThh
	eh3A4dFAAtntTraeh7IKjKPe/uNG+OA5DgYqfbklGlJ3uoJMFWyrzbrdbYxVF/cq5nHYC6Z9jX2
	k4xjNQrMmq8yWUj82qVMzn7CvOLN4Atqdz6S6P+QO+B3dg0nU+5tayY0OI83yipMe0gHL
X-Gm-Gg: AZFdTZf0gkKhX0UO4sGkX3p0/0b8JRLKS4nh7TUumash+pJbS0sVkl6CA7lOuXh7CIF
	y2WAS83xNV5anPu1P/n7h0fqLsMtxQdegYmqUX41CppyhNuH1XICR4NZs5EeyemZBgeXaoehQ4k
	8ysVp2Anx2+h7c8ROSGqF3EadJsYcw4sZCTldFQQ1clVcqk9yHL7m970lBmreYQ+TE9ay+FKJoH
	s6KcvDU/C6QyfYXLyj6zsM2ILuZBQcuhl3PkiUmISpt8lgTcyNIZzyYsNhS4NUQ/rLxKb6OSQ8P
	2FTaAWFEKmby9JyyCISM42ZkcCAs17zj1osXwWIj1wsO30Zfb5ZDZwts+wAUmIk1EdnscKnqiP4
	DIbLop307G0ot77rtd2MzlTaCaEO5NVETwv4CJul/uEZifix3fP1t5Rd1R5p+KVhLasd2v1steQ
	CJf7EiIc6HEygcMKdAXmwdZ7t1/urAC5FP
X-Received: by 2002:a17:902:e5c1:b0:2f0:44b2:645c with SMTP id d9443c01a7336-2f044b26739mr374917755ad.2.1796108556886;
        Mon, 30 Nov 2026 23:02:36 -0800 (PST)
X-Received: by 2002:a17:902:e5c1:b0:2f0:44b2:645c with SMTP id d9443c01a7336-2f044b26739mr374917155ad.2.1796108556125;
        Mon, 30 Nov 2026 23:02:36 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f08d73dfe0sm141371245ad.69.2026.11.30.23.02.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:02:35 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v2 8/8] remoteproc: qcom: pas: Add Nord ADSP1/2 support
Date: Tue,  1 Dec 2026 15:01:37 +0800
Message-ID: <20261201070137.360878-9-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201070137.360878-1-shengchao.guo@oss.qualcomm.com>
References: <20261201070137.360878-1-shengchao.guo@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0e710d cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=Dr_-Pw0JGRIdcvR2_SYA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNyBTYWx0ZWRfX4KGV7h7ekI7X
 EPh9ETTUtcwBo2lO3wMfS2Hk5wF9UZbIshQO9IbzCxFHuVhFf/VVt8BTaZCwlLXljibY+1iE4sk
 oTxCmeHDyezZmE4heqZj4+NvQikXyUE=
X-Proofpoint-GUID: Q_Llbx_4ybBUyuZMvOxb36aVoxtQSguL
X-Proofpoint-ORIG-GUID: Q_Llbx_4ybBUyuZMvOxb36aVoxtQSguL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNyBTYWx0ZWRfX4J+Vt9ImaY+F
 IzfBEoA17M9MUBb0W5NlGD6Pa/Hcpyb6B5X+duoNOgO9U2/Eyt0P8opkyJi9c4ScYccV59O7UM1
 oRTIZX5JdywURVbVRs7flv7Ac3BCZOMEaKmiuLkjZ8FQ19b9VDNjPalcJpqVAs8K8kHEy/m5y9A
 SwqFFtxEI1tzfJw6n4tJG+enXxg8sefKwWRG2lBxuQRIyhfl4UCLzAv7lVU+FzlUnoXThmtTl3K
 MVHxAjfo3/NaFT5kEkj2w0TFck5SRnozi9x0qxMp38lnoGSnchAIk/sQlwO1avLWeNVkD8W2DTp
 SqYyfgPkOgSIqcxLXO8V1HPiwy9UPCykots7Z/cn/sk2PvyxdbOg4F4FqjcEKtiyJe7s/hOetvx
 yDpS7wzK5YDC7r02Fv0A+hjRCQ/qV2Hs6L1OUMLnZO6bgoUMBnkwqTBbmeIoqOvFdw/htttxKj7
 rLZ4ZcxTyDYpoJgCggg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010027

Add support for the additional Hexagon ADSP cores on Nord, adsp1 and
adsp2, which sit alongside the existing adsp0 in HPASS.

The three form a cluster: TZ programs the resources they share while
booting adsp0's image, so adsp0 has to boot first and none of the three
can be stopped while another still runs. Point all three descriptors at
a common cluster descriptor, marking adsp0 as the owner, which is what
the cluster sequencing and coupled-stop code keys off.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/remoteproc/qcom_q6v5_pas.c | 58 ++++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)

diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index 3f6c2c7f2562..32f468e80d7a 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -2186,6 +2186,16 @@ static const struct qcom_pas_data milos_cdsp_resource = {
 	.smem_host_id = 5,
 };
 
+/*
+ * Nord's HPASS hosts three QDSP6 instances, ADSP0/1/2, sharing resources that
+ * TZ programs on ADSP0's behalf while booting its image. ADSP0 therefore has
+ * to be booted before its siblings, and none of the three can be stopped while
+ * another is still running.
+ */
+static const struct qcom_pas_cluster_desc nord_hpass_cluster = {
+	.name = "nord-hpass-adsp",
+};
+
 static const struct qcom_pas_data nord_adsp_resource = {
 	.crash_reason_smem = 423,
 	.firmware_name = "adsp.mbn",
@@ -2205,6 +2215,52 @@ static const struct qcom_pas_data nord_adsp_resource = {
 	.sysmon_name = "adsp",
 	.ssctl_id = 0x14,
 	.smem_host_id = 2,
+	.cluster = &nord_hpass_cluster,
+	.cluster_root = true,
+};
+
+static const struct qcom_pas_data nord_adsp1_resource = {
+	.crash_reason_smem = 663,
+	.firmware_name = "adsp1.mbn",
+	.dtb_firmware_name = "adsp1_dtb.mbn",
+	.pas_id = 53,
+	.dtb_pas_id = 55,
+	.minidump_id = 21,
+	.auto_boot = true,
+	.early_boot = true,
+	.proxy_pd_names = (char*[]){
+		"cx",
+		"mx",
+		NULL
+	},
+	.load_state = "adsp1",
+	.ssr_name = "lpass1",
+	.sysmon_name = "adsp1",
+	.ssctl_id = 0x1d,
+	.smem_host_id = 66,
+	.cluster = &nord_hpass_cluster,
+};
+
+static const struct qcom_pas_data nord_adsp2_resource = {
+	.crash_reason_smem = 664,
+	.firmware_name = "adsp2.mbn",
+	.dtb_firmware_name = "adsp2_dtb.mbn",
+	.pas_id = 54,
+	.dtb_pas_id = 56,
+	.minidump_id = 22,
+	.auto_boot = true,
+	.early_boot = true,
+	.proxy_pd_names = (char*[]){
+		"cx",
+		"mx",
+		NULL
+	},
+	.load_state = "adsp2",
+	.ssr_name = "lpass2",
+	.sysmon_name = "adsp2",
+	.ssctl_id = 0x1e,
+	.smem_host_id = 130,
+	.cluster = &nord_hpass_cluster,
 };
 
 static const struct qcom_pas_data nord_cdsp0_resource = {
@@ -2620,6 +2676,8 @@ static const struct of_device_id qcom_pas_of_match[] = {
 	{ .compatible = "qcom,msm8998-adsp-pas", .data = &msm8996_adsp_resource },
 	{ .compatible = "qcom,msm8998-slpi-pas", .data = &msm8996_slpi_resource_init },
 	{ .compatible = "qcom,nord-adsp-pas", .data = &nord_adsp_resource },
+	{ .compatible = "qcom,nord-adsp1-pas", .data = &nord_adsp1_resource },
+	{ .compatible = "qcom,nord-adsp2-pas", .data = &nord_adsp2_resource },
 	{ .compatible = "qcom,nord-cdsp0-pas", .data = &nord_cdsp0_resource },
 	{ .compatible = "qcom,nord-cdsp1-pas", .data = &nord_cdsp1_resource },
 	{ .compatible = "qcom,nord-cdsp2-pas", .data = &nord_cdsp2_resource },
-- 
2.43.0

