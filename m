Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608232;
	b=3FxLODPaSNKWPb0N2wpBEa+3cixabVs5Cu6prHpEmaSuV7HU6NKlqyTDHsiwN9av7JHD
	 LlaHCirn/Cu76+BmR26A6TYIzwuJpXTKGxygdnreyH2zwjAJI3rulX5F5T2jy5WBL//ou
	 UDWtUp4Wu+lccOYVcIM69eqzWwqBIkWMi89JULievWpcOTLMjfd6gcGNuXwxQpxJ8KI77
	 8F3rzEdLu5hBWovf8J55Icd0JAttuP9HmAIhTEwsyj+5Jej9HD1S8biRLp7KWUJK5X4Ik
	 eWRGUEt8uUXsMYT/iseknaSfOH6juP/of+AugsRDbBVWnz8vsY8cEy3L7tN1foWShbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608232;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=I8hj/R1SoTthjqDaxPA2sdujIvEAc6k3ph/jYhbHRLo=;
	b=KBH+PlpUTSTATXSdp2BjE4Z/fhWw4VIeI7GcCBgEShbsAo1Iis4wCQqJiGyN5DuSm0HS
	 h13tEw+lEN23Nq8B8LGMRVEwqioFq4PQcrrMeyBS+d3TKogeUeAasE6mQ9uhuksLJi+N1
	 I9Fu+BhnjQiXyDluP0qnEQHZr1XuhnWbDsJp0gO273mEDvwe/7mffQuZ1m9a5HtpEd203
	 erurSZvvdkRthdSKtuKFuAN5pjhdTRHSf/3rjEIYMRorIHBInEBwS8iaM9BMbyJ316Gy5
	 vOQinHfz1HUbbum3z5XPUc8bNBJvZVITq+VvnR1h9Sbtvk//qk/y4rtKG9r4q4PLSLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XlkbF9wO;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="qQ4nbAq/";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF023606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 01:50:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF023606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XlkbF9wO;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qQ4nbAq/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796608230;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=I8hj/R1SoTthjqDaxPA2sdujIvEAc6k3ph/jYhbHRLo=;
	b=XlkbF9wOT8/ECrgAk++EC+2gXut5cu9r+XRrxTpKHCJWgkio0GgLNx2ezBZ3RFuuIDmwSX
	9Pt5PnrpKSodBB5HcceDgjt8haq+urSMPjQfd9adHEhj5o3DP9eU/8ifKWZ1QNcnPSciG6
	O8HmvAaDOQfRUiEnrv1RDM19fk2ULNU=
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-350-O1z8OSsTNKO4ECB1bwB_QQ-1; Mon, 7 Dec 2026 01:50:29 +0000
X-MC-Unique: O1z8OSsTNKO4ECB1bwB_QQ-1
X-Mimecast-MFC-AGG-ID: O1z8OSsTNKO4ECB1bwB_QQ_1796608229
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-934963b2bc0so504922785a.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 17:50:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796608228; x=1797213028; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=I8hj/R1SoTthjqDaxPA2sdujIvEAc6k3ph/jYhbHRLo=;
        b=qQ4nbAq/d/BqpGqXZMIABI9wRxCVd3HmlsHWcvLMCidFtwvq3/bOS9LzoF0x5eRTta
         WrVZTKOmNOJ8iq/it/Ky4PQo7OUYurKj6qlt1/BpG61B/aeYGB7RLCy0h5JfBRUjE+hj
         GSUIe5qSTTgw6hv24OS5M0mQxPoDgO+5xdBmwAAJdAg2NWlBV/q/FnBty6RbtRfTnTQp
         YLj21ZyE5rK3n7JpkrIccjrvODqxtTfJQopmqqEga1EsvC41lnxt4bxxChqj+FS0KhnW
         l9qM374myJLWTZ3mdl96ucdetyrzPZJsaB8wNXEhpC8d1Yp0klbUSDVS/qVUKcFRtvL/
         +WOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608228; x=1797213028;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=I8hj/R1SoTthjqDaxPA2sdujIvEAc6k3ph/jYhbHRLo=;
        b=Ij0I3inn77yU8zbovLPn6XpN8mdVaijkFVGXYhhhRHcXlp83HveqF/oNC3+iaFHeHm
         7KdQur0ICC7PAi/4Csca5JvpLU9ujTXOM+dUjJg95vLPC8uExflFApv0HQepFi4S4F02
         uOwyqljvbt1MsXRwuU//sI2fl5ToCwrZBN09KCpivOsbNrqSnqoWCWGxoE2qqvGRZ9uZ
         Y+WNpszRushH6ELzrnbj0Sq/hhJX4yZgcdmP9Gri2AgVgi6b9HAFxPnC9INCuc0Pg0e/
         XOpZGHyHKXKetLFuP2K3uF+eEKyCtixTn6BHPASR2uM4he7MTKD/E/mkErhUIAtmxUXP
         cuOw==
