Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389135;
	b=QM5LVLtmS/opihrK0i6oXtoBISNjbFSTI8uO6M5FN8QNu/tJrZFmBh2daF6HVX17fYNS
	 pZpL/h1rGhTSljeaYrUiBYsFP4CiMpxpf66I35yyUNhZ9VDydqHtSw/xujse9NchUukWY
	 EdlQjhlGPOBBHeNM7gTeam+aP7xQyHjaKjSjRUQaTG79c4G4PbJ90M9aNcyil20RdB/Q4
	 +b8tyCqMFWmMIhl0Ecw1Gkp/vFjupy5NSM+EwUn6RJ3jXG3WS9UYQ2kKoFMcvh7Q6OF7U
	 i6i1GMIBVif1KxOj3ekBfKl/dm3Vv+5YUGd1TkeUNG++9jXnpjtcCVlueNApPa8ovgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AhWzqPYsIL97TBCaPDjpl4MGqkCv254gagKYOxew5ug=;
	b=o5B1wxuIE4HXITgmi41xQhFSjoqCicjfDsv9HPWvUFYdoenHxO5SPgsEgIKiNSoAH2Oz
	 7zVhDJnpWpXykLHEa4YmvokXmitaSoeNlMZWXNasXJKsPPBzF/+BhJVGFEz3ieDFkTHeR
	 MJ8CIim7mVcnvAZ+EBvNTWy1wg5QUtYmkJFmK6MCAcGR+vWakyaGSG8e2PLKLamm6Mf0G
	 pcqvHhDaxL1OBuo6lYkLlEV1zYyFq4MWgif7INNIWr0WEhjpyUfoUgnTvQ3fg1NeyF0Xg
	 XXvMr7Brn6zea+5VYDzvVbwgFDZTVP9gI6JrJG4amDk8z3f4PWiwmS5ET02ZNOoRtnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZQYYGsLz;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 903FD606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 12:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 903FD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZQYYGsLz
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so476072a12.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 04:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796389134; x=1796993934; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AhWzqPYsIL97TBCaPDjpl4MGqkCv254gagKYOxew5ug=;
        b=ZQYYGsLzj0/YGsWvvy32Q+uh+7r/zyOeSWEWyPvSvEAknYsOj+oQ6KGioSxWnZ8hqO
         xQ644Vmy83zkZ0aWZEFYYW/C2rEFBikedVjbsprFEVv+WovAzyvWY6BWp5wAgFBkh7rW
         +MJX0nxZFbX5nqxAoVRHPNXKUkCCIxj5o0eRE4eJBJ0k+1S+68H01kvBwg4oD8LFwofG
         +99RETKpiR+T5pGVT+y7J2oxKif5Te6jz0kn1NAO8/235Kg2STGoyicEleoaY2y7ApVv
         AhS5L0diJkg/17FAcpIhxqjk5vWu06A1od/Rt/KTOkmhZ/Bn8AYAKYZIt3nac8f29Clz
         JprA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796389134; x=1796993934;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AhWzqPYsIL97TBCaPDjpl4MGqkCv254gagKYOxew5ug=;
        b=CV3q6nhGnz1XKKqEHn+n6bZORUWw16xX3y9cvJSsyzEFz8SNKe4DIP3CIMJK1kTuMy
         64KOokdPfl3kdrAlCfkMB3x/MQVXsMPz4zM8TTs346F6bVT8CDHV2EmcSCXbbkNOR0VA
         0leCYz7zhTs/FLLZP1mva37HbZs10QrIOyW62KZdWBSvM0hNH1ciyCIB0IhdeOvsapYb
         nIuaRkJowtUd2rSTnz1e/D0SmLIVh4hHG9Vp7skqAHsBfAuXcQjEVLDFthVgaeukWz82
         IcEJcuk96irYTRtiRyqVoCbHiQ2zeDBvfzmh7bgvEhC2VkJiVcSqYw/Cy9UMwleZzTJy
         9b5A==
X-Forwarded-Encrypted: i=1; AL+hErGASMhqH3ZTLKqffYjwLH2fQAJtBGv3rxg08cuZ9i9gWfgt4cFl6pfiirzURG8jwgRgUYfiwq/gVxbsjwkh@vger.kernel.org
X-Gm-Message-State: AB4q+uH2VK7D5DgG8/w8BbEcytE6nTFN7zEgLWIv5Kqzxtc0O9eCpt++
	8t20aHurpTbZY5N/SujI0ZEzX3J5CEilrRcI3PrBzX7WIJBmxNHaMgps
