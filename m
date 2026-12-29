Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571149;
	b=S9JpFAwHdm3MEBBiyGf1PnCla0v0K33x5Xncx/CJSt1ByapjSTeEM6jtlB7EWsmy5ZLg
	 n6eg+FSKakloy7UKXse4OilOJmrSLh1fBokNO4V9d56qyhLqfJxqNWJF6ZNoe8NwtjdeH
	 ipc/lYgY2dTyQQe2Rjhsz8U1MOoVv1EoF5/xmNCyfCMqFUiCjMUYqewsjgymCT3EOyg4l
	 OZLpop8JcqxYqlq0ZFYj7JDj+ruvI4X+Hh0Uvzn35sys6jjGGF4K9CZkOUYdq+mfGsykD
	 Q1R3CKVsWOAOBrXjxCQPtntANlvQ32l05xSn217NaqQvoSslXzIp2w4dwkOkMSj+CaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=R1SRhtGtB0QFU2EQZZbftHJl3QeUxFemiW16NEZVeJE=;
	b=f0srj91xDWUR1He9tibxd66OgFddW5zQP7iBnkjnAE54VDo8mmAlMj2Hb1Y+XMKeABDl
	 zabNm5b0zak9uDGaPGv2QbZ0pwo+ZEl78rhKfzjRcUQsAHQ8ha9eeKLgZLQ1cziCETcxo
	 /2Ypa7pYY4rkZnBSTnGw2MZ2but1wxLLmdSuruwwqmU6ADUtQlhMdHOIJxGu9WfJvyrp/
	 lOxb3S5dCoWVj0NQyaNYc8f5WzYLF/yHiMqsQLO4tiY0jmEnXUhikIOQbwu5szvpsiqQp
	 0/cmJOAym52/9mzMioDL8W1a40/rEMFdAKUy2aA0LuZfsmd2b2c17aTsJ3HcCNpfHGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TXf8yePi;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA678606A682
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 19:05:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA678606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TXf8yePi
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so42826165e9.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 11:05:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798571147; x=1799175947; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R1SRhtGtB0QFU2EQZZbftHJl3QeUxFemiW16NEZVeJE=;
        b=TXf8yePiFDAM4ffCYQwIkkWZta0ovq862VxMv2DhwRArLjYzWWV1kJokVOG8xwwpOb
         ZRQotHCRIyGYQV+DIFqIopzphJuMjkc73YvN3ncPNPvcKCg1MjIyGFqre1QMRpYoSygx
         j8BchNVLHP26f+ckRkiwh3reMqTIjtwxrrjB/hyk4fJTj0mpQsLHbiDwrWxP5cPvqnxG
         nBiQ3e2p/Tn2npg/BhFYT43kqxX0FGUGKlsR5qBQsDwYHpZmB5G+v4detNgHn3sg9+b+
         W2lathgrhgwRg1GiacRrJ7whf9nFqHaV3Qkg8udeLu4e9ZdK5znG513XqHQYr3YeYZd6
         NNaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798571147; x=1799175947;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R1SRhtGtB0QFU2EQZZbftHJl3QeUxFemiW16NEZVeJE=;
        b=lh2mTf0C5XFxHQsfLLAOXRWWc9XfUHZKD0xtgivEdjrmuy88+n73ZNMc52vHzkDc2Q
         Yla1RmEyhgG2KaFQjRFq+qbXRUiqz7aQq6nuzhMpeuu+3xgCTVPGnnDza6aJ9BPkKHa9
         X9n79m27bPFB+pk3dOy0/+PGH5giMJSBNe1ooG+fZq4U2QDeIVnfWykU1x7whGnCaAwb
         gIrI8fSVHERPi5ul8tR7cQGeyeb7vaiYaiabROZzdVQMpOu1NfpV7c1dVZyHOO6JtYVJ
         ZatVNAm0olspZO7TzgMfkUaA9jG9dl/sKZvrPRebo+xn9dRv9oj5mfrNJmk0g+Aibmp3
         4H9Q==
X-Gm-Message-State: AB4q+uGMitORPuzSm5wm3qeKtZzI9PzerZyCAJJxK1n+Y5wULWZQ8W6D
	LO5KL1yCTy6CX2EcLbo6JaRzr1VgY3Aqbaq0ZVyk/FiC563CEiMYG4bh
