Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389130;
	b=b60g/tMfjgz1ULn24z4UGJ9tHmMUsMj59YuIAb8r9El9CqYmFB+uw83HZWS+mJx73U3S
	 TaxsCACelWNYSGEMlx1eYgCy5buAaA63ivq21GoRy8iNvK22UfSAJ07gjI+s8qK71umWr
	 NnjdtYyRS9UQ2bSdzaCzf4cXs56evED2xjcYsn3/L7D2mCn2TD/goaR/VDObyQab+Xa9f
	 M3RrGn6lD7VestL0OVCU5Wl+nMllBArl9eWSBBAiKZThFCB6t3pD9XvJx9B0qAxbyLUu1
	 y+akKtKEdvZBs28fNFEjR8v+aROvVYFrfsxp3hL2tuirqVIRaVNe2OGMEdVt6QqPYGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DFedfuUcdAMDCTlz6aZ6pFKvOthOJExRutr1Bbtmcg0=;
	b=1AOYJspvLMfSMxKWza4iH6JNFTbh721Yo20ZwEBhhdPgqJ5QIKDKSBoSJINHlmYMiW55
	 e1Z9SuErcsMx5HPMqBDGs2kqFtwsJ06jHESY6ZfWEeYBBUNub7jh2Br6VsHWgCJAeI8dF
	 zJdHsifD4AU7vXpR31S4EtZecX3uIRBOiuil0XLjk7cSNIeoUy+X8y8IDVCTDulIBrwke
	 0FoGRHRsNVbpYrVJSkmEDUWHdDy6u0GPsHV3wlgku8pDmf1Edm/KPM01s0ZQHo34RgN+y
	 KTLEtfXy7iB4qLWAyTDoIrlo4Z5Eo5rmFMYN59j3Bwg5fdGih08EmIgEriDvtJ/WcNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=suL97jp0;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36386606A339
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 12:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36386606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=suL97jp0
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cdeaf4ea5e0so395052a12.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 04:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796389129; x=1796993929; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DFedfuUcdAMDCTlz6aZ6pFKvOthOJExRutr1Bbtmcg0=;
        b=suL97jp0iOT1QcBffeLLpJ+TaD3DlaTFwHK7DadXL7dNmhbn+BAssKrzg0S9rqVfy9
         qBn4ffiDx6TBD01EZVBOs3Q07h6GyRQVDlabDIkw+vUviOU68fdgbytLcmXm8BVw/4//
         Gt4gGF+MQdFRsBdliBstd9Lb+2GP4fne9i3rcZw02XYk7k+i6CHe9FqGk6KzMJnHaLnb
         CGxbamUSmVlfxSz+h7I8bk6+nj3UEehfRVDSlI/myK63YYQznCculQ4Mo0z9woXuvV4M
         oo8/3XOkPwsRZ6cXqW9Bc9cd4yQNKdQLo007BMT9fKbMQHss09i0FZoqxOVvEkXOCV+2
         Sa7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796389129; x=1796993929;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DFedfuUcdAMDCTlz6aZ6pFKvOthOJExRutr1Bbtmcg0=;
        b=0WsKCjBUoPuaXLNxEuQoUuRzDFaE6/aEob+3H0MM4TqUP39imT0f6WfFdrGcVyvQss
         43Ptc9kWSzyhW+JlvFgAdTHh6xQDwuvHLW/BXwTObvBzbU3AF7PneLYSe4QFs+VF4Lo8
         rOgDzUeiLDlPQKU5k/WHQ9tDb2nIuNpcNSnVSHR70Ig1hEuLnOrQ/NAO5h7W8U79Ap6t
         UI2EN6SDHuMb/oLScw3hQ2p0ckoTlLBodVzONqu+1Kg/yUZtTpQv/W/wlmkcSjAuc91T
         F8uNM5Qe8zecsRC2xHlajwciRneieEidbilkU5a89TBMGNX+6vxg+m+oZzGG+PZ1QUbh
         AolQ==
X-Forwarded-Encrypted: i=1; AL+hErGMtl/pqJBg3fVhqLByygXp8BvoMJaDBASUCNrNqBES4aR4psGB8tTYAe4hu8eQw2DuBUDZeG3Z6pE3zRZ2@vger.kernel.org
X-Gm-Message-State: AB4q+uHNTqMdjzf0dhd/hVZzQ0kyqCgbroSz4L1sqWJxDGtDwwpm79Nq
	3pHN++Lfd0xbEpA5rfp3eWqzYaY7/Gz6UsNbUNMbqrpoLRvkxI52HfVB
