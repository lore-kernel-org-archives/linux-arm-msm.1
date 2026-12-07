Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608238;
	b=XruLAgdEmrj/yFWceJtry6viwUI2BJ9mHhj6H8l0rN/6n7hSiZ5XYrNeglzV+jNG3Av8
	 sqKDy0oBJIt4r4CDjgzmQkeZnnP4urg3CjTfVyC+F+/1osRJ5yzg9MofqZ89OiOOgdSLX
	 IPhNCfIyuPkQkcb5RDpV+bEJO5+SJVeTRAIHGR3PYWK5j+EyuYHSctgziu0nCqcXzU8n0
	 ogkNDN5nahaDXQtrcnf6eT70oDWvbddVAFcKGXRWiBMeHzUq0u/i8pZ7UdM/WejcfSk6D
	 H1rPwfouO9VDzcL8OODr8YuHS7mSOjyKlUZXT21QYWOcFl/aABkilE3lgIQDnbmJdAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608238;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=e9YRTsVb20/Wf4FbZ8l+pZId7ZXSzBUWLTfOZMX37Bc=;
	b=4g1KduZsEyY/pab3hib75iwz9PcMb2f6PWYzB5Fah0VJk8Li/nFLiNF9jz5HE9zo//JZ
	 nL5NW2KxcqzNr/2LpM62ZCkXnyntxrrIgTuBObTASCQulWjeqQhVnXxXDGp7mIcAoIAp4
	 /uZ2bAKO2fgmceAtoSREOjuszZ6oKB0zD7ltxkfQZzRNfQpkrCdhtdn2oBXB7ej/y9jST
	 SvaaNWd7TZIMnJOKZ+ZPb+xvOA0r64c8cPuUYcUlRLqQXhtOqu5+exFGFlF9FK2XNZqMw
	 59/Kqq1j8ZglBn/gg4UPMrBnkoc/aPqw3n/x9JuxQoVvO5j6zHSXkb8EAzLcESjuuAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=J01QOA5b;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Qb6xzGs3;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D56D1606A336
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 01:50:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D56D1606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=J01QOA5b;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Qb6xzGs3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796608237;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=e9YRTsVb20/Wf4FbZ8l+pZId7ZXSzBUWLTfOZMX37Bc=;
	b=J01QOA5bxfWNf8yAQe0vpSO565mppfsmSK5M5euf/PPNLZQONdAq36JZIdlYzvog4+fsnG
	YZ1hWkvN1DHskWfOEHYGKVHo+cMnQKwr8/O8vRzguu35S9G/VgcfGE9/V05fF+yrn3z5//
	UW5wldtMXm8zZidLuhkH3HJgIPf8oEQ=
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-147-Uo2sVll-Oay_TsQxset6uw-1; Mon, 7 Dec 2026 01:50:35 +0000
X-MC-Unique: Uo2sVll-Oay_TsQxset6uw-1
X-Mimecast-MFC-AGG-ID: Uo2sVll-Oay_TsQxset6uw_1796608235
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f5844e383so478540385a.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 17:50:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796608235; x=1797213035; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e9YRTsVb20/Wf4FbZ8l+pZId7ZXSzBUWLTfOZMX37Bc=;
        b=Qb6xzGs3yl1u/EpZg+3RX2P6H4MoWPuyTWKkfBdwmarwWbA0xx+bX0DU4CFoWBXqdW
         y1SFxI240pBfCzwE5ghHNF+j/qP2atPcSfHTOuDs8D+Gz3lUrf6QjrbqbyQrnsJHQbwP
         QUZchVXwN/Jafj+iOb/8n/YfPe9sL7YjivnX7GZ8jBJlkgyDxHv4xnvV+fneurqzoI/2
         Nk1K3BfUodUWJmiqCo5e8rC8sFCzGfdrAVFhtpw1lhAJOwNOIcjOjyd67PQ2xlr3zd62
         XtAFel/f/U02zuPK72TQe9kSnqShnsWkd01b+TqUrh7xWkbxaRXzt2tZH5JfMB2h4Y1A
         fKTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608235; x=1797213035;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e9YRTsVb20/Wf4FbZ8l+pZId7ZXSzBUWLTfOZMX37Bc=;
        b=I8mRSY7B3DO6HuZ9xfcMcX382asETtElXJfNC7LeY9OEB1DEORWfizoXepeS/qokH0
         P+uIkebgXYm9j/tZq1qiN1I3+DxFzMF2KM1RSq7h20L9abZ0W6DVzsT4rvCQerL5oLO1
         NfkYF5XX6FHBe4sIg+9iGWQarSQDD9qNuOtwF59rrfydPZizblZPDhwOp1qOdhX8eFE3
         ksUOzyKe47DvxEHCxwyAEOgiwaurjUpgYnM23+l0XrKAfxuyY57YLaYst0MwdmPkXDug
         pFA0vD5Zp8Rske0AjLp0ZCHYv0wTvfMgVazd8scr/avlx1X4Sm2SSF2u7GF03ErRwU6l
         iu6g==
X-Forwarded-Encrypted: i=1; AL+hErF3qt7cZeODoipm2+Opwb1Jt1s8dJujWXB8CJdqDqIK08Hs5qBig/iTnlSsNSm8q59zoIV8ma5/YHF1VqUT@vger.kernel.org
X-Gm-Message-State: APuU4Z+zilIXMVEhUkeMYewxBexH+tGIQpmitbITeitRIFNJUKZ2QHv0
	5nDPC7+B/EQFtqJDK+3nkMnC190Sef5gsKfFXZqd2grCjRKPt/cF1fjaZXvYW6CFIlXPmNIxh9H
	GCyemm3A6eKm3zKhac2PCvIF8+NV4mlClpHbiMe0++QGLV2m8DLSaJahCT/tzlaORhaI=
