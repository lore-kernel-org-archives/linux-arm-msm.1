Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796024722;
	b=U83epMioieVG6ZENwbXjao86GqbyfpODb19XDIBeuTT5j3ISXaIAT25uiFEzkB5jG0sL
	 iipCrsLtMPLHnKEGCYsgtHD4onCQ6ugcKkB533WVanIGNQtstriIU/Nq21/RY8KGh5XAm
	 yE6rZQW4NVBIQ6aT95k2ijaMWxT77lgNgTdxq/TFcWGkR3lj9gkjaMLzZbijKREgvd7nG
	 to29luVNiLmeqIF5ndFbsos+/Wy2w4BCdnu6LY5tO2rU/u0mDSAVkxtoj2AuSe+bOs2y2
	 M2o7Ezs1JHhWRpnF+bS2yUm95BuH+vKGNXhccvZxzEqhZeqTixQwyrXpOM0FOkbrjzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024722;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=55KUkPgZEAgGOmzZphwtY3CYXIlbYQxBWsasW+Wv/K8=;
	b=iRB9UgEPd8qlhSZdbh1QEbhb43NlnkkkyKq+lsLsQ+4lYN/XBHA7hPK0Ew/5FTed7/Dl
	 orDhzn10Xdfibmudq7lRwXoYpPew4AsG7lyy28pWkDcg0E9Wd1EuSrj/ruKfu3R8DYZcR
	 w6hfricKDfGRrr4hW/2Yw5P7ZLoOSq8nMiiUOZhfRNAt18zGmkIpdtGXRDM8syBciukID
	 c5o5XGbKcY/OYzAFZs5BqY/rarWHZcNCSNkrauLYj10o+bLAXYk+AyEAfjW9hwkA5GeqO
	 EkXp3up4LGsgduDr44c/b0qPJb9TWPofD2zqlWlZP3pbVt8lYbkVSCZ8TSG3lKrZN/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n2lQ3C3y;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBE5A606A320
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:45:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBE5A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n2lQ3C3y
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f0414c1062so59735805ad.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 23:45:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796024721; x=1796629521; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=55KUkPgZEAgGOmzZphwtY3CYXIlbYQxBWsasW+Wv/K8=;
        b=n2lQ3C3yYlyNBOaR4Hs54YI3vt3OufyXLFV+k9LtE4ee4UkWyeTXS9+kcajbHBgep3
         PrzdLPTg4wi8ER6SJUS/kz7iftts0ldOog0NSh//Tp4E2uT90dMAlv/wBGtN68CH4+SX
         VXpLZ5DofoV0W4XAsB67ouM2jWPc8ai5AFi70kkaeoWeW38iypL8XMoUhuGPCMji60dR
         JpBMBq7YADvUxo6lWZ2BSlUK3SKO5xP7qpbvNx4Px3bZIlkdRhhrgrRl87SQ8T4a6I52
         tQl4VzavvGpSbwe1KHxlLQPG5boMdLpScUZqYgYRBq3cJaItPf1cnGRvUGPMufVkmHBb
         D2lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796024721; x=1796629521;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=55KUkPgZEAgGOmzZphwtY3CYXIlbYQxBWsasW+Wv/K8=;
        b=zghX5JD17smniAEA1njAC97S5obJJ9qxTQ5mNBQiqt7D1RwgoIkBSWN/TgHzG3y3wZ
         nFY6hb8ZUqF8hVAY+K0Fd0Zv4BKwohC9FoX0ZUnW0ucTlMHAim8V5KWnMjUt6AkHXezh
         BHqRjs30oNY9Osgk7xDrkU+wbYu8gZK0/myuBdMkigga6WQ8SNwNaP/rt6woVptZc4Oy
         1rK0QIcXedIJmZgzcRYkE07HEgvSmyyS0hjuSYKIh9NUfTObAOULQEMkjUDjHh4vYWGR
         ei3NVgXKJwQdZAlbBqQN1A24VICHw+TpYna0PwKik9Tpq8FWL7WFOx8ur2RAw/8k0FLB
         nI/A==
X-Forwarded-Encrypted: i=1; AL+hErGhi5NoNJN4HIh7VeGNY6TuZMoPVeJtNMi4guD8+gBTtLRRfQ4ZolnR1MLnFN2oyiGMpTiduKFvGy3gn6Lf@vger.kernel.org
X-Gm-Message-State: APuU4Z9ztS/davnhAcGrEKQfMFIKwUWwAt7iAuapefifF3PQ2wC4fDFL
	15LZWMR372RLklRbesRlHEGETD/F6Hb9mNZ84iomQjBqMeP2JzMsx1IA
X-Gm-Gg: AZFdTZfcG/XU2ksmCQQy5wL6K2/5CMySUsZrmBhtkVOY0LmNYQ+4gFDWWJURcJMHlYd
	S6lkrNl/NllgA2A6LEUmRoixKMGWmMeZ7vqMRJuTvAgvreayNr/GSTYPnHPtiGdi5O/GwGZyo9+
	8kVud+yJyWAG4QARSg6R6QC++aSELbp6tcYVSbFFhJyK6rhRUbRMrsXvKVRYcuQOVQZNDy3LKtq
	WDmG/O1umtgtWUOGMiOxyaHjmpKB9BiNg7keveUsnp5PWqkWmI62HumDB/FcyUX/R0QV7o6M+7T
	HKAUKSeB7QhmL1hIhgNGdEbrSfCHGwiNU5Q7KKruCt/U+1IcROF3GDrE8YAV3lE1jRKHNTIpuHf
	GU90D09GA1CPjnr2CY2LWceik4HCOSnFTnaaSkgqZwVipcIJqyF+2YkMBHZD/0fhF8nBhI6b0+D
	CliGDQJbYYnxmAlwLRr4cGo+tNdCAyTaxITYdffZcgj8S6U+6N+hHRuaaimvRv6Cah3VlAX6Ccp
	ZrymoZPo3pNYyZquXbCtRmFwziN2euPBz9rHluprMGOm0ML5k9GoNulefOn0BrIZ9auXpOkqigL
	V7JBcB3GFdcFZrF1/CoO9uYGwxWEunETqiXqRrL71lHXF/ySn3sQJ4CYF62OsyGLj5Izj8AK3PI
	6QFWcXBkRsjDjqxc/I7WCkr21
X-Received: by 2002:a17:903:1d1:b0:2e9:9a19:c5b with SMTP id d9443c01a7336-2f0f482a070mr143545355ad.47.1796024721129;
        Sun, 29 Nov 2026 23:45:21 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad0:1caa::2db:4c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0457fd68dsm149152295ad.39.2026.11.29.23.45.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 23:45:20 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH 4/4] ASoC: codecs: wcd939x: check component match allocation
Date: Mon, 30 Nov 2026 15:45:02 +0800
Message-ID: <20261130074502.98224-5-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261130074502.98224-1-zhiqizhangg@gmail.com>
References: <20261130074502.98224-1-zhiqizhangg@gmail.com>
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

Build-tested with ARCH=arm64 allmodconfig object builds.
I did not test on hardware.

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

