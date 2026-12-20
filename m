Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797794096;
	b=XHCWQ3cscjzEoYqXk745O1JWBdzKL2RfI2fWdwct5RdEAFredDG+QmW4JURaHMXKyX48
	 EOIVo+i5KMClGKHNuoIzsuw6rKPYyhbJpR2QFEqigJETGWe4wC7W13GQ8Dg/DBLQHL5Ay
	 uxHsqDSZe7UeuCPWT8WqFiqB0OlnXf/dRSZR6H4KCfvt4sbw6o/bnwvE8M/ss3gHMsEpu
	 ULDM7/4YAk4JQRV+p6CFqCdY0G3biGqWXcDPSm+cBXjaaZoTZtodkiuj/Xw5VI+9D5yFZ
	 mTU2se9MvSZSqDXnDPUaxbny2zWicGwdwSa5UndoPpdUF5mhiQKXWJDo4eWhJmPI2NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797794096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=WzjOlw1yqbGnuysha9oUsT5BPvEHtCdIZs7zU18vmwE=;
	b=4GZxJ00/tQ6jP8iX51lmA9RWObUbFh0ZvcQRG242ngjMukl+EwMMki8kqky2wcUZNnM5
	 tRybToPECZeE8R/zNYV6+Fm398kyQEHS778d6mh61oNpLkbLd7NF1UnA9Nj0mUDPJzio/
	 1AycTtP6TdaJDzjQ0xhPKc9jDpzNZWqtgQ/pu5cpgGQY+qm/UFBxIXdks9vGfIf7LG/Qe
	 kubAYJWriYnb7yOt/MkvtGBv3+hzIgP2KQoJBMDAjko8uOsPzRls+Ib7x/UKm+RPtyHZD
	 YCMS40p08NKT0yKOuQ+6qPolGNwsyfvipjfOOu0/qJPRHUzSVMamDcWJ1e23890VkWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mbIJ6BFN;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ECF7606A32F
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 19:14:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ECF7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mbIJ6BFN
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ed488691d9so1584409f8f.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 11:14:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797794094; x=1798398894; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WzjOlw1yqbGnuysha9oUsT5BPvEHtCdIZs7zU18vmwE=;
        b=mbIJ6BFNS+BKmjbFEAqlYBo83VVZqBCF8FzvunksA3GcVC0aoPvKhWVmvu1G1BNWcr
         uglqBwsmsWSxJLEYiXHUGu+geeJRU9t1uqf+nHIjYKqa77TgtLhhBTZaMKVWi5TsNJ+L
         9EL8Ec1pzfic6lYa8J2YiHubzgQkWqMuNI4ARK1KZcjZjKpTZn7SgYDHan1Qq9oeEM6k
         QUeZWCTyassNx1JKkv44iEnrpZrZkww0UVZLPaWidUsgWynwXX4CzjA9jkD5/baviXpS
         qior0WQGZ6RcsqtaQwB+kZAUtnYpaxyKliK5YVZ7DWX0YcmUMS3jQGSoCVqoJimfurxD
         KLuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797794094; x=1798398894;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WzjOlw1yqbGnuysha9oUsT5BPvEHtCdIZs7zU18vmwE=;
        b=YsJHNCC4UgabE90TSrleldq8xqIqbGO9CTL7ZBjPPKuh47yXRcsMoxeXURura/QRHg
         7AHFuYWxANB6Of5Wpf/K4TGyTdSsBlS6w5KcWOSjAs/yCN7qOGKbTgEzad1pOeIkNF3A
         CtyN74J+e6+dHmpXNtp1xhI8WMbSz+tU2WYnfrTvIXsBh224T8KICdL6nODFtrdtGo/0
         4GerMTgEP0oMf7KvCd6E+UcQvlDUFFOMUaAkr9dvFt6m0NkMln4B+NlodlWMI5xbN3JO
         Lebs+aWm/sJQWlS7JOqlUqHUjBC1VSYTCjS8LZVRQcWr1P3nQ5WvK6vK7Pa15AMkBgWE
         iE8A==
