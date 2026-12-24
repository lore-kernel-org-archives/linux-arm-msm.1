Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798144313;
	b=EGK7YqbK6FLYQFWVTLxxxntdOqxuSZaco6536WBIOSjeHcD0nq1YkFlUCyMnQU1dPgdL
	 xe/VmPMpn3OnldY9Jqw+GnahqwGuANEJ8wI+D4W5/jZznWC6k2P5IVfAs7MS5MYM3X4mE
	 hJ1phmZLr4GNYhV3B5YhZYyZhykeu/VS8rUrVswQDJiJk7Qk219UdByBgZR+3HCbl6b6d
	 CZ5lggaqT84OHNJzNaNYIeVdBM9eoLQuERdslfWSg9kKaPSYLANNSRFHZ1MXw7TlvOlv1
	 2S0mVQ093xYJkhrnnmC4CtKk8QSyoHzV15Siu4I4IwCKdydQQZHJxYbB/5tLuqFxCNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798144313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=1FP/ipJu0lYQCtKuuisE53i+zq95Knn0ppZNgufgpnw=;
	b=HGrdmv7/dViSUsIGufET+2t4M6XcQACiJJSjwhgzb9xKtWw9BzVOv8BkbcY8on9TYQpM
	 KXHIzt9kofTLUw7vC3egDc66qD/P0sKcAmdFaEx6e6Jfj9K3gu2oVsx1Exdsx734nD6JN
	 dgxGtFp53sJTDOu80Ml/Vw3bD50XxqRwQK9gav3KAbanUzM4Fh2gVgSV6eiO0dX2apgzM
	 11fJPaChjogXd/PAEXm6VjocPqkKcgcNeo+vESr1mj0PYrXS2lNqCoR9bWZ5dgSOTjP/z
	 n7kGJ1br+4/yXog3RVV2YQGwbn1/JCFAS/yL7SIIVypQRnz7VWT0pxua+GCxqXjdeaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DnNNc8F1;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB158606A31F
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 20:31:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB158606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DnNNc8F1
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f712c0186cso19316565ad.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 12:31:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798144312; x=1798749112; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1FP/ipJu0lYQCtKuuisE53i+zq95Knn0ppZNgufgpnw=;
        b=DnNNc8F1VJhNE7VEf3RmYQBe+geEO2Zkr9oDy9T5+YcsViS5mZb/nD5ewu36hn53l+
         ehET2LaK6MKA29UZNd4X2YB7YqaeSf3pbWYRWI/Au7H6HStw/Zur58kGcocwtMow/fBE
         35hPVUdaZQ2LsllbJGx5tenFsbuf4AXqyepcwpO8E3ULSM/n5FnA5dOv9kuglq1v0TjS
         38ZUBxvvHEwd3hdUh9M/kjUy7Nanwh3TEo+msscLF7FGgXk0rs70avnG3968WfrY1aA5
         2C0VjbytqHvxoNhjQV7naPrIO3fsI0G3odbHOD/mO6pbPmaTZLVQmT0Hdr0P26h4vxUF
         dGDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798144312; x=1798749112;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1FP/ipJu0lYQCtKuuisE53i+zq95Knn0ppZNgufgpnw=;
        b=L9bfosnxX4VbTFK69O3Urn2egJrwT2CFs0z+vRitQiEP/HLnxKcvxVUTfT6xjQTFSB
         tgAJk0jus1/Fynj424zrwGwewPWQ9eN04nxn7yfxiG8y5aHf6dKN15GoNH0id07i1Zxu
         NQ6SveV3KI9a4Apz0rXiwHyFlUTeAPIYj6sY8cduRVwdx21ih8M89VgJABrHMtYAEQ2C
         SADoKzt08Stj1sTpNGCddoSLDT6QpRMG+FiM5lgpuWe64eRhbFrYGWHahbQlmwajDXsU
         P9aTBi0pC5icRhxPcepOuG4DeES4LgdZaMFbmuCdb7p3m4/hWVKLx+4ILh9CTf4e0SWq
         Bmrw==
X-Gm-Message-State: AB4q+uFCR6VoAxHArQpPvaRPcLnsG4zmBUPMFVr10r5AAr36zhIkimbC
	s7stTe/FdTw8UUQiSdcfVfUbyCmx7RRGy7agVmv80D+1TwniOOsuJb4x
