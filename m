Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005876;
	b=D+5BWBLyM0rJRd381RNqKaDP1KqloqoKcEuFaPVnChhfFuvSD247WTlQudpORR+REo4T
	 HsK+Ale+1+KJ07XFEAYwbiQQ/SIqoXqHkCOZy75gfJRnz+joQwTcTdt37LDfdKigEWMdP
	 09SZwaIPaFOZcRl8C+sJbe50b5QWzD7WHBPAaNVZk0wlDZSg9iXUKF20wVVyd/CvQvFvb
	 wdjKK+WLMto5vYiQp7yZJU8SxghUTmGwpIuI5JEuFORFcGQUeAIj5vp8j5XA+TEerDvJa
	 9/Wx6vy4XaEl1XeudIrvJ2Tvrr81Dz5AT1TmyYrK0W7w7c9QK8RBv+ofvLfv+dMe9kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vjDAh0MDBzgrC5Mx/ubftTT2DfOpPeufE8+QHWDyV+A=;
	b=dozROsa13qe8oSAUXsX7v7WIVhCgkZkhi3WrvdfmfVy928V+rIzvn5UpP2FhRtla8cZZ
	 sr4qRNZ2o6x/FMOcUtk2J2ZcU+j6xf3WpMY+cAvQLq/4NvfKaW8WOwCINQQs+gVLC5Qx4
	 BOsKQYdXVeQwh4ZCkTuUpvftSqmTAOU6UXFtiVJBjxtNJXWkxDWVAxGOTZfmi8tFg2duk
	 +CT8mlwpn2d11FhjAGdSfeY60DFjPychOuNVFM5hZGP1l23TmTYk07MtWhsGcBQ8AeSFO
	 EAN+NSeMOb8OXzIjAcT6JL2gxGEXa9jJ8vV3KxtzF5dIpZC4j2S7uJ3H3MCf4YWovIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iLfHUJV0;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7D6E606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 16:17:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7D6E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iLfHUJV0
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-49d05d51553so8112285e9.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 08:17:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005874; x=1797610674; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vjDAh0MDBzgrC5Mx/ubftTT2DfOpPeufE8+QHWDyV+A=;
        b=iLfHUJV0hJ3MAEy2y7hCChjek29BoXgmwuloshEn8TcydvvETZeXflid12nFXLyZU3
         uAc44/QLZ8WwbuK7+/+2IgFoe5z43mEkr48RXJNgr1JQcmv5m7q/Q6vQfsxOEBE74DNO
         7CHEvfe6P+I4riLosCi14uiIMYzo+bMVYPEWqXRT0k9tkyXlXjd+toVL+7qbhHHYHJbW
         H43DWEwAsVaU2uvjcW2ogDOl7u2kCXeK0Kei7h/hpkRw8EL2WkfZS9mxj2by4fPjVfnl
         OTp37DZ0iUDkdGUFUmu3eAjNVH39moDXEIX6Cgin5vQsGppZgnOIdFnDP0usKwuhK0Hy
         1fEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005874; x=1797610674;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vjDAh0MDBzgrC5Mx/ubftTT2DfOpPeufE8+QHWDyV+A=;
        b=vNpYE6QKmRcLP1l4y9z49l3c5KLC/0xxuKMihItT1/z42foh0TpqlojqF11PAp5iMg
         PkCeWJlm7/2c9xE/rPrqbJKB7nF70juTrBQm5kbii40MZhlPusYxWOM8d+/bomHllb8Q
         QwqK9+SyO1CKqnIuInLqllr0YjYBfHBpWr3u8zBu0pHtvNBfpV2VfQ6yyQuQuOvnvQ61
         hu7ehJlasaOu2fv3o56+jGMEUVfbgLimvxlIILY2raK+T59kdewF7jAVsdewtrGwIRm6
         nKbyFuu9uOaxgFAzjfXe2xzwq53rxWsm1pWAq94qrX/dWgh1vYqdI1siGOf81ovlqwrQ
         zNIA==
X-Forwarded-Encrypted: i=1; AL+hErE4GakWUU8mpFW5y7CXpTJLGLlqmyC7OreuxffMBrQeLAcXD317t66Negz7ynMlflLvandM3G38VNP9MAxF@vger.kernel.org
X-Gm-Message-State: APuU4Z/AQ16bZkMqe6fJr4BWDK33oKnptlgREgLQph+C3z3U0LTtEG/I
	yyG1d4Byqb1EoGjZycqnm1Z0uzIjuqRsmgWlo/xDlACa2NKGNhFrrIuh
