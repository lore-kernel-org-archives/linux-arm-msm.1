Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796024719;
	b=Tsmo9zxQJDsN2baTkhBJazMMUsmYyAumTSioXYkEjkK5YfSUa9oNHOUsUi5rGTTmqhhK
	 3/CYTu7givkFcMfkNhGpcOnmK9JbtfByowaaYyxQWEL8IRq3KaMK4y02eH8HuOL9ngHlt
	 YhfRpeOgAmErovM4T/K53iHvEl2x0fQnjD+4es4qEQ1m8VrQzYRiJl/SeCrBpUiXSj/Jv
	 dBpp1ZlN6fClU//+rt9q4gJgT7xjntzYqV7RMefYB6QRE3BBqaVbjy2UNvrgpT5l0zwSc
	 pPcRvYGdFsKmzAOygeiy5Fxg3y3URNYR4Jo4ifVA03QaeKDID521+Wo2vrEYUnLKqnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UW666DbGmwzGtu2QQ/xOknzIJvKefhe67eLEzik9xpA=;
	b=MU/ggEfxP3X5UvbPizLNvImOCPPa3ulcq0C/G5Uvv2VYGr1EWdC5rcD8rIb0+mdfcO3z
	 rrB3WdVpDWGIV9efZ04s54yofFmzKiA4LA58+rJB5zEWMwVc8lFNA4X+modyTdycgq3jm
	 mCRdjKAhJquhxWQNM7uTkWfRHsQPywocysd66LYrtuIIAw92NPcsirGBO36ndWsjAWo7S
	 IUmPH5hsAO4BT5A7pu+rsCwGiPEYGNlJSququWdPuOopdKpnovtRa0JRblFy11AGlpWts
	 lNOAeDje3HaeUx/NZK3cSPrd4eYWVVgKrg0/5sW2scqWcdsg8eETD8NmD+2QZfUcDww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=exEdZnIz;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E35E6606A320
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:45:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E35E6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=exEdZnIz
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f02f04a426so79188515ad.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 23:45:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796024718; x=1796629518; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UW666DbGmwzGtu2QQ/xOknzIJvKefhe67eLEzik9xpA=;
        b=exEdZnIz7mUcFc6AojtyKQIEfbPyBDehit/u631zKenVSU0kNH9RtdR4eK4RjmRxNR
         fUgTnDUbvk4KrWoAuQAsMH6Kxu1iAWcpRuTgPU44P30GhvvSLi+wPpcAZM+sBpDrWuef
         LKQo99iBJRZ5fb2Ko3SlVlOTHrqI92S0lZO76YNcOFeAEJ/L7iXC631jwa1CCNtX4T9i
         biW9eezi75/Au5XU9+EeATtwDJgYKjZuYQCJAG02zULGz4C11kYMaywuLI7CHlnmXQqB
         d1zHtHLkd04tsz3QRbG51rq+2MoWURRmYmX1oGtxjyPtrYRgUIHgo60swS9TLdOsgVeZ
         fQdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796024718; x=1796629518;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UW666DbGmwzGtu2QQ/xOknzIJvKefhe67eLEzik9xpA=;
        b=fdjDlJtWfmIZMVcCydlh2ef5RWTofw91r1V1nNlplVRtuV6PEvYNlGQDOonjuLtxx4
         z2dTNJ6FvdatldbsFE6eP2X2r40RVicAMviT4q9Yszbj3i+KZiBRvDR7zcgUj26gMxxK
         3G+TpFngjnZaXC0M3wv9xmEm+m4vODfBKJQEub54sEAhBg3DCxLJzNDrYzn+Dr0EkFGg
         YAKMMGMsUEPghsNV3o+gvFZ8lw65A6UcGZk9EuMWesgiWQKgbLkOXjMl/XWYlWpAR/rz
         7XaGGwa/HrLgbL2KynsIu7MzOYt8Zzii/FsOfsxjymni8HzB1cvI872jOlfCawd7ymO1
         h9CA==
X-Forwarded-Encrypted: i=1; AL+hErEVfN5XM24UTVRFytUzSNGMbp7E99ywYHr/xcd7OB1hcHyjjsTenG8G4SL0vXbiZHE4jLEhdOCWKrQxyzTP@vger.kernel.org
X-Gm-Message-State: APuU4Z88vP3DOw8A80Pl1NDElfoY6Y7ND7ZMFd2oVtJdiB/kV5lfgKLY
	2sjolFlLmPDwJdjz8BSqY8gd9ZoyZ9YvxOBuvGEdQ2Y7Bpx69t22ezDN
