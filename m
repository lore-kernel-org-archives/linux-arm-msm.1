Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798765206;
	b=UhFatNLUQvBDxRHUho12QQwIQyDjgv2y8qfRNBY/czmQaykkNztSH9qzKhI4WGNVTunp
	 +ldyjLUm9hIBDDyFcfB4XsE7jiOhF02Cgh3aQvmIx1oSG2fVj1ct4ErhLQ9KgzvlvZ9BL
	 tPUwFY9pfpdrGkR5BBKzj9ImJ3okyH2m0cmH/5I20Tx+OV49O00wUm9INCCs/B9AoG4is
	 Xc6ZSBqg2vvTyeZ1efa7CULn8vS3uvDgBrwvw3ehq0wHovAP1ihIAxxkgd6EY4kgj7mGF
	 rJzrNeYuypTTRhhSx7IQmrgwVMlaIv2cIa/83lst8ijffbP2NTLteYn/Z9MXagQn+OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798765206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=lt5sGvasKCRnwJDitTdx9yw9wSWD4Sk/UPd7RP5IQVg=;
	b=hZ5zmItCVIhMmkKZZBkNuD44tiYBNqENIAZTzdeV/cZpSsSJiHjJHGdiZsl6nC59uF6D
	 z09nGwcxXQRUUtgMGQhx1Y3l8rq0FHI/8zMazePeU0awvy4jiXNpGjMHRhpX69Ixoq+iw
	 /sdjHVHAc7HMOjpNJwrrYNHnStQBfkFqsdqoa+W5imVW3QnzFHKa7T9du4mHb31KeqOCJ
	 0IQLI5DvCS/me5mCst2uepNmtxFFcEBdE0si9FyiFM7Oba+v/LYauIP1MoFT6jYoPEPMc
	 Jap35aYb087tugl1Bqb67Z9ZxCThZ36J2MM9RccHJudGmeK9ZeK3+kgY/u++AdGAlOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aKY9ReAQ;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0793A606A684
	for <linux-arm-msm@vger.kernel.org>; Fri,  1 Jan 2027 01:00:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0793A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aKY9ReAQ
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bf49fea8a8so5709865e9.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 17:00:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798765204; x=1799370004; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lt5sGvasKCRnwJDitTdx9yw9wSWD4Sk/UPd7RP5IQVg=;
        b=aKY9ReAQmqjIiUa1y3CgFkt5S8/C2itKhW/r/5G8OeJGShVqQUNOkW/+WtTgJfbxhQ
         gVDMtNTWXC84WivFAatqtC3y5hIA7sp+dT6XJ7h0xGSRWN5Wb9AZ1YRKZfZtoangPSIr
         ZBPUZ9qbMESGNszWST6GNUWFEDQzKSLuvyeP13Rny1qmcw9aqd713YLdEB2d+AqLXVqL
         h8JJqHCrCG/NT7EzZw6nMUmsT0LshV/YVkLCShwMH5YJYxGgtdk0Ux8SFah+vr3lhmWz
         /h9cz7t9sennW/gDaA+LwkvIJsUGps4+auVldrucG8VzS6zo/PU/oRwk2IX7SyOFT3It
         HFUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798765204; x=1799370004;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lt5sGvasKCRnwJDitTdx9yw9wSWD4Sk/UPd7RP5IQVg=;
        b=IOnOXBLdUwt9Ayz5M0nWZlrE1iIMb+a1SDsJbF3wJaaviA/eA1V0LJ2B2OuLr0RLFL
         gOcJ26Qb9s1UguaCjPN+lsWTyb0Rl7LZlYIrTTDtFrdTPCIhNQwnACLLOqMcLOqkmsyu
         Z9PlEgVeWOBF2j+x7//imoTMwa6tmXK4kwNagctGF/JJHnQ7xuft8Xlfz97BCCjd4WBr
         BrkyHpHMqxDl8qNLzy+1iEdj0HmRa3Z7dYzXL+tJGdW3ghK1JE3NBRuWiOzgz8NatxFS
         TImATOCALG9FpLd/RP8NpZAP3V5F2TgBJY7Imk/04ExlE+7rYA76LX+t3425eD6jrb81
         +mEQ==
X-Gm-Message-State: AB4q+uEBj+G5PeQp4KerBjuPJCrx9mKRy4z5C5zXIwQde9DPmQ63Za94
	ZG//poI0y0v728FrhIzLLkK7tTu6s4/E6viPme9vkpTUGclGS0KpVuhg
