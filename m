Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310006;
	b=lIIObeTkFdUddU3YY+qL6J+vpXE1EdHTa3VbwNw7LCbMrP0DJ64PmMH69KMUlU8Arc7b
	 8YqviTCNTODtZ7stNu5IG3rnB5EIMNy9T/DyDzoWrMKiuim99POiQQZz0Lww6D0kmSmv2
	 Y0Kg1FZ3jfX38Luxe+58LjZ4C8bmXzhTfozxgbIjdwbXhbUtnYFtJcpglyImQTa09URq6
	 kal64zHMVcioUIwsWjqcHpAlpZg2dJtzjcYD0y9yFpb43Z7wSVLPuLSXDGdtV50gGwZZa
	 xIXzHC/HxaHRP4rjR1fBV4dAUl7ClCHF6F5UEtuayRjLz0YAV2e0XGFhbWA+BbcfsWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NL/Ep5KI7UG56kKA/JnbqRU8tbkh6S34qETNMKDF40Q=;
	b=Xv9lGpl9bk4Uq17AEDy0zM+Ex/S6AYpBUlZTjqJomGuY+IkwI7CTDHnWCv4KeIoHwExO
	 nVqpt0uT5HwSZUMVjq7NeCnn9//8MctNAzhjNbCVufgpAJ5heklA+vw1vUq8nJB40rW/O
	 Tj4RQjJij5wmORWq99z+HMyWFkmcY/QAqcrBpPMvCVrlNeDnDrTv4wsXECN9OYgTO6E7k
	 Q6LADVh0HzpG9Hi4YvxXdGpvSdSLTtLYjLoPgdDvCR5mNuTbRH8XJC1lI6+StxvTb9rzS
	 FhfpJfoHM3U680X/UkZ//GJEcTo2gnrKSRDjVjLzrOAB/Z5kdmi4U4A6au4x6Fewhow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q3Gubp2z;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 786CF6070AAE
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 15:00:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 786CF6070AAE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q3Gubp2z
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cdd9d0c9bbdso8207092a12.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 07:00:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796310006; x=1796914806; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NL/Ep5KI7UG56kKA/JnbqRU8tbkh6S34qETNMKDF40Q=;
        b=q3Gubp2zyryIb+gbAFVx9rg9Fnm7n3seuSf39x2qpidWEjRg+UFw0dGpbWppf+jv0/
         2dmiDTto1Ye9zqeUDcxoKL0LeLKpVHlGrVb0KojqXHOtmQt+S4oCyvpWDvc8jiZ08xpI
         5kGb3EHCVX7aMR0XDsUDFZTgBBHGZIjppsZEXx3pIPDvrNPTqcskrCJTVU+nJk3LMCix
         ONfu/RWjdY0Ewz9jlS6zF5LdX69tFRkbLjWmHwpbHyedkyDye5Ky5+DVBIMkvv/9HFQu
         FEC7SUMYfzLDlueozKN6HuXb4WF5MX+IKS9bXiRxTu8YT2Woe0hVbwzKIYSbvk/gMwNP
         kdYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310006; x=1796914806;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NL/Ep5KI7UG56kKA/JnbqRU8tbkh6S34qETNMKDF40Q=;
        b=x4y91nGyki68zyC8ZvoqT05e64RHVTrna8Qr7+DkZH5bSd7n8RHMmyUXk2c3yoh7cM
         1fUcdAZM2EiuFQaazQvJxwuxmt4fo1+RO9n88Gy2LvUMAkH5Ck1S7ucMBf9ua8251y6n
         kFnNvvcdbjtzVLqzSUGZat9LFCZh4lc+my1d4fi4FqaNBGcPR4tqPYTqgYFwr6Vqk6tR
         CselDiq3tRO+V/wP4V+O9XCaThEOJVkZTX4Dq2zS+Tnv3olQxI/0voU5xopAw3vEUdpz
         8V6ImLDMZ8WphfdwKIDuinPKGtoGjLcKPf8VrDQ7sUe1PQ8sAwAMs6AkRQU0OD7ktIg9
         koBA==
X-Forwarded-Encrypted: i=1; AL+hErG9+ldHuOQDEmqVm9L07Wnxqd9SAMDggrP9WIpnHBBGl1xgGHZ3j7ExZO98Rdj7hfU42HJtSZYO92dXuV2x@vger.kernel.org
X-Gm-Message-State: APuU4Z+XS8Etjf7X1884iiNOqgCTQ4PpOA5Bq+5mugngXp/HS6CEuGwD
	Gpb+u7Th7nFnvUwJwo52Ua5zDUEKCyZOSkvPz/UEdoAI9D+7eakafhFj
