Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408247;
	b=Z/CHPD86ja4cL0WXjw+5KJSUVPvOXf4wU/lQkIT6j01ectlqiHODkJqFkwVWqswjdZX7
	 bweB3QlUyY2nj+gOJDFxin50cWCiyPKuee7sCvioAImEHG6pBOUXnS4THBVT+ydXe5i3C
	 LFDjvcTjEp+zlyUSjcZPSaY4MCn4HEE42IIW9h2NZjt0OwOlFHu1wKDvgOFaW8hF/flhZ
	 ZpEC7o/pWWSLkilmVN5+feJhgGNiLbNg49Bz8tBbdFNJv153H0QuXkn+bArpj2JiIAqf3
	 hIS3zdIsMexzcB0erdD8L3N4sBm2Ej3FLva70PemIdXSgfsrUN61EPBtAxAZdTBwStA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408247;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=o4p3BwNAvimWqAyvD+ROyKmjIRKQWH8/grq/h4oGdTU=;
	b=ErvJs7/ZVL1NaEFc50unzaT7kB1vU3pv7qu3YXwFSkv1mP9TSirN0hB9eEyLpCAO4c2w
	 DVWCRWvyl2eNZZOi0tFE9i+QN+4s6UfllXwjJh4oS2KujWLIFyorsMXDJ/XyN+ddwlk7Q
	 7uf2D5HzJkyQfo0vltOGg4ixXTy1he5W6rv9lWtUIKcKfCpZuncNDJrDn5fgL2iRMqQTq
	 vhmHHkPhx/6o+V/sqUPpGZToOSR7WFwOCZboTmQ8ep4zPrHdEB/5E8Z4pjhV3qRo8irnw
	 77wDCzvwGo5TsrFT9n84U3ssFtzIMXwDKcD1QpoP+M+WUfB0O2pMsKRr70DR8dtCN+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FFtSO3Lp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ccsTl1ho;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6AEA60A3812
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:04:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6AEA60A3812
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FFtSO3Lp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ccsTl1ho
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7lOwl2956199
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:04:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=o4p3BwNAvim
	WqAyvD+ROyKmjIRKQWH8/grq/h4oGdTU=; b=FFtSO3Lp+PXBgesZM8Z8KUslLt+
	x6h5pmFUZ7pHTKOgdmKRqlj0WVbjZyQgO3ytAu8zhIN8yIy94rpkadQh8GeRZnsE
	LSoAAbTeYAIcKt83eI7micJhuRXoiBoV50veyOytJcAsPItoPvr0FZFqp8KjG+/w
	LhkuO+uiGOcGoST9I9BOnlJGCNlk18TyCeKXIXPK0OWIuDiUXNNIOLvf12Jm8158
	uSj6cia3WveDm1kL8b6HB9pqYi890fTvo1Ik7owdpUZqsFmE8Qi4XLylo31ZJYDY
	CEleXmgoeI1QdjGe0DOQ+t6HQ/dkWc1LMqMMVf2SC4HU2CO2ZvF9WXALu2Q==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs1bv1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:04:05 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-98a9c848bf0so277281241.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:04:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408245; x=1798013045; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o4p3BwNAvimWqAyvD+ROyKmjIRKQWH8/grq/h4oGdTU=;
        b=ccsTl1ho//pMGaPng1Qmn2QWTMQ6XNVokA2DUB9nJT8hl2MlaitesAEHL7fIs62P9v
         lvGmrRbAAiSWYFXRNXLqBdClVXBe5G4zpnNNxolcQgr64YuW4lKXtCbN6fwnhAYHkORK
         tdIH55cV3/oeHyTaePrmjp+RfcSTzkvfy0dm731Iptc0Y0gVlCVhXlDgyIh0WHWtotDV
         5UL0e0+0mbNMefyrxn09f2ZR5qNjYUtca8qyViR6njeLRl3Ti/k4onosxCy2LU6wa8wp
         fOohmD1KDVwgcR2PuAjwY6/3nachV8LH6EAioIaXr+qbYyqXVXVSCXZGzaaESnL+m+Mn
         qQ/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408245; x=1798013045;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o4p3BwNAvimWqAyvD+ROyKmjIRKQWH8/grq/h4oGdTU=;
        b=LwomJVcIOljMAuYnXUMAmUIe+0aze34ANbqV7Jrc8cx+RR79HbYDV4Bhv/YJVblVYW
         xmSE3ZaSo2YhowTG59mepqQ4zv3Pm3xx0QHflAfDM94kYISlxtKD233OdU8/1Y+3QeLI
         kS3sVikt86a+gDMoMq36R4uPbNV5ad6NSLK+eWa1W7yXosdET3993p7XJ7tkvAnCoqq0
         1JsIrM0R438pLJiGXnVKx17kz6h1nvvrYPZg3jxT+aUl19AixjZ9P8INX24JO/QH2Tm+
         BiEg7I27GvHNBk7vAaKlB+DiAN7h1M9wC8/g7ZFeNorduQzavacMq3NX0pL4n5YKT7pP
         6xCQ==
