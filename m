Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507927;
	b=GaiS8LTxQJ1Aakr/CoWrqVlBOCHC2f40afXMXgAYbD85VOHHn+dN9YNNPnAo7qOwBwL3
	 jsrjIutR25bx+Nzbhk8vmNc4Ckd++Wks3DvPejaV2kIOc8vlCC3ZQFNfDApa0MGO9+z85
	 QV7c0p3n+jdbxzNY/rp/p1iMyYBx3dQe5vudXRQj5FmrSOxssteA1xNcTSM14K0qXmr+y
	 P27yomQK1WxJjkxlNMEP2HG/RyvLyQQ707nTiqHUSHQhoQvEIk2QB67SE3JJfh45h9fjf
	 uUHCWDCzijB9PEpKJLPi1E43HaJOnXt6QnAmWXV9wHunhzuKsQOpvIyRGf3om18eq3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=p0IQtVJJvTCicEWvxWH/aUV2yf8HpSbR0OmoODEkvE4=;
	b=M+38tL9FPFKb88rridPkLn0h0rqZSLTM4cGB4MeHvwL8rzS0WVcRQyI0SZL3kVYTWXHf
	 iaogPlehEt+kXK9Jb00tah3KXtAPmV15kQGXH3adem6f6XTZniLttWeVXDk4IUwgARvah
	 eXHsZgRCoN9yI+j2ToRS2Io8zZt3bxFUhq3ZcMfFBl45qGwkuWqjYhR+eA/H2YQqV69oe
	 IAZ0/c1L4tj5YS18+WmOxonyQUn6OdPnDp8b0P/j9SSvgfSDN+lRLEcbDq2LmGhPg8Du4
	 5x/riUc7rZWQg02VzWseX7+paQOIQswffqwgBD0HUzp+RgfXQMg4r/wjBXZYhD8qz7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qrg1ksEf;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D577C606A335
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 01:32:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D577C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qrg1ksEf
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3bb719a2acdso3547934a91.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 17:32:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798507926; x=1799112726; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p0IQtVJJvTCicEWvxWH/aUV2yf8HpSbR0OmoODEkvE4=;
        b=qrg1ksEfdepXG34pVW43SZRyezs1CDR56daAslmHGtBGfwwXKUkFa5Vj4R9u6KF+ie
         VpEkMi7KJ/RP3FvuXJN4AvzS/CXZpf8y0q9uzIl/plONValu7ri1j5lZ3NDvhso50/3G
         VB4mZMgjjXOo/TUYA8Ipch3CQbMUR2l6SCltXC4lEwk1FLpKULT7AjuJYDYYXgkHIm84
         nwc+PeeA6n6bpDgrfqYQqG1m7OfNNTtLqXDwXgICHhqtYB5ARRxCkqUMdE0wicpMVqtc
         wqDY+wYkPzcL7xiwKYC1GWGKIHtJjAgvO185CkCQMs1e5hzMPJq7jzhil5vTqoSkEvYm
         Hnjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798507926; x=1799112726;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p0IQtVJJvTCicEWvxWH/aUV2yf8HpSbR0OmoODEkvE4=;
        b=zTdFQM1QD5H5Vjhy1PiVaozxZk5K1AP3w9q3pgcHqj4PprE+Gl/mtU1Hk2g8Kg/lVm
         4fd4jeRnDQ72I4ioM3Hkv5hRCWPXE0WUAQjIrlzQFXz1UAgkaeX70umru0o8ZChhIjlH
         +uh4h3ON4e477RWSUcNOihhmIC9b0nw5ev0i6CjVaEDpwDD+rwwtAY/b2LLAPKbcBl3z
         pCwHoVMTsGuMRfPZNtto50lrIV+f9Gxh8Tl0GBD+rnSyxcLp2UOpxn9THU1aHwXpRZ/0
         5z2/fLvWTGruXp5+h2qKeXtxpaTsd/lY/FEU+ie6FPv5vCCa0Ut6vjpJDAlxxfmLGcHe
         v6Jw==
X-Gm-Message-State: AB4q+uH/2gbqxcimQj6MHaf0PmVng5yK2h8A1p5kW8Sp3Z62S3NE/MqR
	brR7HP5MvCGxSEIdRJdLokSuoseRME3AQqmIv0o5fZSMYIt6raMxQdew
