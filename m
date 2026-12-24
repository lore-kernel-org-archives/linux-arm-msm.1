Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798134251;
	b=KtXyAIEAkV5lE/t47KG/B8c+XQlVVPAW0caH6PPq9PkSGqOZPSOEKoPPoHOc0gD941g3
	 Z/WPS4DTN4yYrYG5wszRaRysQBhAqZMMhIpMfuiW00Mmx3HMVy2BeXy/uCAsQtIu6tcCJ
	 30YFPK0CGD5BbAKHBnsbBEKiHh+UWEA8dArsJ16KTeBRbKXcQveVFrzfJAtkBxEyWhFGa
	 RAsMml9S8gyvrIUgLLdbCNsx35cCwtj1RlRO5p3+0ZDkpZr70EmtBfAKqxMct3KljVA9V
	 viMXrEp/XmoD/FQAKE5Io5bzdYmxpvI8NeLsIdCFrlvYUzhROh2wQNrvWw9XiRO49Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798134251;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=DszAcgCx76uzPp4kAoUifNT6bqQkzdYtIMYgSt05LXE=;
	b=X6JxcIC/0OldVBd/XpfH41Nk5jTc/YvhbMoJ2RBZYYUQUFvwDYa4QdMWYOj+EaJsVVJG
	 68sqUI+0Z2XdCLnwepTmyd8PXSZBEtwqYzs4KFv+3V5kOswVP4bxURX05f4W49RKFpaKK
	 lwFHggbGXyZICfjCTmLGc+Be0d6ZMIzX25Pq2uFsDeL/0ajQJgb7PxMvNHaksrD6LyMWr
	 q8ROxssqC3WQagTBt2nNoy9/h7bHxi5SRNMNYchcm7v3rKac6FC9jzZNoF98cxKpAXPjb
	 wT4zcGHgPXNzcOeT8MhsIPwkS9660fBVeVPwmtpdE5PDpGOTGYUBxB22Ph84cRIxfXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=JlgYzykf;
	arc=none smtp.remote-ip=109.224.244.119
Received: from mail-244119.protonmail.ch (mail-244119.protonmail.ch [109.224.244.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 319AE606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 17:44:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 319AE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=JlgYzykf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1798134245; x=1798393445;
	bh=DszAcgCx76uzPp4kAoUifNT6bqQkzdYtIMYgSt05LXE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=JlgYzykfVtePezT2eHTNrVvAQAEdd0hQdeuLs32Obhg+mhVfhr8WAm/cwvpo+/MYT
	 H7oVedxO9/I13PvtVg2Onj+RdvKIGTKZQZgnaf8m6rrnNGHzL92V+c8x17XIl9MA6i
	 ipSxZXrIo1+H7KzC2efveYjaSlQARcr1sDpkN+kqkIWS05bjoUc6mVdPGN8c3pwVe0
	 SrZY4PtF9LB7lrWnwmSLSWUngDmtI/1/lu+DOfzPMpb3/nIpIOV1oRe/EqF+M79yGc
	 FdhedW1re3pp8DJMlkKBOyMcihTh2jWCQOiNlpXTT+EMZbPLzAiMV9W1JHJODaZqlz
	 Sm26tGkmK38Xw==
Date: Thu, 24 Dec 2026 17:43:58 +0000
To: Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org
From: Yun Wang <arsenova@a7snv.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Marcel Holtmann <marcel@holtmann.org>, Bartosz Golaszewski <brgl@kernel.org>, YuanZhe Liu <25031212351@stu.xidian.edu.cn>, ZhaoJinming <zhaojinming@uniontech.com>, Michael McAllister <me@michaelmcallister.org>, Ibrahim Abdelkader <iabdelka@qti.qualcomm.com>, linux-bluetooth@vger.kernel.org, linux-arm-msm@vger.kernel.org, regressions@lists.linux.dev, Zhao Li <enderaoelyther@gmail.com>
Subject: [PATCH 6.12.y 0/4] Bluetooth: hci_serdev: fix hang when unbinding during setup
Message-ID: <20261224174346.3616894-1-arsenova@a7snv.com>
In-Reply-To: <2026-12-23-1-daily-reply-0005@kernel.org>
References: <20261215115054.4052254-1-arsenova@a7snv.com> <2026-12-23-1-daily-reply-0005@kernel.org>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: 829124647be6b6b4c800ecc505aa9190bfd61ace
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

These are the backports for 6.12.y, on top of 6.12.123.

6.12.123 has 21139b3ac62a ("Bluetooth: hci_serdev: Fix use-after-free in
hci_uart_unregister_device()"). It fixes the oops I reported, but now
unbinding hci_uart_qca while the controller setup is still running can
hang forever. Patch 4 fixes that and needs patches 2 and 3. Patch 1
keeps hci_qca from writing to the serial port after it is closed; 7.3
and 6.18 already have it.

Tested on 6.12.123 in arm64 QEMU with KASAN and lockdep, hci_uart_qca
bound to an emulated WCN3990 on a serdev UART. Boots that hung while
unbinding during setup:

  Unbinds per boot                    6.12.123   with the series
  10, at fixed delays after bind       2 of 8         0 of 8
  14, aimed at the baudrate change     4 of 4         0 of 4

Unbinding after setup works too, in 3 boots with the series: adapter up,
adapter down, HCI socket and "ibs" debugfs file held open, and 10
bind/unbind cycles.

The older use-after-free I mentioned on December 15 is still there:
qca_serdev_remove() powers the chip off while setup may be reopening the
port. KASAN reported it in 1 of 15 boots without the series and in 0 of
15 with it. Michael McAllister's pending series "Bluetooth: qca: Power
off WCN3950 safely" (v4) [1] fixes it.

The backports and the tests were done with the help of an AI assistant
(Claude).

[1] https://lore.kernel.org/all/179571958163.81221.3368253997777320112.wcn3=
950-poweroff-v4-0@michaelmcallister.org/

Ibrahim Abdelkader (1):
  Bluetooth: hci_qca: Do not write to the serial port after it is closed

Michael McAllister (1):
  Bluetooth: hci_serdev: Unregister HCI before freeing the TX buffer

Zhao Li (2):
  Bluetooth: hci_serdev: serialize flush with transmit work
  Bluetooth: hci_serdev: stop write_work before closing the port

 drivers/bluetooth/hci_qca.c    | 14 +++++---
 drivers/bluetooth/hci_serdev.c | 61 ++++++++++++++++++++++++++++------
 2 files changed, 61 insertions(+), 14 deletions(-)


base-commit: 013075f5de70b3c9e3d12bd3fd15e18faad91552
--=20
2.98.0


