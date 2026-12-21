Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816232;
	b=1dQjG5c6XN7iOK5VmtbRRN++HTzZK7Moi4P9rydwXAhn+9wMe299pGT2tAiUPWzLtMv/
	 nMJPVfsBNWVJVFRZGtxGe9bRPXlXDxlCF/8GbIoutgushGuEEWOAMpAERSzNF1++gsqPC
	 YkWHG06pVt71QEmeeu+qyapTt/QTL0FbG6u6biRBb8IcVsVLpM80T4+uivNiNqrqMgb/v
	 ialuWkiOdZrDAcFtGhZAtsrCaEseTHa53pKXyp82NmRUCRkrvgWgNhvGPtLBskgFacDpo
	 h9DRL8LM7uyNRD7LiCYUCqGn8DcG8N/x/IJ6QoLuqem/c+zywHiNERdtf3R9khkXvzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=M3mTcg0cZOfAx8OmW7OfQn3iY8QY/iEzE3vVNliK2yU=;
	b=2C61V5J30mcKxt03OSWSvVI6NVLLopEqnZEHohQi2qcei6fgfNTyaGGzGI6D51ULzBD5
	 NLB5gPMcCwjOPw6Xq29fd3a7QK7bfq845ApvSISchweeJnFF8Uao9gYNUpZK0jymlmg4K
	 T2TA6pyE2OjcXnXNKaO9omTpOv87aJJ/SD8ANtzrEEi8ExyVZ8vEMW1Wojhz5AMnGFRMB
	 Fjdt4plq5S0mSCB2E7fRKgyBiozdhVLgfuNY9vEMPbq34+u/EKtMyDj1RshvRtThK+i+c
	 PzugC3Atgtwmh/F1bXqv6zLrbIc8NTQyvty47nvbxy8fA9C554vlkHf5icre6Or9P/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r48XAuDN;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 963D3606A68B
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 01:23:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 963D3606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r48XAuDN
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-56078cd1033so8880831cf.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 17:23:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797816231; x=1798421031; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M3mTcg0cZOfAx8OmW7OfQn3iY8QY/iEzE3vVNliK2yU=;
        b=r48XAuDNfjZuzXX50IJ81g2rR7dJNLYC3UjlnDaPO8RWfQ415DwItc0zj8XklZug1K
         UYYZoKUHqzypWIlcD1h+cLcA3uRcshb3WvsHNp4B9Xp4qYTzoOOwhzgdY73roQAcHeFn
         dBXlJRaeUCV9njDfVCaFQ7QX4Diaw02bgSWcScp7drl4CN82OMWSBPQbL0qEcYq64L1y
         1F8oOwaZnYLYc3HmHFK9LMr6l7njkY0iyPiKXSyWRBbaJQa2EuYrpSviUb29Y0iXkG3W
         +u4Ovi1MuJlBHV/dd4+meXTqBV1ePEg9U85oh85GJvX3sDdc4N8kAKtJvO2U/6kfzvMq
         +DRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797816231; x=1798421031;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M3mTcg0cZOfAx8OmW7OfQn3iY8QY/iEzE3vVNliK2yU=;
        b=zc54bsipLyYX7pg6VDKEsfr1PMrVXsN73Jl/RYeV6z9QVSrNw3n1gizj6UhbwlKL+K
         wiJOU3WW3WSKfDnCXRKGi1Vhlf3VJQlLiecHMjkun2IeStQ7X/N7gGrJnEOCMsMezSmF
         EiDc+5OiV05CA9r84jtlbxPL6E04dlt12Cgx/lVn9TfA2W48Q6tsgi5i3649jb3DYoTr
         3G2Hajc/bTMLIBWnKtY602MOREtlPkVpQF3UjHsfk+26Y5cgzkX+pVktqCCBrB0xCBWw
         UYDRdrhSukAmULFof9w/B1tVGwoY+hvBXpb11SDc3xf1WJDl2XNp3hiLO3OHKcnGWiLN
         LM6Q==
X-Gm-Message-State: AB4q+uF/idnEJ7XtJcHYMPA8x/1kgir9eNzHkK49NjSW+Th/wEARHgXu
	HLFNDdOiTN84IzDKXPcFwKacrIoWgC4QuhNW9BRhudnXQScWUGLPRafU
