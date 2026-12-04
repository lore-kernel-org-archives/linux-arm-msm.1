Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389142;
	b=4nknMjCh+i8ncLkPLRtOgBl+12h9ac2A3ZUhN2wSrtweK+qL3J6qm9v1RDgHBCTJEZh8
	 qSPryFcRQKf0kp2mX1kwdtRMRSS1r7tlfD7pCgLkwYpPLlxB/xwvJ58Lhd6GEbDRBH4g7
	 90fm04X2pGtVKk2PTCCTjAOWFm4uBIqTU3VBuQjueP7oUXuviMcx3loQpkTrifAwqHTq3
	 bu8GkrkBxfooj5IS1+qkKE9iDufAvns5/LYiDpuagUUOBYsvCXBHQOZU+37f9/d2okwk2
	 6naTkeBpF3gr4wZviTyFW2v/X3gy+K3Gpxhxow8TxviiFRgnqzg0iU9fXeAKqzcU29A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uKrDgVCt8t0d2ZigNbOYbAtmjmhXGucjsLXSH3ikqGg=;
	b=OpDFZxXR+lZ4FYT7T+QAI3F0ISY7u8ZStAAI6ffEKkRSHBpSiBGS7uj5WkWxPlQs4Qpw
	 Agat0hrWZP/A6rM16h6BPhalH+pyFdZlQfUf/1ics4lWGORTARsfbiQxIupHnz7nCAbq3
	 Cdp5FTmYGy3h+IKi/7NiBSLyT5irtChbXw+nr/5U/tonWw/QwypF0ajQZpA5zTutLNMpa
	 xZwXPzIkOGcVpZbKM3OVLFee5lbDEZjHXKcHsBWZvw+c2yKsN1+FaTPqOIwSathgl+EhD
	 03SczAAeydkeb+6nRtozHK80+8n7QOp/lFVdKns3pw0YpBJaFGSs3+epnl1FuyDT+fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L17prBaE;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF857606A333
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 12:59:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF857606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L17prBaE
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8b5e5e64494so531877b3a.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 04:59:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796389141; x=1796993941; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uKrDgVCt8t0d2ZigNbOYbAtmjmhXGucjsLXSH3ikqGg=;
        b=L17prBaEN/teLN+Nv/uTdxFxrOUZGXLdYHVJ4pGh9Aq9yjvuJyGGNFgiwNj2/scJVs
         puZqx/aPByHgRp/uhFr0vzwMGDecSUD22n1zQaaP/AsvG2pniRzPPlSoiiFqub+PoHQI
         O7qUfIRDKmwth0j5TmlaTdVVEBzj/9XT9r7Zd0gYsGEzG+Lb1wEZS2VvRcHW0dcQj715
         y9U/L1xooF2oB63yTXSQFjy6dgHZwIqnZNjbuMABi4AMPdLuXo4MqofiWNz8C3D1wBKs
         otiZeop5sUQpkgcN4QCcD/VOGAYy2g57KV4RGtShgVGLQif3UQTd2ohKaJXR6NX7KD/B
         dMLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796389141; x=1796993941;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uKrDgVCt8t0d2ZigNbOYbAtmjmhXGucjsLXSH3ikqGg=;
        b=a6sKF+Xgm+LKNisDm5PkIuFojVz2ao/wMkNyziuiOwUn3turk9k/OUxkXPQU66+NcU
         70q2KXW/TVJ4on+BSw2H7nOG2ojujndBn4fIHCR0M7UjOdDjRZAwRUOm2kGxfgWNd4bv
         iQipU3C6jQfxbCo6macVN0V+vEu6fk+A0PHunHR4zk3Lb78qksJzWVy4cGIFu5+1fbeI
         xtykRjyy1AXc2N6emhA2gdsRWLTEvJlP0ubcjoc9/qe91CHl44rUfOg9pyDfYgvKYcks
         16TFoaYxAqWw7eYRoTHy2sAlNG53svlhQsoYboAcoIdU3h+3X015v7bhKY0EM2QHAFJD
         Bujw==
X-Forwarded-Encrypted: i=1; AL+hErHRJa2+G6jkP79QVHO7dyvsWBsWENj8tekbyLZRLY43vB2ffDVuO7O7woCqllg84oFO8A78x2b4ecIlWZVW@vger.kernel.org
X-Gm-Message-State: AB4q+uEEfBkbi6bROlavKBd1Kl5++NXrxQlVUBrsqT6MdkuBjnpLq5a1
	eztcHfaZEFgSYxNLiCg9Mx33V7+wYMd5QSYWmRc94odA5xBD9AoKC/mq
