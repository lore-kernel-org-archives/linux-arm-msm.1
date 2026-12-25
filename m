Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241782;
	b=vk3BEFnJdhCahRvNXIiQXj2lzGfIruPhx9/gnnmIG07PQBCsYGQ4aTYNf6JxxHJZ5Viz
	 4fcgGasAoykfEkSyI9tmHsATBZqWSjSSBUpm1NaX10qj3Os77OYZQF+tdIGqhxTgimXqH
	 A4CeGUPxCkXJqB73pa0l0wR0mLJuEl4HtLKRcZCEARi1dOH5Q27edeKm2yeOMdppV25By
	 vL7StnuNLdY+k4F7cFVYMoaSid5/t+72o3nlU2VzV7JoIo9KloxP9VuTpBrP7a3V+lCKw
	 80+zuByc+81ckhRDabXw7GCW4xJbNYCTKlDwt97n/kM408gps45Yr8lMfVHthNkfWXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cAAEPWYGmoZK2kB3XFh19e3PomkeKxjAyUV5iu+BIY8=;
	b=e+KQNWIpYXbfGUD0Q2QpZK607rKXtEK5eGvnz1ebXwIEUW6QsEZKpD+u4PvOlpzF1/UG
	 MeiAOqN/eCcG7Xxx/tRFTaIqKwFfHjc9mPFZHFb+MrrYp1s7qBpRGp9CeT+vlJ1Zibav7
	 LlkzEcZn4igf/v8WAkW2sE5lKWlBizvG2hvXAFQTHElHPaWksQa1VuE6J1V/5YvyJdUIY
	 3e/ESpcr0W5VX0KTQt/KPQoAlG2DLxvid+DfXqPNMCkpzIex950M/zzgjZsRpJYoCRWZv
	 Wz1gjIGMCzexAtV7lGP6xwuVMN014wNusa4fdOtilHufIAg4CT2Uap9mhIBoYjk9XCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OJr4eePx;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04466606A682
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 23:36:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04466606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OJr4eePx
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso3342890f8f.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 15:36:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798241780; x=1798846580; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cAAEPWYGmoZK2kB3XFh19e3PomkeKxjAyUV5iu+BIY8=;
        b=OJr4eePxdNCxaBD+iZCAduKaSav0ALAZjU5ukfN93rxCPLJDqRD/g+R825ud3aINVS
         8id7hgGYe3GsHxP2geNfYlJlhlrcll1K2J4smcZSzdnHe3JNi9rjUgYoTOuXBWJzIli6
         9hsoBmU9QgsyaZZ5QATRWbkMYJ96zowMeWgewOiNPUHj6duYCDmjm6IyQiKPpTHYG6xG
         DQWL5yFsusxZ57a7dTMkM++VLJN1eL0/5zX4v7AyAzFgLB4Ku1JLB25nqmbErRxlW8Kj
         KtMJQ6VJw4Tud7uNcW5bV4p++FnDo5YTHhTM1dE88TrhOFAI3otm8Oq6BkDwHdXHyeJx
         MuSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241780; x=1798846580;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cAAEPWYGmoZK2kB3XFh19e3PomkeKxjAyUV5iu+BIY8=;
        b=tz/RQZOuvaT1eB/sK84zPC4NK/9VJp58bpDTvADkvQfo44F8W5TRd25wEOEVIFhgCE
         jynSiSGGni+O08JgKE3tRZNuRasC0h7kyjIdMYBcBHDwlcGBpvGD6DsJF7cOJJgicbfz
         4p3dmUdQaPLycVaRs68uHmFQ1vmH5P02Jy0F9qnakHfDJh4/obspos8SAJYworO6uLuk
         KgK/5ou2FfG8sIGOveTN3v7rDMlgRtltePJaCSa1LpqsrRmIFtrwGHbVmFhxEW7NQMFW
         yJddcmxg3bg/iDQsMsneuT6mpfwwTOBfldaGvAvOHipLlkYWobxCsKiPC/7N7QWZKLBW
         GTdg==
X-Forwarded-Encrypted: i=1; AL+hErFPnRlcu97yMtkW33d+wgksn+JY4fDbq7lJiCfpyDknjxgp2ffeN3CkoQhwQcdLa5kntf/JWi9ra8qnt/h+@vger.kernel.org
X-Gm-Message-State: AB4q+uFsgTBIvibvxaUYahXi3t511qbuO590R3JYMKmTsGvD0PgBEYtR
	paeFKnAvne2HECPsYKZ7nFAO0nbl1Xr6CsAgrKEv86SzWupWUHrA0qM=
