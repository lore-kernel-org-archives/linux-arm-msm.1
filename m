Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797753314;
	b=IQ1aYNSytjBFmnSb0wZaqsoJQmjGlX58UiTXf1d2NjbNPx6V7NeFkfolCRHoIRhkrZZ7
	 /xWN8bb6FRkBMqfFZMCx+XuTYK9o5zcmm+MVhmDMN1QX3SR63EUCMlrbvb/HF+p0KeLdS
	 E2QAROk+khkWi3Wdrr6fxtxK2SU4v6x4UMmBwBxW/KLYSw7b0qwIZZ1TayYtlhmz6CQNR
	 EotLAZZCgYTphZuglmENatSa/bWRoATPk66PtHkj3XTIpBjlvZC0nrDQAcdZjFC+MAJxP
	 cskx2eDHKJc3uNxTg/iVX2fE8s52ajuPkcerSQ32dzBI0NiHsRSaCxDb9NaYwjlIQ1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797753314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I5T1dViKtjimH1t8qY5IsSM0VUzzkcpkAiJeiVelWqw=;
	b=3q7pxwfyC0sKggPM8dAyf/s7fjo/1QZfHSSbPfe0jRR/0NSjSbwguxpehwu5nMg9agW9
	 CEzTim52EH5KuZXF4DWai79ACaUlwfCpJtrY9d733qKC+XdtE76BjZdnOu5feF5oQ7edY
	 pG3bjv9uFwbx+PF+NPD8lVmLtpnDYsVo3shrK+WkfW615e3VHu8aPjFWFm37EOSCEZ9gV
	 OE1n7knVKjxvMqzYb/i78DRD1L7j+fDVD7bcTAU+hJKg5c7ijg6d8fvuwq/KoFfuJGAIP
	 6tr5e32XLzn7/pP2HjBJadhpO9pXpflqmfdD+WLn54toI7I/s/NTyhnJ65vcqU7UzTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T5DdJfvg;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4502A606A325
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 07:55:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4502A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T5DdJfvg
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so1298214f8f.3
        for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 23:55:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797753313; x=1798358113; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I5T1dViKtjimH1t8qY5IsSM0VUzzkcpkAiJeiVelWqw=;
        b=T5DdJfvgbw0u0tYqLvxyaAR67ek3A2lhI3xfSTpX9ESfPSbrL2aF1vTNvEDA2nZKYg
         OVRXK/CipVIPkXmrok1nLXSfBkSslsyeEWlVvrEF0Wewst6l5oDrbpVQEN2PmwZAEgT6
         CwUZ4QZqa0DSYtuBcYxMs3DYKyVyc7T0Z10QVTONJQMimP7FvkwB4okyCn0hqsHKj6sM
         NTDWB1KQ5OT6kwnFN6LOfvW32w3NVK12hB3T9fBA3H5USNz5wZgSbNImvD7zIpQbbpq0
         xr3B7bnJ2UUR34z83E/dp4X2kDrYB0YpThx7o7NHfYGoD1+IHruqsz63d6oq+x0ouUNp
         lUpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797753313; x=1798358113;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I5T1dViKtjimH1t8qY5IsSM0VUzzkcpkAiJeiVelWqw=;
        b=EO1FHXmY5i9p19kbatDbS5pWveGc1V4ZB0+TgFYCz+3UmTfrKG+z1vu1MrGrZajsJT
         9gj4gcacwyU6hLzS9ch92dtpXpaiuAclG9pM4d+rdDiqkXybrLCoHDSuBYDmyC2AzIc9
         RCecD7LhqNh/PRdA3At0l3BVk7CKGU5tRYWkOmdCUchPVz8y2Pu9YpZCOcTnBhI5vrGb
         DW57iAc2TnHT1+/nuTrkSf07R2ixmwSxbb2nIx+TQUpa98YKRLN/b3UPaiBHhoQX8VCR
         EG5M/njo6ueqPmaUEY90bJ2XD/EykvjJHK7ZDq8yutvXSTNeTcz5g7WTuv9lShk7ZrzX
         S+wA==
X-Forwarded-Encrypted: i=1; AL+hErEH8mRnrrt00wi7FXmDwWFXbVStxm45w+xdQuhjbVeSXhSxck1VMZbCbetJlbx2SwD9Ba0tUlJ9UXA0wLvZ@vger.kernel.org
X-Gm-Message-State: AB4q+uFU34dSTp6zjnCx5kj91VrXSSFVoTE4nPY3vzubZQWAjthV3c3t
	93y7aYnVc9O35IozBgTvi1RRJFL255DKGcsrGZBfovYYz5CC+1Y8MjWI