X-Forwarded-Encrypted: i=1; AL+hErGig6qlijMU0X1/4idbZktzRs9Kmz1clKyZxrUihfWcZIwU5870R6pTU88flzoJfj42NG9C1EUK1mWfQRzb@vger.kernel.org
X-Gm-Message-State: AB4q+uFnP3dNDXDLvap0wIltxol6N054EryQscChSJusQC6oquFwYRf8
	ENOPenpdpE5z1r2p41nJN7bEZjT2K54XDWzvA9+4ldSX3nQDKnGTx0VRCEQHHWkWpHBvszZVC+J
	WbOyGU1r7Em6/0DwGm2YJOU05EVzNlnT3/YK6rlAhaThVvyimlKlixaY6gPO/IHfbRBaL
X-Gm-Gg: AZFdTZegawNsr+G3S0SA4LHGGSZqf0mRURZ5vYSkXM7PBGN+sObQg4zcgEGU4wUUF1X
	+fRtUXP+txGJrEZWY1mJpM8y9pJxzg9uvQFfUQPuH2nDJEulkpmNwIM4l0btDDPKCpgSaTZJhz9
	0O6KuwC7Pw/hQKT3uzZFvireqP3asw6KNnPdsyzUVhYkwBAj3ALtLQE2YUlT+VjVoZmn/aQrnIQ
	+YeK6KqMPoCNLlIb+oPJRGjVXtJ+cMfEeFVorULLLSg5nhCUUJ0TVkGEzjeSozTLdi0bsao4WjD
	GdJtIgD5G7V8zLqSeUY3wFOOf/+hDyk22acCu5H9PUe/ANzIHxHvBjJLZMckyzqW/V5CgVcVwtt
	26GdDXCd7XbrT4zYr1gNTV3H7X8W1XtG3m7DAeLPDvUmz21w6VAg9NZGknqKnSQ6dKPyen3MLzq
	w=
X-Received: by 2002:a05:6102:5689:b0:7d9:36c7:2ba1 with SMTP id ada2fe7eead31-7dbd25c3a8bmr486510137.23.1797408244639;
        Wed, 16 Dec 2026 00:04:04 -0800 (PST)
X-Received: by 2002:a05:6102:5689:b0:7d9:36c7:2ba1 with SMTP id ada2fe7eead31-7dbd25c3a8bmr486500137.23.1797408244050;
        Wed, 16 Dec 2026 00:04:04 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:03 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan <skhan@linuxfoundation.org>, William <william@mantly.vip>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, alsa-devel@alsa-project.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v6 14/25] ASoC: qcom: audioreach: add speaker protection calibration trigger infrastructure
