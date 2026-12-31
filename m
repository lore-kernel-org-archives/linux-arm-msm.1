Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720647;
	b=m6PW4zJRUfV8em5zC48rsB8QIHkh2XDvPL8SWSMBmN99OmtIbfgj+geuBdDac2qcLKvJ
	 k8krf3lDfd/1iieyo6ztdOflVEZhkK2Nu49NJoRp1554jXdYSxOBs8YlbAhIDfwZKLlZD
	 oVeuvXvK8N93WgbGirWEZ19p7U6a4w65G0IFlLkMmaaSYP/27KLgvowMQbBuGCK0bD+12
	 ukWLCtNksmWhEGZ9gS8UDIKsGG8LDFlf8M2jPOFZqszI98olfNUcJmVmUOglIcdTh+9gs
	 bXj6MzMZbkcMrc5dTbhEO7IczpuLzK7VBXvwQfB4Py2xImIsVAqwf7vacRclg/39hJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=aL9i+Hl4bBFnDIlUfUv+IMbNXq/95+bH7PaxKQffAEo=;
	b=gbNDscNW6JmFrey65Er1lQ8wnrFdarJS7oNGfHYnnbvWTjrs7PPJAaRByIl38/Xi/2yQ
	 WtKk49wvrRQJbOLR5MfEdn2hpdwaOytPSix8cGD0IUWXeSiwv29U6naOAe8pC2f6VWW0j
	 xR3kRh/B738gE5k+ol64oMEITzxRNkVtzdc7QpY/AE6xcB2leo8uYv+b+5wUNHTg3IC0C
	 jp/bDTotFX6bPXLz5SM2ZNAZn+gCFoRZUAtQGIUoStM5nTripv+ebBqpNbg/R6J+Nr3RI
	 EFJobUw7q8nRf4vyKgo8JRd+U5GT0hggcAsqduyhESBNNhuyBCBHl8cjalNVheH0zyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gLCSAF5T;
	arc=none smtp.remote-ip=209.85.128.72
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12EE0606A68B
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 12:37:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12EE0606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gLCSAF5T
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4a16dc2323cso68043255e9.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 04:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798720645; x=1799325445; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aL9i+Hl4bBFnDIlUfUv+IMbNXq/95+bH7PaxKQffAEo=;
        b=gLCSAF5TcqgGT9GNqJPkY6QUf8xd1YFoOfx5yV/pv8WaUfx+BuUnKrNul77Fn8aAvO
         NZw53W7OUcVz/Syq4Od6Fp/dMGrUrMHSizlP2bba7Y3F2eC86iEO0wsJt2Wn/Pagokif
         IeAjrx/J/cIUNOvt60eIUa0K3eVuKoNGIlWMUU9uIfmLD0hF/uMhMjlPzQimupWGccIJ
         e97r6r/287kL2y/a3hFc4BJCPyEu17jMa5nUSvAjiOHONVc9Or237PjbU1boI4zzKyjK
         E2rn7pQ84hsM+Rut0MfTm4AM7UDs1mUeQ8ThRTlSBWCLEujGEtVAd/Un5kioA3YwfL8p
         s08A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798720645; x=1799325445;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aL9i+Hl4bBFnDIlUfUv+IMbNXq/95+bH7PaxKQffAEo=;
        b=bpPvyxa8bGw5zfzp7lfx4nsj3wAccU+cKXyW4wXrwMv6QHZFaOZ6qCQEy0nIwZh/4x
         TDecpOHdb/qQ0JGAZ/qXsHgeYjpq4oK++BwqWakBvmXx8XXze1mK01alChGCIrBze88p
         sGuPSAvI1K5ta72R6bcitPNiLNcbkXGQg9vWDVsiTCUOpvdGarhxZLPTaXon7lin525H
         Sje65Ib6veElUHKhHNTqoUggXe6SsrAEVzL8Ol6PTTL2Fv8vh55jzVYlmCAKOCpQlIfZ
         V0+tQyHt2LlVbTpIZvGMDDQyzIEuTM7YBcBNLhjGTETHTbHsqfQjW8dvDoXrWobZrc21
         zMDQ==
X-Gm-Message-State: AB4q+uGgBzCI/Z1lmhCAojwISXpFQGeSxzACs45w0z5gsSUufFZMCP5M
	ww7i1O5B5fcVxofkoGhzUpfDNzxyzrj3DnXIS76chWsjzRrLVKvJ+jd6YJYsLTg1Qb+b7oZ5LHS
	o80dGTKkX/Ec1yA==
X-Received: from wmbz1.prod.google.com ([2002:a05:600c:c081:b0:4bd:c349:9520])
 (user=smostafa job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:4e91:b0:4bd:b6b5:6a33 with SMTP id 5b1f17b1804b1-4bdcf8bd5f0mr480454505e9.7.1798720645429;
 Thu, 31 Dec 2026 04:37:25 -0800 (PST)
Date: Thu, 31 Dec 2026 12:37:13 +0000
In-Reply-To: <20261231123714.2399307-1-smostafa@google.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261231123714.2399307-1-smostafa@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261231123714.2399307-3-smostafa@google.com>
Subject: [PATCH v4 2/3] dmaengine: qcom: bam_dma: Do not touch remote BAM in remove()
From: Mostafa Saleh <smostafa@google.com>
To: linux-kernel@vger.kernel.org, dmaengine@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, 
	bartosz.golaszewski@oss.qualcomm.com, tyler.baker@oss.qualcomm.com, 
	Mostafa Saleh <smostafa@google.com>, Frank Li <Frank.Li@nxp.com>
Content-Type: text/plain; charset="UTF-8"

Unbinding the crypto BAM through sysfs on X1P42100 resets the board.
bam_dma_remove() clears BAM_IRQ_SRCS_MSK_EE unconditionally. For a BAM
that is controlled or powered remotely the register may not be
accessible: the clock and power of the block belong to the remote side
or to the consumer of the BAM, which is why bam_init() already avoids
every register access for such a BAM when the DT provides num-channels
and qcom,num-ees.

The write is also unnecessary. On a remotely controlled BAM the driver
only ever sets per channel bits in the EE mask, in bam_chan_init_hw(),
and bam_free_chan() clears them again. Both run on behalf of a
consumer, which keeps the block clocked while they do.

Skip the write for both kinds of remotely managed BAM, using the same
condition as bam_init().

Fixes: 5172c9eb89d4 ("dmaengine: qcom: bam_dma: add controlled-remotely dt property")
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com> # Nord Ride Embedded
Signed-off-by: Mostafa Saleh <smostafa@google.com>
---
 drivers/dma/qcom/bam_dma.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index a500e518e149..ed2261b5520a 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -1407,8 +1407,15 @@ static void bam_dma_remove(struct platform_device *pdev)
 	dma_async_device_unregister(&bdev->common);
 
 	pm_runtime_get_sync(&pdev->dev);
-	/* mask all interrupts for this execution environment */
-	writel_relaxed(0, bam_addr(bdev, 0,  BAM_IRQ_SRCS_MSK_EE));
+
+	/*
+	 * Mask all interrupts for this execution environment. A remotely
+	 * controlled or powered BAM is left alone: it may be unclocked, and
+	 * bam_free_chan() already cleared the per channel bits of its mask
+	 * and reset it if it is powered remotely.
+	 */
+	if (!bdev->controlled_remotely && !bdev->powered_remotely)
+		writel_relaxed(0, bam_addr(bdev, 0,  BAM_IRQ_SRCS_MSK_EE));
 
 	free_irq(bdev->irq, bdev);
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

