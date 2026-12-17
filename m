Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533423;
	b=YtOD/7B3kOWeR041z60cRoxZCBRZ2mOjtEEMOHYx/pr5lzX3M+emhKDzbt3RVTMdHOnV
	 uU3MWxj1NlsEJxq8sQ9t8IE/sIJLU25cRNUrhGjzxcxFE7q99Y8RUX2Hk+gKJcxZOPrOE
	 ac2BMpXbixbyHHh0ZR4KK9UaJg0v7qEZRu9d7Y3Qc59X3pVV3bnZYMxk1J/T/kVHPc44J
	 farLiaJ/sWtkRo6s63i5PWINW7+Fs5eflQ4Z6TYIidk758QqNr2FcB1z6LV1xHXjCi7ZS
	 xj0QMEpWLpjP3LQGCJmtaBxwVZWP5V4+hQjSzxdjIS3t5g2tsLqyWVde/UTCaPjGOew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533423;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=QRlesiiKBMNJv+mIBKfQetwd3CRilhgJQ1COKLUvaws=;
	b=Pc7LXllgi5av/g1QnPLJlQtwT7S0TBvmsUyW8gvF1mpUtCBVvYQFC4k9tfIIOiSInrZw
	 GaV8Dm1dqKqRCh1x/Nxy8jYDwn11+tY7/DedfPb17MCIbCENBVkii/ET734Mnss/bSfy9
	 4O52I9MvU4iTbLemZ7V08f1RfcrLmNKIYcoc2icILzoh7TyXSJAkMlTtJlqnGTfGR/7Zp
	 yTeeB9AKuJ2gKtg+sS0Pj87v6+IVubRDcjFiU6jvk83R0V3VqtblZubtJ3N5SkpYERh7e
	 qyF9ef1Y8kamJpJKCHxNt6kR7xT0bONS6GTcWF+LsGsV2TJxn7u52nWE20wwmbNONcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FlNPvVAl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="G1MU/kpU";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AA1560A5BFD
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:50:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AA1560A5BFD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FlNPvVAl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G1MU/kpU
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8bc9045692
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:50:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=QRlesiiKBMN
	Jv+mIBKfQetwd3CRilhgJQ1COKLUvaws=; b=FlNPvVAlnVsZos1w/iwKaSpMCiy
	0RHCaVqljVvpLGqI/LP84IPgsm9T+6XWnCYvd3x+k/T9tsGHyZESo6GvZJEDtOwx
	BZSDBOMyvaVWKWXSxNztuxQiO2kULzei7UYRxMvifiz3wP82W+FIG8E5CDUkzny9
	bFE6ATfVOy+XXpzX1W1rP7qhStgj0jdaGIFK0klRsCqlCMhVg48I+tdLAUscW9dr
	AxzDLK5Oqi9BNtwvl5kgzCH4Tc8C+Kk2R9whIx09heNaP+QKTF5mObb76Us+SnIR
	IEMq1tYjwG7fz7SUgohXmDk/Ne+95aJxswSGCmZaVCZ3B4wsZzXp6VNG7sQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hgknu7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:50:21 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f4d184de76so11091595ad.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:50:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533420; x=1798138220; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QRlesiiKBMNJv+mIBKfQetwd3CRilhgJQ1COKLUvaws=;
        b=G1MU/kpUExt93ynEH32eNTrB3Pg+ldOqGnJApB9xHNNUZ/UzuYw7ok2K6doHTsHmEN
         gKyG5NnoXwpxszthJx3qxa9kWtWgE7oyDBCPCFuugRI3DA/7LGXMHVYfK8wYvPL008Ji
         z0xQWarQ2wteutqwAiHEPMTfPbbJkQWSIvVtvgrcI+17zmMN39pH96PCUA4OYs8BnP5E
         Jb0XZzf1kOxfKBHM1DkRkbPLgoQl6Bw90BwnQbniqtsyIgZHQNm8w7fsFI/Om02MDsRI
         k7RDteCTcb4GWvBtiGHrvMhfUHj2q5YAPbRTLvGR8BIbfQOLgIGjEFSy186dSFxRbmHl
         JGuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533420; x=1798138220;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QRlesiiKBMNJv+mIBKfQetwd3CRilhgJQ1COKLUvaws=;
        b=vQsLKQzxJNUs85NkBUd7N50NBuOm9q78udQ9S/+lZgixmG7IMQXYrIiquqI8trrvOX
         e0NPKpR5u/+4ri5lI/BjRV5lWk9e2ItHnL8gY1Wa/xIJ8o4sG29nip+Vi/WlnEkQ499Q
         oarmI5r2Rx7QrQ+NACDJKzg+NYX+680fFKjiv99V3o3onPXaPjq9lBnLtuh4BoCH3XWx
         82JWalvB2bWSlqrCRvgSqo1LhWw3NchBaZtrQp3VnQq42fcBl3aoJI1Vqz+L6iHRlSoV
         yI3de3aBx6MqchqF4YYUBDE1MHy2zKUwhZ2eVwcZKeU4VgGLML31aLi4w2n5AyM40adi
         EG8g==
