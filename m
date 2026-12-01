Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108537;
	b=hCxBjxID3JCDG5I9BRFv6BP6BEzDDHjJweoKjQEj45X1opg/4gk/QPoHBP+57vLYUyQB
	 2xt1K0xREVOtxVnHOrHl1PYbhmAnZ+Vlk7hDVdw2lwzWoiVYtPtKmCOj90Fh+jZnUa3F4
	 9s43wWOrJeAK7NkKxX9UuEUoEJssrsGDzr+O6uzM3L9hHVnhCcA9cNIoPbFbzI4UI9DMX
	 Z+ImwKgMJ/ew6at7Eu641An7JJLEQOs8Kogchylbw+WBdMKRz2MmKAh5vtbx9+YZaOLRi
	 nft+mGXDijmAtY7w+l+Jw8HKBuSz4jagP3qywUNOv0IVGcaZs/01/CuGb7HGo1KDe1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108537;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Vp5HlGmvBTQ/bzwmlO49JMpTH1T5VaaOt1Nk/c2ChfY=;
	b=rLR07qP9IjGLNyKXsQ5ifcMka4r1BBDVlBaGbSIcgqvuyOzxSlT0QdvFfEgRBN9ftDFL
	 CKa1wtaZ1F/uHu1apINCHBk9RTh4dKeu5j4DOUiwPpjduen/CvXQ6zsY7Omi5eK5RMISu
	 52URKYqtu+r8TynUkaP9qWmf8ZNXIgiHJwdFGPiphP7vcIJ//0oA24EtRzcoezPvMswEB
	 RUuNKJnn0GU0kAZiMcEZOHBBWud8Qo1xAaexh2u1IdQj6rXqHQgNuMDp/KhdwG807Ynsx
	 AO+j/YaIvpbnrU0iteMfHbWhGE/WEI7rbEe3RZTLW13e/78Oj2r9j9NRshvEYkRv2cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JpdrVQLu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jQsvapMw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66D40606A32A
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 07:02:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66D40606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JpdrVQLu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jQsvapMw
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B14u1GJ742532
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 07:02:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Vp5HlGmvBTQ
	/bzwmlO49JMpTH1T5VaaOt1Nk/c2ChfY=; b=JpdrVQLu3bonJMHs//5Lz2248v7
	MSjAjxFqOSsM/DVn/02IND6LgSslhWGzsNLhGAK0vRxZcGpxy89BEFvisfv+dzYA
	PrGyC4uxibO5Hoa2MoWa5ExIAFbyzTP88chVXpTdNGdChj+fgne9Cnt6H17mIX8S
	2PqlNxTyLycfaGftxJ34rXbMzM/y9O4ITH4YusrHDKfMKUYVBvb/1NCkQZwpZNza
	SGk9bNJK4YgOX8Pdj35Wnp76SsHOZSIF7g+OqYcsWQRFxbBspkGdB3rSbh7Ff9tN
	NyaGmgctP6cg6WvGC2I6wJTz6DNonjrTc6Gw97zqL99ObuZ+yHEtRM/ho3A==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4rf20-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:02:16 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cddf142187aso6128116a12.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 23:02:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796108535; x=1796713335; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vp5HlGmvBTQ/bzwmlO49JMpTH1T5VaaOt1Nk/c2ChfY=;
        b=jQsvapMwK76jj3q76f0n3vSboIAnmBxiYlq3S/k10fcQmHc7PzypYipgv1M4Cfqc8J
         Tn1K69P+eOa3TZKNBew0/ybqUEGNMzkrlHfcy815vuXnIkcvdYFUE33FjVf49/S0Hw9c
         lLbPOjDWk/+/3DpJc5epAsjH7yecUE05F955it9nU/PHJQSbvZ3yD6UweNSLWN+kkzTc
         8t7037k/d18fvDn28AMPo2JVSwtHb7HSt+UoxKZE0z0cs82wUvVX/atraHMBCHnqxj6P
         4tc0tbthYb4rTexkz++X2BhHx2La+NNDmlgs+Z3xbHI+2X/zr6LiIf1oB1mqYU03yFKd
         5/2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796108535; x=1796713335;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vp5HlGmvBTQ/bzwmlO49JMpTH1T5VaaOt1Nk/c2ChfY=;
        b=FBuY29xGTnigsNOcNbaUsCiHdisEW0F5uEx30Swwj5VduW3wVYPxMXhwXH9SQSKO3l
         1XcVggBE6pFZrBV/iR6h7QoJgQD386F3KbPd///8GTS8gjmOXBCVtTJkdcldohed5vWw
         kflSWNLHBSoaupUOUzLoFnfI0UVdBpoiP9yt4K7KmhVFE4ZJTLIVL7pQer7RUBDjYdXd
         wX70TXcsjoZnQkEEbHhGl3c4U0hFPZqydWXZWdtzF6kOXWazXquQjKOjY3d0vM10kdDj
         B51D2BdI82Ry1KFwfe/jOIzzWTzUwEILYu75xJeIcWpBHd6y3h1mJiiuz/X4VvWX0zQ4
         jdxg==