X-Gm-Gg: AZFdTZeY748EYmWKtrzqVmN7H2v7Cpm+H3rq6VeckG8NfCuJThaKG0KGpDmIh8Ff9Ms
	i9Mfp5M1MIURyrizGU5CZGIEYSl4NJmj+c+UHgz6cyKgTS4yKdt2LrMHn0s1+tWfDRHV9PX09Th
	rspCndX/wDGesTjmO1DVDWZMVN9mZVNuX1ZNM+k3Ei8klZAj6f3oRONUgl1tkeCZxojmeR7sAeT
	hxdvUqpZcoU9pZ3DML7XbijmPP+wg+ysnDNfSsXZ4HWE3fjyz4tCNeATv6nR8Cfgd3IxdT4mi9p
	gjjt88Jepq2pqW1dP6Rhk6c+4LyV9ih0MgQcmxyVFgd4mzmsCHp1MXlwehnj5GEJtBafi+huPyK
	Yes7iiJDnlj6d+QbLMNLqoPFRXgDdhbxxFOv/yEC+UxK3nYWtkKqNmBrbH2CHhnW293NxVoqxT6
	OYIO3Wj6SEp80r4CCPIltjlCXbbY4di4EpOW5fBuwJS9zUqglhk1iQ8giCtrsxin9a5sg86QTOT
	3PpoLlbEjRlBSEUsVFA0eu0XDxXOdM9JVKMg2WTScQcW7bPVYwl8dx/X3scjgsSZZpV7XpabsUO
	+CrjrQjP5B5ag1EG+HRfeY3LPJCNDFHKJasWX58SFa7Ko+uTmtm1RiOWxEw8Q5iPqGF11bMH156
	rmw==
X-Received: by 2002:a17:90b:5866:b0:3b0:9deb:d994 with SMTP id 98e67ed59e1d1-3b5e06887b3mr1600811a91.64.1796389133784;
        Fri, 04 Dec 2026 04:58:53 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad4:154b::21f:db])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d9893asm9268717a91.16.2026.12.04.04.58.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 04:58:53 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH v2 2/4] ASoC: codecs: wcd937x: check component match allocation
Date: Fri,  4 Dec 2026 20:58:35 +0800
Message-ID: <20261204125837.81419-3-zhiqizhangg@gmail.com>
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
ERR_PTR in the caller supplied match pointer. The wcd937x helper ignores
that state and can later pass the error pointer to
component_master_add_with_match(), which dereferences match->num.

The failed add also does not take ownership of the phandle reference
passed as compare data, so the current rx or tx node must be released by
the caller.

Check the match pointer after each add, drop the node reference that was
not transferred to the match entry, and return the allocation error.

Fixes: 9be3ec196da4 ("ASoC: codecs: wcd937x: add wcd937x codec driver")
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
AI assistance disclosure: I found the bug. Codex modified the code.
I reviewed the change.

 sound/soc/codecs/wcd937x.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/sound/soc/codecs/wcd937x.c b/sound/soc/codecs/wcd937x.c
index b64fc16d50..aef8164301 100644
--- a/sound/soc/codecs/wcd937x.c
+++ b/sound/soc/codecs/wcd937x.c
@@ -2879,6 +2879,7 @@ static int wcd937x_add_slave_components(struct wcd937x_priv *wcd937x,
 					struct component_match **matchptr)
 {
 	struct device_node *np = dev->of_node;
+	int ret;
 
 	wcd937x->rxnode = of_parse_phandle(np, "qcom,rx-device", 0);
 	if (!wcd937x->rxnode) {
@@ -2888,6 +2889,12 @@ static int wcd937x_add_slave_components(struct wcd937x_priv *wcd937x,
 
 	component_match_add_release(dev, matchptr, component_release_of,
 				    component_compare_of, wcd937x->rxnode);
+	if (IS_ERR(*matchptr)) {
+		ret = PTR_ERR(*matchptr);
+		of_node_put(wcd937x->rxnode);
+		wcd937x->rxnode = NULL;
+		return ret;
+	}
 
 	wcd937x->txnode = of_parse_phandle(np, "qcom,tx-device", 0);
 	if (!wcd937x->txnode) {
@@ -2897,6 +2904,12 @@ static int wcd937x_add_slave_components(struct wcd937x_priv *wcd937x,
 
 	component_match_add_release(dev, matchptr, component_release_of,
 				    component_compare_of, wcd937x->txnode);
+	if (IS_ERR(*matchptr)) {
+		ret = PTR_ERR(*matchptr);
+		of_node_put(wcd937x->txnode);
+		wcd937x->txnode = NULL;
+		return ret;
+	}
 
 	return 0;
 }
-- 
2.54.0 (Apple Git-157)

