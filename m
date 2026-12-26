Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798288726;
	b=xZtNsATzRADKE19sE195s1bnsL09z00ajuwVdPcg4vs2McP9v3S59nIY7qebC5BfHims
	 zG/QxluWW8eIMKUGeS3HxTMdwjn35s3qxeN7CX1QuamZcIXX7aKjRiZ/sOrYYZCb8HD3+
	 LxxJWDfADyhgr8xHzLzzlay6eXpf5kDWSpL+JtwNQQ0SrNzobDXFgzM5qEo29X42VVfaN
	 8qhkHtiCZhbtRHhQKkC1igR4gT5kiA80M5gyegqMzU3tiRZVcxEFJ/SOOCBkjIaZ3lnrw
	 PnibSDxGgrHIIMPIOGBZyaKW6nfjU2MICBJ62jlsBeFEokPcLB8Voa4wFObLDou5elw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798288726;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xiSshnxgdP/gjyvku8bMyZ5x9VRhZ06jl+qAgUplGC4=;
	b=a1dQz3qc0Aj65fB6v08szSo4Nn3Br1VQvm+lk0if7cLr8PoILdEPUjloGGU85OXbC85o
	 3h7qvEDZzt0swcntl1kp1zrneJxWglSDsmkqx9Mt4kE5rKJW0dEPI5AT7kt7N44IA4GXV
	 zPYS3328mYW2z34gOxQn0pxQMDsslYGxKX8UDyy2BQU4QuO1eP6C8vHBJzhRnKEqoIPUJ
	 eYa6g93RN0jyzgS1aCkKJQyggtcCr8bWRlr6mwKjsOdda3JBms68Vwk0L/ShHeAt2yJm9
	 fU76eZJbkDmvuYmkr9K3AB+EzdDYcYcSDKeJrcNoQGl3kjCM2DtmAZlf6v4Lv8qwABA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rkDcV+gz;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74270606A31A
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 12:38:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74270606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rkDcV+gz
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a456f1491so2400505eec.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 04:38:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798288726; x=1798893526; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xiSshnxgdP/gjyvku8bMyZ5x9VRhZ06jl+qAgUplGC4=;
        b=rkDcV+gzIr6GQtJ3A12mvc1azUUQTrmmATIQtyQE/jZn1k3q0LZ6O37kqhAorrJ4bz
         Ugyk4BXwC51pPUDpnNSc0Uhtd1npf9KB6Or7Dr/hogz5x9xERijWa8/Dy78GSpbn2mPa
         YN3LnMrKtCcqTOzN4AYCicgGF0k8SzXw+0EPKlzgTXvH+qTr2dxewld7jgNAs7/FVpsx
         sOyDr1oLe07I8W9boVCFul372cZ7jPbEYBtYIhJJgLRoK4Za8PT3g9lEOLvrzbgFrp9R
         1o6asl8KmwkIHTidmc2Y6QloNAaowQE8Y76jTXb7Q77k1Wl9F4SFOU1QNmZJ389+v/GV
         EsAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798288726; x=1798893526;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xiSshnxgdP/gjyvku8bMyZ5x9VRhZ06jl+qAgUplGC4=;
        b=0U1iTaPqXdygzBdfEwkvSPMvmuzTZjqi5IIKddDYRUwui5rDgo49SlFIbFV+HR/Y/S
         n2sLnSN2DZ/JVl+w5UwM728czgtE67X/yBy192YWfQq2hSnprTiaXvWcbDl5VsDgeU9I
         DyTA4mrEoVXKLX8egAutPmwu+hxSpoxGIa8bRNf02vK5B1eiDOu7ygH+6dgUlcqgW6Ks
         nsFn5lWdshfayA/GOc7f4O9gfBQecWNpcBkluoexK33TJxDr/cUzp2K2uerhTVAslEJ4
         WdM3SHjM2XBnX+/pp6e7oUOwVejDzJQsft9elR/nDH5Vz8FqiwxuO0b1O0nfCmeicQiq
         dxsg==
X-Forwarded-Encrypted: i=1; AL+hErGBQYlJ3LlKFeFNw2Pj1xngIwem89SIz4J65AoCjknpbOuDT93/GrKhHRXbCSKhvM6ZmKK2tchL1dAPpTlf@vger.kernel.org
X-Gm-Message-State: AB4q+uF9HpfiHJqY9cCwi4R97wG1C9fvmqA3rBbkA3svSoFSfnUkMJfc
	hGzxeGrGzsCSnaxKkAaLk7avT3QGzcgUYM2E7BDfBrWQR33uNVdh1sAa
