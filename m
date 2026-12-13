Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148537;
	b=P7NYsQz2KoKV2vjS3NmIo2iF4lDQyWw3n+skvKcZ6k6pclv8kMdqfL+02VpOTl7G4Q3R
	 0OW7jI206/02RXFtMGQcFNGijDRc5ijn4MqCEwjaKI3SEAWqUJ/X/plqrlLMLtO+xuBeO
	 M5Ibo9j1Nw7+f1Omyd943MsqcyxuFQT0+FXujjVEkDtAkIqw/Rg3oB/vnn8zhfvuY/Lpg
	 zGAWw2fdrnJE90ykDxjA4S+O0dbO0xwOw/K1ILE/cBDoyIBv5NHSmUvWOW+mfkUonNd29
	 8flwQHAsjZIq8iHZup9jy3FEmeZruql2Ftsa3h5n43RQyuRb0gi29BHHA/ivbVlIfRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148537;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tKFs8zgWdEt6Kck7tubuNU7I+5vxvywehQ+tEy08gyk=;
	b=Xf+lGQdznHzYAv/lLyT6+gm7M7TEjtZS+9vvE5iTqgb+h3NBTeHd7khrJF/Rk+Km1Z54
	 bqG6X6RSJcF+/Yg/FJzFiKVanK6ynTS5pnNJ5cBIT5AdxfMmyWMYvyetiYlp3qrrNVSpM
	 aR8QCaXNjwgLYEPE0a+wA8O9rguZDOukLq2zVdIx+1d/eR++7X3Tkxtu14+ooBAHkian0
	 p6b/eNWiu+0Jpd2R6r3xefIUUqmIjUpPrBplkHUDquML4MTaq6KfJwTJyK3rs1nQDfGmM
	 1fukTGJxlKY5aeHrU8VIOenQwGb+I3rSiTKq/ux5HJvxCzFfN8BHCh+gFHz8AbuQdMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BtAByIa5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QqV2H+1h;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44A72606A685
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44A72606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BtAByIa5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QqV2H+1h
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIw9Xo2242848
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tKFs8zgWdEt6Kck7tubuNU7I+5vxvywehQ+tEy08gyk=; b=BtAByIa5Xb5TlLpn
	mUANUwUhOeyaEXM6HYA8Uhv7a4OCtVQIeosU5Er93R40ZX5HzfBeqQQXg86eSSpE
	lftCdHSLzhbTeTKCkAYZbNEFvLshYBIRbx9Ae1EkuWs+Jt6TlBNU2/zC+HEKQSJK
	TjJGmWAG5CIhvhz6kAssq3cqk6ttKlBj8V2EztTY5Z+TpkjJnPusD+vzdKtmZEoN
	Odf/88hzIU2tX4SDrofKEKOq4jvPjwgP52p9O1NqrTNCU02X2DZwI/gwqiMrECKm
	uyl2LrX/pxDqyqRYHBsABYTnrPBOsQjgsIFKxwx74tf6jgpQOAE/8Rbu7EzvXiq8
	O3TAaQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjq28b4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:36 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-389f9f0bdaaso2961504eec.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:55:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148536; x=1797753336; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tKFs8zgWdEt6Kck7tubuNU7I+5vxvywehQ+tEy08gyk=;
        b=QqV2H+1hB6tExz6tn82Vguly4RQWkK5JdjzB9lNTcZ9EakKdZxtkJBvcfQYpuvc7Pw
         x3156JWGtFXHmhdRuAbH/EgPutvvizmsghGsXXXlQdMAldGMqSatvydm3el314If2aAB
         5df4C/oo+otEX2bW7GWStFs9LMvUqnkV9P54D2LPBlXHdxdpvlTUCAwVihd7Twmhlyw8
         kOtYHtTTfDRqpVkLVFOWDTngSPur5KFLPP/mePAdLeyT1+qs4D55fxqEMI7oVSXdfQHl
         Rck8aJZ49lzKoPLozEHcMsC2GpsQlTCH3oVwaF6ssWKCO4PnUbZ3CUrqZtZ9klK+n9U0
         +jyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148536; x=1797753336;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tKFs8zgWdEt6Kck7tubuNU7I+5vxvywehQ+tEy08gyk=;
        b=NVmE4W7evCrYZgKacXI4NzIFVeXg4TsN0gTRdOE3d4Dz9zbzKtdmc/67gu6n4Cx7FY
         mogTyRepgfOvCdZ2tBImDL+O+E2zLPAEWbfaHFlsbJl6KlBnNuE48favAmiQy+xYWeeX
         Uj+DEcFn7FLnMv7+IIgk/lhs5AxhQR1HmNM/s//Ho3Esjty1ECa/0tCQ8kHQnG8KKyn0
         mqd7EM1DA2x+rq06Jh1oRF+RjKxsgxaNekb3j11an7ipGshNwVwMy1joN5ZxkFF+WdRR
         0fu52qsoAHDqI06Q+gVWjxTVK5fP/BEAm3w9E4cQrnWgPjA8+1w+GIFNnNEMrgQksuJW
         ef5A==
