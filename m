Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345513;
	b=xOfD0fV1O/x5HN1o7x4Tru/CSZWRdadDusElqKRbXY3odvSSqrH42UPIAii5QG5q1Dbz
	 bCywqb1kRywDsTG/P+g4yrSKimGv0U1XNI3lAMJcLI4GuZibB+PpgTWKPG8hoWh5sM/qO
	 dtZcJWIITFdahyg5xMYgzfdC/c12WABJ07KbnhOGE0inN1/TUlwziGEkkOKixXorTdM9P
	 kE3fDyMEOLSmRBVfOs+4P1ZbL+1XLjF+LZfhuK31/2US1Qv1zPmzkL1bojcEPEQIJolUS
	 StBLCeKpPT89uR0WvSpZY+hUR7xzWY2FPEFOI+3ZftrfWiOC/PZ2RzPGi5Fe6E2odkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345513;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HiH09qlzo6fHSBsAkGvlfpwQ4u0USWe21WOHdLbalPc=;
	b=C0zVi8SlFoNyIzNJ8dB9dZRDe28QIV9lBwHdgRKEwZ0pui0jqJaEwMO8FL/SBLyCqFTb
	 qIyc1ado66QFJEDnKeNlkljapB9/2rX3i1Aa+QJU2nOI13Frwz0XS2ihl7nWBMi5t6mW9
	 KoPQdcujx7iWLRJrkmUBIYyu/5siIwbh9WZnQySYTnx5W+gBP4KWIekn+CCt45lBFrnvD
	 CFfiFaH+nMjJuiKZim8ZsW42R4rSnBLfWT/Xk6KfvBqhCPJcEWmxnPdShEzLJbB3rkGiH
	 GlYu3KzHqQgcJ+x8GsubYgCVh/j/NnCwi1yoK6TfD0VgLGIgMDiw/DUghrTbcQsCsXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ji6TC5oV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bouclf7c;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2889606A68C
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:38:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2889606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ji6TC5oV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bouclf7c
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1bbp4090808
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:38:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HiH09qlzo6fHSBsAkGvlfpwQ4u0USWe21WOHdLbalPc=; b=Ji6TC5oVcgx65hU5
	WhZlyqnNq9y+6aPcyrpIS8L867K/chtq/5CFlUJeilqqBQJL0daIRwQJM4ikxg+G
	PQlSfROQL2kRL0lGbCLI85mq/3WvdA++dVdM+7Fb7rfc3XNhPRp7u6k62561gbRN
	iRNv9uvjnmuoVm2JL4FYYRXkCSI7KggBb5yChFlIItcvIHrLW1wXWP+UVXcSZPlp
	UjDmlMid4cAb0XPxl4zZTUrr3qJqFOy11xyVIQnEmpB5MgCB9tPWyJ8M/1D7pPKB
	DnamLzlN8r/Zy4uaJyFzVEnJNl+TcPPcxYNk5facB9LCSreLNy2EsprLZuXXwF+4
	kynUDQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sbut8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:38:30 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b574438300so1079583a91.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 06:38:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797345510; x=1797950310; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HiH09qlzo6fHSBsAkGvlfpwQ4u0USWe21WOHdLbalPc=;
        b=bouclf7cuWpGAqoZHkvklfB1hguXUrP+CWKkmeYu96mIkOQI/KxjG/EKJ2B+ibgAMO
         S8yap2BySHkJAWjcluYZeccGne/yqdk8FjQ71/ERFufaHVv6QJYuAsAhjxXnCsO71mOG
         omgeW1lT9qcgxe78C46kMqJJGFHsMEjM1Tb/ZsO5HdnbvEStPQQYJ0QTOHf4SSDKcrmt
         zD0XSw6kOwEYZuGcubIGb1+oQi7fMdk/pTAlwH8yACOhOuNnEVCNWBA7Df2BXP85So2s
         1/kuGwWxgJMFiASjd7Oyn6SodUAhjnvMLUzwDbjqvfICpjkg7VRue4xH2n3YlgEusjau
         MopA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345510; x=1797950310;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HiH09qlzo6fHSBsAkGvlfpwQ4u0USWe21WOHdLbalPc=;
        b=uHYW5xsRWRHaV++FbXQxjTjV8aXojzjXMu2hW2oXUceH2UjtSXx8moUPGLtcOJueri
         OEe01OJ6AoBOhX8WehiKwUeNTNP3rndRdxHhJV7ShgtrFCPMUBQo/AZy8dRRCB9dgGFo
         4mPMEUB9VvhGAV9HCyyvngUSgEvjEtpKQRpcS0gj3LrhsWyiIPM8cLGSNf40qOICLA22
         yF5agXeHfJyGY8shRr8NNvtD0bnBaZZrsvzWqT3zN85QnEJ1bsLXNHqB4bV45FZDH40Y
         p3jp4FkZ9lu0sGnfc3ZnjtUiDOcOxirKDIYykXPlKpHYwnr4eFA/dPF7kJxEdvceM9H0
         v90g==
