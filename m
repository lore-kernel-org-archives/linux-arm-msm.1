Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087327;
	b=rDCN2u2vqyqkBXByUDzkcZE7pgE/ZW8JGxswDE08j03Ug+/Gl/MdcgU8EX+pdEQz5IVi
	 Hq4zboBXYjA5LjTh3WnXyWt18JpSF3ebLHRWBIEAHgTKj8CwL6OQYARaQhKj8xK6ySO+J
	 hTP8s8YxUIECkmNq6ewfJ+s6zZ0vy7Q8B4N31TucC/nmk8cbGbxWJ+byvnn6jdl7CYcba
	 H4W0mkAxdvEe61Y9T9e1UjQ1Q09cHrHfUcSHVEwmheg1EBIqrmqXe8iktaRkZF2YX0i1G
	 2DiNdSdtVCaE8VJlnlVZpzVI5eW62bQGBV8ug+2ehCVRx00IbOAla49a8RYLkAhcUdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087327;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZGq4uVI/dC6YO6BVF4P1Df+6hRh47cYgs9MB8BZQjRo=;
	b=F8ZZ4fxA1KCTxNlNra5W/dqt5wLb5qoURXe87gholGnuRxFtasXak1J8GXi/VBZl2QID
	 zAV+WrgcL+V50lq7+ngtHoTmu1ZJMKGbdWFGxHFTLM+rlZTaZD9JaQE4l2MzpPCMjvWcV
	 dljLnVchq/w8PC4+hn23FO0Tn0KTXYpaFrIq7s8DrT4WNhKsVzEAVYz5ju367Ds7fvaa2
	 6OWa0VKjYqZk5j83+lstNTA1Wbv89QSc8oya2QVwPdU4LJFP0Uzu9ocBEjXQSuId8aTE3
	 Dj1/ptuFxDKkAoeehoI/MxGFOrbhNoZZAETJPJ8Vfebfpij1AhD+zbR5ZA+Juu6ICUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KDX6U1Fq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Czv2sOyj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9859606A339
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 14:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9859606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KDX6U1Fq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Czv2sOyj
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58Vah1069406
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 14:55:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZGq4uVI/dC6YO6BVF4P1Df+6hRh47cYgs9MB8BZQjRo=; b=KDX6U1FqapcmjJm9
	8QQgMusDP4i5OnTX30+qXoSxyygekdmwQxmo7LEERwQQKssyatcxLWa7ZzafL2F9
	oyhISYZPaGSRvzvtBsjohj6QOxBmT9qM68OMmnUVaL5s/+Ynxny8JwdiOFS5lH/p
	4CKSQ3hUFqQ8Kb6gO9MKITezP/SSF2lwQPLXtlqaaz07fxJngVzZ29qHs/KzPvU+
	jSJWWUnLu0AAZWB7J6MS+ZniG1GjZul0lJbR09j15r8HWTnPE2v8EttU88T0cExU
	A/qxdWUoYGtr1YKfxD0omSI0+8Kq6ys11yQDYhG9Y52xSNot5o0K9GiTCCCtCdKv
	bww58w==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjnrwrf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 14:55:26 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so2666829a91.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 06:55:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797087325; x=1797692125; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZGq4uVI/dC6YO6BVF4P1Df+6hRh47cYgs9MB8BZQjRo=;
        b=Czv2sOyj/ofJ8aYdFBtKMrCwIvQEEyDyCfffuRkBDn9fK39q+3pGy9yopq84ecQIAc
         OVzzsOGED7X4NsatHzdq6aY8JfHIWmroM09TLZ41edVeER515ZeJymRCkTpw2ZrT0PdA
         bYJaoCw6wsV6exBiEtC956i/Wgs8JDtQJl+6wv0HfTv8wAUWahQiT9GVM3aGX8e3oSdG
         +4vzjyTqlAr3OzXXMp5w7eiqfOLi0XpHi6SlWLS5oMWuc9VCDfKYKB/FNGz2r5Aqqjsn
         H+nHi5Dry+WOszcuy1PyO2KY9x/INVH7HBNpss783sfR0MZH/bXlQzSp90CQ6EELSYqA
         nhsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797087325; x=1797692125;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZGq4uVI/dC6YO6BVF4P1Df+6hRh47cYgs9MB8BZQjRo=;
        b=QlazFWw1LIq6Ly+lpGHZogIwSETCOZKm49ZhjIERw7bU5Saf3lagoeYiY+GZ1CDlbP
         fmEwOLHcVHzff0F4ufNXVmLCaHsgfLc2BFDOO7HQxgRcfpr9HjiiLQjQ+xkNjawTij+T
         q99d+NZFt3/Qrv3GehtqZB9g/xQ23YD85lHRttz5fR6MbJUbR+YIlIgqHB3OivVCIKDd
         +VS5gxdPRGHavoKILUmFwz06g28BEXjKLROfVfmyKZRlMt6hSm9rN5em1v7kXaLDEYuV
         SMuoVpEIK9Wq5B/lwy+UW7o1/Ub8A57JcqnewQARkDfBx1YdEuCidUXq58yPmReYe+HS
         m4Ew==