X-Forwarded-Encrypted: i=1; AL+hErGZPVjGQdf9HuzosvneMXzoI0I1d6qT4uOlSNbonsuD6D43xRJ/eGaxHlTIBXsj3AXbnUkS+DGejkbqez4N@vger.kernel.org
X-Gm-Message-State: AB4q+uEja4o1fuBy8nrLYRo8FV2kp2sQMDqlcehgNlupsZlmINdrAeAU
	5jdW/GqfyibO/RvJDoULWFIjdmXuZLFHHxBkmGgvCoHb2tqp77HHWzP4Tm8mxNOrEHj1Nrn1GZ4
	bd0I7AsOfetW7NjnqLmunxKnhXlzOaxB0fsZNGzQ/2BXqlpU9GOQS+UQmFi4X82ep1eMT
X-Gm-Gg: AZFdTZfotGpM7clfyveWKnXKWLmDE1NO9YKlmuYGwRaQ54qKOC6zOCn/oHSt2vg9Plw
	bt5gAGOalyGCAYzwHgbX+GZXDbFIO8fbcQ5sq8XQxRWkoJTAheXu1UpprGfjEJ8OMRVO2ep2OcB
	VUU9u80VONeZbOvJs5aB+NHIvKV73qp5ga3N20v97GXOr2Sj295F7AgNhUPkZviYBhDC/9AZv50
	cR7vOAA17WhQG7AXggl7Heqgssjde04GDUWamhMWnSZvGTMsTqNeEvjZpoDgqhAdkQnGFei4YYn
	eU/c+x1fz0RZUHN3yzn2aAyIDYXfWiTLKfvEvaQ2XVqVlPvx3LzA8xgAGy43xA+g05kjgUCvSed
	pOsvM9sD1hvZJuHI4eLGuPKE8YoHEaQG1IvFpIykJHqTwjbV/bakLArU1BEwDJCjOiClXkq52u6
	HbQCA=
X-Received: by 2002:a05:7300:b599:b0:36a:1709:458 with SMTP id 5a478bee46e88-389fc959849mr3364964eec.27.1797148535664;
        Sat, 12 Dec 2026 23:55:35 -0800 (PST)
X-Received: by 2002:a05:7300:b599:b0:36a:1709:458 with SMTP id 5a478bee46e88-389fc959849mr3364940eec.27.1797148535103;
        Sat, 12 Dec 2026 23:55:35 -0800 (PST)
Received: from hyd-e160-a52-3.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d7677sm28588755eec.18.2026.12.12.23.55.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:34 -0800 (PST)
From: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 13:25:11 +0530
Subject: [PATCH v4 4/4] soundwire: qcom: force runtime suspend across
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
Message-Id: <20261213-qcom-swr-system-sleep-v4-4-1f94cd0d842d@oss.qualcomm.com>
References: <20261213-qcom-swr-system-sleep-v4-0-1f94cd0d842d@oss.qualcomm.com>
In-Reply-To: <20261213-qcom-swr-system-sleep-v4-0-1f94cd0d842d@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797148517; l=5723;
 i=gopi.kanala@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=MDgIE8h8OOO/Kptd3CWuridqXZ3ULPfBou91IWoMBWw=;
 b=wBp0k7G4RCN5d0NlpPnDM/qDJViLrMq2tivwgmWPfDXYCt83PF5v4+7TKCW2Dqz/+Ad8isXCS
 Jbb9hcWpy1uBbYm0Yj16hdwM6kghGDueMuMAg4w5S/QEsLJmGBJPnn1
X-Developer-Key: i=gopi.kanala@oss.qualcomm.com; a=ed25519;
 pk=4bCmbkbT6dfZt13k29qAL6yx8zUQ6p+yOdkRBH8lzXQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX+Ia2OEy5ZDvz
 WBGsUliTCgUx/kxwOdLf+zIv0qEWDU3GtWAUsUQSQiz/7f4AgvW8hJ4H/c0MiPMmI5qbuIcPva3
 qZWQb+tXydSJX2L+9m/sbmfg3YLDPdxRZWOeoMnVRaJQP9azNXQiCnG3Mw5HCCpsnU/WD2guQfW
 V9dk8JmMjcBDF/jt+o3L74cyTxM0n9ivBiZqvN87fjEivFZOA+EDgYwyevQ34+WJOAu4timOkMe
 Vx+jl7VVAysLAgxlzYH+7V2kXtzdv9IYIaOSCLwHsHKDFizGHs32y0jVWI0iNk7OZOcyoebwlfh
 /5X0aImbfpTxOYJO6YyHp0RNpS6F6sajxzzIQH0CG7/CqTnV0TDpaqqOFO7jMw8G0UtoGAKtMUn
 7WIN81oD9qLqLlHjI/5DsQNzHkvdJfXTn5krSHBxQsNkdDAUwF0D9BWJjTQlA0foQkGGZHaeItI
 pkG9ZQsADd5uOkPK19A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX4DrcrX97aTpt
 RklHuJh1hCWCE4rB/Mb/qlnygtSfKoFpFBdz/6y9os4okcrPH37+BsoHSsHPfyaTkgGza6UD5Qt
 ft9JXR5b2bJ+F7HY6+pnRJck61VBD/k=