X-Forwarded-Encrypted: i=1; AL+hErF3l7m+HfJwUoxvzcXOoXGtuSQDCmTaRTcsGcc6sMFJhbfG5xm4Z6iZ46SN0Clb4QJXe4OHPm7gx/5n1/mL@vger.kernel.org
X-Gm-Message-State: AB4q+uEf9NWqe0oVhvTr4o8psfYjXLMpzGqmUJh9+CgHUbfkCzNB3RVj
	eJMdgvi30Er4fQoPcmN3Mnj1HvVNEm/j66AKubnXFT6JcAzV+BzYmxenDsOU3/RYluo8+g+2fpr
	AfBno/dL/xLiYhol3CQ/85kYLQbjX0PAgcb98nfEqWUVK1rd+BZFvIRFfD25H3Mtk5crZ
X-Gm-Gg: AZFdTZdytdC1WjjQU9sZiy0CQJKhss+TqDACPHbKYS1Q0b//PMpWnma741HnplSmieH
	hPipB68y1gVkd2U3bBhxhz/VAtWfNUax3D+xJfteEsWjQOm5yPANEJnJF4q4V5cCqqmQxq+5Pby
	MqtNMjrZN+bZ3cJLtLdRerACnUpVxIpcC777zWU9bVFhG6eFbmVtJ9gAOfUr/iUDASE1EwWv4Ho
	rdwqsYzz0p8HEZlU5YEGtF4t8kceBxAaw/0ujIXQN5Nl35crKb4mf++g7sdxdC9y+YodHBPi8ns
	5N+/NJIDSVm0doJ9gV7NW0D/scvi6jOA5j9cllmesnFFFPJSmaJvonUkuK56jsnhtqyTE9YNIxb
	MaW+sGBdIfw0wNy6KQktAFXIAPsOULQ9czLd7ZgJzbKP6bsltkMpQNUdegYxjv3/41p60aRe8qq
	ldW1k06Gl1r8Oo9Q==
X-Received: by 2002:a17:90b:2ec8:b0:3b8:adae:c2f7 with SMTP id 98e67ed59e1d1-3b931348874mr2446581a91.50.1797345509582;
        Tue, 15 Dec 2026 06:38:29 -0800 (PST)
X-Received: by 2002:a17:90b:2ec8:b0:3b8:adae:c2f7 with SMTP id 98e67ed59e1d1-3b931348874mr2446546a91.50.1797345508961;
        Tue, 15 Dec 2026 06:38:28 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90bc98bsm15292878a91.0.2026.12.15.06.38.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:38:28 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:07:53 +0530
Subject: [PATCH v8 5/7] mfd: qcom-pm8008: Add PM8010 support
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
Message-Id: <20261215-pm8010_i2c_support-v8-5-bcc15d4e5c75@oss.qualcomm.com>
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
        Christian Cortner <ccortner@gmail.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797345478; l=5668;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=nOE4aCPr7gQB/iuHFBCtkc3oW/aS2IyE2Nz9iE7r0Dk=;
 b=/KJzzapD/MNQfBiwV3QuFfQa/idDSKD3KWBSj/7clRodCrn/mVHT2vNperGTlJaaqLJw0tTWl
 ytOF/lJ7PQbBaUgBTLdu8JbG5ovQaM64ublmzGUiAWh/5E4VaQxTE7a
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfX+gNq56B9YvYj
 fHKetrZRg2UkdsSI17zmiy/pXcoFp5CbTNB7O56g7Gb2PFZZukm9VmTTJ+SZ26eBiok+pOY92o8
 Caypv8MAU3Fg2xzxtiBOV2Vy5AH2OF8=