X-Forwarded-Encrypted: i=1; AL+hErFSeFEsxGNn4sIQWQXf0Vtq3x19PsjajAVQPqCwHYmtlxWaqQlR+KEKgRVngMtIFBMdGIdD9f1ktBVuun2t@vger.kernel.org
X-Gm-Message-State: AB4q+uGxHYdE6DIt1/2ytIQaMLaMrp0i8XjRX4F3x1oSut7OqPqG8udf
	fr1FBSn9EUidQWOL1DHlGx0if3n0bM8pCC+WzstyEeuamfKUE1GYikNudFs5oGP1xFBPbpV9BXL
	m1jOYK2jCsb81egSdG5xDhV8+q7MDMZCS27y3s6ejvYyWf+po8rFSMCqsg9Vkv7uhY5bq
X-Gm-Gg: AZFdTZf0yFRrrbIat0GowHE3jhLr4PGv3Asu0e9v0fnYp4oum6v3mJ8dc0I1c9Z4FtO
	/ebJjRQCnLGYWuWC2Ebb2WqcKiOOFe2Qs01zC8dTrg+cg54GSCcDnxokzlxlL7m9qL+I7NdpTh5
	2GpwgqM205JM6ZAlgLe7HPyqlVGlmon713iL2fhF8luOJkRcqWEsfd4G8IEoQqI8M4soNY6JAHv
	iK08AEuUVCCpS0mlnNsK+DjKKwvZy62ktWU7zbcaWmxstnMKsBrEH0h5fPQ3udw7ODYwDihb46l
	HuVMZKNKXF2WokMxrnBBYOSQG+qmso9L2bljtRKfQb7R92zNjmrp45/Fw/qt6eomxZymYJmKtSW
	gz995C7gJ0Zi04A0cmIgvhIfTnazSdsNa6myU4kiWB7GD8ClEHkccd7aB8Bi9sj2IVvksqtjNeF
	OIiJOTuiCthXsE
X-Received: by 2002:a17:902:cf05:b0:2ed:acb:aa95 with SMTP id d9443c01a7336-2f548b716b5mr22198415ad.32.1797533419921;
        Thu, 17 Dec 2026 10:50:19 -0800 (PST)
X-Received: by 2002:a17:902:cf05:b0:2ed:acb:aa95 with SMTP id d9443c01a7336-2f548b716b5mr22198165ad.32.1797533419372;
        Thu, 17 Dec 2026 10:50:19 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.50.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:50:19 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 32/36] media: qcom: av1e: Scale the clock and bandwidth with the load
Date: Fri, 18 Dec 2026 00:16:20 +0530
Message-ID: <20261217184700.2460913-33-dipayaan.roy@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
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
X-Proofpoint-GUID: jqTksLkEztTydybDZITj8guNbdJUPXql
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfXwwUswIT6hm8h
 JuKw8wFzhFD34DtJfmTw8zKCE9aNepgaRoXGfsAr5jsjVv90N/ivETPwnuLZChIKpE6KCQ+7uaZ
 1Bf9X1QEYS2IfxL+WBaCCbPeRXVXkTAPNF1qYaPs6xzVGUUZxmvb+M5hds2t56QShhx84NS4COW
 hwXrItq+Wh/77oMOogWoynaU9wsT/vsvOFcB0m2XIHkySNj5Az1B3npM5yoET16JPZJef1jEUsh
 Kgb/Oha9EFpO6kYserg9w10ipN6DrZvDRbWdbDMwCW6/SfyqmSe8nTZO3eK1AG3Mz72kbsL6GCE
 KcAP8gAxoGZPg+PVpOp56kR3aC/Y0AHg1c8tWVR5HEZppivUYlaYKQchuBN7STFyeVkyDqNfkIa
 bRLju68cAhKGKoyT9SsMo1PLfnO8NyRZkbSOaOw7SePrNlgA1bQahu5XuUtITTuFkK8fziabiaT
 Lgxhy1eZAGOJv7qdwDQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX/41/+eNcY4Sn
 JgL18PX6faqTlVJSczFRHikUKsT05qLyfP2zgWAxvBRb2tYmn7CPGF/DBUKPVDFpUM4sOATS2F1
 a9D1Hxh2kYMs5PX2aKF/CPn3dvqj6ic=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b242eed cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=PbC414tzAsyNL-tNBicA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: jqTksLkEztTydybDZITj8guNbdJUPXql
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170074

