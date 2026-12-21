Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797834142;
	b=DUv8GSmcYzTNPHlZvKCVvAu6FBFhKpu0/5kb9viqUTMM0dAmApaXIL+X/3x5yXsuaKcs
	 671KJMv4ROFAEiWdt3Cuy5pcIeZ1JYz+IilxAw2Z0I8GNdKEze1v5rU97rtjh31WS3/CN
	 qtFJDlvOnxnEIkHE5UsFsZ5f3C2qD8mO9IJ5255w05upC5XyzFvDh7voLg6PJndxG9pmQ
	 aCotS8jz/FA7v10j6wSUkI82sVCzOcUF1daTLFsW7D7JCNxj9Gz3DBDeKZbw7ySUXMMO/
	 rutxd3j9oPzGvuDcZt99vYW6qHAnhBFv72FmWbBHyPrc5FQ56MpSu10lZOzqKFGk8ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797834142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F+jiBwqSE35j+kabKHeYqd/6AWDABVfwokTxqr41mzU=;
	b=Hj7fVIZFlZUqFbuMT/vDdwOu+9TKbAxWzO6ilEGoDelDdIR2glTDaNEoOkOTJ246YEd5
	 FUZLCuD9El5UhtcvnwsBs1Kp02uuF78CB+tCMhm53iW54N/deqOqO4bK8qA3UqdZXhPRp
	 1oHt9o1XiUBOjS4SAxdnpFYMloHwVifSK+9nWtYXjzaCpZcY0MJ8+Fph2dqtvr3RU8VQz
	 5JZ/GWFTHiBTwdhSqKy5fEJh3tdXYoU9F/BFH7Y9I5dDAJV2hP/khfFN55PJWOXIvNP3I
	 Njifh/SVQC+WWu18zK2xnGc6AogKWQT3pDSi7ArRqzEhzja0QQI4wGaWqrVNwR7pCBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gP2jQsFB;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4381606A31A
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:22:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4381606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gP2jQsFB
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso23561365e9.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 22:22:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797834140; x=1798438940; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=F+jiBwqSE35j+kabKHeYqd/6AWDABVfwokTxqr41mzU=;
        b=gP2jQsFBLg2dZyvLT/bNBN9F+cUj0JYRBPVsPxR5Ej6bIb65DBwluXvo73D9gqkKID
         ZCn2T/JAOnijdp4YKiYNnc36UCd6XopSna0Bj2UXG6+n2RdkRDkDeehlz2Ppu9+ZPhf3
         uTbZBiSHc4QzX73KEXf+slk8n+rZL41q8X9ahUwXhgmDs273WhsPGRM7Ih0G4jKgVv0R
         CbTq6F5Ib1PxwJ4RcabPiWjYEQBxWCO4jrkgn3lzN5yd6exDdVsaInRcK8msgseVVD3L
         k13XrW5kqa7zo5C4iYOJU0kRcHFYDfYgsxlJ6F39GJ/VsZ5Jey6lwzmbCxvvyssq9Hsl
         c9dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797834140; x=1798438940;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F+jiBwqSE35j+kabKHeYqd/6AWDABVfwokTxqr41mzU=;
        b=N2nZEQAG3fyRqsFkL21FE/nJ9gX5yi9JZRw3TcBsyFzeF8ud+TpwFvRPwev/Onk7f8
         CTN+JMYWP6UBUFDlXP+hvySJt8JpAG3IM6Vj/eS7vxBWss4I+rlPCbKkDsawcTAGeVny
         JfU9VeWIwTa2FSEbB0xW8puGnrJOk+wK1xT2ZLLqSjfk1IKSZ0odwBUtw5hioeecGSzE
         R5+RqU3bQFeacTSxIDI/9SBWgzyQPBU970es25k9EM+TPNAUyu0mGfxyQKJET/Nll6m8
         Sae7jiqV2jkVrIBojTsIAH7O++LqsV1nBNx5ahfbbZ6FaMb8qLOJrL7ZJjmIHOBcrU4J
         JdIA==
X-Forwarded-Encrypted: i=1; AL+hErGEdO9aCyO79YapEa9GtcI8fg2HLeMkMd0n3riPnqHXMLYmTK60nOkkXExYdXLiHD7rgN2yZjaVQh7PlGsm@vger.kernel.org
X-Gm-Message-State: AB4q+uFAoW5h163MZD0fqVXhnt26dFU8sRXSGsfxSTwrwHSQMaSPfr/Y
	FGC2qcXQ/IeEvlOFgLjBXjuPA/BMOp7IR0VJVRAEP/GxBbxOLr2Y2/R9