X-Gm-Gg: AZFdTZdJW+HPH7/8vzvL7UuwDe8PVViJNGbdrZTDsUMn6+LrHhHQj5rblNea6cuYMrM
	2qGoLflNT2V9JcYMPwWz9iIZTE14GRkjF8BoayxbVa8i0HW/u9dAiRb1dYprmKxy8oGfRkbte1z
	oSW2NPYB0/CcI0K1kjQiNo5KTCCRjwUBFX0sdFL7nIJGF3DQiuWr0lMb8SyhV3bAv0HmsQTeBnE
	TuzbzrLQTUdZpgHbrfbjVpaNjZmM9kXnvVhrLAxDldXR5Fd2b/Gscgv2UUgDRd62dFlOLCxWQ0t
	Vyg7rqQzKpEtVuKJfyqujuiDm1VXAAoId53r+9rMxEBHcAfCEXUSAwCb9PoJQR/wotW6HWr6F2v
	m8ePNDG9TuY205buJ2FSuyV+616mgytuHRSBplVW12j2fjsZtlX1EkjG+HQhtXod+327bD7Ac0p
	VJV1xlexwkIdsXyfkNytp6KnoRHjxLBpxcsO5vn9UZntNZ0uXUaGpmGTG4j4xvVV88n30PnlHoe
	oIdwpWVFMSgj+ctB9G1yY8fqhApYYiRLwm+lhjkF7yb5fwNVi2+lflaGXL5jxtbS6fu1ckBU02K
	ZfyQmMVDe2kuympFUpxugAxEQ3drBa1Q8GgQC7h6eS4xO764JeyNgN80QihCXQ==
X-Received: by 2002:a05:600c:8b17:b0:4bd:7fd6:e23d with SMTP id 5b1f17b1804b1-4bdcf88fadamr505632355e9.4.1798765203868;
        Thu, 31 Dec 2026 17:00:03 -0800 (PST)
Received: from localhost.localdomain ([94.252.74.13])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm1202828165e9.2.2026.12.31.17.00.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 17:00:03 -0800 (PST)
From: Oleg Keri <okerixx@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	"Bryan O'Donoghue" <bryan.odonoghue@linaro.org>
Cc: linux-arm-msm@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	oe-kbuild-all@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	kernel test robot <lkp@intel.com>
Subject: [PATCH] platform/arm64: lenovo-yoga-slim7x-gen11-ec: add __must_hold() annotations
Date: Fri,  1 Jan 2027 01:59:54 +0100
Message-ID: <20270101005954.307198-1-okerixx@gmail.com>
X-Mailer: git-send-email 2.56.1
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

slim7x11_ec_command() and the helpers built on it run with ec->lock
held. Annotate them with __must_hold() so that the compiler can check the
callers, as must_hold.cocci asks.

No functional change.

Fixes: f6f1e70a9d24 ("platform/arm64: add Lenovo Yoga Slim 7x Gen 11 EC driver")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261231223132.H9vkHgG0-lkp@intel.com/
Signed-off-by: Oleg Keri <okerixx@gmail.com>
---
 drivers/platform/arm64/lenovo-yoga-slim7x-gen11-ec.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/platform/arm64/lenovo-yoga-slim7x-gen11-ec.c b/drivers/platform/arm64/lenovo-yoga-slim7x-gen11-ec.c
index 2db46fbf1f75..306bd4c9b9a2 100644
--- a/drivers/platform/arm64/lenovo-yoga-slim7x-gen11-ec.c
+++ b/drivers/platform/arm64/lenovo-yoga-slim7x-gen11-ec.c
@@ -69,6 +69,7 @@ struct slim7x11_ec {
 
 static int slim7x11_ec_command(struct slim7x11_ec *ec, u8 cmd, u8 arg0, u8 arg1,
 			       u8 resp[SLIM7X11_EC_RESP_LEN])
+	__must_hold(&ec->lock)
 {
 	u8 req[SLIM7X11_EC_REQ_LEN] = { cmd, arg0, arg1 };
 	int ret;
@@ -92,6 +93,7 @@ static int slim7x11_ec_command(struct slim7x11_ec *ec, u8 cmd, u8 arg0, u8 arg1,
 }
 
 static int slim7x11_ec_ram_read(struct slim7x11_ec *ec, u8 addr, u8 *val)
+	__must_hold(&ec->lock)
 {
 	u8 resp[SLIM7X11_EC_RESP_LEN];
 	int ret;
@@ -105,6 +107,7 @@ static int slim7x11_ec_ram_read(struct slim7x11_ec *ec, u8 addr, u8 *val)
 }
 
 static int slim7x11_ec_ram_write(struct slim7x11_ec *ec, u8 addr, u8 val)
+	__must_hold(&ec->lock)
 {
 	u8 resp[SLIM7X11_EC_RESP_LEN];
 
@@ -112,6 +115,7 @@ static int slim7x11_ec_ram_write(struct slim7x11_ec *ec, u8 addr, u8 val)
 }
 
 static int slim7x11_ec_fan_read(struct slim7x11_ec *ec, long *rpm)
+	__must_hold(&ec->lock)
 {
 	u8 resp[SLIM7X11_EC_RESP_LEN];
 	int ret;
@@ -211,6 +215,7 @@ static enum led_brightness slim7x11_ec_kbd_led_get(struct led_classdev *led)
 }
 
 static int slim7x11_ec_kbd_led_level(struct slim7x11_ec *ec, u8 level, u8 *old)
+	__must_hold(&ec->lock)
 {
 	u8 raw;
 	int ret;
@@ -294,6 +299,7 @@ static const struct hwmon_chip_info slim7x11_ec_chip_info = {
 };
 
 static int slim7x11_ec_fn_lock_toggle(struct slim7x11_ec *ec)
+	__must_hold(&ec->lock)
 {
 	u8 raw;
 	int ret;

base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.56.1

