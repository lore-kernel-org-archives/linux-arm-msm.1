Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254266;
	b=3Ir3V7XsfX0J2Nk7kLudrkqTVN2daoGauTmGKvPWRIVTm3WuV1UMcwyAQzFFFiYdwj0W
	 AFh9y4IQxOEK1Tlo2/49SdWBgkhu8ZqAIHe2uuMERHsRmvSH87jugM8uZ+MQStEYwmRVd
	 OzK9eKySlEaVcRmqp5/oavB3kNR1qQ7zPay9Bsa6fpxtdzUmhZ7iDZ5u9Jj6C2MvcBWGA
	 LJAMuidy+GUie/KEANOOwLnrhcynQ8JcJpLbcjLIzF+Vs+TEos7CKjLWvAw6vCPoZ2ARn
	 FL3ucKy86gaBKvFSV8ESWmmcLreTsP/OmJMgLFuhNTnldRuDlxujei733HKb0NgGjMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254266;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4gGvilcgOUArJT6IO18dY6o+HwUCJuLlRCoed/kULBs=;
	b=SzQRZiEcs7d7EfoLHARJ84y0ciDS5+yPxQn8ULe/yUagxxN2JneGFBdX9mq3r/sl34xs
	 F3nFMQG2wFuULFw2XnTolDkQpTj9xDQTroMebM7EB7Ew/6UPuN5+bbFS6ryew9Glsplw4
	 Q/VCTjsV1a+alGVvLTMdVozVXNYwEZRz2h0qnh+fJVkDtipiqr0nwQF7lAXeKlmxhF4UQ
	 dcWbX90CNSO9jg194uD/WEVfmoLGWFPnJzEods4ehR9tI7ROWyyJE0sb8hAKNxb6DwSFf
	 J0JlqL2kIGB74/sTG+31Hfx9Hwz/J5iTx8fL8XU5pd+a849FiWcQy1zTCQj+LAAjAMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HWTjnfQ+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ri0RWyuA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B103606A68D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B103606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HWTjnfQ+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ri0RWyuA
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHTOT633841
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:17:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=4gGvilcgOUA
	rJT6IO18dY6o+HwUCJuLlRCoed/kULBs=; b=HWTjnfQ+iPsVxMmm5uLqF/VZkm2
	N+MHrzULiejhgZyAlYasKXC2VOPviQenDxjgFkelL9KhDxctgaOj7mvb5wIRQAta
	bP8yzn0ObM9AvGBKSJurV+torCvDbL1g8eeNFldRh+Ud5olInealSuqXO16BsC6L
	74snMPqXiE+/YZ5bS7QGejyrixjAlvpCgrpi4bTeb0jmcGYQNGdu+o7kUK/SVkgN
	61Dh3We38vpvHT+HXaa1lnRiVrcBJhw776tQ04+V+vQmFCNUQDrE/0IA8mYkZ1/D
	DcBuvAg9CR/0yIS0/Dr7pi8HBU6uEW4XZKTcF7dRebXVZXo5Bk5n6CpLG4Q==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsjb58-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:17:44 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-383ec96a7deso6202602eec.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 05:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797254263; x=1797859063; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4gGvilcgOUArJT6IO18dY6o+HwUCJuLlRCoed/kULBs=;
        b=Ri0RWyuAMPOr7917bVcQlzb+jmNsJU7rpE9mdLAr1DErf1FU8ZF7X/GQZw86jhPUVD
         qPR8ucLYp7tvPcRY4TRHcG9nGUFElA+zpqR1zPbVjuTwRo9nAy6GD2YvgHebot4Iw084
         shpqEj6ZMwx/Sh64ll4XVwmsXCGZOjQNgMWBZJUwSTP4vXFb6fN4jaF2m/OR1fDlopjQ
         IrEwfRGs/HQMr0JQuvI+NfsQXyEJfxPFfn2kuLQxS2PLrnOK4UrhdCSRBkqjZm6Hbt5T
         8OuHVsv++65gesVcJRTRIX71gqXs8Q4dnm+24YQfvIC71PODpKycjYcQP4tMjofQxDay
         1nIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797254263; x=1797859063;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4gGvilcgOUArJT6IO18dY6o+HwUCJuLlRCoed/kULBs=;
        b=CJBHfljWkOH5zvVIqIEDp2lml1oybDbFt6Rd0KJfSeHANJv/Pa0Tujh5zvhlzuKfZG
         e+eafu9O00eAW3auHFsSHo/mDDyT9l82guOgWRv6ZZI+c8DpbkKPum+/Q3gRt1rnnEum
         Qa11gn+C0mMqSEu5ewUwz6XaarYpQNanwDONjC9a8qE6S+YlRXx1FFSi7ArApcOt9Fgp
         ZWp8aRnl6FQ/jBtQT9AjIhybdiLXU3O97jB+i+oWTeS6OR3KdCTu8SChDZ2V1tjs4nDB
         2q3A0y9vjhjvkdU/+z6PfFl3Uvrp3B0aUKsUJUtlXQqroC+hT4RSXfQsmpBYRd28kBnT
         BgzQ==