Date: Wed, 16 Dec 2026 08:03:12 +0000
Message-ID: <20261216080323.19893-15-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b2245f5 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=-6wKo-4vjbVvIDpHPI4A:9 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-ORIG-GUID: WkT18Jv3HfILyRg4uBL7gkbMzhL_35c5
X-Proofpoint-GUID: WkT18Jv3HfILyRg4uBL7gkbMzhL_35c5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX4zdT05Bn0JZJ
 IxNS2wZg/hEw7xX5iHBs3mmrfoo6pfhM4aItmMgARnZRlxqsD/7p3M/nH2O9+RvIhzr4s3OMINz
 5c8bLDNw8M7+w9GQ881EEfZRfBm68KE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX9RUeCPqtX55B
 LlJR8uclqj2lcuTqMpRhSYPg5fuKC7uhXJl9NZnG176v9PbD4XEwFXt8rKmZr+hHhy8sdxTFyhr
 rkejdFLkM249Esfe3PZ7FEjRwwCX2FCYmShLQxTmvILJX4BT8hWldSrmzeLkcdCUAYYaxrGJZYt
 OmmNH3rlCyb5+RpGZe5C0ej5YCafqMv1ws/+B6qY+zjNJpbZyzYvD+vNYMFFKqozWiP8tci6wi1
 ZusjgQeQX68fOp0+kNl+84QgWjZG+sr2yZnooJltCaj9kXGlo6o4iRgutD3hFK6u+yNHkecbclj
 URiJvLnX2HJk11p5tVrfEqhHH0JwiLtIOt6VIcgLeKOMB/vWOpGfRG9eke3+J01ulJpr76650IM
 M9X73qWjEYrypkI5w8xVVbhtdAqr+zKZZ2JCbitW33VbH1vT/dZJVMo6c4gCaDihUoeBwEyehjo
 vPgjErANd0SjCoOSZXg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

Introduce the speaker protection operation mode as an internal state
(default Normal) and a write-only edge trigger to start a calibration
run:

 - sp_operation_mode holds the current mode;
   audioreach_get_sp_operation_mode() exposes it as read-only status
   for userspace kcontrols.
 - audioreach_trigger_sp_calibration() flips Normal -> Calibration via
   cmpxchg, returning -EBUSY if a run is already in flight, and arms a
   60 s watchdog to bound the armed state.
 - On the DSP reporting terminal state for every speaker, the mode
   auto-returns to Normal and the watchdog is cancelled. The VI module
   path uses the current mode on the next configure.

The calibration run is edge-triggered rather than a user-visible mode
so a stale alsactl state file cannot flip the DSP into Calibration and
nothing can leave the system stuck there.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 258 +++++++++++++++++++++++-------
 sound/soc/qcom/qdsp6/audioreach.h |   5 +
 sound/soc/qcom/qdsp6/q6apm.c      |   8 +
 3 files changed, 212 insertions(+), 59 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index c132610a8391..42efa9a229e9 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -5,6 +5,7 @@
 #include <linux/mutex.h>
 #include <linux/slab.h>
 #include <linux/soc/qcom/apr.h>
+#include <linux/workqueue.h>
 #include <sound/soc.h>
 #include <sound/soc-dai.h>
 #include <sound/pcm.h>
@@ -13,6 +14,8 @@
 #include "q6apm.h"
 #include "audioreach.h"
 
