Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798012768;
	b=vuvtaS5vsWFD1nLTLPSagC4mWWXPP+F/FTEixiCB75o906zcgphQhBRPtns4SyRiux4o
	 56rHz7ZA2yO/pNErAnTckqVFjxygL+cVuaZoYzI+BA3GVHlyMcyusRIqcSlJoneI/tvPf
	 2dmSoSn0+39x0ZWu+ia8ytXHQrwFb+u+FYkOExmOBrXUUH+gzQgeWCW6X/x8vIOVlZBR+
	 FoAggUJjiBrOof30WHnJ7ibpW6fpsqdjA7g66kF/FrrtBpfYi4wIyoHTtZNdY9zw8hvRv
	 4cv0wrBk/lYmsrJlsq99s4lXM7weEHCWKe1iebcTQBQ1SiZUjFkXhhWFMhpX+SOPh9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=wFYXbxsJUsHm9Xik/RZqpUauBMq6pDf9Er1q5JfFZ9c=;
	b=u9HWx5wQbbUbQuUP6wMrNjKlS6zuYiUkxQzz5jMc0OAm2xwlI7G2dDIlM6+BObCmYU+F
	 W2EDuwa4Ris5QxxqwLr1Kr+zpWahepjh2n66TYXLJxQpPuOcvYrpyqn+F3dKaICrhOfHN
	 dr1CqGt1lfOJ6UvwjotsXTU0//ogFi05leeFQ+udklf477Oeb0coESb8pRqKkF+OfYwnl
	 W47kmBChs1p01BubKro0RiWOV6z7ZjQQfqEXVquA+YEiU9RUbS5DtEgebSPopE+HfiQsS
	 ryVvMTsHuue4U3B4J751+60U2P+GON6tUO3kLL2VVlnmGVg5KWy/AOEbomYy5i+HuyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AuPv2HrK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0584606A682
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 07:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0584606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AuPv2HrK
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso1818605a12.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 23:59:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798012766; cv=none;
        d=google.com; s=arc-20260327;
        b=o3W603AoyCICOCSZCsA0DCHJx7LgsFK5U/61+O0yQXgIyPZ/SrH1IZHQB0/rChynsN
         Tmgo5a7/RaLMyuqurw7+PQ+YBIlWrEokymhCOMn86+NMKCSH9ujOtFJ/hSfwUPXF5CK1
         EpQs3k+frRepuXvxmi6L3HFXfa3rPH8xqzU0ef8cKBioEX/h07SW/dBu8EEfIpFZZxzp
         Sh7Kee79cnQXmF/Rr8jJjxMJoDowQnxtbQpSzVNMy8G20YcOtth/exQTCO1S1mXVsyJi
         lxPglfZDGOXXsgK2XG9a18xeibx8ozsuKenTRlsHs/vbovMpKBcUORySdzplbQP4AlIN
         ivVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=wFYXbxsJUsHm9Xik/RZqpUauBMq6pDf9Er1q5JfFZ9c=;
        fh=sOv1UqwzCLs+jNux5Y24hgFP62IOnzvkYGfkFaBJvhw=;
        b=A60p4rSKosR6miDfLm7wXI/jWVUOcijBGPIaVvYaldZCI6p4v2DFfgpEh21h3Xc/U3
         4rR02Gk2PXv8TkE7VQp0QrOwLHIzXin5wYk9/ISqQmDIIlrMbvbwzV+UzDpkwPAQWXAB
         0VIBQiQ3QDJlCnQBogOGXtnIPqwQZO/q/LSKifU3R0Zy1isNJPKk2+bMqzaCYbiRPyFJ
         OKopbEkD3UDGOUMU26ojx3f6ZsQ0cVDYAcNnHtzRuCkBSa8FletjysnCqgKgwoDzjHnK
         6iBDKkQJfCKK7Zq8WTi0eGHdFc32J5BzcbofS+1xq/s2TmAtSl27muqV1bPo7ZXYEBwM
         zqEw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798012766; x=1798617566; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wFYXbxsJUsHm9Xik/RZqpUauBMq6pDf9Er1q5JfFZ9c=;
        b=AuPv2HrKVe1ecZCJO2ebcm/rdOqZ70rVLnbN52HAIQsu5Aw7Q6GncbGCS6ZzD2MfpN
         3MFS5/uqB0SMoiznMmLjuYcn7QoxXBpYo1DzUrM76zIzzI5M64PHWmyqtnMUTdyYz9jw
         mza5MucYRZS0a5cF5Tl+8XOR5Vig4od7O4qyOA10fM4E/7CXiYds3AOwyaHL8+YwHCzD
         +kDiDGIO3vVYfOon8ZMg5wkM1BVxweiFUv+qWGz1CuN+flVvoJ2e/cb09b+S2neghB/u
         lgUsJ48rnNnPuskRPvuDitNSz4EDYwm15MfwBE3XK3yx6nQ5AeODRRy2LTU0Yjm95gXZ
         ZX5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798012766; x=1798617566;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wFYXbxsJUsHm9Xik/RZqpUauBMq6pDf9Er1q5JfFZ9c=;
        b=d2usG2wVR5+iEQAu/jJaG9jM3uMJJ92uoBkJqOV3TyPOekIWb775qdx6uANVC0FW78
         KB0zxrcHyz44BU5aYrALQ6fX0r7VVqeKbg/fmDmOUcRX86dF0MM2W6eRLTsLBG4tgFy0
         gqOMBFUH/K1D0bffFTVbrIC6VL3OBi4v2liQX91yJeNzvp26CjDaWYLD5SS5wJLWmXhZ
         j4ROrHXEFUXOQg/rxvGrUTbhWRyUYGpaRLL+pDPfCPz2ZEmS2Q3CaLdx+ULTgI3VY2Xr
         MmZxECn+sIAFyk0RzeXoPhU7VIuoTmXJO3bRbpkmnNSkzynRBhskZ5EgHLOS91GozXJf
         o5hQ==
