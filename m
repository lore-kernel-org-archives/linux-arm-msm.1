Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795959927;
	b=gsXetzog6JwvUILR2Wd9tmZmrLxxj7gnkUG8C9UeGHxxLyxobPjab9mXwJH80C14c5ec
	 AYd3pcyowv0+DX/Zj8bZakv4V9f9pcGJjkU/2z5K+9fmGZw0qtQ8QRW15DJd/kLYajs1h
	 xEWlFxOqgtjmKPEdVQy6yMLajaiLKswHtsfAckk0nodqV/bVtHWOnWpcaMYuNa7F5Q2NS
	 q9R4HBX2G44+tyv0eGIRdt8wRNpDX682HUzI4hC/0hhA4uVGwzl5Fv1sm5i/vQeADIirm
	 Q7NU1szUAB5ixvDEgJ4LDztTwIl5fQMtsDCK4ZBaPqeBCkMJwapLhDUIy0yXoEzDjsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795959927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ESNoaQUzmk1BkaQJ6FaZLHlIU46K3VzSfU9ga6HXVXM=;
	b=Brpjttb8Y0zR5uIQVx3GsYw8+WUPDKwFiSBD4hr/hG9fj8KtsvD8ZwoCqJwGmspY3k8z
	 /GrQSs3I2/I22ouIYDXF6ogbFq3nsXCtKKQzQYektqDpC0lqzH8m2+6QyNqCyfGLIY/fF
	 h8AQa/Q3OKtZdVHh4Agj/gE3x5zcH4sCB8t/k90iUHSouXUSCfydt4YVWSPhR8BUO3IOl
	 jaX6D99AKiRO3UJx7Ypn2Q741n23Yi0s1fSPNsNCcrwz/DMGk45C4a5kjMTBjuC+dYZtc
	 pX3L6x1m60LbJEecfHA2LgDbU0Ad10bU5P2vusCKh4XYvHlpiGlkPk5ueMMIiWFtRcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UneobUT/";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7132C606A323
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 13:45:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7132C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UneobUT/
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so7474688f8f.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 05:45:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795959926; x=1796564726; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ESNoaQUzmk1BkaQJ6FaZLHlIU46K3VzSfU9ga6HXVXM=;
        b=UneobUT/I1DQ4ZeCqfQEfO60PeoODsxJ7SWM4YgwirXww4TotEcBMrokYtScQ4R0ZN
         vED325a9uRFXXJmuugiYsADTwYVOZ0e6iXzc48Kvqj9m5lhiEahF16zRMT0nb5+jmtWW
         ysVgOQhFgoN1g288tcia1LXe7cLATYNisItU7eX4/TwvNYNzex8kI3Iy8ppH4asAR0Ly
         mj4GBKhVsJO1pGdu6x2js2m6FT/q/jISH4O1oP3AbFH6ViQm7Uv7MqMLFD3Bg7a9Ob3B
         LNVflFSPloPxwBKwQsPht6O+wT+5hdM6t8931grvNWNQRxWmm6dcSEG4icaE+Maae/Pj
         rSIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795959926; x=1796564726;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ESNoaQUzmk1BkaQJ6FaZLHlIU46K3VzSfU9ga6HXVXM=;
        b=AVyPUYgqGXV1KGc03JxsXABoSHoSTp/CqmG29wNy2O7eMO5wAZRAa0fmkvslXp9NPc
         2MDMkVMHqVZHlBCJ647ViUk+PN2iC9vy9Ms32/EWcZJPTCj7Wda/hCnlqdncztsVyqSf
         QjP1b0MuWw0V1VCR8MO10p7iOxv2UGzjHKMhyjmBELABrKXlQo3Phm2Gyj/AjDeLM6Dj
         Fg/+Iuufi13kfq8wXCrNjCj/OcEUlxDXNeBwaSWjjY8JvnfJuyzs4RNxFt7oA7jgR/gB
         o30pzaeA8/8AgPj/kzePI7pCpg4Qa12Bz8t3VFalXJirKcydeJyy2DiAkh1E0JYSDttS
         wZaQ==
X-Forwarded-Encrypted: i=1; AL+hErFgHaT8Ac9hAA1Gnv5ZxJZlAbtR/2LjZ95+CVNq9ubEFJOemAM4ZBsdIoI04aNDTL60h3+aBlRUUOdavKEd@vger.kernel.org
X-Gm-Message-State: APuU4Z9FER0DfvluX9b4PjStAyVHpULRqn1UpGoulex1WuX7VLE84gij
	3wsa7rzK0tEdyYxYZqLnJJ12RfSSK45PN38sAEVhARjgNtB5FcZQ2bpE4/R7eIMEHmE=
