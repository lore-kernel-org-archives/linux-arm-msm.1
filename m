Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797753303;
	b=AJIFp3GInllTXCnAayJ1H2+pJ5eMQssJrcZCzPvozYtPpVDX2wbYQ73b7VZgaKJcJklD
	 jeyCe6gtym7/+2OlQQHsQJ6As2mS0LpoITG/Z2xD4TSn+jlFO7ZP5gxb/W5qOfyOk0igP
	 6sdFPr9GRmaS4H94cenWxpKtNFyTUC57FLuUhYayxOtB2nt0G3yCAbsaMAsJmvby1Po4L
	 Za/fBhXte9/u26naSgCquq0MZKIjjSp9fxPLCh8VDscT0l1QO8XcceGgWj061WPvQzGKX
	 q1/5F7n+ckqsOBbSEShpxyTE77dkXFqAbVeeeHeWpNXQSfX1wvyrUdFYvYWjRv0npeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797753303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N2YdqYCXBawNSdAAGOU1N+8xSWN/itPmEGe9GIBLv94=;
	b=gJYTlBNBgqLH6QfiOczfnDRa7wcDDnf56qUvw2d6gCIabbp6MRKVTVwXdwkYoTp/L6j9
	 TZfFqxAsTiVj+RIGlxaq5ptuMFy5LSMLRymAwRdTwLZBMSZHqOpQ3o/dJ9TnW/IeQhHZJ
	 pqGo4t4Jp8RUbvBD9Nc/bLJHgZjxYd4Tss7FCvpDUYlHNBoFFlqEO99FfavenSzwQ48av
	 61UGPChQON0unnbIXbDs5LeTsjUSn2SD44SlpTmsUQGD/cYjFjGmCjWnj+PqsjcaKiw8O
	 w/6Yhu0vg/I3/AnFSOZJIshb3FkH0HcW2u4u/x11CWB4W5YdWGjEKhpPh6xdX2/8uqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DOYHMn4W;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C7A3606A31A
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 07:55:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C7A3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DOYHMn4W
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ed3146c1c5so1252233f8f.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 23:55:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797753301; x=1798358101; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=N2YdqYCXBawNSdAAGOU1N+8xSWN/itPmEGe9GIBLv94=;
        b=DOYHMn4W+QuRIW9geK29+wttkMt+y86V18NqwoZOPoQ8XufQCXTuYPiyuVWV6ZWhxU
         32P/dxmRM0lVfRD975Wz0Dz9amMSe4IiIcUgTrzGvjaaH0uJlQ+G5VO7LjZTa9lr3XJS
         9Ksr6/1ia1wFcD+ztlbJHNNySgKYCNgXRs6rKXw7TjbEOEqg4HM84NBUGvNPv6+6WvwU
         2QK132CObQs0M1M6bTvifhZ1V91uMlrcT078KI0Rmdj8lUIUaLdEom8P21R+oEkE9LOm
         9e+FykovRNFozwEyE2kxZixeFGCBi+OYys9def9vTP31ukCqI0jDClQLAEPMNCosIAe4
         4idg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797753301; x=1798358101;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N2YdqYCXBawNSdAAGOU1N+8xSWN/itPmEGe9GIBLv94=;
        b=nN3wbztL8H1bWwZSxIrZv5FYRsjMZexujq2tjRHq2vFGhy8pCw6Zz+AUmL0AZ9guMQ
         SQ8jHxXHGbPo4vwz+kcGaoXQqOOZKPPBPnxi5G+BdxdbsTJdM7sqjE20hRLyJ9OXirnu
         s9O7IMfBzD3M2szARNDxdGKQKylIe+OYLtsLiPtUecqI2pKoiUnJOOp+XImuEOGwpJlc
         dQCpdd3ehuVo4gOWrPOAX7zXi39e55mPl/xoN+yYSMdWUbIASUTXBmlctoCFEPoPF0wu
         aRDXUsftssWAk98Db9ghAwHJQefXB7s2w7a0sOngcOruUVNTqIR5yvwM2aJyC+nYQmz9
         zOGA==
