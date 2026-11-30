Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796024713;
	b=qWgOB8cE/K33SLTLQL+JuI9rxXtIthxQLUb4nieXhygIIuqrnts43rx1I+0bvs/jsHbP
	 30jJm591iuQsMTxza5gxGKkpEksLz5CoaNJrW0ecGVl1zd2iL+Rc5xg9t6AkvbFuymu3/
	 0AsQnfX0C8TbUW1QDRurbwg0YKwf4rw+K1WPJAqtBgAyMcvOFjfiVMivLmYhucw+vY510
	 vjwRWU4KgPPYExjlNUognGS4PJGelavA3ph43Pby/hFSAr2Rk+lW2cdFnrCFDMtwL9IJY
	 mC6lq0ywJdgmz70Zik0IMxQMm+KP9oyCPpKC68NrztctXVmAJxTwq7V+Ueg0rzmyFyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/gzkOjEU7UMSAtqjRPjMMlHNfeA1gfJigcwCFFLXBuA=;
	b=0ARYLfTBGDCTUMUyoMhAvxH6CT8X547YxXNuz9Tk0ntX9YNDJGSk4aVIJKtDLz9aHP41
	 EllVVJx/BfbGLY4oXy057mK9WfYPpqGBocCZU7KvWrmgTFCxwvbKExFbwrJQMsCh1+h0m
	 DQW8nE2Z1TIKunCg4Zrnzg60csAh82CW2qfjgOQDv+mOXyGXwE7AQOw3WiJYA3xjUUBGV
	 MpLqFVaF1bZISXYHgJkxmbiopVKdLMqOTSDGqyF8r7Hrr+jlARQqO6pot0Yt9nXylyE5z
	 f/WzMxRaPlMCbVjozPFQgL98mtSa/TeGzyfxzrqUZyy4JojYplttgUcWFuKePDFdJjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="U09e/ktf";
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52EB1606A329
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:45:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52EB1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U09e/ktf
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f02f04a426so79188115ad.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 23:45:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796024712; x=1796629512; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/gzkOjEU7UMSAtqjRPjMMlHNfeA1gfJigcwCFFLXBuA=;
        b=U09e/ktf8Atd7EnSdKM/RgKvTpJSmoXStiSfZT7NTSbPLDjxgAx+hn6fgj+c+FeAVA
         c3ubPa+5SeqygGZM37s0G8/O7jBHm7FgOJ5NkgTW8fqXnkCbS0GpWlLoly1014MQim6g
         8XZAG2DtAsUMY5S4GxsNtHf8HbkZxiBqwrP7ojgQr9JTVKv5fVr2xM9ueLJfDY2dTi7t
         xWqrdGd4I3yNwA/gfyQlaBHSPqdNHvdvaXPxK+H6uWgJCDXQCQGXc8X6XG+sl50RaIFD
         C6at/qJM8Ai9LVZrdK+YR5KbGpbWROgNN4FedLQi/L8Yf/Qg2T2k/V/v3ADhQAWGFIMs
         ZrwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796024712; x=1796629512;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/gzkOjEU7UMSAtqjRPjMMlHNfeA1gfJigcwCFFLXBuA=;
        b=nWfMhTJ4Vcod0Pc8jyuBxn5Nwr4aKfuqwcWNtIhQ0MUoeihMaXroinXtGpvE6SfaGT
         ieL1wT7Yb/Jfots2O1lO8DHWU0uEcWwReoBD8D1atxLEAEsITgLz3znZciLhuNjjUQUF
         cL/M4lz+PAgdMy6wpj3ra+ydy/HIN6C8ibxG5Ca7q92BQvyboIyT2OCBpVWNZv0AXNFe
         zJHWCGoNdF8grpKUH+RUD+GWKxSzj++KR521aTxwG1RHEbhh1q2GWWdwEPM2RXUWq7XX
         t397Kez2UnN2JYPfse0RoaRjda1y2nGXBY9Kyhyts97lqvnfIyJzUODvSOSl7HUJurvS
         3A3g==
X-Forwarded-Encrypted: i=1; AL+hErGefG9n/DixCeosuqHkcQ6GgDYwttjAS51VwdEvvkL2IHETfop2rw4P0vtnSX/PtkJTiJeosFMw7yg21jPK@vger.kernel.org
X-Gm-Message-State: APuU4Z9J5tBc8JV+CpymSYrTqqGWxn6fG2nC0n825oSL14PHdOrsAA95
	Qp9Qle+qMN4t9Lsgfd+f5j5eEoOEI+lD2QXoVH8kKfOfHZOFaw+fipNR
X-Gm-Gg: AZFdTZccMXgudggBznlKPB8DXLclljcEAygt//Idl8WwlmRdtSfyEntxXPii8+NXie3
	1ZyUzysHBF/hAqQSXfiV/yJR64RzliBZvTIBowgIYqp1EMUuFFkGwq5nTjEMuRaMfnBqPdrHN9T
	W3+tj7stNCKQ93eYySuetapDIvCX1JkRP0xxtxrtRbEj2Z07dZ7gwLbBRYExkMBlhtoVJp4Z2ew
	uP7XCufqgtk5u98GEYHgkrQqbqZHc/puhOo5+tJFkkOltE/44pRb5rKmRtQOsBivv7OcIhkKfS8
	1MRZdfLeC+zcZrbdbi0RmCRPOzSAb3nYNvIZfz88lvLz2wYmopuxK9Qn3PdYfMqMFmmYvG2irVW
	3S2PFS82hpN6CzOB4ZgTJm7vyZNh5mQyZe89dvkAJV6y2dCqu6nPqqnii5sAr7gtVC3ZE/M7PeK
	6Z1hhO0ywXY1vOv5K0KLKCjS/nqjRN3fbLJjLerFz74krANxtWSpQTrMoBrGz9drnr6KN0DuF0g
	UGxqSxWLI7a/uz6MqiviYGpLC8x6o+Z7TtsMul98ijFXbYNR0qv4fLQvimK0r0Ybm0ShgVd6/Rn
	rxG9ItoQ9rPpxhOzjgbmkHaCfKJrpFYGq9HcQKSHzRcfA9LzFDzAFCqTkS1xdUb2cDzai5Fpo9/
	Nmw==
X-Received: by 2002:a17:902:ea08:b0:2f0:4667:7e36 with SMTP id d9443c01a7336-2f046677fc9mr338573755ad.23.1796024711693;
        Sun, 29 Nov 2026 23:45:11 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad0:1caa::2db:4c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0457fd68dsm149152295ad.39.2026.11.29.23.45.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 23:45:11 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH 1/4] ASoC: codecs: pm4125: check component match allocation
Date: Mon, 30 Nov 2026 15:44:59 +0800
Message-ID: <20261130074502.98224-2-zhiqizhangg@gmail.com>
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

Build-tested with ARCH=arm64 allmodconfig object builds.
I did not test on hardware.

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

