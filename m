Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001094;
	b=JXo5tcrrCGi01gdY7jT+lfOR4UeHjB1R2+Bk2mJHA32t29O9/MIdP8AYNr2H6zyxvB9/
	 /AKVocfsUMH1qpZt6wiTZo0m4wEskbgyWaPSPPzYsvTbvM5w0DBOB45xMiJB8Q63Cqzy8
	 9NAUsViu626VP7yAilUWnI+bD8Dpi54GpbrvuMN4+AFrJw1GZeAjF0yoG8YUSFYwjQlV9
	 vxPDQfM1yvGHu7dfttTR3RnO6PA3RHyNH1Mhdh2Ae5BnfOJMAy3j7tX2Ozg0MJjyK3Y7D
	 rHNOUWnpO8x3UVYclmgZVb+ycQ2fpBfEERqrhqSMnuspVY8bFfAorr6ExDXRH8YZbyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BmTocHRnuM0veauTOZQm2JmjPsX2qlXrBhu+3ZzbBkE=;
	b=2otj9kXkJeN1hDW2nmplCdTjs6GxQQH1kLow+bYkJ8r/VfWJKaIki0D1uyDcg6LkfVu1
	 /IN3SsAo8iOcz7VrfU3KJ+TT4g373qqULPHNk1i7Qs8BAKplvXmgNwrzFFsSn5+jLtC9u
	 0EwTJaKeH8HQ8/1nQfah9DiqK/hlyMooj6muUnZcaXXyxxQey07YpTUUHShkNq3AEYy60
	 NtDtOuJKqEmbrXkvteWNG2UpdaA9zvMdl66zkrzTIh+dea8qfoHhOQxkcW/h6XQR2+RbK
	 Vl/aOvD5gq4ZVl5D4TCeYY5794IDDkFS0T5j5EYyoPC95ffMZAqET2LNAx/QHy1Xm3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W+mRi6oj;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E63606A336
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:58:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8E63606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W+mRi6oj
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so438058f8f.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:58:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797001092; x=1797605892; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BmTocHRnuM0veauTOZQm2JmjPsX2qlXrBhu+3ZzbBkE=;
        b=W+mRi6ojeha44C2bIJdrJrrpVmB4aApB+SPTbw1emmgJJkmWlkPu4ySbf/DU9l2VPd
         AAN+QXXLeYXVI4L3MedlF6wuTz1H96wMXjCxDMf+oaqHCrHc8lTr9Ldn6eZC//HzmW23
         /s4Di0UdKXOGYcmN25CgwxPYfKDyK1nrIJs5QyKPM8sU/cP0dufffx0/90A9Gs9YMhSk
         uXYKaboUpyFoEDvW0g1LH8no6EM31yhdtGlv6MZgid+5Jf+Dv/WpZaRUghH9qCAuIy3Y
         3peJBCeQPearhzAcj/w8qUgxRvPIOR3WFKUrzFTjuM+xT6uFXVwh/Hoe48+nPHrm8zj8
         TvgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001092; x=1797605892;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BmTocHRnuM0veauTOZQm2JmjPsX2qlXrBhu+3ZzbBkE=;
        b=aj6PPN+c96l/9avAVPXWU14XMEfFclG1fEh3Xy50RV8/rQeYqXKA3Wi+C0AZofCdQk
         CBUhkJ4ALGZfCgjzIp+3VkUpXGI0dPMpofr549gZha2/dg3G1oGo79b+Bj7inw61WN/6
         kJPqlYR/j2XaOdna4cAZyFyCD19ORbHrlzMKC7AWXE7jEEokMTbxei7sfG5uYraGRS4g
         SQNSf7qoQJUIMtFh776cG3n60Qmn3dGE5hlZXkmKxILVkl8oYkKN9WDF3WbmBG2FuB3k
         XpIZ4FxgwH1BGmpP8EZb/OFAp5Enp+dXl0mOvaiK/8/8jToi3qNocuYIyxC1nn+yBfag
         r5CQ==
X-Forwarded-Encrypted: i=1; AL+hErGGWpxNBviZLyf5yu/c1qDgLLOOnR8MJjZNF6Z/0yqM4dF2D4ehDImTCDLrXmmgmujghnhhOH7RYq/LP425@vger.kernel.org
X-Gm-Message-State: AB4q+uGC8wOQfBUsjbpaGqiS348cP+Uqgn+GzIwib6WdD+AM+cjGgwqj
	ScFPd6v/gx+m9OJHWeZWiivjl/SdZCKB5e+Wj9SodZz3hbOtUmjpIGeM