X-Proofpoint-GUID: ZikBnXBYPeTodj-X4Ihb5Lf-ROEEhzRI
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b2150e6 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=LamtlsxKl8ZIB2y8LWQA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: ZikBnXBYPeTodj-X4Ihb5Lf-ROEEhzRI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfXx7h1M4kvX/LI
 fKz55NegpmmTMbCUB1Pjpt2SWn3WtzHagAnNuE8B9ajEaQmui2+GaXyZkMXdX/EehE/Qr+DcwCp
 UuV+RDRJr3U7SeORJrITVJ7Y5KSsX8tRli1IyKpZWniGwUndMYT2Qs0JxEsQOw0PDqxFqyubVxV
 WXcnNXGZoBZOgi4qaE40aF4XyTba21tB70gcb1UNWigPe2JhU3NLjMp7VtAk+HoxoG+0DMI15wB
 PgRFXp0Ztxm+StjixtlENocP4gbZlyR7aYh291amUlodA+I8gc+un8tZTjtDk/vuO63ptVeCIUx
 Fip/j02OWUNdoXxCFsEJ5ijrXKs5GqqFu0qhaVu1i4Pjd72KXLitv+SxmRQV2fFBzOS41RcVZQR
 pDyUyDvsukkVsXT/QQuNZSdo+Jpz/gTz0LK5HSQMsU6cS9XmaEr/5YBJQD4EzkjZGqelEvIECqA
 Pc2ytwc8XAnH5TFyMzg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150058

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

PM8010 is effectively the next generation of PM8008. The device is
generally designed to serve the exact same function - power camera
sensors and the associated supporting hardware.

PM8010 supports both I2C and SPMI communications. The latter case is
already handled, since it reuses the same peripherals as other PMICs.
The I2C front-end is more less the same to the one of PM8008.

Plumb in the necessary changes to support it.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Co-developed-by: Dhruvin Rajpura <drajpura@qti.qualcomm.com>
Signed-off-by: Dhruvin Rajpura <drajpura@qti.qualcomm.com>
Tested-by: Christian Cortner <ccortner@gmail.com> # Asus Zenbook A16 (UX3607OA)
Co-developed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 drivers/mfd/qcom-pm8008.c | 76 ++++++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 72 insertions(+), 4 deletions(-)

diff --git a/drivers/mfd/qcom-pm8008.c b/drivers/mfd/qcom-pm8008.c
index 8cdf4fa5423a..e127b6fce849 100644
--- a/drivers/mfd/qcom-pm8008.c
+++ b/drivers/mfd/qcom-pm8008.c
@@ -34,6 +34,11 @@ enum {
 	PM8008_NUM_PERIPHS,
 };
 
+enum pm8008_chip_type {
+	TYPE_PM8008 = 1,
+	TYPE_PM8010,
+};
+
 #define PM8008_PERIPH_0_BASE	0x900
 #define PM8008_PERIPH_1_BASE	0x2400
 