X-Forwarded-Encrypted: i=1; AL+hErGpCOD1d3bW+ZvdqGEanbMu44vzIV8yMIVIMBLCaE3IoN+NOwwb9xgonNq96ZWLoBx7LfwPQX9mUJEyIRZ0@vger.kernel.org
X-Gm-Message-State: AB4q+uHpmz/tQ3+6WKljKgyoW0A3FKeHWBXd/U8TIbjo3/AtpnQVSsld
	UROFDexMYS5epctGSWfocDyiQQI651TlqHvZlj4w8hUwunGX5fSapISSmaw7TrVF13/d5rdvnum
	86YUCf7dVB2z7XjzGU5eINNl8/uixp8rKBnrT36p4gSrtXc4O/q7E/3Qm7kdWa8Oi2H0f
X-Gm-Gg: AZFdTZfnw8j23XWTEnStn9ltOcApwxiOeNJTpRZKmKdo74RPI8WG3C0fAMWzn9CNHFa
	UTR4E3qhXGbGMAuIAe9IU1vEnbZgpEZo/14L1FsTnZNxVJhj4h3BbWD6LPyrVBHI0ol+7sfJM2u
	03A5A6M8e1QFm1DYyWT75tdT7roFdMLgR1XMPWORjHlr7P2f9mxMP9FYDNLRbC+/owtElN1bxnd
	5ZwuThjs//QzYkV6PpR14VKbdB8fyRR2OhW+hK0vactUVNMp3hd6KczmM1W/NR710Eq2Yngv7Fr
	YJYKMTC4gXPDOUIOtzH+ZH5JR6cNCGhSx+CsXJr7o5rKtGte3FLPt3YRIrsj9ltMcHdlR0mgFeq
	sGzb2Lai8Xs4MdMfWoqzJjYBkgu/cMgGQvtvSECwiuumajk2iUdI2FwTjTwkiWOiWxE7EowPkiJ
	7q9x17XYFb6vFHtGNq/V/szsiUDj/5dqYhmywb4TEyFiG3
X-Received: by 2002:a05:7300:72ce:b0:389:c077:ce9 with SMTP id 5a478bee46e88-389f6315cebmr8151599eec.10.1797254263224;
        Mon, 14 Dec 2026 05:17:43 -0800 (PST)
X-Received: by 2002:a05:7300:72ce:b0:389:c077:ce9 with SMTP id 5a478bee46e88-389f6315cebmr8151565eec.10.1797254262631;
        Mon, 14 Dec 2026 05:17:42 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7aesm42541164eec.6.2026.12.14.05.17.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:17:42 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>, Vinod Koul <vkoul@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>, Linus Walleij <linusw@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH 2/2] soundwire: qcom: Reinitialize the controller after it lost its state
Date: Mon, 14 Dec 2026 21:17:21 +0800
Message-ID: <20261214131721.52837-3-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214131721.52837-1-shengchao.guo@oss.qualcomm.com>
References: <20261214131721.52837-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfXy7YuNcbjTW0w
 aw+Y6KCKbZl1mFdxQycOHg678JUsm7QOUKkmykitDKzKYE7ZLBwj73059J8DDkxEPe5/SENICvC
 CyfM0BRdMcJETT5AxjrMovxX8HO0wdg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfX6XCu/HdXtJ59
 YGh2/VtQxY6VD4scXnq2IRIzlha6cYaBIG4LO27gIiJ7d27rO2s0VWJDNrjncgyBadMxDVJJw+D
 /Fd2APp8Ljm8ByCFU7INzEUfd85zxU6F+Q6TDTJJO2F7A+D+TuL1XsYtoXOGervQ6QLJGDOlB6p
 8Kptpjt270VcNQxr3yqAE91ppAieMzU52MAJWNYJxJxoqwx5lCXipAv3cuk+M65eAVEyIn1xnJV
 soh4mZUg/sfd2x+KqxJwND2hPA4EUKi5xTAdCChzXdez9GzvsIBqI0v4iQP8c7wbUIhPCafzJ9w
 a8jmRXxH/mxA25yYqQq4Q3cJWsWHQuguUdifGCoEv8cPwCv+JzQhC4HXNvCgEIM5LXKfQF+AWwb
 mhdpvuk6/9O9+LmqdgspGWhL+1XMjJ4LAmCoRBbyljY1ImicpxfAKY522esJ/TsXEWdS4rLZ1V4
 RlQhDlm/AFQkAi+m44g==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b1fec78 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=vw-1LKpL4JjMmcbvTJcA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: DtbYN3W99XT4FPiHzVTkbss6UW9WrXP-
