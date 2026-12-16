Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398389;
	b=5JQ5Qg7X30cF4ObFOG5FwVA4EF0Xd4DeukC1P7P6gjCnaJYkxNzfFVz8gjAMSMCs0qOS
	 FYszk6FiOVyEv08UONWfo/Qv9n31Snnd70i9RazWFRlxyXDsLVO0MVs8qjnzfpsm2JB0G
	 awQDbrZte69zwB6oQxMXLs/qERJ7TX8WMmeUOtkCbldJx0oEt5eirqbfiuDFMqt7p5qCY
	 NlDe13DW0OAkYMG5+X4nta/9LDBVWKUSU78b3U7eIGHEYwf6pG8wfMI3DzLaHPqDFJVhs
	 xKa77Xgp54MWJn5y+uV9C7UjaG2qmbxwK7qBZ+K3i22d5oOSVb5rJ8ZeSEDnGE9QL/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398389;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=v0EVsE0N+WFc8sZBkKok+GQLidTdwaIV7mRZ1npH4Zc=;
	b=2w4C2pKuY6zo3w8Ui86yrrZqHmJAP1nPatsuDiItTnRZYm6Hj7RGd+FXwDv/6Gc5mavU
	 F4L+rzlNfG/QODCmboVLYXcCbaFWnV/ZjUrIC9SCzjGbYvqhdGjyVnOpYYEbVUcjmhLGy
	 /hX8zX+y0sSwjjmmQcyRbr5TMWHKd+6dQcDnKYUf7SJae2LgMCh+b4Yb/MUWiKwh7uy9p
	 eKP4Od48Rw+Tu+nWkFanTlhlTrlBJwh81VaY6N9uBE4BXBL5gdXo7YCN4iK+exnCK6Qly
	 jxyMLL16IrDtb8kEivZBpVWxmnOlyemGwROAq0ChVTTsIjHXeuKmtMpI5ImL/GGed/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ak7XQwTh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HD5Fol6Y;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AC61606A321
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 05:19:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AC61606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ak7XQwTh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HD5Fol6Y
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1anUe2548343
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 05:19:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	v0EVsE0N+WFc8sZBkKok+GQLidTdwaIV7mRZ1npH4Zc=; b=Ak7XQwTh1D1YhUDM
	P7lvSdrDHqADsU7hwphNoIx4I++9JzPUvFqPRPTESEUme/8sB9fae+JMk0ZQghEt
	Jg5qj190qQ2B4lsLza3/3CxhMdPdtV68JspAXD+7u+DT9CI9w7DO1fB5hXtJJq16
	GRdiHXzTuGE0HacLRm74wc5Zuo17Ebt015/KCwf/8x04CjVgM3otNnjc1rQPnYvn
	rS+sEQQo/8RSfNld0L7MzKIZHvNzCE79JF7PcENJDLymazIfZ17UiLe7sL/3VdN2
	9BlSgbLM249XqInmtqfPSLcUyvEe/XkiTIv21Cokbxpx2cALolVRH8V+QyQqSU0L
	iwM8bg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh0ucw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 05:19:47 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b933ce3f96so1425963a91.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 21:19:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797398387; x=1798003187; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v0EVsE0N+WFc8sZBkKok+GQLidTdwaIV7mRZ1npH4Zc=;
        b=HD5Fol6Ys0BNiW1JxwbNpmx8Lg0VZ7R+AYCD6HGZNFXkiWYSCbAhecene5pdpJmUB8
         SzJmAdUwdYoj5DAAypquUpd64U589GSZ7KAf6qs8O0TW8GyQGj1Bub7Co2CSIJsZG/VD
         ok8rChYzM/Lb4skj1+OxYB+gQv/+GGKEiOVXWwmccdD9GchfGxmxdYlScLHH33Ii5Brf
         eExw6CDDdkl1hLoJVfguUKY8JrSYLz7s13a3ZGxh0WBKUlYw97eZsOirMsQFl6i6c5LC
         zpgs6cIOa4cpbHpWmO/Lv3QxSm4mOHMu6tiYRqc1J1qS6A8/1jtxpTyAvddUfkZ9tlf8
         S9zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398387; x=1798003187;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v0EVsE0N+WFc8sZBkKok+GQLidTdwaIV7mRZ1npH4Zc=;
        b=DCQtU6/dsCmcUkS6jEA9WMAZcOaSv0BueVIXacu2w7wpqvCSd/TbvL/LmAJlxcRRo8
         Fxr5dWtn+LKGQzxjPp6Txe87EIx1geNhvFQug0Ajsj+jWETAkJ1SO+y9RHFO7D/bC9ls
         ozsX7VyKzvZ/GC/BagX/Ht47Z92rVdUJDZiiXCfF9PwoOrsv90MGw7npYMzO8yHEavCL
         IOBoQxJ4qUavOHVi+huGkGXs2dtNFLP7wg/KNX945ORLinvLQ7DMIjzIhR8RZn+ocBOf
         IIKJ8oRfq55gNdoau7kdhZ3fv/hK4gm6bPVxxD14ILXjSM/5BcpOlvpeZWwymSmRucy5
         b3Bw==