X-Forwarded-Encrypted: i=1; AL+hErFAJQzOXZPqaudLFsGrBGqxcCOQ17MYlHmGnxdapsRn0uP2GaTJjdZjnIHoX0o0OJVL3h3V7H5tqq9k5EfX@vger.kernel.org
X-Gm-Message-State: AB4q+uHTKTSAkgr0qQbda6fLdgIIt4vDTh12WvfxPSNHtLstPiMY3Vl+
	5FY+tHZJhLpkWvn5xgKWAm3kQ/FqFL2gceAHatOjvwaEFrelyE0CnCK8ypMgTiSvGpjqBfiDLlA
	lGmTaprUtkec37DM24/rTc0hXuLIyLsw=
X-Gm-Gg: AZFdTZfqYPLkIzRC5zPlAU/epvy0FYQLwZhKTzfjqEfj5u9JDF2E6lEaVMN3wDN7May
	Tt0+FcOoeC5WO4g4v7fXeOcfbObNgdxg+TH0vu8qcmqS1O8EdTnYUFwmL1mQK8bd1mUeexAOMYm
	akaxeuNxLONd3lmM+QlQyrkTXvLlhaQ9fHIuau62TnNg9f+XA3vHdyDLQz2/OwjSVyT52J0nKCQ
	6tt/MTCr35/t62Eo/9ptvBOPNGQcEl17dYqZcuPdWwKFOK/4+R6JX1hOK7lD4GirVmwMwSCaVLD
	99wwQpqEbB0kAECyPQbD0jZGH/zr65bTlSS3Z6ehTjGr6HGLOI017gR8IdNy8cyWZ9FkKxfkvra
	FakMyjI1B5NeVOHZnbeXc1a/8B7G3kmF4GmfW2sZmHBbv0evihVZ7V36Byabye2AmfNq2gOHpXt
	BA4v/wzasHxjma/WTnUav9lE3QZTzC2j908M6m8D5iwTBbPEcnEUcx1Z5tc4asnxPbe90PoqBAR
	7OcH0QhRZTEVwKOpWrdNaoroHbLG8lSjrcIN0hUwShgcfgEZZ4VXQepGjvCzIpIS4e5JpOPdbuf
	1TZpSMH7r9tTb/kaZy3ajPn4/Lk=
X-Received: by 2002:a05:6402:254d:b0:6d4:6572:501 with SMTP id
 4fb4d7f45d1cf-6d465814b84mr870136a12.39.1798012765768; Tue, 22 Dec 2026
 23:59:25 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 23 Dec 2026 16:59:25 +0900
From: Coldboot48 <fpestudios48@gmail.com>
In-Reply-To: <CAKtGcbngxnS2k73hFMZHUgFivpVanCuvx8+680tQrdMogqEkCQ@mail.gmail.com>
References: <CAKtGcbngxnS2k73hFMZHUgFivpVanCuvx8+680tQrdMogqEkCQ@mail.gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 16:59:25 +0900
X-Gm-Features: Aa3M54q6HZp1T2NTw_iV0Y3DoH0Cwu-8PSO2wSqIu39dNkwRWM0ZezV3NW5ZwJU
Message-ID: <CAKtGcbkZoZP6sDfHC0ehctmyQjCBgpDBCB_0_K18O+B=dVHRDQ@mail.gmail.com>
Subject: [PATCH v3 2/2] power: supply: qcom_battmgr: add OPLUS OTG VBUS quirk
To: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sebastian Reichel <sre@kernel.org>
Cc: Aditya Choudhury <mail@inferno0230.in>, Abel Vesa <abelvesa@kernel.org>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