X-Gm-Gg: AZFdTZfTIJx4SorQwMr5vHcuuSpdjYg+EKLbOK3VuL3Vxf+UqjEFqtH/W/PQrBDXWO8
	ZJN2HgnxsfD349xRc0YXqLVNX3wl3VYDjJXmKP/dUd3op7J3lZbJ1DfBxUsuVddcU5uOkZ1vqrL
	+XEcRezfIM8TbO93pFBLJ6D+aClrGjuhuTx5UhKvmESrACXm+RAgiOLVxb1LQrN+K0XZSDSEiZ+
	zAQDPLZjtH0ix9RhIJvj9XgWpoPOSOAI6ffx9Dy3VksPRZ2vnIrRDDK6uGvt0a3TEc3+IskhYrq
	6i4c+d+pD+zgK/3uuqvThfuCbF50GC+Fo2A7G2bS7I+c7Nnw0zvnihUoz80VqZKXM8alTujQW+0
	/ap++rtJPZEBP0xesxoiQoqj61VoYrXrk+x7BCJPCf+Tb/8wPNZO9hGw16nzsjKbljMaIKHEujE
	7ojjtLio3sjOx0tj8NO4bCGRXYbeDRQb2g8ssar+9zp1a+quWStZAly/4cqLtXbpl7MGQEHKuxU
	k/rCEKozYtU8mRwa2vNLHD+ZRg06y2yjSiU4Nr5hNe6o1snkopbPx7XgkcS/xzolWj5hNmxe7Lk
	qYE8hauL1XMJFYuKU5f+qqjR7gc0db/xULce/dvFnIEafC/eR+AjCiNV49iW3yRunoLUjm9H61s
	yn/vtnqDmZgwP8BEWCfViyygZUQG/uQ4rHAyddxPeJ2jEogpY0/FfO3Q2Ht4bF1Y=
X-Received: by 2002:a5d:5c89:0:b0:4ee:8d91:c6ed with SMTP id ffacd0b85a97d-4eee3f6db24mr6121858f8f.55.1797753312524;
        Sat, 19 Dec 2026 23:55:12 -0800 (PST)
Received: from hermes-agent.lan (0.red-80-29-142.dynamicip.rima-tde.net. [80.29.142.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cce81dsm8774143f8f.46.2026.12.19.23.55.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 23:55:12 -0800 (PST)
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
Subject: [PATCH 2/2] nvme-pci: free the host memory buffer on hibernation
Date: Sun, 20 Dec 2026 07:54:35 +0000
Message-ID: <20261220075435.1269722-3-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220075435.1269722-1-ramonjesusmiranda@gmail.com>
References: <20261220075435.1269722-1-ramonjesusmiranda@gmail.com>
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

The host memory buffer stays allocated over freeze and poweroff, so its
descriptors and contents are saved in the hibernation image. After
restore, nvme_setup_host_mem() finds the buffer and enables it with
NVME_HOST_MEM_RETURN, which tells the controller that the contents are
unchanged. They are not: the pages hold what they held at snapshot
time, while the controller kept using the buffer to write the image
and then used the boot kernel's buffer.

Disable the buffer and free it in nvme_simple_suspend(). A new one is
allocated on thaw and restore and enabled without Memory Return.

Written with the help of an AI coding assistant (Claude).

Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---

Notes:
    Found by reading the code. I have not reproduced a failure caused by
    the stale buffer, and there is no A/B test.
    
    Tested on a Surface Pro 11 (X1E80100, WD SN740, DRAM-less, 64 MiB
    HMB), carried on 7.3.x based kernels since 2026-11-23, about 220
    hibernation cycles: a new buffer is allocated after every thaw and
    restore, btrfs device stats and SMART media_errors are 0.
    Compile tested only on linux-next.

 drivers/nvme/host/pci.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index 8279412cdbd5..7c90f792f2b3 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -4316,6 +4316,16 @@ static int nvme_simple_suspend(struct device *dev)
 {
 	struct nvme_dev *ndev = pci_get_drvdata(to_pci_dev(dev));
 
+	/*
+	 * Give the host memory buffer back and free it. Otherwise it is saved
+	 * in the hibernation image and nvme_setup_host_mem() re-enables it
+	 * after restore with NVME_HOST_MEM_RETURN, although its contents are
+	 * those of snapshot time and the controller has used it, and the boot
+	 * kernel's buffer, since then.
+	 */
+	if (ndev->hmb && !nvme_set_host_mem(ndev, 0))
+		nvme_free_host_mem(ndev);
+
 	/*
 	 * Before a restore the controller is handed over to the image kernel
 	 * within milliseconds and nothing is mounted: disable it, but do not
-- 
2.43.0

