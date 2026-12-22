Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797915160;
	b=Txw1DPvOYjHkvP/Z+COdJKVuI3fDePVHTaZhAyfsFQkBDDAmkT6Xgr7DZOGGAPcx/uSB
	 oD0UvbkZjRDyAOEHF2R7jIcy7d6ShsWppRwnv6Bi4zuXvJKoAzOxAygntuSvbSW0rXLXh
	 CuhQThQaHNEEAHrKJQAtDGj4r6ByyFGcCGr45cJkVbBPMZC4jjiU0+nMr2Wh5AQVQaGNy
	 Fgl7DJ1Aw5U6Z8OFQ6s8vxlrq3zDZ7bwQs434HLx3pKii5lt509O/a9zhCcOPrlhgWDJS
	 TQvUbfffLYnjSzRLcHaAZCLjsaMoa9qm1lPvhZ8em81VkJcyRPwZ0hdB5GlDcdrij1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797915160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=xmDnBm5faN1ZKSEOy1UKYVBIldCBOyzhJqP/ZjDRIzs=;
	b=flCFO9kYVOi4k8J4eDSYNKifFF7ATGPHvmCxWbGuU+THoI0I6yCdwTBDt0rzIIRTBb4r
	 ZNxYIhzFCHsPxjv8cGaIm4Brky4pDM5RqdnvWOMpZzWGu6jjUxcGqDCzPKBzKFg7ndyiG
	 xroG8o5sp9gouMakuS1iG4V8cffc9MHNB2VJTHFvVG2ce6LbVp1LyaUy1kz0UeOKlnVuH
	 +EhCeI3WlvSxG/wIrQnAOTyE/G8CszDKTGVJm7AekX/iG8wOOo4PfzqcsHHSXjkCILGgM
	 4V8Tfp8V9+rQinNFIu63vFYS02B6GGPnOsYWpXqXEl7Wd99ka5YXo0LMShFuWWPwJAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gJkYeVdn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55D6C606A688
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 04:52:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55D6C606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gJkYeVdn
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6cf0c1da5adso394143a12.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 20:52:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797915159; cv=none;
        d=google.com; s=arc-20260327;
        b=BnRvov9VkAQ8Ac8FULXTdhtC3btxqBFC4f5MuxC3h4dF76q5jO3ihzwWhXh/9b+hjx
         Uk9tLUlGX3US9bWLySJsQWcpEJ6HuIISWl+5Yk0GRdfvGWCR8PC/SwpN5ltPUD+KXXuo
         CeEWHhJbIrRipe3htzpQ0g8AaeypOylintiAZd7oMs9d7QXilkrdNEFfHpDFaiWfdvOK
         SVSaPGOmtSLpf+snpJj0igxQOJuzCK79f/NtOAbsMXgLaNtvtbRZPwAUXf2ePwM8CKzA
         VuqcJmlfZVyeskAoUWVbBHi+svuxAcFReOmWNRBB+NoQ/GlkmxfRw/la5CW8csw0sZrF
         L05w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:mime-version
         :from:dkim-signature;
        bh=xmDnBm5faN1ZKSEOy1UKYVBIldCBOyzhJqP/ZjDRIzs=;
        fh=OAhvdDRR/UXSg7a2Wii/8X7KBLd6A4oNmaylkW2daNY=;
        b=A0b6bSPE5WVEMPzYov94c6tpPjXSuh09rQKXAKoiRo+EKRa5fdoijLiOE1MXiPkcOr
         UTSW5zpm9Ux9v7wz6Co/YuSO4kPmvJXcTdJHnh1QZKzs7Q31KuBwJm4aH+R+LMWSmzpb
         o/pqIVL9Ch60mQnuJiKdTGFJKl/I5psR8OxMCpnb97G3SyMoT5amiocV+lIHBUolgRLE
         q/el4Ek/AUwlmi/52NG1CWtWyA2hAqWIk3ZIp7ZXK58PbAs3qVBSldYohcrKDlLI4tE7
         Gaf6A+N1XAtV4P8yPsouE7AjgaehCdXr77zHvG9rPTDYAjZCFPjwGpPGU77VtG9oJ7A6
         EWiw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797915159; x=1798519959; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xmDnBm5faN1ZKSEOy1UKYVBIldCBOyzhJqP/ZjDRIzs=;
        b=gJkYeVdnL4Cw409P4NF/7Hbjkhj+S8hLcsfBCgqq77x5sfxEPp06k23XOUJl3e1wm+
         Jhh9IvwZ2qNut+1e27GDkHs/aXVo6GLg0eMHWyzrCHe29c6+k2cf952/pUtgLb6J5lw9
         ZgsiCsFZR4acybn+3dScS9uIEAlzhDuzkNwjY9YfI7mENtSsinI7wez65NsgbWYpI9zt
         vZr8hYbrObwWNV48hVGOAV91nJkmycfpqdzyJVq5YE02sB7mbMYXfMrE9NBBFisOI8sb
         gwI7seSQG8rKOXmT6+uPY5JOL0BMnq52B/Zs8uhnsAma0P2fywxXeMutyYZbVi5Zcpnx
         8MeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797915159; x=1798519959;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xmDnBm5faN1ZKSEOy1UKYVBIldCBOyzhJqP/ZjDRIzs=;
        b=J+4h6VHDBgSV88K0vqJIWckCIW57mzd99ICDdNivh81BtFZijq4QHxsBJs9311i0Gm
         jlpl4fHcQCzu02oP8iKZiiRzbPfxacy40tDY+xiVmxZVs3OQrYg4wxyZ7MK0x9ejL/Ql
         cJranCpL1tP6zlkIKkKSwZ909v6O8AyD8O6NTjsKV5hpJmgIIgnDZq+W/nOTgz0J+Ssw
         fGFgGeJcIV2F3XrVsH8+cxJIALrjBBVANnt7pZ7ymIfYvk5UwY1fg8WcvYJFebbKE0Kd
         3hWmGtAj/pLaYViq0rq46CU3Z08winGTv+2dtFXhHpUlSP5hKXApE/RTRNxyi8Cmihxq
         SpAg==
