Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489939;
	b=L3RPpFV0q46UQUCRxYWbpL349GSsx+peYRWaYZdXAx/OzjC3VryBZUPYT+d2+oAx/1Ak
	 mL6aamneXBvF0uwPhwOiV2RR+UhnaQN1agUa/OztmQvjZi7OtrN2ELTNaaQipoF90RhAm
	 silhwMLUVr1pWENSgZjcA3r50GDHeerdKbzH8D+JCUt6eVF3/CtMQjIFethqCQgE8Gtse
	 s7j6WTwD1jDyM+Xn8LeBpffNZWWsOBzf5XtkttXQlTlGjn//pOwgHUsyBP9d2b9Stvuwf
	 nJHBYR5EcFX51sv4HTXV3VurAnK3tGH+7MsgaragldJQcWSgjAk6k7Jsnk8s0IdpRGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489939;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zNhungHBfKDs7B1lyrQaK7WMcujLKClirh+KmjzEqIY=;
	b=QVBOFy/EG+g2skljxxuxqcY0J+eWsyPxT/czvj6Hd2uI1D4lxqEFqe50NeqpwZBBwB3d
	 OKanf/6wkgKS0hFSTGRK1gpdTUcEUJ+/amvLG0g9Tc654+4K9kDoZHAwuXUU51GOdowvb
	 BEc0Kpw+vZs30RAEZoipqss/OR6Wy6bZd+wmjArZbjGHSIFjh1prq1u3BYzVuOHa6O/it
	 vXlbm8PxtdVVGMXRvZhF1cTV4538iWPCpn1BbvmoEjJ75uan/txiTR93oxiaxxLw2zfhG
	 DUJioVWVM+24vGtTokvj5zd7GnBTQhSER5m87Ij6rbJLH0434eCbYPPtBKV0zaViUtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m5O6qwnU;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22765606A320
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:45:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22765606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m5O6qwnU
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94c93485068so37446585a.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 22:45:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797489938; x=1798094738; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zNhungHBfKDs7B1lyrQaK7WMcujLKClirh+KmjzEqIY=;
        b=m5O6qwnU7BF06ogP7Ysle5HDqJMYbSNnqvl0TDgpqU18M/LmJiqkQnv1pOVH6SEKVf
         iC+Lpow6YkGdsVwj9qr1VlLzVVBulKr6Ypo98dcC4LyKq5/aSH8dXnYUUFqeuDoQ5hLT
         UAv2KrdUNrPWDsFbqSbODOV9EhX+YddDAsXsRnQfSnOJQ/Psr154nbqDSQvrKzjwTZx3
         P8SN1uSQ35vF6sq+nMDbrZ/ZQnmsu1nNTMJO1lkZYzn8NDnR1V29mg7yhNr14OPQXNju
         spUPp+Yyi2NqOYdG1hxxcYVux4RjkZP3B9PfXBhZrMbFVg0EaGHrSMKqypeVRcotXOh5
         FMyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489938; x=1798094738;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zNhungHBfKDs7B1lyrQaK7WMcujLKClirh+KmjzEqIY=;
        b=A6fsau2vcdqF0CUTIFp1N7otVHzgq4G7LHdBresGscfBRKdzeb/sa5gPHShlJQkMqe
         Sbyd6mgOdRZ8CcalWdaX+QLg1yfAv2yIk/6VpSvls9GleJ8ZQrtABnn4I3Mo071yHNEC
         DRYDGUEhYPrV20tKmVVZMXILARYAuQ+Xn7MtMKvRDntjOWZN0MO9UZAsHyFnSgxxfnDR
         Yq0wcit5ndT14a4UFH8xQZ+Ha/ZAZSpHs1AV1ipHsQAVou8yeusiUnzO42W/uff3nY3l
         DTSefr4W+y6e4athEeiEy5/jAds/e8l93i+IXUlQVRCWqxJY2K2xqvXbfIfaSCxPnLCB
         B66Q==
X-Forwarded-Encrypted: i=1; AL+hErFBNiYOo7nkPOhOnvKRegS/H1Z8CvrDganfSnpWBETnYbVERe7kPd7/DHLv1A/bYvD8Th70YvdlrD4EKt2y@vger.kernel.org
X-Gm-Message-State: AB4q+uFZqKR/ibmCFfG8YnmfvGLWLnOq6u9NTzLQOey8n8CMblcZwt8i
	Mwk5HuMaKidRP5NYPERcxLmMrBImILHE+RyfD87NZ5lOeEJC6nR4lF6f