X-Gm-Gg: AZFdTZej+T6BFzZvic//AuvliIV/pMpAU6egLqsUvNgv+9zdDBHHYDWuVhk2xS6uGXG
	3tgITIeCE//TBU438/IWvPFjrkzxQlBECB/Hi/M1FqG/yuLFi+7j4rONbKuEGHvE3ObiDcTOxhc
	8ELgU7Tda0b/Zvi0kdULQDPy7f+5P22YYmxRHCGL+OU9TVQOsNyEvJJJQ5d52vOYgFR68ElVfcF
	AYXKvIdj/IMvoH72cBtKgg9L3fEhiqpt3wxOosVyDhoCJ5SBpKCKhZvhvO7JhmTShLlOduJlkEI
	MS+U8WQHRbSMFxwm4RM1aVWpm8vm9eAhZdKVgn0XyE64WsiaJsG2yad3kc3ikKbhoQHfr+/aO6M
	Yhxzn2XRnjIm6C2aSgEl83LPmnz77/MGs9ZlMhfYt2jM/pXpS1noRxU7PaIfOB15V+23t8ZgXNl
	4gv1MwE7hhYvO/rOH+W/h7jpqAygwe0vCKJkKeWSQ99/K4l4LS7n19NGgWhfwVtWb37c3F/MBBh
	v1kAIrBCw8kHhngkYBv0END6tmYBcLVAdDk8GswU8AZa0efaRI3+DAUgZ6VepcsE3o8+bqpkoGP
	2YjNG01yBsJhLgzNKqw5mq8hZ7xCEP8kUZmRt5K6yT+tICtnZ/+RHnnqPWkuC8birUPtRGpJ5Dp
	EMupEA32ZrLWIjOTjRTgilxR5ivFBXabyiQHUKtMd
X-Received: by 2002:a17:902:c952:b0:2f7:41d6:23ae with SMTP id d9443c01a7336-2f7722cbc25mr88630635ad.29.1798144312006;
        Thu, 24 Dec 2026 12:31:52 -0800 (PST)
Received: from localhost (32.16.125.34.bc.googleusercontent.com. [34.125.16.32])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f594cb6e6fsm119788605ad.30.2026.12.24.12.31.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:31:51 -0800 (PST)
From: Chia-I Wu <olvaffe@gmail.com>
Subject: [PATCH 0/3] remoteproc: use identity mapping for Q6V5 on x1
 googlebooks
Date: Thu, 24 Dec 2026 12:31:40 -0800
Message-Id: <20261224-mica-adsp-v1-0-798e8b7f7390@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIACyBLWsC/yXM3wpAMBSA8VfRubaaWbO8ilzMHBzlTztIybsbL
 n/19V3AGAgZyuSCgAcxLXNElibgBzf3KKiNBiWVyZTUYiLvhGt5FbnVVhurTJFLiP0asKPze1X
 1b96bEf32DuC+H5X30MNtAAAA
X-Change-ID: 20261204-mica-adsp-384846826730
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-remoteproc@vger.kernel.org, 
 Chia-I Wu <olvaffe@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1094; i=olvaffe@gmail.com;
 h=from:subject:message-id; bh=XuytmCntHX5Za/ciQuhREz2/MiQWMM3KG8ygZRq5Yic=;
 b=owGbwMvMwCV2uuv6dHcvAWnG02pJDNm6jSbX/le1KVrtu76JS/zQBJOZIftOlbJNnSfS75B01
 eWb24GsjlIWBjEuBlkxRZadSp+/BmYUXr4j3LgOZg4rE8gQBi5OAZiI93qGv+KNd196pVtWH9wx
 /XbTmlemG22yk8W/nDi1Kd1s1XLzmA6G/96zf209IdJ6arFof84RqWBR+WfcjBG970862/qeCO7
 xYAYA
X-Developer-Key: i=olvaffe@gmail.com; a=openpgp;
 fpr=8C8F791802BBB330399230F27CB6CD58BE1B6831

X1 Googlebooks boot the kernel in EL2 but the FW lacks
QCOM_SCM_PIL_PAS_GET_RSCTABLE support. We have no choice but to use
identity mapping for Q6V5.

This is the main quirk required for X1 Googlebooks to work with upstream
kernel. A working branch for Dell XPS Googlebook can be found at
https://gitlab.freedesktop.org/olv/kernel/-/commits/mica.

Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
---
Chia-I Wu (3):
      firmware: qcom: scm: add qcom_scm_is_pas_get_rsc_table_available
      iommu/arm-smmu-qcom: use identity mapping for X1E Q6V5 in EL2
      remoteproc: qcom_q6v5_pas: decouple has_iommu and use_tzmem

 drivers/firmware/qcom/qcom_scm.c           | 13 +++++++++++++
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 16 +++++++++++++---
 drivers/remoteproc/qcom_q6v5_pas.c         | 17 +++++++++++++++--
 include/linux/firmware/qcom/qcom_scm.h     |  1 +
 4 files changed, 42 insertions(+), 5 deletions(-)
---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261204-mica-adsp-384846826730

Best regards,
--  
Chia-I Wu <olvaffe@gmail.com>

