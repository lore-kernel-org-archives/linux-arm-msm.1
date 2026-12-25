Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241779;
	b=t59ify7ilXNh4bfz2wG1W5T1gbKTMHxJUV7oQmuzWIh8ya5nVwkehM1DBIiHonTsz9Vt
	 1Lq4cTwTbCQKMHcB2m51i0HojLCFZzmifOQRZ8+nOh/nrXvY4VcRnG+G5OyK1ijO3+EHp
	 kM1ss9495UwS/dMoYrSZCEnQZPqlw28e9i4wsh2x7QyNSngSvwxhHAamRBtoCbyNSoy0F
	 rO+weLsUIVdhJdivnozY/qlPwdlV6pJUs//73IBCA1fb8WOUS2rzHJngcVw6QJoSxkbqn
	 Y2+InyTAZBsCJPgIHBK3eCc+UzvQDWcwn7OctIS2BFMO+uH90e8ijRldhXBqqqqrD+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n4VFeyuBGW1K3/wBjtrnhieDVwTI6PFPt7jfctqOX9M=;
	b=KsvG4cP+pfQi+SNabKOeSDf8yU6QheCirBzce+FGYMvWEkwLtF5EGvF2ZE37kiHTT9Ut
	 ohOjls+NQb+WergGVKzlyHsuoZlOdP7mLuKMu64vypRl6NpFWgwXMwh7moxnRAc0CpIQ2
	 9AEbITEZz+Oj+/qEs8ds4d7h+GJETw46hGVrRQBC8HkUbmpHUAVQAlDxkInyPyRMo0mqq
	 My6LGYq/tFey5MnS5vlmFXHLli/x413BHI/nBsKmVRIsDtpRmJtNjVWltAZJQUScleukr
	 osY5+SDFfzWth6qHTdN6LUbk4hEHCkF1dTR2tetaKuojtjgLOrhpyozWs5X3Uf08Udw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w9i4DHBy;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42CB3606A320
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 23:36:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42CB3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w9i4DHBy
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f154008758so933358f8f.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 15:36:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798241778; x=1798846578; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=n4VFeyuBGW1K3/wBjtrnhieDVwTI6PFPt7jfctqOX9M=;
        b=w9i4DHByOfSZZECo+SYlvMkUlpv5O1L/q9BAF2PGTpzRSEEVj+iJhHZr2s6KU9WSes
         PYUq/Bl9cuXiVVbJSXLQS7mZXThuxUkZF/OKwFar2gE6M2UasXZkbKmdV0Ef5Q63vSnV
         UPwlltCzT4s5lkkusNVgpN/oISrj8a4Xrot0ok4HnDjsQd1RaWOJpBOBMwWbrQr/qsSH
         H/dcJMy8s8i4Nq7qi347hYnn5Ny2PWgWmwhIxr8YExlq5hddWjexUqoqWGi//FSBTF4f
         IXN/mfb+CoW1tLmLyux4/JZi2TTc868UXe6MXuaOHs9pKhLmroZLa5ioCCPDoVYIkiGK
         cjmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241778; x=1798846578;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n4VFeyuBGW1K3/wBjtrnhieDVwTI6PFPt7jfctqOX9M=;
        b=r1C1rlYuxp3+rLhJXuAGa+ausvNRCxBectodWXNPntA2kEFYdApo9Dd0P9vavBlMpk
         dTtDYi2vKqW4O9Ol+Wi68BMxelypumkd/KT6536TqU+RKMxK2F7Faiewxn9f0pyWjL9m
         1sjeUCsOlirq/jkZ2lPesve+EXn88BGAuq6CopiBvg34y7/xUCLrjldKiEaQc8ZC1Qzk
         5wdciDH49CGcWnynXm8Dwv3zI1BVsRtBdr0HdWTtQF8PmtwimTJCFCqqxA/N5YdqKd+h
         0vHc1xc56rxqSCioy3R22fHdmTk9tV+koRiPQlSecCQHnn8BTamGsRMVxGkQ/Js1KcoN
         y3AA==
X-Forwarded-Encrypted: i=1; AL+hErGKDEJX1SQPobYa8Dix3j66Zhpc3dOOvlIoFAJtHsnYyTEZpLGgKuM4/Kw3Q7v9Tqf7Ofw/abb9qqSWttFS@vger.kernel.org
X-Gm-Message-State: AB4q+uFqAk8XajBdLu8UOWqIbD4RBuktixmPe8mKGObankiYCRK5NmfM
	+9/tgDRIiKsj+/W8YKE/8fgoOXtiN4fJnZWjMdHuzaLD9G6covxDTeY=
