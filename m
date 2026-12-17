Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540149;
	b=NJUHT5aDfc5ht3OlKTUJ5lSfcg1nmdpJ97qD3ZQSAKH6ntdiyeG5oN5Lvk1lE85XaPq4
	 HfiolQeXm7kHbjNXFdLM3X+hLrny3l+wZnDI5QPwUf/ktbmISUa2/ep0VIR56N6SHy9U0
	 GZBeMpHcB6uUm9oslN/zl9whcWl4ZAFUg+CqOyLGT2fOvWSZ8iw24DuL+sshcXED1hkVw
	 Ez0/HBQycixqkgWpKgZc/YhA2cR/N9vtM98YTBU02N3seGDWi3BJwj36vgZmFGcXTHFr4
	 XqsGoRcE27CYI8FMWRs36yHTyZeyq3DbOODuQNKt4ltNCaYX9vYIyMw2+Aq2LmUDdOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K77K8U7mOH1FpapCx/0cxbTAkMJfAdv/amyqxLX0tJk=;
	b=Xde+y8C9rUUqqDv5YzVTmE32x/QVTM6W7cjr/cy7+pY5X8bfxr9iXn8BfaCcltTBTNOu
	 4mJ83CXfUsTfGcXzEudXqF3pCIk6n+swQb9B9hXC4s8BQ71nCMm5hFaSW3bbfQjzlASVv
	 eZ+VETi6zlBQXSliPyiwY4ArvX+Y+RSn07FkB3HzlR/ChIty98urp3JNLPUzFCVrxJTp7
	 IM7OZZVWE12ISGNYrPwGwLU5N/nQh49XGVypYmZThgA7tTXAGY/SSSi89MtGd3q1MHTSE
	 A9xvVjgBPaqRNi0P0bzpTkyvXFe6t9vktwcNeXrzrJV4z80EjDFBwiuaI3A3k3mZ5mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q5SuCK5i;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37376606A695
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 20:42:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37376606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q5SuCK5i
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94c649bfee7so84330085a.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 12:42:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797540147; x=1798144947; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K77K8U7mOH1FpapCx/0cxbTAkMJfAdv/amyqxLX0tJk=;
        b=Q5SuCK5irrGRpT13FZ49g7fuSrfWd0rb4cxDx7Y6gIvGQ5v7Fvk+w4OPQIloJPmmCr
         6MOyI7iZ1wNnbmsNVlGImkrMC5Papshr5ErVeYzcmTmLi5pNgS7iucGj2si6eCk6pGM9
         opquO555k0z2bNaxtz429DnCckn9j+Bzd3NflnxbZSqUQ2TXnjTa56R7s86AvKzhnENO
         YirH7ZfQKVy4xCIJAEipiUDxb2f0RqYLUhyA/3+vZfMepmJLFGCMGTaEZiQGdl6SgP5L
         fFybMQpbx40fOMfUAzTO+B8ymPwG9FByg7h12dacXKob9h3ZxRNzFwVEjMl3IXLgNOpJ
         uq6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797540147; x=1798144947;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K77K8U7mOH1FpapCx/0cxbTAkMJfAdv/amyqxLX0tJk=;
        b=BMKD7Vf8yUZ4HtQZJpmLXgECbMSS8rK2pip5EkkmTMeXesYso/19JcpMvjo2dQGsoJ
         dyys51r/V9EjTnO47exSqNOUh1XkJSuiSaiq4JlAuqSC3Qs/Xwv4uFGx2mStvUZGfKwZ
         N8ghCT1WobblBQ91oP2PpqIAc+PyXyAC/aFgBGI7AiWnE+JLn8LJxgmTEdYmZj+MeJgP
         uDlytbjFCOSdWux3ZwmrmwDn6e5bvv1xbF14dAOttVkcM8qKRzywn3yPD+7PpbJUBZwo
         59/uo7TQ2dRK5nGT4J1aEX6LkfPTlr1uWHyn9kA5Et6MYJLJrjn64O30Tm3lUL0mlOBE
         JGpw==
X-Forwarded-Encrypted: i=1; AL+hErGIvSq5ez4rxQi2rXA1YwMzFb0bdy+S/StiMPNaiVhw7wCZuAV4LolaYJJqoxb8mtxmS6pk4WWK+yn6+EBi@vger.kernel.org
X-Gm-Message-State: AB4q+uGy8mDCSjGkncAsAJkUt9/U/FOyX0+Y2spnovDAjgqZ5J15dlzy
	DwXowYkTZY6MrgPT84DBz8rNMW8qHDNKl9tB3uDTahlzgfuSu/5X3bGC