X-Gm-Gg: AZFdTZfpK5B2ogqUypA6WlMPoZSvr7Fa4WEBtjibTGAN6oN8WUk7vYHa7YKTRFKyG2e
	c0kaa34uN0xUjkm98pBfuL4V4VO+QCSkoW/SHWUhI+AaUplZhza6MkvILzg1sLiioXQyabzm+pA
	ASvWrrunv1EDF0pQ8e44fixqJkGIj+Tau8RaqAr/Np1KK2k3BaBSs1W6VFBatwUIHVHgMfDGf9d
	59qji+ordmK59jYlhnJMxXXVYzNL8WuGTEdgrXrLMrdToab9kVo2JNOcOLOjRPRJKIUpZS1/AAq
	rem5aOqUekIHp2APRbKsNSYD6zYf2H/AUKRFT1sOI35ICKLKGVfH5sgypau8hPSePI+476bnZXl
	i+lE5tMPet5ltKRWwGm4Tp9aWwBjmrJouEiTROrhguO/ypddHuIuoF0nxRWSgC5aXhMAWIumWhx
	yPRdpFj76OydJySkRCeou/6z+5pNcmMzbTwS+hvgn9IaAXX6K3cRmtNRQMRYRvu1qcEufOdyQxx
	bZ57kTMoyKBZVYSI8RxlWfFN69L4CrW0DvrKHyYQYSMlQ1Ju/r3dq8n5CJrMjE4JLmPctiWiyIH
	x+5VsUCLuAaKJofre57bXTCxNvZ0IlG44tq39PTNRbqV1e00jUAOy4rLSGksviJ22yULxwSlI/j
	d2vnZhjWXjEv/WYqlbNT/duSlQhcfMXARv5EBC8HbsDWIdsyuAVKLWcRR5LBh7A==
X-Received: by 2002:a05:600c:4f84:b0:4bd:c354:3892 with SMTP id 5b1f17b1804b1-4bdc3543c3amr19550585e9.2.1797834140116;
        Sun, 20 Dec 2026 22:22:20 -0800 (PST)
Received: from hermes-agent.lan (0.red-80-29-142.dynamicip.rima-tde.net. [80.29.142.0])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed191sm178584335e9.9.2026.12.20.22.22.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:22:19 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: "Rafael J . Wysocki" <rafael@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
Subject: [PATCH v2 0/3] nvme-pci: hibernation fixes
Date: Mon, 21 Dec 2026 06:22:00 +0000
Message-ID: <20261221062203.33513-1-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

Found while making hibernation work on a Surface Pro 11 (X1E80100, WD
SN740, DRAM-less).

- 1: allocate the HMB with NOIO in the reset work (new, needed by 2).
- 2: free the HMB on freeze/poweroff instead of re-enabling a stale one
  with Memory Return after restore. Found by reading; no failure
  reproduced.
- 3: quirk for this drive on this machine: no normal shutdown in the
  boot kernel before the jump to the image. With the shutdown the
  platform reset itself in 16 of 69 restores; 0 of 102 without it.

Changes since v1, all from the Sashiko review:
- the shutdown skip is a quirk and restarts the queues
- the HMB is freed after the controller is disabled, without Set
  Features
- new patch 1
- order changed: HMB first
- notifier under CONFIG_PM_SLEEP (W=1 warning with CONFIG_PM_SLEEP=n,
  reported by the kernel test robot on v1)

v1: https://lore.kernel.org/r/20261220075435.1269722-1-ramonjesusmiranda@gmail.com

Tested as a backport on a 7.3.9 based kernel. Builds with W=1 on
next-20261218. nvme-7.5 does not have NVME_QUIRK_APST_BUF_512 yet, so
patch 3 conflicts there in nvme.h (context only).

Written with the help of an AI coding assistant (Claude); I reviewed
the changes and the results.

Ramon Jesus Miranda (3):
  nvme-pci: allocate the host memory buffer with NOIO in the reset work
  nvme-pci: free the host memory buffer on hibernation
  nvme-pci: add a quirk to skip the shutdown before a hibernation
    restore

 drivers/nvme/host/nvme.h |   8 +++
 drivers/nvme/host/pci.c  | 107 ++++++++++++++++++++++++++++++++++++++-
 2 files changed, 113 insertions(+), 2 deletions(-)


base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
-- 
2.43.0