X-Gm-Gg: AZFdTZeRICg6UzgMmLnnT3Dy/T7USNXJ1VsFUQ+hFE87A2fDf027SmKbWN/yRViIkOU
	DnWUtI+QAQFFbLfgQnoR61TSfBkLJkTPMfX8cmkCs0Tnvuep35ifY00+SPltHA9LGZiil00hKcq
	MRrvUci7WFnmGDif/4yBo57BtlJX29zAznFqS+bsiekrjWmBPVyVmnfqRosrFw7SfZq59x8rRw3
	/6G13RoYgujR7d5B137ChW3Yw5BG+u3eeByi6PLSNMQMOg509PDK8SvUEllZhNPDGia0b9Dq3Af
	NBdlj+3e4jC07y0z2Mq/SQDsoCFcUVri1tBWqe5irPPAyQRI+DUyCk+zgA4JuMHq64GGQUDYYBD
	V+PfBDinpyNlLaCA/0uE9riC6YDMhhDgMpZ+eAyR+qO8wq7MSEd+zfM1Sol0ytFq6WEjF0De0ww
	lin/Cwi+RdOyBGxxhLvX6+XoLvyhT7YBx9E0kNFup00Shepk6YiltztdE30x2Hdj6JjbolFq2dB
	63U1EX5b6wgjZIm1iiT05DpbBW9su0HLHd0sv0HxVX95QnHNr6VTy3JBP4oD4P3UYobPmQlDqYp
	B8cobgkIyUcvEadbMMYfUjA0K0pLXgpSIFPE
X-Received: by 2002:a17:90b:2c84:b0:3b4:a90:7f2e with SMTP id 98e67ed59e1d1-3b41c7c4e5cmr46517890a91.5.1796310005558;
        Thu, 03 Dec 2026 07:00:05 -0800 (PST)
Received: from DESKTOP-NM9EKIA ([2001:e60:9548:cb42:810d:3937:188:4f69])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10dadsm4713721a91.5.2026.12.03.07.00.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:00:05 -0800 (PST)
From: Joonhoe Kim <26rote@gmail.com>
To: suzuki.poulose@arm.com,
	mike.leach@arm.com,
	james.clark@linaro.org,
	andersson@kernel.org,
	konradybcio@kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	leo.yan@arm.com,
	jinlong.mao@oss.qualcomm.com,
	tao.zhang@oss.qualcomm.com,
	jie.gan@oss.qualcomm.com,
	jingyi.wang@oss.qualcomm.com,
	abelvesa@kernel.org,
	linux-arm-msm@vger.kernel.org,
	coresight@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: arm: qcom,coresight-tpdm: Allow arm,primecell-periphid
Date: Thu,  3 Dec 2026 23:59:52 +0900
Message-ID: <20261203145953.1889-2-26rote@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261203145953.1889-1-26rote@gmail.com>
References: <20261203145953.1889-1-26rote@gmail.com>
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

On the Lenovo Y700 Gen 5 (TB323FU) with recent firmware, reading the
CoreSight ID registers of the Kaanapali DCC TPDM hangs the bus. The AMBA
bus reads them to match a driver unless arm,primecell-periphid gives
the ID.

Allow the property. primecell.yaml is not referenced because this
binding also covers qcom,coresight-static-tpdm, which is not an AMBA
device; primecell.yaml still sets the property type for AMBA nodes.

Signed-off-by: Joonhoe Kim <26rote@gmail.com>
---
 .../devicetree/bindings/arm/qcom,coresight-tpdm.yaml          | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom,coresight-tpdm.yaml b/Documentation/devicetree/bindings/arm/qcom,coresight-tpdm.yaml
index c7301f1b28c13..7eb49815c26c6 100644
--- a/Documentation/devicetree/bindings/arm/qcom,coresight-tpdm.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom,coresight-tpdm.yaml
@@ -83,6 +83,10 @@ properties:
     description:
       Description of a coresight device.
 
+  arm,primecell-periphid:
+    description:
+      Fixed peripheral ID, for a TPDM whose ID registers cannot be read.
+
   clocks:
     maxItems: 1
 
-- 
2.53.0