X-Gm-Gg: AZFdTZfdWOdAEju57Q53abenfy2kLXo+Y00ySOsBhEp75cfR9yrr6rszRsPCa+qud/+
	1SEqnVWbgD3IJvq7C5f1yQXjdMeo2g6PTNap+MKu7u4+gKPLjWhPou9rmXrYKFj4sf2JsTLg/RF
	cFjGdzBoxuiuFDYUHJEq5+56SCmRqHExx8+pp2Ah4ffOb9QZEVcamGVLyKc1GnP0AcRvsEcRjFA
	7wnOJUn5BT3V/nqBcVGSUvoV8gaC79U7n+iux4aV16gA8z6ZRxQFllDbqczLlPT66YwQOTWiP5E
	WgpLc9Tevx7gA8F+aHid2AMseLDCBD1CJm6bo+GFtxMkaEYh1pwLGlgxJ5JBYBBLh44DIQW81ay
	pgzrz4UVWNnm9RAgvGqyK+XN3krs1JVNU0a106VV3Kf22H/tNcAStZ0gJr8iKmW9BtuxHB5SGyF
	hBHOMlS7XkJ6dafv/9ShY5K4O6Y7ZYFweE3jrmM5Xf5GXx81uk9/NuZnYpXmO1Z3ASuRThRqEPu
	Iwr6UH3nCvu2YjbLKBEiCzR2A8hbiXnA7twTdBNXNotWpoSF3P7jrbYgyU2dYkw2MILxMHmjegw
	X5ByYtfQHiWiMf5ATd9gG45pa/EEOTOfyUyOPGqG+KuzdpKun34Atus/Xxl+pjqsAEH56QwcdbI
	j7n4ZWKY=
X-Received: by 2002:a05:620a:6:b0:94c:901c:85cb with SMTP id af79cd13be357-94f10f5765amr104149785a.17.1797489937994;
        Wed, 16 Dec 2026 22:45:37 -0800 (PST)
Received: from [127.0.0.1] ([135.136.37.44])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94eca22d545sm105947385a.9.2026.12.16.22.45.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:45:37 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH] usb: typec: qcom-pmic-typec: wait for CC debounce in get_cc()
Date: Thu, 17 Dec 2026 11:45:31 +0500
Message-ID: <20261217064531.71725-1-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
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

A Xiaomi Pad 6 can wait for VBUS instead of powering a USB-C hub. On
the PM8150B, all eight zero reads of SNK_STATUS came after CC_ATTACHED
was set but before debounce completed. The upstream driver interprets
zero as default Rp and reports a source to TCPM.

Report both CC pins open until TYPEC_DEBOUNCE_DONE is set. The tablet
powered the hub on all four attempts, and all 18 SNK_STATUS reads with
the powered HDMI hub showed a valid Rp.

Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
I also tested this change on top of the four Hard Reset and wakeup
patches. Without it, TCPM waited for VBUS in SNK_DEBOUNCED even
after I unplugged the unpowered hub and reconnected it the other
way up. I had to reboot.

With this change the tablet powered the hub and switched from source
to sink and back as I connected and removed the charger. USB devices
came back after the swap. The display still needed a modeset.
Five suspend cycles passed, and a sink-initiated PD Hard Reset on
resume completed without a false detach.

The first trace used a diagnostic build that treated zero as open.
MISC_STATUS was 0x81 five times and 0x83 three times just before
the zero reads. With the debounce check I still saw 0x81 30 times
but no zero reads of SNK_STATUS. With external power and HDMI,
MISC_STATUS was 0xa9 before each read (9 x 0x02, 5 x 0x04, 4 x 0x08).

 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
index d433fc3e7e56..8709c20a18ab 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
@@ -385,7 +385,8 @@ static int qcom_pmic_typec_port_get_cc(struct tcpc_dev *tcpc,
 	*cc1 = TYPEC_CC_OPEN;
 	*cc2 = TYPEC_CC_OPEN;
 
-	if (!attached)
+	/* The PMIC can report attachment before CC status is valid. */
+	if (!attached || !(misc & TYPEC_DEBOUNCE_DONE))
 		goto done;
 
 	if (misc & SNK_SRC_MODE) {
