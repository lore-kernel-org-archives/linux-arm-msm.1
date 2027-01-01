Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798807852;
	b=nx77zj17lUZBe9BuugCDyTcik6EPlQZ0M+8LLIKw1Vpgkb1+1EWXPadPrjsfBe7g3rLd
	 NsQcqi6kKZMsJcEKp8vxigOyoOT5rOWeR+TKT4dQg57sVQVL+U2DlYBTkavmGzQSV/iY3
	 fYnqhfZzUIh8fAQ8DBPrNFUKGNwzkFDVDJP+B2DM8ReZ39Y94BTEw1HwNa4kKivmYPmRe
	 hrW22W02p34jOpOiQEQv1q9MGnzgx4h/nyKk4F6OlSuA1M59KitMvWJV6oxNtohSZWcRH
	 D+DWHn5QaKKRIG4WFYgcnNuDK2zM+yaj/1ix1H8CbwB0fkagnfunb0rgHKZtIazv+Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798807852;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=g1llvxdF4e7uCZS/buxC88k/CKY5aRgtDHVXECoLaao=;
	b=xdb56UG4o2Z0PjLBjjcjJU5myrnS5wsbj2qkUpRrFjukyJfTmm7UYmAoZnueSHyil5TQ
	 ARA+IXhV+fkjDeu7NpCmiYK9fu2Ev4VlfjFGdXR5Uxp3bNjiq14/b/MCtw2LRteJAC/Tw
	 WllcBHdiri2PkGljj+XBse66uNhP+7fomwEFzIeBmKeouFdTTRYZ8D21SXRw6bqhdFs40
	 25s48RsHV3uCqhsSzjybywMdhCkPQF68pjnG+LtE96ON91c2+z3RYQJVBh3ASx5sdnEUi
	 NPBjGpuukqTuSa0lJp/4OtdNnd7L06jDTynLYJAGrSKQ+rxL73/dWqH8kQsUQsJ+Q0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=ZdgqMz8A;
	arc=none smtp.remote-ip=185.70.43.96