X-Authority-Analysis: v=2.4 cv=MMz1C8Zl c=1 sm=1 tr=0 ts=6b1e4f78 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=fZDzszzotjctcj5NwxsA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: 8OeOfEa8nksLqT_yob886MMHZ646I6mo
X-Proofpoint-GUID: 8OeOfEa8nksLqT_yob886MMHZ646I6mo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 suspectscore=0 spamscore=0 malwarescore=0 adultscore=0 impostorscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612130031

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

pm_runtime_force_resume() calls the runtime resume callback directly,
without resuming the suppliers through their device links. If the
dependent failed to resume, its hclk is still off when the primary
resumes, so do not program the dependent's MM_SYNC registers then.

Also force a controller that is already runtime suspended, which only
disables its runtime PM. Otherwise a wake before suspend_late could
resume it and leave it runtime active across sleep, and the dependent
of a runtime suspended primary would not be forced. A wake after that
only masks the wake IRQ, which swrm_resume() unmasks.

If nothing on the bus was active when system suspend started,
pm_runtime_force_resume() leaves the controller runtime suspended, the
same as a controller that was runtime suspended before sleep, and
swrm_resume() unmasks its wake IRQ in the same way.

Signed-off-by: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
---
 drivers/soundwire/qcom.c | 53 ++++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 49 insertions(+), 4 deletions(-)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index 7ca2613a65f6..5b2f4295fe2f 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -253,6 +253,7 @@ struct qcom_swrm_ctrl {
 	u32 slave_status;
 	u32 wr_fifo_depth;
 	bool clock_stop_not_supported;
+	bool sleep_forced;
 	/* Per-Slave SCP_ADDRPAGE1/2 shadow; -1 = unknown. */
 	s16 page1_cache[SDW_MAX_DEVICES + 1];
 	s16 page2_cache[SDW_MAX_DEVICES + 1];
@@ -2132,9 +2133,17 @@ static int swrm_runtime_resume(struct device *dev)
 		reset_control_reset(ctrl->audio_cgcr);
 
 		qcom_swrm_program_mm_sync(ctrl);
-		/* dependent was resumed first via the device link */
-		if (ctrl->mm_role == QCOM_SWRM_MM_PRIMARY && ctrl->peer_ctrl)
-			qcom_swrm_program_mm_sync(ctrl->peer_ctrl);
+		/*
+		 * The dependent is resumed first, through the device link or
+		 * by system resume. Its hclk is still off if that failed.
+		 */
+		if (ctrl->mm_role == QCOM_SWRM_MM_PRIMARY && ctrl->peer_ctrl) {
+			if (pm_runtime_status_suspended(ctrl->peer_ctrl->dev))
+				dev_err(ctrl->dev,
+					"multi-master peer not resumed, MM_SYNC skipped\n");
+			else
+				qcom_swrm_program_mm_sync(ctrl->peer_ctrl);
+		}
 
 		if (ctrl->version == SWRM_VERSION_1_7_0) {
 			ctrl->reg_write(ctrl, SWRM_LINK_MANAGER_EE, ctrl->ee);
@@ -2219,9 +2228,45 @@ static int swrm_runtime_suspend(struct device *dev)
 	return 0;
 }
 
+static int swrm_suspend(struct device *dev)
+{
+	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(dev);
+	bool stream_set_up;
+	int ret;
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
+	/* even if runtime suspended, to disable runtime PM from here on */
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
@@ -2236,7 +2281,7 @@ static int swrm_resume(struct device *dev)
 }
 
 static const struct dev_pm_ops swrm_dev_pm_ops = {
-	SYSTEM_SLEEP_PM_OPS(NULL, swrm_resume)
+	SYSTEM_SLEEP_PM_OPS(swrm_suspend, swrm_resume)
 	RUNTIME_PM_OPS(swrm_runtime_suspend, swrm_runtime_resume, NULL)
 };
 

-- 
2.43.0