@@ -47,6 +52,9 @@ enum {
 #define PM8008_IRQ_MISC_LDO_OCP	4
 #define PM8008_IRQ_TEMP_ALARM	5
 
+#define PM8010_IRQ_MISC_MBG_FAULT	0
+#define PM8010_IRQ_MISC_LDO_OCP		4
+
 enum {
 	SET_TYPE_INDEX,
 	POLARITY_HI_INDEX,
@@ -78,6 +86,12 @@ static const struct regmap_irq pm8008_irqs[] = {
 	_IRQ(PM8008_IRQ_TEMP_ALARM,   PM8008_TEMP_ALARM,BIT(0), IRQ_TYPE_SENSE_MASK),
 };
 
+static const struct regmap_irq pm8010_irqs[] = {
+	_IRQ(PM8010_IRQ_MISC_MBG_FAULT, PM8008_MISC, BIT(0), IRQ_TYPE_EDGE_RISING),
+	_IRQ(PM8010_IRQ_MISC_LDO_OCP, PM8008_MISC, BIT(4), IRQ_TYPE_EDGE_RISING),
+	_IRQ(PM8008_IRQ_TEMP_ALARM, PM8008_TEMP_ALARM, BIT(0), IRQ_TYPE_SENSE_MASK),
+};
+
 static const unsigned int pm8008_periph_base[] = {
 	PM8008_PERIPH_0_BASE,
 	PM8008_PERIPH_1_BASE,
@@ -146,6 +160,25 @@ static const struct regmap_irq_chip pm8008_irq_chip = {
 	.get_irq_reg		= pm8008_get_irq_reg,
 };
 
+static const struct regmap_irq_chip pm8010_irq_chip = {
+	.name			= "pm8010",
+	.main_status		= I2C_INTR_STATUS_BASE,
+	.num_main_regs		= 1,
+	.irqs			= pm8010_irqs,
+	.num_irqs		= ARRAY_SIZE(pm8010_irqs),
+	.num_regs		= PM8008_NUM_PERIPHS,
+	.status_base		= INT_LATCHED_STS_OFFSET,
+	.mask_base		= INT_EN_CLR_OFFSET,
+	.unmask_base		= INT_EN_SET_OFFSET,
+	.mask_unmask_non_inverted = true,
+	.ack_base		= INT_LATCHED_CLR_OFFSET,
+	.config_base		= pm8008_config_regs,
+	.num_config_bases	= ARRAY_SIZE(pm8008_config_regs),
+	.num_config_regs	= PM8008_NUM_PERIPHS,
+	.set_type_config	= pm8008_set_type_config,
+	.get_irq_reg		= pm8008_get_irq_reg,
+};
+
 static const struct regmap_config qcom_mfd_regmap_cfg = {
 	.name		= "primary",
 	.reg_bits	= 16,
@@ -170,6 +203,11 @@ static const struct mfd_cell pm8008_cells[] = {
 	MFD_CELL_RES("qpnp-temp-alarm", pm8008_temp_res),
 };
 
+static const struct mfd_cell pm8010_cells[] = {
+	MFD_CELL_NAME("pm8010-regulator"),
+	MFD_CELL_RES("qpnp-temp-alarm", pm8008_temp_res),
+};
+
 static void devm_irq_domain_fwnode_release(void *data)
 {
 	struct fwnode_handle *fwnode = data;
@@ -180,14 +218,43 @@ static void devm_irq_domain_fwnode_release(void *data)
 static int pm8008_probe(struct i2c_client *client)
 {
 	struct regmap_irq_chip_data *irq_data;
+	const struct regmap_irq_chip *irq_chip_desc;
 	struct device *dev = &client->dev;
+	const struct mfd_cell *mfd_cells;
 	struct regmap *regmap, *regmap2;
 	struct fwnode_handle *fwnode;
 	struct i2c_client *dummy;
 	struct gpio_desc *reset;
+	unsigned long pmic_type;
+	const void *match_data;
+	int num_mfd_cells;
 	char *name;
 	int ret;
 
+	match_data = of_device_get_match_data(dev);
+	if (!match_data) {
+		dev_err(dev, "Failed to get driver match data\n");
+		return -EINVAL;
+	}
+
+	pmic_type = (unsigned long)match_data;
+
+	switch (pmic_type) {
+	case TYPE_PM8008:
+		irq_chip_desc = &pm8008_irq_chip;
+		mfd_cells = pm8008_cells;
+		num_mfd_cells = ARRAY_SIZE(pm8008_cells);
+		break;
+	case TYPE_PM8010:
+		irq_chip_desc = &pm8010_irq_chip;
+		mfd_cells = pm8010_cells;
+		num_mfd_cells = ARRAY_SIZE(pm8010_cells);
+		break;
+	default:
+		dev_err(dev, "Unknown device type: %lu\n", pmic_type);
+		return -EINVAL;
+	}
+
 	dummy = devm_i2c_new_dummy_device(dev, client->adapter, client->addr + 1);
 	if (IS_ERR(dummy)) {
 		ret = PTR_ERR(dummy);
@@ -233,19 +300,20 @@ static int pm8008_probe(struct i2c_client *client)
 		return ret;
 
 	ret = devm_regmap_add_irq_chip_fwnode(dev, fwnode, regmap, client->irq,
-				IRQF_SHARED, 0, &pm8008_irq_chip, &irq_data);
+				IRQF_SHARED, 0, irq_chip_desc, &irq_data);
 	if (ret) {
 		dev_err(dev, "failed to add IRQ chip: %d\n", ret);
 		return ret;
 	}
 
-	return devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO, pm8008_cells,
-				ARRAY_SIZE(pm8008_cells), NULL, 0,
+	return devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO, mfd_cells,
+				num_mfd_cells, NULL, 0,
 				regmap_irq_get_domain(irq_data));
 }
 
 static const struct of_device_id pm8008_match[] = {
-	{ .compatible = "qcom,pm8008" },
+	{ .compatible = "qcom,pm8008", .data = (void *)TYPE_PM8008 },
+	{ .compatible = "qcom,pm8010-i2c", .data = (void *)TYPE_PM8010 },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, pm8008_match);

-- 
2.43.0