X-Forwarded-Encrypted: i=1; AL+hErHLZQePQ8iGcgZFCP6Pwdbdmop8X7yjYEWJEWYIDaHpgNe0aXTbyykmB/F8p/Vs+dFe8skOdhRjXLRRCK50@vger.kernel.org
X-Gm-Message-State: AB4q+uESUf1E5Rclcvl+vEYo7pAyyMiRaD6tGbRDULmV7BLeVZGpQFi9
	jML/nk8LFi8qBDibfOo0dKWEGO3cuZWoFv5oZ20WhBV2fhsgKq5CUxg69xR009IFe5vs2x1TZG2
	+Sg3Q1Q3FTze2xvGxbFA6+hpFxzOyAY4stJPOwtUBojF2c5ROJhMlsEn+n0IY2oAPjr3n
X-Gm-Gg: AZFdTZeYC/mgoYUDqI1zyN8BHlPKOtkOB9nFBY9hI9C52iJ1kKwv/E4u+v0eM11NBlO
	92CBngMJTir8pm4L8dE1mdOSKi6yVzjdgsbwiCcGZKIMpovKHLUdq85FNvJB3kuiqVTUh2ZMCgU
	jvx2c0QqEjzg8e236GiZO47b9YwsKYgFCy4SBDGmooDO3dEuPEadxT0IpwKjGnVDnqL7CkGxZ8h
	pn0iLch1AYqC5W5gvbLCgqcoE1nEZFUJkDX9iJ29wkDFEfQ5fA43K5NSE8+iWcbDSKmmEPxOb9r
	haAyfe+Ac2A5FrtLHbbka8RSDeRQE4QQimwyT1Jgsvd0s+qt36SYyHNVRe4Q/R4bawwOVyDBmoo
	/LcMXN0orE1mNYfdeN/waXT1NeC53EQZbwAZe3m+UhuBd57661bD6AnLG+9YbBl/5Hgn+S8hM4U
	p7CZr0ptVXvmtA9QfJvz9rOxF6tMYB4aKKXxoGMXAcn9p+BHZd1g==
X-Received: by 2002:a17:90b:55cf:b0:3b7:e55b:c4cc with SMTP id 98e67ed59e1d1-3b945ea116fmr1794199a91.3.1797398387172;
        Tue, 15 Dec 2026 21:19:47 -0800 (PST)
X-Received: by 2002:a17:90b:55cf:b0:3b7:e55b:c4cc with SMTP id 98e67ed59e1d1-3b945ea116fmr1794165a91.3.1797398386589;
        Tue, 15 Dec 2026 21:19:46 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm6998323a91.0.2026.12.15.21.19.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:19:46 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:18:54 +0800