X-Gm-Gg: AZFdTZcXdBrXFK1EmjCEv6TT0KV1mT45Co8Qt0W/vRxow9WroLzG0wx9nn0cy07DZv3
	w15+HvA+MJjlzmJ8kB4XaPecpKBcJ2p0JckVi5OFlDvKk6BUQAaHLD4BkhO01M7BT0wSEr30DdB
	cjjRRWBtxx5JFMmCtjxeGhCjJaV/8TKUZ6ounsOVE5lbEOb6zCo8466W2Q96lJ74R7JdYXxxbrq
	rHVuQeRR6/dIwEv+0cWoy3CRRdfXNNAFCxvQOuz7lSTljjx5r1nCtSe4k6tddVkgnpbQMTzlm5X
	qTVdnuAXafX7oVrCwcN5lRGddrualSlASIarIZ66DkSu/EmS6z+FLuG4IBnoq4wYZTcfDRGAaKl
	5sW6EoF8VAOkZixY15SWZ7z0j4qzNOIeID3UWfOJxgjS8L05Xsp/5HqO1u1qbcprHng83qSjgt3
	1wcvReJA3k6NJZ6IU5C6tLaglsgqdkZTXu0GpW+7fgjpEpvwc81WkD3h1foR6t7gd/XaFYzzG1l
	O6u/qTHc+7UawBNrm2UmixZ6PKANxMMbwHK38w2pnDny3HeywXAJfvzjMDliE7pQROLBdATK2+8
	lPbPjoxamVSBmbLY50p42jON4dyXcBONP8kZawVsHnMjrHf7EpML1sHSOgMBoylE9k3PZy4w/Uj
	IT2P6XHI1S6v/Jg==
X-Received: by 2002:a05:600c:3b8b:b0:4bc:39e5:cdd1 with SMTP id 5b1f17b1804b1-4bdcf8913cdmr360799655e9.5.1798571147021;
        Tue, 29 Dec 2026 11:05:47 -0800 (PST)
Received: from roman (089144216011.atnat0025.highway.a1.net. [89.144.216.11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a588sm34644071f8f.5.2026.12.29.11.05.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:05:46 -0800 (PST)
From: Roman Stingler <roman.stingler@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	linux-sound@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Roman Stingler <roman.stingler@gmail.com>,
	Volodymyr Patuta <fiplox@users.noreply.github.com>
Subject: [PATCH v3] ASoC: codecs: lpass-rx-macro: apply compander switch to live path
Date: Tue, 29 Dec 2026 20:05:20 +0100
Message-ID: <20261229190520.45686-1-roman.stingler@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261223170757.89261-1-roman.stingler@gmail.com>
References: <20261220191437.165424-1-roman.stingler@gmail.com> <sashiko-outbox-280641@kernel.org> <20261223170757.89261-1-roman.stingler@gmail.com>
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

RX_COMP1 Switch / RX_COMP2 Switch only stored rx->comp_enabled[].
The hardware compander is programmed in rx_macro_config_compander()
on DAPM PRE_PMU/POST_PMD, so toggling either switch on an already
powered HPH path had no effect until the next power cycle.

Make the switch take effect on a powered path: when the requested
value differs and main_clk_users[comp] > 0, program the live
compander under the DAPM mutex (the lock under which
rx_macro_enable_interp_clk() maintains main_clk_users[]), reusing
the existing DAPM sequences:
- enable: load coefficients, then config_compander(PRE_PMU)
  (clock on, soft reset, COMP_EN=1)
- disable: new rx_macro_compander_disable() helper extracted from
  the POST_PMD path (halt, COMP_EN=0, clock off, halt released)

When the path is down the flag is still only recorded, as before.

Validate the requested value is 0 or 1 before using it, since
CONFIG_SND_CTL_INPUT_VALIDATION can be disabled and raw userspace
long values would otherwise reach the live enable/disable path.
An out-of-range value like 2 would reload coefficients and pulse
soft reset without halting; 1L << 32 on 64-bit would truncate to
0 and disable the live compander. Return -EINVAL for those.

Return 1 when the switch value changes and 0 when it is unchanged,
so the ALSA control put callback reports the change and mixer
clients receive the update notification.

This also lets userspace disable the companders as a workaround
for a latch seen on the ASUS Zenbook A16 (UX3607OA, WCD9378):
under fast level swings one HPH channel goes quiet and the other
loud until the path powers down. With the companders genuinely
disabled (COMP_EN=0) the output stays balanced.

Tested on Zenbook A16 with a pumped-tone reproducer (rapid
amplitude swings at constant volume): companders on latches,
toggling off on the live stream stays balanced, toggling back
on latches again. Also confirmed on a second unit with the patch
built into the kernel.

Tested-by: Volodymyr Patuta <fiplox@users.noreply.github.com>
Signed-off-by: Roman Stingler <roman.stingler@gmail.com>
---
Changes in v3:
- Return 1 when the switch value changes and 0 when unchanged, as the ALSA
  control put callback requires, so mixer clients see the live update.
- Link to v2: https://lore.kernel.org/linux-sound/20261223170757.89261-1-roman.stingler@gmail.com/
- Link to Sashiko review of v1: https://lore.kernel.org/linux-sound/sashiko-outbox-280641@kernel.org/
- Link to omarchy-pkgs PR #6212: https://github.com/omacom/omarchy-pkgs/pull/6212

Changes in v2:
- Validate ucontrol->value.integer.value[0] is 0 or 1 before using it and
  return -EINVAL otherwise, so raw userspace values cannot drive the live
  enable/disable path when CONFIG_SND_CTL_INPUT_VALIDATION is disabled.
  Noted by sashiko-bot in review of v1.
- Move multi-line comment openers to their own lines for checkpatch.
- Link to v1: https://lore.kernel.org/linux-sound/20261220191437.165424-1-roman.stingler@gmail.com/
---
diff --git a/sound/soc/codecs/lpass-rx-macro.c b/sound/soc/codecs/lpass-rx-macro.c
--- a/sound/soc/codecs/lpass-rx-macro.c
+++ b/sound/soc/codecs/lpass-rx-macro.c
@@ -2165,6 +2165,19 @@
 	return 0;
 }
 
+static void rx_macro_compander_disable(struct snd_soc_component *component,
+				       struct rx_macro *rx, int comp)
+{
+	snd_soc_component_write_field(component, CDC_RX_COMPANDERn_CTL0(comp),
+				      CDC_RX_COMPANDERn_HALT_MASK, 0x1);
+	snd_soc_component_write_field(component, CDC_RX_RXn_RX_PATH_CFG0(rx, comp),
+				      CDC_RX_RXn_COMP_EN_MASK, 0x0);
+	snd_soc_component_write_field(component, CDC_RX_COMPANDERn_CTL0(comp),
+				      CDC_RX_COMPANDERn_CLK_EN_MASK, 0x0);
+	snd_soc_component_write_field(component, CDC_RX_COMPANDERn_CTL0(comp),
+				      CDC_RX_COMPANDERn_HALT_MASK, 0x0);
+}
+
 static int rx_macro_config_compander(struct snd_soc_component *component,
 				struct rx_macro *rx,
 				int comp, int event)
@@ -2207,16 +2220,8 @@
 					      CDC_RX_RXn_COMP_EN_MASK, 0x1);
 	}
 