X-Forwarded-Encrypted: i=1; AL+hErFA0bhSSUCdeBreK//ZOH/2ia5AjkjG3fB8KFzzbq3zrFWWzJ0vk+9T+POMJBkJs/6U1HDwot3bSYGxcHG4@vger.kernel.org
X-Gm-Message-State: AB4q+uFrgVJsaExdAG9Twbq2070GEQn9WvpIHoy2sqPGjBqPwPh75m0j
	7RJyqiBL6c/+QUZZU4S24XKzSd7Wx/bQ1BlZW3POpdmYaPoHmvpgiNcU
X-Gm-Gg: AZFdTZcehOf8AeUE5YEIdpj4M4+0D7hcDCyvUlxvFLwqDKSXmDx2dYuYXRJaWV/0Id9
	F/L6MbV8C8KX3JmTb7IKjawYOf9jWIl/MceqbK7CIbPvFUhCAQzAmZcoUfkIHcC1cJM9EX/c0KX
	qEIskqAgVu76QUtOB0N+B116a3tqmsZYMv/xNYUpoOX4KIgMiGVwhaKkq+UsJNZFdllmFR+ypdF
	vWSKk5RYXUlVdDl4D+E+KnRVfYb92mhrwf9GhSzuy6hayllut888CfeDfwn1TRbg63Yhf5vWony
	HAkN2p7f6+IvKxvY121ENib1fyAo5VF7t7Q01sT4eBl8dBreP4rI1JWESwIP6VzSnrm8jJl2dt8
	KEn+gG5Ym7pBZ0NTNWOz1FFSrlT00P/Lb+CgH5mQpm4Eg41GVOfRiTjWOZCiAD9tYr3jUAfwFwi
	7AyP20nBXoMuZW4UEYsOf0UMdLydtE+q9fLTrDu4Tv5bXYSWa1bmxBqz6uRuo8+RinZCLnw5xpD
	uLUZb1+g1NvzlyHKPSU8aLN5VYbHfwmRNVcffWK6zmCJKKTjNptBBlZcliwNWT4gZmIrjxwfJiD
	4kSxjZ7AQ7LpuxC5g2fM+R0JctCYqJJVOOC1rBunfrGoZcH8SBUZf0np2hezF6lSlyjQ9gCi9DT
	L2a8hZDkksSGRaymAZmMtEQPhw+ea3K52yFVbfVDdQ/EwRS94/ydoCnFA4kaZVQ==
X-Received: by 2002:a05:6000:25ca:b0:492:3176:3d6f with SMTP id ffacd0b85a97d-4eee38b520cmr5876677f8f.47.1797753300759;
        Sat, 19 Dec 2026 23:55:00 -0800 (PST)
Received: from hermes-agent.lan (0.red-80-29-142.dynamicip.rima-tde.net. [80.29.142.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cce81dsm8774143f8f.46.2026.12.19.23.55.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 23:55:00 -0800 (PST)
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
Subject: [PATCH 0/2] nvme-pci: two hibernation fixes
Date: Sun, 20 Dec 2026 07:54:33 +0000
Message-ID: <20261220075435.1269722-1-ramonjesusmiranda@gmail.com>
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

- 1: do not request a normal shutdown in the boot kernel before the
  jump to the image. Here it was followed by a platform reset in 16 of
  69 restores; 0 of 73 without the shutdown.
- 2: free the host memory buffer on freeze/poweroff instead of
  re-enabling a stale one with Memory Return after restore. Found by
  reading; no failure reproduced.

Patch 1 makes the drive count one unsafe shutdown per restore, and the
cause of the reset is not understood; details in its notes.

Tested on a 7.3.9 based kernel. Builds with W=1 on next-20261218.

Written with the help of an AI coding assistant (Claude); I reviewed
the changes and the results.

Ramon Jesus Miranda (2):
  nvme-pci: do not shut the controller down before a hibernation restore
  nvme-pci: free the host memory buffer on hibernation

 drivers/nvme/host/pci.c | 49 +++++++++++++++++++++++++++++++++++++++--
 1 file changed, 47 insertions(+), 2 deletions(-)

-- 
2.43.0