X-Gm-Gg: AZFdTZfVQsAUAAztBSXV+B++15AdWqpIShg7sQJJ9ejDYPNHYLZZyUqNOsjUFvXQyF/
	9zfLhOUe4htgT4Kq160PqJrv+Vw1oqJquX7jqdeuGk7fF5JyT25CXI5ah3nBe1gcd4jTX9ajeu1
	YQYe4doZW1jDaVEBRyOes7ov839z2rCH6TSJsJUreVl1qS3XzYPNGf+lUfdMON6u1r/EUObwdAW
	XCHZFBNfe0EG0sh2P0bx2MoKmjM+bLknvR2+iwsEJdVLnpoarU27I06z6Ynm9XFGarUdRKpx30X
	ymQCLiOeJ0y2kd/NvyVvc2RFbsRLKiThCgOtnCMn87PPSBCmvcraJl7tLkeX0SS1VGSNKBk582/
	F0oa7lZDEWybsxyd2GDDhY7MWCdCcxBU4SOwA5qyv9C/U80jXds9GVSPGV74VF5JnWt1GiW4HSG
	zRmW+wWo4IIhwBJu4ce8ovg5rgFwom8En7ahvuuTMAq7hjD6LIeOaPq5q/NCEGZyYGiOK3AJIYW
	Khda9ThnScgZ0J9/SiTJA/yXeh3DC0nDfC+Txj0uPxcQBkK7l7FFsQjKbIkUQJ+zBAaNmHnYT1f
	4U4Rkj+IArtg9+bYMgfoi00LvB+jLr91lSE+dODj+nf1vFBzQnSHEMhTDvaaMY7sahHrXx/aqlE
	N4Q==
X-Received: by 2002:a17:903:3bcb:b0:2f0:44b2:648a with SMTP id d9443c01a7336-2f044b2674fmr337591195ad.42.1796024718231;
        Sun, 29 Nov 2026 23:45:18 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad0:1caa::2db:4c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0457fd68dsm149152295ad.39.2026.11.29.23.45.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 23:45:17 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH 3/4] ASoC: codecs: wcd938x: check component match allocation
Date: Mon, 30 Nov 2026 15:45:01 +0800
Message-ID: <20261130074502.98224-4-zhiqizhangg@gmail.com>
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
ERR_PTR in the caller supplied match pointer. The wcd938x helper ignores
that state and can later pass the error pointer to
component_master_add_with_match(), which dereferences match->num.

The failed add also does not take ownership of the phandle reference
passed as compare data, so the current rx or tx node must be released by
the caller.

Check the match pointer after each add, drop the node reference that was
not transferred to the match entry, and return the allocation error.

Fixes: 8d78602aa87a ("ASoC: codecs: wcd938x: add basic driver")
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
AI assistance disclosure: I found the bug. Codex modified the code.
I reviewed the change.

Build-tested with ARCH=arm64 allmodconfig object builds.
I did not test on hardware.

 sound/soc/codecs/wcd938x.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/sound/soc/codecs/wcd938x.c b/sound/soc/codecs/wcd938x.c
index 1c4833584b..7820ba6680 100644
--- a/sound/soc/codecs/wcd938x.c
+++ b/sound/soc/codecs/wcd938x.c
@@ -3446,6 +3446,7 @@ static int wcd938x_add_slave_components(struct wcd938x_priv *wcd938x,
 					struct component_match **matchptr)
 {
 	struct device_node *np;
+	int ret;
 
 	np = dev->of_node;
 
@@ -3457,6 +3458,12 @@ static int wcd938x_add_slave_components(struct wcd938x_priv *wcd938x,
 
 	component_match_add_release(dev, matchptr, component_release_of,
 				    component_compare_of, wcd938x->rxnode);
+	if (IS_ERR(*matchptr)) {
+		ret = PTR_ERR(*matchptr);
+		of_node_put(wcd938x->rxnode);
+		wcd938x->rxnode = NULL;
+		return ret;
+	}
 
 	wcd938x->txnode = of_parse_phandle(np, "qcom,tx-device", 0);
 	if (!wcd938x->txnode) {
@@ -3466,6 +3473,12 @@ static int wcd938x_add_slave_components(struct wcd938x_priv *wcd938x,
 
 	component_match_add_release(dev, matchptr, component_release_of,
 				    component_compare_of, wcd938x->txnode);
+	if (IS_ERR(*matchptr)) {
+		ret = PTR_ERR(*matchptr);
+		of_node_put(wcd938x->txnode);
+		wcd938x->txnode = NULL;
+		return ret;
+	}
 	return 0;
 }
 
-- 
2.54.0 (Apple Git-157)