Received: from mail-4396.protonmail.ch (mail-4396.protonmail.ch [185.70.43.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBF9F606A31F
	for <linux-arm-msm@vger.kernel.org>; Fri,  1 Jan 2027 12:50:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBF9F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=ZdgqMz8A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1798807848; x=1799067048;
	bh=g1llvxdF4e7uCZS/buxC88k/CKY5aRgtDHVXECoLaao=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=ZdgqMz8ApFk4wHY6hYr3nLS+ZzB8xww7hAOxCqCUA7vH1OSfAH5uHGSbLn0WIffUd
	 5NMJgDntexD6X9+waeOSwFz5YJurA4svaUMmBZJHU6G4mRNKKnPpk5BH6uyNXKQM5F
	 E7qgPsdyNpOoivVRQNtfkfUDck6SVzsUlESqpycQuDgyd9dg16SNTEfkYL8M92LQfp
	 a8D+JKCXQAL1xoTVT5M/OlLPXDivdXoBaumLbYwvpRNyV3iFZH/PJK1MDuxrE8k246
	 W52rWV2VNoDYTvbq990rSv1mExRacCEYmaID8a7FtPICb7SNoEQHfqLh2dXfwjilce
	 cYKDwki9lwbYA==
Date: Fri, 01 Jan 2027 12:50:41 +0000
To: Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org
From: Yun Wang <arsenova@a7snv.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Marcel Holtmann <marcel@holtmann.org>, Bartosz Golaszewski <brgl@kernel.org>, YuanZhe Liu <25031212351@stu.xidian.edu.cn>, ZhaoJinming <zhaojinming@uniontech.com>, Michael McAllister <me@michaelmcallister.org>, Ibrahim Abdelkader <iabdelka@qti.qualcomm.com>, linux-bluetooth@vger.kernel.org, linux-arm-msm@vger.kernel.org, regressions@lists.linux.dev, Shuai Zhang <shuai.zhang@oss.qualcomm.com>
Subject: [PATCH 6.6.y v3 0/3] Bluetooth: hci_serdev: fix hang when unbinding during setup
Message-ID: <20270101125030.3405472-1-arsenova@a7snv.com>
In-Reply-To: <2026-12-30-1-daily-reply-0001@kernel.org>
References: <mjDo960Edrk-ApEpEpPDNxU3JgaJ6m3yYhLQxHYvi-ocfRrny8YvCImbSQCMkspnAcpGh3uTe5udsN76UBmzkQ2jEtJXWkYNHwMtOOFHK70=@a7snv.com> <2026-12-30-1-daily-reply-0001@kernel.org>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: 76b419557ee3f432269b29d4ae80b3b1cfe8486b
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

These are the backports for 6.6.y, on top of 6.6.167. v3 fixes the race
in patch 3 that Sashiko found [1].

6.6.167 has 21139b3ac62a ("Bluetooth: hci_serdev: Fix use-after-free in
hci_uart_unregister_device()"). It fixes the oops I reported, but now
unbinding hci_uart_qca during the controller setup can hang forever.
Patch 3 fixes that. Patches 1 and 2 keep hci_qca from using the serial
port after it is closed or could not be reopened; 7.3 and 6.18 already
have them.

Upstream, patch 3 comes after ee43bade37c4 ("Bluetooth: hci_serdev:
serialize flush with transmit work") and 62fd917f6d2d ("Bluetooth:
hci_serdev: stop write_work before closing the port"). Both need
disable_work(), which 6.6.y does not have. Patch 3 is adapted to work
without them, and the two races they fix stay open.

Tested on 6.6.167 in arm64 QEMU with KASAN and lockdep and an emulated
WCN3990. Boots that hung while unbinding during setup:

  Unbinds per boot                  6.6.167     with the series
  10, at fixed delays after bind     1 of 8       0 of 8
  14, aimed at the baudrate change   4 of 4       0 of 4

When reopening the port fails (forced with a test-only change in
serdev-ttyport), KASAN reports a UAF in all 6 boots of 6.6.167 and in
none of 6 with the series.

The same tests pass with 54334774f6fa ("Bluetooth: hci_serdev: serialize
receive callbacks with protocol teardown") from the stable queue added.

Two problems remain:
- Unbinding during setup can leave the regulators on and print a warning
  from _regulator_put(): in 12 of 15 boots with the series, in 0 of 15
  without it. 9ff5ff0b9175 ("Bluetooth: hci_qca: Fix BT not getting
  powered-off on rmmod") fixes that. 6.18.y and 6.12.y do not have it
  either, so I will send it separately for all four trees. This series
  can go in first.
- An older race: qca_serdev_remove() powers the chip off while setup may
  be reopening the port. Michael McAllister's pending series [2] fixes
  it.

Changes since v2 [3]:
- Patch 3: split __hci_uart_flush() out of hci_uart_flush(), so that
  hci_uart_close() checks HCI_UNREGISTER only once.
- Based on 6.6.167.

[1] https://lore.kernel.org/all/sashiko-outbox-288864@kernel.org/
[2] https://lore.kernel.org/all/179571958163.81221.3368253997777320112.wcn3=
950-poweroff-v4-0@michaelmcallister.org/
[3] https://lore.kernel.org/all/20261226113021.1323598-1-arsenova@a7snv.com=
/

Ibrahim Abdelkader (1):
  Bluetooth: hci_qca: Do not write to the serial port after it is closed

Michael McAllister (1):
  Bluetooth: hci_serdev: Unregister HCI before freeing the TX buffer

Shuai Zhang (1):
  Bluetooth: hci_qca: Don't use the serdev port after a failed reopen

 drivers/bluetooth/hci_qca.c    | 47 ++++++++++++++++++++++++++--------
 drivers/bluetooth/hci_serdev.c | 33 ++++++++++++++++++------
 2 files changed, 62 insertions(+), 18 deletions(-)


base-commit: dc1e444b4f6a788a92def580e7e41aa4046745a7
--=20
2.98.0


