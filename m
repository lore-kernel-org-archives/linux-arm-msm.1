Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608250;
	b=1MmxxTvlwNl6c84UM5mD2TH5Lf1oaPiodE926f2kQW9wUTFzSukM45fZr6leB1WODSFn
	 hpUzCckmQm0som8/gri0ODLtaG/7x7l+u1MS0GP44S/HPSV2nrUCkVPAUStqfyc7mNqLU
	 LT1ihMKVWVt5bZGFqN4SRd7VoSGx2s1aCXcJYPXY2PbHuewauZ1Au26h0y+IeNSE6RpdX
	 6P++soBrXcV2gR79VojuEnTJYwX05V+sw6ZN8V/z37VDhPykHKJ7DpruxNMJq8KWZMVVi
	 d5F2r3T3zb5zgWomzVvknkpAuQ8/PN3fuMddXx43QApaFh7JQ5v+mB10GPhf4sxDlBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608250;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=2dgixKsLJneFk7nb0BNEKURYZg870fPb8RXhNGbOHHc=;
	b=S6jxpikXb9d3IxweKu15AE+/CQ1AhmpSMIKjlXDTr3aGXpKV9ccIR265HpkvUxrPr8gN
	 53crermsm5eMBwa3vfwhZhwR8+s5/+RcWh9WZtKAm3xG5FdizmlVF1oeFlemn6xCSOODC
	 kdonm5YnwU0IUHFNxIs+kTfnD0liyzLKu2vU14TSMnLxyId6Qy4vCflJe1zp4Ao8CgIU4
	 bpN8E0DkecfMpzWSpv6MAOvo3w7A22gYAsWn3i5mGVyMIcXpcuN5Dljj87TCF+T7EXwy5
	 OxcbuHlTDdNMbjMWEONCC6PSkxF800GThdCRYGiGdLK8zK/7GBQFtDI9D3sQGFdKQ7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UjU9+M7w;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LniE2KBB;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7A94606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 01:50:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7A94606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UjU9+M7w;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LniE2KBB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796608249;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2dgixKsLJneFk7nb0BNEKURYZg870fPb8RXhNGbOHHc=;
	b=UjU9+M7w9Pi7XGFSoAvKkR7Po7+saWmkoI2LIFgpE1wWYyLdW1MmOFUz+yf1gV4rXlsLz5
	9y/rnASkVKvmO8Mt+ubjUTH2ekmm0QXvultjeu+j//1cE64Ixq0drL3dT4LzaiLdSAUGO3
	U0GLbK2SFctSfipIqKZ4Jx6ok4VSeAE=
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-441-NOX3QzOxNCmpAZSQryNRQA-1; Mon, 7 Dec 2026 01:50:47 +0000
X-MC-Unique: NOX3QzOxNCmpAZSQryNRQA-1
X-Mimecast-MFC-AGG-ID: NOX3QzOxNCmpAZSQryNRQA_1796608247
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e2a69fd42so54095801cf.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 17:50:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796608247; x=1797213047; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2dgixKsLJneFk7nb0BNEKURYZg870fPb8RXhNGbOHHc=;
        b=LniE2KBBT5wNznOg56OWSXu+fGL3DCZP/QoQ7oQ0EDkoIUnmnvWe8Fl+PfrhtCfEXR
         9rPMnVBggTdLRSFf1VKEK8gTvEI5nzt+kOJfTbYDc8slOzr26ex1AMdjjJzablzvoU3O
         /9cKNu3rdrBC9El0GTMn0K9Bsm312+4q2H5BrlZXXF1FBcwdgUOy6SMDgzhHu8LIG7XM
         X9XC9cU78uWifWFi7Gqc8iS+bCUEiQEsHCyqNHGnzxgn2TJQSGiJjzipJUOOb9RnoxZ7
         wkjIvUfDlD2OhsTyv88LPny++LuMVnJ/iAVv8p37Pg0M3NcH0b7cgsN54xfFrT2sjgZQ
         B86Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608247; x=1797213047;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2dgixKsLJneFk7nb0BNEKURYZg870fPb8RXhNGbOHHc=;
        b=Z64h2LadzrdTnHaR0IhsOBn5c4X3IP6/4DJ2FHm8zWxPt5VnxApw3eXYBhzqZui2FN
         8/ILgi32lb9VyKcVHLFPdo7eyboImperxPzK+OX1lQnZLyeynHgzhYTb5YeqwZ0NEnQ8
         hx2vzv5j8+UWxlS7BXFQ5xRqCA1oGFsFAwWCP1rVsHEm9IEBWpdOa0/1QtvXgjF1Stu7
         q2/+cFAqT3ZrjWWIiwjdMUH4E+RRCPUU0u/4vOu2IeSPlSAOR/vrbSSKFutYzf+coDI7
         eSUXNGzgmJGynRatTODG7ab3ubnt2DA1vyg2d5WifGXVImmuXb4fH7M0JElFhNEDFno6
         Ql2g==