X-Gm-Gg: AZFdTZfgb2PX3rcQyTexvPVjZks2jbwrk/25KgN/k2+RuP69jmHXFeOFXgL5OsRAd2K
	pHT/OkhfKCIIigs9NXhymcasRbr+ZE7taMI0wRWxrxQFyJoS0RhZAHRskIdjOoUXCErSlb7O40N
	tc1VCb4HwltfnTzWdxVpKZlZpGH2Ra+8yKqVARDG2QdGDkj53bCIsXqsfz0oxTbBohHYZQ+fjBS
	McZFPRoeukmT67G3DU3j49T0yVA1FIJHRQ7IsjnH6SXFEcZpjsACNRj3tNw+iKpa/HP+mw7OnE3
	uTkR3yNEmRWcg6wKWUcKwe8eFf2F4mxiFeoquraC1jf5AhM2Uxv0Rdi9C4qO9tysBFWAUtLPmiR
	GESrnujVfFAnzKOIESIcHAPqfjH3zl9eyix9kqYUBWT7fs9GF/thSmUbw1LUIiOKd0TS0PKa6xs
	lDZRuwvRsCHWAWzqfUkpIEomhM2IuZBTvDbyvKGEHoZn3Om1Hu1d7OHRSO
X-Received: by 2002:a05:620a:4591:b0:949:9aab:9fc1 with SMTP id af79cd13be357-94a8279b69bmr1341792385a.20.1796608234995;
        Sun, 06 Dec 2026 17:50:34 -0800 (PST)
X-Received: by 2002:a05:620a:4591:b0:949:9aab:9fc1 with SMTP id af79cd13be357-94a8279b69bmr1341789785a.20.1796608234551;
        Sun, 06 Dec 2026 17:50:34 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb (c-73-183-53-213.hsd1.pa.comcast.net. [73.183.53.213])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f389ccasm805771485a.2.2026.12.06.17.50.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:50:34 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Sun, 06 Dec 2026 20:49:35 -0500
Subject: [PATCH v4 2/9] pmdomain: core: export genpd_sync_state()
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-clk-sync-state-v4-2-5990a685ecc6@redhat.com>
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
To: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Georgi Djakov <djakov@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Russell King <linux@armlinux.org.uk>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 =?utf-8?q?Artur_=C5=9Awigo=C5=84?= <a.swigon@samsung.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Hans de Goede <johannes.goede@oss.qualcomm.com>, 
 Maxime Ripard <mripard@kernel.org>, Saravana Kannan <saravanak@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-clk@vger.kernel.org, driver-core@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, Brian Masney <bmasney@redhat.com>
X-Mailer: b4 0.17-dev-7ca47
X-Developer-Signature: v=1; a=openpgp-sha256; l=1952; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=yXFPrBxlJSwK9J2J3LHM/kbV9arY64DEMfHMDPTU/N8=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFBK4oJR5PuX1EnO2TccBNpd2THu+9IvbUlT/s2qzMx
 0sm9s3Z21HKwiDGxSArpsiyJNeoICJ1le29O5osMHNYmUCGMHBxCsBEzM8zMsz+kfBh7cXDZjbz
 8mZO9599psbmVvUF+9yEmLVTnE/1MEQy/NNynqbH6N43Jadi49lDm00Kc35OW+KbqMhZccb9w9O
 da7gB
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

A single device node can be a provider for several kinds of resources
(clocks, power domains, interconnects, ...) at once, but the driver
core only allows a single sync_state callback per device. In preparation
for allowing a shared sync_state callback to be installed, export
genpd_sync_state().

Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/pmdomain/core.c   | 3 ++-
 include/linux/pm_domain.h | 3 +++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
index 964e44c2f78f..fb40827895df 100644
--- a/drivers/pmdomain/core.c
+++ b/drivers/pmdomain/core.c
@@ -2780,10 +2780,11 @@ static bool genpd_present(const struct generic_pm_domain *genpd)
 	return ret;
 }
 
-static void genpd_sync_state(struct device *dev)
+void genpd_sync_state(struct device *dev)
 {
 	return of_genpd_sync_state(dev->of_node);
 }
+EXPORT_SYMBOL_GPL(genpd_sync_state);
 
 /**
  * of_genpd_add_provider_simple() - Register a simple PM domain provider
diff --git a/include/linux/pm_domain.h b/include/linux/pm_domain.h
index 14e0e346c610..709f53bd63e3 100644
--- a/include/linux/pm_domain.h
+++ b/include/linux/pm_domain.h
@@ -340,6 +340,7 @@ int dev_pm_genpd_set_hwmode(struct device *dev, bool enable);
 bool dev_pm_genpd_get_hwmode(struct device *dev);
 int dev_pm_genpd_rpm_always_on(struct device *dev, bool on);
 bool dev_pm_genpd_is_on(struct device *dev);
+void genpd_sync_state(struct device *dev);
 
 extern struct dev_power_governor simple_qos_governor;
 extern struct dev_power_governor pm_domain_always_on_gov;
@@ -437,6 +438,8 @@ static inline bool dev_pm_genpd_is_on(struct device *dev)
 	return false;
 }
 
+static inline void genpd_sync_state(struct device *dev) {}
+
 #define simple_qos_governor		(*(struct dev_power_governor *)(NULL))
 #define pm_domain_always_on_gov		(*(struct dev_power_governor *)(NULL))
 #endif

-- 
2.56.1