X-Gm-Gg: AZFdTZcsvNG3mba2r4eyVQdMTPkJRBV/yCa1S4K3M/ivYrARMiLaXt6pS4EcLkI4tQj
	PVQQBX//lbhzPdr+RTDpEqlTDJj5+6ONtczfEucgWaORx6OUu2Znh3UaVX1uzBzapz8tma5bj92
	qqFDZyQKlpf0i0biD8WzA0Hw0RAfSs3sHFjcYyxvWnhs78aWQixBtyQos4lBrLHE2G/0wLWIUK+
	JWOWJiV60UjybBXgwOknjtxz0z2mMwdcLFIcuDoO7BzdxpCWOfwbn6ki1Xhid25f1m9ebtd45Fn
	hqLqS8mnt5vt4eNlnaz/PQqcWqfiR9XznHkY7CNEES16IQfoon2EZUC00e1UfMCB3gCgvz2J1PY
	4XK5q4PzvejG6+/K0mMKjMkmGq6QKVK1E4GYVnuoJRmWCRPcTWlLXGVDKKJuJF4UR6+DI/MYklQ
	nS17GapfrI73vlDYMgZdLZ+6It0ORoHiBVpM71DqRETUJimJK33fvH5EXHbvImDh39IBFbIGQy3
	a9daX7SUObrLJJwBbz80OsYLcbDtMteRoESfOM8IPqKmf7pYJ4yh5nC+X6rD2TqvpRh2D2njzmM
	Xs/gHAvkdUHQRhYC0zGPPlppyYpzyqdeasvyIrQnf0OADJVAQL7nu0WcHWRs+Z8KPmuGvynmubJ
	h1/78pI7MpdCDPS78LOOOTngSSi48/HjX5UHWcnXDRBI=
X-Received: by 2002:a05:6000:4509:b0:492:b1c5:6db6 with SMTP id ffacd0b85a97d-4e398e8df4dmr2477075f8f.6.1797001091796;
        Fri, 11 Dec 2026 06:58:11 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f5f8b85sm5804343f8f.2.2026.12.11.06.58.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:58:11 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Kalle Valo <kvalo@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
Subject: [PATCH v2] firmware: qcom: scm: Keep VMIDs >= 32 in qcom_scm_assign_mem()
Date: Fri, 11 Dec 2026 14:57:53 +0000
Message-ID: <20261211145753.4046323-1-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209183521.320587-1-ramonjesusmiranda@gmail.com>
References: <20261209183521.320587-1-ramonjesusmiranda@gmail.com>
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

qcom_scm_assign_mem() collects the new owners in an int, so a destination
VMID of 32 or more is lost from the bitmap returned through *srcvm. The
next call then passes the wrong source VMs and the memory cannot be
assigned back.

Seen on a Surface Pro 11 (X1E80100): assigning a region to VMID 0x39
returned *srcvm == 0.

Make next_vm a u64 and use BIT_ULL() for both bitmaps.

Found and fixed with the help of an AI coding assistant (Claude).

Fixes: 968a26a07f75 ("firmware: qcom_scm: Use fixed width src vm bitmap")
Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---

Notes:
    Changes in v2:
    - Shorter commit message, subject prefix as used in the subsystem (Konrad)
    - Dropped Elliot Berman's quicinc.com address from Cc (it bounces)
    - No code changes
    Link to v1: https://lore.kernel.org/r/20261209183521.320587-1-ramonjesusmiranda@gmail.com
    
    Testing:
    - Running on a Surface Pro 11 (EL2) since 2026-11-27 with the camera ICP
      firmware assigned to VMID 0x39.
    - Built drivers/firmware/qcom/qcom_scm.o with W=1 (arm64): no warnings.
    - No standalone reproducer outside that driver.

 drivers/firmware/qcom/qcom_scm.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/firmware/qcom/qcom_scm.c b/drivers/firmware/qcom/qcom_scm.c
index e246749363ba..e979aebdc344 100644
--- a/drivers/firmware/qcom/qcom_scm.c
+++ b/drivers/firmware/qcom/qcom_scm.c
@@ -1286,7 +1286,7 @@ int qcom_scm_assign_mem(phys_addr_t mem_addr, size_t mem_sz,
 	size_t dest_sz;
 	size_t src_sz;
 	size_t ptr_sz;
-	int next_vm;
+	u64 next_vm;
 	__le32 *src;
 	int ret, i, b;
 	u64 srcvm_bits = *srcvm;
@@ -1308,7 +1308,7 @@ int qcom_scm_assign_mem(phys_addr_t mem_addr, size_t mem_sz,
 	src = ptr;
 	i = 0;
 	for (b = 0; b < BITS_PER_TYPE(u64); b++) {
-		if (srcvm_bits & BIT(b))
+		if (srcvm_bits & BIT_ULL(b))
 			src[i++] = cpu_to_le32(b);
 	}
 
@@ -1327,7 +1327,7 @@ int qcom_scm_assign_mem(phys_addr_t mem_addr, size_t mem_sz,
 		destvm->perm = cpu_to_le32(newvm->perm);
 		destvm->ctx = 0;
 		destvm->ctx_size = 0;
-		next_vm |= BIT(newvm->vmid);
+		next_vm |= BIT_ULL(newvm->vmid);
 	}
 
 	ret = __qcom_scm_assign_mem(__scm->dev, mem_to_map_phys, mem_to_map_sz,
-- 
2.43.0

