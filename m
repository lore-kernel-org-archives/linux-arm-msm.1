Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841329;
	b=Q0TKHs5qZhtIq3PHkAly5AEgZPD9HdUD9Wdm5/9/7ceTk+3tPodXT1ZakanhuT27QP+z
	 6tfmkehJhXncEKYqZXm1sev1kyGHbZMrI7r3lY1fR3MuoCifl1oQJCamEzvI2PxRJUawU
	 c7dkKXvBUK57Esdo+RQEXSqWhzQ4VWuEEWA86+SZc7DsUI/y1+6Nqisk7ypYwxqK1yPF0
	 Q6zCg2XOSBRlilBvkmceZIZ9MBfaaOL6BGX47STJEJuNGrSqEn/sOW49LIfAMoVML/p/v
	 j1EYVO1CUmsoVHYtLPVtmQ0O5cabEpbwYq+MpEQiuaznd/tBkL1sFMWIoLh6OhiDHxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7CeneKf8FUPi6Q9s1OuoMLjb2A5D8fiDWSIqlZKjwWY=;
	b=R0oyzPHS/8/wSMU/28guYQI+eVOm5Pl4kzJM3FPWSYSdWyjPYRWJbJ6XILWxWoEO+fnM
	 TvwWDiEZoKmcESvrVlUyCylQC/FcmCJQX/egOFGM5gOKcuDKVftIMXb8wqDt7Bsu9OFfQ
	 stP5+YLNK/EO77lybUcHREqjQtjMa45SOcnMyzJ3U+LBMR7QcPyQZcNliVbajTEQCGBb+
	 LHqXyA/SYT8zNSmCSR/5DILsSbr1e+1N/1+UfQ1RbkURjnZupITDhWjNkGMQEQ9xszwZQ
	 ERRTCpLsgxo2IFlKLWjGCFZ6GEMI0u6hnX+opTPPBsGzQosVxtWIMTmGsx8yD06n3bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XWzGWTWK;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF2D0606A335
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 18:35:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF2D0606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XWzGWTWK
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4b467581b98so8497275e9.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 10:35:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796841327; x=1797446127; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7CeneKf8FUPi6Q9s1OuoMLjb2A5D8fiDWSIqlZKjwWY=;
        b=XWzGWTWK3J85W4afOT2Wc+KeH81ZUx1HT7kFWHpw/XhWW3Ff4pWqCZDEHHsnG1FuBV
         niXiSbq6YX9D1v7/hvC+6S/Ov88FsCaTv/1JYN6b9X+hRZwN5Ts12B4LhLClvwovTV88
         urViH2jl2vT2tDFMQfUT7jv2Z7f7xvz23GVRAkAb++0x8zm6cuCuyVlhuRk3nd3eIPZy
         ctrNrnbQNDn52rx0xp9xexphBhc6+plT8iZnbXF/FaSv1VeQzMWBcby+UTnZGNUt6Yuy
         XLKnuwGMijExo3ETY/OMySnXJrVXpgatSIyvQw7Itig7HeNwFz1tJMoO/1b9h2Tber7s
         WYiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841327; x=1797446127;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7CeneKf8FUPi6Q9s1OuoMLjb2A5D8fiDWSIqlZKjwWY=;
        b=LIQAWng1RQ9xbyMFrnSAHVq+MMKMaycL/Gr0iAsDvHm6iC1gnQrCEy73DwxjXF5eKD
         kEiyapCvJguX31vuIAOtrOau1jNJpyZSeGbyvAl2esdZhTO3zBvcq8DecCJj8IoHBYG1
         aezUEbmESBwGPdjfzb0RcuBVnDVbHSppyjMiDtZnctlRAigOz9fCjFKM2wUtpEeLxkKZ
         hfgocdMhUPO9ZaqzXg2U4J4iJYlKIyOUNrqn1UHnwkNl8P7VJQua62JuDVd4WY9I9Ml6
         hX9Q8u9O4UZqDD5mp9hXc0YqkRmGlZg1he8xit0YmgP/ctqxI6g/ZMfzTXyLPxwi1NJ3
         ClaA==
X-Forwarded-Encrypted: i=1; AL+hErFUMmzP2YMzYC5IKuNq6wp1VPMIuHbfFndcQfy4i+DLgfFH7tOhFe6HnQic4HDx9EJkKI/PWBkiyBWdmUal@vger.kernel.org
X-Gm-Message-State: APuU4Z/X7QcUYO28XQIbgkwKv/Ukef24GcqNr1I7LL4VfJUZB0JtJmHs
	P5nk54bQfPVwEVfGR3BQVJ+HTaS/S0KjssWy8dufo3IYARrNiJYtXttp