The core clock and the interconnect votes are at their maximum whenever
the core is on. Give each started session a load in macroblocks per
second, from its frame rate and size, and scale the core clock and the
DDR vote linearly with the sum, up to their maximum at the SoC limit,
1944000 (3840x2160 at 60 fps) on Glymur. The DDR vote stays at least at
its minimum and the cpu-cfg vote is fixed; with no load the clock is at
its lowest OPP.

The load is updated when a session starts or stops and when the frame
rate changes, a collapsed core picks it up at the next power on.

The boot and SysInit run at the full vote, the session load is applied
once the core is up. The bandwidth is raised before the clock and
dropped after it, a failed step votes the old load again. The load is
summed in 64 bits and capped at the SoC maximum.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/av1e/av1e_core.c  | 42 ++++++++++++++
 drivers/media/platform/qcom/av1e/av1e_core.h  |  7 +++
 drivers/media/platform/qcom/av1e/av1e_probe.c |  2 +
 .../media/platform/qcom/av1e/av1e_resources.c | 57 ++++++++++++++++++-
 .../media/platform/qcom/av1e/av1e_resources.h |  1 +
 .../media/platform/qcom/av1e/av1e_session.c   | 25 ++++++++
 .../media/platform/qcom/av1e/av1e_session.h   |  3 +
 7 files changed, 135 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/av1e/av1e_core.c b/drivers/media/platform/qcom/av1e/av1e_core.c
index 2e437ec7cd3f..7e57f0163c1b 100644
--- a/drivers/media/platform/qcom/av1e/av1e_core.c
+++ b/drivers/media/platform/qcom/av1e/av1e_core.c
@@ -22,6 +22,7 @@
 #include "av1e_hfi_command.h"
 #include "av1e_hfi_queue.h"
 #include "av1e_hfi_response.h"
+#include "av1e_resources.h"
 #include "av1e_session.h"
 #include "av1e_vpu_common.h"
 
@@ -365,6 +366,8 @@ int av1e_core_init(struct av1e_core *core)
 	if (ret)
 		goto exit;
 
+	/* Boot and SysInit at the full clock and bandwidth, the session load comes after */
+	core->load_mbps = core->soc->max_mbps;
 	ret = av1e_core_power_on(core);
 	if (ret)
 		goto err_queue_deallocate;
@@ -392,6 +395,7 @@ int av1e_core_init(struct av1e_core *core)
 	dev_info(core->dev, "AV1E core initialised, HFI host 0x%x engine 0x%x\n",
 		 core->intf_ver.host_intf_ver, core->intf_ver.engine_intf_ver);
 
+	av1e_core_update_load(core);
 	mutex_unlock(&core->lock);
 	pm_runtime_put_autosuspend(core->dev);
 
@@ -401,6 +405,8 @@ int av1e_core_init(struct av1e_core *core)
 	av1e_core_power_off(core, true);
 err_queue_deallocate:
 	av1e_hfi_queues_deallocate(core);
+	/* Powered off, this only goes back to the session load */
+	av1e_core_update_load(core);
 exit:
 	release_firmware(fw);
 	mutex_unlock(&core->lock);
@@ -464,6 +470,42 @@ void av1e_core_fatal(struct av1e_core *core, const char *reason)
 	queue_work(system_freezable_wq, &core->reset_work);
 }
 