Subject: [PATCH v26 4/8] coresight: tmc: introduce tmc_sysfs_ops to wrap
 sysfs read operations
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
Message-Id: <20261216-enable-byte-cntr-for-ctcu-v26-4-56c63b2edb47@oss.qualcomm.com>
References: <20261216-enable-byte-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com>
In-Reply-To: <20261216-enable-byte-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Jie Gan <jie.gan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797398354; l=5211;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=inTNJg52AGH1yCfqqM45yewvij+1TaniKG/ZQDwMJYU=;
 b=WzE+DIOiRRsmpYOEGo3TfcIM1/Hcv7SQdvKbFjYsvtvAhfTgPf/d5YbGzYS35a5o7AkVlnl6K
 ch36rB/ypS2C322P8EOBlzmshiHCQ5QlKGRn8c3Ju3k2U9rdCyeY/8/
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-GUID: VvI6tLb2Ux3tUjAQFxggeCXW_xNo0KSD
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b221f73 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=ia3uihG--C1vaqsH_ucA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: VvI6tLb2Ux3tUjAQFxggeCXW_xNo0KSD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMCBTYWx0ZWRfX5CptNgR9Mugr
 mwRGngQ+wh2I8c/73ZKwtErlEJS2mE8sxKgKyU3tKQoyetJRARYg2s9HH28ISblqGdk+E/eGkbS
 oxoICdE2LIO9EhMrtgJwv3TG4A8jzz8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMCBTYWx0ZWRfX7V3JlT/aG0c4
 hfB6WFV7up0eMiHx1tzgmV6qnIleuoSdkVXDKqyBb+rgXZqY9Js2S4n6e6QiusnOQsXYDpI4SSV
 Zrlv7ojcpoGTj7t+xuv91DX2KH1Djd3npe+7RTZaqZY512CZIxKb/l/i5yRKpQJRJKmgukLPJWq
 Usii0ht6OElUs+yBymyawPDj7lfSExBfGA9VQbPo/9+2qAzyjS+Y+jp5DrDzafBhTwDe9So2F9N
 pKJsk3Q/W5ZTOeff1jAsW6As1Ohup7NHV3caONXMCVl6oyatOWrkYeZ4OTeD4+ohhAraOYjaHya
 i0MxLzZKzUonhvpGVAADSAya58SMXW7Sa3IDnYAbxrdzaXtXmkX99aPooDdBvkd+1qkjgGBsqjd
 rnc1DEDRLYDOChpOVBgJWycSUAeY5Jjan4zuyS3UUbmqgm4ToTPNQ4f6YReFhuIGBNiACAsLsjQ
 VufG3iE1ZzVHs/jWX4w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160020

Introduce tmc_sysfs_ops as a wrapper, wrap sysfs read operations,
for reading trace data from the TMC buffer.

Reviewed-by: Mike Leach <mike.leach@arm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-tmc-core.c | 51 ++++++++++--------------
 drivers/hwtracing/coresight/coresight-tmc.h      | 15 +++++++
 2 files changed, 37 insertions(+), 29 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-core.c b/drivers/hwtracing/coresight/coresight-tmc-core.c