X-Gm-Gg: AZFdTZfyXAMoSJXH4YqHMUNeCN6s9Jb73SFl8vc/J9VYpriJIkJmhK06+FOCQl0HKyt
	PuDm66RLeQJpCs0nlwRiETfnIMJj+mtEb+GAtlSBLNBDQz/rmHPzH7p7DAC2ZZcRcII9UUdwIDN
	TzTgBMaZy9mQfPGiF+S3mwBTAglRasuBwQv6rIY0UOAitcdKAPJkuGsAyazS17GrA78yLckBgye
	V5oxdpJvxompPzh82DHZbJnE1CApYsfHUjPPJ94Bg9WuztWCYgiUqIKZkhu9k9lJC2g/mEIelHX
	EvryXI2UhGjnmM9OUAZs2dIeaqC8OvvtmelMnuDcu9X04oCVa8Dp4ga30rRSbzzDDZ32/EgkMZQ
	H64Cc+wFM+jT9xnYrjxYipO7WuCpnTqSy9odo+pTbbHsqh3BhUEFk1X0Y7rsnY3fn/w+QmZLibg
	zKHGXq6dTQS1wvIP1lu4ThZpPqTV3PJDfyWUEYK0puraTpjXUT0aDC18kmz9z2KO4H2/zidOxLo
	BgCOBEu9YErkzvGKCwX/FXkWYrDYB9BbpepzjXqmO9IoEk0FGZumjzTeQhJkpRGTuiQ92nbyQZ1
	dqfR5PDNhCjmtcQwP8FUyx20wUH5ubDwa96xX/touhfxfBc2Bv+cPD5sviYmz9gyP57X3FDHJuK
	f2w==
X-Received: by 2002:a17:90b:1e53:b0:3b5:32db:117 with SMTP id 98e67ed59e1d1-3b5e063e1f3mr1538728a91.53.1796389141184;
        Fri, 04 Dec 2026 04:59:01 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad4:154b::21f:db])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d9893asm9268717a91.16.2026.12.04.04.58.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 04:59:00 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH v2 4/4] ASoC: codecs: wcd939x: check component match allocation
Date: Fri,  4 Dec 2026 20:58:37 +0800
Message-ID: <20261204125837.81419-5-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261204125837.81419-1-zhiqizhangg@gmail.com>
References: <20261204125837.81419-1-zhiqizhangg@gmail.com>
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

component_match_add_release() reports allocation failures by storing an
ERR_PTR in the caller supplied match pointer. The wcd939x helper ignores
that state and can later pass the error pointer to
component_master_add_with_match(), which dereferences match->num.

The failed add also does not take ownership of the phandle reference
passed as compare data, so the current rx or tx node must be released by
the caller.

Check the match pointer after each add, drop the node reference that was
not transferred to the match entry, and return the allocation error.

Fixes: 10f514bd172a ("ASoC: codecs: Add WCD939x Codec driver")
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
AI assistance disclosure: I found the bug. Codex modified the code.
I reviewed the change.

 sound/soc/codecs/wcd939x.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/sound/soc/codecs/wcd939x.c b/sound/soc/codecs/wcd939x.c
index 6461501993..27c5eb4074 100644
--- a/sound/soc/codecs/wcd939x.c
+++ b/sound/soc/codecs/wcd939x.c
@@ -3512,6 +3512,7 @@ static int wcd939x_add_slave_components(struct wcd939x_priv *wcd939x,
 					struct component_match **matchptr)
 {
 	struct device_node *np = dev->of_node;
+	int ret;
 
 	wcd939x->rxnode = of_parse_phandle(np, "qcom,rx-device", 0);
 	if (!wcd939x->rxnode) {
@@ -3521,6 +3522,12 @@ static int wcd939x_add_slave_components(struct wcd939x_priv *wcd939x,
 
 	component_match_add_release(dev, matchptr, component_release_of,
 				    component_compare_of, wcd939x->rxnode);
+	if (IS_ERR(*matchptr)) {
+		ret = PTR_ERR(*matchptr);
+		of_node_put(wcd939x->rxnode);
+		wcd939x->rxnode = NULL;
+		return ret;
+	}
 
 	wcd939x->txnode = of_parse_phandle(np, "qcom,tx-device", 0);
 	if (!wcd939x->txnode) {
@@ -3530,6 +3537,12 @@ static int wcd939x_add_slave_components(struct wcd939x_priv *wcd939x,
 
 	component_match_add_release(dev, matchptr, component_release_of,
 				    component_compare_of, wcd939x->txnode);
+	if (IS_ERR(*matchptr)) {
+		ret = PTR_ERR(*matchptr);
+		of_node_put(wcd939x->txnode);
+		wcd939x->txnode = NULL;
+		return ret;
+	}
 	return 0;
 }
 
-- 
2.54.0 (Apple Git-157)