X-Gm-Gg: AZFdTZcMERCZbopbbjxjKcKEOhnvBx1d7oQalAttMv84vrXoCTkvdVcpGWUWJvBYQ3M
	nfwwiVsrL7AOi9Kd+0u3AwJJ8QaSbeqQPeFukkkfAOOFPpd4ycl17m4+/EMXtfGBKH5Jhg/Dw4S
	zy7Et7h6yi2wjT9dDWrh1HO6hXZiCe3xcf17L6higNYEToLxY+dgwQgK2WHss+yXK+5NT+J42Fb
	Leslt5BK5BuvUbnxe8fSTA958Cte30QG7ZrgWYccMRyJqY94OWzWtp8/bfPUMTmQvbPhzTNTq2C
	AfFgPhB9bsrTd5KFDvMiWs/y7Nz7cEnqDIt4V2aM5WpfoG2MWJHN5F8cmrLVkn2JMjDpHGR/w/4
	bgHa8Y5xxR+iNFg/OFhOrtdWl/Ey4FOCE6m2JxFaUfBAJlyoxXneORm3miSIiEt5Td/qdUKYmKI
	63G4NnuKumdmeyxAKHYwZLhH6lEPVbXG70FnxxVZnAQAW5sPgZHKbzaIrVA0jfOmLEWNjRRLBcr
	7YDA6+yGknK2IALbj38gwbgAygnyMyB5H+cPYPqlxLQyxkZU76IZibcL/1j2paR2Sm8q4tY1td1
	VBfSCsOPgY0VZ8NyheJuJiT/S0oQojU/DAZRpgUsyb9hRrgLgJe4MfolLNgdch9SGAziraNS4u9
	u64CQgM6Cdigpu6cmLg==
X-Received: by 2002:a05:6000:2011:b0:4f1:57a8:faa5 with SMTP id ffacd0b85a97d-4f157a8fcfcmr4370400f8f.24.1798241777576;
        Fri, 25 Dec 2026 15:36:17 -0800 (PST)
Received: from gm-5411 ([193.207.99.255])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm37786889f8f.27.2026.12.25.15.36.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 15:36:17 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Pengyu Luo <mitltlatltl@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH 0/2] usb: typec: ucsi: glink: support per-port vbus-supply control
Date: Sat, 26 Dec 2026 00:36:01 +0100
Message-ID: <20261225233603.23795-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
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

Platforms using Qualcomm PMIC GLINK with an external Type-C VBUS load
switch describe the switch via the optional vbus-supply property on each
pmic-glink usb-c-connector child node (inherited from usb-connector.yaml
in qcom,pmic-glink.yaml). Because ucsi_glink currently ignores
vbus-supply, boards have had to mark that regulator regulator-always-on,
violating vSafe0V while unattached and preventing clean initial
attachment with self-powered USB-C sources and monitors.

This 2-patch series adds optional per-port vbus-supply control to
ucsi_glink and ensures core UCSI notifies .connector_status() across
polled connection changes and port teardown:

- Patch 1 notifies ops->connector_status() when ucsi_check_connection()
  observes a connection state change and when ucsi_unregister_port()
  clears UCSI_CONSTAT_CONNECTED under con->lock, and updates
  gaokun_ucsi_connector_status() to reset orientation when !CONNECTED.
- Patch 2 acquires optional per-port vbus-supply regulators in
  ucsi_glink (guarded with of_property_present() on each connector node
  to prevent of_get_regulator() from falling back to sibling connectors
  via dev->of_node) and enables VBUS only while connected in
  TYPEC_SOURCE power role, disabling it on disconnect, TYPEC_SINK
  attachment, PDR service down, and driver removal.

Tested on Qualcomm QCS6490 (SECO E81 SOM with an external
GPIO-controlled Type-C VBUS load switch) across bus-powered USB-C
devices, USB-C-to-DP cables, and self-powered USB-C DisplayPort AltMode
monitors.

Based on usb-next (190437dbf86e).

Gianfranco Mariotti (2):
  usb: typec: ucsi: notify connector_status on polled changes and port
    teardown
  usb: typec: ucsi: glink: control per-port vbus-supply based on power
    role

 drivers/usb/typec/ucsi/ucsi.c               |   8 +-
 drivers/usb/typec/ucsi/ucsi_glink.c         | 121 ++++++++++++++++----
 drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c |   5 +
 3 files changed, 108 insertions(+), 26 deletions(-)

-- 
2.50.1