X-Gm-Gg: AZFdTZcqEueVwFAqDJ6Ajw02YB1mVd/WHZdEsjEdzFRiIf4n4tKZink4VDxCplj37dJ
	kVrBB+m5CSM69VBuwWz/Puc2R1GdI1zyaE//hu3aVtP7wRE3HaxEnh5sGYWCqCsfAJwXe798As6
	xJuGeYM1fG/hvo0cZBnbwn/NjzoIbBoSj13B65lb99RqW6LHZzBgD/fi0aRsgoSveAEMjrtsvy1
	cRHV7acOO3rGujlMQoUOq+Iev3Y5KB1rifOr2Q1bm+2cvmVnDKEiyHSr6USNjVmtI7HAbx7ptOh
	Dusg2YlKJEIXBCfKcONJlDoYOnLFGdp+rfs1sLt0svq3LkId3O4EmlK6lWaSl60+AXdpAGSKiSv
	JeROZ+SxMgb1/6tdqjNtH4Lc1PfjcfPDsse0zmYLP6dwkSZia2bHSZdNsLOUTWzxRK+mr+4oENG
	+RFeCTpQ8bsGSFP4R0+SsCXriWpJ/qNrG32YwEHwfgqxrbID35SRQu8Tdcg9lpxGeXl6TKN2t9H
	thVNDJ7ccQIllj+zZ8BaDWW/xbFWr6piCId9795G9DAEuDBZJ1EI8FJ7gb2khoCnzshx5xHqe0h
	1aPh7MCo11Qv9zbp44AdPBlPoRDEeAHRCRSlvnoLbyNvtnOQubxme8uZQviXZp+jj6USsuTZgm5
	kMIl/v7BeYbOmbN3yXWbvKAdnOBZ4HwwMn9AahiEH2Iix2/ovN9Wf57muwnjAV379GWNRNuOWXc
	3vc9u3thcFSFm4Ia1lXywyFTwdKxE/I/qkWWQ29rx2rN0tP34/brqKXjOLb7nWgetZW8FFE+kP8
	mAsegrppx+pU0u9JNp1YyOkUFO8KhFsuIIS+8CWA5MZjS0Q5WxNd4nTY0Gmj7mPW+lObPlTqzNU
	iqs7rIts3e8=
X-Received: by 2002:a05:620a:410f:b0:94c:99b8:1d4d with SMTP id af79cd13be357-94f11149d39mr591029085a.14.1797540147049;
        Thu, 17 Dec 2026 12:42:27 -0800 (PST)
Received: from LRMS.tailf8556c.ts.net ([2600:4041:5051:1300:ccc9:a930:d3d0:1d4])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d82361c3csm448055785a.39.2026.12.17.12.42.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 12:42:26 -0800 (PST)
From: Jesse Casco <jesse.casco@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Abel Vesa <abelvesa@kernel.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Herman van Hazendonk <github.com@herrie.org>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] clk: qcom: gdsc: Use devm_pm_genpd_init()
Date: Thu, 17 Dec 2026 15:42:23 -0500
Message-ID: <20261217204223.54227-3-jesse.casco@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261217204223.54227-1-jesse.casco@gmail.com>
References: <20261217204223.54227-1-jesse.casco@gmail.com>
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

If gdsc_register() fails, the power domains it has already initialized stay
registered with genpd, while devres frees the regmap they use.
gdsc_unregister() does not help, as it only runs after gdsc_register() has
succeeded.

Use devm_pm_genpd_init() to remove the domains both on probe failure and on
unbind. gdsc_unregister() still runs before that, so it only has to remove
the provider and the subdomain links.

Also remove the links when adding the provider fails, as genpd does not
remove a domain that still has subdomains.

Fixes: 45dd0e55317c ("clk: qcom: Add support for GDSCs")
Suggested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Jesse Casco <jesse.casco@gmail.com>
---
 drivers/clk/qcom/gdsc.c | 27 ++++++++++-----------------
 1 file changed, 10 insertions(+), 17 deletions(-)

diff --git a/drivers/clk/qcom/gdsc.c b/drivers/clk/qcom/gdsc.c
index be9c14eb7..7ccf6fc6f 100644
--- a/drivers/clk/qcom/gdsc.c
+++ b/drivers/clk/qcom/gdsc.c
@@ -426,7 +426,7 @@ static bool gdsc_get_hwmode(struct generic_pm_domain *domain, struct device *dev
 	return !!(val & HW_CONTROL_MASK);
 }
 
-static int gdsc_init(struct gdsc *sc)
+static int gdsc_init(struct device *dev, struct gdsc *sc)
 {
 	u32 mask, val;
 	int on, ret;
@@ -522,7 +522,7 @@ static int gdsc_init(struct gdsc *sc)
 		sc->pd.get_hwmode_dev = gdsc_get_hwmode;
 	}
 
-	ret = pm_genpd_init(&sc->pd, NULL, !on);
+	ret = devm_pm_genpd_init(dev, &sc->pd, NULL, !on);
 	if (ret)
 		goto err_disable_supply;
 
@@ -645,7 +645,7 @@ int gdsc_register(struct gdsc_desc *desc,
 			continue;
 		scs[i]->regmap = regmap;
 		scs[i]->rcdev = rcdev;
-		ret = gdsc_init(scs[i]);
+		ret = gdsc_init(dev, scs[i]);
 		if (ret)
 			return ret;
 		data->domains[i] = &scs[i]->pd;
@@ -666,7 +666,11 @@ int gdsc_register(struct gdsc_desc *desc,
 			goto err_pm_subdomain_remove;
 	}
 
-	return of_genpd_add_provider_onecell(dev->of_node, data);
+	ret = of_genpd_add_provider_onecell(dev->of_node, data);
+	if (ret)
+		goto err_pm_subdomain_remove;
+
+	return 0;
 
 err_pm_subdomain_remove:
 	gdsc_pm_subdomain_remove(desc, i);
@@ -676,19 +680,8 @@ err_pm_subdomain_remove:
 
 void gdsc_unregister(struct gdsc_desc *desc)
 {
-	struct device *dev = desc->dev;
-	struct gdsc **scs = desc->scs;
-	size_t num = desc->num;
-	int i;
-
-	of_genpd_del_provider(dev->of_node);
-	gdsc_pm_subdomain_remove(desc, num);
-
-	for (i = 0; i < num; i++) {
-		if (!scs[i])
-			continue;
-		pm_genpd_remove(&scs[i]->pd);
-	}
+	of_genpd_del_provider(desc->dev->of_node);
+	gdsc_pm_subdomain_remove(desc, desc->num);
 }
 
 /*
-- 
2.56.0