X-Gm-Message-State: AB4q+uGHfsdIYb9O+ZsR42G8gCdHKOo0E+KKOzpo/K+NUH7swr0qjvxM
	UJDgU3W1uL5lMNYucIj3w6pEU6XPE1BbqPBc1XmxbY90od2uidghbddaIeaTKO/XkhU=
X-Gm-Gg: AZFdTZeUyk9ufv3I4T6qJpYXrxo35d+Q9fCpck4ARM5V4jJOkc7Wj9Nx2RTF2WMP3fD
	uw0Gwb2MymBE8TogS/RCnFWpIX9eDiGVItBG5bAGvMEUD30h5e5FfgNBUmDumrmz7Q0Pi4XcZgT
	Gl8Op0hnU/9rT2HqYP+GUPnnHXbknZjU9c062d+G0XjN6h7Ke3uWVI5Qx3nSv7Cr72GOO2hvXd3
	SapbKZbelPVkZvSXWHHS8N8OwlBkGuy2pDH905ZSd6/xxVjx3+DqH+CAG4YO8xvdbeSitc/TrMu
	FNykpbNRV41audFFhOf82kkLFKbGs9Jm1tppCOGhxFy49bgrdM5B/BAsrmNvFv8Y4NBMEn1NiZ4
	QPWdcVRoYXGFxKCH+gqhMOHgtNYiqN/PHNvyYBS8W5ty8SViD/dDK8ShwEvSpYaOPhiHkHVSFJi
	sV202rMx4xQKe6Ke5aUN2NhOxYlVHzvDouXKJy6VvrVqaUXhNwscDGtDh9zbWlSldOJsNqb2L4z
	/75SOCgcXNIQNJhlzQhudnDtdDpMdCheDXQY0lHQsL8Nq/sJlUDAUo4hcc6/aSSC+WCHOwBU7RJ
	Ak8uj1QXKlSVuWU4d6L3pMuFKP4IHk8073oYRm69FkDmgAWIJDsWsibau5V0IOTEgkCloEoQ4sC
	K1Q0MY8Vyyv8qIw==
X-Received: by 2002:a05:600c:6217:b0:4bd:bc0a:46a7 with SMTP id 5b1f17b1804b1-4bdbc0a4700mr40896515e9.20.1797794094140;
        Sun, 20 Dec 2026 11:14:54 -0800 (PST)
Received: from roman (089144216011.atnat0025.highway.a1.net. [89.144.216.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm135294525e9.3.2026.12.20.11.14.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:14:53 -0800 (PST)
From: Roman Stingler <roman.stingler@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	linux-sound@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Roman Stingler <roman.stingler@gmail.com>,
	Volodymyr Patuta <fiplox@users.noreply.github.com>
Subject: [PATCH] ASoC: codecs: lpass-rx-macro: apply compander switch to live path
Date: Sun, 20 Dec 2026 20:14:37 +0100
Message-ID: <20261220191437.165424-1-roman.stingler@gmail.com>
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
 sound/soc/codecs/lpass-rx-macro.c | 65 ++++++++++++++++++++++++++++++++++++----
 1 file changed, 61 insertions(+), 4 deletions(-)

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
@@ -2443,14 +2448,39 @@
 }
 
 static int rx_macro_set_compander(struct snd_kcontrol *kcontrol,
-			       struct snd_ctl_elem_value *ucontrol)
+				  struct snd_ctl_elem_value *ucontrol)
 {
 	struct snd_soc_component *component = snd_kcontrol_chip(kcontrol);
+	struct snd_soc_dapm_context *dapm = snd_soc_component_to_dapm(component);
 	int comp = ((struct soc_mixer_control *)  kcontrol->private_value)->shift;
 	int value = ucontrol->value.integer.value[0];
 	struct rx_macro *rx = snd_soc_component_get_drvdata(component);
 
-	rx->comp_enabled[comp] = value;
+	/* rx_macro_enable_interp_clk() maintains main_clk_users[] under the DAPM
+	 * mutex, so take it to keep the live update consistent with power changes.
+	 */
+	snd_soc_dapm_mutex_lock(dapm);
+
+	if (rx->comp_enabled[comp] != value) {
+		rx->comp_enabled[comp] = value;
+
+		/* The path may already be powered: apply the change to the live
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