X-Gm-Gg: AZFdTZeyCr9N52UIlIz5NBmFQV8dZSUmBfaVOrMPxqSyuoZ/1SuG17CsOLFrI7V0C/v
	1fdm69NgHIGoe/ic9GNSq96kqJFe8EjLD9+k+/DAoiT7Jup/ikMUAbLEKehosA6UaxlXRk7L31h
	m8OJMP1FzaZ5KxWyu6K7sbYc9dsY6SsoWpF3eJ00sbHB+5bXvYmXPWEZpOqp9PZhWBu8r9V0goQ
	S4fh1WyiQAFF4HbU3iwpmX7jhmJFEmsVFhHs2ipNT+yOkiSBSdtBN6qjLkolNRcb4THL/+EgUpU
	jcMcOqEpcd3GedoLWRnCHe4o+ZZw6VpWB+PHPAov/JND5wxHj204hWbdX86SwXpEm7A9bdEsO2N
	adhspvXE/ZdJj3v+X/o+238S7Y61VC/m4WQc+f2Kn2fbeeo6xmUIokFGJYmM/I+w/wyb4cGDMu7
	D++JF/bCFJHfy9bTytuev9hWxaqUWf393viVag5xD5188u7tbxGUs0XcIktYUlBBLhRLTzZI7to
	6bHy21htaRnanMwyp7dDEYCnjtnW/LIa5gSmOZ1RvpKR8jLhNdWicKi0GNj7bucYdqWPvAI5ROa
	/FD7P8HY+wyYoFFP0PSP/waS1zasPfrUUvDT5m0MG8B5LeAKylomgJMEFqou/UTgGbO6bQ6fAd6
	cYSgubnIXkbBpuZhDc4T2WlyQXcE9HLeSU7BUXwhl
X-Received: by 2002:a17:90a:a115:b0:3b9:b6a7:5e93 with SMTP id 98e67ed59e1d1-3bbbb8e34a0mr12578371a91.59.1798507926091;
        Mon, 28 Dec 2026 17:32:06 -0800 (PST)
Received: from localhost (32.16.125.34.bc.googleusercontent.com. [34.125.16.32])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm24930622a91.0.2026.12.28.17.32.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:32:05 -0800 (PST)
From: Chia-I Wu <olvaffe@gmail.com>
Date: Mon, 28 Dec 2026 17:31:41 -0800
Subject: [PATCH v2 3/5] misc: fastrpc: skip remote heap with iommu
 passthrough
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
Message-Id: <20261228-mica-adsp-v2-3-4605bb83dce9@gmail.com>
References: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
In-Reply-To: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
To: Sumit Garg <sumit.garg@oss.qualcomm.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Srinivas Kandagatla <srini@kernel.org>, 
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, dri-devel@lists.freedesktop.org, 
 linux-remoteproc@vger.kernel.org, Chia-I Wu <olvaffe@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1384; i=olvaffe@gmail.com;
 h=from:subject:message-id; bh=EwhX6AbSkwP8Gzx/R/qQG6xo7pFLTwgCd1u34xm3enU=;
 b=owGbwMvMwCV2uuv6dHcvAWnG02pJDNnGvP2v8h7op3/7PrUi7PPTskklZo7vGPcFv6iJnlAQ0
 Lk2cWJORykLgxgXg6yYIstOpc9fAzMKL98RblwHM4eVCWQIAxenAEwkVpiRYdO2ZVZ9e5a6ZS+M
 YN/226B+s5yIOQ+nv8zC79wvuOv/xTAy/Llk1/G5iSEvKLQm7BLb6l86viL/Op+K+cvccTx2xkm
 dEwA=
X-Developer-Key: i=olvaffe@gmail.com; a=openpgp;
 fpr=8C8F791802BBB330399230F27CB6CD58BE1B6831

Commit 5bdab8e3f7651 ("misc: fastrpc: map ADSP remote heap into
remoteproc IOMMU domain") maps remote heap into remoteproc iommu domain.
When the domain is IOMMU_DOMAIN_IDENTITY, iommu_map is unnecessary and
fails with -EINVAL. Skip iommu_map/iommu_unmap instead.

Assisted-by: LLM
Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
---
 drivers/misc/fastrpc.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 283521a70ecfa..f2d450e03c7e6 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -2694,6 +2694,11 @@ static int fastrpc_remote_heap_map(struct device *rdev,
 		return -ENODEV;
 	}
 
+	if (domain->type == IOMMU_DOMAIN_IDENTITY) {
+		put_device(&rproc_pdev->dev);
+		return 0;
+	}
+
 	ret = iommu_map(domain, addr, addr, size, IOMMU_READ | IOMMU_WRITE, GFP_KERNEL);
 	if (ret)
 		dev_err(rdev, "failed to map remote heap phys=0x%llx size=0x%llx err=%d\n",
@@ -2731,6 +2736,11 @@ static void fastrpc_remote_heap_unmap(struct rpmsg_device *rpdev,
 		return;
 	}
 
+	if (domain->type == IOMMU_DOMAIN_IDENTITY) {
+		put_device(&rproc_pdev->dev);
+		return;
+	}
+
 	unmapped = iommu_unmap(domain, addr, size);
 	if (unmapped != size)
 		dev_warn(&rpdev->dev, "partial/failed heap unmap: requested=0x%llx unmapped=0x%zx\n",

-- 
2.98.0.rc2.307.g244b56dba8-goog