X-Forwarded-Encrypted: i=1; AL+hErHps38vys7ib27HHEbms27eEMagMsjJMCaMyjbwb1vM+9+MmTwF3p4rbVjmb75IwaeRZdvCor2+GtdFn3Ty@vger.kernel.org
X-Gm-Message-State: APuU4Z/W07SHxBQPd2tzb203kSV2CnJzty0safx09L0Ar/1Hd1tEjLew
	o/nj5ECiyaIM8GoxLp2k86jk4Vv0+i5k3TmKSs1rRfOPalrXraQPZmeZUxYgyxYUcClU0DJzNFl
	wPWzejhM2H3Q6AJOUGVOKdGcBu+KcB/PuZ0BCmEM0kmRSC06Ev3SDjqMV2nxITMFgA0g=
X-Gm-Gg: AZFdTZfzBQ2G1hIfk122m7qM5daKrLirHrBQGC4sM7p4MOtpYvRGKWW2z58UL2Ggy6W
	sWVdKpFK0K+Twj00PHOr6K6Mx1v0e3u4FnNVt7rbvtg8hKSOnEY/GAwkHn8xolgH9I1HNljp62W
	y4zqcWm4Ch6rdXoPS2pt5l3EaLm6UMTX+zu4kJCbmqYEZS8gyD72lMf9d86WvvYovMGyoFWOkAW
	jkcEs1xHBMBWc/1MpRm5HXfp0ueEacxRjTvWTYKf4QmHtlRbIwqi12GFgHqdmySTlE1SaDHcGO1
	wS1Tig8GXZ51MufnooNg07bWzddXpyLRtv3s0o1IAPRT8d4u9BnazezPmM9ytUAIQHciF7iI5/k
	F0kq7Pf2b1FQ0inyhsolKcUP4HRduwki0Bczd3AzuUZnw+y8NS84LBPgqnz4PZUMM/E1AKsUH3P
	YIhDHWXybJ5WyTuVphnJFWFBAdlhpq+OoN58JitUNJd+efYsLJGv7BYn0G
X-Received: by 2002:a05:620a:2610:b0:949:71fa:5b0f with SMTP id af79cd13be357-94a82f1d96fmr1298550385a.61.1796608245654;
        Sun, 06 Dec 2026 17:50:45 -0800 (PST)
X-Received: by 2002:a05:620a:2610:b0:949:71fa:5b0f with SMTP id af79cd13be357-94a82f1d96fmr1298548585a.61.1796608245229;
        Sun, 06 Dec 2026 17:50:45 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb (c-73-183-53-213.hsd1.pa.comcast.net. [73.183.53.213])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f389ccasm805771485a.2.2026.12.06.17.50.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:50:44 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Sun, 06 Dec 2026 20:49:38 -0500
Subject: [PATCH v4 5/9] clk: set sync_state callback for all clk providers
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
Message-Id: <20261206-clk-sync-state-v4-5-5990a685ecc6@redhat.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1444; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=m9WMADNBpgy30H8Y0aUNrE2PAVybLrdGZDD6Axyxp2M=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFBK5FqS+RPu/hzacqqs03e/nZlurji+YFsn1NvmXFw
 fFs08VtHaUsDGJcDLJiiixLco0KIlJX2d67o8kCM4eVCWQIAxenAExkQy0jw/z5zOYSl9VUpmho
 cnPtvLDOdfVO0/t356+TNbr6lLtXlpOR4ZbAp02FKziEg6srOKeuWyW7yOCsmtisJGaTxqWsiSk
 JzAA=
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

Set in the core clk framework a sync_state callback of
dev_shared_sync_state() for all clk providers so that unused clocks are
disabled once all consumers of that device have probed.

dev_shared_sync_state() is used instead of clk_sync_state() since a
single device node can be a provider for several kinds of resources at
once (clocks, interconnects, power domains, ...), but the driver core only
allows a single sync_state callback per device. Rather than have each
framework install its own (mutually exclusive) callback, the clk, icc and
genpd subsystems all use this one shared callback.

Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/clk/clk.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 2b983fcda3d6..574a2609a5f7 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -4556,8 +4556,12 @@ __clk_register(struct device *dev, struct device_node *np, struct clk_hw *hw)
 	core->dev = dev;
 	clk_pm_runtime_init(core);
 	core->of_node = np;
-	if (dev && dev->driver)
+	if (dev && dev->driver) {
 		core->owner = dev->driver->owner;
+		if (dev_set_drv_sync_state(dev, dev_shared_sync_state))
+			dev_dbg(dev,
+				"already has a sync_state callback; it must call clk_sync_state() to disable unused clocks\n");
+	}
 	core->hw = hw;
 	core->flags = init->flags;
 	core->num_parents = init->num_parents;

-- 
2.56.1