X-Forwarded-Encrypted: i=1; AL+hErFeaDnfMZRkE+KZEEh39BXnbLk1ydYvtBtY11Yhq/nv9KnrUoJmoK0JAHu7YlzGvJpzWvTYoOtcGFldF95Q@vger.kernel.org
X-Gm-Message-State: APuU4Z/TFR1ro7wSj9Vkzdh/lNA7zwXTpXSYpajxSo8Bw636y47qN/fq
	ruVe1xaB/1zUT9OZMkXkZGmbV5QGXkVDFJ2tHhPBHbwmcybOkHjF9t+UBZ8wJ58VLQIs+hwVdnI
	7056EXq3LV0IAR7Lhb79LMg2xqyE92WJczver92yM1TWCvK7OWj67lynDHA7jyRskT7w=
X-Gm-Gg: AZFdTZfUa4kXYCPrxZe6yjQbuEAD9Z9nJJsklpEqiiHyJRkU3bGpJ3EwoABenu1J4Ke
	dluKPES2L2PHy+bNgif9QybGSm5dJ97M910bRk5EGi8i5SLXpJsbCKjZjVoEEzp5fLWT5Wt0DRY
	50PAYe6e/4BPxbvN/UimDkeLJXvilD8ik3AOplpjpAcLcroEchnTSk76hv/O29m4/jygiwANmcK
	KrA4/DD03cS0+WdMMGHCOQkMzUYOMWMa0SULyu4CWep5Hc8vQpEJb+wBp3+5wt+In6ccNRSjNXG
	hj0jJwhO6U82nBEXeiu0AeOBBWX1lC3qGrAGCGUOD40UqFTHNlzM9QAKTJJgySnefdfFjF+/J4p
	GRkQuBqExiiB8VMB9tnXxzeSJ6Z5Wx8UAjpX4la/NFs2vBWheMXYpxBDqGmM8qObNdoBT6yKfxw
	5bA7ojBKhGSHI33Vlflg0MdFRrRbp9U+s50rARK9T37S3Ncos+SjfdpMax
X-Received: by 2002:a05:620a:4492:b0:93f:3e39:efa1 with SMTP id af79cd13be357-94a827e2bc4mr1482467485a.23.1796608228389;
        Sun, 06 Dec 2026 17:50:28 -0800 (PST)
X-Received: by 2002:a05:620a:4492:b0:93f:3e39:efa1 with SMTP id af79cd13be357-94a827e2bc4mr1482463185a.23.1796608227772;
        Sun, 06 Dec 2026 17:50:27 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb (c-73-183-53-213.hsd1.pa.comcast.net. [73.183.53.213])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f389ccasm805771485a.2.2026.12.06.17.50.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:50:26 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Subject: [PATCH v4 0/9] driver: core: add a shared sync_state helper for
 clocks, interconnects, power domains
Date: Sun, 06 Dec 2026 20:49:33 -0500
Message-Id: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBG4auQWTsJLQbEqxgWtfzCiKmmU4iGc
 HcrLr/FeyspokDpXKwUsYjKM2QcDwX50YUBLH022dLWxpaG/WNi/QTPmlwCn1zfVGjRVMZSjl4
 RN3nvw0v3t87XO3z6XWjbvmlqudtyAAAA
X-Change-ID: 20261201-clk-sync-state-8ad73e9e7312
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
 linux-samsung-soc@vger.kernel.org, Brian Masney <bmasney@redhat.com>, 
 Alexandre Mergnat <amergnat@baylibre.com>, 
 Jens Glathe <jens.glathe@oldschoolsolutions.biz>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Xuyang Dong <dongxuyang@eswincomputing.com>
X-Mailer: b4 0.17-dev-7ca47
X-Developer-Signature: v=1; a=openpgp-sha256; l=5083; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=GylXVyfTu0AhZqOGeiRIBnaGGFCwKf4dhk0u5HjSrWk=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFBM7LdYorm5uuYnaWXjnJIawiRly3Ura30aN96fKP7
 Rv7Aio6SlkYxLgYZMUUWZbkGhVEpK6yvXdHkwVmDisTyBAGLk4BmMgKcUaGY9/9ip+qXpl+p8r7
 rW7K6vrH6U57I6anKWvrP/Rc2JS8jOGfPvOVK8+m/5VLNOidMu15tf881wSNpVOFF37PNt6v4nW
 dAQA=
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

A single device node can be a provider for several kinds of resources at
once (clocks, interconnects, power domains, ...), but the driver core
only allows a single sync_state callback per device. At the 2026 Linux
Plumbers Conference in Prague, the discussion settled on rather than
having each framework install its own (mutually exclusive) callback,
the clk, icc and genpd subsystems all install this one shared callback.
Because they install the same function pointer, there is no collision,
and every relevant framework gets a chance to run its sync_state
handling once all consumers of dev have probed.

Merge strategy:
- My suggestion is for subsystems to leave an Acked-by, and merge all of
  this through the driver core.

Changes since v3:
- Drop the list in the driver core; move to a shared helper based on the
  LPC discussions.
- Export genpd_sync_state()
- Allow icc_sync_state() to be called for any device
- Have interconnect framework set icc_sync_state() for all providers
- Link to v3: https://lore.kernel.org/all/20260626-clk-sync-state-v1-0-4156d8196dc8@redhat.com/