-	if (SND_SOC_DAPM_EVENT_OFF(event)) {
-		snd_soc_component_write_field(component, CDC_RX_COMPANDERn_CTL0(comp),
-					      CDC_RX_COMPANDERn_HALT_MASK, 0x1);
-		snd_soc_component_write_field(component, CDC_RX_RXn_RX_PATH_CFG0(rx, comp),
-					      CDC_RX_RXn_COMP_EN_MASK, 0x0);
-		snd_soc_component_write_field(component, CDC_RX_COMPANDERn_CTL0(comp),
-					      CDC_RX_COMPANDERn_CLK_EN_MASK, 0x0);
-		snd_soc_component_write_field(component, CDC_RX_COMPANDERn_CTL0(comp),
-					      CDC_RX_COMPANDERn_HALT_MASK, 0x0);
-	}
+	if (SND_SOC_DAPM_EVENT_OFF(event))
+		rx_macro_compander_disable(component, rx, comp);
 
 	return 0;
 }
@@ -2443,14 +2448,48 @@
 }
 
 static int rx_macro_set_compander(struct snd_kcontrol *kcontrol,
-			       struct snd_ctl_elem_value *ucontrol)
+				  struct snd_ctl_elem_value *ucontrol)
 {
 	struct snd_soc_component *component = snd_kcontrol_chip(kcontrol);
+	struct snd_soc_dapm_context *dapm = snd_soc_component_to_dapm(component);
 	int comp = ((struct soc_mixer_control *)  kcontrol->private_value)->shift;
-	int value = ucontrol->value.integer.value[0];
+	long value = ucontrol->value.integer.value[0];
 	struct rx_macro *rx = snd_soc_component_get_drvdata(component);
+	int ret = 0;
 
-	rx->comp_enabled[comp] = value;
+	if (value < 0 || value > 1)
+		return -EINVAL;
+
+	/*
+	 * rx_macro_enable_interp_clk() maintains main_clk_users[] under the
+	 * DAPM mutex, so take it to keep the live update consistent with
+	 * power changes.
+	 */
+	snd_soc_dapm_mutex_lock(dapm);
+
+	if (rx->comp_enabled[comp] != value) {
+		rx->comp_enabled[comp] = value;
+
+		/*
+		 * The path may already be powered: apply the change to the live
+		 * compander instead of only recording the flag for the next
+		 * power-up.
+		 */
+		if (rx->main_clk_users[comp] > 0) {
+			if (value) {
+				rx_macro_load_compander_coeff(component, rx, comp,
+							      SND_SOC_DAPM_PRE_PMU);
+				rx_macro_config_compander(component, rx, comp,
+							  SND_SOC_DAPM_PRE_PMU);
+			} else {
+				rx_macro_compander_disable(component, rx, comp);
+			}
+		}
+
+		ret = 1;
+	}
+
+	snd_soc_dapm_mutex_unlock(dapm);
 
-	return 0;
+	return ret;
 }