X-Forwarded-Encrypted: i=1; AL+hErEw9a5+mZ0lq/dPlDrGHKzNFFHK1eRa+f8A1QJjOQhcNxdF06BW5CEHS1e4HZiO3VwTq6Gta/JjAFMJ9kN5@vger.kernel.org
X-Gm-Message-State: APuU4Z8NorzrxpRVp9D+rGfYfBNGCjRtdhaYib0RhFMzFjINQFHxdISM
	xRNEeqBL0Bws18p6QMJvhCbXvDtZakXNnu9qGe3F4/00qz06UR5ZpKTIp5Z/Z5rOwHKbQ601/In
	rJ9RKcLcDKa2dyWBGep75Q375Y7crfrO4/52VG1JjJuXi8tDCJZ2Ls0x3g7Xy6i5UuFpw
X-Gm-Gg: AZFdTZdvuBqoMefozwz6gymUTlFE9ZyMbRe0nwH0JJrvTUSD3NhnLm2SAy3ZcWc+vQu
	nPIEJXJA3w9sKW365Mq0LDMk4WeTwufrMPIB0OKgzb/SHD5O0sTU1kwmlVclqYCZPtxv295yvmI
	1LEDY2iN3+XNioKThpXh4SnauzJqSb8ytRfH30rsDurIGoeSDGYPyuPYA+r9W4gWc5TGSkORFb2
	xsoIF0qz4ExMSv2dmO5CzSKTbSU1Q0mRi8xmmjuSeAEKA2CY3meKMWo1asIiE5KMNJfakuRinOw
	7VWz7xZwzyqGgmrlzJYQQlymw8TpoRyeRkkl1MdptWsZnTgNvjaIG6iGGpXI6xnobsHBVU28riL
	wN5V2nfIUQTPVAEHbR+Ffu6Jj6TIZyZ5KbqT5NMLILaY3SvkFbX5dq0N/vi0QWt9k4zwStQMK8d
	YKjOBIvL9Q97T0Ty5yb3WKgs2CRfp0Kacn
X-Received: by 2002:a17:903:3886:b0:2e9:723a:cf30 with SMTP id d9443c01a7336-2f03f0c190fmr351871135ad.2.1796108535067;
        Mon, 30 Nov 2026 23:02:15 -0800 (PST)
X-Received: by 2002:a17:903:3886:b0:2e9:723a:cf30 with SMTP id d9443c01a7336-2f03f0c190fmr351870805ad.2.1796108534491;
        Mon, 30 Nov 2026 23:02:14 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f08d73dfe0sm141371245ad.69.2026.11.30.23.02.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:02:14 -0800 (PST)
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
Subject: [PATCH v2 3/8] remoteproc: qcom: sysmon: Suppress notify between cluster siblings
Date: Tue,  1 Dec 2026 15:01:32 +0800
Message-ID: <20261201070137.360878-4-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNyBTYWx0ZWRfX5P/rheZBqLPV
 1ZUlzy9HpBSOWEYQ3pr5Ac/J+cic1Z1YPWLD7q1E8EXewUhSOX3t9ujm3StF8mANqyyrrSkbm/8
 hNBil5UW0bkpiNCB45ZZRuH7hU+s/7wjeigSw58O6u6bh22w2A05Rj8/wcCS6mx3KGIYVRCGxTW
 g10UtAESMxfuk92Gu3w9crEWy7CR5jSgpcifxqI4/G6p+KzuZTYqC9yRkaQDbRGGTDOjgeu2tv5
 Dv4Dy41ClLMtIAl9jGKAue1hBr1ZKhroL3YVrUPinKI2XMt6OqwxL+hGL7A20JndbRfxN7RUnWd
 6adOI5owwuPPybz2uvE0VE2j7ysZt5DRHcdDeeXvoNmAiq7IJo8215+U87bTE8V2tcEXSxLxAtd
 l23/ChShm2HmhAvKucStHICw+egeC+QIIHY658feey9xa4H/NTXMjchkjMtDqF8Yku5lJp2xdtb
 g5yzUXOyBe2+pviifzw==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0e70f8 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=46UpQkN11jhVck1dH3YA:9 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNyBTYWx0ZWRfX9cdQ61PiIWgf
 8bT4Q2Dc91I4r9ShKOh2fDN9LeleUnYGRDOaWpK4MnRZL2thy0lLHA5FGitRfrNG0JMLCqsX1Kh
 5fYbVJWqZP84fJgNGCs/Y1MgOwnBKy0=
X-Proofpoint-GUID: 72OKOF1lCo7acbRP8ctOzEz6kXHJc_AQ
X-Proofpoint-ORIG-GUID: 72OKOF1lCo7acbRP8ctOzEz6kXHJc_AQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010027