X-Gm-Gg: AZFdTZck/0wgtjv6IdDdgPjl9sNzKI0YObnd16z6LeEuQJke2yx0STYW+vv0avYPAE9
	9lZg/6GDCOEP4lZ2OYDzzA6Vj/FqOURyQcjHO3JHR24XuwSNaQTUEgL2UbKwwjfOw4qJw1zX5lI
	/UFCMmh69wmzver6t0XJOBRqoOeLKMbBMpwlRYOPw8WI0SdKG1yGhzv9u2FG3lkXhN8v+Bp+WzT
	sGIapNWywaGCITyZ+EwF8YhoY8uACiRaYDdrkEHvf2H9FJCJq3wcVtQuykgDtBfn6JqDAtZNdHS
	YRcaqwXC+g4I2SyvP0pdSyBEzt6MvufzLuneQeh05YVP6SmKcYODvhvcZX8Ogw3FDsAKNMNwysO
	XEgKTvzarU4b2KrRPpqeBfBOYl8VBBhn3lwSZPKX+gtlBiSeTt3u0AL4b9boCJ3g2Qs9+lOythE
	7lk0zWG6shCJfOQFusZCty1IWW8dtc74k+lmbPY+J2JjIPKrj8qOaeuwY63DDStxrstKldJHmCO
	voa/lnTmVav3VQIpCDr9dEoo8KYa639hFsvQA66i+4O2qfyEFre0oeGKq88yAUqBnmju0ZdvsQB
	E+4yyckA/g6JfZZgYJsVvlcBN9TvyOuBilmBMUCsDd2om1USWBXjLSuegRld3PGZ48z2bTsj2x8
	6iRkPibZADYW5y8qOd3pnQXJkPWtnh5s1F+781TkE7vSHOin9pkQ=
X-Received: by 2002:a05:622a:13cd:b0:560:7442:4c8d with SMTP id d75a77b69052e-56074424e42mr72088251cf.7.1797816231644;
        Sun, 20 Dec 2026 17:23:51 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc5b2bsm42546856d6.3.2026.12.20.17.23.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:23:51 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org,
	linux-sound@vger.kernel.org,
	Yifei Gao <gyf161023@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 4/5] slimbus: qcom-ngd-ctrl: Serialize SSR/PDR down with runtime PM
Date: Mon, 21 Dec 2026 01:23:36 +0000
Message-ID: <20261221012340.24138-5-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221012340.24138-1-gyf161023@gmail.com>
References: <20261221012340.24138-1-gyf161023@gmail.com>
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

On an SSR/PDR "down" notification, pm_runtime_get_noresume() does not
wait for a runtime suspend or resume that is already running, and
ngd_up_work calls qcom_slim_ngd_runtime_resume() directly. Only
qcom_slim_ngd_down() takes ssr_lock; the DOWN state update and
qcom_slim_ngd_exit_dma() are done outside it. A concurrent callback
can then use the freed QMI handle, release the DMA channels a second
time, or overwrite DOWN, so the next "down" notification repeats the
teardown.

Wait for running runtime PM callbacks with pm_runtime_barrier(), and do
the state check, the state update and the whole teardown under
ssr_lock.

Found by static analysis.

Fixes: a899d324863a ("slimbus: qcom-ngd-ctrl: add Sub System Restart support")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yifei Gao <gyf161023@gmail.com>
---
Based on linux-next.
Compile-tested only.

 drivers/slimbus/qcom-ngd-ctrl.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/slimbus/qcom-ngd-ctrl.c b/drivers/slimbus/qcom-ngd-ctrl.c
index e34db60d4..317473c1a 100644
--- a/drivers/slimbus/qcom-ngd-ctrl.c
+++ b/drivers/slimbus/qcom-ngd-ctrl.c
@@ -1528,9 +1528,18 @@ MODULE_DEVICE_TABLE(of, qcom_slim_ngd_dt_match);
 static void qcom_slim_ngd_down(struct qcom_slim_ngd_ctrl *ctrl)
 {
 	mutex_lock(&ctrl->ssr_lock);
+	if (ctrl->state == QCOM_SLIM_NGD_CTRL_DOWN)
+		goto out;
+
+	pm_runtime_get_noresume(ctrl->ctrl.dev);
+	/* Wait for runtime PM callbacks running through the PM core */
+	pm_runtime_barrier(ctrl->ctrl.dev);
+	ctrl->state = QCOM_SLIM_NGD_CTRL_DOWN;
 	device_for_each_child(ctrl->ctrl.dev, NULL,
 			      qcom_slim_ngd_update_device_status);
 	qcom_slim_ngd_enable(ctrl, false);
+	qcom_slim_ngd_exit_dma(ctrl);
+out:
 	mutex_unlock(&ctrl->ssr_lock);
 }
 
@@ -1558,12 +1567,7 @@ static int qcom_slim_ngd_ssr_pdr_notify(struct qcom_slim_ngd_ctrl *ctrl,
 	switch (action) {
 	case QCOM_SSR_BEFORE_SHUTDOWN:
 	case SERVREG_SERVICE_STATE_DOWN:
-		if (ctrl->state != QCOM_SLIM_NGD_CTRL_DOWN) {
-			pm_runtime_get_noresume(ctrl->ctrl.dev);
-			ctrl->state = QCOM_SLIM_NGD_CTRL_DOWN;
-			qcom_slim_ngd_down(ctrl);
-			qcom_slim_ngd_exit_dma(ctrl);
-		}
+		qcom_slim_ngd_down(ctrl);
 		break;
 	case QCOM_SSR_AFTER_POWERUP:
 	case SERVREG_SERVICE_STATE_UP:
-- 
2.34.1

