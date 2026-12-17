Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540146;
	b=H11cfGXT3gB2basmyvIoUHOvkuyUpPufHkvSfE2SO1Eu6afHgz5xcT6I/X9I0v8gNFdU
	 S1IBKADnqsvHC/64wQ8JA7v3AtITv4T6xmousehUtjPcw9D6aePTzOQxwjlzSYJ91qAQG
	 cNysUEOlfbjtGCUAG/y49Xs0syKaLKqJ0xUwH6ifRYJOl/6aoin0HbF84o5bCn2UM6Xnv
	 bQWlRwMEOFbotgYSdfIExyfO2+mDmVSMibmciJ0Mq+6Oh0p2PLU92qnbLhevlTedllewy
	 uGqHa0bgflsGOASN2KGFGpYpYppmt2KgGpc9IRr5dI1SXCctTW+9jDPQhzRUucXjL8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FnGifZAFZw06lgOCV+T+fCHhgER/6M+F4rjQml9OElc=;
	b=bHrpwX1W5f7sRYYud9hEdFAVXssK4Ejp+1cS1JgARxQP0bEPCwPwjEs5ef5pphYtFvqb
	 J6bN8YVgbSVW6CWNohcCjODRk/WR5hv36UXvvUWlV0rfbqGV2rJdF0SIhZ46OtCM0LJOJ
	 C6JFkOUTM9MsaIBuRtZ/BR4258hdMQ5ZRCMvj+HnhLCOyHZ9pKuzIaAAMkoXFXC0pIid1
	 /1bAWuvckxBpnzIw2yzDoBFzjtnbAuiJBujlT/QnC8qYuQRurseQRDqL+o8GeWzDOMuoJ
	 ioP4Tuw02KT7tFNh3sPnls1WPotjIL3+LmJva80tEJaYPlFTFdr+2n9cSia2Zphd5bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DmVwm/9H";
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47CBF606A329
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 20:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47CBF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DmVwm/9H
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94c3441515fso132531785a.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 12:42:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797540145; x=1798144945; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FnGifZAFZw06lgOCV+T+fCHhgER/6M+F4rjQml9OElc=;
        b=DmVwm/9H48yK8JVwLG4Q/B2cZ/HgPgEwlbTVSoX1HARU8jMQ9WmKd2afCfYF+5Vl6O
         c3H/qNnqTq8YIdFcHvQ27v6rWTSoF/DUsgGMZsOlIV8qIoW512jb7MrbO5wG9e5Pl0cr
         tt4YWaxX9h8JSb75O41i+wQGQE2FiTNmrVa5BPCLKseiEWsUiWHvsUh9h5m44OsEpKvS
         SJTQYUDxf9oqNhN+rPZsVNIIMICYYJkUIafwigzB9Zw2ZswGHS/DeHUeMCgOAfBIuk2u
         K5DBf9ZVIbdAMzIr5MDtOwuwGIsuSowuK8UPscXvoLzVDQGoIAi7dWA6v3WunJVsuuyP
         pGCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797540145; x=1798144945;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FnGifZAFZw06lgOCV+T+fCHhgER/6M+F4rjQml9OElc=;
        b=rGxHnzdwJI9//NehnyAVObT+GaphQHv2ICY9OC8g6VnMAFrAB99JnY4PPqYaBwL5af
         3UOIzle/bsHcVL+YYuHdEEz+btnX1cbGnqNmdnW+Y8lpY2UEyjTzcTw8kb2NRmTZlQF6
         JZgw6RCc4adBcgu9FuR1gVdP5rvdW5YYS6u7OzoS+2uRTAAIMgiqEbIZzBGOAlAzjF3J
         6H4QoSEbUc+za/H5BSBYFzuU0zSWMedGWckkVUYUJI4oFEgZlavBHLXCVp5AfpfkTvWR
         ycQRpvHZ2ULRpVu2C2eb1CZaB02wgMZgr5TfzX2Tjyk7VeMxWnzIinYUHQ0MLzmMDWLY
         4eFQ==
X-Forwarded-Encrypted: i=1; AL+hErHVLdthRkk7voDlctBUlfJbLUzrHdCf9qsyLiYz0QPrhjtPG0eTpX2/t7Aj1BiY/IU/DF5scWWaKmPqvU9P@vger.kernel.org
X-Gm-Message-State: AB4q+uH0qcgstFgTeVpwiE9SFflQamSJbzHjshYm8CrxVT3li6epTajP
	1b60bri5sJPs7Z85Qbm9asLRC9fuRzd3t4qujXTH8K0XGcqdb0udrBKv