index dcb2103bdecb..976cb7958bed 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-core.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-core.c
@@ -228,17 +228,10 @@ static int tmc_read_prepare(struct tmc_drvdata *drvdata)
 {
 	int ret = 0;
 
-	switch (drvdata->config_type) {
-	case TMC_CONFIG_TYPE_ETB:
-	case TMC_CONFIG_TYPE_ETF:
-		ret = tmc_read_prepare_etb(drvdata);
-		break;
-	case TMC_CONFIG_TYPE_ETR:
-		ret = tmc_read_prepare_etr(drvdata);
-		break;
-	default:
+	if (drvdata->sysfs_ops)
+		ret = drvdata->sysfs_ops->read_prepare(drvdata);
+	else
 		ret = -EINVAL;
-	}
 
 	if (!ret)
 		dev_dbg(&drvdata->csdev->dev, "TMC read start\n");
@@ -250,17 +243,10 @@ static int tmc_read_unprepare(struct tmc_drvdata *drvdata)
 {
 	int ret = 0;
 
-	switch (drvdata->config_type) {
-	case TMC_CONFIG_TYPE_ETB:
-	case TMC_CONFIG_TYPE_ETF:
-		ret = tmc_read_unprepare_etb(drvdata);
-		break;
-	case TMC_CONFIG_TYPE_ETR:
-		ret = tmc_read_unprepare_etr(drvdata);
-		break;
-	default:
+	if (drvdata->sysfs_ops)
+		ret = drvdata->sysfs_ops->read_unprepare(drvdata);
+	else
 		ret = -EINVAL;
-	}
 
 	if (!ret)
 		dev_dbg(&drvdata->csdev->dev, "TMC read end\n");
@@ -287,15 +273,7 @@ static int tmc_open(struct inode *inode, struct file *file)
 static ssize_t tmc_get_sysfs_trace(struct tmc_drvdata *drvdata, loff_t pos, size_t len,
 				   char **bufpp)
 {
-	switch (drvdata->config_type) {
-	case TMC_CONFIG_TYPE_ETB:
-	case TMC_CONFIG_TYPE_ETF:
-		return tmc_etb_get_sysfs_trace(drvdata, pos, len, bufpp);
-	case TMC_CONFIG_TYPE_ETR:
-		return tmc_etr_get_sysfs_trace(drvdata, pos, len, bufpp);
-	}
-
-	return -EINVAL;
+	return drvdata->sysfs_ops->get_trace_data(drvdata, pos, len, bufpp);
 }
 
 static ssize_t tmc_read(struct file *file, char __user *data, size_t len,
@@ -764,6 +742,18 @@ static void register_crash_dev_interface(struct tmc_drvdata *drvdata,
 			"Valid crash tracedata found\n");
 }
 
+static const struct tmc_sysfs_ops etb_sysfs_ops = {
+	.read_prepare	= tmc_read_prepare_etb,
+	.read_unprepare	= tmc_read_unprepare_etb,
+	.get_trace_data	= tmc_etb_get_sysfs_trace,
+};
+
+static const struct tmc_sysfs_ops etr_sysfs_ops = {
+	.read_prepare	= tmc_read_prepare_etr,
+	.read_unprepare	= tmc_read_unprepare_etr,
+	.get_trace_data	= tmc_etr_get_sysfs_trace,
+};
+
 static int __tmc_probe(struct device *dev, struct resource *res)
 {
 	int ret = 0;
@@ -823,6 +813,7 @@ static int __tmc_probe(struct device *dev, struct resource *res)
 		desc.subtype.sink_subtype = CORESIGHT_DEV_SUBTYPE_SINK_BUFFER;
 		desc.ops = &tmc_etb_cs_ops;
 		dev_list = "tmc_etb";
+		drvdata->sysfs_ops = &etb_sysfs_ops;
 		break;
 	case TMC_CONFIG_TYPE_ETR:
 		desc.groups = coresight_etr_groups;
@@ -835,6 +826,7 @@ static int __tmc_probe(struct device *dev, struct resource *res)
 		idr_init(&drvdata->idr);
 		mutex_init(&drvdata->idr_mutex);
 		dev_list = "tmc_etr";
+		drvdata->sysfs_ops = &etr_sysfs_ops;
 		INIT_LIST_HEAD(&drvdata->etr_buf_list);
 		break;
 	case TMC_CONFIG_TYPE_ETF:
@@ -844,6 +836,7 @@ static int __tmc_probe(struct device *dev, struct resource *res)
 		desc.subtype.link_subtype = CORESIGHT_DEV_SUBTYPE_LINK_FIFO;
 		desc.ops = &tmc_etf_cs_ops;
 		dev_list = "tmc_etf";
+		drvdata->sysfs_ops = &etb_sysfs_ops;
 		break;
 	default:
 		pr_err("%s: Unsupported TMC config\n", desc.name);
diff --git a/drivers/hwtracing/coresight/coresight-tmc.h b/drivers/hwtracing/coresight/coresight-tmc.h
index 917f88ccc00c..e94bd74e7c08 100644
--- a/drivers/hwtracing/coresight/coresight-tmc.h
+++ b/drivers/hwtracing/coresight/coresight-tmc.h
@@ -264,6 +264,7 @@ struct etr_buf_node {
  *		 Used by ETR/ETF.
  * @etr_buf_list: List that is used to manage allocated etr_buf.
  * @etr_buf_nodes: Array of the nodes of @etr_buf_list, allocated at once.
+ * @sysfs_ops:	Read operations for the sysfs mode.
  */
 struct tmc_drvdata {
 	struct clk		*atclk;
@@ -296,6 +297,20 @@ struct tmc_drvdata {
 	struct tmc_resrv_buf	crash_mdata;
 	struct list_head        etr_buf_list;
 	struct etr_buf_node	*etr_buf_nodes;
+	const struct tmc_sysfs_ops	*sysfs_ops;
+};
+
+/**
+ * struct tmc_sysfs_ops - read operations for TMC and its helper devices
+ * @read_prepare:	prepare operation.
+ * @read_unprepare:	unprepare operation.
+ * @get_trace_data:	read operation.
+ */
+struct tmc_sysfs_ops {
+	int (*read_prepare)(struct tmc_drvdata *drvdata);
+	int (*read_unprepare)(struct tmc_drvdata *drvdata);
+	ssize_t (*get_trace_data)(struct tmc_drvdata *drvdata, loff_t pos,
+				  size_t len, char **bufpp);
 };
 
 struct etr_buf_operations {

-- 
2.34.1