+static u32 sp_operation_mode;
+
 enum sp_vi_cali_state {
 	SP_VI_CALI_IDLE,	/* Not calibrating */
 	SP_VI_CALI_RUNNING,	/* Events arriving, none decisive yet */
@@ -1466,6 +1469,103 @@ static int audioreach_gain_set(struct q6apm_graph *graph,
 	return q6apm_send_cmd_sync(graph->apm, pkt, 0);
 }
 
+u32 audioreach_get_sp_operation_mode(void)
+{
+	return READ_ONCE(sp_operation_mode);
+}
+
+/*
+ * Calibration is edge-triggered rather than a user-visible mode. Guard
+ * against a trigger write while a run is still in flight, and bound the
+ * armed state with a watchdog so a trigger without a matching playback
+ * does not leave the system in Calibration forever.
+ */
+#define SP_CAL_WATCHDOG_SECS	60
+
+static void audioreach_sp_cal_watchdog_fn(struct work_struct *work);
+static DECLARE_DELAYED_WORK(sp_cal_watchdog, audioreach_sp_cal_watchdog_fn);
+
+static bool sp_vi_cali_state_is_terminal(u32 state);
+static const char *sp_vi_cali_state_name(u32 state);
+
+/*
+ * Close an armed run, mark unfinished slots inactive, and flag the result
+ * as ABORTED so userspace can tell this attempt from an earlier one.
+ * Returns true if an armed run was actually closed.
+ */
+static bool audioreach_sp_close_vi_run(struct device *dev)
+{
+	unsigned int i;
+
+	guard(mutex)(&sp_vi_r0_lock);
+
+	if (!sp_vi_r0.armed)
+		return false;
+
+	sp_vi_r0.armed = false;
+	sp_vi_r0.state = SP_VI_CALI_ABORTED;
+
+	for (i = 0; i < MAX_SP_VI_SPEAKERS; i++) {
+		u32 state = sp_vi_r0.last_state[i];
+
+		/* Slot never reported: not part of this run */
+		if (!sp_vi_r0.seen_states[i])
+			continue;
+
+		if (sp_vi_cali_state_is_terminal(state))
+			continue;
+
+		if (dev)
+			dev_info(dev, "VI calibration channel %u: aborted while %s\n",
+				 i, sp_vi_cali_state_name(state));
+		sp_vi_r0.last_state[i] = VI_CALIBRATION_STATE_INACTIVE;
+	}
+
+	return true;
+}
+
+static void audioreach_sp_cal_watchdog_fn(struct work_struct *work)
+{
+	if (cmpxchg(&sp_operation_mode, PARAM_ID_SP_VI_OP_MODE_CALIBRATION,
+		    PARAM_ID_SP_VI_OP_MODE_NORMAL) !=
+	    PARAM_ID_SP_VI_OP_MODE_CALIBRATION)
+		return;
+
+	audioreach_sp_close_vi_run(NULL);
+	pr_info("audioreach: SP calibration watchdog fired, back to Normal\n");
+}
+
+/* Finish before writing the mode so a trigger racing in cannot be clobbered */
+static void audioreach_sp_finish_calibration(void)
+{
+	cancel_delayed_work_sync(&sp_cal_watchdog);
+	WRITE_ONCE(sp_operation_mode, PARAM_ID_SP_VI_OP_MODE_NORMAL);
+}
+
+/*
+ * Drain the calibration state so a later APM rebind does not see the mode
+ * stuck in Calibration (or a stale sp_vi_r0.armed) from the previous bind.
+ */
+void audioreach_sp_shutdown(void)
+{
+	cancel_delayed_work_sync(&sp_cal_watchdog);
+	WRITE_ONCE(sp_operation_mode, PARAM_ID_SP_VI_OP_MODE_NORMAL);
+	audioreach_sp_close_vi_run(NULL);
+}
+EXPORT_SYMBOL_GPL(audioreach_sp_shutdown);
+
+int audioreach_trigger_sp_calibration(void)
+{
+	if (cmpxchg(&sp_operation_mode, PARAM_ID_SP_VI_OP_MODE_NORMAL,
+		    PARAM_ID_SP_VI_OP_MODE_CALIBRATION) !=
+	    PARAM_ID_SP_VI_OP_MODE_NORMAL)
+		return -EBUSY;
+
+	schedule_delayed_work(&sp_cal_watchdog,
+			      SP_CAL_WATCHDOG_SECS * HZ);
+	return 0;
+}
+
 static bool sp_vi_cali_state_is_failure(u32 state)
 {
 	return state == VI_CALIBRATION_STATE_FAILED ||
@@ -1513,77 +1613,88 @@ void audioreach_vi_calibration_event(struct device *dev,
 {
 	bool decisive = true;
 	bool success = true;
+	bool finish = false;
 	unsigned int i;
 	u32 bit;
 
-	guard(mutex)(&sp_vi_r0_lock);
+	scoped_guard(mutex, &sp_vi_r0_lock) {
+		/* A zero-channel event has no per-speaker payload to advance the run */
+		if (!num_ch)
+			return;
 
-	/* A zero-channel event has no per-speaker payload to advance the run */
-	if (!num_ch)
-		return;
+		if (!sp_vi_r0.armed)
+			return;
 
-	if (!sp_vi_r0.armed)
-		return;
-
-	/* First event of this run: drop the previous result */
-	if (!memchr_inv(sp_vi_r0.seen_states, 0, sizeof(sp_vi_r0.seen_states))) {
-		sp_vi_r0.state = SP_VI_CALI_RUNNING;
-		sp_vi_r0.num_ch = 0;
-		memset(sp_vi_r0.r0_cali_q24, 0, sizeof(sp_vi_r0.r0_cali_q24));
-	}
+		/* First event of this run: drop the previous result */
+		if (!memchr_inv(sp_vi_r0.seen_states, 0, sizeof(sp_vi_r0.seen_states))) {
+			sp_vi_r0.state = SP_VI_CALI_RUNNING;
+			sp_vi_r0.num_ch = 0;
+			memset(sp_vi_r0.r0_cali_q24, 0, sizeof(sp_vi_r0.r0_cali_q24));
+		}
 
-	for (i = 0; i < num_ch; i++) {
-		u32 state = cali->cali_param[i].state;
+		for (i = 0; i < num_ch; i++) {
+			u32 state = cali->cali_param[i].state;
 
-		if (sp_vi_cali_state_is_failure(state))
-			success = false;
-		else if (!sp_vi_cali_state_is_terminal(state))
-			decisive = false;
+			if (sp_vi_cali_state_is_failure(state))
+				success = false;
+			else if (!sp_vi_cali_state_is_terminal(state))
+				decisive = false;
 
-		bit = BIT(min_t(u32, state, SP_VI_CALI_UNKNOWN_STATE_BIT));
-		if (!(sp_vi_r0.seen_states[i] & bit)) {
-			sp_vi_r0.seen_states[i] |= bit;
-			dev_info(dev, "VI calibration channel %u: %s\n",
-				 i, sp_vi_cali_state_name(state));
+			bit = BIT(min_t(u32, state, SP_VI_CALI_UNKNOWN_STATE_BIT));
+			if (!(sp_vi_r0.seen_states[i] & bit)) {
+				sp_vi_r0.seen_states[i] |= bit;
+				dev_info(dev, "VI calibration channel %u: %s\n",
+					 i, sp_vi_cali_state_name(state));
+			}
 		}
-	}
 
-	if (!decisive)
-		return;
+		if (!decisive)
+			return;
 
-	sp_vi_r0.armed = false;
-	sp_vi_r0.state = success ? SP_VI_CALI_SUCCESS : SP_VI_CALI_FAILED;
-	sp_vi_r0.num_ch = num_ch;
+		sp_vi_r0.armed = false;
+		sp_vi_r0.state = success ? SP_VI_CALI_SUCCESS : SP_VI_CALI_FAILED;
+		sp_vi_r0.num_ch = num_ch;
 
-	for (i = 0; i < num_ch; i++) {
-		int r0_int, r0_frac;
+		for (i = 0; i < num_ch; i++) {
+			int r0_int, r0_frac;
 
-		if (cali->cali_param[i].state == VI_CALIBRATION_STATE_FAILED) {
-			r0_int = sp_vi_q24_to_int_frac(cali->cali_param[i].r0_cali_q24,
-						       &r0_frac);
-			dev_warn(dev, "VI calibration channel %u: R0 %d.%03d ohms out of range\n",
-				 i, r0_int, r0_frac);
-			continue;
-		}
-		if (sp_vi_cali_state_is_failure(cali->cali_param[i].state))
-			continue;
+			if (cali->cali_param[i].state == VI_CALIBRATION_STATE_FAILED) {
+				r0_int = sp_vi_q24_to_int_frac(cali->cali_param[i].r0_cali_q24,
+							       &r0_frac);
+				dev_warn(dev, "VI calibration channel %u: R0 %d.%03d ohms out of range\n",
+					 i, r0_int, r0_frac);
+				continue;
+			}
+			if (sp_vi_cali_state_is_failure(cali->cali_param[i].state))
+				continue;
 
-		sp_vi_r0.r0_cali_q24[i] = cali->cali_param[i].r0_cali_q24;
+			sp_vi_r0.r0_cali_q24[i] = cali->cali_param[i].r0_cali_q24;
 
-		r0_int = sp_vi_q24_to_int_frac(sp_vi_r0.r0_cali_q24[i], &r0_frac);
-		dev_info(dev, "VI calibration channel %u: R0 %d.%03d ohms (Q24 %d)\n",
-			 i, r0_int, r0_frac, sp_vi_r0.r0_cali_q24[i]);
+			r0_int = sp_vi_q24_to_int_frac(sp_vi_r0.r0_cali_q24[i], &r0_frac);
+			dev_info(dev, "VI calibration channel %u: R0 %d.%03d ohms (Q24 %d)\n",
+				 i, r0_int, r0_frac, sp_vi_r0.r0_cali_q24[i]);
+		}
+
+		dev_info(dev, "VI calibration complete: %s\n", success ? "success" : "failed");
+		finish = true;
 	}
 
-	dev_info(dev, "VI calibration complete: %s\n", success ? "success" : "failed");
+	/*
+	 * Edge-triggered: the mode auto-returns to Normal on terminal state.
+	 * Dropped sp_vi_r0_lock first: cancel_delayed_work_sync() in
+	 * audioreach_sp_finish_calibration() waits for the watchdog, which
+	 * itself takes sp_vi_r0_lock via audioreach_sp_close_vi_run().
+	 */
+	if (finish)
+		audioreach_sp_finish_calibration();
 }
 
 static int audioreach_speaker_protection(struct q6apm_graph *graph,
 					 const struct audioreach_module *module,
-					 uint32_t operation_mode)
+					 const struct audioreach_module_config *mcfg)
 {
 	return audioreach_send_u32_param(graph, module, PARAM_ID_SP_OP_MODE,
-					 operation_mode);
+					 mcfg->sp_op_mode);
 }
 
 static int audioreach_register_events(struct q6apm_graph *graph,
@@ -1621,12 +1732,15 @@ static void audioreach_arm_vi_calibration(void)
 
 	sp_vi_r0.armed = true;
 	memset(sp_vi_r0.seen_states, 0, sizeof(sp_vi_r0.seen_states));
+	/* Clear so the per-channel state kcontrol does not report stale slots */
+	memset(sp_vi_r0.last_state, 0, sizeof(sp_vi_r0.last_state));
 }
 
 static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 					    const struct audioreach_module *module,
 					    const struct audioreach_module_config *mcfg)
 {
+	u32 mode = mcfg->sp_op_mode;
 	u32 num_channels = mcfg->num_channels;
 	struct apm_module_sp_vi_op_mode_cfg *op_cfg;
 	struct apm_module_sp_vi_channel_map_cfg *cm_cfg;
@@ -1650,11 +1764,13 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 		return -EINVAL;
 	}
 
-	audioreach_arm_vi_calibration();
+	if (mode == PARAM_ID_SP_VI_OP_MODE_CALIBRATION) {
+		audioreach_arm_vi_calibration();
 
-	rc = audioreach_register_events(graph, module);
-	if (rc)
-		return rc;
+		rc = audioreach_register_events(graph, module);
+		if (rc)
+			goto unwind_cal;
+	}
 
 	op_sz = APM_SP_VI_OP_MODE_CFG_PSIZE(num_speakers);
 	/* Channel mapping for Isense and Vsense, thus twice number of speakers. */
@@ -1664,8 +1780,10 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 	payload_size = op_sz + cm_sz + ex_sz;
 
 	pkt = audioreach_alloc_apm_cmd_pkt(payload_size, APM_CMD_SET_CFG, 0);
-	if (IS_ERR(pkt))
-		return PTR_ERR(pkt);
+	if (IS_ERR(pkt)) {
+		rc = PTR_ERR(pkt);
+		goto unwind_cal;
+	}
 
 	p = (void *)pkt + GPR_HDR_SIZE + APM_CMD_HDR_SIZE;
 
@@ -1678,7 +1796,7 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 
 	/* The DSP calls this field num_speakers for the VI module */
 	op_cfg->cfg.num_channels = num_speakers;
-	op_cfg->cfg.operation_mode = PARAM_ID_SP_VI_OP_MODE_CALIBRATION;
+	op_cfg->cfg.operation_mode = mode;
 	p += op_sz;
 
 	cm_cfg = p;
@@ -1714,6 +1832,21 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 
 	kfree(pkt);
 
+	if (rc)
+		goto unwind_cal;
+
+	return rc;
+
+unwind_cal:
+	/*
+	 * Roll Calibration back to Normal, otherwise sp_operation_mode stays
+	 * in Calibration until the 60 s watchdog fires and subsequent prepares
+	 * keep programming the DSP in Calibration mode.
+	 */
+	if (mode == PARAM_ID_SP_VI_OP_MODE_CALIBRATION) {
+		audioreach_sp_close_vi_run(graph->dev);
+		audioreach_sp_finish_calibration();
+	}
 	return rc;
 }
 
@@ -1769,18 +1902,25 @@ int audioreach_set_media_format(struct q6apm_graph *graph,
 		rc = audioreach_gapless_set_media_format(graph, module, cfg);
 		break;
 	case MODULE_ID_SPEAKER_PROTECTION:
-		rc = audioreach_speaker_protection(graph, module,
-						   PARAM_ID_SP_OP_MODE_CALIBRATION);
+		rc = audioreach_speaker_protection(graph, module, cfg);
 		if (!rc)
 			rc = audioreach_module_enable(graph, module, true);
 
 		break;
-	case MODULE_ID_SPEAKER_PROTECTION_VI:
+	case MODULE_ID_SPEAKER_PROTECTION_VI: {
+		bool vi_armed;
+
 		rc = audioreach_speaker_protection_vi(graph, module, cfg);
+		vi_armed = !rc && cfg->sp_op_mode == PARAM_ID_SP_VI_OP_MODE_CALIBRATION;
 		if (!rc)
 			rc = audioreach_module_enable(graph, module, true);
-
+		/* Roll calibration back if static_cfg or enable failed after VI armed */
+		if (rc && vi_armed) {
+			audioreach_sp_close_vi_run(graph->dev);
+			audioreach_sp_finish_calibration();
+		}
 		break;
+	}
 	case MODULE_ID_AUDIO_IF_SOURCE:
 	case MODULE_ID_AUDIO_IF_SINK:
 		rc = audioreach_audio_if_set_media_format(graph, module, cfg);
diff --git a/sound/soc/qcom/qdsp6/audioreach.h b/sound/soc/qcom/qdsp6/audioreach.h
index 062727d09612..9774c6edd421 100644
--- a/sound/soc/qcom/qdsp6/audioreach.h
+++ b/sound/soc/qcom/qdsp6/audioreach.h
@@ -1071,6 +1071,8 @@ struct audioreach_module_config {
 	u16	slot_width;
 	struct snd_codec codec;
 	u8 channel_map[PCM_MAX_NUM_CHANNEL];
+	/* Speaker protection mode sampled once per prepare, shared by SP and SP_VI */
+	u32 sp_op_mode;
 };
 
 /* Packet Allocation routines */
@@ -1113,9 +1115,12 @@ int audioreach_gain_set_vol_ctrl(struct q6apm *apm,
 int audioreach_send_u32_param(struct q6apm_graph *graph,
 			      const struct audioreach_module *module,
 			      uint32_t param_id, uint32_t param_val);
+u32 audioreach_get_sp_operation_mode(void);
+int audioreach_trigger_sp_calibration(void);
 void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch);
+void audioreach_sp_shutdown(void);
 int audioreach_compr_set_param(struct q6apm_graph *graph,
 			       const struct audioreach_module_config *mcfg);
 int audioreach_setup_push_pull(struct q6apm_graph *graph, phys_addr_t bphys,
diff --git a/sound/soc/qcom/qdsp6/q6apm.c b/sound/soc/qcom/qdsp6/q6apm.c
index c410e2f6e6a3..352ebffdbd3e 100644
--- a/sound/soc/qcom/qdsp6/q6apm.c
+++ b/sound/soc/qcom/qdsp6/q6apm.c
@@ -453,6 +453,9 @@ int q6apm_graph_media_format_pcm(struct q6apm_graph *graph, struct audioreach_mo
 	struct audioreach_module *module;
 	int ret;
 
+	/* Sample once so SP and SP_VI both program the same mode on this prepare */
+	cfg->sp_op_mode = audioreach_get_sp_operation_mode();
+
 	list_for_each_entry(sgs, &info->sg_list, node) {
 		list_for_each_entry(container, &sgs->container_list, node) {
 			list_for_each_entry(module, &container->modules_list, node) {
@@ -953,6 +956,11 @@ static void apm_remove(gpr_device_t *gdev)
 	g_apm = NULL;
 	of_platform_depopulate(&gdev->dev);
 	snd_soc_unregister_component(&gdev->dev);
+	/*
+	 * Unregister first so no kcontrol put can race in and re-schedule
+	 * the file-static sp_cal_watchdog after we cancel it here.
+	 */
+	audioreach_sp_shutdown();
 }
 
 struct audioreach_module *q6apm_find_module_by_mid(struct q6apm_graph *graph, uint32_t mid)
-- 
2.53.0