X-Forwarded-Encrypted: i=1; AL+hErF3lR73UOTESwfb5MFbqg/TLRbBsq8s1y6rBxVHXWH/km/XLFyj8CGOX6a0j5F+VQz/Tx5QbWCD8Hgak+nz@vger.kernel.org
X-Gm-Message-State: AB4q+uFsFtYlGfpcz/PBzTdl1BXGMrspk4rCCShWw0o1G80YD5/LIpQ/
	OvZHFrn6N6zIhr0w24L69f7v2RH/RYlrYCVvllgYpIVH70qIa9quBcdSxZOgykspcR1VwcL+ely
	UeaRE/EMtnTMlEYKiyJmOYUZ1Uz5J5RI1+UteX/UaoqoZFyqA4Ra7mlhKfsS89ChAT3hd
X-Gm-Gg: AZFdTZdTRYGwGOXaZJBfOKGe/bxmqc+7u12cK4lAFj1amxIbgUpIG45/Khs29N579eX
	x8YNCBELSkz3zCpDq7BMio0D3JuVuccpsD7Oie7qAnnjoYadBWCmX7eg1MBN1D5gM6hvJnEmXGu
	mUffpRnkap8xrSkv7139Qv+MVIKDHVjA9yFSX59MhvsJDSsx3SL9fPn/gCUmuFQrArW9kHUsYwo
	Tm9HOmBg7f56Jq4lg0CFEtKDYxS+G4DyhyJ3WJX/aPqvDeVIBwXyv7ex3YzJuFeNgnDy16D7PAY
	k7MmTcf4Yqc35ThKVKI3oNwtnasqAbYlMb4Luw22KTdIMINmicUW8ZWvw5Ff0uGeXW6Tiuz27PE
	kL9Og8TMGmZjP7HsWY1JI3lHTKndDdZw+5lZR79aWy86rssx/1SA2Py3v0jijiUAkr3fnnrSo5q
	pSWw==
X-Received: by 2002:a17:90b:3b4b:b0:3b5:cf2c:be6 with SMTP id 98e67ed59e1d1-3b8ea0305e5mr665292a91.64.1797087325331;
        Sat, 12 Dec 2026 06:55:25 -0800 (PST)
X-Received: by 2002:a17:90b:3b4b:b0:3b5:cf2c:be6 with SMTP id 98e67ed59e1d1-3b8ea0305e5mr665279a91.64.1797087324782;
        Sat, 12 Dec 2026 06:55:24 -0800 (PST)
