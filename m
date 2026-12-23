Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026492;
	b=oMK46XFcgmEXyGMXgt2H+lvEtKFFvfKpr/EZgrCGP0faUrGzXht505Y+5MnAjJsu+pGC
	 o4mdu184YAKhM+dFZ4hQjVZp97HUHYSM+cBRazMPqYG7UeS17Wj20VBrX1uw+iPLaDtYc
	 3nc88uEMr3Z2bMetAFnsBA3WiMmaxJpvKo+SoET7Aa56hAkm11lzpmtorA0Sb+ylSh+88
	 FhVh9SlzjAGnV8QwZEbLSTCaA3YROIQRHj/rAtHG5GsI65JOhwCmcj7TyQ7t9UESepTU5
	 CtGm2mdyYrz+vRr0RvIPucEdpu6HmW9DutJY3SapogsoFfqvS2uR3EhKaTre43hbg5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GRXrPTIm8HBxlVdCCTdlAFxgGxDRCZuJBQCjWg2n62g=;
	b=GQA85webKZa2y6hnw3KBE5/nTZ73iM5rT0v/ARk8bIPFtJJ3J3cG2hDl2f+cNRH0Thmi
	 A0vUq/iYT8RM+KcMCqcIahY1Dm9ZhaofJyNRCjEojgUwImviNEzVpswKGzHlt/jUsWjDc
	 ICBLQ+M9s0aZeX2dqh2WXgXgeyUM72+OuRSk8+iZDSwN7LV9Kgpjd3p0gCVNQBDczroiV
	 76MfafaaCrV4GBSSptPi4AAzKpQwYsePIVvkaUvFLWlSUFj3LtZzobO8/wCiyHnOwAm5I
	 R8zh3mCC4eqIhe0Ay9JKFHAmHm0NCLIYF8XfBk+eAKI+6V7qyHjVh4iTFRisqJDQuVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KUUZCti1;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00F3E606A336
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 11:48:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00F3E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KUUZCti1
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso647759f8f.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 03:48:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798026490; x=1798631290; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GRXrPTIm8HBxlVdCCTdlAFxgGxDRCZuJBQCjWg2n62g=;
        b=KUUZCti1rU7Ai8bfOA3tL4WssOb0Qlv9fguSGlYj7J2f/e1946txE8Ha+ZPwfSRlt3
         Wc+CKQ9ndJ78YuWgGmYi2LjWRWjfMutJ5mxdWLa9Ga+NWqoyvwJjTWHUJaUgMziGXSaC
         AAAyyxuIB4fjH+HqADDHdhmVy+Gh6kjQDdtQeZoT/kc1v8VNTM2gcL/xq9ebMUCCnIIT
         QYe+6s5smbG31ar21Nk01GSXpwj9xY+BZcJ4aKfPOZ/cxEuUMpFyz5eRz6m28hUgCZKf
         vSFc6JLAzT6ss/1Yk8+KSGZ64HZNqstzy16sRruKVcN/udMSuTMGhphEOTl3qyr/tbGK
         GJdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798026490; x=1798631290;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GRXrPTIm8HBxlVdCCTdlAFxgGxDRCZuJBQCjWg2n62g=;
        b=OkquCdocd5qdT8F5DuikJZ3wAyzYzgKWCVnd5kPGZ8TB0HTkdDkXnau+FlaSSplBix
         qh8xlmrqivbfGTr3XurnmJbaKxp4Qj46ORZ68+ZlGsJ6AWq/94qLpoYUMRPCHHYLIUFZ
         JfRyf3tylF3wCZTJ3FKPmy7pFK/It+opr8D/jRNM93tcB0mYvphg05kvNi/RJ2c6Ws3F
         60/MRp0i6R1KXQHgdvWqVjJCb8Yb9HMXSAwaMn+guI8Gv2/IX4wRruBh5K8njIY3PSZg
         PsVsbVCvv/Fz+x3ziUsSlWbPC37i7VQNT0X13T2NYk9rb7X00cYfeC7SqkhoEWZTtdnU
         /3IA==