X-Gm-Gg: AZFdTZemq3b4nEyBSUI+EXGEXThvO6Wm0dfTo0CM0yo/+fINTxqKBNiV1i3GKpGjNby
	iURyQlYUXwUdLNjatPaKtcCmrrvoB5lztkfhTZktryfmT1lmccLVGpsdNWVtFHMsEH/LFk8rd1u
	nCLzgS3nPLR+zHBihu7ef3xdVUdsOjkBtTWAkcAUQWhld4hihtV9+Q1DEHud6MwykmjvH+/JlHl
	Xn1ZzgVIBRKcJMnn7GWjiPdsnWvUdLJfQ04BIxyN0tRxpoA1+rB/tEUFxkUWVkskSlU7ThFdpES
	dMcoaEPe5jBVPZoVZjy8OBW9TSbXXTte01S8wEhyb3B7b8+XMl2xD7FBK57My/UpNl88RUHIXEM
	gLrvGMqXLBKK6nzUHadVqhEUtdaO7o8Lodi5jyz32VoElHpKGdFpoLwD6kaiKH0sfIDYLWMkOan
	IwQGPEej6me7slnOJ5nvEt33Di4d1duGSH/yM7evGh0YpFFIn9jb94h6jyxhgvyLDp9peRusqo2
	ngorJiUOHGz48snHndbqFWQcaKguhGQRr5AEgphVR2EGUTNdV29M9kSI5fQRFWIIrHD3pPf71O0
	9/zvSq0TIOPXTG0WYQ3KyW0iq1toK1O1c+8VfwmHr9unVRHuubG2ipNrAAHki++D8Wn4JbU6dus
	ukKf0/YgJrevZsHYB0ps=
X-Received: by 2002:a05:6000:4308:b0:4f0:29a4:e36f with SMTP id ffacd0b85a97d-4f029a4e3e4mr23501739f8f.1.1798241780416;
        Fri, 25 Dec 2026 15:36:20 -0800 (PST)
Received: from gm-5411 ([193.207.99.255])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm37786889f8f.27.2026.12.25.15.36.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 15:36:19 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Pengyu Luo <mitltlatltl@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH 1/2] usb: typec: ucsi: notify connector_status on polled changes and port teardown
Date: Sat, 26 Dec 2026 00:36:02 +0100
Message-ID: <20261225233603.23795-2-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225233603.23795-1-gianfranco.mariotti94@gmail.com>
References: <20261225233603.23795-1-gianfranco.mariotti94@gmail.com>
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

Both ucsi_register_port() and ucsi_handle_connector_change() invoke
ops->connector_status() after refreshing con->status via
ucsi_get_connector_status(), but ucsi_check_connection() (run after
attach and on system resume via ucsi_resume_work()) does not. As a
result, transport drivers relying on .connector_status() miss polled
connection changes (such as a disconnect while suspended).

Likewise, when ucsi_init() fails partway through registering connectors
or when ucsi_unregister() tears down a connected port,
ucsi_unregister_port() clears UCSI_CONSTAT_CONNECTED without invoking
ops->connector_status() to release per-port state.

Invoke ops->connector_status() when ucsi_check_connection() observes a
connection state change and when ucsi_unregister_port() clears
UCSI_CONSTAT_CONNECTED under con->lock, and update
gaokun_ucsi_connector_status() to reset orientation to
TYPEC_ORIENTATION_NONE when !CONNECTED.

Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/usb/typec/ucsi/ucsi.c               | 8 +++++++-
 drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c | 5 +++++
 2 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index ef9b1c9ce73f..e1a50b87018e 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -1415,10 +1415,14 @@ static int ucsi_check_connection(struct ucsi_connector *con)
 	if (UCSI_CONSTAT(con, CONNECTED)) {
 		if (prev_state)
 			return 0;
+		if (con->ucsi->ops->connector_status)
+			con->ucsi->ops->connector_status(con);
 		ucsi_register_partner(con);
 		ucsi_pwr_opmode_change(con);
 		ucsi_partner_change(con);
 	} else {
+		if (con->ucsi->ops->connector_status)
+			con->ucsi->ops->connector_status(con);
 		ucsi_partner_change(con);
 		ucsi_port_psy_changed(con);
 		ucsi_unregister_partner(con);
@@ -2031,7 +2035,9 @@ static void ucsi_unregister_port(struct ucsi_connector *con)
 
 	if (con->wq) {
 		mutex_lock(&con->lock);
-		clear_bit(UCSI_CONSTAT_CONNECTED.offset, con->status);
+		if (test_and_clear_bit(UCSI_CONSTAT_CONNECTED.offset, con->status) &&
+		    con->ucsi->ops->connector_status)
+			con->ucsi->ops->connector_status(con);
 		ucsi_unregister_partner(con);
 		/*
 		 * queue delayed items immediately so they can execute
diff --git a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
index 6a9d50c1c11f..23a4f2222fc0 100644
--- a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
+++ b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
@@ -200,6 +200,11 @@ static void gaokun_ucsi_connector_status(struct ucsi_connector *con)
 	struct gaokun_ucsi *uec = ucsi_get_drvdata(con->ucsi);
 	int idx;
 
+	if (!UCSI_CONSTAT(con, CONNECTED)) {
+		typec_set_orientation(con->port, TYPEC_ORIENTATION_NONE);
+		return;
+	}
+
 	idx = con->num - 1;
 	if (con->num > uec->num_ports) {
 		dev_warn(uec->dev, "set orientation out of range: con%d\n", idx);
-- 
2.50.1