Received: from hyd-e160-a52-3.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8d710a0f4sm5167941a91.11.2026.12.12.06.55.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:55:24 -0800 (PST)
From: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 20:25:06 +0530
Subject: [PATCH v3 3/3] soundwire: qcom: force runtime suspend across
 system sleep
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
Message-Id: <20261212-qcom-swr-system-sleep-v3-3-b4d5d0237c39@oss.qualcomm.com>
References: <20261212-qcom-swr-system-sleep-v3-0-b4d5d0237c39@oss.qualcomm.com>
In-Reply-To: <20261212-qcom-swr-system-sleep-v3-0-b4d5d0237c39@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797087311; l=4351;
 i=gopi.kanala@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=9S6WeKV3m/pBqpoBXzr+1cPpa5szR9LVXpsjbaD8qiY=;
 b=txRUZPDVQNlePZIJvQ8JTRJmtLL2xjcPVTE1b1DOdreBGUQqZ32y6F2AVNYMRzZFYLBD4NEZD
 NFbuJOLcBaqAVg0URRYMW0S6EZmXbpxfIpyl9qzasXFcc6ioJzNBGu/
X-Developer-Key: i=gopi.kanala@oss.qualcomm.com; a=ed25519;
 pk=4bCmbkbT6dfZt13k29qAL6yx8zUQ6p+yOdkRBH8lzXQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA1OSBTYWx0ZWRfX19FFWX8yB1kB
 UOECBaAz6w/XBe6Pz81UlAyx0paOw9bO00/PwM/kRvo0aZ2AfQGEOYwaes8/TGtRrRCcmU83mGG
 19Z6TcoAtF9KEp+kzLipHRhqyLuHyRZ6d7Um6zrsUQfMssrkV2vnKPa0CPCnQWlvskwSItgW0lu
 tOU0sNefK2ep9GURbqSLS1XiTOWgqMFcpVSrD8VDbXXHnlwHQ7ZWq659YZbxJLNin6ZF0e2wZrv
 MhMbN38IGbTTKYRhlgCbx/qBQeJwpOJBumqmQJ+TOlDLzfruOf//Kaf6KHnLjdH3sDFk1HBUMfr
 x2Sjr0QkrhxDV3P7WUrSl79UeqZLHxRZ5QEmy25HeNpFTD7vxK5Irnif6oiboleV0Pf/4WWZl7x
 p2/vjP3vTRsIzRUGY4fQEAn597nCmf7zOwFE7QDEc/E1ZhqhYsF+vFwjH3B4b4+rNq/U81TSzqm
 i48OT3sw95N6ZI0HEzg==
X-Proofpoint-GUID: gGtORtzlYTLMz0NBtfJwqa-9sUpqYVe_
X-Proofpoint-ORIG-GUID: gGtORtzlYTLMz0NBtfJwqa-9sUpqYVe_
X-Authority-Analysis: v=2.4 cv=V/joQuni c=1 sm=1 tr=0 ts=6b1d605e cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=qZ3Yeo_zmW5oFMaGhMQA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA1OSBTYWx0ZWRfX4QFZOzirm6oH
 y25548dxRqEEoYr+eTYCuzjZkjeLrHc9mo4hDwJCmVCvYBVxvPqP6qPApszvfrioQe6QikH7FpC
 RuskXv2t3j1bErsuZgAB7b838BstQQA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 priorityscore=1501 spamscore=0
 bulkscore=0 suspectscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120059

The controller only implements runtime PM callbacks and relies on
runtime suspend to stop the bus clock, gate hclk and arm the wake IRQ.
That is not enough across system suspend: from the prepare phase until
the complete phase the PM core holds a runtime PM usage count on every
device, so a controller that is runtime active at that point stays
active until the system resumes. This happens when suspend is entered
within the 3 second autosuspend delay after bus activity, or when a
peripheral driver resumes its device from its own system suspend
callback, as the SDCA class function driver does to quiesce its
interrupts.