X-Gm-Gg: AZFdTZcvRW4KsBKzY2A16MKjRvcrIECpN8VbHFx1kJHAITW+WDYgx8AlU9+Paq5qb13
	+esNNrE2FoEQG8KdongkZ/eKf+Rf5qVeDWlt+P3n0SguOAy1Sg9J+L0PhrNbJ6trimXFn1Q/xiS
	1yz80XDvXOcLAJoBGOJKm1B8YRvwmLgFOdA8eaX4PlUrDCULHne5nC2IIZuib2/uhGpGijGbsvP
	7H0N+lK2jlkkak2DQZHOET4b5siMAi7B9lmm8QW5L7ItEKv8l0BCsBv9zOx2e365fRQ2ivEjv2A
	eHj0CGtxhsbNsnDuJMIl+GseD8MglsGiyP6og0Mm8xg+S+o/n7ZNO8yAObGfH5tmc9YEDWIzDNs
	WCGQm7ZCruzfvyLAasWprPMdGzCruFEr7UBQLnvIyNWuOcppUZ6FoT8AiK3qJRLSm7cDLnl0Olr
	7CsEAbr+lX1p/CxVLP41aAPAkhFA2gYZl2+N57XgEXHrGH7hi9j6xYgx/ac5htjNGNcmSCs/tGC
	nTrnqnjogj4Mx5CKnz3BTQsZIMGyXZqdbKfTtuE6bTd28H+PMxnFx9JGo+zwT6oaS1zdnigv/6W
	ykvUFsoI/1X5CMjnhJ9JBxtbEVgqhQZhdPzTfzHovXGCcoQcZuwPR4lt8MdjMjynqiz87YJ7OXx
	6qNCNxvvF8az/oyyztJBVwypu4GjvqkQtS+x8+fEF3OPb3qiAabtYLnu6TZGY8K5WNg==
X-Received: by 2002:a05:600c:3553:b0:4bb:6a5a:783d with SMTP id 5b1f17b1804b1-4bc0ed1e180mr75119975e9.18.1796841327194;
        Wed, 09 Dec 2026 10:35:27 -0800 (PST)
Received: from rumirand-microsoft-surfacepro.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc19fe9e3esm6356525e9.11.2026.12.09.10.35.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:35:26 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Kalle Valo <kvalo@kernel.org>,
	Elliot Berman <quic_eberman@quicinc.com>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
Subject: [PATCH] firmware: qcom_scm: Keep VMIDs >= 32 in the qcom_scm_assign_mem() bitmaps
Date: Wed,  9 Dec 2026 19:35:20 +0100
Message-ID: <20261209183521.320587-1-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 968a26a07f75 ("firmware: qcom_scm: Use fixed width src vm
bitmap") made the source VM bitmap a u64 so that VMIDs up to 63 can be
used, but qcom_scm_assign_mem() still builds the new owner set in an
int:

	int next_vm;
	...
	next_vm |= BIT(newvm->vmid);
	...
	*srcvm = next_vm;

Any destination VMID >= 32 is dropped from the value returned through
*srcvm. On arm64 BIT() is an unsigned long, so the bit is set in the
expression and lost when it is stored in the int. A caller that later
hands the memory back starts from a source set without that VMID, and
TrustZone rejects the reverse assignment or the region stays with the
remote VM. VMIDs above 31 are defined and used (for instance
QCOM_SCM_VMID_ADSP_HEAP 0x25, QCOM_SCM_VMID_NAV 0x2b).

The source loop has the same problem on 32-bit builds, where
BIT(b) for b >= 32 is undefined.

Use a u64 for the new owner set and BIT_ULL() for both bitmaps.

Seen on a Microsoft Surface Pro 11 (X1E80100) running Linux at EL2:
assigning a memory region to VMID 0x39 succeeded in TrustZone but
returned *srcvm == 0, so the region could not be assigned back.

The bug was found and the fix written with an AI coding assistant
(Claude); the change has been running on that machine since
2026-11-27.

Fixes: 968a26a07f75 ("firmware: qcom_scm: Use fixed width src vm bitmap")
Signed-off-by: Ramón Jesús Miranda <ramonjesusmiranda@gmail.com>
---
Testing:
- Built drivers/firmware/qcom/qcom_scm.o with W=1 (arm64, gcc 16.1),
  no warnings, on a 7.3.7 tree whose qcom_scm_assign_mem() is
  identical to current mainline; the patch applies to mainline as is.
- Running on the Surface Pro 11 (EL2) since 2026-11-27 with the
  camera ICP firmware assigned to VMID 0x39.
- No standalone reproducer outside that driver.

 drivers/firmware/qcom/qcom_scm.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/firmware/qcom/qcom_scm.c b/drivers/firmware/qcom/qcom_scm.c
index b1a821d..62d138c 100644
--- a/drivers/firmware/qcom/qcom_scm.c
+++ b/drivers/firmware/qcom/qcom_scm.c
@@ -1281,7 +1281,7 @@ int qcom_scm_assign_mem(phys_addr_t mem_addr, size_t mem_sz,
 	size_t dest_sz;
 	size_t src_sz;
 	size_t ptr_sz;
-	int next_vm;
+	u64 next_vm;
 	__le32 *src;
 	int ret, i, b;
 	u64 srcvm_bits = *srcvm;
@@ -1303,7 +1303,7 @@ int qcom_scm_assign_mem(phys_addr_t mem_addr, size_t mem_sz,
 	src = ptr;
 	i = 0;
 	for (b = 0; b < BITS_PER_TYPE(u64); b++) {
-		if (srcvm_bits & BIT(b))
+		if (srcvm_bits & BIT_ULL(b))
 			src[i++] = cpu_to_le32(b);
 	}
 
@@ -1322,7 +1322,7 @@ int qcom_scm_assign_mem(phys_addr_t mem_addr, size_t mem_sz,
 		destvm->perm = cpu_to_le32(newvm->perm);
 		destvm->ctx = 0;
 		destvm->ctx_size = 0;
-		next_vm |= BIT(newvm->vmid);
+		next_vm |= BIT_ULL(newvm->vmid);
 	}
 
 	ret = __qcom_scm_assign_mem(__scm->dev, mem_to_map_phys, mem_to_map_sz,
-- 
2.43.0