X-Gm-Gg: AZFdTZcHaWsE4aWXUzqFNYLeqqGDqvrelWvbpk822bnfA37kHys7DEYngf0QYpEW3vf
	wWnYBXvniELI028kOycPcZyaCbF7YTimwPyYccVnputFDtYqq//44aAhNcG3ITVSDsb2SQy/bzu
	P8PsuOjMdLj4QSUEjwfTPPZ7/tzhHuT4jzWPm+ZT2G5eekv5hPE2+P0aAWPqTMlHq5t/bkbe9wG
	tdm1QNYMuqGzWxPxcXHCXPDgzX/8l5jOGPSogxtGmMHf/t08hApuTKEiPrYb+NYc9YbxDhlkiof
	75swdWyfSGbY57Vxy1ZWJ7D3go9zauFYzjgGy+RM0jzjXUhRG9YS+OVKuRjLu4iPH2NqoOcqXsI
	Bwl1z5tCJWPPxsAXmVtVXd9fIrdx/q8EPs4LMaNw2rJZqNFrcsTTB4GCp5A/hZgbCS8KoluvVmy
	lj2mwGB+vPtF+OjI89EQJYj8y6KMvHwWcVhxQqCJTlEe3stBJKqMYxB4oId8wo99JQbfdF7xUN6
	shZLRfbl4uuC8f3gGsVuNQa7luS4rODlZWgvGCZbaBAckGa0/RYSEUyLNTfKaMkvi6IwiG+SDvF
	jaN0LVdS9m5K57IZW+FLRR1O/YxSwn3gyaJv/WPF7YYK1Y4dJfuJ3ITbmY2kVlWdThC6m1ZCu92
	yaFqZpBQael6IQrY7SBipx5ChU4f0uwOjG9GQVi2i6N6uCfWOzY9jgKbz5+x5owzaZRiTfFlIZj
	JZczqwCKJ9zjL5TM0gBXQcKCKKlq/fNUDGWInrkP0/ZhcDA4ULKPfcnAUV66u8Ft7IiL0F4dcuq
	IdZEAlcJLjpNCaWeC3pS5OfIwc9eGSqw4juynjbr69TNfTMKVkQ9Q8xqPEsuXPnJQ==
X-Received: by 2002:a05:620a:178b:b0:94a:7620:2bad with SMTP id af79cd13be357-94f11ffed89mr536687485a.15.1797540145161;
        Thu, 17 Dec 2026 12:42:25 -0800 (PST)
Received: from LRMS.tailf8556c.ts.net ([2600:4041:5051:1300:ccc9:a930:d3d0:1d4])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d82361c3csm448055785a.39.2026.12.17.12.42.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 12:42:24 -0800 (PST)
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
Subject: [PATCH v2 0/2] clk: qcom: gdsc: Unwind power domains when registration fails
Date: Thu, 17 Dec 2026 15:42:21 -0500
Message-ID: <20261217204223.54227-1-jesse.casco@gmail.com>
X-Mailer: git-send-email 2.56.0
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

gdsc_register() leaves its power domains registered with genpd when a later
step fails. v1 removed them by hand. As Konrad suggested, add
devm_pm_genpd_init() and use that instead.

Patch 2 depends on patch 1. With Ulf's ack, both could go through the qcom
clk tree.

The failure paths were tested in QEMU with KASAN and lockdep, using fake
registers and injected errors: 32 of 52 cases fail without this series, all
pass with it. On an ASUS Zenbook A16 (Glymur, next-20261211 based tree),
boot and one s2idle cycle show no new warnings, and unbinding evacc-glymur
and av1ecc-glymur removes their power domains.

Two existing issues showed up in testing and are not addressed here:
- Unbinding evacc-glymur prints "unable to remove subdomain
  eva_cc_mvs0c_gdsc", as gdsc_unregister() tries to unlink it before its
  own subdomain. The domain is still removed.
- Initializing the same genpd again after removing it triggers a KASAN
  double-free of the device name.

Changes in v2:
- Add devm_pm_genpd_init() and use it in gdsc.c instead of removing the
  domains by hand (Konrad)
- Rebase on next-20261214
- Link to v1: https://lore.kernel.org/r/20261110173354.41274-1-jesse.casco@gmail.com

Jesse Casco (2):
  pmdomain: core: Add devm_pm_genpd_init()
  clk: qcom: gdsc: Use devm_pm_genpd_init()

 drivers/clk/qcom/gdsc.c   | 27 ++++++++++-----------------
 drivers/pmdomain/core.c   | 31 +++++++++++++++++++++++++++++++
 include/linux/pm_domain.h |  9 +++++++++
 3 files changed, 50 insertions(+), 17 deletions(-)


base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
-- 
2.56.0