+/*
+ * Sum the session loads and rescale the clock and the bandwidth when the sum
+ * changes. Called under core->lock; a collapsed core picks the load up at the
+ * next power on.
+ */
+void av1e_core_update_load(struct av1e_core *core)
+{
+	struct av1e_session *sess;
+	u64 sum = 0;
+	u32 load;
+	int ret;
+
+	lockdep_assert_held(&core->lock);
+
+	spin_lock(&core->sess_lock);
+	list_for_each_entry(sess, &core->sessions, list)
+		sum += READ_ONCE(sess->mbps);
+	spin_unlock(&core->sess_lock);
+
+	/* Past soc->max_mbps the clock and the bandwidth are at their maximum */
+	load = min_t(u64, sum, core->soc->max_mbps);
+	if (load == core->load_mbps)
+		return;
+
+	dev_dbg(core->dev, "load %u -> %u MB/s\n", core->load_mbps, load);
+	if (!core->powered) {
+		core->load_mbps = load;
+		return;
+	}
+
+	/* A failed step leaves the old load, the next update tries again */
+	ret = av1e_scale_resources(core, load);
+	if (ret)
+		dev_warn(core->dev, "scaling to %u MB/s failed %d\n", load, ret);
+}
+
 /*
  * The FW does not take WAKEUP_VPU after a SLEEP_VPU with a session started.
  * End the started sessions instead: their buffers are returned with an error
diff --git a/drivers/media/platform/qcom/av1e/av1e_core.h b/drivers/media/platform/qcom/av1e/av1e_core.h
index 37b78bd95e5b..8a7f6f3e65e5 100644
--- a/drivers/media/platform/qcom/av1e/av1e_core.h
+++ b/drivers/media/platform/qcom/av1e/av1e_core.h
@@ -166,11 +166,14 @@ enum av1e_icc_path {
  * @fw_name: firmware image, unless DT has "firmware-name"
  * @max_core_clk: core clock at the top OPP
  * @ddr_max_kbps: peak DDR bandwidth vote
+ * @max_mbps: load at which the core clock and the DDR vote reach their
+ *	maximum, in macroblocks per second
  */
 struct av1e_soc_data {
 	const char *fw_name;
 	unsigned long max_core_clk;
 	u32 ddr_max_kbps;
+	u32 max_mbps;
 };
 
 /*
@@ -206,6 +209,8 @@ struct av1e_soc_data {
  *	done yet, or the core failed and was collapsed), so this is tracked
  *	apart from runtime PM.
  * @irq_on: core->irq is enabled, under @lock.
+ * @load_mbps: sum of the session loads, under @lock. The clock
+ *	and the bandwidth are scaled from it.
  * @hwl_state: SysInit progress.
  * @irq_events: AV1E_IRQ_EVT_* bits set by the hard IRQ handler and consumed
  *	by the IRQ thread.
@@ -254,6 +259,7 @@ struct av1e_core {
 	bool removed;
 	bool powered;
 	bool irq_on;
+	u32 load_mbps;
 	enum av1e_hwl_state hwl_state;
 	struct av1e_hfi_data hfi;
 	struct av1e_intf_ver intf_ver;
@@ -289,6 +295,7 @@ int av1e_core_runtime_resume(struct av1e_core *core);
 int av1e_core_system_suspend(struct av1e_core *core);
 int av1e_core_system_resume(struct av1e_core *core);
 int av1e_core_system_restore(struct av1e_core *core);
+void av1e_core_update_load(struct av1e_core *core);
 void av1e_core_init_recovery(struct av1e_core *core);
 void av1e_core_kick_hang_check(struct av1e_core *core, bool progress);
 
diff --git a/drivers/media/platform/qcom/av1e/av1e_probe.c b/drivers/media/platform/qcom/av1e/av1e_probe.c
index 869831084964..81417517ba99 100644
--- a/drivers/media/platform/qcom/av1e/av1e_probe.c
+++ b/drivers/media/platform/qcom/av1e/av1e_probe.c
@@ -406,6 +406,8 @@ static const struct av1e_soc_data glymur_soc = {
 	.max_core_clk = 600000000,
 	/* 5800000000 bytes/s */
 	.ddr_max_kbps = 5800000,