Link: https://lpc.events/event/20/contributions/2504/
Signed-off-by: Brian Masney <bmasney@redhat.com>
---
Brian Masney (9):
      clk: implement sync_state support
      pmdomain: core: export genpd_sync_state()
      interconnect: allow sync_state to be called for any device
      driver: core: add dev_shared_sync_state()
      clk: set sync_state callback for all clk providers
      clk: qcom: remove icc_sync_state() callbacks
      pmdomain: core: use dev_shared_sync_state instead of genpd_sync_state
      interconnect: configure all providers to use dev_shared_sync_state()
      interconnect: remove icc_sync_state() callback from all drivers

 drivers/base/core.c                    |  30 ++++++++
 drivers/clk/clk.c                      | 132 +++++++++++++++++++++++++++++----
 drivers/clk/qcom/apss-ipq5424.c        |   1 -
 drivers/clk/qcom/clk-cbf-8996.c        |   3 -
 drivers/clk/qcom/gcc-ipq5332.c         |   1 -
 drivers/clk/qcom/gcc-ipq5424.c         |   1 -
 drivers/clk/qcom/gcc-ipq9574.c         |   1 -
 drivers/clk/qcom/gcc-ipq9650.c         |   1 -
 drivers/clk/qcom/nsscc-ipq5424.c       |   1 -
 drivers/clk/qcom/nsscc-ipq9574.c       |   1 -
 drivers/interconnect/core.c            |  32 ++++++--
 drivers/interconnect/imx/imx8mq.c      |   1 -
 drivers/interconnect/mediatek/mt8183.c |   1 -
 drivers/interconnect/mediatek/mt8195.c |   1 -
 drivers/interconnect/mediatek/mt8196.c |   1 -
 drivers/interconnect/qcom/eliza.c      |   1 -
 drivers/interconnect/qcom/glymur.c     |   1 -
 drivers/interconnect/qcom/hawi.c       |   1 -
 drivers/interconnect/qcom/kaanapali.c  |   1 -
 drivers/interconnect/qcom/kuno.c       |   1 -
 drivers/interconnect/qcom/maili.c      |   1 -
 drivers/interconnect/qcom/milos.c      |   1 -
 drivers/interconnect/qcom/msm8909.c    |   1 -
 drivers/interconnect/qcom/msm8937.c    |   1 -
 drivers/interconnect/qcom/msm8939.c    |   1 -
 drivers/interconnect/qcom/msm8974.c    |   1 -
 drivers/interconnect/qcom/msm8976.c    |   1 -
 drivers/interconnect/qcom/msm8996.c    |   1 -
 drivers/interconnect/qcom/nord.c       |   1 -
 drivers/interconnect/qcom/osm-l3.c     |   1 -
 drivers/interconnect/qcom/qcm2290.c    |   1 -
 drivers/interconnect/qcom/qcs615.c     |   1 -
 drivers/interconnect/qcom/qcs8300.c    |   1 -
 drivers/interconnect/qcom/sa8775p.c    |   1 -
 drivers/interconnect/qcom/sar2130p.c   |   1 -
 drivers/interconnect/qcom/sc7180.c     |   1 -
 drivers/interconnect/qcom/sc7280.c     |   1 -
 drivers/interconnect/qcom/sc8180x.c    |   1 -
 drivers/interconnect/qcom/sc8280xp.c   |   1 -
 drivers/interconnect/qcom/sdm670.c     |   1 -
 drivers/interconnect/qcom/sdm845.c     |   1 -
 drivers/interconnect/qcom/sdx55.c      |   1 -
 drivers/interconnect/qcom/sdx65.c      |   1 -
 drivers/interconnect/qcom/sdx75.c      |   1 -
 drivers/interconnect/qcom/shikra.c     |   1 -
 drivers/interconnect/qcom/sm6115.c     |   1 -
 drivers/interconnect/qcom/sm6350.c     |   1 -
 drivers/interconnect/qcom/sm7150.c     |   1 -
 drivers/interconnect/qcom/sm8250.c     |   1 -
 drivers/interconnect/qcom/sm8350.c     |   1 -
 drivers/interconnect/qcom/sm8450.c     |   1 -
 drivers/interconnect/qcom/sm8550.c     |   1 -
 drivers/interconnect/qcom/sm8650.c     |   1 -
 drivers/interconnect/qcom/sm8750.c     |   1 -
 drivers/interconnect/qcom/x1e80100.c   |   1 -
 drivers/interconnect/samsung/exynos.c  |   1 -
 drivers/pmdomain/core.c                |   7 +-
 include/linux/clk.h                    |  14 ++++
 include/linux/device.h                 |   2 +
 include/linux/pm_domain.h              |   3 +
 60 files changed, 199 insertions(+), 76 deletions(-)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/conor/linux.git riscv-dt-fixes
change-id: 20261201-clk-sync-state-8ad73e9e7312

Best regards,
--  
Brian Masney <bmasney@redhat.com>