The bus clock then keeps running and hclk stays enabled for the whole
suspend. On Qualcomm platforms the LPASS clock votes behind it are held
as well, which keeps CX and DDR from collapsing in s2idle.

Add system sleep callbacks that force the controller into runtime
suspend and undo it on resume. Only do this when it is safe to run the
runtime suspend path with the peripherals still attached:

 - The bus supports clock stop. Without it, runtime resume resets the
   bus and only re-initializes the peripherals it saw detach, which
   peripherals that were never runtime suspended have not done.

 - No stream is set up on the bus. A set up stream stays prepared and
   enabled across system sleep, and nothing programs its ports again
   on resume. Forcing the suspend during playback left the speakers
   silent after resume on Glymur CRD.

A multi-master dependent has no bus of its own, as probe returns before
sdw_bus_master_add(), so these checks cannot be made for it. Its primary
keeps it runtime active through a device link and is suspended before
it, so only force the dependent into runtime suspend if its primary was
forced. System resume handles the dependent before its primary as well.

A controller that is already runtime suspended is left alone, so runtime
PM is not disabled for it any earlier than before.

If nothing on the bus was active when system suspend started,
pm_runtime_force_resume() leaves the controller runtime suspended, the
same as a controller that was runtime suspended before sleep, and
swrm_resume() unmasks its wake IRQ in the same way.

Signed-off-by: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
---
 drivers/soundwire/qcom.c | 41 ++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 40 insertions(+), 1 deletion(-)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index fdea800f3a4e..7935d16b59d6 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -251,6 +251,7 @@ struct qcom_swrm_ctrl {
 	u32 slave_status;
 	u32 wr_fifo_depth;
 	bool clock_stop_not_supported;
+	bool sleep_forced;
 	/* Per-Slave SCP_ADDRPAGE1/2 shadow; -1 = unknown. */
 	s16 page1_cache[SDW_MAX_DEVICES + 1];
 	s16 page2_cache[SDW_MAX_DEVICES + 1];
@@ -2202,9 +2203,47 @@ static int swrm_runtime_suspend(struct device *dev)
 	return 0;
 }
 
+static int swrm_suspend(struct device *dev)
+{
+	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(dev);
+	bool stream_set_up;
+	int ret;
+
+	if (pm_runtime_status_suspended(dev))
+		return 0;
+
+	if (ctrl->mm_role == QCOM_SWRM_MM_DEPENDENT) {
+		/* no bus of its own; the primary is suspended first */
+		if (!ctrl->peer_ctrl || !ctrl->peer_ctrl->sleep_forced)
+			return 0;
+	} else {
+		scoped_guard(mutex, &ctrl->bus.bus_lock)
+			stream_set_up = !list_empty(&ctrl->bus.m_rt_list);
+
+		if (ctrl->clock_stop_not_supported || stream_set_up)
+			return 0;
+	}
+
+	ret = pm_runtime_force_suspend(dev);
+	if (ret)
+		return ret;
+
+	ctrl->sleep_forced = true;
+
+	return 0;
+}
+
 static int swrm_resume(struct device *dev)
 {
 	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(dev);
+	int ret;
+
+	if (ctrl->sleep_forced) {
+		ctrl->sleep_forced = false;
+		ret = pm_runtime_force_resume(dev);
+		if (ret)
+			return ret;
+	}
 
 	if (ctrl->wake_irq > 0) {
 		synchronize_irq(ctrl->wake_irq);
@@ -2217,7 +2256,7 @@ static int swrm_resume(struct device *dev)
 }
 
 static const struct dev_pm_ops swrm_dev_pm_ops = {
-	SYSTEM_SLEEP_PM_OPS(NULL, swrm_resume)
+	SYSTEM_SLEEP_PM_OPS(swrm_suspend, swrm_resume)
 	RUNTIME_PM_OPS(swrm_runtime_suspend, swrm_runtime_resume, NULL)
 };
 

-- 
2.43.0