X-Forwarded-Encrypted: i=1; AL+hErHt/UpwbT7zYsNOMaY7xWhZWoDMuXmnNpX4G6DUg+xQPmQLAzOiW1hl5qKPJGPif+TtXbb/q+Emk+LLUKh0@vger.kernel.org
X-Gm-Message-State: AB4q+uEd+13rs++LaTriTi440xu2uuSdtAtQIH2wZklbCsvfqI7r7ovQ
	85/7hrlxOanvQUWVJF+zjmYFa9E8bAR6G/Pj8YkSGny/PFVBxpYJANci
X-Gm-Gg: AZFdTZcGNK1Q7A1Teu4JTBoUBxYxnjLK/gVlVc6PHmXl6kWON4nJ70cNSYx0cEdMhb4
	A/flDUQbrmfjBEJuBKHnA+avwE9wHErbKEPwv+ZXOmEZAqBFXFHMCIX383KHpHMitMWeZZGYief
	mEMcvXwcLKbRSU0LMH7JK0Qq1G8eP5EQMPDVJWjskeDy0ZBEtuO075evDPTiJNwj4GLHgSqieVL
	Bb+wpBcPkbDGeVsOC6NANllBJHUFlMAZIYlm556szp5UY1jNoCyEdFjV6CTKl9/NASLHA8KTk2W
	opo+FF8QZVTV4VclRrPbNqdcR+TeCQTV3e29gKsD4JukvrqkDSYrWUV8ayfuO8AGCyUBzoawo39
	u38Qzc5rmah3amvlaQ71JNFtSZ3kGxP/aMvCvhq49FZ3wcKVwre5QdRkVrxQPrb2Ng9Z0QdUt2z
	gpoNgc7Ccaut++K8VCwKtDBmWQWGHVEaLPcejSwbn3bB6w9UCGi3ZEcX1Y+7Kcqr0d80pUU4Ncp
	92zYslbLOGyIYgrGuBxgBNc/Rd4wD+KP8XkYcV1OAZIA6TMog+LoBg6e8XQvwACoe40/3s6wJ7n
	P5Um26eoMCOET0YX0SG0SVpJ64B3IXlEJUeDXhdI8FgIiG/1Lsw1YqJqb8wfDwMq1h3dVe2ihxY
	A8wPCw4REh5SlxhXSu3Q=
X-Received: by 2002:a05:6000:4283:b0:4ed:35eb:5722 with SMTP id ffacd0b85a97d-4effb796fdamr9034459f8f.2.1798026490296;
        Wed, 23 Dec 2026 03:48:10 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eeddd150dasm24384871f8f.2.2026.12.23.03.48.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:48:10 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Johan Hovold <johan+linaro@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	Ivan Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
	Mingxuan Guo <gmx472@qq.com>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A . R . Silva" <gustavoars@kernel.org>,
	linux-hardening@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 6/7] usb: typec: ucsi: glink: Wake up the system on connector changes
Date: Wed, 23 Dec 2026 13:44:36 +0200
Message-ID: <687015eade2218a5635482cb0a086162022b1e76.1798025834.git.tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <cover.1798025833.git.tvlad744@gmail.com>
References: <cover.1798025833.git.tvlad744@gmail.com>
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

Enable wakeup on the device, so that pmic_glink reports the UCSI
notifications as wakeup events: plugging a cable in or out brings the
system out of suspend-to-idle. So does any other UCSI notification that
is enabled, such as a change of the negotiated power level. User space
can disable wakeup through power/wakeup.

Notifications that arrive while a command is in flight bypass the queue
of pmic_glink and its wakeup events, and only CCI tells a connector
change from the completion of the command. Report the wakeup event from
notify_work when CCI has a connector change, so that a change in that
window still aborts suspend. CCI keeps the connector until the change
is acknowledged, so a command that completes before that, usually the
GET_CONNECTOR_STATUS for this change, is reported as well. A completion
with no change pending is not.

For notifications that are passed on while no command is in flight, hold
the wakeup source of the device until notify_work has passed the event
to the UCSI core, so that autosleep cannot suspend the system again once
pmic_glink has relaxed its own.

On SC8180X the altmode notifications have the same owner and opcode, so
they are wakeup events there as well, unless a command is in flight.

Jishnu Prakash proposed the same [1], with the event reported from the
callback, which queued notifications now reach only after the system has
resumed.