X-Gm-Gg: AZFdTZeUBEeZy/3tL298DMWC7LuQ91j5ScQu6VkuH3Y6Vh4FTz5nVeitgGsy8dkBDv0
	+XEFzqoZUvpv2kTxMaF/gZW/fzfbFx1r37yyr6NFI6rTtZFRqnoq+NNwWZpxKgrRfwNsW/5Tbex
	foL5Ug8MtZxm+LQOZPAmXdz8oLxcTZbfudAOlFxQhxQmKjByphKYgqiB4bRQWmSg3PJtvY4saYk
	GZIQNArmDkv6ZjN/cSLgEt/FuKzY4sMirmimuiKwCAqysc+hUTRSOfbMTUCJNtdB7pW9vgwj3AK
	Gxbrwz9J4qZDmMfY4RTjqhRSgAW1jGZN+mdR/5q9H5VizS74l7+2APk9wnuW/Tve1FOYgVlD9ql
	j7/lb44y7gd4KgCJSD/v5aviLh4CItyXv2ex3MSlEcyzIgpQEoFsARWcPh+8KoYAIGnGR9br4AZ
	G5MrZTpzHfcPsJvRjq842UDZlZ5hJcOXuXLQ1riah/NYDRx8/CqBVXNBUMWlNAH1xc1Pe25XiSZ
	iizPCXoZZSm4S42naoGFqdY0F4XOiFtwwdNc+97xB2XxyZoR6z47kzGwz9x3Hy2kPOpaLmBra4G
	ovj8yFK0y4FWeVAIvSXEZhpjtI8A358i6A12ql7oO+MR3/s9yeQ46rBqjKXgfKASbLfAqdSUGra
	u7g==
X-Received: by 2002:a17:90b:50ce:b0:3b5:35eb:5ea8 with SMTP id 98e67ed59e1d1-3b5e0631c6bmr1242526a91.24.1796389129307;
        Fri, 04 Dec 2026 04:58:49 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad4:154b::21f:db])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d9893asm9268717a91.16.2026.12.04.04.58.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 04:58:48 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH v2 1/4] ASoC: codecs: pm4125: check component match allocation
Date: Fri,  4 Dec 2026 20:58:34 +0800
Message-ID: <20261204125837.81419-2-zhiqizhangg@gmail.com>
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
ERR_PTR in the caller supplied match pointer. The PM4125 codec helper
ignores that state and can later pass the error pointer to
component_master_add_with_match(), which dereferences match->num.

The failed add also does not take ownership of the phandle reference
passed as compare data, so the current rx or tx node must be released by
the caller.

Check the match pointer after each add, drop the node reference that was
not transferred to the match entry, and return the allocation error.

Fixes: 8ad529484937 ("ASoC: codecs: add new pm4125 audio codec driver")
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
AI assistance disclosure: I found the bug. Codex modified the code.
I reviewed the change.

 sound/soc/codecs/pm4125.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/sound/soc/codecs/pm4125.c b/sound/soc/codecs/pm4125.c
index 22fada77b2..f5b37ec038 100644
--- a/sound/soc/codecs/pm4125.c
+++ b/sound/soc/codecs/pm4125.c
@@ -1625,18 +1625,31 @@ static int pm4125_add_slave_components(struct pm4125_priv *pm4125, struct device
 				       struct component_match **matchptr)
 {
 	struct device_node *np = dev->of_node;
+	int ret;
 
 	pm4125->rxnode = of_parse_phandle(np, "qcom,rx-device", 0);
 	if (!pm4125->rxnode)
 		return dev_err_probe(dev, -ENODEV, "Couldn't parse phandle to qcom,rx-device\n");
 	component_match_add_release(dev, matchptr, component_release_of, component_compare_of,
 				    pm4125->rxnode);
+	if (IS_ERR(*matchptr)) {
+		ret = PTR_ERR(*matchptr);
+		of_node_put(pm4125->rxnode);
+		pm4125->rxnode = NULL;
+		return ret;
+	}
 
 	pm4125->txnode = of_parse_phandle(np, "qcom,tx-device", 0);
 	if (!pm4125->txnode)
 		return dev_err_probe(dev, -ENODEV, "Couldn't parse phandle to qcom,tx-device\n");
 	component_match_add_release(dev, matchptr, component_release_of, component_compare_of,
 				    pm4125->txnode);
+	if (IS_ERR(*matchptr)) {
+		ret = PTR_ERR(*matchptr);
+		of_node_put(pm4125->txnode);
+		pm4125->txnode = NULL;
+		return ret;
+	}
 
 	return 0;
 }
-- 
2.54.0 (Apple Git-157)

