Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796024716;
	b=3HN9eiw6LF0NTZHcxgwbVwBkWHGemm0NUXVqYO1WWY5G2jFIHZkvXj9ny0ugVMNgpg4e
	 UXDPCwR3pEj1QYBoQ4E8NqK/y540aPtLvsbIB3xc4AcZdaUCJVvd475ThnVWilvBj5n2F
	 iy/JGZwNL1riqxwN9GMOarVfWiZ1kDd55EXXxXr5LIkZlVfU9pYqGYFl+81JB213vktWo
	 zvOjBfGfLVkVBm8rutNsKmIWadO7/jbMxA0N/gEBdma4aukKhCOhe/1x4IQ1TV1R+xBNH
	 dZ5z1X8KnGhwLuI7fyhTA3Ez+COzf2t7tRc7Pj3zZjTtJqtH5LacSxW9ohcqCy0wZjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8NRb+nJAEXqLkKWWHK+H3bihTK7+WDW1S50xq7lUSOE=;
	b=cOHO0JcR+7Rmq82UINqeC98ChX/HM+ZsQQs+JYni6eQOZbhl2N1LMhbVIG6YOHJPzh1S
	 lo6pZcHboMfhN3DEiI0ui+LdFPosS18KYnNevzu/WeR66Tu5+gGukp1W1p4KIhJN1GjGR
	 NsuyN95GLm10NEYiyTPkDKjUWaerCo6TGW8KQU7yev6n99jFjlJKP7TKCuKzU4vwaUYgL
	 QcXgUOiAw8XmoMu9HJGpcXqhEF0yn2057cJ4Z0+X7Ar+NfSy3rxAkO/z8mAOA1RWI8RAK
	 hdDkiC3KL2mqJKIUdnwxU6SczkOJ+eo+oVLmGlYjt+HRx/4ws8X0j7+PYUP2y8eOFlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zcDVFEhW;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E4FD606A327
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:45:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E4FD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zcDVFEhW
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f0426a65e0so58025945ad.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 23:45:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796024715; x=1796629515; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8NRb+nJAEXqLkKWWHK+H3bihTK7+WDW1S50xq7lUSOE=;
        b=zcDVFEhW/bUyDmts9DvwITqKusCFs27ET0TlszZF7zIcc7d9c87aPwXzbkRyQ/WU3U
         ZIrAkHiAaE87ZUQ9ddE91zprRG8JW/Y788zaSZnVYE86WuGbM0Otl+IbRradG5XWkf8I
         Y3ijjHRourUKgQGfUOoNMlU8SgrPI6md0e5s+EX1dyZypqxDPiuS+IqrPmMJzgLfZopf
         q8vnu6Wuwdy5B8yVoGkR0+r9mjGI9NeCrc7HR6DVeFgy9Jna7ZQ82chetjo44vbvn+LJ
         RtAKjWKfxhwrx+xprgxlBdY/8DXn3ba1MnpvFw+ajbuyUCk0olBgtmIWrp+c7gDGXVlQ
         kksQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796024715; x=1796629515;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8NRb+nJAEXqLkKWWHK+H3bihTK7+WDW1S50xq7lUSOE=;
        b=n8FpECihTL2mihlsa5yJ4nnutpA5494xiIpXkBaLaV2vMsJWas9+vEIVLdClpowuLN
         l2ddrO7SvwjpbvXw/t9AojV9gc+kFOnwjamXGo7HhFwYE2e/uH6MPAo36hLKkwH2KfMl
         RNXaXzssUwn41oeMQWVDhG2NA7HtlaUTvfpF7kh+2yN04XTP2eXXOdp+bXpK4f86C+XT
         XKWO4DtNbrSiFIOjNUSz+CAVDToaq/Gpr6P480/scdvmpS5cxTGvC7s4IpVMenyQfvAr
         nZrLL4l+0RO5feIydTf9yIW2noqxTZn74hkmGPyLKUvuFo3xMqu7GrYmdu6A6AoMAQ4p
         k51g==
X-Forwarded-Encrypted: i=1; AL+hErH73SwNLV3WHx8ilVJXb4TXm7eI2r1NYcan0uqQ9IidJw1lJSCn3k22cIUXT/YOHemE6UQql9QbKlvMfWGd@vger.kernel.org
X-Gm-Message-State: APuU4Z+eiZITh6yJ9/nfLv1i1FkPuz6Ci5EG4sPx6vzuAF4Kaoxll7i8
	wGpVwdysFthiap02hxo0hQ1TC89ksZ7XOT9hWQbP1kpQScuzUf3A/z1E
X-Gm-Gg: AZFdTZc5yh8zZ3wxpaXDJOCzLQMnuJS6EfHbV6sDljuQrhuWVorfQs/b4tE4bSYDjvO
	y0XFLlXF7xGay8lZoIeUF2lel2NOvfbegg6SLbyGF4abSHStOyi/6rPoFG3lHVobTbTIVzF2hnM
	nDp3FktzuU5Kfl7qDazqvyI1ShEg2uiPuQqGAwW/rpf1AM4Sf2MaE+m+uUKyeT32LBmbYlI3/4h
	dYPhlrK+mUHfY/H3PrZDkq/v8qJysDKyQTEyMRdT37DyGw3gn5IkZfjzR8dxfhNB1CwJoG3dl3l
	KpSmzSY2Hm+4R126yhiWtfTCdWA6hA6wNgN4CLMF+AuVKb2ZFb9PIoRxRYURWBbfNzX1DBPJG/P
	ueisDqfgD9Vvybb/0jvbeAw/Rabs4tCFlsz32wQTTYbL1EkQEaTMBQU/3ncMXfrySY2S6ThviN/
	uxisfxZ8id6ki3+k+2oDDb9JY/t1sI7MRT2Ttkm2GmfhJP2vniO7Q66wsw5+57saOSz+FJN6JrR
	6REVRLoJcu9mA9Nbm/7bXq1bQX8ljtsTlsN+abmGVkl7h7Fphc9M1+o53nz1vCH2Bucw3+t6mCK
	ScKIsTUJC+iMdgCprub/pHniT1aToBq2d2bz/y/qqxO9b9Utmd67CStKKPEDMyJ49IkHX+nkISI
	qJA==
X-Received: by 2002:a17:902:f549:b0:2f0:6a92:7220 with SMTP id d9443c01a7336-2f06a92742amr282754475ad.65.1796024714952;
        Sun, 29 Nov 2026 23:45:14 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad0:1caa::2db:4c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0457fd68dsm149152295ad.39.2026.11.29.23.45.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 23:45:14 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH 2/4] ASoC: codecs: wcd937x: check component match allocation
Date: Mon, 30 Nov 2026 15:45:00 +0800
Message-ID: <20261130074502.98224-3-zhiqizhangg@gmail.com>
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

Build-tested with ARCH=arm64 allmodconfig object builds.
I did not test on hardware.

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