OnePlus/OPLUS SM8550 charger firmware requires the AP to set vendor USB
properties 17 (OTG AP enable) and 24 (VBUS regulator enable) before OTG
host mode works. Add a quirk selected by the board-specific
"oneplus,salami-pmic-glink" compatible that sends property 17 when the
service comes up, tracks BC_OTG_ENABLE/DISABLE notifications and replays
the last requested VBUS state after service_up, so an early notification
is not lost. Use READ_ONCE/WRITE_ONCE for the shared state.

Signed-off-by: Coldboot48 <fpestudios48@gmail.com>
---
 drivers/power/supply/qcom_battmgr.c | 80 ++++++++++++++++++++++++++++-
 1 file changed, 78 insertions(+), 2 deletions(-)

diff --git a/drivers/power/supply/qcom_battmgr.c
b/drivers/power/supply/qcom_battmgr.c
index 9015e73..19092f8 100644
--- a/drivers/power/supply/qcom_battmgr.c
+++ b/drivers/power/supply/qcom_battmgr.c
@@ -89,6 +89,17 @@ enum qcom_battmgr_variant {
 #define USB_MOISTURE_DET_STS		9
 #define USB_TEMP			10

+/*
+ * OnePlus/OPLUS SM8550 charger firmware expects these vendor USB properties
+ * before OTG host mode (VBUS output) can work.
+ */
+#define USB_OTG_AP_ENABLE		17
+#define USB_OTG_VBUS_REGULATOR_ENABLE	24
+
+/* OPLUS charger notifications (values from oplus_battery_sm8550.h). */
+#define NOTIF_OTG_ENABLE		0x50
+#define NOTIF_OTG_DISABLE		0x51
+
 #define BATTMGR_WLS_PROPERTY_GET	0x34
 #define BATTMGR_WLS_PROPERTY_SET	0x35
 #define WLS_ONLINE			0
@@ -336,6 +347,11 @@ struct qcom_battmgr {

 	struct work_struct enable_work;

+	/* OPLUS OTG VBUS state requested by the charger firmware (BC_OTG_*). */
+	struct work_struct otg_work;
+	bool otg_enable;
+	bool oplus_otg;
+
 	/*
 	 * @lock is used to prevent concurrent power supply requests to the
 	 * firmware, as it then stops responding.
@@ -1333,6 +1349,14 @@ static void qcom_battmgr_notification(struct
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
@@ -1739,6 +1763,25 @@ static void qcom_battmgr_callback(const void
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
@@ -1754,6 +1797,31 @@ static void qcom_battmgr_enable_worker(struct
work_struct *work)
 	mutex_unlock(&battmgr->lock);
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
+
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

 static void qcom_battmgr_release_client(void *data)
@@ -1761,6 +1829,7 @@ static void qcom_battmgr_release_client(void *data)
 	struct qcom_battmgr *battmgr = data;

 	disable_work_sync(&battmgr->enable_work);
+	disable_work_sync(&battmgr->otg_work);

 	mutex_lock(&battmgr->lock);
 	battmgr->client_gone = true;
@@ -1772,10 +1841,10 @@ static void qcom_battmgr_pdr_notify(void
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

@@ -1809,6 +1878,12 @@ static int qcom_battmgr_probe(struct
auxiliary_device *adev,
 		return -ENOMEM;

 	battmgr->dev = dev;
+	/*
+	 * OPLUS quirk (board-specific compatible): the charger firmware requires
+	 * USB properties 17/24 for OTG host mode to work.
+	 */
+	battmgr->oplus_otg = device_is_compatible(dev->parent,
+						  "oneplus,salami-pmic-glink");

 	psy_cfg.drv_data = battmgr;
 	psy_cfg.fwnode = dev_fwnode(&adev->dev);
@@ -1819,6 +1894,7 @@ static int qcom_battmgr_probe(struct
auxiliary_device *adev,
 	psy_cfg_supply.num_supplicants = 1;

 	INIT_WORK(&battmgr->enable_work, qcom_battmgr_enable_worker);
+	INIT_WORK(&battmgr->otg_work, qcom_battmgr_otg_worker);
 	mutex_init(&battmgr->lock);
 	init_completion(&battmgr->ack);

-- 
2.56.1