+	/* 3840x2160 at 60 fps */
+	.max_mbps = 1944000,
 };
 
 static const struct of_device_id av1e_dt_match[] = {
diff --git a/drivers/media/platform/qcom/av1e/av1e_resources.c b/drivers/media/platform/qcom/av1e/av1e_resources.c
index db20183f9a75..5d10b72bf8b6 100644
--- a/drivers/media/platform/qcom/av1e/av1e_resources.c
+++ b/drivers/media/platform/qcom/av1e/av1e_resources.c
@@ -19,6 +19,15 @@
 /* Register access path vote, in kBps */
 #define AV1E_CPU_CFG_KBPS			1000
 
+/* Lowest DDR vote while the core is on, in kBps */
+#define AV1E_DDR_MIN_KBPS			1000
+
+/* @max scaled by the load, the share of soc->max_mbps it uses */
+static u64 av1e_scale_by_load(struct av1e_core *core, u64 max)
+{
+	return min(div_u64(max * core->load_mbps, core->soc->max_mbps), max);
+}
+
 static int av1e_icc_vote(struct av1e_core *core, u32 cfg_kbps, u32 ddr_kbps)
 {
 	core->icc_tbl[AV1E_ICC_CPU_CFG].avg_bw = cfg_kbps;
@@ -31,7 +40,11 @@ static int av1e_icc_vote(struct av1e_core *core, u32 cfg_kbps, u32 ddr_kbps)
 
 int av1e_set_icc_bw(struct av1e_core *core)
 {
-	return av1e_icc_vote(core, AV1E_CPU_CFG_KBPS, core->soc->ddr_max_kbps);
+	/* DDR follows the load, at least AV1E_DDR_MIN_KBPS */
+	u32 ddr_kbps = max_t(u64, av1e_scale_by_load(core, core->soc->ddr_max_kbps),
+			     AV1E_DDR_MIN_KBPS);
+
+	return av1e_icc_vote(core, AV1E_CPU_CFG_KBPS, ddr_kbps);
 }
 
 int av1e_unset_icc_bw(struct av1e_core *core)
@@ -49,6 +62,12 @@ void av1e_disable_unprepare_clocks(struct av1e_core *core)
 	clk_bulk_disable_unprepare(core->clk_count, core->clock_tbl);
 }
 
+/* Clock: with no load this is 0, which selects the lowest OPP */
+static unsigned long av1e_core_clk_rate(struct av1e_core *core)
+{
+	return av1e_scale_by_load(core, core->soc->max_core_clk);
+}
+
 /*
  * The lowest OPP at or above @freq, the highest one past the table. The table
  * has a rate per clock, @freq is the one of the first (core) clock.
@@ -85,7 +104,7 @@ int av1e_enable_power_domains(struct av1e_core *core)
 {
 	int ret;
 
-	ret = av1e_opp_set_rate(core->dev, core->soc->max_core_clk);
+	ret = av1e_opp_set_rate(core->dev, av1e_core_clk_rate(core));
 	if (ret)
 		return ret;
 
@@ -102,6 +121,40 @@ void av1e_disable_power_domains(struct av1e_core *core)
 	pm_runtime_put_sync(core->pd_dev);
 }
 
+static int av1e_scale_step(struct av1e_core *core, bool bw)
+{
+	if (bw)
+		return av1e_set_icc_bw(core);
+
+	return av1e_opp_set_rate(core->dev, av1e_core_clk_rate(core));
+}
+
+/*
+ * Move a powered core to @mbps, under core->lock. The bandwidth goes up before
+ * the clock and comes down after it. On failure the old load is voted again
+ * and kept in core->load_mbps.
+ */
+int av1e_scale_resources(struct av1e_core *core, u32 mbps)
+{
+	u32 old_mbps = core->load_mbps;
+	bool bw_first = mbps > old_mbps;
+	int ret;
+
+	core->load_mbps = mbps;
+	ret = av1e_scale_step(core, bw_first);
+	if (!ret) {
+		ret = av1e_scale_step(core, !bw_first);
+		if (!ret)
+			return 0;
+	}
+
+	/* The first step may be half done, icc_bulk_set_bw() does not undo */
+	core->load_mbps = old_mbps;
+	av1e_scale_step(core, bw_first);
+
+	return ret;
+}
+
 /* AV1ECC ARES / GCC_AV1E_BCR: put the block in a known state for the next boot. */
 int av1e_reset_controller(struct av1e_core *core)
 {
diff --git a/drivers/media/platform/qcom/av1e/av1e_resources.h b/drivers/media/platform/qcom/av1e/av1e_resources.h
index 6fb3828c12c1..bd52223441a7 100644
--- a/drivers/media/platform/qcom/av1e/av1e_resources.h
+++ b/drivers/media/platform/qcom/av1e/av1e_resources.h
@@ -15,5 +15,6 @@ void av1e_disable_power_domains(struct av1e_core *core);
 int av1e_prepare_enable_clocks(struct av1e_core *core);
 void av1e_disable_unprepare_clocks(struct av1e_core *core);
 int av1e_reset_controller(struct av1e_core *core);
+int av1e_scale_resources(struct av1e_core *core, u32 mbps);
 
 #endif
diff --git a/drivers/media/platform/qcom/av1e/av1e_session.c b/drivers/media/platform/qcom/av1e/av1e_session.c
index b7f8149ba4e6..10010f87cc2c 100644
--- a/drivers/media/platform/qcom/av1e/av1e_session.c
+++ b/drivers/media/platform/qcom/av1e/av1e_session.c
@@ -438,6 +438,15 @@ struct av1e_session_frame_args {
 	struct av1e_dyn_props *dyn;
 };
 
+/* Load in MB/s: fps * DIV_ROUND_UP(width, 16) * DIV_ROUND_UP(height, 16) */
+static u32 av1e_session_mbps(const struct av1e_session_prop *p)
+{
+	u64 mbps = DIV_ROUND_UP_ULL(p->frame_rate, 1 << 16) *
+		   DIV_ROUND_UP(p->input_width, 16) * DIV_ROUND_UP(p->input_height, 16);
+
+	return min_t(u64, mbps, U32_MAX);
+}
+
 /* Dynamic properties, the subset V4L2 can change while streaming */
 static int av1e_session_send_dyn_props(struct av1e_session *sess, struct av1e_dyn_props *dyn)
 {
@@ -450,6 +459,9 @@ static int av1e_session_send_dyn_props(struct av1e_session *sess, struct av1e_dy
 			return ret;
 		p->frame_rate = dyn->frame_rate;
 		dyn->frame_rate_chng = false;
+		/* Submitted under core->lock */
+		WRITE_ONCE(sess->mbps, av1e_session_mbps(p));
+		av1e_core_update_load(sess->core);
 	}
 
 	if (dyn->bitrate_chng && p->rc_mode != AV1E_RC_QUALITY) {
@@ -748,6 +760,16 @@ static bool av1e_session_state_left(struct av1e_session *sess, enum av1e_session
 	return av1e_session_get_state(sess) != state || !av1e_session_alive(sess);
 }
 
+static void av1e_session_set_load(struct av1e_session *sess, u32 mbps)
+{
+	struct av1e_core *core = sess->core;
+
+	mutex_lock(&core->lock);
+	WRITE_ONCE(sess->mbps, mbps);
+	av1e_core_update_load(core);
+	mutex_unlock(&core->lock);
+}
+
 /*
  * The FW holds frames and answers a DRAIN long after the doorbell, so the
  * runtime PM reference covers the started session, not each submission.
@@ -823,6 +845,7 @@ int av1e_session_start(struct av1e_session *sess)
 	/* Before submitting, the OPEN response moves the session on */
 	sess->boot_id = READ_ONCE(core->boot_id);
 	av1e_session_set_state(sess, AV1E_SESS_STARTING);
+	av1e_session_set_load(sess, av1e_session_mbps(&sess->prop));
 
 	ret = av1e_session_submit(sess, av1e_session_cmd_start, NULL);
 	if (ret)
@@ -927,6 +950,8 @@ int av1e_session_stop(struct av1e_session *sess)
 			av1e_session_defer_buf(core, &sess->int_buffer[i]);
 		av1e_session_defer_buf(core, &sess->seq_hdr.buff);
 	}
+	WRITE_ONCE(sess->mbps, 0);
+	av1e_core_update_load(core);
 	mutex_unlock(&core->lock);
 
 	av1e_session_set_state(sess, AV1E_SESS_CREATED);
diff --git a/drivers/media/platform/qcom/av1e/av1e_session.h b/drivers/media/platform/qcom/av1e/av1e_session.h
index 80f62b75f3f1..1a3a608cf7dc 100644
--- a/drivers/media/platform/qcom/av1e/av1e_session.h
+++ b/drivers/media/platform/qcom/av1e/av1e_session.h
@@ -141,6 +141,8 @@ struct av1e_session_ops {
  * core->sess_lock.
  * @last_fence_id: fence of the last submission for this session, waited on
  *	before buffers the FW may still access are freed.
+ * @mbps: macroblocks per second while started, 0
+ *	otherwise. Written under core->lock.
  * @boot_id: core->boot_id the session was started on. After a reset the FW
  *	does not know the session, nor its fences.
  * @drain_work: fails the core when a drain does not complete, restarted by
@@ -164,6 +166,7 @@ struct av1e_session {
 	struct av1e_dma_buf int_buffer[2];
 	struct av1e_seq_hdr seq_hdr;
 	u32 last_fence_id;
+	u32 mbps;
 	u32 boot_id;
 	struct delayed_work drain_work;
 	bool pm_ref;
-- 
2.43.0

