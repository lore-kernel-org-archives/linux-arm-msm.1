Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045715;
	b=hso51I178N6goQP4sedgrAzM0Y8F2h6/SGeVCgapwP+5y+ZxNDssoi6biTSN3pzvNBhb
	 3h+6HaITybslyIa1ooagjFkoJAr7/A9vzrwPJmH3Svw2L3kKeRbjCvuBzZCrc0qBiX7Ai
	 3OJgiDKUq7H1CWa4On2VUCHRkVNENHv5Y3EryM7PF2x3WK6O/m7QMBvlMRpEzqfSTO+1U
	 FnwlavHT+1uGOrdqykx815nAeFGvxgNDqtRRYQGsT8EB5xL23nwuqmCLJkANiKUXOFUZk
	 WRXpUj2NuLCoqR3A6S8PrCgD5RaaW3W/CydyHoXkFgrawXNCGTiZU3U6Gncmw8qqXwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=53jCxpSgjP+HxchsxUFbDJ2ZBoUq1JBE7YbiH//Jj1Q=;
	b=Ta2FZJ0tohQBiUUt0qCtLeLxljyv8DPNquTPsJngj8LuZhUwyQ7VHOWptavmTdkcxMFe
	 SKA5Wl7Tsx23MP0CFIKsuwqHNUDzwL3/qTyh6hnpLd4UMNNpeBeLNchxnzgAnPeWdMYVm
	 qZTPwbArFv0nZh3WB6vA40rukpFrE5m2PhAHUMcE9P/tLiyxDi48fMiT1UWittR2hhGnW
	 VBzxQt/0p24s7fb1XveRce+A6wY5x5u3eAhT6ZpTldsf98uwK/ywEVkIZt10XEBBuzzIu
	 NJksPucdyEuGIB256O8r5HyTnuwpudajZfgJ5jqbS1gQoh1WRRRJ24VfW0fYtqbJzQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lg8dIgwP;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA4E2606A333
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 17:08:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA4E2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lg8dIgwP
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso988054f8f.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 09:08:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798045713; x=1798650513; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=53jCxpSgjP+HxchsxUFbDJ2ZBoUq1JBE7YbiH//Jj1Q=;
        b=Lg8dIgwPBbobjphpcPJ6mHDmDnoNZKVWE7VWQytpdqK/GIFs1P6PDrZMTkK8sMWU7J
         wNxfQZWkD5P7atMMfFqBScArjPcUz5FeyiBdDP4eJkas40XK5pngD30xAALWBQB7BkRD
         sgM0knapc+9jdlu9wOyrjqAyruSHSkG3rqur0Nc+wvCggk6f99Fi9zkiFugR3hA8aqR6
         h2aPLxwVEKCOyiVlXlwVTtUXo29x8vkw/jpksbbz/+wb/e85lrQ6Gghsd8h7Hh0DHT1+
         nSVXsTOCnMHgrlfeIIJ+O7if8sS57CgCX/RW2Cyhd8uveVkeli2rgWxCPev9HjK7HVQ2
         SRBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045713; x=1798650513;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=53jCxpSgjP+HxchsxUFbDJ2ZBoUq1JBE7YbiH//Jj1Q=;
        b=OFI5y6R1K+gJP+Kbm8BnR53grfM0d/I9/Fz4gSCRy28DUUB/MHbK082XtOncO+GLtb
         vpYDndiNan7B69mJrbCCp3YqBYs0idtAOpHx1nQcsx/onjJ1YSJCKXjcLbs+L9F2W9oZ
         +wiNUvimIpbgG/csVZIE/LL9dI4C4LCxU+FcPRmKYcCGejkAquveO8QXviU8t139YdkL
         U9EGLdBotVlL0I6HtRNK2JFDWIhQi8d37h67B3v8vtZlpSH6j/c64yOTVJZh2XHiC8Qb
         4CwgAi6AIgjByejP3XGLE2IWF9pktKwPaB4HAprnP9BKaECS1H6jlIhdoUYx64GuLos7
         Yd/Q==
X-Gm-Message-State: AB4q+uG7DhM63SdHq+Vf0Sf+z+m1k4cPDw6M4OODwOkxRW5T8Y/ulXkP
	PLMajq/1aB7OA3Rjph6LOWABmzLpYFod+GVEawwWYEWlsthyGdXO9DPx
X-Gm-Gg: AZFdTZfmvqpjcwaw7FmW/TL1kkG8zP+CZpolGpvspYpVnPDvvh7bwv04kjaclg2rStj
	Qh69cL1CZynx/E8BZpAy74Cb+6nlWJ3iBOjUzq7UjUzdnqrPnfh4o3OYxn5+4hHaaIEVmli27Mv
	w/nwBr1yOGSkiua5mXw+zHpPUnUGP1sWkkQnrkRLTgQZX82yDmus9ZzWLtO6Vb6HuuMyVbooWgG
	AWuBSs6wevBgP8x+0mE/avfq7TsU5VONov8EHaXSFxJXRYV8LOubzbAhovXr8pblXQFusdxVF98
	eBUPqLcPbh3LT7GADn5xn9npHbclmAkb5xi9PlCHit2L8eKWnPobnHHzRzLtJxQuoBmF3NAf3bV
	YnhEq3aunkHyqqrrUHNdL96p9y/mIEnIMPzT0Oc/lJMVY4+X/zk7O6SEguIEpy+mp2jlV/WwSdw
	Cd8z8jxUGG9vO8Syu5NsE3r5jSY4mCGZyxyly0wXq+1vtRtcFxjk7rExQLimj/Dl94WrjibxyJ9
	VDxq9jDXHJfzfeezyP6OphKT8PJ+djF1yWJOXFMBC4dd/V5lvUqmB7ZmP+WzfDQzEmZlbV3Vl8o
	0Zx1K7PnWBJ9dODuEH6vda+grthkMs6aU2JlOyVw0mBlqXHmIa/DQnVHwOAeSX5KV1huP61leiO
	0HmFjSaQRv5sYVPQ=
X-Received: by 2002:a05:600d:8492:b0:4bd:831c:e8d1 with SMTP id 5b1f17b1804b1-4bdcf8b7aa5mr78888645e9.26.1798045712989;
        Wed, 23 Dec 2026 09:08:32 -0800 (PST)
Received: from roman (089144216011.atnat0025.highway.a1.net. [89.144.216.11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0bcc1ee0bsm11011145f8f.4.2026.12.23.09.08.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:08:32 -0800 (PST)
From: Roman Stingler <roman.stingler@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	linux-sound@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Roman Stingler <roman.stingler@gmail.com>,
	Volodymyr Patuta <fiplox@users.noreply.github.com>
Subject: [PATCH v2] ASoC: codecs: lpass-rx-macro: apply compander switch to live path
Date: Wed, 23 Dec 2026 18:07:57 +0100
Message-ID: <20261223170757.89261-1-roman.stingler@gmail.com>
X-Mailer: git-send-email 2.98.0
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
@@ -2443,14 +2448,45 @@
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
+	}
+
+	snd_soc_dapm_mutex_unlock(dapm);
 
 	return 0;
 }