X-Gm-Gg: AZFdTZcPaRDH3vZk+zpan38OE+qUJ5R/nEhBiaAkJMbovvtCJBVpcPv4Ypw7p1ZQfOa
	0s98HxTbMp8yb5P1CCWqFiTCWViz2c7s6nnTAxBdzAQ6rW8lg84SbfSNuQCkakilCmt+geDvKNg
	1q1rAtUmw6P1ZngqLGjuUMzRN8k4oExHDvJc9KXXx1ef4lomsnHf8/O13KJxu0agE9mkyD1PMgc
	2PQwJ2wIKd+8rflOv+9xrDh/v4eNdLk4q+0gAMkjHAqyJEI4DolXS20rEYN6v7+sdTnORyEAXkS
	hHNl3Z8SmeG8/gWtF4JRPOb4fesIkmEB0cvYwVMj1SrN9w2CygI8ITnCe0mptqSXtmeUeYXFOkK
	NqNiLJSi2mhO7eKz2vCVArM1GkjF3kYPP6we7vUwTyUIQK5bsK+7qW8I/pezsncKUBcqP9Lk21s
	NVm6msognkH76UwAfjzXA3VC4zysWQ0yiyn8Bm0BEMpW0DCaNXpiehZ3UZI6c0Z/m99HhJYV40B
	yW0g68KrPGylUQhqhmat5sjLsERhBN9p1aQdANAkcZ92oj/J3Nlm3+xHuJ9ymW8+tpcP6Qjp0fp
	oGGXz0UyHkpQVbQ6VQ7cxbYFYOBRgCnxhXdV6votgJBZj5bYF09gVgN7reBxB/WBN8lmfu69drg
	rQDGBaPj6+el1GSA8EMdx4XSbsHiO93uDDh73Gch0r4AaoY5f7LyM18t8riQVHFJbPPJX6ZjGrz
	gWW6sUwtQFCNatMN7ybhbrCA==
X-Received: by 2002:a05:693c:2202:20b0:38c:ff4f:45a7 with SMTP id 5a478bee46e88-38cff4f46f4mr14860183eec.1.1798288725462;
        Sat, 26 Dec 2026 04:38:45 -0800 (PST)
Received: from localhost.localdomain ([118.69.116.162])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm76772181c88.11.2026.12.26.04.38.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 04:38:44 -0800 (PST)
From: Adrian Nguyen <thenguyen1024@gmail.com>
To: Sebastian Reichel <sre@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Casey Connolly <casey.connolly@linaro.org>,
	Adrian Nguyen <thenguyen1024@gmail.com>
Subject: [PATCH v4 0/2] power: supply: Add Qualcomm SMB1351 charger driver
Date: Sat, 26 Dec 2026 19:38:24 +0700
Message-ID: <20261226123826.63923-1-thenguyen1024@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The Vsmart Active 1 (SDM660, PM660) has a second charger, a Qualcomm
SMB1351, next to the one in its PMIC. Nothing controls it in mainline:
when qcom_smbx stops charging, the SMB1351 keeps charging the battery.

Patch 1 adds the binding. Patch 2 adds a driver that keeps the SMB1351
from charging. Parallel charging is left for later.

Tested on the phone with a 7.2 sdm660-mainline kernel [1], plus
backports of the power_supply_desc.init callback and devm_kzalloc_obj():
- With the PM660 input suspended, the battery now discharges. Without
  the driver it charged at about 390 mA.
- After an unplug the charger goes offline in about 2.4 s. After a
  replug it is configured again within about 0.4 s.
- Unbind/bind, module reloads and probing without VBUS work, with no
  kernel warnings.

I used an LLM coding assistant for this series. It found the cause,
wrote the code and the texts, and ran the checks. I chose the design,
did the cable tests and reviewed the result.

[1] https://github.com/sdm660-mainline/linux

Changes in v4:
- Patch 2: fix races between status reads, the retry work and probe
  (Sashiko); read the battery info in an init callback (Sebastian); use
  guard() and devm_kzalloc_obj() (Sebastian, Markus).
- Rebase onto sre/for-next.
- Link to v3: https://lore.kernel.org/r/20261114112155.85068-1-thenguyen1024@gmail.com

Changes in v3:
- Patch 2: set the retry deadline and queue the work under a spinlock
  (Sashiko).
- Drop the Assisted-by tags; the tool use is described above.
- Link to v2: https://lore.kernel.org/r/20261021082841.79147-1-thenguyen1024@gmail.com

Changes in v2:
- Patch 1: drop monitored-battery from properties (Krzysztof) and add
  his Reviewed-by.
- Link to v1: https://lore.kernel.org/r/20261011072135.12757-1-thenguyen1024@gmail.com

Adrian Nguyen (2):
  dt-bindings: power: supply: Add Qualcomm SMB1351 charger
  power: supply: Add Qualcomm SMB1351 charger driver

 .../bindings/power/supply/qcom,smb1351.yaml   |  69 +++
 drivers/power/supply/Kconfig                  |  14 +
 drivers/power/supply/Makefile                 |   1 +
 drivers/power/supply/qcom_smb1351.c           | 476 ++++++++++++++++++
 4 files changed, 560 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/power/supply/qcom,smb1351.yaml
 create mode 100644 drivers/power/supply/qcom_smb1351.c


base-commit: 0573359ca7a313cfe272982d817e128af914aac5
-- 
2.43.0