Firmware on clustered remote processors (e.g. Nord's HPASS ADSP0/1/2)
cannot handle the SSCTL peer-shutdown notification sysmon sends
whenever a sibling in the same cluster starts or stops, and the QMI
request instead times out.

Skip sysmon_notify() when the notifying and the notified instance share
the cluster identifier their owning rproc driver put in rproc->cluster.
The suppression is done on the receiving side, so that a cluster member
keeps notifying, and being notified by, remote processors outside its
cluster. Instances whose rproc has no cluster set are completely
unaffected.

sysmon_start() also bypasses the notifier chain: once an instance is up,
it walks sysmon_list and sends the newly started remote processor the
state of every other instance that is already running. Apply the same
check there, so that a member started after its siblings, as dependent
members always are, isn't told about them either.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/remoteproc/qcom_sysmon.c | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/drivers/remoteproc/qcom_sysmon.c b/drivers/remoteproc/qcom_sysmon.c
index 61e1038328e8..fb6e741fe47c 100644
--- a/drivers/remoteproc/qcom_sysmon.c
+++ b/drivers/remoteproc/qcom_sysmon.c
@@ -67,6 +67,7 @@ static const char * const sysmon_state_string[] = {
 struct sysmon_event {
 	const char *subsys_name;
 	u32 ssr_event;
+	void *cluster;
 };
 
 static DEFINE_MUTEX(sysmon_lock);
@@ -473,7 +474,8 @@ static int sysmon_prepare(struct rproc_subdev *subdev)
 						  subdev);
 	struct sysmon_event event = {
 		.subsys_name = sysmon->name,
-		.ssr_event = SSCTL_SSR_EVENT_BEFORE_POWERUP
+		.ssr_event = SSCTL_SSR_EVENT_BEFORE_POWERUP,
+		.cluster = sysmon->rproc->cluster,
 	};
 
 	mutex_lock(&sysmon->state_lock);
@@ -500,7 +502,8 @@ static int sysmon_start(struct rproc_subdev *subdev)
 	struct qcom_sysmon *target;
 	struct sysmon_event event = {
 		.subsys_name = sysmon->name,
-		.ssr_event = SSCTL_SSR_EVENT_AFTER_POWERUP
+		.ssr_event = SSCTL_SSR_EVENT_AFTER_POWERUP,
+		.cluster = sysmon->rproc->cluster,
 	};
 
 	reinit_completion(&sysmon->ssctl_comp);
@@ -511,6 +514,11 @@ static int sysmon_start(struct rproc_subdev *subdev)
 
 	mutex_lock(&sysmon_lock);
 	list_for_each_entry(target, &sysmon_list, node) {
+		/* As in sysmon_notify(), don't tell cluster siblings about each other */
+		if (sysmon->rproc->cluster &&
+		    sysmon->rproc->cluster == target->rproc->cluster)
+			continue;
+
 		mutex_lock(&target->state_lock);
 		if (target == sysmon || target->state != SSCTL_SSR_EVENT_AFTER_POWERUP) {
 			mutex_unlock(&target->state_lock);
@@ -536,7 +544,8 @@ static void sysmon_stop(struct rproc_subdev *subdev, bool crashed)
 	struct qcom_sysmon *sysmon = container_of(subdev, struct qcom_sysmon, subdev);
 	struct sysmon_event event = {
 		.subsys_name = sysmon->name,
-		.ssr_event = SSCTL_SSR_EVENT_BEFORE_SHUTDOWN
+		.ssr_event = SSCTL_SSR_EVENT_BEFORE_SHUTDOWN,
+		.cluster = sysmon->rproc->cluster,
 	};
 
 	sysmon->shutdown_acked = false;
@@ -567,7 +576,8 @@ static void sysmon_unprepare(struct rproc_subdev *subdev)
 						  subdev);
 	struct sysmon_event event = {
 		.subsys_name = sysmon->name,
-		.ssr_event = SSCTL_SSR_EVENT_AFTER_SHUTDOWN
+		.ssr_event = SSCTL_SSR_EVENT_AFTER_SHUTDOWN,
+		.cluster = sysmon->rproc->cluster,
 	};
 
 	mutex_lock(&sysmon->state_lock);
@@ -588,6 +598,11 @@ static int sysmon_notify(struct notifier_block *nb, unsigned long event,
 	struct qcom_sysmon *sysmon = container_of(nb, struct qcom_sysmon, nb);
 	struct sysmon_event *sysmon_event = data;
 
+	/* Cluster siblings' firmware can't handle peer SSR notify; skip it */
+	if (sysmon->rproc->cluster &&
+	    sysmon->rproc->cluster == sysmon_event->cluster)
+		return NOTIFY_DONE;
+
 	/* Skip non-running rprocs and the originating instance */
 	if (sysmon->state != SSCTL_SSR_EVENT_AFTER_POWERUP ||
 	    !strcmp(sysmon_event->subsys_name, sysmon->name)) {
-- 
2.43.0