X-Forwarded-Encrypted: i=1; AL+hErHK8SauFUb7HsLztBFW3iO9E79jT0DPyppu68z/rVfdHnZ3cexwxT5H4PQhwIi5klYaCimILUrvcSqj2Koa@vger.kernel.org
X-Gm-Message-State: AB4q+uHtiOH+C5FR+m/6LaKZ2U474ZkGs9H5VUZWhT5SOZh1a1XLMMQ5
	zxEFYn6nl7LlxrruIK7Xgtxx44IQp6pwWP4QwQPbiVVhRLC+zQ4iDgWJflaEIDVyhs/HapfRiHk
	4inU7ZoFN493KMzebUrdVASDuDPnqajE=
X-Gm-Gg: AZFdTZddJ+3CnWvbhnF9GYIBJ+OL9URiCPBdbwYkjIzbEleXx75kni4go78etDKpWnS
	akrjI+b+t+l6TvVCLcPAuDL2ffcRE+dR8qadGS+Cvy5SQo1lDDGG2VIGGGX01YWZ0cjo8uh1vk1
	bu9Jl3LktoMJyDQTFw7klKMtv4+YYmase0ACuD4BtWduwli2CaWRA0a017toS10u9DclwX/PHfG
	piE1HqFSN3YW80Tl9EdrAZ+uWirZJvssGQLhNefreJ3YYFAlT6dqj0RnocGIimP92536AusGpZP
	idMwOcT3Vpo9m3W0AWXLqB7W6RZ9XOSW3R8SrTyTpmXN4fOgfJ2hmrx09p8TOHohN5RNbzMrqgT
	z9/DVQojaTxFh/0irtDzFTyluwd2NSIAea7mGEVP88mgdphkLE07qzgdpRvR1lA/rM5VQJXongE
	LfHg+kUuyjR6Mx12tauEfX8GghglkOJ8Z3q5NT3B7bhgYJdUi/ZVcwT7H+m7E736MTfK6eaBvwo
	N6XtvqG3w1WNuqQHhmJZjsjbIwKK/8KYGpsYk1QaXvvLnFrec2H3jOX8gG6gVQqbG9ArvMYQIsS
	5cYcFg==
X-Received: by 2002:a05:6402:3643:b0:6d3:29dc:79e8 with SMTP id
 4fb4d7f45d1cf-6d329dc7b34mr252464a12.41.1797915158540; Mon, 21 Dec 2026
 20:52:38 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 21 Dec 2026 20:52:37 -0800
From: Coldboot48 <fpestudios48@gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <CAKtGcbnYUDf-4CTXs--XD-bOLEf_Rfszgg1kHAN27LXOYn+tJg@mail.gmail.com>
References: <CAKtGcbnYUDf-4CTXs--XD-bOLEf_Rfszgg1kHAN27LXOYn+tJg@mail.gmail.com>
Date: Mon, 21 Dec 2026 20:52:37 -0800
X-Gm-Features: Aa3M54od96ZpErwa_xxTib7R4_N84ewBUUnA4_4SA75ZSrVSdnc0hdjNLFIy35M
Message-ID: <CAKtGcbnTWgRnbR_mudb=MHxaNDn3BcWsvxLiaJGQX8xLqMDW4w@mail.gmail.com>
Subject: [PATCH 2/2] power: supply: qcom_battmgr: add OPLUS OTG VBUS quirk
To: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sebastian Reichel <sre@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