X-Gm-Gg: AZFdTZeB772Wv4pVpC0mXHgklZ3rI0UC0wJPnpSM8LHXk7Aszzo6R95lYB+lhtecvhe
	g5+r+HU+Um5yiSfg9Mknf+dlnQPx9YXAvE4ZZXseqmq7DcL+MQgskvI2HY99no1MGFhZZVJcetY
	iKiE0z5fpdb7DwrVgR4TsOSKIyXhNmsp33xocACJDtShRqsnbnX8Ie9J52+Tm2qyyqAFTkrL8AU
	ho6Nk/IUbDNwbh01oN9fgukpJZx46ekqwapjEej3/hnbc4Pg2Ir7R6EvYqjJckSV8360kSm6crH
	5nR2y9wnw7+deXvNWwZ2fmOMma1yQJzpgjDa7ZmAXK+Py4TJEtwIgj0Hme2PaFP2p9Y2+7ypykj
	x2P9HVx1WQSqlKAe39u/0wOuP3dk9wtM8FksPb+Pf7snaltUVAfkbJTxMf3hYyqV106aeiNDuOu
	MgaWVH2G+kQz8fmKmP0DqlFq3m7Bn/HQDuJ1YRQ6XpWAgP5QX6vQxn67TRowcmfTeq/5zjo2aEr
	3vdbxkuZO+ATI9jMHuubGZiEyHXzbw1DSq3U5PqOWvZbLQCOrXQT58kqmVVx2pzhFirF1D8l+kj
	Odj/VPO1AzaZE3tGrWlQB2zZVrIgGIceOLlKSzszXKmba7lC26op5uur
X-Received: by 2002:a5d:4d4a:0:b0:4aa:9a7c:71ea with SMTP id ffacd0b85a97d-4abb5fa133amr42707817f8f.57.1795959925740;
        Sun, 29 Nov 2026 05:45:25 -0800 (PST)
Received: from localhost.localdomain ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6ae2dcf9sm57880432f8f.32.2026.11.29.05.45.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 05:45:25 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/5] usb: typec: ucsi: glink: Handle a restart of the remote before the work runs
Date: Sun, 29 Nov 2026 15:44:37 +0200
Message-ID: <20261129134442.579-2-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <20261129134442.579-1-tvlad744@gmail.com>
References: <20261129134442.579-1-tvlad744@gmail.com>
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

When the remote service goes down and comes back up before the register
work runs, the work finds the service running and UCSI registered, and
does nothing. The restarted firmware is then never initialized, and no
longer reports connector changes.

Remember that the service went down, and register UCSI anew.

Fixes: 62b5412b1f4a ("usb: typec: ucsi: add PMIC Glink UCSI driver")
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/usb/typec/ucsi/ucsi_glink.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi_glink.c b/drivers/usb/typec/ucsi/ucsi_glink.c
index 2696e0b978f6..053571027182 100644
--- a/drivers/usb/typec/ucsi/ucsi_glink.c
+++ b/drivers/usb/typec/ucsi/ucsi_glink.c
@@ -77,6 +77,7 @@ struct pmic_glink_ucsi {
 	spinlock_t state_lock;
 	bool ucsi_registered;
 	bool pd_running;
+	bool pd_restarted;
 
 	u8 read_buf[UCSI_BUF_V2_SIZE];
 };
@@ -314,18 +315,22 @@ static void pmic_glink_ucsi_register(struct work_struct *work)
 {
 	struct pmic_glink_ucsi *ucsi = container_of(work, struct pmic_glink_ucsi, register_work);
 	unsigned long flags;
-	bool pd_running;
+	bool pd_running, pd_restarted;
 
 	spin_lock_irqsave(&ucsi->state_lock, flags);
 	pd_running = ucsi->pd_running;
+	pd_restarted = ucsi->pd_restarted;
+	ucsi->pd_restarted = false;
 	spin_unlock_irqrestore(&ucsi->state_lock, flags);
 
+	if (ucsi->ucsi_registered && (pd_restarted || !pd_running)) {
+		ucsi_unregister(ucsi->ucsi);
+		ucsi->ucsi_registered = false;
+	}
+
 	if (!ucsi->ucsi_registered && pd_running) {
 		ucsi_register(ucsi->ucsi);
 		ucsi->ucsi_registered = true;
-	} else if (ucsi->ucsi_registered && !pd_running) {
-		ucsi_unregister(ucsi->ucsi);
-		ucsi->ucsi_registered = false;
 	}
 }
 
@@ -354,6 +359,8 @@ static void pmic_glink_ucsi_pdr_notify(void *priv, int state)
 
 	spin_lock_irqsave(&ucsi->state_lock, flags);
 	ucsi->pd_running = (state == SERVREG_SERVICE_STATE_UP);
+	if (!ucsi->pd_running)
+		ucsi->pd_restarted = true;
 	spin_unlock_irqrestore(&ucsi->state_lock, flags);
 	schedule_work(&ucsi->register_work);
 }