Link: https://lore.kernel.org/all/20260722-ucsi_glink_wakeup-v2-1-b43dee56df24@oss.qualcomm.com/ [1]
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/usb/typec/ucsi/ucsi_glink.c | 33 +++++++++++++++++++++++++++--
 1 file changed, 31 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi_glink.c b/drivers/usb/typec/ucsi/ucsi_glink.c
index b6c645138ba1..1775071347f0 100644
--- a/drivers/usb/typec/ucsi/ucsi_glink.c
+++ b/drivers/usb/typec/ucsi/ucsi_glink.c
@@ -5,6 +5,7 @@
  */
 #include <linux/atomic.h>
 #include <linux/auxiliary_bus.h>
+#include <linux/device.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/of_device.h>
@@ -13,6 +14,7 @@
 #include <linux/usb/typec_mux.h>
 #include <linux/gpio/consumer.h>
 #include <linux/soc/qcom/pmic_glink.h>
+#include <linux/suspend.h>
 #include "ucsi.h"
 
 #define PMIC_GLINK_MAX_PORTS		3
@@ -316,16 +318,32 @@ static void pmic_glink_ucsi_write_ack(struct pmic_glink_ucsi *ucsi, const void *
 static void pmic_glink_ucsi_notify(struct work_struct *work)
 {
 	struct pmic_glink_ucsi *ucsi = container_of(work, struct pmic_glink_ucsi, notify_work);
+	unsigned long flags;
 	u32 cci;
 	int ret;
 
 	ret = pmic_glink_ucsi_read(ucsi->ucsi, UCSI_CCI, &cci, sizeof(cci));
 	if (ret) {
 		dev_err(ucsi->dev, "failed to read CCI on notification\n");
-		return;
+	} else {
+		ucsi_notify_common(ucsi->ucsi, cci);
+
+		/*
+		 * Notifications during a command bypass the pmic_glink wakeup.
+		 * CCI has the connector until the change is acknowledged, so
+		 * this can report the same change twice.
+		 */
+		if (UCSI_CCI_CONNECTOR(cci) && !(cci & UCSI_CCI_BUSY) &&
+		    device_may_wakeup(ucsi->dev)) {
+			pm_stay_awake(ucsi->dev);
+			pm_system_wakeup();
+		}
 	}
 
-	ucsi_notify_common(ucsi->ucsi, cci);
+	spin_lock_irqsave(&ucsi->state_lock, flags);
+	if (!work_pending(&ucsi->notify_work))
+		pm_relax(ucsi->dev);
+	spin_unlock_irqrestore(&ucsi->state_lock, flags);
 }
 
 static void pmic_glink_ucsi_register(struct work_struct *work)
@@ -374,6 +392,7 @@ static void pmic_glink_ucsi_callback(const void *data, size_t len, void *priv)
 {
 	struct pmic_glink_ucsi *ucsi = priv;
 	const struct pmic_glink_hdr *hdr = data;
+	unsigned long flags;
 
 	switch (le32_to_cpu(hdr->opcode)) {
 	case UC_UCSI_READ_BUF_REQ:
@@ -383,7 +402,12 @@ static void pmic_glink_ucsi_callback(const void *data, size_t len, void *priv)
 		pmic_glink_ucsi_write_ack(ucsi, data, len);
 		break;
 	case UC_UCSI_USBC_NOTIFY_IND:
+		spin_lock_irqsave(&ucsi->state_lock, flags);
 		schedule_work(&ucsi->notify_work);
+		/* notify_work relaxes it, also when it was queued already */
+		if (!atomic_read(&ucsi->sync_pending))
+			pm_stay_awake(ucsi->dev);
+		spin_unlock_irqrestore(&ucsi->state_lock, flags);
 		break;
 	}
 }
@@ -498,6 +522,11 @@ static int pmic_glink_ucsi_probe(struct auxiliary_device *adev,
 		ucsi->port_orientation[port] = desc;
 	}
 
+	/* pmic_glink reports the notifications as wakeup events */
+	ret = devm_device_init_wakeup(dev);
+	if (ret)
+		return ret;
+
 	ucsi->client = devm_pmic_glink_client_alloc(dev, PMIC_GLINK_OWNER_USBC,
 						    pmic_glink_ucsi_callback,
 						    pmic_glink_ucsi_pdr_notify,
-- 
2.43.0