X-Gm-Gg: AZFdTZeSX/yVPBu8ieS5NnKp2sAn30y/Q2hUx2P+f2zpaRQn07UyVigtPyBkPb5ZHVU
	M1VaiAdHdnPMPf93RgUcWY4KtUDpI2XW5syf6ylZB2qhMXNVrJMBbBHDGIWYHr277fardBbpNKK
	aHAYC6BU5pSBPAhODgACeCTua+YQsnvCpL6aCWS9anD/WP9Jta2meDBzrQfCAK6/h+n1u3syHUx
	y2KrNwFnVz8/E2v6STC5gMgZ8g6b219ao98vs8m3G+1G994A+CAezCulG+JHEVJ9fXkELunlvTi
	75bl3XIRsz4zkyeCzv7YDAPWr4Abm7TCujbwB+fIRu5AdbZ35tHI31tpxpE+DacnilKYeZd7e7l
	Bjx9jBy3M5Ppf/eIpZjcn5wpkTX3DtL1rhCZP3q9+lnIHSJLC8OuacyiQsIz2xQBPQQdVeXf/nJ
	VcjSnpcSFKT/INMeLXF4Qp/Mk/uYTObm4To8qDyqi4aXTolZqcd433tupC+tSLcV/MRStLd0Z4m
	mBHv8bwlw8g60KaMui7oYVsQHRx+lCpQswlh1xTRK/TM2VR1ptGAJKRglesDQc0V+Tkrzpnhjqx
	EplKt3Uap7gyjH/Py6903Mdb43AVN8HqPFwhMvx6ZDPsw02eLXPEzsIorIvAqgb8n1qiPsQxFw=
	=
X-Received: by 2002:a05:600c:8b78:b0:4bc:21ce:1668 with SMTP id 5b1f17b1804b1-4bc27bf11bfmr63045125e9.35.1797005874048;
        Fri, 11 Dec 2026 08:17:54 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a774ab3sm60761565e9.4.2026.12.11.08.17.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:17:53 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	Ivan Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 3/7] usb: typec: ucsi: glink: Handle a restart of the remote before the work runs
Date: Fri, 11 Dec 2026 18:16:04 +0200
Message-ID: <20261211161608.1773-4-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <20261211161608.1773-1-tvlad744@gmail.com>
References: <20261211161608.1773-1-tvlad744@gmail.com>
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

When the remote service goes down and comes back up before
register_work runs, the work sees the service running and UCSI already
registered, and does nothing, leaving the restarted firmware
uninitialized.

Record that the service went down so register_work unregisters and
registers UCSI anew. Re-read the service state and clear pd_restarted
after ucsi_unregister(), and only mark UCSI registered if
ucsi_register() succeeds.

Fixes: 11bb2ffb6793 ("usb: typec: ucsi: Move unregister out of atomic section")
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/usb/typec/ucsi/ucsi_glink.c | 27 ++++++++++++++++++++++-----
 1 file changed, 22 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi_glink.c b/drivers/usb/typec/ucsi/ucsi_glink.c
index 2696e0b978f6..74b7babe5d73 100644
--- a/drivers/usb/typec/ucsi/ucsi_glink.c
+++ b/drivers/usb/typec/ucsi/ucsi_glink.c
@@ -77,6 +77,7 @@ struct pmic_glink_ucsi {
 	spinlock_t state_lock;
 	bool ucsi_registered;
 	bool pd_running;
+	bool pd_restarted;
 
 	u8 read_buf[UCSI_BUF_V2_SIZE];
 };
@@ -313,19 +314,33 @@ static void pmic_glink_ucsi_notify(struct work_struct *work)
 static void pmic_glink_ucsi_register(struct work_struct *work)
 {
 	struct pmic_glink_ucsi *ucsi = container_of(work, struct pmic_glink_ucsi, register_work);
+	bool pd_running, pd_restarted;
 	unsigned long flags;
-	bool pd_running;
+	int ret;
 
 	spin_lock_irqsave(&ucsi->state_lock, flags);
 	pd_running = ucsi->pd_running;
+	pd_restarted = ucsi->pd_restarted;
+	ucsi->pd_restarted = false;
 	spin_unlock_irqrestore(&ucsi->state_lock, flags);
 
-	if (!ucsi->ucsi_registered && pd_running) {
-		ucsi_register(ucsi->ucsi);
-		ucsi->ucsi_registered = true;
-	} else if (ucsi->ucsi_registered && !pd_running) {
+	if (ucsi->ucsi_registered && (pd_restarted || !pd_running)) {
 		ucsi_unregister(ucsi->ucsi);
 		ucsi->ucsi_registered = false;
+
+		/* The service may have changed state in the meantime */
+		spin_lock_irqsave(&ucsi->state_lock, flags);
+		pd_running = ucsi->pd_running;
+		ucsi->pd_restarted = false;
+		spin_unlock_irqrestore(&ucsi->state_lock, flags);
+	}
+
+	if (!ucsi->ucsi_registered && pd_running) {
+		ret = ucsi_register(ucsi->ucsi);
+		if (ret)
+			dev_err(ucsi->dev, "failed to register UCSI: %d\n", ret);
+		else
+			ucsi->ucsi_registered = true;
 	}
 }
 
@@ -354,6 +369,8 @@ static void pmic_glink_ucsi_pdr_notify(void *priv, int state)
 
 	spin_lock_irqsave(&ucsi->state_lock, flags);
 	ucsi->pd_running = (state == SERVREG_SERVICE_STATE_UP);
+	if (!ucsi->pd_running)
+		ucsi->pd_restarted = true;
 	spin_unlock_irqrestore(&ucsi->state_lock, flags);
 	schedule_work(&ucsi->register_work);
 }
-- 
2.43.0