OnePlus/OPLUS SM8550 charger firmware requires the AP to set vendor
USB properties 17 (OTG AP enable) and 24 (VBUS regulator enable)
before OTG host mode works. Add a DT-gated quirk that sends property
17 when the service comes up, tracks BC_OTG_ENABLE/DISABLE
notifications and replays the last requested VBUS state after
service_up, so an early notification is not lost. Use READ_ONCE and
WRITE_ONCE for the shared state.

On a OnePlus 11 (salami), setting both properties is required for VBUS
and OTG enumeration; without the VBUS property UCSI reports host/source
but no device enumerates.

Signed-off-by: Coldboot48 <fpestudios48@gmail.com>
---
 drivers/power/supply/qcom_battmgr.c | 94 ++++++++++++++++++++++++++++-
 1 file changed, 92 insertions(+), 2 deletions(-)

diff --git a/drivers/power/supply/qcom_battmgr.c
b/drivers/power/supply/qcom_battmgr.c
index 58e238e..4f8e545 100644
--- a/drivers/power/supply/qcom_battmgr.c
+++ b/drivers/power/supply/qcom_battmgr.c
@@ -35,6 +35,8 @@ enum qcom_battmgr_variant {
 #define NOTIF_BAT_PROPERTY		0x30
 #define NOTIF_USB_PROPERTY		0x32
 #define NOTIF_WLS_PROPERTY		0x34
+#define NOTIF_OTG_ENABLE		0x50
+#define NOTIF_OTG_DISABLE		0x51
 #define NOTIF_BAT_STATUS		0x80
 #define NOTIF_BAT_INFO			0x81
 #define NOTIF_BAT_CHARGING_STATE	0x83
@@ -87,6 +89,12 @@ enum qcom_battmgr_variant {
 #define USB_ADAP_TYPE			7
 #define USB_MOISTURE_DET_EN		8
 #define USB_MOISTURE_DET_STS		9
+/*
+ * OnePlus/OPLUS SM8550 charger firmware expects these vendor USB properties
+ * before OTG host mode (VBUS output) can work.
+ */
+#define USB_OTG_AP_ENABLE		17
+#define USB_OTG_VBUS_REGULATOR_ENABLE	24

 #define BATTMGR_WLS_PROPERTY_GET	0x34
 #define BATTMGR_WLS_PROPERTY_SET	0x35
@@ -334,6 +342,12 @@ struct qcom_battmgr {

 	struct work_struct enable_work;

+	/* OPLUS OTG VBUS state requested by the charger firmware (BC_OTG_*). */
+	struct work_struct otg_work;
+	bool otg_enable;
+	/* Board that declares qcom,oplus-otg-properties in /pmic-glink. */
+	bool oplus_otg;
+
 	/*
 	 * @lock is used to prevent concurrent power supply requests to the
 	 * firmware, as it then stops responding.
@@ -1218,6 +1232,14 @@ static void qcom_battmgr_notification(struct
qcom_battmgr *battmgr,
 	case NOTIF_WLS_PROPERTY:
 		power_supply_changed(battmgr->wls_psy);
 		break;
+	case NOTIF_OTG_ENABLE:
+		WRITE_ONCE(battmgr->otg_enable, true);
+		schedule_work(&battmgr->otg_work);
+		break;
+	case NOTIF_OTG_DISABLE:
+		WRITE_ONCE(battmgr->otg_enable, false);
+		schedule_work(&battmgr->otg_work);
+		break;
 	default:
 		dev_err(battmgr->dev, "unknown notification: %#x\n", notification);
 		break;
@@ -1583,6 +1605,17 @@ static void qcom_battmgr_sm8350_callback(struct
qcom_battmgr *battmgr,
 			break;
 		}
 		break;
+	case BATTMGR_USB_PROPERTY_SET:
+		if (payload_len != sizeof(resp->intval)) {
+			dev_warn(battmgr->dev,
+				 "invalid payload length for %#x request: %zd\n",
+				 opcode, payload_len);
+			battmgr->error = -ENODATA;
+			break;
+		}
+
+		battmgr->error = le32_to_cpu(resp->intval.result);
+		break;
 	case BATTMGR_REQUEST_NOTIFICATION:
 	case BATTMGR_CHG_CTRL_LIMIT_EN:
 		battmgr->error = 0;
@@ -1611,6 +1644,25 @@ static void qcom_battmgr_callback(const void
*data, size_t len, void *priv)
 		qcom_battmgr_sm8350_callback(battmgr, data, len);
 }

+static void qcom_battmgr_otg_worker(struct work_struct *work)
+{
+	struct qcom_battmgr *battmgr = container_of(work, struct
qcom_battmgr, otg_work);
+	bool enable = READ_ONCE(battmgr->otg_enable);
+	int ret;
+
+	if (!battmgr->oplus_otg || !READ_ONCE(battmgr->service_up))
+		return;
+
+	mutex_lock(&battmgr->lock);
+	ret = qcom_battmgr_request_property(battmgr, BATTMGR_USB_PROPERTY_SET,
+					    USB_OTG_VBUS_REGULATOR_ENABLE,
+					    enable ? 1 : 0);
+	mutex_unlock(&battmgr->lock);
+	if (ret)
+		dev_warn(battmgr->dev, "failed to %s OTG VBUS: %d\n",
+			 enable ? "enable" : "disable", ret);
+}
+
 static void qcom_battmgr_enable_worker(struct work_struct *work)
 {
 	struct qcom_battmgr *battmgr = container_of(work, struct
qcom_battmgr, enable_work);
@@ -1624,6 +1676,33 @@ static void qcom_battmgr_enable_worker(struct
work_struct *work)
 	ret = qcom_battmgr_request(battmgr, &req, sizeof(req));
 	if (ret)
 		dev_err(battmgr->dev, "failed to request power notifications\n");
+
+	if (battmgr->oplus_otg) {
+		/*
+		 * OPLUS firmware requires the AP-side OTG enable property before
+		 * it reports an attached OTG adapter through UCSI.
+		 */
+		mutex_lock(&battmgr->lock);
+		ret = qcom_battmgr_request_property(battmgr, BATTMGR_USB_PROPERTY_SET,
+						    USB_OTG_AP_ENABLE, 1);
+		mutex_unlock(&battmgr->lock);
+		if (ret)
+			dev_warn(battmgr->dev, "failed to enable OTG AP: %d\n", ret);
+	}
+
+	if (battmgr->oplus_otg) {
+		/*
+		 * A BC_OTG_ENABLE/DISABLE notification may have arrived before
+		 * the service was up; replay the last requested VBUS state.
+		 */
+		mutex_lock(&battmgr->lock);
+		ret = qcom_battmgr_request_property(battmgr, BATTMGR_USB_PROPERTY_SET,
+						    USB_OTG_VBUS_REGULATOR_ENABLE,
+						    READ_ONCE(battmgr->otg_enable) ? 1 : 0);
+		mutex_unlock(&battmgr->lock);
+		if (ret)
+			dev_warn(battmgr->dev, "failed to replay OTG VBUS: %d\n", ret);
+	}
 }

 static void qcom_battmgr_pdr_notify(void *priv, int state)
@@ -1631,10 +1710,10 @@ static void qcom_battmgr_pdr_notify(void
*priv, int state)
 	struct qcom_battmgr *battmgr = priv;

 	if (state == SERVREG_SERVICE_STATE_UP) {
-		battmgr->service_up = true;
+		WRITE_ONCE(battmgr->service_up, true);
 		schedule_work(&battmgr->enable_work);
 	} else {
-		battmgr->service_up = false;
+		WRITE_ONCE(battmgr->service_up, false);
 	}
 }

@@ -1667,6 +1746,12 @@ static int qcom_battmgr_probe(struct
auxiliary_device *adev,
 		return -ENOMEM;

 	battmgr->dev = dev;
+	/*
+	 * OPLUS quirk (only boards that declare it in /pmic-glink): the charger
+	 * firmware requires USB properties 17/24 for OTG host mode to work.
+	 */
+	battmgr->oplus_otg = device_property_read_bool(dev->parent,
+						       "qcom,oplus-otg-properties");

 	psy_cfg.drv_data = battmgr;
 	psy_cfg.fwnode = dev_fwnode(&adev->dev);
@@ -1743,6 +1828,11 @@ static int qcom_battmgr_probe(struct
auxiliary_device *adev,
 	if (ret)
 		return ret;

+	ret = devm_work_autocancel(dev, &battmgr->otg_work,
+				   qcom_battmgr_otg_worker);
+	if (ret)
+		return ret;
+
 	battmgr->client = devm_pmic_glink_client_alloc(dev, PMIC_GLINK_OWNER_BATTMGR,
 						       qcom_battmgr_callback,
 						       qcom_battmgr_pdr_notify,
-- 
2.56.1