X-Proofpoint-GUID: DtbYN3W99XT4FPiHzVTkbss6UW9WrXP-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140052

The SoundWire controller loses its register contents when the LPASS is
power collapsed while the controller is runtime suspended, which happens
when the ADSP restarts while audio is idle. If its peripherals support
clock stop, the controller only restarts the clock and exits clock stop
on resume, which can't bring up a controller that was reset. The link
never comes up and playback fails with -ENODATA:

  qcom-soundwire 6b10000.soundwire: swrm_wait_for_frame_gen_enabled: link status not disconnected
  qcom-soundwire 6b10000.soundwire: link failed to connect
  qcom-soundwire 6b10000.soundwire: swrm_wait_for_wr_fifo_avail err write overflow
  wsa884x-codec sdw:1:0:0217:0204:00:0: ASoC error (-61): at snd_soc_pcm_component_pm_runtime_get() on sdw:1:0:0217:0204:00:0

On resume, check the enable bit that qcom_swrm_init() sets in
SWRM_COMP_CFG. If it is clear, mark the peripherals unattached, since
they lost sync with the bus, and reset, initialize and enumerate the
controller as is done for controllers whose peripherals don't support
clock stop. Once the peripherals attach again, the core initializes
them and their drivers sync their register caches.

Pulse the audio CGCR reset before the check, as the clock stop exit path
already did, so that the controller registers can be read.

A restart of the ADSP while the controller is runtime active is not
handled.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/soundwire/qcom.c | 34 +++++++++++++++++++++++++++++++---
 1 file changed, 31 insertions(+), 3 deletions(-)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index ad28a0fa345d..cac40d1d5627 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -2076,9 +2076,26 @@ static void qcom_swrm_remove(struct platform_device *pdev)
 	clk_disable_unprepare(ctrl->hclk);
 }
 
+/*
+ * The controller can be power collapsed while it is runtime suspended, e.g.
+ * when the ADSP restarts and drops its LPASS votes. Everything programmed by
+ * qcom_swrm_init() is then back at reset values, which a clock stop exit
+ * can't recover from. qcom_swrm_init() always sets the enable bit.
+ */
+static bool qcom_swrm_lost_context(struct qcom_swrm_ctrl *ctrl)
+{
+	u32 val;
+
+	if (ctrl->reg_read(ctrl, SWRM_COMP_CFG_ADDR, &val))
+		return false;
+
+	return !(val & SWRM_COMP_CFG_ENABLE_MSK);
+}
+
 static int __maybe_unused swrm_runtime_resume(struct device *dev)
 {
 	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(dev);
+	bool reinit;
 	int ret;
 
 	/* no bus of its own; the primary restarts the link */
@@ -2093,7 +2110,20 @@ static int __maybe_unused swrm_runtime_resume(struct device *dev)
 	clk_prepare_enable(ctrl->hclk);
 	enable_irq(ctrl->irq);
 
-	if (ctrl->clock_stop_not_supported) {
+	reinit = ctrl->clock_stop_not_supported;
+	if (!reinit) {
+		reset_control_reset(ctrl->audio_cgcr);
+
+		if (qcom_swrm_lost_context(ctrl)) {
+			dev_info(ctrl->dev, "lost context while suspended, reinitializing\n");
+			/* The peripherals lost sync with the reset bus as well */
+			sdw_clear_slave_status(&ctrl->bus,
+					       SDW_UNATTACH_REQUEST_MASTER_RESET);
+			reinit = true;
+		}
+	}
+
+	if (reinit) {
 		reinit_completion(&ctrl->enumeration);
 		ctrl->reg_write(ctrl, SWRM_COMP_SW_RESET, 0x01);
 		usleep_range(100, 105);
@@ -2110,8 +2140,6 @@ static int __maybe_unused swrm_runtime_resume(struct device *dev)
 		qcom_swrm_get_device_status(ctrl);
 		sdw_handle_slave_status(&ctrl->bus, ctrl->status);
 	} else {
-		reset_control_reset(ctrl->audio_cgcr);
-
 		qcom_swrm_program_mm_sync(ctrl);
 		/* dependent was resumed first via the device link */
 		if (ctrl->mm_role == QCOM_SWRM_MM_PRIMARY && ctrl->peer_ctrl)
-- 
2.47.3

